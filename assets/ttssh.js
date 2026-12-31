/* Polyfill Web Speech API untuk jendela web LangCore L2D.
   Android WebView tidak punya speechSynthesis; semua ucapan diteruskan ke
   TextToSpeech bawaan Android lewat jembatan DeskVoice (hanya host studio). */
(function () {
  if (window.speechSynthesis && window.speechSynthesis.speak) return;
  var synth = {
    speaking: false, pending: false, paused: false,
    speak: function (u) {
      try { DeskVoice.speak(String((u && u.text) || ''), navigator.language || 'id-ID'); } catch (e) { }
    },
    cancel: function () { try { DeskVoice.stop(); } catch (e) { } },
    pause: function () { }, resume: function () { },
    getVoices: function () {
      return [{name: 'Android', lang: 'id-ID', default: true, localService: true, voiceURI: 'android'}];
    },
    addEventListener: function () { }, removeEventListener: function () { },
    onvoiceschanged: null
  };
  try { Object.defineProperty(window, 'speechSynthesis', {get: function () { return synth; }, configurable: true}); }
  catch (e) { window.speechSynthesis = synth; }
  if (!window.SpeechSynthesisUtterance) {
    window.SpeechSynthesisUtterance = function (t) {
      this.text = t || ''; this.lang = 'id-ID'; this.rate = 1; this.pitch = 1; this.volume = 1;
    };
  }
})();
