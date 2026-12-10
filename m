Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886638;
	b=U9u5tPkSluIn/eLbOJJ5RM8Vgh0opU48nd+nkZaQ/YHTtdAF0yHMycUpcbUN4qDOxbfF
	 ywCnER/QVljJUG2lmvxwuu4WvEtaIqh3htA3L3ey0sc3np1ax/QYdfw4f6cfJ0tLDUiyt
	 4sLdivcqLkCrLf6xSa/TZTMFKpkENHR/Dr9BvnXKbBvOSRQiWnbBJKiWspFBKZ+4Hq0C9
	 M6jKR9A4DY9d7F02cn421kW94v/BQJx4qySRgKy7EiXWbV9gWtQWTSd61Rcnhl6nspRoy
	 6Qfq+Ja3knvSbO3JkPy5d2S5zCYZ9oM5Ix1S40Q5jfVPFzI8EMsBTnJX1mJteS2Twjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=774UvDCALI/KWGJ2D7P2mfpEA0Rq479zvnXDBQfGL78=;
	b=l0ge7TjuCdp6L2fFKU9NuLdvg+91dnEJDeImkZTUA5+3rJCJn/B2arjYb0pDOCtO3YkA
	 Ga12H15FnALi+0W8Ph84VfIGhwwJ2JDV9HnWMi+Z+2tnsNpcJLbaHNha7aUglPIy21Jd+
	 +h/7R4pIvH+1fxuU7iseilMur6OTJFTHkDY/WaVltJgbp43YSJsyXe+yfliJMXeD6Db9y
	 uGY/29E3uqvGHUkEIJM6bqXGjNP+8pkkR8J9ZA7AWjVl4pObdOfmH34d7fKtlYC4H/Ofn
	 x6+5EMCKuoPvPNl1qshv4Mg0boSL8PoCEplCpp81R+I/JLte9x81kkY/CkFNcGhh4nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yhRdDzSW;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29292606A338
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29292606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yhRdDzSW
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce17949ca90so251433a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 23:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886637; x=1797491437; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=774UvDCALI/KWGJ2D7P2mfpEA0Rq479zvnXDBQfGL78=;
        b=yhRdDzSWavuUxeEc5roAPdJQlHgpuCGv1ULuiEV5fuV7uCJYc4Tf8AxLyP/W0f7DT8
         h7dYodwR9AdY2y9R2A9oAp9SYJ++XowwjQK2d+rszByZnh7kydBHR6iks7rr5+SP2wGE
         qhcZPpQE+cSGbnegyk5EZOCdCaBPtIVnzQ6SqdSkoM1x/IXxOgzFHied40AWhilfRMnN
         LBB1UdO2U910KeX+4WW+izA12YsG9Yw9/ZmL2VtwQzIhzNf8Ixdjd+Uc8c8jWvON2OpH
         CopbIUC7EydWuYmq+K7bMnsSewTMdqxmKi5pY+w36Ao1Pv5ovzlEwtBhDn7YmjwHCE2t
         KEWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886637; x=1797491437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=774UvDCALI/KWGJ2D7P2mfpEA0Rq479zvnXDBQfGL78=;
        b=0ulV9t5yKv4cxMFndM8nC2VXe73WjpSnOfb3j5OXpmBjSuIPRP160x6H3P5buDUJV1
         GAy0prB95jhnEXd+Cp+4T1LeYE0EDNDT4GKJGC9JX2Vuov2iI9LFi+Xr1bpiXq/+yqEk
         5EsymkMYjaWQ0APcLB5dPL9DKdctbEbi6VIq91QLUw6+KfDFsd2NZHunpXTeccvnyb6u
         Bt/CNetWuPh8NKSpvdwZnfCymG2sWqwuWq0VgI0iuM5KEYKnJVoby87xyOzvCFOvF4S3
         NzTQ6R1958R3kTc0ED/O2Th1jNT+sHj4xj8ECvVao3S82gGtXQrafUXbgMjMdL+lhpi5
         vrAg==
X-Forwarded-Encrypted: i=1; AL+hErGscMMRibb/g2A87Z9/aavGp0WcHMWv565nn3rZz2drq9aHKDcpn2MAFWJOb3bwZw24ebK3C34cgcc5e0s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cQKYCRF5tWOa+8lB7PkiW00LSdr5Q1QYJLvms/tzdxf8UQ32C
	+BuDA1mmNHGF8yOBUVXlnAiVTmUTMEDIcRn5duhn2UkFFQB19G2prglu
X-Gm-Gg: AZFdTZckzWMEFHvfkrFfWNQFnuK6ylRuemdb6PK5eNY/H7+zZpNsTC+u+xCT9dK5dsG
	9a18DhX8HD6NbqYS0lDQvi0O2nozslw9GsOPepGAfh/1dXR4KRkyijpNnwjQc+6pbcMogRi8QYp
	wvFz5T9d7FLezsmzlze+ixfAf8/p7oHzvOd5ujKQx9iJ8XjVCfZ7ZGyN/1U2aH+CvfXFMy06nz6
	ol3N5KasZZxewul2RjZNSEltIzBLpB1JKztQFU8PV+nh7H/jdJYAvCPAK0wCMWqY/bzMOzreA95
	2wzcdkdlWfRM4CQIvn5QRM/B7RXH5ZFuzJXhMhdY/bYWaz+MaF0X70zGvfRMm9+5XAC90UVQ6tE
	H3D2AYyxgD/g50Isp166u0IcEtglqDxvcSFc5+AwB3yCHcIQLFZoEQiQe69zDj9jiyVbls4xDQ/
	bk0PYM1kRyIfZNEuXD0r994lNwZlvBsHtQeruW89X2xaJ/k/2HSf3bFOnqN5VWVYriwHPUeil59
	v7c5+v9mejDOmUvhR74gPP6YHd1Ck8YY3sWbn43HF69O0RBceiaFIYKqpUfs3znjZVPYDDy2+LX
	OCE1I+XsKnVd9E+wnR2HSn0TK8zmiBMHXgvZW5K3VDW0lYotdw0QfwmSdZBSx4LxPCaMBRGw8ta
	empFjd0WOyMJy0eyrZ7wTc0MbZEihu6at8DPtufyWLhSOhK4BVEMWAqs=
X-Received: by 2002:a05:6300:67ca:b0:41b:2d4a:68db with SMTP id adf61e73a8af0-41c5aee9490mr5848290637.36.1796886637158;
        Wed, 09 Dec 2026 23:10:37 -0800 (PST)
Received: from [169.254.3.1] ([143.248.188.96])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174704b59sm2952878a12.14.2026.12.09.23.10.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:10:36 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Thu, 10 Dec 2026 16:10:21 +0900
Subject: [PATCH net-next v6 1/2] rust: net: phy: make &mut Device mean
 exclusive access
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-exp-phy-rs-maybelocked-v6-1-9906ef758ec7@gmail.com>
References: <20261210-exp-phy-rs-maybelocked-v6-0-9906ef758ec7@gmail.com>
In-Reply-To: <20261210-exp-phy-rs-maybelocked-v6-0-9906ef758ec7@gmail.com>
To: FUJITA Tomonori <fujita.tomonori@gmail.com>, 
 Trevor Gross <tmgross@umich.edu>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, SeungJong Ha <engineer.jjhama@gmail.com>
X-Mailer: b4 0.15.2

Every callback gets a `&mut Device`, which assumes exclusive access to
the device, but some callbacks run while another path holds
`phy_device->lock`.

Make `&mut Device` mean exclusive access to the state that
`phy_device->lock` protects, so that safe code cannot use that state
without the access. The methods that use it take `&mut self`, including
state(), is_link_up() and the autoneg getters, which read it.

Document when PHYLIB calls the `&mut Device` callbacks without the lock,
with the phy_mii_ioctl() path outside the guarantee, and fix their
SAFETY comments.

genphy_suspend() does not use that state, and the MDIO bus lock
serializes its register access, so it takes `&self`. This prepares for
passing a `&Device` to `suspend`.

No functional change.

Suggested-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
---
 rust/kernel/net/phy.rs | 152 ++++++++++++++++++++++++++++---------------------
 1 file changed, 86 insertions(+), 66 deletions(-)

diff --git a/rust/kernel/net/phy.rs b/rust/kernel/net/phy.rs
index c4e7b1d6c6f4..f0b1e3e91b14 100644
--- a/rust/kernel/net/phy.rs
+++ b/rust/kernel/net/phy.rs
@@ -57,50 +57,75 @@ pub enum DuplexMode {
 /// A [`Device`] instance is created when a callback in [`Driver`] is executed. A PHY driver
 /// executes [`Driver`]'s methods during the callback.
 ///
+/// A `&mut Device` has exclusive access to the state of the `phy_device` that `phy_device->lock`
+/// protects, such as `state`, `link`, `autoneg`, `autoneg_complete`, `speed` and `duplex`, and the
+/// methods that use that state take `&mut self`. A `&Device` makes no such claim.
+///
+/// PHYLIB calls the callbacks that get a `&mut Device` with `phy_device->lock` held, except:
+///
+/// - [`Driver::probe`] and [`Driver::get_features`], which `phy_probe()` calls without the lock
+///   before the device is attached.
+/// - [`Driver::soft_reset`], which `phy_init_hw()` calls without the lock while the state machine
+///   is not running, or from a MAC driver that then ensures exclusive access. `phy_mii_ioctl()`,
+///   which PHYLIB documents as "use at own risk", is outside this guarantee.
+/// - [`Driver::read_status`], when a MAC driver calls `phy_read_status()` directly. The MAC
+///   driver is then responsible for exclusive access.
+///
+/// `phy_probe()` sets `phy_device->drv` before it calls any of these callbacks, and it stays valid
+/// while the driver is bound.
+///
 /// # Invariants
 ///
-/// - Referencing a `phy_device` using this struct asserts that you are in
-///   a context where all methods defined on this struct are safe to call.
-/// - This struct always has a valid `self.0.mdio.dev`.
+/// - `self.0` is a valid `phy_device`, and `self.0.mdio.dev` is a valid `struct device`.
+/// - For the lifetime of a `&mut Device`, no other thread accesses the state of the `phy_device`
+///   that `phy_device->lock` protects, and `self.0.drv` points to a valid `phy_driver`.
 ///
 /// [`struct phy_device`]: srctree/include/linux/phy.h
-// During the calls to most functions in [`Driver`], the C side (`PHYLIB`) holds a lock that is
-// unique for every instance of [`Device`]. `PHYLIB` uses a different serialization technique for
-// [`Driver::resume`] and [`Driver::suspend`]: `PHYLIB` updates `phy_device`'s state with
-// the lock held, thus guaranteeing that [`Driver::resume`] has exclusive access to the instance.
-// [`Driver::resume`] and [`Driver::suspend`] also are called where only one thread can access
-// to the instance.
 #[repr(transparent)]
 pub struct Device(Opaque<bindings::phy_device>);
 
 impl Device {
-    /// Creates a new [`Device`] instance from a raw pointer.
+    /// Creates a new shared [`Device`] reference from a raw pointer.
     ///
     /// # Safety
     ///
     /// For the duration of `'a`,
-    /// - the pointer must point at a valid `phy_device`, and the caller
-    ///   must be in a context where all methods defined on this struct
-    ///   are safe to call.
-    /// - `(*ptr).mdio.dev` must be a valid.
-    unsafe fn from_raw<'a>(ptr: *mut bindings::phy_device) -> &'a mut Self {
+    /// - the pointer must point at a valid `phy_device`.
+    /// - `(*ptr).mdio.dev` must be valid.
+    unsafe fn from_raw<'a>(ptr: *mut bindings::phy_device) -> &'a Self {
         // CAST: `Self` is a `repr(transparent)` wrapper around `bindings::phy_device`.
         let ptr = ptr.cast::<Self>();
-        // SAFETY: by the function requirements the pointer is valid and we have unique access for
-        // the duration of `'a`.
+        // SAFETY: By the function requirements the pointer is valid for `'a`.
+        unsafe { &*ptr }
+    }
+
+    /// Creates a new mutable [`Device`] reference from a raw pointer.
+    ///
+    /// # Safety
+    ///
+    /// For the duration of `'a`,
+    /// - the pointer must point at a valid `phy_device`.
+    /// - `(*ptr).mdio.dev` must be valid.
+    /// - the caller must have the exclusive access that [`Device`] describes.
+    /// - `(*ptr).drv` must point to a valid `phy_driver`.
+    unsafe fn from_raw_mut<'a>(ptr: *mut bindings::phy_device) -> &'a mut Self {
+        // CAST: `Self` is a `repr(transparent)` wrapper around `bindings::phy_device`.
+        let ptr = ptr.cast::<Self>();
+        // SAFETY: By the function requirements the pointer is valid for `'a`. `Opaque` permits
+        // other references to the same `phy_device`, e.g. in a concurrent `&Device` callback.
         unsafe { &mut *ptr }
     }
 
     /// Gets the id of the PHY.
     pub fn phy_id(&self) -> u32 {
         let phydev = self.0.get();
-        // SAFETY: The struct invariant ensures that we may access
-        // this field without additional synchronization.
+        // SAFETY: `phydev` is valid by the type invariant of `Self`. `phy_id` is set by
+        // `phy_device_create()` and never written afterwards.
         unsafe { (*phydev).phy_id }
     }
 
     /// Gets the state of PHY state machine states.
-    pub fn state(&self) -> DeviceState {
+    pub fn state(&mut self) -> DeviceState {
         let phydev = self.0.get();
         // SAFETY: The struct invariant ensures that we may access
         // this field without additional synchronization.
@@ -124,7 +149,7 @@ pub fn state(&self) -> DeviceState {
     ///
     /// It returns true if the link is up.
     #[inline]
-    pub fn is_link_up(&self) -> bool {
+    pub fn is_link_up(&mut self) -> bool {
         let phydev = self.0.get().cast_const();
         // SAFETY: By the type invariant of `Device`, `phydev` points to a valid
         // `struct phy_device`, and there is no concurrent write to this field.
@@ -136,7 +161,7 @@ pub fn is_link_up(&self) -> bool {
     ///
     /// It returns true if auto-negotiation is enabled.
     #[inline]
-    pub fn is_autoneg_enabled(&self) -> bool {
+    pub fn is_autoneg_enabled(&mut self) -> bool {
         let phydev = self.0.get().cast_const();
         // SAFETY: By the type invariant of `Device`, `phydev` points to a valid
         // `struct phy_device`, and there is no concurrent write to this field.
@@ -148,7 +173,7 @@ pub fn is_autoneg_enabled(&self) -> bool {
     ///
     /// It returns true if auto-negotiation is completed.
     #[inline]
-    pub fn is_autoneg_completed(&self) -> bool {
+    pub fn is_autoneg_completed(&mut self) -> bool {
         let phydev = self.0.get().cast_const();
         // SAFETY: By the type invariant of `Device`, `phydev` points to a valid
         // `struct phy_device`, and there is no concurrent write to this field.
@@ -191,8 +216,8 @@ pub fn write<R: reg::Register>(&mut self, reg: R, val: u16) -> Result {
     /// Reads a paged register.
     pub fn read_paged(&mut self, page: u16, regnum: u16) -> Result<u16> {
         let phydev = self.0.get();
-        // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
-        // So it's just an FFI call.
+        // SAFETY: `phydev` is pointing to a valid object, and `phydev->drv` to a valid
+        // `phy_driver`, by the type invariant of `Self`.
         let ret = unsafe { bindings::phy_read_paged(phydev, page.into(), regnum.into()) };
 
         to_result(ret).map(|()| ret as u16)
@@ -239,10 +264,10 @@ pub fn genphy_resume(&mut self) -> Result {
     }
 
     /// Suspends the PHY via `BMCR_PDOWN` bit.
-    pub fn genphy_suspend(&mut self) -> Result {
+    pub fn genphy_suspend(&self) -> Result {
         let phydev = self.0.get();
-        // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
-        // So it's just an FFI call.
+        // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`. The C
+        // function only sets `BMCR_PDOWN`, serialized by the MDIO bus lock.
         to_result(unsafe { bindings::genphy_suspend(phydev) })
     }
 
@@ -309,10 +334,11 @@ impl<T: Driver> Adapter<T> {
     /// `phydev` must be passed by the corresponding callback in `phy_driver`.
     unsafe extern "C" fn soft_reset_callback(phydev: *mut bindings::phy_device) -> c_int {
         from_result(|| {
-            // SAFETY: This callback is called only in contexts
-            // where we hold `phy_device->lock`, so the accessors on
-            // `Device` are okay to call.
-            let dev = unsafe { Device::from_raw(phydev) };
+            // SAFETY: `phy_init_hw()` calls this with `phy_device->lock` held, or without it while
+            // the state machine is not running or a MAC driver ensures exclusive access. The
+            // `phy_mii_ioctl()` path is outside this guarantee, see `Device`. `phy_device->drv` is
+            // set, see `Device`.
+            let dev = unsafe { Device::from_raw_mut(phydev) };
             T::soft_reset(dev)?;
             Ok(0)
         })
@@ -323,11 +349,9 @@ impl<T: Driver> Adapter<T> {
     /// `phydev` must be passed by the corresponding callback in `phy_driver`.
     unsafe extern "C" fn probe_callback(phydev: *mut bindings::phy_device) -> c_int {
         from_result(|| {
-            // SAFETY: This callback is called only in contexts
-            // where we can exclusively access `phy_device` because
-            // it's not published yet, so the accessors on `Device` are okay
-            // to call.
-            let dev = unsafe { Device::from_raw(phydev) };
+            // SAFETY: `phy_probe()` calls this before the device is attached, when no other PHYLIB
+            // path accesses it. `phy_device->drv` is set, see `Device`.
+            let dev = unsafe { Device::from_raw_mut(phydev) };
             T::probe(dev)?;
             Ok(0)
         })
@@ -338,10 +362,9 @@ impl<T: Driver> Adapter<T> {
     /// `phydev` must be passed by the corresponding callback in `phy_driver`.
     unsafe extern "C" fn get_features_callback(phydev: *mut bindings::phy_device) -> c_int {
         from_result(|| {
-            // SAFETY: This callback is called only in contexts
-            // where we hold `phy_device->lock`, so the accessors on
-            // `Device` are okay to call.
-            let dev = unsafe { Device::from_raw(phydev) };
+            // SAFETY: `phy_probe()` calls this without `phy_device->lock`, under the same
+            // assumption as `probe`. `phy_device->drv` is set, see `Device`.
+            let dev = unsafe { Device::from_raw_mut(phydev) };
             T::get_features(dev)?;
             Ok(0)
         })
@@ -354,8 +377,8 @@ impl<T: Driver> Adapter<T> {
         from_result(|| {
             // SAFETY: The C core code ensures that the accessors on
             // `Device` are okay to call even though `phy_device->lock`
-            // might not be held.
-            let dev = unsafe { Device::from_raw(phydev) };
+            // might not be held. `phy_device->drv` is set, see `Device`.
+            let dev = unsafe { Device::from_raw_mut(phydev) };
             T::suspend(dev)?;
             Ok(0)
         })
@@ -366,10 +389,9 @@ impl<T: Driver> Adapter<T> {
     /// `phydev` must be passed by the corresponding callback in `phy_driver`.
     unsafe extern "C" fn resume_callback(phydev: *mut bindings::phy_device) -> c_int {
         from_result(|| {
-            // SAFETY: The C core code ensures that the accessors on
-            // `Device` are okay to call even though `phy_device->lock`
-            // might not be held.
-            let dev = unsafe { Device::from_raw(phydev) };
+            // SAFETY: `__phy_resume()` asserts that `phy_device->lock` is held. `phy_device->drv`
+            // is set, see `Device`.
+            let dev = unsafe { Device::from_raw_mut(phydev) };
             T::resume(dev)?;
             Ok(0)
         })
@@ -380,10 +402,9 @@ impl<T: Driver> Adapter<T> {
     /// `phydev` must be passed by the corresponding callback in `phy_driver`.
     unsafe extern "C" fn config_aneg_callback(phydev: *mut bindings::phy_device) -> c_int {
         from_result(|| {
-            // SAFETY: This callback is called only in contexts
-            // where we hold `phy_device->lock`, so the accessors on
-            // `Device` are okay to call.
-            let dev = unsafe { Device::from_raw(phydev) };
+            // SAFETY: PHYLIB holds `phy_device->lock` when it calls this. `phy_device->drv` is set,
+            // see `Device`.
+            let dev = unsafe { Device::from_raw_mut(phydev) };
             T::config_aneg(dev)?;
             Ok(0)
         })
@@ -394,10 +415,10 @@ impl<T: Driver> Adapter<T> {
     /// `phydev` must be passed by the corresponding callback in `phy_driver`.
     unsafe extern "C" fn read_status_callback(phydev: *mut bindings::phy_device) -> c_int {
         from_result(|| {
-            // SAFETY: This callback is called only in contexts
-            // where we hold `phy_device->lock`, so the accessors on
-            // `Device` are okay to call.
-            let dev = unsafe { Device::from_raw(phydev) };
+            // SAFETY: PHYLIB holds `phy_device->lock` when it calls this, or a MAC driver that
+            // calls `phy_read_status()` directly ensures exclusive access. `phy_device->drv` is
+            // set, see `Device`.
+            let dev = unsafe { Device::from_raw_mut(phydev) };
             T::read_status(dev)?;
             Ok(0)
         })
@@ -410,9 +431,9 @@ impl<T: Driver> Adapter<T> {
         phydev: *mut bindings::phy_device,
         _phydrv: *const bindings::phy_driver,
     ) -> c_int {
-        // SAFETY: This callback is called only in contexts
-        // where we hold `phy_device->lock`, so the accessors on
-        // `Device` are okay to call.
+        // SAFETY: `phydev` and its `mdio.dev` are valid for the duration of the callback.
+        // `phy_bus_match()` calls this without any PHY lock, possibly on a device that is bound
+        // to another driver. A `&Device` makes no claim about the lock.
         let dev = unsafe { Device::from_raw(phydev) };
         T::match_phy_device(dev).into()
     }
@@ -428,8 +449,8 @@ impl<T: Driver> Adapter<T> {
         from_result(|| {
             // SAFETY: This callback is called only in contexts
             // where we hold `phy_device->lock`, so the accessors on
-            // `Device` are okay to call.
-            let dev = unsafe { Device::from_raw(phydev) };
+            // `Device` are okay to call. `phy_device->drv` is set, see `Device`.
+            let dev = unsafe { Device::from_raw_mut(phydev) };
             // CAST: the C side verifies devnum < 32.
             let ret = T::read_mmd(dev, devnum as u8, regnum)?;
             Ok(ret.into())
@@ -448,8 +469,8 @@ impl<T: Driver> Adapter<T> {
         from_result(|| {
             // SAFETY: This callback is called only in contexts
             // where we hold `phy_device->lock`, so the accessors on
-            // `Device` are okay to call.
-            let dev = unsafe { Device::from_raw(phydev) };
+            // `Device` are okay to call. `phy_device->drv` is set, see `Device`.
+            let dev = unsafe { Device::from_raw_mut(phydev) };
             T::write_mmd(dev, devnum as u8, regnum, val)?;
             Ok(0)
         })
@@ -459,10 +480,9 @@ impl<T: Driver> Adapter<T> {
     ///
     /// `phydev` must be passed by the corresponding callback in `phy_driver`.
     unsafe extern "C" fn link_change_notify_callback(phydev: *mut bindings::phy_device) {
-        // SAFETY: This callback is called only in contexts
-        // where we hold `phy_device->lock`, so the accessors on
-        // `Device` are okay to call.
-        let dev = unsafe { Device::from_raw(phydev) };
+        // SAFETY: PHYLIB holds `phy_device->lock` when it calls this. `phy_device->drv` is set,
+        // see `Device`.
+        let dev = unsafe { Device::from_raw_mut(phydev) };
         T::link_change_notify(dev);
     }
 }

-- 
2.54.0

