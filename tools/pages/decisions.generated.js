// Generated from tools/review_web/decisions by scripts/build-review-web.mbtx
(() => {
  function _M0TPC35async8internal9coroutine9Scheduler(param0, param1, param2, param3) {
    this.coro_id = param0;
    this.curr_coro = param1;
    this.run_later = param2;
    this.all_coros = param3;
  }
  function _M0TPB9ArrayViewGRPC35async8internal9coroutine9CoroutineE(param0, param1, param2) {
    this.buf = param0;
    this.start = param1;
    this.end = param2;
  }
  function _M0TPB9ArrayViewGRP411moonbitlang5async8internal9coroutine9CoroutineE(param0, param1, param2) {
    this.buf = param0;
    this.start = param1;
    this.end = param2;
  }
  function $oob() {
    throw new Error("Index out of bounds");
  }
  class $PanicError extends Error {}
  function $panic(message) {
    throw new $PanicError(message);
  }
  function _M0TPB13StringBuilder(param0) {
    this.val = param0;
  }
  var _M0FPB12random__seed = () => {
    const cryptoObj = globalThis.crypto;
    if (cryptoObj != null && typeof cryptoObj.getRandomValues === "function") {
      try {
        const array = new Uint32Array(1);
        cryptoObj.getRandomValues(array);
        return array[0] | 0; // Convert to signed 32
      } catch (_) {
        // The host refuses Web Crypto here, e.g. Workers at module load
      }
    }
    return Math.floor(Math.random() * 0x100000000) | 0; // Fallback to Math.random
  };
  function _M0TPB6Hasher(param0) {
    this.acc = param0;
  }
  function _M0TPC16string10StringView(param0, param1, param2) {
    this.str = param0;
    this.start = param1;
    this.end = param2;
  }
  var _M0FPB19int__to__string__js = (x, radix) => {
    return x.toString(radix);
  };
  function _M0TPB4IterGRP411moonbitlang5async8internal9coroutine9CoroutineE(param0, param1) {
    this.f = param0;
    this.size_hint = param1;
  }
  function _M0TPB5ArrayGRP319moonbit_2dcommunity7rabbita2js5ValueE(param0, param1) {
    this.buf = param0;
    this.len = param1;
  }
  function _M0TPC15deque5DequeGRPC35async8internal9coroutine9CoroutineE(param0, param1, param2) {
    this.buf = param0;
    this.len = param1;
    this.head = param2;
  }
  function $make_array_len_and_init(a, b) {
    const arr = new Array(a);
    arr.fill(b);
    return arr;
  }
  function _M0TPC13set3SetGRPC35async8internal9coroutine9CoroutineE(param0, param1, param2, param3, param4, param5, param6) {
    this.entries = param0;
    this.size = param1;
    this.capacity = param2;
    this.capacity_mask = param3;
    this.grow_at = param4;
    this.head = param5;
    this.tail = param6;
  }
  function _M0TPC13set5EntryGRPC35async8internal9coroutine9CoroutineE(param0, param1, param2, param3, param4) {
    this.prev = param0;
    this.next = param1;
    this.psl = param2;
    this.hash = param3;
    this.key = param4;
  }
  function _M0TPC13set5EntryGRP411moonbitlang5async8internal9coroutine9CoroutineE(param0, param1, param2, param3, param4) {
    this.prev = param0;
    this.next = param1;
    this.psl = param2;
    this.hash = param3;
    this.key = param4;
  }
  function _M0TPB8MutLocalGORPC13set5EntryGRP411moonbitlang5async8internal9coroutine9CoroutineEE(param0) {
    this.val = param0;
  }
  function _M0TPB8MutLocalGiE(param0) {
    this.val = param0;
  }
  function _M0TPC13ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(param0) {
    this.val = param0;
  }
  function _M0DTP411moonbitlang5async8internal9coroutine5State4Done() {}
  _M0DTP411moonbitlang5async8internal9coroutine5State4Done.prototype.$tag = 0;
  var _M0DTP411moonbitlang5async8internal9coroutine5State4Done__ = new _M0DTP411moonbitlang5async8internal9coroutine5State4Done();
  function _M0DTP411moonbitlang5async8internal9coroutine5State4Fail(param0) {
    this._0 = param0;
  }
  _M0DTP411moonbitlang5async8internal9coroutine5State4Fail.prototype.$tag = 1;
  function _M0DTP411moonbitlang5async8internal9coroutine5State9Cancelled() {}
  _M0DTP411moonbitlang5async8internal9coroutine5State9Cancelled.prototype.$tag = 2;
  var _M0DTP411moonbitlang5async8internal9coroutine5State9Cancelled__ = new _M0DTP411moonbitlang5async8internal9coroutine5State9Cancelled();
  function _M0DTP411moonbitlang5async8internal9coroutine5State7Running() {}
  _M0DTP411moonbitlang5async8internal9coroutine5State7Running.prototype.$tag = 3;
  var _M0DTP411moonbitlang5async8internal9coroutine5State7Running__ = new _M0DTP411moonbitlang5async8internal9coroutine5State7Running();
  function _M0DTP411moonbitlang5async8internal9coroutine5State7Suspend(param0) {
    this._0 = param0;
  }
  _M0DTP411moonbitlang5async8internal9coroutine5State7Suspend.prototype.$tag = 4;
  function _M0DTPC16result6ResultGOuRPB9CancelledE3Err(param0) {
    this._0 = param0;
  }
  _M0DTPC16result6ResultGOuRPB9CancelledE3Err.prototype.$tag = 0;
  function _M0DTPC16result6ResultGOuRPB9CancelledE2Ok(param0) {
    this._0 = param0;
  }
  _M0DTPC16result6ResultGOuRPB9CancelledE2Ok.prototype.$tag = 1;
  function _M0DTPC15error5Error52vectie_2fmoonchat_2dweb_2fbridge_2eInvalid_2eInvalid(param0) {
    this._0 = param0;
  }
  _M0DTPC15error5Error52vectie_2fmoonchat_2dweb_2fbridge_2eInvalid_2eInvalid.prototype.$tag = 3;
  function _M0DTPC15error5Error52moonbitlang_2fcore_2fbuiltin_2eCancelled_2eCancelled() {}
  _M0DTPC15error5Error52moonbitlang_2fcore_2fbuiltin_2eCancelled_2eCancelled.prototype.$tag = 2;
  var _M0DTPC15error5Error52moonbitlang_2fcore_2fbuiltin_2eCancelled_2eCancelled__ = new _M0DTPC15error5Error52moonbitlang_2fcore_2fbuiltin_2eCancelled_2eCancelled();
  function _M0DTPC15error5Error54moonbit_2dcommunity_2frabbita_2fjs_2eError___2eError__(param0) {
    this._0 = param0;
  }
  _M0DTPC15error5Error54moonbit_2dcommunity_2frabbita_2fjs_2eError___2eError__.prototype.$tag = 1;
  function _M0DTPC15error5Error51moonbitlang_2fasync_2fjs__async_2eJsError_2eJsError(param0) {
    this._0 = param0;
  }
  _M0DTPC15error5Error51moonbitlang_2fasync_2fjs__async_2eJsError_2eJsError.prototype.$tag = 0;
  function _M0DTP411moonbitlang5async8internal9coroutine55_24moonbitlang_2fasync_2finternal_2fcoroutine_2esuspendL5StateS2378State__0(param0) {
    this._0 = param0;
  }
  _M0DTP411moonbitlang5async8internal9coroutine55_24moonbitlang_2fasync_2finternal_2fcoroutine_2esuspendL5StateS2378State__0.prototype.$tag = 0;
  function _M0DTP411moonbitlang5async8internal9coroutine59_24moonbitlang_2fasync_2finternal_2fcoroutine_2espawn_2erunL5StateS2708State__0(param0, param1) {
    this._0 = param0;
    this._1 = param1;
  }
  _M0DTP411moonbitlang5async8internal9coroutine59_24moonbitlang_2fasync_2finternal_2fcoroutine_2espawn_2erunL5StateS2708State__0.prototype.$tag = 0;
  function _M0DTP411moonbitlang5async8internal9coroutine59_24moonbitlang_2fasync_2finternal_2fcoroutine_2espawn_2erunL5StateS27011_2atry_2f98(param0, param1) {
    this._0 = param0;
    this._1 = param1;
  }
  _M0DTP411moonbitlang5async8internal9coroutine59_24moonbitlang_2fasync_2finternal_2fcoroutine_2espawn_2erunL5StateS27011_2atry_2f98.prototype.$tag = 1;
  function _M0DTP411moonbitlang5async8internal9coroutine59_24moonbitlang_2fasync_2finternal_2fcoroutine_2espawn_2erunL5StateS2708State__2(param0, param1) {
    this._0 = param0;
    this._1 = param1;
  }
  _M0DTP411moonbitlang5async8internal9coroutine59_24moonbitlang_2fasync_2finternal_2fcoroutine_2espawn_2erunL5StateS2708State__2.prototype.$tag = 2;
  function _M0DTP411moonbitlang5async8internal9coroutine59_24moonbitlang_2fasync_2finternal_2fcoroutine_2espawn_2erunL5StateS27030_2acancellation__handler_2f101(param0, param1) {
    this._0 = param0;
    this._1 = param1;
  }
  _M0DTP411moonbitlang5async8internal9coroutine59_24moonbitlang_2fasync_2finternal_2fcoroutine_2espawn_2erunL5StateS27030_2acancellation__handler_2f101.prototype.$tag = 3;
  function _M0TP411moonbitlang5async8internal9coroutine9Coroutine(param0, param1, param2, param3, param4, param5, param6) {
    this.coro_id = param0;
    this.state = param1;
    this.shielded = param2;
    this.cancelled = param3;
    this.ready = param4;
    this.downstream = param5;
    this.loc = param6;
  }
  function _M0DTPC16result6ResultGOuRPC15error5ErrorE3Err(param0) {
    this._0 = param0;
  }
  _M0DTPC16result6ResultGOuRPC15error5ErrorE3Err.prototype.$tag = 0;
  function _M0DTPC16result6ResultGOuRPC15error5ErrorE2Ok(param0) {
    this._0 = param0;
  }
  _M0DTPC16result6ResultGOuRPC15error5ErrorE2Ok.prototype.$tag = 1;
  function _M0DTP411moonbitlang5async8internal9coroutine69_24moonbitlang_2fasync_2finternal_2fcoroutine_2eprotect__from__cancelL5StateS324GuE30_2acancellation__handler_2f167(param0) {
    this._0 = param0;
  }
  _M0DTP411moonbitlang5async8internal9coroutine69_24moonbitlang_2fasync_2finternal_2fcoroutine_2eprotect__from__cancelL5StateS324GuE30_2acancellation__handler_2f167.prototype.$tag = 0;
  function _M0DTP411moonbitlang5async8internal9coroutine69_24moonbitlang_2fasync_2finternal_2fcoroutine_2eprotect__from__cancelL5StateS324GuE19_2adefer__try_2f162(param0, param1) {
    this._0 = param0;
    this._1 = param1;
  }
  _M0DTP411moonbitlang5async8internal9coroutine69_24moonbitlang_2fasync_2finternal_2fcoroutine_2eprotect__from__cancelL5StateS324GuE19_2adefer__try_2f162.prototype.$tag = 1;
  function _M0DTP411moonbitlang5async8internal9coroutine69_24moonbitlang_2fasync_2finternal_2fcoroutine_2eprotect__from__cancelL5StateS324GuE8State__2(param0, param1) {
    this._0 = param0;
    this._1 = param1;
  }
  _M0DTP411moonbitlang5async8internal9coroutine69_24moonbitlang_2fasync_2finternal_2fcoroutine_2eprotect__from__cancelL5StateS324GuE8State__2.prototype.$tag = 2;
  function _M0DTPC16result6ResultGOORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE3Err(param0) {
    this._0 = param0;
  }
  _M0DTPC16result6ResultGOORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE3Err.prototype.$tag = 0;
  function _M0DTPC16result6ResultGOORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok(param0) {
    this._0 = param0;
  }
  _M0DTPC16result6ResultGOORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok.prototype.$tag = 1;
  function _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4None() {}
  _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4None.prototype.$tag = 0;
  var _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4None__ = new _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4None();
  function _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4Some(param0) {
    this._0 = param0;
  }
  _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4Some.prototype.$tag = 1;
  function _M0DTP411moonbitlang5async8internal9coroutine68_24moonbitlang_2fasync_2finternal_2fcoroutine_2ehandle__cancellationL5StateS358GRP319moonbit_2dcommunity7rabbita2js5ValueE30_2acancellation__handler_2f176(param0) {
    this._0 = param0;
  }
  _M0DTP411moonbitlang5async8internal9coroutine68_24moonbitlang_2fasync_2finternal_2fcoroutine_2ehandle__cancellationL5StateS358GRP319moonbit_2dcommunity7rabbita2js5ValueE30_2acancellation__handler_2f176.prototype.$tag = 0;
  function _M0DTP411moonbitlang5async8internal9coroutine68_24moonbitlang_2fasync_2finternal_2fcoroutine_2ehandle__cancellationL5StateS358GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__1(param0) {
    this._0 = param0;
  }
  _M0DTP411moonbitlang5async8internal9coroutine68_24moonbitlang_2fasync_2finternal_2fcoroutine_2ehandle__cancellationL5StateS358GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__1.prototype.$tag = 1;
  var _M0FP411moonbitlang5async8internal11event__loop12set__timeout = (duration, f) => setTimeout(f, duration);
  var _M0MP311moonbitlang5async9js__async15AbortController5abort = (controller) => controller.abort();
  var _M0MP311moonbitlang5async9js__async7JsValue4then = (p, resolve, reject) => p.then(resolve, reject);
  function _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE3Err(param0) {
    this._0 = param0;
  }
  _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE3Err.prototype.$tag = 0;
  function _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok(param0) {
    this._0 = param0;
  }
  _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok.prototype.$tag = 1;
  function _M0DTP311moonbitlang5async9js__async54_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3awaitL5StateS178GRP319moonbit_2dcommunity7rabbita2js5ValueE18_2adefer__try_2f94(param0, param1) {
    this._0 = param0;
    this._1 = param1;
  }
  _M0DTP311moonbitlang5async9js__async54_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3awaitL5StateS178GRP319moonbit_2dcommunity7rabbita2js5ValueE18_2adefer__try_2f94.prototype.$tag = 0;
  function _M0DTP311moonbitlang5async9js__async54_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3awaitL5StateS178GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__1(param0, param1, param2) {
    this._0 = param0;
    this._1 = param1;
    this._2 = param2;
  }
  _M0DTP311moonbitlang5async9js__async54_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3awaitL5StateS178GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__1.prototype.$tag = 1;
  function _M0DTP311moonbitlang5async9js__async54_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3awaitL5StateS178GRP319moonbit_2dcommunity7rabbita2js5ValueE18_2adefer__try_2f95(param0, param1, param2) {
    this._0 = param0;
    this._1 = param1;
    this._2 = param2;
  }
  _M0DTP311moonbitlang5async9js__async54_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3awaitL5StateS178GRP319moonbit_2dcommunity7rabbita2js5ValueE18_2adefer__try_2f95.prototype.$tag = 2;
  function _M0TP311moonbitlang5async9js__async13PromiseWaiterGRP319moonbit_2dcommunity7rabbita2js5ValueE(param0, param1, param2) {
    this.coro = param0;
    this.ret = param1;
    this.err = param2;
  }
  var _M0MP311moonbitlang5async9js__async11AbortSignal7aborted = (signal) => signal.aborted;
  var _M0MP311moonbitlang5async9js__async11AbortSignal9on__abort = (signal, f) => signal.addEventListener('abort', f, { once: true });
  var _M0MP311moonbitlang5async9js__async11AbortSignal23remove__abort__listener = (signal, f) => signal.removeEventListener('abort', f);
  var _M0MP311moonbitlang5async9js__async7JsValue12abort__error = () => {
     const err = new Error()
     err.name = 'AbortError'
     return err
   };
  var _M0MP311moonbitlang5async9js__async7JsValue12new__promise = (f) => new Promise(f);
  function _M0DTP311moonbitlang5async9js__async61_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3afrom__asyncL5StateS314GRP319moonbit_2dcommunity7rabbita2js5ValueE19_2adefer__try_2f148(param0, param1) {
    this._0 = param0;
    this._1 = param1;
  }
  _M0DTP311moonbitlang5async9js__async61_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3afrom__asyncL5StateS314GRP319moonbit_2dcommunity7rabbita2js5ValueE19_2adefer__try_2f148.prototype.$tag = 0;
  function _M0DTP311moonbitlang5async9js__async61_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3afrom__asyncL5StateS314GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__1(param0, param1) {
    this._0 = param0;
    this._1 = param1;
  }
  _M0DTP311moonbitlang5async9js__async61_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3afrom__asyncL5StateS314GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__1.prototype.$tag = 1;
  function _M0DTP311moonbitlang5async9js__async61_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3afrom__asyncL5StateS314GRP319moonbit_2dcommunity7rabbita2js5ValueE12_2atry_2f153(param0, param1, param2) {
    this._0 = param0;
    this._1 = param1;
    this._2 = param2;
  }
  _M0DTP311moonbitlang5async9js__async61_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3afrom__asyncL5StateS314GRP319moonbit_2dcommunity7rabbita2js5ValueE12_2atry_2f153.prototype.$tag = 2;
  function _M0DTP311moonbitlang5async9js__async61_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3afrom__asyncL5StateS314GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__3(param0, param1, param2, param3) {
    this._0 = param0;
    this._1 = param1;
    this._2 = param2;
    this._3 = param3;
  }
  _M0DTP311moonbitlang5async9js__async61_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3afrom__asyncL5StateS314GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__3.prototype.$tag = 3;
  var _M0MP311moonbitlang5async9js__async7JsValue10to__string = (v) => v.toString();
  var _M0MP319moonbit_2dcommunity7rabbita2js5Value10to__string = (self) => self.toString();
  var _M0FP319moonbit_2dcommunity7rabbita2js15get__globalThis = () => globalThis;
  var _M0MP319moonbit_2dcommunity7rabbita2js5Value8get__ffi = (obj, key) => obj[key];
  var _M0MP319moonbit_2dcommunity7rabbita2js5Value8set__ffi = (obj, key, value) => { obj[key] = value };
  var _M0MP319moonbit_2dcommunity7rabbita2js5Value16apply__self__ffi = (self, args) => self(...args);
  var _M0MP319moonbit_2dcommunity7rabbita2js5Value10apply__ffi = (self, key, args) => self[key](...args);
  var _M0MP319moonbit_2dcommunity7rabbita2js5Value14new__self__ffi = (self, args) => new self(...args);
  var _M0MP319moonbit_2dcommunity7rabbita2js6Object3new = () => new Object();
  var _M0MP319moonbit_2dcommunity7rabbita2js5Value4null = () => null;
  var _M0MP319moonbit_2dcommunity7rabbita2js7Error__9wrap__ffi = (op, on_ok, on_error) => { try { on_ok(op()); } catch (e) { on_error(e); } };
  var _M0MP319moonbit_2dcommunity7rabbita2js5Value9undefined = () => undefined;
  function _M0TPB8MutLocalGRPB6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__EE(param0) {
    this.val = param0;
  }
  function _M0DTPB6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E3Err(param0) {
    this._0 = param0;
  }
  _M0DTPB6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E3Err.prototype.$tag = 0;
  function _M0DTPB6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E2Ok(param0) {
    this._0 = param0;
  }
  _M0DTPB6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E2Ok.prototype.$tag = 1;
  function _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E3Err(param0) {
    this._0 = param0;
  }
  _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E3Err.prototype.$tag = 0;
  function _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E2Ok(param0) {
    this._0 = param0;
  }
  _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E2Ok.prototype.$tag = 1;
  function _M0DTPC16result6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E3Err(param0) {
    this._0 = param0;
  }
  _M0DTPC16result6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E3Err.prototype.$tag = 0;
  function _M0DTPC16result6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E2Ok(param0) {
    this._0 = param0;
  }
  _M0DTPC16result6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E2Ok.prototype.$tag = 1;
  var _M0MP319moonbit_2dcommunity7rabbita2js5Value8is__bool = (value) => Object.is(typeof value, 'boolean');
  var _M0MP319moonbit_2dcommunity7rabbita2js5Value8is__null = (n) => Object.is(n, null);
  var _M0MP319moonbit_2dcommunity7rabbita2js5Value13is__undefined = (n) => Object.is(n, undefined);
  var _M0MP319moonbit_2dcommunity7rabbita2js5Value10is__number = (n) => Object.is(typeof n, "number");
  var _M0MP319moonbit_2dcommunity7rabbita2js5Value10is__string = (n) => Object.is(typeof n, "string");
  var _M0MP319moonbit_2dcommunity7rabbita2js5Value10is__symbol = (n) => Object.is(typeof n, "symbol");
  var _M0MP319moonbit_2dcommunity7rabbita2js7Error__10cause__ffi = (self) => self.cause;
  function _M0DTPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueE3Err(param0) {
    this._0 = param0;
  }
  _M0DTPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueE3Err.prototype.$tag = 0;
  function _M0DTPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueE2Ok(param0) {
    this._0 = param0;
  }
  _M0DTPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueE2Ok.prototype.$tag = 1;
  function _M0DTPC16option6OptionGRP311moonbitlang5async9js__async15AbortControllerE4None() {}
  _M0DTPC16option6OptionGRP311moonbitlang5async9js__async15AbortControllerE4None.prototype.$tag = 0;
  var _M0DTPC16option6OptionGRP311moonbitlang5async9js__async15AbortControllerE4None__ = new _M0DTPC16option6OptionGRP311moonbitlang5async9js__async15AbortControllerE4None();
  function _M0DTPC16option6OptionGRP311moonbitlang5async9js__async15AbortControllerE4Some(param0) {
    this._0 = param0;
  }
  _M0DTPC16option6OptionGRP311moonbitlang5async9js__async15AbortControllerE4Some.prototype.$tag = 1;
  function _M0DTPC16option6OptionGRP311moonbitlang5async9js__async11AbortSignalE4None() {}
  _M0DTPC16option6OptionGRP311moonbitlang5async9js__async11AbortSignalE4None.prototype.$tag = 0;
  var _M0DTPC16option6OptionGRP311moonbitlang5async9js__async11AbortSignalE4None__ = new _M0DTPC16option6OptionGRP311moonbitlang5async9js__async11AbortSignalE4None();
  function _M0DTPC16option6OptionGRP311moonbitlang5async9js__async11AbortSignalE4Some(param0) {
    this._0 = param0;
  }
  _M0DTPC16option6OptionGRP311moonbitlang5async9js__async11AbortSignalE4Some.prototype.$tag = 1;
  function _M0DTPC16result6ResultGORPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueERPC15error5ErrorE3Err(param0) {
    this._0 = param0;
  }
  _M0DTPC16result6ResultGORPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueERPC15error5ErrorE3Err.prototype.$tag = 0;
  function _M0DTPC16result6ResultGORPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueERPC15error5ErrorE2Ok(param0) {
    this._0 = param0;
  }
  _M0DTPC16result6ResultGORPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueERPC15error5ErrorE2Ok.prototype.$tag = 1;
  function _M0DTP36vectie14moonchat_2dweb6bridge52_24vectie_2fmoonchat_2dweb_2fbridge_2eattempt__asyncL5StateS1058State__0(param0) {
    this._0 = param0;
  }
  _M0DTP36vectie14moonchat_2dweb6bridge52_24vectie_2fmoonchat_2dweb_2fbridge_2eattempt__asyncL5StateS1058State__0.prototype.$tag = 0;
  function _M0DTP36vectie14moonchat_2dweb6bridge52_24vectie_2fmoonchat_2dweb_2fbridge_2eattempt__asyncL5StateS10511_2atry_2f87(param0) {
    this._0 = param0;
  }
  _M0DTP36vectie14moonchat_2dweb6bridge52_24vectie_2fmoonchat_2dweb_2fbridge_2eattempt__asyncL5StateS10511_2atry_2f87.prototype.$tag = 1;
  function _M0DTPC16result6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP36vectie14moonchat_2dweb6bridge7InvalidE3Err(param0) {
    this._0 = param0;
  }
  _M0DTPC16result6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP36vectie14moonchat_2dweb6bridge7InvalidE3Err.prototype.$tag = 0;
  function _M0DTPC16result6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP36vectie14moonchat_2dweb6bridge7InvalidE2Ok(param0) {
    this._0 = param0;
  }
  _M0DTPC16result6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP36vectie14moonchat_2dweb6bridge7InvalidE2Ok.prototype.$tag = 1;
  function _M0TPB8MutLocalGRP319moonbit_2dcommunity7rabbita2js5ValueE(param0) {
    this.val = param0;
  }
  function _M0TPB5ArrayGUsRP319moonbit_2dcommunity7rabbita2js5ValueEE(param0, param1) {
    this.buf = param0;
    this.len = param1;
  }
  function _M0DTP36vectie14moonchat_2dweb9decisions48_24vectie_2fmoonchat_2dweb_2fdecisions_2e_2amainL5StateS2818State__0(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9, param10, param11, param12, param13, param14, param15) {
    this._0 = param0;
    this._1 = param1;
    this._2 = param2;
    this._3 = param3;
    this._4 = param4;
    this._5 = param5;
    this._6 = param6;
    this._7 = param7;
    this._8 = param8;
    this._9 = param9;
    this._10 = param10;
    this._11 = param11;
    this._12 = param12;
    this._13 = param13;
    this._14 = param14;
    this._15 = param15;
  }
  _M0DTP36vectie14moonchat_2dweb9decisions48_24vectie_2fmoonchat_2dweb_2fdecisions_2e_2amainL5StateS2818State__0.prototype.$tag = 0;
  function _M0DTP36vectie14moonchat_2dweb9decisions48_24vectie_2fmoonchat_2dweb_2fdecisions_2e_2amainL5StateS2778State__0(param0, param1, param2, param3, param4, param5, param6) {
    this._0 = param0;
    this._1 = param1;
    this._2 = param2;
    this._3 = param3;
    this._4 = param4;
    this._5 = param5;
    this._6 = param6;
  }
  _M0DTP36vectie14moonchat_2dweb9decisions48_24vectie_2fmoonchat_2dweb_2fdecisions_2e_2amainL5StateS2778State__0.prototype.$tag = 0;
  var _M0FP052String_24as_24_40moonbitlang_2fcore_2fbuiltin_2eShow = { method_0: _M0IP016_24default__implPB4Show6outputGsE, method_1: _M0IPC16string6StringPB4Show10to__string };
  var _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger = { method_0: _M0IPB13StringBuilderPB6Logger13write__string, method_1: _M0IP016_24default__implPB6Logger16write__substringGRPB13StringBuilderE, method_2: _M0IPB13StringBuilderPB6Logger11write__view, method_3: _M0IPB13StringBuilderPB6Logger11write__char, method_4: _M0IP016_24default__implPB6Logger28write__string__interpolationGRPB13StringBuilderE, method_5: _M0IP016_24default__implPB6Logger5writeGRPB13StringBuilderE };
  function _M0FP15Error22_2ato__string__default(_e) {
    return _M0FP15Error10_2amethods[_e.$tag]._0;
  }
  function _M0FP15Error10to__string(_e) {
    const _f = _M0FP15Error10_2amethods[_e.$tag]._1;
    return _f(_e);
  }
  var _M0FP15Error13_2amethods__0 = { _0: "", _1: _M0IP016_24default__implPB4Show10to__stringGRP311moonbitlang5async9js__async7JsErrorE };
  var _M0FP15Error13_2amethods__1 = { _0: "", _1: _M0IP016_24default__implPB4Show10to__stringGRP319moonbit_2dcommunity7rabbita2js7Error__E };
  var _M0FP15Error13_2amethods__2 = { _0: "moonbitlang/core/builtin.Cancelled.Cancelled", _1: _M0FP15Error22_2ato__string__default };
  var _M0FP15Error13_2amethods__3 = { _0: "vectie/moonchat-web/bridge.Invalid.Invalid", _1: _M0FP15Error22_2ato__string__default };
  var _M0FP15Error10_2amethods = [_M0FP15Error13_2amethods__0, _M0FP15Error13_2amethods__1, _M0FP15Error13_2amethods__2, _M0FP15Error13_2amethods__3];
  var _M0MPB4Iter4nextN6constrS107GRP411moonbitlang5async8internal9coroutine9CoroutineE = 0;
  var _M0MPB4Iter4nextN6constrS108GRP411moonbitlang5async8internal9coroutine9CoroutineE = 0;
  var _M0MPB4Iter4IterN6constrS117GRP411moonbitlang5async8internal9coroutine9CoroutineE = 0;
  var _M0FP319moonbit_2dcommunity7rabbita2js10globalThis = _M0FP319moonbit_2dcommunity7rabbita2js15get__globalThis();
  var _M0FP36vectie14moonchat_2dweb6bridge7missing = _M0FP36vectie14moonchat_2dweb6bridge6global("undefined");
  var _M0FPB4seed = _M0FPB12random__seed();
  const _bind = [];
  const _tmp = _M0MPC15deque5Deque5DequeGRPC35async8internal9coroutine9CoroutineE(new _M0TPB9ArrayViewGRPC35async8internal9coroutine9CoroutineE(_bind, 0, 0), undefined);
  const _bind$2 = [];
  var _M0FPC35async8internal9coroutine9scheduler = new _M0TPC35async8internal9coroutine9Scheduler(0, undefined, _tmp, _M0MPC13set3Set3SetGRPC35async8internal9coroutine9CoroutineE(new _M0TPB9ArrayViewGRPC35async8internal9coroutine9CoroutineE(_bind$2, 0, 0), undefined));
  var _M0FP411moonbitlang5async8internal9coroutine9scheduler = _M0FPC35async8internal9coroutine9scheduler;
  const _p = _M0MP319moonbit_2dcommunity7rabbita2js8Nullable4nullGRP319moonbit_2dcommunity7rabbita2js5ValueE();
  var _M0FP36vectie14moonchat_2dweb6bridge11null__value = _p;
  var _M0FP411moonbitlang5async8internal9coroutine22suspend__check__cancelN6constrS419 = 1;
  function _M0FPB13consume4__acc(acc, input) {
    const _p$2 = (acc >>> 0) + ((Math.imul(input, -1028477379) | 0) >>> 0) | 0;
    return Math.imul(_p$2 << 17 | (_p$2 >>> 15 | 0), 668265263) | 0;
  }
  function _M0MPB6Hasher8consume4(self, input) {
    self.acc = _M0FPB13consume4__acc(self.acc, input);
  }
  function _M0MPB6Hasher13combine__uint(self, value) {
    self.acc = (self.acc >>> 0) + (4 >>> 0) | 0;
    _M0MPB6Hasher8consume4(self, value);
  }
  function _M0MPB18UninitializedArray21clamped__view_2einnerGRP411moonbitlang5async8internal9coroutine9CoroutineE(self, start, end) {
    const len = self.length;
    const lo = start < 0 ? 0 : start > len ? len : start;
    let hi;
    if (end === undefined) {
      hi = len;
    } else {
      const _Some = end;
      const _end = _Some;
      hi = _end < 0 ? 0 : _end > len ? len : _end;
    }
    const hi$2 = hi > lo ? hi : lo;
    return new _M0TPB9ArrayViewGRP411moonbitlang5async8internal9coroutine9CoroutineE(self, lo, hi$2);
  }
  function _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGRP411moonbitlang5async8internal9coroutine9CoroutineEE(dst, dst_offset, src, src_offset, len) {
    if (dst === src && dst_offset < src_offset) {
      let _tmp$2 = 0;
      while (true) {
        const i = _tmp$2;
        if (i < len) {
          const _tmp$3 = dst_offset + i | 0;
          const _tmp$4 = src_offset + i | 0;
          if (_tmp$3 >>> 0 < dst.length) {
            dst[_tmp$3] = _tmp$4 >>> 0 < src.length ? src[_tmp$4] : $oob();
          } else {
            $oob();
          }
          _tmp$2 = i + 1 | 0;
          continue;
        } else {
          return;
        }
      }
    } else {
      let _tmp$2 = len - 1 | 0;
      let _tmp$3 = len > 0;
      while (true) {
        const i = _tmp$2;
        const _more = _tmp$3;
        if (_more) {
          const _tmp$4 = dst_offset + i | 0;
          const _tmp$5 = src_offset + i | 0;
          if (_tmp$4 >>> 0 < dst.length) {
            dst[_tmp$4] = _tmp$5 >>> 0 < src.length ? src[_tmp$5] : $oob();
          } else {
            $oob();
          }
          _tmp$2 = i - 1 | 0;
          _tmp$3 = i > 0;
          continue;
        } else {
          return;
        }
      }
    }
  }
  function _M0MPB18UninitializedArray12unsafe__blitGRP411moonbitlang5async8internal9coroutine9CoroutineE(dst, dst_offset, src, src_offset, len) {
    _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGRP411moonbitlang5async8internal9coroutine9CoroutineEE(dst, dst_offset, src, src_offset, len);
  }
  function _M0MPB18UninitializedArray23unsafe__make__and__blitGRP411moonbitlang5async8internal9coroutine9CoroutineE(src, allocate_len, src_offset, dst_offset, blit_len) {
    const dst = new Array(allocate_len);
    _M0MPB18UninitializedArray12unsafe__blitGRP411moonbitlang5async8internal9coroutine9CoroutineE(dst, dst_offset, src, src_offset, blit_len);
    return dst;
  }
  function _M0MPB13StringBuilder13write__objectGiE(self, obj) {
    _M0IP016_24default__implPB4Show6outputGiE(obj, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
  }
  function _M0MPB18UninitializedArray23make__and__blit_2einnerGRP411moonbitlang5async8internal9coroutine9CoroutineE(src, allocate_len, len, src_offset, dst_offset) {
    let _tmp$2;
    if (allocate_len >= 0) {
      let _tmp$3;
      if (len >= 0) {
        let _tmp$4;
        const _p$2 = src.length;
        if (src_offset >= 0 && src_offset <= (_p$2 - len | 0)) {
          _tmp$4 = dst_offset >= 0 && dst_offset <= (allocate_len - len | 0);
        } else {
          _tmp$4 = false;
        }
        _tmp$3 = _tmp$4;
      } else {
        _tmp$3 = false;
      }
      _tmp$2 = _tmp$3;
    } else {
      _tmp$2 = false;
    }
    if (_tmp$2) {
      return _M0MPB18UninitializedArray23unsafe__make__and__blitGRP411moonbitlang5async8internal9coroutine9CoroutineE(src, allocate_len, src_offset, dst_offset, len);
    } else {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$2 = "bounds check failed: allocate_len = ";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, allocate_len);
      const _p$3 = ", src_offset = ";
      _string_builder.val = `${_string_builder.val}${_p$3}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, src_offset);
      const _p$4 = ", dst_offset = ";
      _string_builder.val = `${_string_builder.val}${_p$4}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, dst_offset);
      const _p$5 = ", len = ";
      _string_builder.val = `${_string_builder.val}${_p$5}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, len);
      const _p$6 = ", src.length = ";
      _string_builder.val = `${_string_builder.val}${_p$6}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, src.length);
      return $panic(_string_builder.val);
    }
  }
  function _M0MPB13StringBuilder21StringBuilder_2einner(capacity) {
    return capacity >= 0 ? new _M0TPB13StringBuilder("") : $panic("capacity must be non-negative");
  }
  function _M0IPB13StringBuilderPB6Logger11write__char(self, ch) {
    self.val = `${self.val}${String.fromCodePoint(ch)}`;
  }
  function _M0IPB13StringBuilderPB6Logger13write__string(self, str) {
    self.val = `${self.val}${str}`;
  }
  function _M0MPB6Hasher12combine__int(self, value) {
    _M0MPB6Hasher13combine__uint(self, value);
  }
  function _M0MPB6Hasher7combineGRPC35async8internal9coroutine9CoroutineE(self, value) {
    _M0IPC35async8internal9coroutine9CoroutinePB4Hash13hash__combine(value, self);
  }
  function _M0MPB6Hasher7combineGRP411moonbitlang5async8internal9coroutine9CoroutineE(self, value) {
    _M0IP411moonbitlang5async8internal9coroutine9CoroutinePB4Hash13hash__combine(value, self);
  }
  function _M0MPB6Hasher14Hasher_2einner(seed) {
    return new _M0TPB6Hasher((seed >>> 0) + (374761393 >>> 0) | 0);
  }
  function _M0MPB6Hasher6Hasher(seed$46$opt) {
    let seed;
    if (seed$46$opt === undefined) {
      seed = _M0FPB4seed;
    } else {
      const _Some = seed$46$opt;
      seed = _Some;
    }
    return _M0MPB6Hasher14Hasher_2einner(seed);
  }
  function _M0FPB14avalanche__acc(acc) {
    let acc$2 = acc;
    acc$2 = acc$2 ^ (acc$2 >>> 15 | 0);
    acc$2 = Math.imul(acc$2, -2048144777) | 0;
    acc$2 = acc$2 ^ (acc$2 >>> 13 | 0);
    acc$2 = Math.imul(acc$2, -1028477379) | 0;
    acc$2 = acc$2 ^ (acc$2 >>> 16 | 0);
    return acc$2;
  }
  function _M0FPB13finalize__acc(acc) {
    return _M0FPB14avalanche__acc(acc);
  }
  function _M0MPB6Hasher8finalize(self) {
    return _M0FPB13finalize__acc(self.acc);
  }
  function _M0IP016_24default__implPB4Hash4hashGRPC35async8internal9coroutine9CoroutineE(self) {
    const h = _M0MPB6Hasher6Hasher(undefined);
    _M0MPB6Hasher7combineGRPC35async8internal9coroutine9CoroutineE(h, self);
    return _M0MPB6Hasher8finalize(h);
  }
  function _M0IP016_24default__implPB4Hash4hashGRP411moonbitlang5async8internal9coroutine9CoroutineE(self) {
    const h = _M0MPB6Hasher6Hasher(undefined);
    _M0MPB6Hasher7combineGRP411moonbitlang5async8internal9coroutine9CoroutineE(h, self);
    return _M0MPB6Hasher8finalize(h);
  }
  function _M0IP016_24default__implPB6Logger28write__string__interpolationGRPB13StringBuilderE(self, show) {
    show.method_table.method_0(show.self, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
  }
  function _M0IP016_24default__implPB6Logger5writeGRPB13StringBuilderE(self, show) {
    show.method_table.method_0(show.self, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
  }
  function _M0MPC16string6String21clamped__view_2einner(self, start, end) {
    const len = self.length;
    let lo;
    if (start <= 0) {
      lo = 0;
    } else {
      if (start >= len) {
        lo = len;
      } else {
        let _tmp$2;
        const _p$2 = self.charCodeAt(start);
        if (_p$2 >= 56320 && _p$2 <= 57343) {
          const _p$3 = self.charCodeAt(start - 1 | 0);
          _tmp$2 = _p$3 >= 55296 && _p$3 <= 56319;
        } else {
          _tmp$2 = false;
        }
        if (_tmp$2) {
          lo = start + 1 | 0;
        } else {
          lo = start;
        }
      }
    }
    let hi;
    if (end === undefined) {
      hi = len;
    } else {
      const _Some = end;
      const _e = _Some;
      if (_e <= 0) {
        hi = 0;
      } else {
        if (_e >= len) {
          hi = len;
        } else {
          let _tmp$2;
          const _p$2 = self.charCodeAt(_e);
          if (_p$2 >= 56320 && _p$2 <= 57343) {
            const _p$3 = self.charCodeAt(_e - 1 | 0);
            _tmp$2 = _p$3 >= 55296 && _p$3 <= 56319;
          } else {
            _tmp$2 = false;
          }
          if (_tmp$2) {
            hi = _e - 1 | 0;
          } else {
            hi = _e;
          }
        }
      }
    }
    return lo >= hi ? new _M0TPC16string10StringView(self, lo, lo) : new _M0TPC16string10StringView(self, lo, hi);
  }
  function _M0IP016_24default__implPB6Logger16write__substringGRPB13StringBuilderE(self, value, start, len) {
    _M0IPB13StringBuilderPB6Logger11write__view(self, _M0MPC16string6String21clamped__view_2einner(value, start, start + len | 0));
  }
  function _M0IP016_24default__implPB4Show6outputGsE(self, logger) {
    logger.method_table.method_0(logger.self, self);
  }
  function _M0IP016_24default__implPB4Show6outputGiE(self, logger) {
    logger.method_table.method_0(logger.self, _M0IPC13int3IntPB4Show10to__string(self));
  }
  function _M0IP016_24default__implPB4Show10to__stringGRP311moonbitlang5async9js__async7JsErrorE(self) {
    const logger = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    _M0IP311moonbitlang5async9js__async7JsErrorPB4Show6output(self, { self: logger, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
    return logger.val;
  }
  function _M0IP016_24default__implPB4Show10to__stringGRP319moonbit_2dcommunity7rabbita2js7Error__E(self) {
    const logger = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    _M0IP319moonbit_2dcommunity7rabbita2js7Error__PB4Show6output(self, { self: logger, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
    return logger.val;
  }
  function _M0MPB6Logger13write__objectGRP319moonbit_2dcommunity7rabbita2js5ValueE(self, obj) {
    _M0IP319moonbit_2dcommunity7rabbita2js5ValuePB4Show6output(obj, self);
  }
  function _M0MPB4Iter4nextGRP411moonbitlang5async8internal9coroutine9CoroutineE(self) {
    const _func = self.f;
    const result = _func();
    const _bind$3 = self.size_hint;
    if (result === undefined) {
      self.size_hint = _M0MPB4Iter4nextN6constrS108GRP411moonbitlang5async8internal9coroutine9CoroutineE;
    } else {
      if (_bind$3 === undefined) {
      } else {
        const _Some = _bind$3;
        const _n = _Some;
        self.size_hint = _n > 0 ? _n - 1 | 0 : _M0MPB4Iter4nextN6constrS107GRP411moonbitlang5async8internal9coroutine9CoroutineE;
      }
    }
    return result;
  }
  function _M0MPC13int3Int18to__string_2einner(self, radix) {
    return _M0FPB19int__to__string__js(self, radix);
  }
  function _M0MPB4Iter4IterGRP411moonbitlang5async8internal9coroutine9CoroutineE(f, size_hint) {
    let size_hint$2;
    if (size_hint === undefined) {
      size_hint$2 = undefined;
    } else {
      const _Some = size_hint;
      const _n = _Some;
      size_hint$2 = _n > 0 ? _n : _M0MPB4Iter4IterN6constrS117GRP411moonbitlang5async8internal9coroutine9CoroutineE;
    }
    return new _M0TPB4IterGRP411moonbitlang5async8internal9coroutine9CoroutineE(f, size_hint$2);
  }
  function _M0MPC16string10StringView9to__owned(self) {
    return self.str.substring(self.start, self.end);
  }
  function _M0IPB13StringBuilderPB6Logger11write__view(self, str) {
    self.val = `${self.val}${_M0MPC16string10StringView9to__owned(str)}`;
  }
  function _M0IPC16string6StringPB4Show10to__string(self) {
    return self;
  }
  function _M0IPC13int3IntPB4Show10to__string(self) {
    return _M0MPC13int3Int18to__string_2einner(self, 10);
  }
  function _M0MPC15array5Array20unsafe__make__uninitGRP319moonbit_2dcommunity7rabbita2js5ValueE(len) {
    return new _M0TPB5ArrayGRP319moonbit_2dcommunity7rabbita2js5ValueE(new Array(len), len);
  }
  function _M0MPC16option6Option6unwrapGRP319moonbit_2dcommunity7rabbita2js5ValueE(self) {
    if (self.$tag === 0) {
      return $panic();
    } else {
      const _Some = self;
      return _Some._0;
    }
  }
  function _M0MPC13int3Int20next__power__of__two(self) {
    if (self >= 0) {
      if (self <= 1) {
        return 1;
      }
      if (self > 1073741824) {
        return 1073741824;
      }
      return (2147483647 >> (Math.clz32(self - 1 | 0) - 1 | 0)) + 1 | 0;
    } else {
      return $panic();
    }
  }
  function _M0IPC13int3IntPB4Hash13hash__combine(self, hasher) {
    _M0MPB6Hasher12combine__int(hasher, self);
  }
  function _M0MPC15deque5Deque9as__viewsGRP411moonbitlang5async8internal9coroutine9CoroutineE(self) {
    if (self.len !== 0) {
      const _buf = self.buf;
      const _head = self.head;
      const _len = self.len;
      const cap = _buf.length;
      const head_len = cap - _head | 0;
      if (head_len >= _len) {
        const _tmp$2 = _M0MPB18UninitializedArray21clamped__view_2einnerGRP411moonbitlang5async8internal9coroutine9CoroutineE(_buf, _head, _head + _len | 0);
        const _bind$3 = [];
        return { _0: _tmp$2, _1: new _M0TPB9ArrayViewGRP411moonbitlang5async8internal9coroutine9CoroutineE(_bind$3, 0, 0) };
      } else {
        return { _0: _M0MPB18UninitializedArray21clamped__view_2einnerGRP411moonbitlang5async8internal9coroutine9CoroutineE(_buf, _head, cap), _1: _M0MPB18UninitializedArray21clamped__view_2einnerGRP411moonbitlang5async8internal9coroutine9CoroutineE(_buf, 0, _len - head_len | 0) };
      }
    } else {
      const _bind$3 = [];
      const _tmp$2 = new _M0TPB9ArrayViewGRP411moonbitlang5async8internal9coroutine9CoroutineE(_bind$3, 0, 0);
      const _bind$4 = [];
      return { _0: _tmp$2, _1: new _M0TPB9ArrayViewGRP411moonbitlang5async8internal9coroutine9CoroutineE(_bind$4, 0, 0) };
    }
  }
  function _M0MPC15deque5Deque27unsafe__make__and__blit__toGRP411moonbitlang5async8internal9coroutine9CoroutineE(self, allocate_len, dst_offset) {
    if (self.len !== 0) {
      const _bind$3 = _M0MPC15deque5Deque9as__viewsGRP411moonbitlang5async8internal9coroutine9CoroutineE(self);
      const _front = _bind$3._0;
      const _back = _bind$3._1;
      const dst = _M0MPB18UninitializedArray23make__and__blit_2einnerGRP411moonbitlang5async8internal9coroutine9CoroutineE(self.buf, allocate_len, _front.end - _front.start | 0, _front.start, dst_offset);
      _M0MPB18UninitializedArray12unsafe__blitGRP411moonbitlang5async8internal9coroutine9CoroutineE(dst, dst_offset + (_front.end - _front.start | 0) | 0, self.buf, _back.start, _back.end - _back.start | 0);
      return dst;
    } else {
      return new Array(allocate_len);
    }
  }
  function _M0MPC15deque5Deque5DequeGRPC35async8internal9coroutine9CoroutineE(arr, capacity) {
    const len = arr.end - arr.start | 0;
    let capacity$2;
    if (capacity === undefined) {
      capacity$2 = len;
    } else {
      const _Some = capacity;
      const _capacity = _Some;
      capacity$2 = _capacity >= 0 ? (_capacity > len ? _capacity : len) : $panic("capacity must be non-negative");
    }
    const buf = new Array(capacity$2);
    const _bind$3 = arr.end - arr.start | 0;
    let _tmp$2 = 0;
    while (true) {
      const i = _tmp$2;
      if (i < _bind$3) {
        const x = arr.buf[arr.start + i | 0];
        if (i >>> 0 < buf.length) {
          buf[i] = x;
        } else {
          $oob();
        }
        _tmp$2 = i + 1 | 0;
        continue;
      } else {
        break;
      }
    }
    return new _M0TPC15deque5DequeGRPC35async8internal9coroutine9CoroutineE(buf, len, 0);
  }
  function _M0MPC15deque5Deque7reallocGRP411moonbitlang5async8internal9coroutine9CoroutineE(self) {
    const _p$2 = self.buf;
    const old_cap = _p$2.length;
    const new_cap = old_cap === 0 ? 8 : Math.imul(old_cap, 2) | 0;
    const new_buf = _M0MPC15deque5Deque27unsafe__make__and__blit__toGRP411moonbitlang5async8internal9coroutine9CoroutineE(self, new_cap, 0);
    self.head = 0;
    self.buf = new_buf;
  }
  function _M0MPC15deque5Deque10push__backGRP411moonbitlang5async8internal9coroutine9CoroutineE(self, value) {
    const _tmp$2 = self.len;
    const _p$2 = self.buf;
    if (_tmp$2 === _p$2.length) {
      _M0MPC15deque5Deque7reallocGRP411moonbitlang5async8internal9coroutine9CoroutineE(self);
    }
    const _p$3 = self.buf;
    const cap = _p$3.length;
    const _p$4 = self.head + self.len | 0;
    const write_idx = _p$4 >= cap ? _p$4 - cap | 0 : _p$4;
    const _tmp$3 = self.buf;
    if (write_idx >>> 0 < _tmp$3.length) {
      _tmp$3[write_idx] = value;
    } else {
      $oob();
    }
    self.len = self.len + 1 | 0;
  }
  function _M0MPC15deque5Deque10pop__frontGRP411moonbitlang5async8internal9coroutine9CoroutineE(self) {
    if (self.len > 0) {
      const _tmp$2 = self.buf;
      const _tmp$3 = self.head;
      const value = _tmp$3 >>> 0 < _tmp$2.length ? _tmp$2[_tmp$3] : $oob();
      const _p$2 = self.head + 1 | 0;
      const _p$3 = self.buf;
      const _p$4 = _p$3.length;
      self.head = _p$2 >= _p$4 ? _p$2 - _p$4 | 0 : _p$2;
      self.len = self.len - 1 | 0;
      return value;
    } else {
      return undefined;
    }
  }
  function _M0FPC13set21calc__grow__threshold(capacity) {
    return (Math.imul(capacity / 16 | 0, 13) | 0) + ((Math.imul(capacity % 16 | 0, 13) | 0) / 16 | 0) | 0;
  }
  function _M0FPC13set8new__setGRPC35async8internal9coroutine9CoroutineE(capacity) {
    const capacity$2 = _M0MPC13int3Int20next__power__of__two(capacity);
    const _bind$3 = capacity$2 - 1 | 0;
    const _bind$4 = _M0FPC13set21calc__grow__threshold(capacity$2);
    const _bind$5 = $make_array_len_and_init(capacity$2, undefined);
    const _bind$6 = undefined;
    return new _M0TPC13set3SetGRPC35async8internal9coroutine9CoroutineE(_bind$5, 0, capacity$2, _bind$3, _bind$4, _bind$6, -1);
  }
  function _M0FPC13set21capacity__for__length(length) {
    if (length <= _M0FPC13set21calc__grow__threshold(1073741824)) {
      let capacity = _M0MPC13int3Int20next__power__of__two(length);
      if (length > _M0FPC13set21calc__grow__threshold(capacity)) {
        capacity = Math.imul(capacity, 2) | 0;
      }
      return capacity;
    } else {
      return $panic("Set capacity overflow");
    }
  }
  function _M0MPC13set3Set20add__entry__to__tailGRPC35async8internal9coroutine9CoroutineE(self, idx, entry) {
    const _bind$3 = self.tail;
    if (_bind$3 === -1) {
      self.head = entry;
    } else {
      const _tmp$2 = self.entries;
      const _p$2 = _bind$3 >>> 0 < _tmp$2.length ? _tmp$2[_bind$3] : $oob();
      let _tmp$3;
      if (_p$2 === undefined) {
        _tmp$3 = $panic();
      } else {
        const _p$3 = _p$2;
        _tmp$3 = _p$3;
      }
      _tmp$3.next = entry;
    }
    self.tail = idx;
    self.entries[idx] = entry;
    self.size = self.size + 1 | 0;
  }
  function _M0MPC13set3Set10set__entryGRPC35async8internal9coroutine9CoroutineE(self, entry, new_idx) {
    const _bind$3 = entry.next;
    if (_bind$3 === undefined) {
      self.tail = new_idx;
    } else {
      const _Some = _bind$3;
      const _next = _Some;
      _next.prev = new_idx;
    }
    self.entries[new_idx] = entry;
  }
  function _M0MPC13set3Set10push__awayGRPC35async8internal9coroutine9CoroutineE(self, idx, entry) {
    let _tmp$2 = entry.psl + 1 | 0;
    let _tmp$3 = idx + 1 & self.capacity_mask;
    let _tmp$4 = entry;
    while (true) {
      const psl = _tmp$2;
      const idx$2 = _tmp$3;
      const entry$2 = _tmp$4;
      const _bind$3 = self.entries[idx$2];
      if (_bind$3 === undefined) {
        entry$2.psl = psl;
        _M0MPC13set3Set10set__entryGRPC35async8internal9coroutine9CoroutineE(self, entry$2, idx$2);
        return;
      } else {
        const _Some = _bind$3;
        const _curr_entry = _Some;
        if (psl > _curr_entry.psl) {
          entry$2.psl = psl;
          _M0MPC13set3Set10set__entryGRPC35async8internal9coroutine9CoroutineE(self, entry$2, idx$2);
          _tmp$2 = _curr_entry.psl + 1 | 0;
          _tmp$3 = idx$2 + 1 & self.capacity_mask;
          _tmp$4 = _curr_entry;
          continue;
        } else {
          _tmp$2 = psl + 1 | 0;
          _tmp$3 = idx$2 + 1 & self.capacity_mask;
          continue;
        }
      }
    }
  }
  function _M0MPC13set3Set20rehash__place__entryGRPC35async8internal9coroutine9CoroutineE(self, outer) {
    const hash = outer.hash;
    let _tmp$2 = 0;
    let _tmp$3 = hash & self.capacity_mask;
    while (true) {
      const psl = _tmp$2;
      const idx = _tmp$3;
      const _bind$3 = self.entries[idx];
      if (_bind$3 === undefined) {
        outer.psl = psl;
        outer.prev = self.tail;
        _M0MPC13set3Set20add__entry__to__tailGRPC35async8internal9coroutine9CoroutineE(self, idx, outer);
        return undefined;
      } else {
        const _Some = _bind$3;
        const _curr = _Some;
        if (psl > _curr.psl) {
          _M0MPC13set3Set10push__awayGRPC35async8internal9coroutine9CoroutineE(self, idx, _curr);
          outer.psl = psl;
          outer.prev = self.tail;
          _M0MPC13set3Set20add__entry__to__tailGRPC35async8internal9coroutine9CoroutineE(self, idx, outer);
          return undefined;
        } else {
          _tmp$2 = psl + 1 | 0;
          _tmp$3 = idx + 1 & self.capacity_mask;
          continue;
        }
      }
    }
  }
  function _M0MPC13set3Set4growGRPC35async8internal9coroutine9CoroutineE(self) {
    const old_head = self.head;
    const new_capacity = self.capacity << 1;
    self.entries = $make_array_len_and_init(new_capacity, undefined);
    self.capacity = new_capacity;
    self.capacity_mask = new_capacity - 1 | 0;
    self.grow_at = _M0FPC13set21calc__grow__threshold(self.capacity);
    self.size = 0;
    self.head = undefined;
    self.tail = -1;
    let _tmp$2 = old_head;
    while (true) {
      const x = _tmp$2;
      if (x === undefined) {
        return;
      } else {
        const _Some = x;
        const _e = _Some;
        const next_in_chain = _e.next;
        _e.next = undefined;
        _M0MPC13set3Set20rehash__place__entryGRPC35async8internal9coroutine9CoroutineE(self, _e);
        _tmp$2 = next_in_chain;
        continue;
      }
    }
  }
  function _M0MPC13set3Set15add__with__hashGRPC35async8internal9coroutine9CoroutineE(self, key, hash) {
    let idx;
    let psl;
    _L: {
      let _tmp$2 = 0;
      let _tmp$3 = hash & self.capacity_mask;
      while (true) {
        const psl$2 = _tmp$2;
        const idx$2 = _tmp$3;
        const _bind$3 = self.entries[idx$2];
        if (_bind$3 === undefined) {
          if (self.size >= self.grow_at) {
            _M0MPC13set3Set4growGRPC35async8internal9coroutine9CoroutineE(self);
            _tmp$2 = 0;
            _tmp$3 = hash & self.capacity_mask;
            continue;
          }
          idx = idx$2;
          psl = psl$2;
          break _L;
        } else {
          const _Some = _bind$3;
          const _curr_entry = _Some;
          let _tmp$4;
          if (_curr_entry.hash === hash) {
            const _p$2 = _curr_entry.key;
            _tmp$4 = _p$2.coro_id === key.coro_id;
          } else {
            _tmp$4 = false;
          }
          if (_tmp$4) {
            return undefined;
          }
          if (psl$2 > _curr_entry.psl) {
            if (self.size >= self.grow_at) {
              _M0MPC13set3Set4growGRPC35async8internal9coroutine9CoroutineE(self);
              _tmp$2 = 0;
              _tmp$3 = hash & self.capacity_mask;
              continue;
            }
            _M0MPC13set3Set10push__awayGRPC35async8internal9coroutine9CoroutineE(self, idx$2, _curr_entry);
            idx = idx$2;
            psl = psl$2;
            break _L;
          }
          _tmp$2 = psl$2 + 1 | 0;
          _tmp$3 = idx$2 + 1 & self.capacity_mask;
          continue;
        }
      }
    }
    const _bind$3 = self.tail;
    const _bind$4 = undefined;
    const entry = new _M0TPC13set5EntryGRPC35async8internal9coroutine9CoroutineE(_bind$3, _bind$4, psl, hash, key);
    _M0MPC13set3Set20add__entry__to__tailGRPC35async8internal9coroutine9CoroutineE(self, idx, entry);
  }
  function _M0MPC13set3Set15add__with__hashGRP411moonbitlang5async8internal9coroutine9CoroutineE(self, key, hash) {
    let idx;
    let psl;
    _L: {
      let _tmp$2 = 0;
      let _tmp$3 = hash & self.capacity_mask;
      while (true) {
        const psl$2 = _tmp$2;
        const idx$2 = _tmp$3;
        const _bind$3 = self.entries[idx$2];
        if (_bind$3 === undefined) {
          if (self.size >= self.grow_at) {
            _M0MPC13set3Set4growGRPC35async8internal9coroutine9CoroutineE(self);
            _tmp$2 = 0;
            _tmp$3 = hash & self.capacity_mask;
            continue;
          }
          idx = idx$2;
          psl = psl$2;
          break _L;
        } else {
          const _Some = _bind$3;
          const _curr_entry = _Some;
          let _tmp$4;
          if (_curr_entry.hash === hash) {
            const _p$2 = _curr_entry.key;
            _tmp$4 = _p$2.coro_id === key.coro_id;
          } else {
            _tmp$4 = false;
          }
          if (_tmp$4) {
            return undefined;
          }
          if (psl$2 > _curr_entry.psl) {
            if (self.size >= self.grow_at) {
              _M0MPC13set3Set4growGRPC35async8internal9coroutine9CoroutineE(self);
              _tmp$2 = 0;
              _tmp$3 = hash & self.capacity_mask;
              continue;
            }
            _M0MPC13set3Set10push__awayGRPC35async8internal9coroutine9CoroutineE(self, idx$2, _curr_entry);
            idx = idx$2;
            psl = psl$2;
            break _L;
          }
          _tmp$2 = psl$2 + 1 | 0;
          _tmp$3 = idx$2 + 1 & self.capacity_mask;
          continue;
        }
      }
    }
    const _bind$3 = self.tail;
    const _bind$4 = undefined;
    const entry = new _M0TPC13set5EntryGRP411moonbitlang5async8internal9coroutine9CoroutineE(_bind$3, _bind$4, psl, hash, key);
    _M0MPC13set3Set20add__entry__to__tailGRPC35async8internal9coroutine9CoroutineE(self, idx, entry);
  }
  function _M0MPC13set3Set6insertGRPC35async8internal9coroutine9CoroutineE(self, key) {
    _M0MPC13set3Set15add__with__hashGRPC35async8internal9coroutine9CoroutineE(self, key, _M0IP016_24default__implPB4Hash4hashGRPC35async8internal9coroutine9CoroutineE(key));
  }
  function _M0MPC13set3Set6insertGRP411moonbitlang5async8internal9coroutine9CoroutineE(self, key) {
    _M0MPC13set3Set15add__with__hashGRP411moonbitlang5async8internal9coroutine9CoroutineE(self, key, _M0IP016_24default__implPB4Hash4hashGRP411moonbitlang5async8internal9coroutine9CoroutineE(key));
  }
  function _M0MPC13set3Set3SetGRPC35async8internal9coroutine9CoroutineE(arr, capacity) {
    const length = arr.end - arr.start | 0;
    let capacity$2;
    if (capacity === undefined) {
      capacity$2 = length === 0 ? 8 : _M0FPC13set21capacity__for__length(length);
    } else {
      const _Some = capacity;
      const _capacity = _Some;
      capacity$2 = _capacity >= 0 ? _M0FPC13set21capacity__for__length(_capacity > length ? _capacity : length) : $panic("capacity must be non-negative");
    }
    const m = _M0FPC13set8new__setGRPC35async8internal9coroutine9CoroutineE(capacity$2);
    const _bind$3 = arr.end - arr.start | 0;
    let _tmp$2 = 0;
    while (true) {
      const _ = _tmp$2;
      if (_ < _bind$3) {
        const e = arr.buf[arr.start + _ | 0];
        _M0MPC13set3Set6insertGRPC35async8internal9coroutine9CoroutineE(m, e);
        _tmp$2 = _ + 1 | 0;
        continue;
      } else {
        break;
      }
    }
    return m;
  }
  function _M0MPC13set3Set3SetGRP411moonbitlang5async8internal9coroutine9CoroutineE(arr, capacity) {
    const length = arr.end - arr.start | 0;
    let capacity$2;
    if (capacity === undefined) {
      capacity$2 = length === 0 ? 8 : _M0FPC13set21capacity__for__length(length);
    } else {
      const _Some = capacity;
      const _capacity = _Some;
      capacity$2 = _capacity >= 0 ? _M0FPC13set21capacity__for__length(_capacity > length ? _capacity : length) : $panic("capacity must be non-negative");
    }
    const m = _M0FPC13set8new__setGRPC35async8internal9coroutine9CoroutineE(capacity$2);
    const _bind$3 = arr.end - arr.start | 0;
    let _tmp$2 = 0;
    while (true) {
      const _ = _tmp$2;
      if (_ < _bind$3) {
        const e = arr.buf[arr.start + _ | 0];
        _M0MPC13set3Set6insertGRP411moonbitlang5async8internal9coroutine9CoroutineE(m, e);
        _tmp$2 = _ + 1 | 0;
        continue;
      } else {
        break;
      }
    }
    return m;
  }
  function _M0MPC13set3Set13remove__entryGRP411moonbitlang5async8internal9coroutine9CoroutineE(self, entry) {
    const _bind$3 = entry.prev;
    if (_bind$3 === -1) {
      self.head = entry.next;
    } else {
      const _tmp$2 = self.entries;
      const _p$2 = _bind$3 >>> 0 < _tmp$2.length ? _tmp$2[_bind$3] : $oob();
      let _tmp$3;
      if (_p$2 === undefined) {
        _tmp$3 = $panic();
      } else {
        const _p$3 = _p$2;
        _tmp$3 = _p$3;
      }
      _tmp$3.next = entry.next;
    }
    const _bind$4 = entry.next;
    if (_bind$4 === undefined) {
      self.tail = entry.prev;
      return;
    } else {
      const _Some = _bind$4;
      const _next = _Some;
      _next.prev = entry.prev;
      return;
    }
  }
  function _M0MPC13set3Set11shift__backGRP411moonbitlang5async8internal9coroutine9CoroutineE(self, idx) {
    let _tmp$2 = idx;
    while (true) {
      const cur = _tmp$2;
      const next = cur + 1 & self.capacity_mask;
      _L: {
        const _bind$3 = self.entries[next];
        if (_bind$3 === undefined) {
          break _L;
        } else {
          const _Some = _bind$3;
          const _x = _Some;
          const _x$2 = _x.psl;
          if (_x$2 === 0) {
            break _L;
          } else {
            _x.psl = _x.psl - 1 | 0;
            _M0MPC13set3Set10set__entryGRPC35async8internal9coroutine9CoroutineE(self, _x, cur);
            _tmp$2 = next;
            continue;
          }
        }
      }
      self.entries[cur] = undefined;
      return;
    }
  }
  function _M0MPC13set3Set6removeGRP411moonbitlang5async8internal9coroutine9CoroutineE(self, key) {
    const hash = _M0IP016_24default__implPB4Hash4hashGRP411moonbitlang5async8internal9coroutine9CoroutineE(key);
    let _tmp$2 = 0;
    let _tmp$3 = hash & self.capacity_mask;
    while (true) {
      const i = _tmp$2;
      const idx = _tmp$3;
      const _bind$3 = self.entries[idx];
      if (_bind$3 === undefined) {
        return;
      } else {
        const _Some = _bind$3;
        const _entry = _Some;
        let _tmp$4;
        if (_entry.hash === hash) {
          const _p$2 = _entry.key;
          _tmp$4 = _p$2.coro_id === key.coro_id;
        } else {
          _tmp$4 = false;
        }
        if (_tmp$4) {
          _M0MPC13set3Set13remove__entryGRP411moonbitlang5async8internal9coroutine9CoroutineE(self, _entry);
          _M0MPC13set3Set11shift__backGRP411moonbitlang5async8internal9coroutine9CoroutineE(self, idx);
          self.size = self.size - 1 | 0;
          return;
        }
        if (i > _entry.psl) {
          return;
        }
        _tmp$2 = i + 1 | 0;
        _tmp$3 = idx + 1 & self.capacity_mask;
        continue;
      }
    }
  }
  function _M0MPC13set3Set4iterGRP411moonbitlang5async8internal9coroutine9CoroutineE(self) {
    const curr_entry = new _M0TPB8MutLocalGORPC13set5EntryGRP411moonbitlang5async8internal9coroutine9CoroutineEE(self.head);
    const len = self.size;
    const remaining = new _M0TPB8MutLocalGiE(len);
    return _M0MPB4Iter4IterGRP411moonbitlang5async8internal9coroutine9CoroutineE(() => {
      _L: {
        if (remaining.val > 0) {
          const _bind$3 = curr_entry.val;
          if (_bind$3 === undefined) {
            break _L;
          } else {
            const _Some = _bind$3;
            const _x = _Some;
            const _key = _x.key;
            const _next = _x.next;
            curr_entry.val = _next;
            remaining.val = remaining.val - 1 | 0;
            return _key;
          }
        } else {
          break _L;
        }
      }
      return undefined;
    }, len);
  }
  function _M0IPC35async8internal9coroutine9CoroutinePB4Hash13hash__combine(self, hasher) {
    _M0IPC13int3IntPB4Hash13hash__combine(self.coro_id, hasher);
  }
  function _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(x) {
    return new _M0TPC13ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(x);
  }
  function _M0FP411moonbitlang5async8internal9coroutine18current__coroutine() {
    const _p$2 = _M0FP411moonbitlang5async8internal9coroutine9scheduler.curr_coro;
    if (_p$2 === undefined) {
      return $panic();
    } else {
      const _p$3 = _p$2;
      return _p$3;
    }
  }
  function _M0FP411moonbitlang5async8internal9coroutine29has__immediately__ready__task() {
    const _p$2 = _M0FP411moonbitlang5async8internal9coroutine9scheduler.run_later;
    return !(_p$2.len === 0);
  }
  function _M0FP411moonbitlang5async8internal9coroutine10reschedule() {
    const _p$2 = _M0FP411moonbitlang5async8internal9coroutine9scheduler.run_later;
    const n = _p$2.len;
    let _tmp$2 = 0;
    while (true) {
      const _ = _tmp$2;
      if (_ < n) {
        const _bind$3 = _M0MPC15deque5Deque10pop__frontGRP411moonbitlang5async8internal9coroutine9CoroutineE(_M0FP411moonbitlang5async8internal9coroutine9scheduler.run_later);
        if (_bind$3 === undefined) {
          return;
        } else {
          const _Some = _bind$3;
          const _coro = _Some;
          _coro.ready = false;
          const _bind$4 = _coro.state;
          if (_bind$4.$tag === 4) {
            const _Suspend = _bind$4;
            const _cont = _Suspend._0;
            _coro.state = _M0DTP411moonbitlang5async8internal9coroutine5State7Running__;
            const last_coro = _M0FP411moonbitlang5async8internal9coroutine9scheduler.curr_coro;
            _M0FP411moonbitlang5async8internal9coroutine9scheduler.curr_coro = _coro;
            if (_coro.cancelled && !_coro.shielded) {
              _cont(1);
            } else {
              _cont(0);
            }
            _M0FP411moonbitlang5async8internal9coroutine9scheduler.curr_coro = last_coro;
          }
        }
        _tmp$2 = _ + 1 | 0;
        continue;
      } else {
        return;
      }
    }
  }
  function _M0IP411moonbitlang5async8internal9coroutine9CoroutinePB4Hash13hash__combine(self, hasher) {
    _M0IPC13int3IntPB4Hash13hash__combine(self.coro_id, hasher);
  }
  function _M0MP411moonbitlang5async8internal9coroutine9Coroutine4wake(self) {
    if (!self.ready) {
      const _bind$3 = self.state;
      if (_bind$3.$tag === 4) {
        self.ready = true;
        _M0MPC15deque5Deque10push__backGRP411moonbitlang5async8internal9coroutine9CoroutineE(_M0FP411moonbitlang5async8internal9coroutine9scheduler.run_later, self);
        return;
      } else {
        return;
      }
    } else {
      return;
    }
  }
  function _M0MP411moonbitlang5async8internal9coroutine9Coroutine6cancel(self) {
    self.cancelled = true;
    if (!self.shielded) {
      _M0MP411moonbitlang5async8internal9coroutine9Coroutine4wake(self);
      return;
    } else {
      return;
    }
  }
  function _M0FP411moonbitlang5async8internal9coroutine22suspend__check__cancel(_cont) {
    const _bind$3 = _M0FP411moonbitlang5async8internal9coroutine9scheduler.curr_coro;
    if (_bind$3 === undefined) {
      return $panic();
    } else {
      const _Some = _bind$3;
      const _coro = _Some;
      if (_coro.cancelled && !_coro.shielded) {
        return _M0FP411moonbitlang5async8internal9coroutine22suspend__check__cancelN6constrS419;
      }
      const _bind$4 = _coro.state;
      if (_bind$4.$tag === 3) {
        _coro.state = new _M0DTP411moonbitlang5async8internal9coroutine5State7Suspend(_cont);
      } else {
        $panic();
      }
      return undefined;
    }
  }
  function _M0FP411moonbitlang5async8internal9coroutine7suspendN16_2aasync__driverS425(_state) {
    const _State_0 = _state;
    const _cont_param = _State_0._0;
    if (_cont_param === 0) {
      return new _M0DTPC16result6ResultGOuRPB9CancelledE2Ok(undefined);
    } else {
      return new _M0DTPC16result6ResultGOuRPB9CancelledE3Err(_M0DTPC15error5Error52moonbitlang_2fcore_2fbuiltin_2eCancelled_2eCancelled__);
    }
  }
  function _M0FP411moonbitlang5async8internal9coroutine7suspend(_cont, _err_cont) {
    const _bind$3 = _M0FP411moonbitlang5async8internal9coroutine22suspend__check__cancel((_cont_param) => {
      let _err;
      _L: {
        const _bind$4 = _M0FP411moonbitlang5async8internal9coroutine7suspendN16_2aasync__driverS425(new _M0DTP411moonbitlang5async8internal9coroutine55_24moonbitlang_2fasync_2finternal_2fcoroutine_2esuspendL5StateS2378State__0(_cont_param));
        let _bind$5;
        if (_bind$4.$tag === 1) {
          const _ok = _bind$4;
          _bind$5 = _ok._0;
        } else {
          const _err$2 = _bind$4;
          _err = _err$2._0;
          break _L;
        }
        if (_bind$5 === -1) {
          return;
        } else {
          const _Some = _bind$5;
          const _payload = _Some;
          _cont(_payload);
          return;
        }
      }
      _err_cont(_err);
    });
    if (_bind$3 === undefined) {
      return new _M0DTPC16result6ResultGOuRPB9CancelledE2Ok(-1);
    } else {
      const _Some = _bind$3;
      const _payload = _Some;
      return _M0FP411moonbitlang5async8internal9coroutine7suspendN16_2aasync__driverS425(new _M0DTP411moonbitlang5async8internal9coroutine55_24moonbitlang_2fasync_2finternal_2fcoroutine_2esuspendL5StateS2378State__0(_payload));
    }
  }
  function _M0FP411moonbitlang5async8internal9coroutine5spawnN16_2aasync__driverS439(_state) {
    let _tmp$2 = _state;
    _L: while (true) {
      const _state$2 = _tmp$2;
      switch (_state$2.$tag) {
        case 0: {
          const _State_0 = _state$2;
          const coro = _State_0._1;
          const _it = _M0MPC13set3Set4iterGRP411moonbitlang5async8internal9coroutine9CoroutineE(coro.downstream);
          while (true) {
            const _bind$3 = _M0MPB4Iter4nextGRP411moonbitlang5async8internal9coroutine9CoroutineE(_it);
            if (_bind$3 === undefined) {
              break;
            } else {
              const _Some = _bind$3;
              const _coro = _Some;
              _M0MP411moonbitlang5async8internal9coroutine9Coroutine4wake(_coro);
              continue;
            }
          }
          return _M0MPC13set3Set6removeGRP411moonbitlang5async8internal9coroutine9CoroutineE(_M0FP411moonbitlang5async8internal9coroutine9scheduler.all_coros, coro);
        }
        case 1: {
          const _$42$try$47$98 = _state$2;
          const coro$2 = _$42$try$47$98._1;
          const _try_err = _$42$try$47$98._0;
          coro$2.state = new _M0DTP411moonbitlang5async8internal9coroutine5State4Fail(_try_err);
          _tmp$2 = new _M0DTP411moonbitlang5async8internal9coroutine59_24moonbitlang_2fasync_2finternal_2fcoroutine_2espawn_2erunL5StateS2708State__0(undefined, coro$2);
          continue _L;
        }
        case 2: {
          const _State_2 = _state$2;
          const coro$3 = _State_2._1;
          const _bind$3 = coro$3.state;
          if (_bind$3.$tag === 3) {
            coro$3.state = _M0DTP411moonbitlang5async8internal9coroutine5State4Done__;
            _tmp$2 = new _M0DTP411moonbitlang5async8internal9coroutine59_24moonbitlang_2fasync_2finternal_2fcoroutine_2espawn_2erunL5StateS2708State__0(undefined, coro$3);
            continue _L;
          } else {
            _tmp$2 = new _M0DTP411moonbitlang5async8internal9coroutine59_24moonbitlang_2fasync_2finternal_2fcoroutine_2espawn_2erunL5StateS2708State__0(undefined, coro$3);
            continue _L;
          }
        }
        default: {
          const _$42$cancellation_handler$47$101 = _state$2;
          const coro$4 = _$42$cancellation_handler$47$101._1;
          const _err = _$42$cancellation_handler$47$101._0;
          if (_err.$tag === 2) {
            coro$4.state = _M0DTP411moonbitlang5async8internal9coroutine5State9Cancelled__;
            _tmp$2 = new _M0DTP411moonbitlang5async8internal9coroutine59_24moonbitlang_2fasync_2finternal_2fcoroutine_2espawn_2erunL5StateS2708State__2(undefined, coro$4);
            continue _L;
          } else {
            _tmp$2 = new _M0DTP411moonbitlang5async8internal9coroutine59_24moonbitlang_2fasync_2finternal_2fcoroutine_2espawn_2erunL5StateS27011_2atry_2f98(_err, coro$4);
            continue _L;
          }
        }
      }
    }
  }
  function _M0FP411moonbitlang5async8internal9coroutine5spawn(f, loc) {
    _M0FP411moonbitlang5async8internal9coroutine9scheduler.coro_id = _M0FP411moonbitlang5async8internal9coroutine9scheduler.coro_id + 1 | 0;
    const _bind$3 = _M0DTP411moonbitlang5async8internal9coroutine5State7Running__;
    const _bind$4 = [];
    const _bind$5 = _M0MPC13set3Set3SetGRP411moonbitlang5async8internal9coroutine9CoroutineE(new _M0TPB9ArrayViewGRP411moonbitlang5async8internal9coroutine9CoroutineE(_bind$4, 0, 0), undefined);
    const _bind$6 = _M0FP411moonbitlang5async8internal9coroutine9scheduler.coro_id;
    const coro = new _M0TP411moonbitlang5async8internal9coroutine9Coroutine(_bind$6, _bind$3, false, false, true, _bind$5, loc);
    const run = (_discard_) => {
      let _err;
      _L: {
        _L$2: {
          const _bind$7 = f((_cont_param) => {
            const _bind$8 = _M0FP411moonbitlang5async8internal9coroutine5spawnN16_2aasync__driverS439(new _M0DTP411moonbitlang5async8internal9coroutine59_24moonbitlang_2fasync_2finternal_2fcoroutine_2espawn_2erunL5StateS2708State__2(_cont_param, coro));
            if (_bind$8 === -1) {
              return;
            } else {
              return;
            }
          }, (_cont_param) => {
            const _bind$8 = _M0FP411moonbitlang5async8internal9coroutine5spawnN16_2aasync__driverS439(new _M0DTP411moonbitlang5async8internal9coroutine59_24moonbitlang_2fasync_2finternal_2fcoroutine_2espawn_2erunL5StateS27030_2acancellation__handler_2f101(_cont_param, coro));
            if (_bind$8 === -1) {
              return;
            } else {
              return;
            }
          });
          let _bind$8;
          if (_bind$7.$tag === 1) {
            const _ok = _bind$7;
            _bind$8 = _ok._0;
          } else {
            const _err$2 = _bind$7;
            _err = _err$2._0;
            break _L$2;
          }
          if (_bind$8 === -1) {
          } else {
            const _Some = _bind$8;
            const _payload = _Some;
            _M0FP411moonbitlang5async8internal9coroutine5spawnN16_2aasync__driverS439(new _M0DTP411moonbitlang5async8internal9coroutine59_24moonbitlang_2fasync_2finternal_2fcoroutine_2espawn_2erunL5StateS2708State__2(_payload, coro));
          }
          break _L;
        }
        _M0FP411moonbitlang5async8internal9coroutine5spawnN16_2aasync__driverS439(new _M0DTP411moonbitlang5async8internal9coroutine59_24moonbitlang_2fasync_2finternal_2fcoroutine_2espawn_2erunL5StateS27030_2acancellation__handler_2f101(_err, coro));
      }
    };
    coro.state = new _M0DTP411moonbitlang5async8internal9coroutine5State7Suspend(run);
    _M0MPC15deque5Deque10push__backGRP411moonbitlang5async8internal9coroutine9CoroutineE(_M0FP411moonbitlang5async8internal9coroutine9scheduler.run_later, coro);
    _M0MPC13set3Set6insertGRP411moonbitlang5async8internal9coroutine9CoroutineE(_M0FP411moonbitlang5async8internal9coroutine9scheduler.all_coros, coro);
    return coro;
  }
  function _M0FP411moonbitlang5async8internal9coroutine21protect__from__cancelN16_2aasync__driverS479GuE(_state) {
    let _tmp$2 = _state;
    _L: while (true) {
      const _state$2 = _tmp$2;
      switch (_state$2.$tag) {
        case 0: {
          const _$42$cancellation_handler$47$167 = _state$2;
          const _err = _$42$cancellation_handler$47$167._0;
          if (_err.$tag === 2) {
            return new _M0DTPC16result6ResultGOuRPC15error5ErrorE2Ok($panic());
          } else {
            return new _M0DTPC16result6ResultGOuRPC15error5ErrorE3Err(_err);
          }
        }
        case 1: {
          const _$42$defer_try$47$162 = _state$2;
          const _defer = _$42$defer_try$47$162._1;
          const _err$2 = _$42$defer_try$47$162._0;
          _defer();
          _tmp$2 = new _M0DTP411moonbitlang5async8internal9coroutine69_24moonbitlang_2fasync_2finternal_2fcoroutine_2eprotect__from__cancelL5StateS324GuE30_2acancellation__handler_2f167(_err$2);
          continue _L;
        }
        default: {
          const _State_2 = _state$2;
          const _defer$2 = _State_2._1;
          const _cont_param = _State_2._0;
          _defer$2();
          return new _M0DTPC16result6ResultGOuRPC15error5ErrorE2Ok(_cont_param);
        }
      }
    }
  }
  function _M0FP411moonbitlang5async8internal9coroutine21protect__from__cancelGuE(f, _cont, _err_cont) {
    const _bind$3 = _M0FP411moonbitlang5async8internal9coroutine9scheduler.curr_coro;
    if (_bind$3 === undefined) {
      return new _M0DTPC16result6ResultGOuRPC15error5ErrorE2Ok($panic());
    } else {
      const _Some = _bind$3;
      const _coro = _Some;
      if (_coro.shielded) {
        let _err;
        _L: {
          const _bind$4 = f(_cont, (_cont_param) => {
            let _err$2;
            _L$2: {
              const _bind$5 = _M0FP411moonbitlang5async8internal9coroutine21protect__from__cancelN16_2aasync__driverS479GuE(new _M0DTP411moonbitlang5async8internal9coroutine69_24moonbitlang_2fasync_2finternal_2fcoroutine_2eprotect__from__cancelL5StateS324GuE30_2acancellation__handler_2f167(_cont_param));
              let _bind$6;
              if (_bind$5.$tag === 1) {
                const _ok = _bind$5;
                _bind$6 = _ok._0;
              } else {
                const _err$3 = _bind$5;
                _err$2 = _err$3._0;
                break _L$2;
              }
              if (_bind$6 === -1) {
                return;
              } else {
                const _Some$2 = _bind$6;
                const _payload = _Some$2;
                _cont(_payload);
                return;
              }
            }
            _err_cont(_err$2);
          });
          let _bind$5;
          if (_bind$4.$tag === 1) {
            const _ok = _bind$4;
            _bind$5 = _ok._0;
          } else {
            const _err$2 = _bind$4;
            _err = _err$2._0;
            break _L;
          }
          if (_bind$5 === -1) {
            return new _M0DTPC16result6ResultGOuRPC15error5ErrorE2Ok(-1);
          } else {
            const _Some$2 = _bind$5;
            const _payload = _Some$2;
            return new _M0DTPC16result6ResultGOuRPC15error5ErrorE2Ok(_payload);
          }
        }
        return _M0FP411moonbitlang5async8internal9coroutine21protect__from__cancelN16_2aasync__driverS479GuE(new _M0DTP411moonbitlang5async8internal9coroutine69_24moonbitlang_2fasync_2finternal_2fcoroutine_2eprotect__from__cancelL5StateS324GuE30_2acancellation__handler_2f167(_err));
      } else {
        _coro.shielded = true;
        const _defer = () => {
          _coro.shielded = false;
        };
        let _err;
        _L: {
          const _bind$4 = f((_cont_param) => {
            let _err$2;
            _L$2: {
              const _bind$5 = _M0FP411moonbitlang5async8internal9coroutine21protect__from__cancelN16_2aasync__driverS479GuE(new _M0DTP411moonbitlang5async8internal9coroutine69_24moonbitlang_2fasync_2finternal_2fcoroutine_2eprotect__from__cancelL5StateS324GuE8State__2(_cont_param, _defer));
              let _bind$6;
              if (_bind$5.$tag === 1) {
                const _ok = _bind$5;
                _bind$6 = _ok._0;
              } else {
                const _err$3 = _bind$5;
                _err$2 = _err$3._0;
                break _L$2;
              }
              if (_bind$6 === -1) {
                return;
              } else {
                const _Some$2 = _bind$6;
                const _payload = _Some$2;
                _cont(_payload);
                return;
              }
            }
            _err_cont(_err$2);
          }, (_cont_param) => {
            let _err$2;
            _L$2: {
              const _bind$5 = _M0FP411moonbitlang5async8internal9coroutine21protect__from__cancelN16_2aasync__driverS479GuE(new _M0DTP411moonbitlang5async8internal9coroutine69_24moonbitlang_2fasync_2finternal_2fcoroutine_2eprotect__from__cancelL5StateS324GuE19_2adefer__try_2f162(_cont_param, _defer));
              let _bind$6;
              if (_bind$5.$tag === 1) {
                const _ok = _bind$5;
                _bind$6 = _ok._0;
              } else {
                const _err$3 = _bind$5;
                _err$2 = _err$3._0;
                break _L$2;
              }
              if (_bind$6 === -1) {
                return;
              } else {
                const _Some$2 = _bind$6;
                const _payload = _Some$2;
                _cont(_payload);
                return;
              }
            }
            _err_cont(_err$2);
          });
          let _bind$5;
          if (_bind$4.$tag === 1) {
            const _ok = _bind$4;
            _bind$5 = _ok._0;
          } else {
            const _err$2 = _bind$4;
            _err = _err$2._0;
            break _L;
          }
          if (_bind$5 === -1) {
            return new _M0DTPC16result6ResultGOuRPC15error5ErrorE2Ok(-1);
          } else {
            const _Some$2 = _bind$5;
            const _payload = _Some$2;
            return _M0FP411moonbitlang5async8internal9coroutine21protect__from__cancelN16_2aasync__driverS479GuE(new _M0DTP411moonbitlang5async8internal9coroutine69_24moonbitlang_2fasync_2finternal_2fcoroutine_2eprotect__from__cancelL5StateS324GuE8State__2(_payload, _defer));
          }
        }
        return _M0FP411moonbitlang5async8internal9coroutine21protect__from__cancelN16_2aasync__driverS479GuE(new _M0DTP411moonbitlang5async8internal9coroutine69_24moonbitlang_2fasync_2finternal_2fcoroutine_2eprotect__from__cancelL5StateS324GuE19_2adefer__try_2f162(_err, _defer));
      }
    }
  }
  function _M0FP411moonbitlang5async8internal9coroutine20handle__cancellationN16_2aasync__driverS521GRP319moonbit_2dcommunity7rabbita2js5ValueE(_state) {
    if (_state.$tag === 0) {
      const _$42$cancellation_handler$47$176 = _state;
      const _err = _$42$cancellation_handler$47$176._0;
      if (_err.$tag === 2) {
        return new _M0DTPC16result6ResultGOORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok(_M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4None__);
      } else {
        return new _M0DTPC16result6ResultGOORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE3Err(_err);
      }
    } else {
      const _State_1 = _state;
      const _cont_param = _State_1._0;
      return new _M0DTPC16result6ResultGOORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok(new _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4Some(_cont_param));
    }
  }
  function _M0FP411moonbitlang5async8internal9coroutine20handle__cancellationGRP319moonbit_2dcommunity7rabbita2js5ValueE(f, _cont, _err_cont) {
    let _err;
    _L: {
      const _bind$3 = f((_cont_param) => {
        let _err$2;
        _L$2: {
          const _bind$4 = _M0FP411moonbitlang5async8internal9coroutine20handle__cancellationN16_2aasync__driverS521GRP319moonbit_2dcommunity7rabbita2js5ValueE(new _M0DTP411moonbitlang5async8internal9coroutine68_24moonbitlang_2fasync_2finternal_2fcoroutine_2ehandle__cancellationL5StateS358GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__1(_cont_param));
          let _bind$5;
          if (_bind$4.$tag === 1) {
            const _ok = _bind$4;
            _bind$5 = _ok._0;
          } else {
            const _err$3 = _bind$4;
            _err$2 = _err$3._0;
            break _L$2;
          }
          if (_bind$5 === undefined) {
            return;
          } else {
            const _Some = _bind$5;
            const _payload = _Some;
            _cont(_payload);
            return;
          }
        }
        _err_cont(_err$2);
      }, (_cont_param) => {
        let _err$2;
        _L$2: {
          const _bind$4 = _M0FP411moonbitlang5async8internal9coroutine20handle__cancellationN16_2aasync__driverS521GRP319moonbit_2dcommunity7rabbita2js5ValueE(new _M0DTP411moonbitlang5async8internal9coroutine68_24moonbitlang_2fasync_2finternal_2fcoroutine_2ehandle__cancellationL5StateS358GRP319moonbit_2dcommunity7rabbita2js5ValueE30_2acancellation__handler_2f176(_cont_param));
          let _bind$5;
          if (_bind$4.$tag === 1) {
            const _ok = _bind$4;
            _bind$5 = _ok._0;
          } else {
            const _err$3 = _bind$4;
            _err$2 = _err$3._0;
            break _L$2;
          }
          if (_bind$5 === undefined) {
            return;
          } else {
            const _Some = _bind$5;
            const _payload = _Some;
            _cont(_payload);
            return;
          }
        }
        _err_cont(_err$2);
      });
      let _tmp$2;
      if (_bind$3.$tag === 1) {
        const _ok = _bind$3;
        _tmp$2 = _ok._0;
      } else {
        const _err$2 = _bind$3;
        _err = _err$2._0;
        break _L;
      }
      const _tmp$3 = _tmp$2;
      if (_tmp$3.$tag === 1) {
        const _Some = _tmp$3;
        const _payload = _Some._0;
        return _M0FP411moonbitlang5async8internal9coroutine20handle__cancellationN16_2aasync__driverS521GRP319moonbit_2dcommunity7rabbita2js5ValueE(new _M0DTP411moonbitlang5async8internal9coroutine68_24moonbitlang_2fasync_2finternal_2fcoroutine_2ehandle__cancellationL5StateS358GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__1(_payload));
      } else {
        return new _M0DTPC16result6ResultGOORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok(undefined);
      }
    }
    return _M0FP411moonbitlang5async8internal9coroutine20handle__cancellationN16_2aasync__driverS521GRP319moonbit_2dcommunity7rabbita2js5ValueE(new _M0DTP411moonbitlang5async8internal9coroutine68_24moonbitlang_2fasync_2finternal_2fcoroutine_2ehandle__cancellationL5StateS358GRP319moonbit_2dcommunity7rabbita2js5ValueE30_2acancellation__handler_2f176(_err));
  }
  function _M0FP411moonbitlang5async8internal11event__loop10reschedule() {
    const _p$2 = _M0FP411moonbitlang5async8internal9coroutine9scheduler.all_coros;
    if (!(_p$2.size === 0)) {
      _M0FP411moonbitlang5async8internal9coroutine10reschedule();
      if (_M0FP411moonbitlang5async8internal9coroutine29has__immediately__ready__task()) {
        _M0FP411moonbitlang5async8internal11event__loop12set__timeout(0, _M0FP411moonbitlang5async8internal11event__loop10reschedule);
        return;
      } else {
        return;
      }
    } else {
      return;
    }
  }
  function _M0MP311moonbitlang5async9js__async7Promise4waitN16_2aasync__driverS544GRP319moonbit_2dcommunity7rabbita2js5ValueE(_state) {
    let _tmp$2 = _state;
    _L: while (true) {
      const _state$2 = _tmp$2;
      switch (_state$2.$tag) {
        case 0: {
          const _$42$defer_try$47$94 = _state$2;
          const _defer = _$42$defer_try$47$94._1;
          const _err = _$42$defer_try$47$94._0;
          _defer();
          return new _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE3Err(_err);
        }
        case 1: {
          const _State_1 = _state$2;
          const _defer$2 = _State_1._2;
          const waiter = _State_1._1;
          const _bind$3 = waiter.err;
          let _defer_result;
          if (_bind$3 === undefined) {
            _defer_result = _M0MPC16option6Option6unwrapGRP319moonbit_2dcommunity7rabbita2js5ValueE(waiter.ret);
          } else {
            const _Some = _bind$3;
            const _err$2 = _Some;
            _tmp$2 = new _M0DTP311moonbitlang5async9js__async54_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3awaitL5StateS178GRP319moonbit_2dcommunity7rabbita2js5ValueE18_2adefer__try_2f94(_err$2, _defer$2);
            continue _L;
          }
          _defer$2();
          return new _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok(new _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4Some(_defer_result));
        }
        default: {
          const _$42$defer_try$47$95 = _state$2;
          const _defer$3 = _$42$defer_try$47$95._2;
          const controller = _$42$defer_try$47$95._1;
          const _err$2 = _$42$defer_try$47$95._0;
          _M0MP311moonbitlang5async9js__async15AbortController5abort(controller);
          _tmp$2 = new _M0DTP311moonbitlang5async9js__async54_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3awaitL5StateS178GRP319moonbit_2dcommunity7rabbita2js5ValueE18_2adefer__try_2f94(_err$2, _defer$3);
          continue _L;
        }
      }
    }
  }
  function _M0MP311moonbitlang5async9js__async7Promise4waitGRP319moonbit_2dcommunity7rabbita2js5ValueE(promise, abort_controller, _cont, _err_cont) {
    const waiter = new _M0TP311moonbitlang5async9js__async13PromiseWaiterGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP411moonbitlang5async8internal9coroutine18current__coroutine(), _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4None__, undefined);
    const resolve = (value) => {
      waiter.ret = new _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4Some(value);
      const _bind$3 = waiter.coro;
      if (_bind$3 === undefined) {
        return;
      } else {
        const _Some = _bind$3;
        const _coro = _Some;
        _M0MP411moonbitlang5async8internal9coroutine9Coroutine4wake(_coro);
        _M0FP411moonbitlang5async8internal11event__loop10reschedule();
        return;
      }
    };
    const reject = (err) => {
      waiter.err = new _M0DTPC15error5Error51moonbitlang_2fasync_2fjs__async_2eJsError_2eJsError(err);
      const _bind$3 = waiter.coro;
      if (_bind$3 === undefined) {
        return;
      } else {
        const _Some = _bind$3;
        const _coro = _Some;
        _M0MP411moonbitlang5async8internal9coroutine9Coroutine4wake(_coro);
        _M0FP411moonbitlang5async8internal11event__loop10reschedule();
        return;
      }
    };
    _M0MP311moonbitlang5async9js__async7JsValue4then(promise, resolve, reject);
    const _defer = () => {
      waiter.coro = undefined;
    };
    if (abort_controller.$tag === 1) {
      const _Some = abort_controller;
      const _controller = _Some._0;
      let _err;
      _L: {
        const _bind$3 = _M0FP411moonbitlang5async8internal9coroutine7suspend((_cont_param) => {
          let _err$2;
          _L$2: {
            const _bind$4 = _M0MP311moonbitlang5async9js__async7Promise4waitN16_2aasync__driverS544GRP319moonbit_2dcommunity7rabbita2js5ValueE(new _M0DTP311moonbitlang5async9js__async54_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3awaitL5StateS178GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__1(_cont_param, waiter, _defer));
            let _tmp$2;
            if (_bind$4.$tag === 1) {
              const _ok = _bind$4;
              _tmp$2 = _ok._0;
            } else {
              const _err$3 = _bind$4;
              _err$2 = _err$3._0;
              break _L$2;
            }
            const _tmp$3 = _tmp$2;
            if (_tmp$3.$tag === 1) {
              const _Some$2 = _tmp$3;
              const _payload = _Some$2._0;
              _cont(_payload);
              return;
            } else {
              return;
            }
          }
          _err_cont(_err$2);
        }, (_cont_param) => {
          let _err$2;
          _L$2: {
            const _bind$4 = _M0MP311moonbitlang5async9js__async7Promise4waitN16_2aasync__driverS544GRP319moonbit_2dcommunity7rabbita2js5ValueE(new _M0DTP311moonbitlang5async9js__async54_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3awaitL5StateS178GRP319moonbit_2dcommunity7rabbita2js5ValueE18_2adefer__try_2f95(_cont_param, _controller, _defer));
            let _tmp$2;
            if (_bind$4.$tag === 1) {
              const _ok = _bind$4;
              _tmp$2 = _ok._0;
            } else {
              const _err$3 = _bind$4;
              _err$2 = _err$3._0;
              break _L$2;
            }
            const _tmp$3 = _tmp$2;
            if (_tmp$3.$tag === 1) {
              const _Some$2 = _tmp$3;
              const _payload = _Some$2._0;
              _cont(_payload);
              return;
            } else {
              return;
            }
          }
          _err_cont(_err$2);
        });
        let _bind$4;
        if (_bind$3.$tag === 1) {
          const _ok = _bind$3;
          _bind$4 = _ok._0;
        } else {
          const _err$2 = _bind$3;
          _err = _err$2._0;
          break _L;
        }
        if (_bind$4 === -1) {
          return new _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok(_M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4None__);
        } else {
          const _Some$2 = _bind$4;
          const _payload = _Some$2;
          return _M0MP311moonbitlang5async9js__async7Promise4waitN16_2aasync__driverS544GRP319moonbit_2dcommunity7rabbita2js5ValueE(new _M0DTP311moonbitlang5async9js__async54_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3awaitL5StateS178GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__1(_payload, waiter, _defer));
        }
      }
      return _M0MP311moonbitlang5async9js__async7Promise4waitN16_2aasync__driverS544GRP319moonbit_2dcommunity7rabbita2js5ValueE(new _M0DTP311moonbitlang5async9js__async54_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3awaitL5StateS178GRP319moonbit_2dcommunity7rabbita2js5ValueE18_2adefer__try_2f95(_err, _controller, _defer));
    } else {
      let _err;
      _L: {
        const _bind$3 = _M0FP411moonbitlang5async8internal9coroutine21protect__from__cancelGuE((_cont$2, _err_cont$2) => _M0FP411moonbitlang5async8internal9coroutine7suspend(_cont$2, _err_cont$2), (_cont_param) => {
          let _err$2;
          _L$2: {
            const _bind$4 = _M0MP311moonbitlang5async9js__async7Promise4waitN16_2aasync__driverS544GRP319moonbit_2dcommunity7rabbita2js5ValueE(new _M0DTP311moonbitlang5async9js__async54_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3awaitL5StateS178GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__1(_cont_param, waiter, _defer));
            let _tmp$2;
            if (_bind$4.$tag === 1) {
              const _ok = _bind$4;
              _tmp$2 = _ok._0;
            } else {
              const _err$3 = _bind$4;
              _err$2 = _err$3._0;
              break _L$2;
            }
            const _tmp$3 = _tmp$2;
            if (_tmp$3.$tag === 1) {
              const _Some = _tmp$3;
              const _payload = _Some._0;
              _cont(_payload);
              return;
            } else {
              return;
            }
          }
          _err_cont(_err$2);
        }, (_cont_param) => {
          let _err$2;
          _L$2: {
            const _bind$4 = _M0MP311moonbitlang5async9js__async7Promise4waitN16_2aasync__driverS544GRP319moonbit_2dcommunity7rabbita2js5ValueE(new _M0DTP311moonbitlang5async9js__async54_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3awaitL5StateS178GRP319moonbit_2dcommunity7rabbita2js5ValueE18_2adefer__try_2f94(_cont_param, _defer));
            let _tmp$2;
            if (_bind$4.$tag === 1) {
              const _ok = _bind$4;
              _tmp$2 = _ok._0;
            } else {
              const _err$3 = _bind$4;
              _err$2 = _err$3._0;
              break _L$2;
            }
            const _tmp$3 = _tmp$2;
            if (_tmp$3.$tag === 1) {
              const _Some = _tmp$3;
              const _payload = _Some._0;
              _cont(_payload);
              return;
            } else {
              return;
            }
          }
          _err_cont(_err$2);
        });
        let _bind$4;
        if (_bind$3.$tag === 1) {
          const _ok = _bind$3;
          _bind$4 = _ok._0;
        } else {
          const _err$2 = _bind$3;
          _err = _err$2._0;
          break _L;
        }
        if (_bind$4 === -1) {
          return new _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok(_M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4None__);
        } else {
          const _Some = _bind$4;
          const _payload = _Some;
          return _M0MP311moonbitlang5async9js__async7Promise4waitN16_2aasync__driverS544GRP319moonbit_2dcommunity7rabbita2js5ValueE(new _M0DTP311moonbitlang5async9js__async54_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3awaitL5StateS178GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__1(_payload, waiter, _defer));
        }
      }
      return _M0MP311moonbitlang5async9js__async7Promise4waitN16_2aasync__driverS544GRP319moonbit_2dcommunity7rabbita2js5ValueE(new _M0DTP311moonbitlang5async9js__async54_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3awaitL5StateS178GRP319moonbit_2dcommunity7rabbita2js5ValueE18_2adefer__try_2f94(_err, _defer));
    }
  }
  function _M0MP311moonbitlang5async9js__async7Promise11from__asyncN16_2aasync__driverS610GRP319moonbit_2dcommunity7rabbita2js5ValueE(_state) {
    let _tmp$2 = _state;
    _L: while (true) {
      const _state$2 = _tmp$2;
      switch (_state$2.$tag) {
        case 0: {
          const _$42$defer_try$47$148 = _state$2;
          const _defer = _$42$defer_try$47$148._1;
          const _err = _$42$defer_try$47$148._0;
          _defer();
          return new _M0DTPC16result6ResultGOuRPC15error5ErrorE3Err(_err);
        }
        case 1: {
          const _State_1 = _state$2;
          const _defer$2 = _State_1._1;
          const _cont_param = _State_1._0;
          _defer$2();
          return new _M0DTPC16result6ResultGOuRPC15error5ErrorE2Ok(_cont_param);
        }
        case 2: {
          const _$42$try$47$153 = _state$2;
          const _defer$3 = _$42$try$47$153._2;
          const reject = _$42$try$47$153._1;
          const _try_err = _$42$try$47$153._0;
          if (_try_err.$tag === 2) {
            _tmp$2 = new _M0DTP311moonbitlang5async9js__async61_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3afrom__asyncL5StateS314GRP319moonbit_2dcommunity7rabbita2js5ValueE19_2adefer__try_2f148(_try_err, _defer$3);
            continue _L;
          } else {
            _tmp$2 = new _M0DTP311moonbitlang5async9js__async61_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3afrom__asyncL5StateS314GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__1(reject(_M0FP15Error10to__string(_try_err)), _defer$3);
            continue _L;
          }
        }
        default: {
          const _State_3 = _state$2;
          const _defer$4 = _State_3._3;
          const reject$2 = _State_3._2;
          const resolve = _State_3._1;
          const _cont_param$2 = _State_3._0;
          if (_cont_param$2.$tag === 0) {
            _tmp$2 = new _M0DTP311moonbitlang5async9js__async61_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3afrom__asyncL5StateS314GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__1(reject$2(_M0MP311moonbitlang5async9js__async7JsValue12abort__error()), _defer$4);
            continue _L;
          } else {
            const _Some = _cont_param$2;
            const _ret = _Some._0;
            _tmp$2 = new _M0DTP311moonbitlang5async9js__async61_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3afrom__asyncL5StateS314GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__1(resolve(_ret), _defer$4);
            continue _L;
          }
        }
      }
    }
  }
  function _M0MP311moonbitlang5async9js__async7Promise11from__asyncGRP319moonbit_2dcommunity7rabbita2js5ValueE(f, abort_signal) {
    const promise = _M0MP311moonbitlang5async9js__async7JsValue12new__promise((resolve, reject) => {
      _M0FP411moonbitlang5async8internal9coroutine5spawn((_cont, _err_cont) => {
        const coro = _M0FP411moonbitlang5async8internal9coroutine18current__coroutine();
        const abort_handler = () => {
          _M0MP411moonbitlang5async8internal9coroutine9Coroutine6cancel(coro);
        };
        if (abort_signal.$tag === 1) {
          const _Some = abort_signal;
          const _signal = _Some._0;
          _M0MP311moonbitlang5async9js__async11AbortSignal9on__abort(_signal, abort_handler);
        }
        const _defer = () => {
          if (abort_signal.$tag === 1) {
            const _Some = abort_signal;
            const _signal = _Some._0;
            _M0MP311moonbitlang5async9js__async11AbortSignal23remove__abort__listener(_signal, abort_handler);
            return;
          } else {
            return;
          }
        };
        if (abort_signal.$tag === 1) {
          const _Some = abort_signal;
          const _signal = _Some._0;
          if (_M0MP311moonbitlang5async9js__async11AbortSignal7aborted(_signal)) {
            _M0MP411moonbitlang5async8internal9coroutine9Coroutine6cancel(coro);
          }
        }
        let _err;
        _L: {
          const _bind$3 = _M0FP411moonbitlang5async8internal9coroutine20handle__cancellationGRP319moonbit_2dcommunity7rabbita2js5ValueE(f, (_cont_param) => {
            let _err$2;
            _L$2: {
              const _bind$4 = _M0MP311moonbitlang5async9js__async7Promise11from__asyncN16_2aasync__driverS610GRP319moonbit_2dcommunity7rabbita2js5ValueE(new _M0DTP311moonbitlang5async9js__async61_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3afrom__asyncL5StateS314GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__3(_cont_param, resolve, reject, _defer));
              let _bind$5;
              if (_bind$4.$tag === 1) {
                const _ok = _bind$4;
                _bind$5 = _ok._0;
              } else {
                const _err$3 = _bind$4;
                _err$2 = _err$3._0;
                break _L$2;
              }
              if (_bind$5 === -1) {
                return;
              } else {
                const _Some = _bind$5;
                const _payload = _Some;
                _cont(_payload);
                return;
              }
            }
            _err_cont(_err$2);
          }, (_cont_param) => {
            let _err$2;
            _L$2: {
              const _bind$4 = _M0MP311moonbitlang5async9js__async7Promise11from__asyncN16_2aasync__driverS610GRP319moonbit_2dcommunity7rabbita2js5ValueE(new _M0DTP311moonbitlang5async9js__async61_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3afrom__asyncL5StateS314GRP319moonbit_2dcommunity7rabbita2js5ValueE12_2atry_2f153(_cont_param, reject, _defer));
              let _bind$5;
              if (_bind$4.$tag === 1) {
                const _ok = _bind$4;
                _bind$5 = _ok._0;
              } else {
                const _err$3 = _bind$4;
                _err$2 = _err$3._0;
                break _L$2;
              }
              if (_bind$5 === -1) {
                return;
              } else {
                const _Some = _bind$5;
                const _payload = _Some;
                _cont(_payload);
                return;
              }
            }
            _err_cont(_err$2);
          });
          let _bind$4;
          if (_bind$3.$tag === 1) {
            const _ok = _bind$3;
            _bind$4 = _ok._0;
          } else {
            const _err$2 = _bind$3;
            _err = _err$2._0;
            break _L;
          }
          if (_bind$4 === undefined) {
            return new _M0DTPC16result6ResultGOuRPC15error5ErrorE2Ok(-1);
          } else {
            const _Some = _bind$4;
            const _payload = _Some;
            return _M0MP311moonbitlang5async9js__async7Promise11from__asyncN16_2aasync__driverS610GRP319moonbit_2dcommunity7rabbita2js5ValueE(new _M0DTP311moonbitlang5async9js__async61_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3afrom__asyncL5StateS314GRP319moonbit_2dcommunity7rabbita2js5ValueE8State__3(_payload, resolve, reject, _defer));
          }
        }
        return _M0MP311moonbitlang5async9js__async7Promise11from__asyncN16_2aasync__driverS610GRP319moonbit_2dcommunity7rabbita2js5ValueE(new _M0DTP311moonbitlang5async9js__async61_40moonbitlang_2fasync_2fjs__async_2ePromise_3a_3afrom__asyncL5StateS314GRP319moonbit_2dcommunity7rabbita2js5ValueE12_2atry_2f153(_err, reject, _defer));
      }, "src/js_async/js_async.mbt:215:13-239:7@moonbitlang/async");
    });
    _M0FP411moonbitlang5async8internal11event__loop10reschedule();
    return promise;
  }
  function _M0IP311moonbitlang5async9js__async7JsErrorPB4Show6output(self, logger) {
    const _JsError = self;
    const _value = _JsError._0;
    logger.method_table.method_4(logger.self, { self: _M0MP311moonbitlang5async9js__async7JsValue10to__string(_value), method_table: _M0FP052String_24as_24_40moonbitlang_2fcore_2fbuiltin_2eShow });
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js5Value4castGORP319moonbit_2dcommunity7rabbita2js5ValueE(self) {
    return self;
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js5Value4castGRP319moonbit_2dcommunity7rabbita2js5ValueE(self) {
    return self;
  }
  function _M0IP319moonbit_2dcommunity7rabbita2js5ValuePB4Show6output(self, logger) {
    logger.method_table.method_0(logger.self, _M0MP319moonbit_2dcommunity7rabbita2js5Value10to__string(self));
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js5Value17get__with__stringGiE(self, key) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value8get__ffi(self, key);
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js5Value17get__with__stringGRP319moonbit_2dcommunity7rabbita2js5ValueE(self, key) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value8get__ffi(self, key);
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js5Value16get__with__indexGRP319moonbit_2dcommunity7rabbita2js5ValueE(self, index) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value8get__ffi(self, index);
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js5Value17set__with__stringGRP319moonbit_2dcommunity7rabbita2js5ValueE(self, key, value) {
    _M0MP319moonbit_2dcommunity7rabbita2js5Value8set__ffi(self, key, value);
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js5Value5applyGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueE(self, args) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value16apply__self__ffi(self, args);
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js5Value5applyGRP319moonbit_2dcommunity7rabbita2js5ValuesE(self, args) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value16apply__self__ffi(self, args);
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js5Value5applyGRP319moonbit_2dcommunity7rabbita2js5ValuedE(self, args) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value16apply__self__ffi(self, args);
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js5Value5applyGRP319moonbit_2dcommunity7rabbita2js5ValuebE(self, args) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value16apply__self__ffi(self, args);
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js5Value19apply__with__stringGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueE(self, key, args) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value10apply__ffi(self, key, args);
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js5Value19apply__with__stringGRP319moonbit_2dcommunity7rabbita2js5ValuebE(self, key, args) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value10apply__ffi(self, key, args);
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js5Value3newGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueE(self, args) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value14new__self__ffi(self, args);
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js7Error__12wrap_2einnerGORP319moonbit_2dcommunity7rabbita2js5ValueE(op, map_ok) {
    const res = new _M0TPB8MutLocalGRPB6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__EE(new _M0DTPB6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E2Ok(_M0MP319moonbit_2dcommunity7rabbita2js5Value9undefined()));
    _M0MP319moonbit_2dcommunity7rabbita2js7Error__9wrap__ffi(op, (v) => {
      res.val = new _M0DTPB6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E2Ok(v);
    }, (e) => {
      res.val = new _M0DTPB6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E3Err(new _M0DTPC15error5Error54moonbit_2dcommunity_2frabbita_2fjs_2eError___2eError__(e));
    });
    const _bind$3 = res.val;
    if (_bind$3.$tag === 1) {
      const _Ok = _bind$3;
      const _v = _Ok._0;
      return new _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E2Ok(map_ok(_v));
    } else {
      const _Err = _bind$3;
      const _e = _Err._0;
      return new _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E3Err(_e);
    }
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js7Error__12wrap_2einnerGRP319moonbit_2dcommunity7rabbita2js5ValueE(op, map_ok) {
    const res = new _M0TPB8MutLocalGRPB6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__EE(new _M0DTPB6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E2Ok(_M0MP319moonbit_2dcommunity7rabbita2js5Value9undefined()));
    _M0MP319moonbit_2dcommunity7rabbita2js7Error__9wrap__ffi(op, (v) => {
      res.val = new _M0DTPB6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E2Ok(v);
    }, (e) => {
      res.val = new _M0DTPB6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E3Err(new _M0DTPC15error5Error54moonbit_2dcommunity_2frabbita_2fjs_2eError___2eError__(e));
    });
    const _bind$3 = res.val;
    if (_bind$3.$tag === 1) {
      const _Ok = _bind$3;
      const _v = _Ok._0;
      return new _M0DTPC16result6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E2Ok(map_ok(_v));
    } else {
      const _Err = _bind$3;
      const _e = _Err._0;
      return new _M0DTPC16result6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js7Error__E3Err(_e);
    }
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js7Error__4wrapGORP319moonbit_2dcommunity7rabbita2js5ValueE(op, map_ok$46$opt) {
    let map_ok;
    if (map_ok$46$opt === undefined) {
      map_ok = _M0MP319moonbit_2dcommunity7rabbita2js5Value4castGORP319moonbit_2dcommunity7rabbita2js5ValueE;
    } else {
      const _Some = map_ok$46$opt;
      map_ok = _Some;
    }
    return _M0MP319moonbit_2dcommunity7rabbita2js7Error__12wrap_2einnerGORP319moonbit_2dcommunity7rabbita2js5ValueE(op, map_ok);
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js7Error__4wrapGRP319moonbit_2dcommunity7rabbita2js5ValueE(op, map_ok$46$opt) {
    let map_ok;
    if (map_ok$46$opt === undefined) {
      map_ok = _M0MP319moonbit_2dcommunity7rabbita2js5Value4castGRP319moonbit_2dcommunity7rabbita2js5ValueE;
    } else {
      const _Some = map_ok$46$opt;
      map_ok = _Some;
    }
    return _M0MP319moonbit_2dcommunity7rabbita2js7Error__12wrap_2einnerGRP319moonbit_2dcommunity7rabbita2js5ValueE(op, map_ok);
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js6Object3setGsRP319moonbit_2dcommunity7rabbita2js5ValueE(self, key, value) {
    _M0MP319moonbit_2dcommunity7rabbita2js5Value8set__ffi(self, key, value);
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js8Nullable4nullGRP319moonbit_2dcommunity7rabbita2js5ValueE() {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value4null();
  }
  function _M0MP319moonbit_2dcommunity7rabbita2js7Error__5cause(self) {
    const _Error_ = self;
    const _inner = _Error_._0;
    const cause = _M0MP319moonbit_2dcommunity7rabbita2js7Error__10cause__ffi(_inner);
    return !_M0MP319moonbit_2dcommunity7rabbita2js5Value13is__undefined(cause) ? new _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4Some(cause) : _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4None__;
  }
  function _M0IP319moonbit_2dcommunity7rabbita2js7Error__PB4Show6output(self, logger) {
    logger.method_table.method_0(logger.self, "@js.Error: ");
    const _Error_ = self;
    const _inner = _Error_._0;
    _M0MPB6Logger13write__objectGRP319moonbit_2dcommunity7rabbita2js5ValueE(logger, _inner);
    const _bind$3 = _M0MP319moonbit_2dcommunity7rabbita2js7Error__5cause(self);
    if (_bind$3.$tag === 1) {
      const _Some = _bind$3;
      const _cause_inner = _Some._0;
      logger.method_table.method_0(logger.self, "\n  caused by:\n");
      _M0MPB6Logger13write__objectGRP319moonbit_2dcommunity7rabbita2js5ValueE(logger, _cause_inner);
      return;
    } else {
      return;
    }
  }
  function _M0FP36vectie14moonchat_2dweb6bridge6global(name) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value17get__with__stringGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP319moonbit_2dcommunity7rabbita2js10globalThis, name);
  }
  function _M0FP36vectie14moonchat_2dweb6bridge7present(item) {
    return !_M0MP319moonbit_2dcommunity7rabbita2js5Value13is__undefined(item) && !_M0MP319moonbit_2dcommunity7rabbita2js5Value8is__null(item);
  }
  function _M0FP36vectie14moonchat_2dweb6bridge3get(target, key) {
    return _M0FP36vectie14moonchat_2dweb6bridge7present(target) ? _M0MP319moonbit_2dcommunity7rabbita2js5Value17get__with__stringGRP319moonbit_2dcommunity7rabbita2js5ValueE(target, key) : _M0FP36vectie14moonchat_2dweb6bridge7missing;
  }
  function _M0FP36vectie14moonchat_2dweb6bridge3put(target, key, item) {
    _M0MP319moonbit_2dcommunity7rabbita2js5Value17set__with__stringGRP319moonbit_2dcommunity7rabbita2js5ValueE(target, key, item);
    return item;
  }
  function _M0FP36vectie14moonchat_2dweb6bridge4call(target, name, args) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value19apply__with__stringGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueE(target, name, args);
  }
  function _M0FP36vectie14moonchat_2dweb6bridge6invoke(target, args) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value5applyGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueE(target, args);
  }
  function _M0FP36vectie14moonchat_2dweb6bridge9construct(target, args) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value3newGRP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueE(target, args);
  }
  function _M0FP36vectie14moonchat_2dweb6bridge4text(item) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value10is__string(item) ? item : _M0MP319moonbit_2dcommunity7rabbita2js5Value5applyGRP319moonbit_2dcommunity7rabbita2js5ValuesE(_M0FP36vectie14moonchat_2dweb6bridge6global("String"), [item]);
  }
  function _M0FP36vectie14moonchat_2dweb6bridge6number(item) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value10is__number(item) ? item : _M0MP319moonbit_2dcommunity7rabbita2js5Value5applyGRP319moonbit_2dcommunity7rabbita2js5ValuedE(_M0FP36vectie14moonchat_2dweb6bridge6global("Number"), [item]);
  }
  function _M0FP36vectie14moonchat_2dweb6bridge5truth(item) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value8is__bool(item) ? item : _M0MP319moonbit_2dcommunity7rabbita2js5Value5applyGRP319moonbit_2dcommunity7rabbita2js5ValuebE(_M0FP36vectie14moonchat_2dweb6bridge6global("Boolean"), [item]);
  }
  function _M0FP36vectie14moonchat_2dweb6bridge5equal(a, b) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value10is__number(a) && _M0MP319moonbit_2dcommunity7rabbita2js5Value10is__number(b) ? _M0FP36vectie14moonchat_2dweb6bridge6number(a) === _M0FP36vectie14moonchat_2dweb6bridge6number(b) : _M0MP319moonbit_2dcommunity7rabbita2js5Value19apply__with__stringGRP319moonbit_2dcommunity7rabbita2js5ValuebE(_M0FP36vectie14moonchat_2dweb6bridge6global("Object"), "is", [a, b]);
  }
  function _M0FP36vectie14moonchat_2dweb6bridge3add(a, b) {
    if (_M0MP319moonbit_2dcommunity7rabbita2js5Value10is__string(a) || _M0MP319moonbit_2dcommunity7rabbita2js5Value10is__string(b)) {
      const _p$2 = `${_M0FP36vectie14moonchat_2dweb6bridge4text(a)}${_M0FP36vectie14moonchat_2dweb6bridge4text(b)}`;
      return _p$2;
    } else {
      const _p$2 = _M0FP36vectie14moonchat_2dweb6bridge6number(a) + _M0FP36vectie14moonchat_2dweb6bridge6number(b);
      return _p$2;
    }
  }
  function _M0FP36vectie14moonchat_2dweb6bridge11alternative(item, f) {
    return _M0FP36vectie14moonchat_2dweb6bridge5truth(item) ? item : f();
  }
  function _M0FP36vectie14moonchat_2dweb6bridge9and__then(item, f) {
    return _M0FP36vectie14moonchat_2dweb6bridge5truth(item) ? f() : item;
  }
  function _M0FP36vectie14moonchat_2dweb6bridge6object(items) {
    const obj = _M0MP319moonbit_2dcommunity7rabbita2js6Object3new();
    const _bind$3 = items.len;
    const _bind$4 = items.buf;
    let _tmp$2 = 0;
    while (true) {
      const _ = _tmp$2;
      if (_ < _bind$3) {
        const _foreach_element = _bind$4[_];
        const _k = _foreach_element._0;
        const _v = _foreach_element._1;
        _M0MP319moonbit_2dcommunity7rabbita2js6Object3setGsRP319moonbit_2dcommunity7rabbita2js5ValueE(obj, _k, _v);
        _tmp$2 = _ + 1 | 0;
        continue;
      } else {
        break;
      }
    }
    return obj;
  }
  function _M0FP36vectie14moonchat_2dweb6bridge4list(items) {
    return items;
  }
  function _M0FP36vectie14moonchat_2dweb6bridge7entries(item) {
    const items = _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("Array"), "from", [item]);
    const _p$2 = _M0MP319moonbit_2dcommunity7rabbita2js5Value17get__with__stringGiE(items, "length");
    if (_p$2 <= 0) {
      return new _M0TPB5ArrayGRP319moonbit_2dcommunity7rabbita2js5ValueE([], 0);
    } else {
      const _p$3 = _M0MPC15array5Array20unsafe__make__uninitGRP319moonbit_2dcommunity7rabbita2js5ValueE(_p$2);
      let _tmp$2 = 0;
      while (true) {
        const _p$4 = _tmp$2;
        if (_p$4 < _p$2) {
          const _p$5 = _M0MP319moonbit_2dcommunity7rabbita2js5Value16get__with__indexGRP319moonbit_2dcommunity7rabbita2js5ValueE(items, _p$4);
          _p$3.buf[_p$4] = _p$5;
          _tmp$2 = _p$4 + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      return _p$3;
    }
  }
  function _M0FP36vectie14moonchat_2dweb6bridge4kind(item) {
    return _M0MP319moonbit_2dcommunity7rabbita2js5Value10is__string(item) ? "string" : _M0MP319moonbit_2dcommunity7rabbita2js5Value8is__bool(item) ? "boolean" : _M0MP319moonbit_2dcommunity7rabbita2js5Value10is__number(item) ? "number" : _M0MP319moonbit_2dcommunity7rabbita2js5Value13is__undefined(item) ? "undefined" : _M0MP319moonbit_2dcommunity7rabbita2js5Value10is__symbol(item) ? "symbol" : _M0FP36vectie14moonchat_2dweb6bridge7present(_M0FP36vectie14moonchat_2dweb6bridge3get(item, "call")) ? "function" : "object";
  }
  function _M0FP36vectie14moonchat_2dweb6bridge7attempt(action) {
    let result;
    let _try_err;
    _L: {
      _L$2: {
        const _bind$3 = _M0MP319moonbit_2dcommunity7rabbita2js7Error__4wrapGORP319moonbit_2dcommunity7rabbita2js5ValueE(() => {
          const _p$2 = action();
          return _p$2;
        }, undefined);
        if (_bind$3.$tag === 1) {
          const _ok = _bind$3;
          result = _ok._0;
        } else {
          const _err = _bind$3;
          _try_err = _err._0;
          break _L$2;
        }
        break _L;
      }
      const _Error_ = _try_err;
      const _cause = _Error_._0;
      return new _M0DTPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueE3Err(_cause);
    }
    return new _M0DTPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueE2Ok(result);
  }
  function _M0FP36vectie14moonchat_2dweb6bridge12throw__error(error) {
    const signal = _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("AbortSignal"), "abort", [error]);
    return _M0FP36vectie14moonchat_2dweb6bridge4call(signal, "throwIfAborted", []);
  }
  function _M0FP36vectie14moonchat_2dweb6bridge7checked(action) {
    return _M0MP319moonbit_2dcommunity7rabbita2js7Error__4wrapGRP319moonbit_2dcommunity7rabbita2js5ValueE(action, undefined);
  }
  function _M0FP36vectie14moonchat_2dweb6bridge4wait(action, _cont, _err_cont) {
    const _tmp$2 = _M0FP36vectie14moonchat_2dweb6bridge6global("Promise");
    const _bind$3 = _M0FP36vectie14moonchat_2dweb6bridge7checked(action);
    let _tmp$3;
    if (_bind$3.$tag === 1) {
      const _ok = _bind$3;
      _tmp$3 = _ok._0;
    } else {
      return _bind$3;
    }
    const promise = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$2, "resolve", [_tmp$3]);
    return _M0MP311moonbitlang5async9js__async7Promise4waitGRP319moonbit_2dcommunity7rabbita2js5ValueE(promise, _M0DTPC16option6OptionGRP311moonbitlang5async9js__async15AbortControllerE4None__, _cont, _err_cont);
  }
  function _M0FP36vectie14moonchat_2dweb6bridge7promise(action) {
    const _p$2 = _M0MP311moonbitlang5async9js__async7Promise11from__asyncGRP319moonbit_2dcommunity7rabbita2js5ValueE(action, _M0DTPC16option6OptionGRP311moonbitlang5async9js__async11AbortSignalE4None__);
    return _p$2;
  }
  function _M0FP36vectie14moonchat_2dweb6bridge15checked__invoke(callback, args) {
    return _M0FP36vectie14moonchat_2dweb6bridge7checked(() => _M0FP36vectie14moonchat_2dweb6bridge6invoke(callback, args));
  }
  function _M0FP36vectie14moonchat_2dweb6bridge14attempt__asyncN16_2aasync__driverS804(_state) {
    if (_state.$tag === 0) {
      const _State_0 = _state;
      const _cont_param = _State_0._0;
      return new _M0DTPC16result6ResultGORPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueERPC15error5ErrorE2Ok(new _M0DTPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueE2Ok(_cont_param));
    } else {
      const _$42$try$47$87 = _state;
      const _try_err = _$42$try$47$87._0;
      switch (_try_err.$tag) {
        case 2: {
          return new _M0DTPC16result6ResultGORPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueERPC15error5ErrorE3Err(_try_err);
        }
        case 1: {
          const _Error_ = _try_err;
          const _cause = _Error_._0;
          return new _M0DTPC16result6ResultGORPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueERPC15error5ErrorE2Ok(new _M0DTPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueE3Err(_cause));
        }
        case 3: {
          const _Invalid = _try_err;
          const _cause$2 = _Invalid._0;
          return new _M0DTPC16result6ResultGORPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueERPC15error5ErrorE2Ok(new _M0DTPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueE3Err(_cause$2));
        }
        default: {
          const _tmp$2 = _M0FP36vectie14moonchat_2dweb6bridge6global("Error");
          const _p$2 = _M0FP15Error10to__string(_try_err);
          return new _M0DTPC16result6ResultGORPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueERPC15error5ErrorE2Ok(new _M0DTPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueE3Err(_M0FP36vectie14moonchat_2dweb6bridge9construct(_tmp$2, [_p$2])));
        }
      }
    }
  }
  function _M0FP36vectie14moonchat_2dweb6bridge14attempt__async(action, _cont, _err_cont) {
    let _err;
    _L: {
      const _bind$3 = action((_cont_param) => {
        let _err$2;
        _L$2: {
          const _bind$4 = _M0FP36vectie14moonchat_2dweb6bridge14attempt__asyncN16_2aasync__driverS804(new _M0DTP36vectie14moonchat_2dweb6bridge52_24vectie_2fmoonchat_2dweb_2fbridge_2eattempt__asyncL5StateS1058State__0(_cont_param));
          let _bind$5;
          if (_bind$4.$tag === 1) {
            const _ok = _bind$4;
            _bind$5 = _ok._0;
          } else {
            const _err$3 = _bind$4;
            _err$2 = _err$3._0;
            break _L$2;
          }
          if (_bind$5 === undefined) {
            return;
          } else {
            const _Some = _bind$5;
            const _payload = _Some;
            _cont(_payload);
            return;
          }
        }
        _err_cont(_err$2);
      }, (_cont_param) => {
        let _err$2;
        _L$2: {
          const _bind$4 = _M0FP36vectie14moonchat_2dweb6bridge14attempt__asyncN16_2aasync__driverS804(new _M0DTP36vectie14moonchat_2dweb6bridge52_24vectie_2fmoonchat_2dweb_2fbridge_2eattempt__asyncL5StateS10511_2atry_2f87(_cont_param));
          let _bind$5;
          if (_bind$4.$tag === 1) {
            const _ok = _bind$4;
            _bind$5 = _ok._0;
          } else {
            const _err$3 = _bind$4;
            _err$2 = _err$3._0;
            break _L$2;
          }
          if (_bind$5 === undefined) {
            return;
          } else {
            const _Some = _bind$5;
            const _payload = _Some;
            _cont(_payload);
            return;
          }
        }
        _err_cont(_err$2);
      });
      let _bind$4;
      if (_bind$3.$tag === 1) {
        const _ok = _bind$3;
        _bind$4 = _ok._0;
      } else {
        const _err$2 = _bind$3;
        _err = _err$2._0;
        break _L;
      }
      if (_bind$4 === undefined) {
        return new _M0DTPC16result6ResultGORPB6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRP319moonbit_2dcommunity7rabbita2js5ValueERPC15error5ErrorE2Ok(undefined);
      } else {
        const _Some = _bind$4;
        const _payload = _Some;
        return _M0FP36vectie14moonchat_2dweb6bridge14attempt__asyncN16_2aasync__driverS804(new _M0DTP36vectie14moonchat_2dweb6bridge52_24vectie_2fmoonchat_2dweb_2fbridge_2eattempt__asyncL5StateS1058State__0(_payload));
      }
    }
    return _M0FP36vectie14moonchat_2dweb6bridge14attempt__asyncN16_2aasync__driverS804(new _M0DTP36vectie14moonchat_2dweb6bridge52_24vectie_2fmoonchat_2dweb_2fbridge_2eattempt__asyncL5StateS10511_2atry_2f87(_err));
  }
  function _M0FP36vectie14moonchat_2dweb6bridge7invalid(error) {
    return new _M0DTPC16result6ResultGRP319moonbit_2dcommunity7rabbita2js5ValueRP36vectie14moonchat_2dweb6bridge7InvalidE3Err(new _M0DTPC15error5Error52vectie_2fmoonchat_2dweb_2fbridge_2eInvalid_2eInvalid(error));
  }
  function _M0FP36vectie14moonchat_2dweb9decisions7_2amainN16_2aasync__driverS832(_state) {
    const _State_0 = _state;
    const x_at_version = _State_0._6;
    const x_token = _State_0._5;
    const x_cancel_pending = _State_0._4;
    const x_status = _State_0._3;
    const x_read_token = _State_0._2;
    const x_version = _State_0._1;
    const _cont_param = _State_0._0;
    if (_cont_param.$tag === 1) {
      const _Ok = _cont_param;
      const _x = _Ok._0;
      if (_x.$tag === 1) {
        const _Some = _x;
        const _result = _Some._0;
        return new _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok(new _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4Some(_result));
      }
    } else {
      const _Err = _cont_param;
      const _failure = _Err._0;
      const _p$2 = _M0FP36vectie14moonchat_2dweb6bridge5equal(x_token, x_read_token.val);
      if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge9and__then(_p$2, () => {
        const _p$3 = _M0FP36vectie14moonchat_2dweb6bridge5equal(x_version.val, x_at_version);
        return _p$3;
      }))) {
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_cancel_pending.val, []);
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_status.val, [_M0FP36vectie14moonchat_2dweb6bridge3get(_failure, "message")]);
      }
    }
    return new _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok(new _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4Some(_M0FP36vectie14moonchat_2dweb6bridge7missing));
  }
  function _M0FP36vectie14moonchat_2dweb9decisions7_2amainN16_2aasync__driverS833(_state) {
    const _State_0 = _state;
    const x_at_version = _State_0._15;
    const x_token = _State_0._14;
    const x_mode = _State_0._13;
    const x_stage_merge = _State_0._12;
    const x_status = _State_0._11;
    const x_check_shape = _State_0._10;
    const x_strict_parse = _State_0._9;
    const x_keys = _State_0._8;
    const x_require = _State_0._7;
    const x_m_a_x = _State_0._6;
    const x_read_token = _State_0._5;
    const x_version = _State_0._4;
    const x_pending = _State_0._3;
    const x_clone = _State_0._2;
    const x_d = _State_0._1;
    const _cont_param = _State_0._0;
    const _p$2 = !_M0FP36vectie14moonchat_2dweb6bridge5equal(x_token, x_read_token.val);
    if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge11alternative(_p$2, () => {
      const _p$3 = !_M0FP36vectie14moonchat_2dweb6bridge5equal(x_version.val, x_at_version);
      return _p$3;
    }))) {
      return new _M0DTPC16result6ResultGOORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok(new _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4Some(_M0FP36vectie14moonchat_2dweb6bridge7missing));
    }
    const _tmp$2 = x_require.val;
    const _p$3 = _M0FP36vectie14moonchat_2dweb6bridge6number(_M0FP36vectie14moonchat_2dweb6bridge3get(_cont_param, "byteLength")) > _M0FP36vectie14moonchat_2dweb6bridge6number(0);
    const _tmp$3 = _M0FP36vectie14moonchat_2dweb6bridge9and__then(_p$3, () => {
      const _p$4 = _M0FP36vectie14moonchat_2dweb6bridge6number(_M0FP36vectie14moonchat_2dweb6bridge3get(_cont_param, "byteLength")) <= _M0FP36vectie14moonchat_2dweb6bridge6number(x_m_a_x.val);
      return _p$4;
    });
    const _p$4 = "Draft must contain 1 byte through 2 MiB.";
    const _bind$3 = _M0FP36vectie14moonchat_2dweb6bridge15checked__invoke(_tmp$2, [_tmp$3, _p$4]);
    if (_bind$3.$tag === 1) {
      const _ok = _bind$3;
      _ok._0;
    } else {
      return _bind$3;
    }
    const x_text = new _M0TPB8MutLocalGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const _bind$4 = _M0FP36vectie14moonchat_2dweb6bridge7attempt(() => {
      const _tmp$4 = _M0FP36vectie14moonchat_2dweb6bridge6global("TextDecoder");
      const _p$5 = "utf-8";
      x_text.val = _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge9construct(_tmp$4, [_p$5, _M0FP36vectie14moonchat_2dweb6bridge6object(new _M0TPB5ArrayGUsRP319moonbit_2dcommunity7rabbita2js5ValueEE([{ _0: "fatal", _1: true }], 1))]), "decode", [_cont_param]);
      x_text.val;
      return _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4None__;
    });
    if (_bind$4.$tag === 1) {
      const _Ok = _bind$4;
      const _x = _Ok._0;
      if (_x.$tag === 1) {
        const _Some = _x;
        const _result = _Some._0;
        return new _M0DTPC16result6ResultGOORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok(new _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4Some(_result));
      }
    } else {
      const _tmp$4 = _M0FP36vectie14moonchat_2dweb6bridge6global("Error");
      const _p$5 = "Draft must contain valid UTF-8; invalid encoding was not repaired.";
      const _bind$5 = _M0FP36vectie14moonchat_2dweb6bridge7invalid(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$4, [_p$5]));
      let _tmp$5;
      if (_bind$5.$tag === 1) {
        const _ok = _bind$5;
        _tmp$5 = _ok._0;
      } else {
        return _bind$5;
      }
      return new _M0DTPC16result6ResultGOORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok(new _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4Some(_tmp$5));
    }
    const _bind$5 = _M0FP36vectie14moonchat_2dweb6bridge15checked__invoke(x_strict_parse.val, [x_text.val]);
    let x_draft;
    if (_bind$5.$tag === 1) {
      const _ok = _bind$5;
      x_draft = _ok._0;
    } else {
      return _bind$5;
    }
    const _tmp$4 = x_require.val;
    const _tmp$5 = x_keys.val;
    const _p$5 = "format";
    const _p$6 = "form";
    const _tmp$6 = _M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$5, [x_draft, _M0FP36vectie14moonchat_2dweb6bridge4list([_p$5, _p$6])]), () => {
      const _tmp$7 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_draft, "format");
      const _p$7 = "moonchat.unverified-decision-draft.v1";
      const _p$8 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$7, _p$7);
      return _p$8;
    });
    const _p$7 = "Select an unverified draft file, not a receipt or bundle.";
    const _bind$6 = _M0FP36vectie14moonchat_2dweb6bridge15checked__invoke(_tmp$4, [_tmp$6, _p$7]);
    if (_bind$6.$tag === 1) {
      const _ok = _bind$6;
      _ok._0;
    } else {
      return _bind$6;
    }
    const _bind$7 = _M0FP36vectie14moonchat_2dweb6bridge15checked__invoke(x_check_shape.val, [_M0FP36vectie14moonchat_2dweb6bridge3get(x_draft, "form")]);
    if (_bind$7.$tag === 1) {
      const _ok = _bind$7;
      _ok._0;
    } else {
      return _bind$7;
    }
    const _p$8 = "merge";
    const _p$9 = _M0FP36vectie14moonchat_2dweb6bridge5equal(x_mode, _p$8);
    if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$9)) {
      const _bind$8 = _M0FP36vectie14moonchat_2dweb6bridge15checked__invoke(x_stage_merge.val, [_M0FP36vectie14moonchat_2dweb6bridge3get(x_draft, "form"), x_token, x_at_version]);
      if (_bind$8.$tag === 1) {
        const _ok = _bind$8;
        _ok._0;
      } else {
        return _bind$8;
      }
    } else {
      x_pending.val = _M0FP36vectie14moonchat_2dweb6bridge6object(new _M0TPB5ArrayGUsRP319moonbit_2dcommunity7rabbita2js5ValueEE([{ _0: "mode", _1: x_mode }, { _0: "form", _1: _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_clone.val, [_M0FP36vectie14moonchat_2dweb6bridge3get(x_draft, "form")]) }, { _0: "token", _1: x_token }, { _0: "atVersion", _1: x_at_version }], 4));
      x_pending.val;
      const _tmp$7 = x_d.val;
      const _p$10 = "pending-text";
      _M0FP36vectie14moonchat_2dweb6bridge3put(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$7, [_p$10]), "textContent", _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("JSON"), "stringify", [_M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(x_pending.val, "form"), "choices"), _M0FP36vectie14moonchat_2dweb6bridge11null__value, 2]));
      const _tmp$8 = x_d.val;
      const _p$11 = "replace";
      _M0FP36vectie14moonchat_2dweb6bridge3put(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$8, [_p$11]), "disabled", false);
      const _tmp$9 = x_status.val;
      const _p$12 = "Loaded exact-scope unverified draft. Review its choices, then replace or cancel.";
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$9, [_p$12]);
    }
    return new _M0DTPC16result6ResultGOORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok(_M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4None__);
  }
  (() => {
    const _tmp$2 = _M0FP36vectie14moonchat_2dweb6bridge6global("JSON");
    const _p$2 = "__MOONCHAT_REVIEW_DATA__";
    const data = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$2, "parse", [_p$2]);
    const x_d = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_clone = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_base = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_fields = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_current = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_previewed = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_pending = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_version = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_read_token = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_dirty = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_m_a_x = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_require = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_canonical = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_scalar = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_keys = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_strict_parse = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_check_shape = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_complete = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_status = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_cancel_pending = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_changed = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_label = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_occupied = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_stage_merge = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_unique_merge_receipts = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_render = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_attempt = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_download = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const x_read_draft = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
    const _p$3 = (x_value, x_message) => {
      const _p$4 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(x_value);
      if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$4)) {
        return _M0FP36vectie14moonchat_2dweb6bridge12throw__error(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_M0FP36vectie14moonchat_2dweb6bridge6global("Error"), [x_message]));
      }
      return _M0FP36vectie14moonchat_2dweb6bridge7missing;
    };
    x_require.val = _p$3;
    const _p$4 = (x_value) => {
      if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("Array"), "isArray", [x_value]))) {
        const _p$5 = "[";
        const _tmp$3 = _M0FP36vectie14moonchat_2dweb6bridge4call(x_value, "map", [x_canonical.val]);
        const _p$6 = ",";
        const _tmp$4 = _M0FP36vectie14moonchat_2dweb6bridge3add(_p$5, _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$3, "join", [_p$6]));
        const _p$7 = "]";
        return _M0FP36vectie14moonchat_2dweb6bridge3add(_tmp$4, _p$7);
      }
      if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge9and__then(x_value, () => {
        const _p$5 = _M0FP36vectie14moonchat_2dweb6bridge4kind(x_value);
        const _p$6 = "object";
        const _p$7 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_p$5, _p$6);
        return _p$7;
      }))) {
        const _p$5 = "{";
        const _tmp$3 = _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("Object"), "keys", [x_value]), "sort", []);
        const _p$6 = (x_k) => {
          const _tmp$4 = _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("JSON"), "stringify", [x_k]);
          const _p$7 = ":";
          return _M0FP36vectie14moonchat_2dweb6bridge3add(_M0FP36vectie14moonchat_2dweb6bridge3add(_tmp$4, _p$7), _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_canonical.val, [_M0FP36vectie14moonchat_2dweb6bridge3get(x_value, _M0FP36vectie14moonchat_2dweb6bridge4text(x_k))]));
        };
        const _tmp$4 = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$3, "map", [_p$6]);
        const _p$7 = ",";
        const _tmp$5 = _M0FP36vectie14moonchat_2dweb6bridge3add(_p$5, _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$4, "join", [_p$7]));
        const _p$8 = "}";
        return _M0FP36vectie14moonchat_2dweb6bridge3add(_tmp$5, _p$8);
      }
      return _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("JSON"), "stringify", [x_value]);
    };
    x_canonical.val = _p$4;
    const _p$5 = (x_text) => {
      const _p$6 = _M0FP36vectie14moonchat_2dweb6bridge4kind(x_text);
      const _p$7 = "string";
      const _p$8 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_p$6, _p$7);
      return _M0FP36vectie14moonchat_2dweb6bridge9and__then(_p$8, () => {
        const _tmp$3 = _M0FP36vectie14moonchat_2dweb6bridge6global("RegExp");
        const _p$9 = "[\\uD800-\\uDBFF](?![\\uDC00-\\uDFFF])|(?<![\\uD800-\\uDBFF])[\\uDC00-\\uDFFF]";
        const _p$10 = "";
        const _p$11 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge9construct(_tmp$3, [_p$9, _p$10]), "test", [x_text]));
        return _p$11;
      });
    };
    x_scalar.val = _p$5;
    const _p$6 = (x_value, x_expected) => _M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge9and__then(x_value, () => {
      const _p$7 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("Array"), "isArray", [x_value]));
      return _p$7;
    }), () => {
      const _p$7 = _M0FP36vectie14moonchat_2dweb6bridge4kind(x_value);
      const _p$8 = "object";
      const _p$9 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_p$7, _p$8);
      return _p$9;
    }), () => {
      const _p$7 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_M0FP36vectie14moonchat_2dweb6bridge6invoke(x_canonical.val, [_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("Object"), "keys", [x_value]), "sort", [])]), _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_canonical.val, [_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge4call(x_expected, "slice", []), "sort", [])]));
      return _p$7;
    });
    x_keys.val = _p$6;
    const _p$7 = (x_text) => {
      const x_p = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
      const x_ws = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
      const x_string = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
      const x_value = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
      const _p$8 = () => {
        while (true) {
          const _tmp$3 = _M0FP36vectie14moonchat_2dweb6bridge6global("RegExp");
          const _p$9 = "\\s";
          const _p$10 = "";
          if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge9construct(_tmp$3, [_p$9, _p$10]), "test", [_M0FP36vectie14moonchat_2dweb6bridge11alternative(_M0FP36vectie14moonchat_2dweb6bridge3get(x_text, _M0FP36vectie14moonchat_2dweb6bridge4text(x_p.val)), () => {
            const _p$11 = "";
            return _p$11;
          })]), () => {
            const _p$11 = _M0FP36vectie14moonchat_2dweb6bridge6number(x_p.val) < _M0FP36vectie14moonchat_2dweb6bridge6number(_M0FP36vectie14moonchat_2dweb6bridge3get(x_text, "length"));
            return _p$11;
          }))) {
            x_p.val = _M0FP36vectie14moonchat_2dweb6bridge3add(x_p.val, 1);
            x_p.val;
            continue;
          } else {
            break;
          }
        }
        return _M0FP36vectie14moonchat_2dweb6bridge7missing;
      };
      x_ws.val = _p$8;
      const _p$9 = () => {
        const prior = x_p.val;
        x_p.val = _M0FP36vectie14moonchat_2dweb6bridge3add(x_p.val, 1);
        x_p.val;
        const x_escaped = new _M0TPB8MutLocalGRP319moonbit_2dcommunity7rabbita2js5ValueE(false);
        while (true) {
          const _p$10 = _M0FP36vectie14moonchat_2dweb6bridge6number(x_p.val) < _M0FP36vectie14moonchat_2dweb6bridge6number(_M0FP36vectie14moonchat_2dweb6bridge3get(x_text, "length"));
          if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$10)) {
            const prior$2 = x_p.val;
            x_p.val = _M0FP36vectie14moonchat_2dweb6bridge3add(x_p.val, 1);
            x_p.val;
            const x_c = _M0FP36vectie14moonchat_2dweb6bridge3get(x_text, _M0FP36vectie14moonchat_2dweb6bridge4text(prior$2));
            const _p$11 = "\"";
            const _p$12 = _M0FP36vectie14moonchat_2dweb6bridge5equal(x_c, _p$11);
            if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge9and__then(_p$12, () => {
              const _p$13 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(x_escaped.val);
              return _p$13;
            }))) {
              return _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("JSON"), "parse", [_M0FP36vectie14moonchat_2dweb6bridge4call(x_text, "slice", [prior, x_p.val])]);
            }
            const _p$13 = "\\";
            const _p$14 = _M0FP36vectie14moonchat_2dweb6bridge5equal(x_c, _p$13);
            if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge9and__then(_p$14, () => {
              const _p$15 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(x_escaped.val);
              return _p$15;
            }))) {
              x_escaped.val = true;
              x_escaped.val;
            } else {
              x_escaped.val = false;
              x_escaped.val;
            }
            continue;
          } else {
            break;
          }
        }
        const _tmp$3 = _M0FP36vectie14moonchat_2dweb6bridge6global("Error");
        const _p$10 = "Unterminated JSON string.";
        return _M0FP36vectie14moonchat_2dweb6bridge12throw__error(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$3, [_p$10]));
      };
      x_string.val = _p$9;
      const _p$10 = (x_depth) => {
        const _tmp$3 = x_require.val;
        const _p$11 = _M0FP36vectie14moonchat_2dweb6bridge6number(x_depth) <= _M0FP36vectie14moonchat_2dweb6bridge6number(40);
        const _p$12 = "Draft nesting exceeds 40 levels.";
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$3, [_p$11, _p$12]);
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_ws.val, []);
        const _tmp$4 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_text, _M0FP36vectie14moonchat_2dweb6bridge4text(x_p.val));
        const _p$13 = "\"";
        const _p$14 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$4, _p$13);
        if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$14)) {
          _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_string.val, []);
          return _M0FP36vectie14moonchat_2dweb6bridge7missing;
        }
        const _tmp$5 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_text, _M0FP36vectie14moonchat_2dweb6bridge4text(x_p.val));
        const _p$15 = "{";
        const _p$16 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$5, _p$15);
        if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$16)) {
          x_p.val = _M0FP36vectie14moonchat_2dweb6bridge3add(x_p.val, 1);
          x_p.val;
          _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_ws.val, []);
          const x_seen = _M0FP36vectie14moonchat_2dweb6bridge9construct(_M0FP36vectie14moonchat_2dweb6bridge6global("Set"), []);
          const _tmp$6 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_text, _M0FP36vectie14moonchat_2dweb6bridge4text(x_p.val));
          const _p$17 = "}";
          const _p$18 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$6, _p$17);
          if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$18)) {
            x_p.val = _M0FP36vectie14moonchat_2dweb6bridge3add(x_p.val, 1);
            x_p.val;
            return _M0FP36vectie14moonchat_2dweb6bridge7missing;
          }
          while (true) {
            const _p$19 = _M0FP36vectie14moonchat_2dweb6bridge6number(x_p.val) < _M0FP36vectie14moonchat_2dweb6bridge6number(_M0FP36vectie14moonchat_2dweb6bridge3get(x_text, "length"));
            if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$19)) {
              _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_ws.val, []);
              const _tmp$7 = x_require.val;
              const _tmp$8 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_text, _M0FP36vectie14moonchat_2dweb6bridge4text(x_p.val));
              const _p$20 = "\"";
              const _p$21 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$8, _p$20);
              const _p$22 = "Invalid JSON object.";
              _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$7, [_p$21, _p$22]);
              const x_key = _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_string.val, []);
              const _tmp$9 = x_require.val;
              const _p$23 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge4call(x_seen, "has", [x_key]));
              const _p$24 = "Duplicate JSON key: ";
              _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$9, [_p$23, _M0FP36vectie14moonchat_2dweb6bridge3add(_p$24, x_key)]);
              _M0FP36vectie14moonchat_2dweb6bridge4call(x_seen, "add", [x_key]);
              _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_ws.val, []);
              const _tmp$10 = x_require.val;
              const prior = x_p.val;
              x_p.val = _M0FP36vectie14moonchat_2dweb6bridge3add(x_p.val, 1);
              x_p.val;
              const _tmp$11 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_text, _M0FP36vectie14moonchat_2dweb6bridge4text(prior));
              const _p$25 = ":";
              const _p$26 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$11, _p$25);
              const _p$27 = "Invalid JSON object separator.";
              _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$10, [_p$26, _p$27]);
              _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_value.val, [_M0FP36vectie14moonchat_2dweb6bridge3add(x_depth, 1)]);
              _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_ws.val, []);
              const _tmp$12 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_text, _M0FP36vectie14moonchat_2dweb6bridge4text(x_p.val));
              const _p$28 = "}";
              const _p$29 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$12, _p$28);
              if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$29)) {
                x_p.val = _M0FP36vectie14moonchat_2dweb6bridge3add(x_p.val, 1);
                x_p.val;
                return _M0FP36vectie14moonchat_2dweb6bridge7missing;
              }
              const _tmp$13 = x_require.val;
              const prior$2 = x_p.val;
              x_p.val = _M0FP36vectie14moonchat_2dweb6bridge3add(x_p.val, 1);
              x_p.val;
              const _tmp$14 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_text, _M0FP36vectie14moonchat_2dweb6bridge4text(prior$2));
              const _p$30 = ",";
              const _p$31 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$14, _p$30);
              const _p$32 = "Invalid JSON object separator.";
              _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$13, [_p$31, _p$32]);
              continue;
            } else {
              break;
            }
          }
        } else {
          const _tmp$6 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_text, _M0FP36vectie14moonchat_2dweb6bridge4text(x_p.val));
          const _p$17 = "[";
          const _p$18 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$6, _p$17);
          if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$18)) {
            x_p.val = _M0FP36vectie14moonchat_2dweb6bridge3add(x_p.val, 1);
            x_p.val;
            _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_ws.val, []);
            const _tmp$7 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_text, _M0FP36vectie14moonchat_2dweb6bridge4text(x_p.val));
            const _p$19 = "]";
            const _p$20 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$7, _p$19);
            if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$20)) {
              x_p.val = _M0FP36vectie14moonchat_2dweb6bridge3add(x_p.val, 1);
              x_p.val;
              return _M0FP36vectie14moonchat_2dweb6bridge7missing;
            }
            while (true) {
              const _p$21 = _M0FP36vectie14moonchat_2dweb6bridge6number(x_p.val) < _M0FP36vectie14moonchat_2dweb6bridge6number(_M0FP36vectie14moonchat_2dweb6bridge3get(x_text, "length"));
              if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$21)) {
                _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_value.val, [_M0FP36vectie14moonchat_2dweb6bridge3add(x_depth, 1)]);
                _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_ws.val, []);
                const _tmp$8 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_text, _M0FP36vectie14moonchat_2dweb6bridge4text(x_p.val));
                const _p$22 = "]";
                const _p$23 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$8, _p$22);
                if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$23)) {
                  x_p.val = _M0FP36vectie14moonchat_2dweb6bridge3add(x_p.val, 1);
                  x_p.val;
                  return _M0FP36vectie14moonchat_2dweb6bridge7missing;
                }
                const _tmp$9 = x_require.val;
                const prior = x_p.val;
                x_p.val = _M0FP36vectie14moonchat_2dweb6bridge3add(x_p.val, 1);
                x_p.val;
                const _tmp$10 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_text, _M0FP36vectie14moonchat_2dweb6bridge4text(prior));
                const _p$24 = ",";
                const _p$25 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$10, _p$24);
                const _p$26 = "Invalid JSON array separator.";
                _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$9, [_p$25, _p$26]);
                continue;
              } else {
                break;
              }
            }
          } else {
            const _tmp$7 = _M0FP36vectie14moonchat_2dweb6bridge4call(x_text, "slice", [x_p.val]);
            const _tmp$8 = _M0FP36vectie14moonchat_2dweb6bridge6global("RegExp");
            const _p$19 = "^(?:true|false|null|-?(?:0|[1-9]\\d*)(?:\\.\\d+)?(?:[eE][+-]?\\d+)?)";
            const _p$20 = "";
            const x_match = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$7, "match", [_M0FP36vectie14moonchat_2dweb6bridge9construct(_tmp$8, [_p$19, _p$20])]);
            const _tmp$9 = x_require.val;
            const _p$21 = "Invalid JSON value.";
            _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$9, [x_match, _p$21]);
            x_p.val = _M0FP36vectie14moonchat_2dweb6bridge3add(x_p.val, _M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(x_match, _M0FP36vectie14moonchat_2dweb6bridge4text(0)), "length"));
            x_p.val;
            return _M0FP36vectie14moonchat_2dweb6bridge7missing;
          }
        }
        const _tmp$6 = _M0FP36vectie14moonchat_2dweb6bridge6global("Error");
        const _p$17 = "Incomplete JSON.";
        return _M0FP36vectie14moonchat_2dweb6bridge12throw__error(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$6, [_p$17]));
      };
      x_value.val = _p$10;
      const _tmp$3 = x_require.val;
      const _p$11 = _M0FP36vectie14moonchat_2dweb6bridge6number(_M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge9construct(_M0FP36vectie14moonchat_2dweb6bridge6global("TextEncoder"), []), "encode", [x_text]), "length")) <= _M0FP36vectie14moonchat_2dweb6bridge6number(x_m_a_x.val);
      const _p$12 = "Draft exceeds 2 MiB.";
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$3, [_p$11, _p$12]);
      x_p.val = 0;
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_value.val, [0]);
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_ws.val, []);
      const _tmp$4 = x_require.val;
      const _p$13 = _M0FP36vectie14moonchat_2dweb6bridge5equal(x_p.val, _M0FP36vectie14moonchat_2dweb6bridge3get(x_text, "length"));
      const _p$14 = "Trailing JSON content.";
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$4, [_p$13, _p$14]);
      return _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("JSON"), "parse", [x_text]);
    };
    x_strict_parse.val = _p$7;
    const _p$8 = (x_form) => {
      const _tmp$3 = x_require.val;
      const _tmp$4 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_keys.val, [x_form, _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("Object"), "keys", [x_base.val])]);
      const _p$9 = "Draft form fields changed.";
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$3, [_tmp$4, _p$9]);
      const _tmp$5 = _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("Object"), "keys", [x_base.val]);
      const _p$10 = (x_k) => {
        const _p$11 = "choices";
        const _p$12 = !_M0FP36vectie14moonchat_2dweb6bridge5equal(x_k, _p$11);
        return _p$12;
      };
      const _bind$3 = _M0FP36vectie14moonchat_2dweb6bridge7entries(_M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$5, "filter", [_p$10]));
      const _bind$4 = _bind$3.len;
      const _bind$5 = _bind$3.buf;
      let _tmp$6 = 0;
      while (true) {
        const _ = _tmp$6;
        if (_ < _bind$4) {
          const item_3143 = _bind$5[_];
          const _tmp$7 = x_require.val;
          const _p$11 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_M0FP36vectie14moonchat_2dweb6bridge6invoke(x_canonical.val, [_M0FP36vectie14moonchat_2dweb6bridge3get(x_form, _M0FP36vectie14moonchat_2dweb6bridge4text(item_3143))]), _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_canonical.val, [_M0FP36vectie14moonchat_2dweb6bridge3get(x_base.val, _M0FP36vectie14moonchat_2dweb6bridge4text(item_3143))]));
          const _p$12 = "Protected scope or discussion changed; reopen the exact current review.";
          _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$7, [_p$11, _p$12]);
          _tmp$6 = _ + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      const _tmp$7 = x_require.val;
      const _tmp$8 = _M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("Array"), "isArray", [_M0FP36vectie14moonchat_2dweb6bridge3get(x_form, "choices")]), () => {
        const _p$11 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(x_form, "choices"), "length"), _M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(x_base.val, "choices"), "length"));
        return _p$11;
      });
      const _p$11 = "Outstanding decision list changed.";
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$7, [_tmp$8, _p$11]);
      const _tmp$9 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_form, "choices");
      const _p$12 = (x_choice, x_i) => {
        const _tmp$10 = x_require.val;
        const _tmp$11 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_keys.val, [x_choice, _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("Object"), "keys", [_M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(x_base.val, "choices"), _M0FP36vectie14moonchat_2dweb6bridge4text(x_i))])]);
        const _p$13 = "Decision choice fields changed.";
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$10, [_tmp$11, _p$13]);
        const _tmp$12 = _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("Object"), "keys", [x_choice]);
        const _p$14 = (x_k) => {
          const _p$15 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge4call(x_fields.val, "includes", [x_k]));
          return _p$15;
        };
        const _bind$6 = _M0FP36vectie14moonchat_2dweb6bridge7entries(_M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$12, "filter", [_p$14]));
        const _bind$7 = _bind$6.len;
        const _bind$8 = _bind$6.buf;
        let _tmp$13 = 0;
        while (true) {
          const _ = _tmp$13;
          if (_ < _bind$7) {
            const item_3605 = _bind$8[_];
            const _tmp$14 = x_require.val;
            const _p$15 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_M0FP36vectie14moonchat_2dweb6bridge3get(x_choice, _M0FP36vectie14moonchat_2dweb6bridge4text(item_3605)), _M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(x_base.val, "choices"), _M0FP36vectie14moonchat_2dweb6bridge4text(x_i)), _M0FP36vectie14moonchat_2dweb6bridge4text(item_3605)));
            const _p$16 = "Decision ownership, order, subject or prompt changed.";
            _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$14, [_p$15, _p$16]);
            _tmp$13 = _ + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        const _tmp$14 = x_fields.val;
        const _p$15 = (x_k) => {
          const _p$16 = "evidence_refs";
          const _p$17 = !_M0FP36vectie14moonchat_2dweb6bridge5equal(x_k, _p$16);
          return _p$17;
        };
        const _bind$9 = _M0FP36vectie14moonchat_2dweb6bridge7entries(_M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$14, "filter", [_p$15]));
        const _bind$10 = _bind$9.len;
        const _bind$11 = _bind$9.buf;
        let _tmp$15 = 0;
        while (true) {
          const _ = _tmp$15;
          if (_ < _bind$10) {
            const item_3791 = _bind$11[_];
            const _tmp$16 = x_require.val;
            const _tmp$17 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_scalar.val, [_M0FP36vectie14moonchat_2dweb6bridge3get(x_choice, _M0FP36vectie14moonchat_2dweb6bridge4text(item_3791))]);
            const _p$16 = "Choice text must contain valid Unicode.";
            _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$16, [_tmp$17, _p$16]);
            _tmp$15 = _ + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        const _tmp$16 = x_require.val;
        const _p$16 = "";
        const _p$17 = "approve";
        const _p$18 = "reject";
        const _p$19 = "defer";
        const _tmp$17 = _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge4list([_p$16, _p$17, _p$18, _p$19]), "includes", [_M0FP36vectie14moonchat_2dweb6bridge3get(x_choice, "outcome")]);
        const _p$20 = "Select approve, reject or defer explicitly.";
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$16, [_tmp$17, _p$20]);
        const _tmp$18 = x_require.val;
        const _tmp$19 = _M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("Array"), "isArray", [_M0FP36vectie14moonchat_2dweb6bridge3get(x_choice, "evidence_refs")]), () => _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge3get(x_choice, "evidence_refs"), "every", [x_scalar.val]));
        const _p$21 = "Evidence references must be text.";
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$18, [_tmp$19, _p$21]);
        return _M0FP36vectie14moonchat_2dweb6bridge7missing;
      };
      _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$9, "forEach", [_p$12]);
      const _tmp$10 = x_require.val;
      const _tmp$11 = _M0FP36vectie14moonchat_2dweb6bridge9construct(_M0FP36vectie14moonchat_2dweb6bridge6global("TextEncoder"), []);
      const _tmp$12 = _M0FP36vectie14moonchat_2dweb6bridge6global("JSON");
      const _p$13 = "moonchat.unverified-decision-draft.v1";
      const _tmp$13 = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$12, "stringify", [_M0FP36vectie14moonchat_2dweb6bridge6object(new _M0TPB5ArrayGUsRP319moonbit_2dcommunity7rabbita2js5ValueEE([{ _0: "format", _1: _p$13 }, { _0: "form", _1: x_form }], 2)), _M0FP36vectie14moonchat_2dweb6bridge11null__value, 2]);
      const _p$14 = "\n";
      const _p$15 = _M0FP36vectie14moonchat_2dweb6bridge6number(_M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$11, "encode", [_M0FP36vectie14moonchat_2dweb6bridge3add(_tmp$13, _p$14)]), "length")) <= _M0FP36vectie14moonchat_2dweb6bridge6number(x_m_a_x.val);
      const _p$16 = "Draft exceeds 2 MiB.";
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$10, [_p$15, _p$16]);
      return x_form;
    };
    x_check_shape.val = _p$8;
    const _p$9 = (x_form) => {
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_check_shape.val, [x_form]);
      let x_selected = 0;
      const x_receipts = _M0FP36vectie14moonchat_2dweb6bridge9construct(_M0FP36vectie14moonchat_2dweb6bridge6global("Set"), [_M0FP36vectie14moonchat_2dweb6bridge3get(data, "prior_receipt_ids")]);
      const _bind$3 = _M0FP36vectie14moonchat_2dweb6bridge7entries(_M0FP36vectie14moonchat_2dweb6bridge3get(x_form, "choices"));
      const _bind$4 = _bind$3.len;
      const _bind$5 = _bind$3.buf;
      let _tmp$3 = 0;
      while (true) {
        const _ = _tmp$3;
        if (_ < _bind$4) {
          const item_4475 = _bind$5[_];
          _L: {
            const _tmp$4 = _M0FP36vectie14moonchat_2dweb6bridge3get(item_4475, "decision_id");
            const _p$10 = ": ";
            const x_name = _M0FP36vectie14moonchat_2dweb6bridge3add(_tmp$4, _p$10);
            const _p$11 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge3get(item_4475, "outcome"));
            if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$11)) {
              const _tmp$5 = x_require.val;
              const _p$12 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge3get(item_4475, "rationale"));
              const _tmp$6 = _M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge9and__then(_p$12, () => {
                const _p$13 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge3get(item_4475, "receipt_id"));
                return _p$13;
              }), () => {
                const _p$13 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge3get(item_4475, "decided_at"));
                return _p$13;
              }), () => {
                const _p$13 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(item_4475, "evidence_refs"), "length"));
                return _p$13;
              });
              const _p$13 = "Incomplete choice. Select an outcome or clear all fields to leave it undecided.";
              _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$5, [_tmp$6, _M0FP36vectie14moonchat_2dweb6bridge3add(x_name, _p$13)]);
              break _L;
            }
            x_selected = _M0FP36vectie14moonchat_2dweb6bridge3add(x_selected, 1);
            x_selected;
            const _tmp$5 = x_require.val;
            const _tmp$6 = _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge3get(item_4475, "rationale"), "trim", []);
            const _p$12 = "Rationale is required.";
            _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$5, [_tmp$6, _M0FP36vectie14moonchat_2dweb6bridge3add(x_name, _p$12)]);
            const _tmp$7 = x_require.val;
            const _tmp$8 = _M0FP36vectie14moonchat_2dweb6bridge6global("RegExp");
            const _p$13 = "^[A-Za-z0-9_.-]+$";
            const _p$14 = "";
            const _tmp$9 = _M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge9construct(_tmp$8, [_p$13, _p$14]), "test", [_M0FP36vectie14moonchat_2dweb6bridge3get(item_4475, "receipt_id")]), () => {
              const _p$15 = ".";
              const _p$16 = "..";
              const _p$17 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge4list([_p$15, _p$16]), "includes", [_M0FP36vectie14moonchat_2dweb6bridge3get(item_4475, "receipt_id")]));
              return _p$17;
            });
            const _p$15 = "Use a safe unique proposed receipt ID.";
            _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$7, [_tmp$9, _M0FP36vectie14moonchat_2dweb6bridge3add(x_name, _p$15)]);
            const _tmp$10 = x_require.val;
            const _p$16 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge4call(x_receipts, "has", [_M0FP36vectie14moonchat_2dweb6bridge3get(item_4475, "receipt_id")]));
            const _p$17 = "Receipt ID already exists or is repeated. Never copy a prior receipt as a new one.";
            _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$10, [_p$16, _M0FP36vectie14moonchat_2dweb6bridge3add(x_name, _p$17)]);
            _M0FP36vectie14moonchat_2dweb6bridge4call(x_receipts, "add", [_M0FP36vectie14moonchat_2dweb6bridge3get(item_4475, "receipt_id")]);
            const _tmp$11 = x_require.val;
            const _tmp$12 = _M0FP36vectie14moonchat_2dweb6bridge6global("RegExp");
            const _p$18 = "^\\d{4}-\\d\\d-\\d\\dT\\d\\d:\\d\\d:\\d\\dZ$";
            const _p$19 = "";
            const _tmp$13 = _M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge9construct(_tmp$12, [_p$18, _p$19]), "test", [_M0FP36vectie14moonchat_2dweb6bridge3get(item_4475, "decided_at")]), () => _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("Number"), "isFinite", [_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("Date"), "parse", [_M0FP36vectie14moonchat_2dweb6bridge3get(item_4475, "decided_at")])])), () => {
              const _tmp$14 = _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge9construct(_M0FP36vectie14moonchat_2dweb6bridge6global("Date"), [_M0FP36vectie14moonchat_2dweb6bridge3get(item_4475, "decided_at")]), "toISOString", []);
              const _tmp$15 = _M0FP36vectie14moonchat_2dweb6bridge3get(item_4475, "decided_at");
              const _p$20 = "Z";
              const _p$21 = ".000Z";
              const _p$22 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$14, _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$15, "replace", [_p$20, _p$21]));
              return _p$22;
            });
            const _p$20 = "Enter a real UTC timestamp: YYYY-MM-DDTHH:mm:ssZ.";
            _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$11, [_tmp$13, _M0FP36vectie14moonchat_2dweb6bridge3add(x_name, _p$20)]);
            const _bind$6 = _M0FP36vectie14moonchat_2dweb6bridge7entries(_M0FP36vectie14moonchat_2dweb6bridge3get(item_4475, "evidence_refs"));
            const _bind$7 = _bind$6.len;
            const _bind$8 = _bind$6.buf;
            let _tmp$14 = 0;
            while (true) {
              const _$2 = _tmp$14;
              if (_$2 < _bind$7) {
                const item_5501 = _bind$8[_$2];
                const _tmp$15 = x_require.val;
                const _tmp$16 = _M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge9and__then(item_5501, () => {
                  const _p$21 = _M0FP36vectie14moonchat_2dweb6bridge5equal(item_5501, _M0FP36vectie14moonchat_2dweb6bridge4call(item_5501, "trim", []));
                  return _p$21;
                }), () => {
                  const _tmp$17 = _M0FP36vectie14moonchat_2dweb6bridge6global("RegExp");
                  const _p$21 = "[\\\\:\\x00-\\x1f\\x7f]";
                  const _p$22 = "";
                  const _p$23 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge9construct(_tmp$17, [_p$21, _p$22]), "test", [item_5501]));
                  return _p$23;
                }), () => {
                  const _p$21 = "/";
                  const _p$22 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge4call(item_5501, "startsWith", [_p$21]));
                  return _p$22;
                }), () => {
                  const _p$21 = "/";
                  const _tmp$17 = _M0FP36vectie14moonchat_2dweb6bridge4call(item_5501, "split", [_p$21]);
                  const _p$22 = (x_part) => _M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge9and__then(x_part, () => {
                    const _p$23 = ".";
                    const _p$24 = !_M0FP36vectie14moonchat_2dweb6bridge5equal(x_part, _p$23);
                    return _p$24;
                  }), () => {
                    const _p$23 = "..";
                    const _p$24 = !_M0FP36vectie14moonchat_2dweb6bridge5equal(x_part, _p$23);
                    return _p$24;
                  });
                  return _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$17, "every", [_p$22]);
                });
                const _p$21 = "Evidence must be a workspace-relative slash path, one nonblank path per line.";
                _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$15, [_tmp$16, _M0FP36vectie14moonchat_2dweb6bridge3add(x_name, _p$21)]);
                _tmp$14 = _$2 + 1 | 0;
                continue;
              } else {
                break;
              }
            }
            break _L;
          }
          _tmp$3 = _ + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      const _tmp$4 = x_require.val;
      const _tmp$5 = x_selected;
      const _p$10 = "No explicit choices. Select approve, reject or defer before preview/export.";
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$4, [_tmp$5, _p$10]);
      return _M0FP36vectie14moonchat_2dweb6bridge7missing;
    };
    x_complete.val = _p$9;
    const _p$10 = (x_message) => {
      const _tmp$3 = x_d.val;
      const _p$11 = "status";
      _M0FP36vectie14moonchat_2dweb6bridge3put(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$3, [_p$11]), "textContent", x_message);
      return _M0FP36vectie14moonchat_2dweb6bridge7missing;
    };
    x_status.val = _p$10;
    const _p$11 = () => {
      x_read_token.val = _M0FP36vectie14moonchat_2dweb6bridge3add(x_read_token.val, 1);
      x_read_token.val;
      x_pending.val = _M0FP36vectie14moonchat_2dweb6bridge11null__value;
      x_pending.val;
      const _tmp$3 = x_d.val;
      const _p$12 = "pending";
      _M0FP36vectie14moonchat_2dweb6bridge3put(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$3, [_p$12]), "hidden", true);
      const _tmp$4 = x_d.val;
      const _p$13 = "replace";
      _M0FP36vectie14moonchat_2dweb6bridge3put(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$4, [_p$13]), "disabled", true);
      const _tmp$5 = x_d.val;
      const _p$14 = "merge";
      _M0FP36vectie14moonchat_2dweb6bridge3put(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$5, [_p$14]), "disabled", true);
      const _tmp$6 = x_d.val;
      const _p$15 = "reopen";
      const _tmp$7 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$6, [_p$15]);
      const _p$16 = "";
      _M0FP36vectie14moonchat_2dweb6bridge3put(_tmp$7, "value", _p$16);
      const _tmp$8 = x_d.val;
      const _p$17 = "merge-file";
      const _tmp$9 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$8, [_p$17]);
      const _p$18 = "";
      _M0FP36vectie14moonchat_2dweb6bridge3put(_tmp$9, "value", _p$18);
      const _tmp$10 = x_d.val;
      const _p$19 = "conflicts";
      _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$10, [_p$19]), "replaceChildren", []);
      return _M0FP36vectie14moonchat_2dweb6bridge7missing;
    };
    x_cancel_pending.val = _p$11;
    const _p$12 = () => {
      x_version.val = _M0FP36vectie14moonchat_2dweb6bridge3add(x_version.val, 1);
      x_version.val;
      x_dirty.val = true;
      x_dirty.val;
      x_previewed.val = _M0FP36vectie14moonchat_2dweb6bridge11null__value;
      x_previewed.val;
      const _tmp$3 = x_d.val;
      const _p$13 = "export";
      _M0FP36vectie14moonchat_2dweb6bridge3put(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$3, [_p$13]), "disabled", true);
      const _tmp$4 = x_d.val;
      const _p$14 = "preview-text";
      const _tmp$5 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$4, [_p$14]);
      const _p$15 = "";
      _M0FP36vectie14moonchat_2dweb6bridge3put(_tmp$5, "textContent", _p$15);
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_cancel_pending.val, []);
      const _tmp$6 = x_status.val;
      const _p$16 = "Unverified edits are unsaved. Preview again before exporting.";
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$6, [_p$16]);
      return _M0FP36vectie14moonchat_2dweb6bridge7missing;
    };
    x_changed.val = _p$12;
    const _p$13 = (x_parent, x_title, x_control) => {
      const _tmp$3 = _M0FP36vectie14moonchat_2dweb6bridge6global("document");
      const _p$14 = "label";
      const x_node = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$3, "createElement", [_p$14]);
      _M0FP36vectie14moonchat_2dweb6bridge3put(x_node, "textContent", x_title);
      _M0FP36vectie14moonchat_2dweb6bridge4call(x_node, "append", [x_control]);
      _M0FP36vectie14moonchat_2dweb6bridge4call(x_parent, "append", [x_node]);
      return _M0FP36vectie14moonchat_2dweb6bridge7missing;
    };
    x_label.val = _p$13;
    const _p$14 = (x_choice) => {
      const _tmp$3 = x_fields.val;
      const _p$15 = (x_key) => {
        const _p$16 = "evidence_refs";
        const _p$17 = _M0FP36vectie14moonchat_2dweb6bridge5equal(x_key, _p$16);
        if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$17)) {
          return _M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(x_choice, _M0FP36vectie14moonchat_2dweb6bridge4text(x_key)), "length");
        } else {
          const _tmp$4 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_choice, _M0FP36vectie14moonchat_2dweb6bridge4text(x_key));
          const _p$18 = "";
          const _p$19 = !_M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$4, _p$18);
          return _p$19;
        }
      };
      return _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$3, "some", [_p$15]);
    };
    x_occupied.val = _p$14;
    const _p$15 = (x_form, x_token, x_at_version) => {
      const x_staged = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
      const x_refresh = _M0MPC13ref3Ref3RefGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge7missing);
      const _p$16 = () => {
        const x_display = _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_clone.val, [_M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(x_staged.val, "form"), "choices")]);
        const _bind$3 = _M0FP36vectie14moonchat_2dweb6bridge7entries(_M0FP36vectie14moonchat_2dweb6bridge3get(x_staged.val, "conflicts"));
        const _bind$4 = _bind$3.len;
        const _bind$5 = _bind$3.buf;
        let _tmp$3 = 0;
        while (true) {
          const _ = _tmp$3;
          if (_ < _bind$4) {
            const item_7274 = _bind$5[_];
            const _p$17 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge3get(item_7274, "selected"));
            if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$17)) {
              _M0FP36vectie14moonchat_2dweb6bridge3put(x_display, _M0FP36vectie14moonchat_2dweb6bridge4text(_M0FP36vectie14moonchat_2dweb6bridge3get(item_7274, "index")), _M0FP36vectie14moonchat_2dweb6bridge6object(new _M0TPB5ArrayGUsRP319moonbit_2dcommunity7rabbita2js5ValueEE([{ _0: "decision_id", _1: _M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(item_7274, "local"), "decision_id") }, { _0: "unresolved_conflict", _1: true }], 2)));
            }
            _tmp$3 = _ + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        const _tmp$4 = x_d.val;
        const _p$17 = "pending-text";
        _M0FP36vectie14moonchat_2dweb6bridge3put(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$4, [_p$17]), "textContent", _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("JSON"), "stringify", [x_display, _M0FP36vectie14moonchat_2dweb6bridge11null__value, 2]));
        const _tmp$5 = x_d.val;
        const _p$18 = "merge";
        const _tmp$6 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$5, [_p$18]);
        const _tmp$7 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_staged.val, "conflicts");
        const _p$19 = (x_conflict) => {
          const _p$20 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge3get(x_conflict, "selected"));
          return _p$20;
        };
        _M0FP36vectie14moonchat_2dweb6bridge3put(_tmp$6, "disabled", _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$7, "some", [_p$19]));
        return _M0FP36vectie14moonchat_2dweb6bridge7missing;
      };
      x_refresh.val = _p$16;
      const _p$17 = "merge";
      x_staged.val = _M0FP36vectie14moonchat_2dweb6bridge6object(new _M0TPB5ArrayGUsRP319moonbit_2dcommunity7rabbita2js5ValueEE([{ _0: "mode", _1: _p$17 }, { _0: "form", _1: _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_clone.val, [x_current.val]) }, { _0: "conflicts", _1: _M0FP36vectie14moonchat_2dweb6bridge4list([]) }, { _0: "token", _1: x_token }, { _0: "atVersion", _1: x_at_version }], 5));
      const _tmp$3 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_form, "choices");
      const _p$18 = (x_incoming, x_i) => {
        const x_local = _M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(x_current.val, "choices"), _M0FP36vectie14moonchat_2dweb6bridge4text(x_i));
        const _p$19 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge6invoke(x_occupied.val, [x_local]));
        if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$19)) {
          _M0FP36vectie14moonchat_2dweb6bridge3put(_M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(x_staged.val, "form"), "choices"), _M0FP36vectie14moonchat_2dweb6bridge4text(x_i), _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_clone.val, [x_incoming]));
        } else {
          if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge6invoke(x_occupied.val, [x_incoming]), () => {
            const _p$20 = !_M0FP36vectie14moonchat_2dweb6bridge5equal(_M0FP36vectie14moonchat_2dweb6bridge6invoke(x_canonical.val, [x_local]), _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_canonical.val, [x_incoming]));
            return _p$20;
          }))) {
            const _tmp$4 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_staged.val, "conflicts");
            const _tmp$5 = { _0: "index", _1: x_i };
            const _tmp$6 = { _0: "local", _1: _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_clone.val, [x_local]) };
            const _tmp$7 = { _0: "incoming", _1: _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_clone.val, [x_incoming]) };
            const _p$20 = "";
            _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$4, "push", [_M0FP36vectie14moonchat_2dweb6bridge6object(new _M0TPB5ArrayGUsRP319moonbit_2dcommunity7rabbita2js5ValueEE([_tmp$5, _tmp$6, _tmp$7, { _0: "selected", _1: _p$20 }], 4))]);
          }
        }
        return _M0FP36vectie14moonchat_2dweb6bridge7missing;
      };
      _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$3, "forEach", [_p$18]);
      x_pending.val = x_staged.val;
      x_pending.val;
      const _bind$3 = _M0FP36vectie14moonchat_2dweb6bridge7entries(_M0FP36vectie14moonchat_2dweb6bridge3get(x_staged.val, "conflicts"));
      const _bind$4 = _bind$3.len;
      const _bind$5 = _bind$3.buf;
      let _tmp$4 = 0;
      while (true) {
        const _ = _tmp$4;
        if (_ < _bind$4) {
          const item_7598 = _bind$5[_];
          const _tmp$5 = _M0FP36vectie14moonchat_2dweb6bridge6global("document");
          const _p$19 = "fieldset";
          const x_box = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$5, "createElement", [_p$19]);
          const _tmp$6 = _M0FP36vectie14moonchat_2dweb6bridge6global("document");
          const _p$20 = "legend";
          const x_legend = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$6, "createElement", [_p$20]);
          const _p$21 = "Resolve whole choice: ";
          _M0FP36vectie14moonchat_2dweb6bridge3put(x_legend, "textContent", _M0FP36vectie14moonchat_2dweb6bridge3add(_p$21, _M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(item_7598, "local"), "decision_id")));
          _M0FP36vectie14moonchat_2dweb6bridge4call(x_box, "append", [x_legend]);
          const _p$22 = "Current choice";
          const _tmp$7 = _M0FP36vectie14moonchat_2dweb6bridge4list([_p$22, _M0FP36vectie14moonchat_2dweb6bridge3get(item_7598, "local")]);
          const _p$23 = "Imported choice";
          const _bind$6 = _M0FP36vectie14moonchat_2dweb6bridge7entries(_M0FP36vectie14moonchat_2dweb6bridge4list([_tmp$7, _M0FP36vectie14moonchat_2dweb6bridge4list([_p$23, _M0FP36vectie14moonchat_2dweb6bridge3get(item_7598, "incoming")])]));
          const _bind$7 = _bind$6.len;
          const _bind$8 = _bind$6.buf;
          let _tmp$8 = 0;
          while (true) {
            const _$2 = _tmp$8;
            if (_$2 < _bind$7) {
              const item_7840 = _bind$8[_$2];
              const x_title = _M0FP36vectie14moonchat_2dweb6bridge3get(item_7840, "0");
              const x_choice = _M0FP36vectie14moonchat_2dweb6bridge3get(item_7840, "1");
              const _tmp$9 = _M0FP36vectie14moonchat_2dweb6bridge6global("document");
              const _p$24 = "h4";
              const x_heading = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$9, "createElement", [_p$24]);
              const _tmp$10 = _M0FP36vectie14moonchat_2dweb6bridge6global("document");
              const _p$25 = "pre";
              const x_text = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$10, "createElement", [_p$25]);
              _M0FP36vectie14moonchat_2dweb6bridge3put(x_heading, "textContent", x_title);
              _M0FP36vectie14moonchat_2dweb6bridge3put(x_text, "textContent", _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("JSON"), "stringify", [x_choice, _M0FP36vectie14moonchat_2dweb6bridge11null__value, 2]));
              _M0FP36vectie14moonchat_2dweb6bridge4call(x_box, "append", [x_heading, x_text]);
              _tmp$8 = _$2 + 1 | 0;
              continue;
            } else {
              break;
            }
          }
          const _tmp$9 = _M0FP36vectie14moonchat_2dweb6bridge6global("document");
          const _p$24 = "select";
          const x_control = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$9, "createElement", [_p$24]);
          const _p$25 = "resolve-";
          _M0FP36vectie14moonchat_2dweb6bridge3put(x_control, "id", _M0FP36vectie14moonchat_2dweb6bridge3add(_p$25, _M0FP36vectie14moonchat_2dweb6bridge3get(item_7598, "index")));
          const _p$26 = "";
          const _p$27 = "Choose explicitly; no default";
          const _tmp$10 = _M0FP36vectie14moonchat_2dweb6bridge4list([_p$26, _p$27]);
          const _p$28 = "local";
          const _p$29 = "Keep the whole current choice";
          const _tmp$11 = _M0FP36vectie14moonchat_2dweb6bridge4list([_p$28, _p$29]);
          const _p$30 = "incoming";
          const _p$31 = "Use the whole imported choice";
          const _bind$9 = _M0FP36vectie14moonchat_2dweb6bridge7entries(_M0FP36vectie14moonchat_2dweb6bridge4list([_tmp$10, _tmp$11, _M0FP36vectie14moonchat_2dweb6bridge4list([_p$30, _p$31])]));
          const _bind$10 = _bind$9.len;
          const _bind$11 = _bind$9.buf;
          let _tmp$12 = 0;
          while (true) {
            const _$2 = _tmp$12;
            if (_$2 < _bind$10) {
              const item_8260 = _bind$11[_$2];
              const x_value = _M0FP36vectie14moonchat_2dweb6bridge3get(item_8260, "0");
              const x_title = _M0FP36vectie14moonchat_2dweb6bridge3get(item_8260, "1");
              const _tmp$13 = _M0FP36vectie14moonchat_2dweb6bridge6global("document");
              const _p$32 = "option";
              const x_option = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$13, "createElement", [_p$32]);
              _M0FP36vectie14moonchat_2dweb6bridge3put(x_option, "value", x_value);
              _M0FP36vectie14moonchat_2dweb6bridge3put(x_option, "textContent", x_title);
              _M0FP36vectie14moonchat_2dweb6bridge4call(x_control, "append", [x_option]);
              _tmp$12 = _$2 + 1 | 0;
              continue;
            } else {
              break;
            }
          }
          const _p$32 = "";
          _M0FP36vectie14moonchat_2dweb6bridge3put(x_control, "value", _p$32);
          const _p$33 = "change";
          const _p$34 = () => {
            const _p$35 = !_M0FP36vectie14moonchat_2dweb6bridge5equal(x_pending.val, x_staged.val);
            if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge11alternative(_M0FP36vectie14moonchat_2dweb6bridge11alternative(_p$35, () => {
              const _p$36 = !_M0FP36vectie14moonchat_2dweb6bridge5equal(x_token, x_read_token.val);
              return _p$36;
            }), () => {
              const _p$36 = !_M0FP36vectie14moonchat_2dweb6bridge5equal(x_at_version, x_version.val);
              return _p$36;
            }))) {
              return _M0FP36vectie14moonchat_2dweb6bridge7missing;
            }
            let _tmp$13;
            const _p$36 = "local";
            const _p$37 = "incoming";
            if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge4list([_p$36, _p$37]), "includes", [_M0FP36vectie14moonchat_2dweb6bridge3get(x_control, "value")]))) {
              _tmp$13 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_control, "value");
            } else {
              const _p$38 = "";
              _tmp$13 = _p$38;
            }
            _M0FP36vectie14moonchat_2dweb6bridge3put(item_7598, "selected", _tmp$13);
            if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge3get(item_7598, "selected"))) {
              _M0FP36vectie14moonchat_2dweb6bridge3put(_M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(x_staged.val, "form"), "choices"), _M0FP36vectie14moonchat_2dweb6bridge4text(_M0FP36vectie14moonchat_2dweb6bridge3get(item_7598, "index")), _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_clone.val, [_M0FP36vectie14moonchat_2dweb6bridge3get(item_7598, _M0FP36vectie14moonchat_2dweb6bridge4text(_M0FP36vectie14moonchat_2dweb6bridge3get(item_7598, "selected")))]));
            }
            _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_refresh.val, []);
            return _M0FP36vectie14moonchat_2dweb6bridge7missing;
          };
          _M0FP36vectie14moonchat_2dweb6bridge4call(x_control, "addEventListener", [_p$33, _p$34]);
          const _tmp$13 = x_label.val;
          const _p$35 = "Resolve outcome, rationale, proposed receipt ID, timestamp and evidence together";
          _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$13, [x_box, _p$35, x_control]);
          const _tmp$14 = x_d.val;
          const _p$36 = "conflicts";
          _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$14, [_p$36]), "append", [x_box]);
          _tmp$4 = _ + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_refresh.val, []);
      const _tmp$5 = x_status.val;
      const _p$19 = "Staged exact-scope merge with ";
      const _tmp$6 = _M0FP36vectie14moonchat_2dweb6bridge3add(_p$19, _M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(x_staged.val, "conflicts"), "length"));
      const _p$20 = " conflicting choice(s). Current choices are unchanged. Resolve every conflict, then merge or cancel.";
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$5, [_M0FP36vectie14moonchat_2dweb6bridge3add(_tmp$6, _p$20)]);
      return _M0FP36vectie14moonchat_2dweb6bridge7missing;
    };
    x_stage_merge.val = _p$15;
    const _p$16 = (x_form) => {
      const x_receipts = _M0FP36vectie14moonchat_2dweb6bridge9construct(_M0FP36vectie14moonchat_2dweb6bridge6global("Set"), [_M0FP36vectie14moonchat_2dweb6bridge3get(data, "prior_receipt_ids")]);
      const _bind$3 = _M0FP36vectie14moonchat_2dweb6bridge7entries(_M0FP36vectie14moonchat_2dweb6bridge3get(x_form, "choices"));
      const _bind$4 = _bind$3.len;
      const _bind$5 = _bind$3.buf;
      let _tmp$3 = 0;
      while (true) {
        const _ = _tmp$3;
        if (_ < _bind$4) {
          const item_9364 = _bind$5[_];
          if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge3get(item_9364, "receipt_id"))) {
            const _tmp$4 = x_require.val;
            const _p$17 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge4call(x_receipts, "has", [_M0FP36vectie14moonchat_2dweb6bridge3get(item_9364, "receipt_id")]));
            const _p$18 = "Merge blocked: proposed receipt ID ";
            const _tmp$5 = _M0FP36vectie14moonchat_2dweb6bridge3add(_p$18, _M0FP36vectie14moonchat_2dweb6bridge3get(item_9364, "receipt_id"));
            const _p$19 = " already exists or is repeated. Resolve differently or cancel and edit the draft. Current choices are unchanged.";
            _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$4, [_p$17, _M0FP36vectie14moonchat_2dweb6bridge3add(_tmp$5, _p$19)]);
            _M0FP36vectie14moonchat_2dweb6bridge4call(x_receipts, "add", [_M0FP36vectie14moonchat_2dweb6bridge3get(item_9364, "receipt_id")]);
          }
          _tmp$3 = _ + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      return _M0FP36vectie14moonchat_2dweb6bridge7missing;
    };
    x_unique_merge_receipts.val = _p$16;
    const _p$17 = () => {
      const _tmp$3 = x_d.val;
      const _p$18 = "choice-list";
      _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$3, [_p$18]), "replaceChildren", []);
      const _tmp$4 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_current.val, "choices");
      const _p$19 = (x_choice, x_i) => {
        const _tmp$5 = _M0FP36vectie14moonchat_2dweb6bridge6global("document");
        const _p$20 = "fieldset";
        const x_box = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$5, "createElement", [_p$20]);
        const _tmp$6 = _M0FP36vectie14moonchat_2dweb6bridge6global("document");
        const _p$21 = "legend";
        const x_legend = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$6, "createElement", [_p$21]);
        const _tmp$7 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_choice, "decision_id");
        const _p$22 = " · ";
        _M0FP36vectie14moonchat_2dweb6bridge3put(x_legend, "textContent", _M0FP36vectie14moonchat_2dweb6bridge3add(_M0FP36vectie14moonchat_2dweb6bridge3add(_tmp$7, _p$22), _M0FP36vectie14moonchat_2dweb6bridge3get(x_choice, "prompt")));
        _M0FP36vectie14moonchat_2dweb6bridge4call(x_box, "append", [x_legend]);
        const _tmp$8 = _M0FP36vectie14moonchat_2dweb6bridge6global("document");
        const _p$23 = "a";
        const x_subject = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$8, "createElement", [_p$23]);
        const _p$24 = "Read subject: ";
        _M0FP36vectie14moonchat_2dweb6bridge3put(x_subject, "textContent", _M0FP36vectie14moonchat_2dweb6bridge3add(_p$24, _M0FP36vectie14moonchat_2dweb6bridge3get(x_choice, "subject_entry_id")));
        const _p$25 = "#entry-";
        const _tmp$9 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_base.val, "entries");
        const _p$26 = (x_e) => {
          const _p$27 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_M0FP36vectie14moonchat_2dweb6bridge3get(x_e, "entry_id"), _M0FP36vectie14moonchat_2dweb6bridge3get(x_choice, "subject_entry_id"));
          return _p$27;
        };
        _M0FP36vectie14moonchat_2dweb6bridge3put(x_subject, "href", _M0FP36vectie14moonchat_2dweb6bridge3add(_p$25, _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$9, "findIndex", [_p$26])));
        _M0FP36vectie14moonchat_2dweb6bridge4call(x_box, "append", [x_subject]);
        const _bind$3 = _M0FP36vectie14moonchat_2dweb6bridge7entries(x_fields.val);
        const _bind$4 = _bind$3.len;
        const _bind$5 = _bind$3.buf;
        let _tmp$10 = 0;
        while (true) {
          const _ = _tmp$10;
          if (_ < _bind$4) {
            const item_10215 = _bind$5[_];
            const _tmp$11 = _M0FP36vectie14moonchat_2dweb6bridge6global("document");
            let _tmp$12;
            const _p$27 = "outcome";
            const _p$28 = _M0FP36vectie14moonchat_2dweb6bridge5equal(item_10215, _p$27);
            if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$28)) {
              const _p$29 = "select";
              _tmp$12 = _p$29;
            } else {
              const _p$29 = "rationale";
              const _p$30 = "evidence_refs";
              if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge4list([_p$29, _p$30]), "includes", [item_10215]))) {
                const _p$31 = "textarea";
                _tmp$12 = _p$31;
              } else {
                const _p$31 = "input";
                _tmp$12 = _p$31;
              }
            }
            const x_control = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$11, "createElement", [_tmp$12]);
            const _p$29 = "choice-";
            const _tmp$13 = _M0FP36vectie14moonchat_2dweb6bridge3add(_p$29, x_i);
            const _p$30 = "-";
            _M0FP36vectie14moonchat_2dweb6bridge3put(x_control, "id", _M0FP36vectie14moonchat_2dweb6bridge3add(_M0FP36vectie14moonchat_2dweb6bridge3add(_tmp$13, _p$30), item_10215));
            const _p$31 = "outcome";
            const _p$32 = _M0FP36vectie14moonchat_2dweb6bridge5equal(item_10215, _p$31);
            if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$32)) {
              const _p$33 = "";
              const _p$34 = "approve";
              const _p$35 = "reject";
              const _p$36 = "defer";
              const _bind$6 = _M0FP36vectie14moonchat_2dweb6bridge7entries(_M0FP36vectie14moonchat_2dweb6bridge4list([_p$33, _p$34, _p$35, _p$36]));
              const _bind$7 = _bind$6.len;
              const _bind$8 = _bind$6.buf;
              let _tmp$14 = 0;
              while (true) {
                const _$2 = _tmp$14;
                if (_$2 < _bind$7) {
                  const item_10464 = _bind$8[_$2];
                  const _tmp$15 = _M0FP36vectie14moonchat_2dweb6bridge6global("document");
                  const _p$37 = "option";
                  const x_option = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$15, "createElement", [_p$37]);
                  _M0FP36vectie14moonchat_2dweb6bridge3put(x_option, "value", item_10464);
                  _M0FP36vectie14moonchat_2dweb6bridge3put(x_option, "textContent", _M0FP36vectie14moonchat_2dweb6bridge11alternative(item_10464, () => {
                    const _p$38 = "Undecided (no default approval)";
                    return _p$38;
                  }));
                  _M0FP36vectie14moonchat_2dweb6bridge4call(x_control, "append", [x_option]);
                  _tmp$14 = _$2 + 1 | 0;
                  continue;
                } else {
                  break;
                }
              }
            }
            const _p$33 = "decided_at";
            const _p$34 = _M0FP36vectie14moonchat_2dweb6bridge5equal(item_10215, _p$33);
            if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$34)) {
              const _p$35 = "YYYY-MM-DDTHH:mm:ssZ";
              _M0FP36vectie14moonchat_2dweb6bridge3put(x_control, "placeholder", _p$35);
            }
            let _tmp$14;
            const _p$35 = "evidence_refs";
            const _p$36 = _M0FP36vectie14moonchat_2dweb6bridge5equal(item_10215, _p$35);
            if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$36)) {
              const _tmp$15 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_choice, _M0FP36vectie14moonchat_2dweb6bridge4text(item_10215));
              const _p$37 = "\n";
              _tmp$14 = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$15, "join", [_p$37]);
            } else {
              _tmp$14 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_choice, _M0FP36vectie14moonchat_2dweb6bridge4text(item_10215));
            }
            _M0FP36vectie14moonchat_2dweb6bridge3put(x_control, "value", _tmp$14);
            let _tmp$15;
            const _p$37 = "outcome";
            const _p$38 = _M0FP36vectie14moonchat_2dweb6bridge5equal(item_10215, _p$37);
            if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$38)) {
              const _p$39 = "change";
              _tmp$15 = _p$39;
            } else {
              const _p$39 = "input";
              _tmp$15 = _p$39;
            }
            const _tmp$16 = _tmp$15;
            const _p$39 = () => {
              const _tmp$17 = _M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(x_current.val, "choices"), _M0FP36vectie14moonchat_2dweb6bridge4text(x_i));
              const _tmp$18 = _M0FP36vectie14moonchat_2dweb6bridge4text(item_10215);
              let _tmp$19;
              const _p$40 = "evidence_refs";
              const _p$41 = _M0FP36vectie14moonchat_2dweb6bridge5equal(item_10215, _p$40);
              if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$41)) {
                const _tmp$20 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_control, "value");
                const _p$42 = "";
                const _p$43 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$20, _p$42);
                if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$43)) {
                  _tmp$19 = _M0FP36vectie14moonchat_2dweb6bridge4list([]);
                } else {
                  const _tmp$21 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_control, "value");
                  const _p$44 = "\n";
                  _tmp$19 = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$21, "split", [_p$44]);
                }
              } else {
                _tmp$19 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_control, "value");
              }
              _M0FP36vectie14moonchat_2dweb6bridge3put(_tmp$17, _tmp$18, _tmp$19);
              _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_changed.val, []);
              return _M0FP36vectie14moonchat_2dweb6bridge7missing;
            };
            _M0FP36vectie14moonchat_2dweb6bridge4call(x_control, "addEventListener", [_tmp$16, _p$39]);
            const _tmp$17 = x_label.val;
            const _p$40 = "Explicit outcome";
            const _tmp$18 = { _0: "outcome", _1: _p$40 };
            const _p$41 = "Rationale";
            const _tmp$19 = { _0: "rationale", _1: _p$41 };
            const _p$42 = "Proposed receipt ID (not an authenticated receipt)";
            const _tmp$20 = { _0: "receipt_id", _1: _p$42 };
            const _p$43 = "Decision time (declared UTC)";
            const _tmp$21 = { _0: "decided_at", _1: _p$43 };
            const _p$44 = "Evidence references (one workspace-relative path per line)";
            _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$17, [x_box, _M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge6object(new _M0TPB5ArrayGUsRP319moonbit_2dcommunity7rabbita2js5ValueEE([_tmp$18, _tmp$19, _tmp$20, _tmp$21, { _0: "evidence_refs", _1: _p$44 }], 5)), _M0FP36vectie14moonchat_2dweb6bridge4text(item_10215)), x_control]);
            _tmp$10 = _ + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        const _tmp$11 = _M0FP36vectie14moonchat_2dweb6bridge6global("document");
        const _p$27 = "button";
        const x_clear = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$11, "createElement", [_p$27]);
        const _p$28 = "button";
        _M0FP36vectie14moonchat_2dweb6bridge3put(x_clear, "type", _p$28);
        const _p$29 = "clear-";
        _M0FP36vectie14moonchat_2dweb6bridge3put(x_clear, "id", _M0FP36vectie14moonchat_2dweb6bridge3add(_p$29, x_i));
        const _p$30 = "Clear this choice to undecided";
        _M0FP36vectie14moonchat_2dweb6bridge3put(x_clear, "textContent", _p$30);
        const _p$31 = "click";
        const _p$32 = () => {
          _M0FP36vectie14moonchat_2dweb6bridge3put(_M0FP36vectie14moonchat_2dweb6bridge3get(x_current.val, "choices"), _M0FP36vectie14moonchat_2dweb6bridge4text(x_i), _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_clone.val, [_M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(x_base.val, "choices"), _M0FP36vectie14moonchat_2dweb6bridge4text(x_i))]));
          _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_changed.val, []);
          _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_render.val, []);
          const _tmp$12 = x_d.val;
          const _p$33 = "choice-";
          const _tmp$13 = _M0FP36vectie14moonchat_2dweb6bridge3add(_p$33, x_i);
          const _p$34 = "-outcome";
          _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$12, [_M0FP36vectie14moonchat_2dweb6bridge3add(_tmp$13, _p$34)]), "focus", []);
          return _M0FP36vectie14moonchat_2dweb6bridge7missing;
        };
        _M0FP36vectie14moonchat_2dweb6bridge4call(x_clear, "addEventListener", [_p$31, _p$32]);
        _M0FP36vectie14moonchat_2dweb6bridge4call(x_box, "append", [x_clear]);
        const _tmp$12 = x_d.val;
        const _p$33 = "choice-list";
        _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$12, [_p$33]), "append", [x_box]);
        return _M0FP36vectie14moonchat_2dweb6bridge7missing;
      };
      _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$4, "forEach", [_p$19]);
      return _M0FP36vectie14moonchat_2dweb6bridge7missing;
    };
    x_render.val = _p$17;
    const _p$18 = (x_fn) => {
      const _bind$3 = _M0FP36vectie14moonchat_2dweb6bridge7attempt(() => {
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_fn, []);
        return _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4None__;
      });
      if (_bind$3.$tag === 1) {
        const _Ok = _bind$3;
        const _x = _Ok._0;
        if (_x.$tag === 1) {
          const _Some = _x;
          const _result = _Some._0;
          return _result;
        }
      } else {
        const _Err = _bind$3;
        const _failure = _Err._0;
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_status.val, [_M0FP36vectie14moonchat_2dweb6bridge3get(_failure, "message")]);
      }
      return _M0FP36vectie14moonchat_2dweb6bridge7missing;
    };
    x_attempt.val = _p$18;
    const _p$19 = (x_text, x_name) => {
      const x_url = new _M0TPB8MutLocalGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge11null__value);
      const x_link = new _M0TPB8MutLocalGRP319moonbit_2dcommunity7rabbita2js5ValueE(_M0FP36vectie14moonchat_2dweb6bridge11null__value);
      const download = _M0FP36vectie14moonchat_2dweb6bridge7attempt(() => {
        const _tmp$3 = _M0FP36vectie14moonchat_2dweb6bridge6global("URL");
        const _tmp$4 = _M0FP36vectie14moonchat_2dweb6bridge6global("Blob");
        const _tmp$5 = _M0FP36vectie14moonchat_2dweb6bridge4list([x_text]);
        const _p$20 = "application/json;charset=utf-8";
        x_url.val = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$3, "createObjectURL", [_M0FP36vectie14moonchat_2dweb6bridge9construct(_tmp$4, [_tmp$5, _M0FP36vectie14moonchat_2dweb6bridge6object(new _M0TPB5ArrayGUsRP319moonbit_2dcommunity7rabbita2js5ValueEE([{ _0: "type", _1: _p$20 }], 1))])]);
        x_url.val;
        const _tmp$6 = _M0FP36vectie14moonchat_2dweb6bridge6global("document");
        const _p$21 = "a";
        x_link.val = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$6, "createElement", [_p$21]);
        x_link.val;
        _M0FP36vectie14moonchat_2dweb6bridge3put(x_link.val, "href", x_url.val);
        _M0FP36vectie14moonchat_2dweb6bridge3put(x_link.val, "download", x_name);
        _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge6global("document"), "body"), "append", [x_link.val]);
        _M0FP36vectie14moonchat_2dweb6bridge4call(x_link.val, "click", []);
        return _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4None__;
      });
      if (_M0FP36vectie14moonchat_2dweb6bridge5truth(x_link.val)) {
        _M0FP36vectie14moonchat_2dweb6bridge4call(x_link.val, "remove", []);
      }
      if (_M0FP36vectie14moonchat_2dweb6bridge5truth(x_url.val)) {
        const _tmp$3 = _M0FP36vectie14moonchat_2dweb6bridge6global("setTimeout");
        const _p$20 = () => _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("URL"), "revokeObjectURL", [x_url.val]);
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$3, [_p$20, 1000]);
      }
      if (download.$tag === 0) {
        const _Err = download;
        const _failure = _Err._0;
        return _M0FP36vectie14moonchat_2dweb6bridge12throw__error(_failure);
      }
      const _tmp$3 = x_status.val;
      const _p$20 = "Download requested: ";
      const _tmp$4 = _M0FP36vectie14moonchat_2dweb6bridge3add(_p$20, x_name);
      const _p$21 = ". Verify the saved file. This remains an unverified draft; nothing was applied.";
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$3, [_M0FP36vectie14moonchat_2dweb6bridge3add(_tmp$4, _p$21)]);
      return _M0FP36vectie14moonchat_2dweb6bridge7missing;
    };
    x_download.val = _p$19;
    const _p$20 = (x_control_i_d, x_mode) => _M0FP36vectie14moonchat_2dweb6bridge7promise((_cont, _err_cont) => {
      const x_file = _M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge6invoke(x_d.val, [x_control_i_d]), "files"), () => _M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge6invoke(x_d.val, [x_control_i_d]), "files"), _M0FP36vectie14moonchat_2dweb6bridge4text(0)));
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_cancel_pending.val, []);
      const _p$21 = !_M0FP36vectie14moonchat_2dweb6bridge5truth(x_file);
      if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$21)) {
        return new _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok(new _M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4Some(_M0FP36vectie14moonchat_2dweb6bridge7missing));
      }
      const x_token = x_read_token.val;
      const x_at_version = x_version.val;
      const _tmp$3 = x_d.val;
      const _p$22 = "pending-title";
      const _tmp$4 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$3, [_p$22]);
      let _tmp$5;
      const _p$23 = "merge";
      const _p$24 = _M0FP36vectie14moonchat_2dweb6bridge5equal(x_mode, _p$23);
      if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$24)) {
        const _p$25 = "Merge another partial draft?";
        _tmp$5 = _p$25;
      } else {
        const _p$25 = "Replace current draft?";
        _tmp$5 = _p$25;
      }
      _M0FP36vectie14moonchat_2dweb6bridge3put(_tmp$4, "textContent", _tmp$5);
      const _tmp$6 = x_d.val;
      const _p$25 = "pending-details";
      const _tmp$7 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$6, [_p$25]);
      let _tmp$8;
      const _p$26 = "merge";
      const _p$27 = _M0FP36vectie14moonchat_2dweb6bridge5equal(x_mode, _p$26);
      if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_p$27)) {
        const _p$28 = "Only this exact native review form and named reviewer are accepted. Blank choices never erase work. Conflicts require one whole choice; individual fields are never spliced. Nothing changes until you click Merge resolved draft.";
        _tmp$8 = _p$28;
      } else {
        const _p$28 = "This will discard current page edits. Cancel to keep them. Imported names are still unverified.";
        _tmp$8 = _p$28;
      }
      _M0FP36vectie14moonchat_2dweb6bridge3put(_tmp$7, "textContent", _tmp$8);
      const _tmp$9 = x_d.val;
      const _p$28 = "replace";
      const _tmp$10 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$9, [_p$28]);
      const _p$29 = "replace";
      const _p$30 = !_M0FP36vectie14moonchat_2dweb6bridge5equal(x_mode, _p$29);
      _M0FP36vectie14moonchat_2dweb6bridge3put(_tmp$10, "hidden", _p$30);
      const _tmp$11 = x_d.val;
      const _p$31 = "merge";
      const _tmp$12 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$11, [_p$31]);
      const _p$32 = "merge";
      const _p$33 = !_M0FP36vectie14moonchat_2dweb6bridge5equal(x_mode, _p$32);
      _M0FP36vectie14moonchat_2dweb6bridge3put(_tmp$12, "hidden", _p$33);
      const _tmp$13 = x_d.val;
      const _p$34 = "pending";
      _M0FP36vectie14moonchat_2dweb6bridge3put(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$13, [_p$34]), "hidden", false);
      const _tmp$14 = x_d.val;
      const _p$35 = "pending-text";
      const _tmp$15 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$14, [_p$35]);
      const _p$36 = "Reading selected local draft…";
      _M0FP36vectie14moonchat_2dweb6bridge3put(_tmp$15, "textContent", _p$36);
      const _tmp$16 = x_status.val;
      const _p$37 = "Reading draft. Current choices are unchanged.";
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$16, [_p$37]);
      const _bind$3 = _M0FP36vectie14moonchat_2dweb6bridge14attempt__async((_cont$2, _err_cont$2) => {
        const _tmp$17 = x_require.val;
        const _p$38 = _M0FP36vectie14moonchat_2dweb6bridge6number(_M0FP36vectie14moonchat_2dweb6bridge3get(x_file, "size")) > _M0FP36vectie14moonchat_2dweb6bridge6number(0);
        const _tmp$18 = _M0FP36vectie14moonchat_2dweb6bridge9and__then(_p$38, () => {
          const _p$39 = _M0FP36vectie14moonchat_2dweb6bridge6number(_M0FP36vectie14moonchat_2dweb6bridge3get(x_file, "size")) <= _M0FP36vectie14moonchat_2dweb6bridge6number(x_m_a_x.val);
          return _p$39;
        });
        const _p$39 = "Draft must contain 1 byte through 2 MiB.";
        const _bind$4 = _M0FP36vectie14moonchat_2dweb6bridge15checked__invoke(_tmp$17, [_tmp$18, _p$39]);
        if (_bind$4.$tag === 1) {
          const _ok = _bind$4;
          _ok._0;
        } else {
          return _bind$4;
        }
        const _bind$5 = _M0FP36vectie14moonchat_2dweb6bridge4wait(() => _M0FP36vectie14moonchat_2dweb6bridge4call(x_file, "arrayBuffer", []), (_cont_param) => {
          let _err;
          _L: {
            const _bind$6 = _M0FP36vectie14moonchat_2dweb9decisions7_2amainN16_2aasync__driverS833(new _M0DTP36vectie14moonchat_2dweb9decisions48_24vectie_2fmoonchat_2dweb_2fdecisions_2e_2amainL5StateS2818State__0(_cont_param, x_d, x_clone, x_pending, x_version, x_read_token, x_m_a_x, x_require, x_keys, x_strict_parse, x_check_shape, x_status, x_stage_merge, x_mode, x_token, x_at_version));
            let _bind$7;
            if (_bind$6.$tag === 1) {
              const _ok = _bind$6;
              _bind$7 = _ok._0;
            } else {
              const _err$2 = _bind$6;
              _err = _err$2._0;
              break _L;
            }
            if (_bind$7 === undefined) {
              return;
            } else {
              const _Some = _bind$7;
              const _payload = _Some;
              _cont$2(_payload);
              return;
            }
          }
          _err_cont$2(_err);
        }, _err_cont$2);
        let _tmp$19;
        if (_bind$5.$tag === 1) {
          const _ok = _bind$5;
          _tmp$19 = _ok._0;
        } else {
          return _bind$5;
        }
        const _tmp$20 = _tmp$19;
        if (_tmp$20.$tag === 1) {
          const _Some = _tmp$20;
          const _payload = _Some._0;
          return _M0FP36vectie14moonchat_2dweb9decisions7_2amainN16_2aasync__driverS833(new _M0DTP36vectie14moonchat_2dweb9decisions48_24vectie_2fmoonchat_2dweb_2fdecisions_2e_2amainL5StateS2818State__0(_payload, x_d, x_clone, x_pending, x_version, x_read_token, x_m_a_x, x_require, x_keys, x_strict_parse, x_check_shape, x_status, x_stage_merge, x_mode, x_token, x_at_version));
        } else {
          return new _M0DTPC16result6ResultGOORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok(undefined);
        }
      }, (_cont_param) => {
        let _err;
        _L: {
          const _bind$4 = _M0FP36vectie14moonchat_2dweb9decisions7_2amainN16_2aasync__driverS832(new _M0DTP36vectie14moonchat_2dweb9decisions48_24vectie_2fmoonchat_2dweb_2fdecisions_2e_2amainL5StateS2778State__0(_cont_param, x_version, x_read_token, x_status, x_cancel_pending, x_token, x_at_version));
          let _tmp$17;
          if (_bind$4.$tag === 1) {
            const _ok = _bind$4;
            _tmp$17 = _ok._0;
          } else {
            const _err$2 = _bind$4;
            _err = _err$2._0;
            break _L;
          }
          const _tmp$18 = _tmp$17;
          if (_tmp$18.$tag === 1) {
            const _Some = _tmp$18;
            const _payload = _Some._0;
            _cont(_payload);
            return;
          } else {
            return;
          }
        }
        _err_cont(_err);
      }, _err_cont);
      let _bind$4;
      if (_bind$3.$tag === 1) {
        const _ok = _bind$3;
        _bind$4 = _ok._0;
      } else {
        return _bind$3;
      }
      if (_bind$4 === undefined) {
        return new _M0DTPC16result6ResultGORP319moonbit_2dcommunity7rabbita2js5ValueRPC15error5ErrorE2Ok(_M0DTPC16option6OptionGRP319moonbit_2dcommunity7rabbita2js5ValueE4None__);
      } else {
        const _Some = _bind$4;
        const _payload = _Some;
        return _M0FP36vectie14moonchat_2dweb9decisions7_2amainN16_2aasync__driverS832(new _M0DTP36vectie14moonchat_2dweb9decisions48_24vectie_2fmoonchat_2dweb_2fdecisions_2e_2amainL5StateS2778State__0(_payload, x_version, x_read_token, x_status, x_cancel_pending, x_token, x_at_version));
      }
    });
    x_read_draft.val = _p$20;
    const _p$21 = (x_id) => _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("document"), "getElementById", [x_id]);
    x_d.val = _p$21;
    const _p$22 = (x_value) => _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("JSON"), "parse", [_M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("JSON"), "stringify", [x_value])]);
    x_clone.val = _p$22;
    x_base.val = _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_clone.val, [_M0FP36vectie14moonchat_2dweb6bridge3get(data, "form")]);
    const _p$23 = "outcome";
    const _p$24 = "rationale";
    const _p$25 = "receipt_id";
    const _p$26 = "decided_at";
    const _p$27 = "evidence_refs";
    x_fields.val = _M0FP36vectie14moonchat_2dweb6bridge4list([_p$23, _p$24, _p$25, _p$26, _p$27]);
    x_current.val = _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_clone.val, [x_base.val]);
    x_previewed.val = _M0FP36vectie14moonchat_2dweb6bridge11null__value;
    x_pending.val = _M0FP36vectie14moonchat_2dweb6bridge11null__value;
    x_version.val = 0;
    x_read_token.val = 0;
    x_dirty.val = false;
    const _p$28 = _M0FP36vectie14moonchat_2dweb6bridge6number(2) * _M0FP36vectie14moonchat_2dweb6bridge6number(1024);
    const _p$29 = _M0FP36vectie14moonchat_2dweb6bridge6number(_p$28) * _M0FP36vectie14moonchat_2dweb6bridge6number(1024);
    x_m_a_x.val = _p$29;
    const _tmp$3 = x_d.val;
    const _p$30 = "preview";
    const _tmp$4 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$3, [_p$30]);
    const _p$31 = "click";
    const _p$32 = () => {
      const _tmp$5 = x_attempt.val;
      const _p$33 = () => {
        x_previewed.val = _M0FP36vectie14moonchat_2dweb6bridge11null__value;
        x_previewed.val;
        const _tmp$6 = x_d.val;
        const _p$34 = "export";
        _M0FP36vectie14moonchat_2dweb6bridge3put(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$6, [_p$34]), "disabled", true);
        const _tmp$7 = x_d.val;
        const _p$35 = "preview-text";
        const _tmp$8 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$7, [_p$35]);
        const _p$36 = "";
        _M0FP36vectie14moonchat_2dweb6bridge3put(_tmp$8, "textContent", _p$36);
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_complete.val, [x_current.val]);
        const _tmp$9 = _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("JSON"), "stringify", [x_current.val, _M0FP36vectie14moonchat_2dweb6bridge11null__value, 2]);
        const _p$37 = "\n";
        x_previewed.val = _M0FP36vectie14moonchat_2dweb6bridge3add(_tmp$9, _p$37);
        x_previewed.val;
        const _tmp$10 = x_d.val;
        const _p$38 = "preview-text";
        const _tmp$11 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$10, [_p$38]);
        const _p$39 = "UNVERIFIED DECISION SUBMISSION — not a review receipt\n";
        _M0FP36vectie14moonchat_2dweb6bridge3put(_tmp$11, "textContent", _M0FP36vectie14moonchat_2dweb6bridge3add(_p$39, x_previewed.val));
        const _tmp$12 = x_d.val;
        const _p$40 = "export";
        _M0FP36vectie14moonchat_2dweb6bridge3put(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$12, [_p$40]), "disabled", false);
        const _tmp$13 = x_status.val;
        const _p$41 = "Local checks passed. Inspect the exact form below. Export then run the unchanged native preview against the retained bundle and source.";
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$13, [_p$41]);
        return _M0FP36vectie14moonchat_2dweb6bridge7missing;
      };
      return _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$5, [_p$33]);
    };
    _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$4, "addEventListener", [_p$31, _p$32]);
    const _tmp$5 = x_d.val;
    const _p$33 = "export";
    const _tmp$6 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$5, [_p$33]);
    const _p$34 = "click";
    const _p$35 = () => {
      const _tmp$7 = x_attempt.val;
      const _p$36 = () => {
        const _tmp$8 = x_require.val;
        const _tmp$9 = _M0FP36vectie14moonchat_2dweb6bridge9and__then(x_previewed.val, () => {
          const _tmp$10 = x_previewed.val;
          const _tmp$11 = _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6global("JSON"), "stringify", [x_current.val, _M0FP36vectie14moonchat_2dweb6bridge11null__value, 2]);
          const _p$37 = "\n";
          const _p$38 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$10, _M0FP36vectie14moonchat_2dweb6bridge3add(_tmp$11, _p$37));
          return _p$38;
        });
        const _p$37 = "Preview the current choices first.";
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$8, [_tmp$9, _p$37]);
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_complete.val, [x_current.val]);
        const _tmp$10 = x_download.val;
        const _tmp$11 = x_previewed.val;
        const _p$38 = "form.json";
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$10, [_tmp$11, _p$38]);
        return _M0FP36vectie14moonchat_2dweb6bridge7missing;
      };
      return _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$7, [_p$36]);
    };
    _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$6, "addEventListener", [_p$34, _p$35]);
    const _tmp$7 = x_d.val;
    const _p$36 = "save";
    const _tmp$8 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$7, [_p$36]);
    const _p$37 = "click";
    const _p$38 = () => {
      const _tmp$9 = x_attempt.val;
      const _p$39 = () => {
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_check_shape.val, [x_current.val]);
        const _tmp$10 = x_download.val;
        const _tmp$11 = _M0FP36vectie14moonchat_2dweb6bridge6global("JSON");
        const _p$40 = "moonchat.unverified-decision-draft.v1";
        const _tmp$12 = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$11, "stringify", [_M0FP36vectie14moonchat_2dweb6bridge6object(new _M0TPB5ArrayGUsRP319moonbit_2dcommunity7rabbita2js5ValueEE([{ _0: "format", _1: _p$40 }, { _0: "form", _1: x_current.val }], 2)), _M0FP36vectie14moonchat_2dweb6bridge11null__value, 2]);
        const _p$41 = "\n";
        const _tmp$13 = _M0FP36vectie14moonchat_2dweb6bridge3add(_tmp$12, _p$41);
        const _p$42 = "unverified-draft.json";
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$10, [_tmp$13, _p$42]);
        return _M0FP36vectie14moonchat_2dweb6bridge7missing;
      };
      return _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$9, [_p$39]);
    };
    _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$8, "addEventListener", [_p$37, _p$38]);
    const _tmp$9 = x_d.val;
    const _p$39 = "reopen";
    const _tmp$10 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$9, [_p$39]);
    const _p$40 = "change";
    const _p$41 = () => {
      const _tmp$11 = x_read_draft.val;
      const _p$42 = "reopen";
      const _p$43 = "replace";
      return _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$11, [_p$42, _p$43]);
    };
    _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$10, "addEventListener", [_p$40, _p$41]);
    const _tmp$11 = x_d.val;
    const _p$42 = "merge-file";
    const _tmp$12 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$11, [_p$42]);
    const _p$43 = "change";
    const _p$44 = () => {
      const _tmp$13 = x_read_draft.val;
      const _p$45 = "merge-file";
      const _p$46 = "merge";
      return _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$13, [_p$45, _p$46]);
    };
    _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$12, "addEventListener", [_p$43, _p$44]);
    const _tmp$13 = x_d.val;
    const _p$45 = "replace";
    const _tmp$14 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$13, [_p$45]);
    const _p$46 = "click";
    const _p$47 = () => {
      const _tmp$15 = x_attempt.val;
      const _p$48 = () => {
        const _tmp$16 = x_require.val;
        const _tmp$17 = _M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge9and__then(x_pending.val, () => {
          const _tmp$18 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_pending.val, "mode");
          const _p$49 = "replace";
          const _p$50 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$18, _p$49);
          return _p$50;
        }), () => {
          const _p$49 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_M0FP36vectie14moonchat_2dweb6bridge3get(x_pending.val, "token"), x_read_token.val);
          return _p$49;
        }), () => {
          const _p$49 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_M0FP36vectie14moonchat_2dweb6bridge3get(x_pending.val, "atVersion"), x_version.val);
          return _p$49;
        });
        const _p$49 = "No loaded draft is ready.";
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$16, [_tmp$17, _p$49]);
        x_current.val = _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_clone.val, [_M0FP36vectie14moonchat_2dweb6bridge3get(x_pending.val, "form")]);
        x_current.val;
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_changed.val, []);
        x_dirty.val = false;
        x_dirty.val;
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_render.val, []);
        const _tmp$18 = x_status.val;
        const _p$50 = "Saved draft reopened. Identity remains unverified. Preview again before exporting.";
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$18, [_p$50]);
        const _tmp$19 = x_d.val;
        const _p$51 = "preview";
        _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$19, [_p$51]), "focus", []);
        return _M0FP36vectie14moonchat_2dweb6bridge7missing;
      };
      return _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$15, [_p$48]);
    };
    _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$14, "addEventListener", [_p$46, _p$47]);
    const _tmp$15 = x_d.val;
    const _p$48 = "merge";
    const _tmp$16 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$15, [_p$48]);
    const _p$49 = "click";
    const _p$50 = () => {
      const _tmp$17 = x_attempt.val;
      const _p$51 = () => {
        const _tmp$18 = x_require.val;
        const _tmp$19 = _M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge9and__then(_M0FP36vectie14moonchat_2dweb6bridge9and__then(x_pending.val, () => {
          const _tmp$20 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_pending.val, "mode");
          const _p$52 = "merge";
          const _p$53 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_tmp$20, _p$52);
          return _p$53;
        }), () => {
          const _p$52 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_M0FP36vectie14moonchat_2dweb6bridge3get(x_pending.val, "token"), x_read_token.val);
          return _p$52;
        }), () => {
          const _p$52 = _M0FP36vectie14moonchat_2dweb6bridge5equal(_M0FP36vectie14moonchat_2dweb6bridge3get(x_pending.val, "atVersion"), x_version.val);
          return _p$52;
        });
        const _p$52 = "No staged merge is ready.";
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$18, [_tmp$19, _p$52]);
        const _tmp$20 = x_require.val;
        const _tmp$21 = _M0FP36vectie14moonchat_2dweb6bridge3get(x_pending.val, "conflicts");
        const _p$53 = (x_conflict) => _M0FP36vectie14moonchat_2dweb6bridge3get(x_conflict, "selected");
        const _tmp$22 = _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$21, "every", [_p$53]);
        const _p$54 = "Resolve every conflicting choice before merging.";
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$20, [_tmp$22, _p$54]);
        const x_merged = _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_check_shape.val, [_M0FP36vectie14moonchat_2dweb6bridge6invoke(x_clone.val, [_M0FP36vectie14moonchat_2dweb6bridge3get(x_pending.val, "form")])]);
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_unique_merge_receipts.val, [x_merged]);
        x_current.val = x_merged;
        x_current.val;
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_changed.val, []);
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_render.val, []);
        const _tmp$23 = x_status.val;
        const _p$55 = "Drafts merged locally. Choices remain unverified and unsaved. Preview again before exporting; native preview is still required.";
        _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$23, [_p$55]);
        const _tmp$24 = x_d.val;
        const _p$56 = "preview";
        _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$24, [_p$56]), "focus", []);
        return _M0FP36vectie14moonchat_2dweb6bridge7missing;
      };
      return _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$17, [_p$51]);
    };
    _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$16, "addEventListener", [_p$49, _p$50]);
    const _tmp$17 = x_d.val;
    const _p$51 = "cancel";
    const _tmp$18 = _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$17, [_p$51]);
    const _p$52 = "click";
    const _p$53 = () => {
      let x_control;
      const _tmp$19 = x_d.val;
      const _p$54 = "merge";
      if (_M0FP36vectie14moonchat_2dweb6bridge5truth(_M0FP36vectie14moonchat_2dweb6bridge3get(_M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$19, [_p$54]), "hidden"))) {
        const _p$55 = "reopen";
        x_control = _p$55;
      } else {
        const _p$55 = "merge-file";
        x_control = _p$55;
      }
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_cancel_pending.val, []);
      const _tmp$20 = x_status.val;
      const _p$55 = "Draft import canceled. Current choices are unchanged.";
      _M0FP36vectie14moonchat_2dweb6bridge6invoke(_tmp$20, [_p$55]);
      _M0FP36vectie14moonchat_2dweb6bridge4call(_M0FP36vectie14moonchat_2dweb6bridge6invoke(x_d.val, [x_control]), "focus", []);
      return _M0FP36vectie14moonchat_2dweb6bridge7missing;
    };
    _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$18, "addEventListener", [_p$52, _p$53]);
    const _tmp$19 = _M0FP36vectie14moonchat_2dweb6bridge6global("window");
    const _p$54 = "beforeunload";
    const _p$55 = (x_event) => {
      if (_M0FP36vectie14moonchat_2dweb6bridge5truth(x_dirty.val)) {
        _M0FP36vectie14moonchat_2dweb6bridge4call(x_event, "preventDefault", []);
        const _p$56 = "";
        _M0FP36vectie14moonchat_2dweb6bridge3put(x_event, "returnValue", _p$56);
      }
      return _M0FP36vectie14moonchat_2dweb6bridge7missing;
    };
    _M0FP36vectie14moonchat_2dweb6bridge4call(_tmp$19, "addEventListener", [_p$54, _p$55]);
    _M0FP36vectie14moonchat_2dweb6bridge6invoke(x_render.val, []);
  })();
})();
