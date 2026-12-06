Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601212;
	b=a02I5MJnEnnIZPSxBqwm2PwAThB9hSsnmfXqQIb19t1SoqTdhX4sUaiBeJ6ffjpcx72a
	 DfZfaEiQhBcESL78WCzeA8Wh2mKn9DEY1hXgLL4Dg2b8Tc3zaOxqLITwvk7y57PDu4YAw
	 DO8djELrMVDX1/7IxjIF0DffwFKl26ehQuEEi2Nj5xRUtSaqbUv5Tr19y0lDxcBWYhCRZ
	 0cqThhMA3A3sHv2YkI8HJLC1YC/4y/MNxS33PbYUOxeviL+ebZHRxw6KMCYWfIql8sFCq
	 JhdYP9Z/9g2CqhOtq1JNGltdu0UHvBi+EYJ2lODrZ6M4+Mc7TaDsfsCvDSA5QnQ/0Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ju3IuFxRVT9kvJBWg51EHwbz/+CcAiKvOx+8Zo8jiG0=;
	b=WLc5fKIMpFOxCaaIismiDnQbkNjTFBDveOAX8qj2QnABXmQYlOGXeWxMpwlKM/p8fFXj
	 aihxze4iaXCREbUBFMaG4okOrTLxDkOGBwPpnS/rXLR2xBNTFFcjMj01RJC8Jpu0CGXJJ
	 cJNgEarh/CvYiIevgtclp7HfATmHmNM1cfU0KI0N1ooB5am58PwJbIExXk8u6KGu/nLk2
	 Gnfwmgi9ybTzhzPqRrWCM3rgWFWRI+cnyynTTMGOvb+Q+LqGis32bAW2vQ6uKk2IWtxWn
	 J6SuoVrLXhP7AeHNCZ3Dn6dHu19G4gmn9Bc21XjYtIcBCyVIqqsyzdOQ5aKVxq5J0vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFP4oJjF;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4FE606A330
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E4FE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFP4oJjF
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1307840b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796601212; x=1797206012; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ju3IuFxRVT9kvJBWg51EHwbz/+CcAiKvOx+8Zo8jiG0=;
        b=RFP4oJjFgjKDMCcwcPTo8fSnXzAaNTk27rRtBhTmKEZ1YLKbkSXBKcZiq8n+Hpm6i4
         /eTRrcvgfiZyPW8OpXWXRzrkmwVr7Zt3mrWOZzrIBXFrK5f3er9P6oXJYYBm1Df1xMnp
         c5nD9VvEsN1okGeYhM/BhzY6ptahhpz2lq7H1nxMw3odQNzUPQBnT3I2JsgLx0iSgmyG
         6SJgTmOruLBROq8cvjqkyF7jIgdaGLvsM4Wqpk7v2SVy8d4d7+L10NXNXsa167to27xx
         cPzy3rn56qcHHWW6KZLpRNV0P8rAXJeQYLD9HzEfIUFRwmsuBtWy5krrpReBVVTZ6TyG
         5YSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796601212; x=1797206012;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ju3IuFxRVT9kvJBWg51EHwbz/+CcAiKvOx+8Zo8jiG0=;
        b=tff+4Aj6FEJeTPRGx4GX4HNhxsYeCu5AMcDzGITXRyrRVjVlt+aZrSNqJ9ZY0gw3j+
         FVwgH4YcRjt/2p7aeG8okhRhJZzj8kDNgUbBqwlKZTxi536C6ByhvaF93QhS5K3j0Fwn
         nglX6s/TADpPfBK0j0jJyiik35REN2CjYTiApIDg/OrmlN+bfhMu4to7x3td2HHEJKW0
         S+weK2Sy8FU5gccotmf7308/X40Jjs/LHdwojGLFiazWtGRg85rzCRpFgIhHFBk1eBwY
         mQfBBhQhg1r9DCoycdY+IMzGrU4xjD2D8JZyCO+boqgj58ERmxfeVFKelLbGs8nGvkg5
         K6XA==
X-Forwarded-Encrypted: i=1; AL+hErEqJNRC0pJj+aW8NFU1vKn9GKqMBLD1JwyCLTsbmP7zXrBaPBiyB+EoiIS1cj5r2UrgYQ7vS/8odRsxNwU=@vger.kernel.org
X-Gm-Message-State: APuU4Z83KnlxArep6eYl3iL/DfeUaRbxbZje1zRxddxDtKVyIpHhFgA7
	SEkE42HUFF5ahEn1fAODwbKlYkskyc4Gh0RaEXKWjlTDfZw5E2ZYqyxG
X-Gm-Gg: AZFdTZeV4/8lCdo3TCvGgjhqLzrZZPR5HoJFq9yvyta1Pqae0N8peDGuaLOmWMmCtfd
	GU75ZaoPaQi7pGYs2WYV7ZejhNr6TgybeghkLhGIOSaaaeNheZuEMkDm7KQJBUd9KeULY5eYJNO
	B/gBO3nIiXsctcP7fTZWUc4g5SWa9oHK5ukiFNY76t8V0pD2X2Bs2BmSkow+yVzQ254mVxBVvsJ
	GQTy4T+Pej3OmgpJuxpMpYACu/tW3iLgjYtmF0d4Zwjt9GYk2KfNc0Fj0TdPbK51eCYcRhADTw8
	GUJ2orTNtMmdPlSgAaDisyfHeSW4LC+sfZknCbTzH7IR+syZveywKQ8QSb/Qweyyw8OclwAQv23
	3YCO4fYFSC1qIH10RinNYYsNmtZjwsx/qLxdthPlqwwsv5sDOl0nSH19Eq6lIhHtQ1gltdYK2z1
	IRsEDD2XdWoG1iJ3dW0lsdii1SOm49Tsr013LaTaaPqKmP8cTJ7WiOF3/YbV+8YLoslrm8V33Z1
	GRKBP5M5fvIgS67dYU2a43hr6QCuRsWY5/3pyBm3fntTyXi/AnyJmftY81KTpOk9SbHOpnRUsfX
	B2uMwqj26gBwDtoRSMA/5hMYfw2R2IyhnB7o8br2PNGt+R1M6VJfvi+yxJaUMo4y9ci2sJ3NYuY
	HO04WGmc5CJAbHz6OhFaOmMNyCemS769Y4cVso+8KN6Xu32z9Xb4ZIM/Q4l6HOxlIVVuZQ5ztGM
	oRAtIB+kuDZJY=
X-Received: by 2002:a05:6a00:4c17:b0:8a0:76ea:36a2 with SMTP id d2e1a72fcca58-8de2eda9b8dmr7594150b3a.54.1796601211896;
        Sun, 06 Dec 2026 15:53:31 -0800 (PST)
Received: from SeungJong-Mac-mini.local ([210.117.237.143])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e861dsm4727576b3a.9.2026.12.06.15.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:53:31 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Mon, 07 Dec 2026 08:52:58 +0900
Subject: [PATCH net-next v5 2/2] rust: net: phy: pass &Device to suspend,
 read_mmd and write_mmd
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
Message-Id: <20261207-exp-phy-rs-maybelocked-v5-2-d4aca7b67e1f@gmail.com>
References: <20261207-exp-phy-rs-maybelocked-v5-0-d4aca7b67e1f@gmail.com>
In-Reply-To: <20261207-exp-phy-rs-maybelocked-v5-0-d4aca7b67e1f@gmail.com>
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

phy_suspend() calls `suspend` without `phy_device->lock`, also right
after the state machine drops it, and __phy_read_mmd() and
__phy_write_mmd() call `read_mmd` and `write_mmd` with the MDIO bus lock
held but not necessarily `phy_device->lock`. Yet these callbacks get a
`&mut Device` and can call methods such as set_speed() that rely on the
lock.

Pass a `&Device` instead, and document that methods taking the MDIO bus
lock deadlock in `read_mmd` and `write_mmd`. Update ax88796b_rust, the
only user of `suspend`; it only calls genphy_suspend().

Suggested-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
---
 drivers/net/phy/ax88796b_rust.rs |  4 ++--
 rust/kernel/net/phy.rs           | 36 +++++++++++++++++++++---------------
 2 files changed, 23 insertions(+), 17 deletions(-)

diff --git a/drivers/net/phy/ax88796b_rust.rs b/drivers/net/phy/ax88796b_rust.rs
index 2d24628a4e58..890ae79d8561 100644
--- a/drivers/net/phy/ax88796b_rust.rs
+++ b/drivers/net/phy/ax88796b_rust.rs
@@ -77,7 +77,7 @@ fn read_status(dev: &mut phy::Device) -> Result<u16> {
         Ok(0)
     }
 
-    fn suspend(dev: &mut phy::Device) -> Result {
+    fn suspend(dev: &phy::Device) -> Result {
         dev.genphy_suspend()
     }
 
@@ -107,7 +107,7 @@ impl Driver for PhyAX88772C {
     const NAME: &'static CStr = c"Asix Electronics AX88772C";
     const PHY_DEVICE_ID: DeviceId = DeviceId::new_with_exact_mask(0x003b1881);
 
-    fn suspend(dev: &mut phy::Device) -> Result {
+    fn suspend(dev: &phy::Device) -> Result {
         dev.genphy_suspend()
     }
 
diff --git a/rust/kernel/net/phy.rs b/rust/kernel/net/phy.rs
index 6430725f4a55..e16c116fe188 100644
--- a/rust/kernel/net/phy.rs
+++ b/rust/kernel/net/phy.rs
@@ -375,10 +375,10 @@ impl<T: Driver> Adapter<T> {
     /// `phydev` must be passed by the corresponding callback in `phy_driver`.
     unsafe extern "C" fn suspend_callback(phydev: *mut bindings::phy_device) -> c_int {
         from_result(|| {
-            // SAFETY: The C core code ensures that the accessors on
-            // `Device` are okay to call even though `phy_device->lock`
-            // might not be held. `phy_device->drv` is set, see `Device`.
-            let dev = unsafe { Device::from_raw_mut(phydev) };
+            // SAFETY: `phydev` is valid for the duration of the callback. `phy_suspend()` does not
+            // take `phy_device->lock`, and `phy_state_machine()` calls it right after dropping the
+            // lock, so this gets a `&Device`.
+            let dev = unsafe { Device::from_raw(phydev) };
             T::suspend(dev)?;
             Ok(0)
         })
@@ -446,10 +446,10 @@ impl<T: Driver> Adapter<T> {
         regnum: u16,
     ) -> i32 {
         from_result(|| {
-            // SAFETY: This callback is called only in contexts
-            // where we hold `phy_device->lock`, so the accessors on
-            // `Device` are okay to call. `phy_device->drv` is set, see `Device`.
-            let dev = unsafe { Device::from_raw_mut(phydev) };
+            // SAFETY: `phydev` is valid for the duration of the callback. PHYLIB calls this with
+            // the MDIO bus lock held but not necessarily `phy_device->lock`, so this gets a
+            // `&Device`.
+            let dev = unsafe { Device::from_raw(phydev) };
             // CAST: the C side verifies devnum < 32.
             let ret = T::read_mmd(dev, devnum as u8, regnum)?;
             Ok(ret.into())
@@ -466,10 +466,10 @@ impl<T: Driver> Adapter<T> {
         val: u16,
     ) -> i32 {
         from_result(|| {
-            // SAFETY: This callback is called only in contexts
-            // where we hold `phy_device->lock`, so the accessors on
-            // `Device` are okay to call. `phy_device->drv` is set, see `Device`.
-            let dev = unsafe { Device::from_raw_mut(phydev) };
+            // SAFETY: `phydev` is valid for the duration of the callback. PHYLIB calls this with
+            // the MDIO bus lock held but not necessarily `phy_device->lock`, so this gets a
+            // `&Device`.
+            let dev = unsafe { Device::from_raw(phydev) };
             T::write_mmd(dev, devnum as u8, regnum, val)?;
             Ok(0)
         })
@@ -625,7 +625,7 @@ fn read_status(_dev: &mut Device) -> Result<u16> {
     }
 
     /// Suspends the hardware, saving state if needed.
-    fn suspend(_dev: &mut Device) -> Result {
+    fn suspend(_dev: &Device) -> Result {
         build_error!(VTABLE_DEFAULT_ERROR)
     }
 
@@ -635,12 +635,18 @@ fn resume(_dev: &mut Device) -> Result {
     }
 
     /// Overrides the default MMD read function for reading a MMD register.
-    fn read_mmd(_dev: &mut Device, _devnum: u8, _regnum: u16) -> Result<u16> {
+    ///
+    /// PHYLIB calls this with the MDIO bus lock held, so calling a [`Device`] method that takes
+    /// the MDIO bus lock here deadlocks.
+    fn read_mmd(_dev: &Device, _devnum: u8, _regnum: u16) -> Result<u16> {
         build_error!(VTABLE_DEFAULT_ERROR)
     }
 
     /// Overrides the default MMD write function for writing a MMD register.
-    fn write_mmd(_dev: &mut Device, _devnum: u8, _regnum: u16, _val: u16) -> Result {
+    ///
+    /// PHYLIB calls this with the MDIO bus lock held, so calling a [`Device`] method that takes
+    /// the MDIO bus lock here deadlocks.
+    fn write_mmd(_dev: &Device, _devnum: u8, _regnum: u16, _val: u16) -> Result {
         build_error!(VTABLE_DEFAULT_ERROR)
     }
 

-- 
2.54.0

