Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886645;
	b=hGuXVJmRVfgwtsw4iIDiokA7xgMEf6/zALf9zHgfIACTFSjNzxBL+JrAq7oe09d+SE5s
	 71ToQDFXeXhyCUbFkmkvjtJL+24/59oAakH2oXuVC8Oi7p3xA5h/t6Cv0nm2Fbg1qSEC9
	 r1UzyUOIjaQi8R21E2JWspf98Io63S3cxHcMSricHT0/X8eMmAnWXt+gQTUiJA+WJkw2h
	 ffvUNHu43JX/sEHRC5ay1ki8c+SrSYBeQS/y2aXglmJZPbNHRKi18+kZgAwTDzIyLQeaV
	 whP74BwdEOW/hpdpyOJz1JNgKMZuvO9l+RSpWlMZtHgsJS8RuUFId3nnnMAwXEi2h0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yAtOFRa3/ppgwRXRGe52LltYKBy41Kbyy2zwILdAqEs=;
	b=vSIcLrN75X3IeRcV+GP/F9GSbegYN26Cj9YLhZKVmbb7JewrV9ZV+EBpkQFTMwuZezL+
	 RXpEh1SR01pNxIMuPh9yQmY9u0uTqlnDhX+y+AdykogyYG9KyDqKQS6w30KF54N/BECxo
	 8hp054QjSEor7IzQAmwLc2EF2gWcLwUxVrsb32323c3f9SoYy+ZqBYogclCGyrRyYetcZ
	 r3GEZjhRWDGVgloddypbc+Qw8wDqyzMd9pWBQ34vvdJPtlDD09BPpf029A+scJ2ZHlv1V
	 z+EahYfFjx4N33JKQI5vkeKD1fdyB0YHZDIQNLPBoXIX5uX0P5HLXZDgJZTIQjT+eGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BaCKrkSW;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAB6606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAAB6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BaCKrkSW
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce13249fff8so313887a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 23:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886644; x=1797491444; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yAtOFRa3/ppgwRXRGe52LltYKBy41Kbyy2zwILdAqEs=;
        b=BaCKrkSWq2BzHb2SKkab4gvDKrhbnWbmdH3E+JaAGQgojjpFxtjhpL9w9wkH01MuGl
         Z7JzIY7FsoAAYlYZSSZnnCpQPdDvzsuL+dQW18bqJU7znflXZUIeOmI9jJljPUbF4KtI
         Q6NOpy8/kttHGuYV+Pm/vofs1VPEz6OhU0QN9Jy6pB0wE/bR2sueTUb8eHpdr8cqhrO4
         exjQ3OSfiCTfIwpSCs+vj9E8jhCDEbF11gC4dutNzoe/JkeVaINqFFvmyQgeTlebswKm
         +HCxLzK5BhNXTmPbftl9BoNFHjwqjxmNwr+O1p9PQdPBjWewyDi2NAxEP6AqeFfS3JE6
         5Ppw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886644; x=1797491444;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yAtOFRa3/ppgwRXRGe52LltYKBy41Kbyy2zwILdAqEs=;
        b=RsajfJPgJKUivtGSjGXOLhbdg8IH6lbdG42Rz9YB+nZfdkJjL1rFpExxz0h0RG3WD/
         shNdCsECbVUJpvxDm2iI0jjFONI8XTZ22FQhChzl1vjFqUEFx2ZBQ5RZcnE/EvT+qQB+
         MQ+uXeivYcIgxbVhpfKo815Et8Gf6OTNf5A/BgHFcZFymgWvIBU5SsQn+GqHz3jUFzgx
         U3fz+UjMixGLYC6xwni37FEa/UZaAuxkXQFNIPNRI/reIByy0x3xc+9bXjfkCmUNrWtz
         bf2mUTQ90fVnFttoY3ng/wADjqPyje1niCUgEMTLw6iBbo8XA+BkZQbNdeLnyMJGWaF+
         odbA==
X-Forwarded-Encrypted: i=1; AL+hErEkhUdVqiifEF/iSyH8N3E+QCmwb7Las6Wx7pW0cWQTUl1OfbgvOyVuaO0XhjVzAYQoIqYJltiCk7D14j8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZgBaBj3pj2C0TZaSGPXC5+ozEwt7gvmdT2S/ylvLvx3UDevnV
	oiMUGl8HXcr/yhuLE9sCcDRcMgJ6aNutFYmZ3OsjyVB/01M6sUg+nX0G
X-Gm-Gg: AZFdTZdQfMtZeDaX1tVKKwTAqVCiDWvEp0C3wbW/INB2qu4QIGQuAxlstNLfDPyTpm0
	JmBB3L7NhUtwQAZqMCVz//fApAv/FIqqOqKpNgNrSYVLSJOUpgKeCKcqr/RkXEuXEhUJiydfTYx
	HjLqjEOqgH9L3yTvh3D2SPVpn7rs6QoCrhpJGd2Z7AOXp93F9gFyz8PV6au/ixEGii5wnWwY5ur
	1LkrLVYOtvbb1pcHR+ovTSupgqfePfLLHc61oCpyyganpfm/a3Ndbf78u7p9zYtTsCCiz4AmJIw
	z1q8+fo/sfxuUbD2ZRraboAFWcV0WTDOuESIHfkCUMHgjX841FAAmGkz1ElVHEjX+xW7hRPOzwi
	01rc6u5WuwdvHVutuOPPx1K4K+HmSx/s/Lwg2Arx9P2ehxYDmN4xB032QA5sv1Ygpm6iTpnHO1a
	9L4cHaD0Cy6ODKBkIF85o1DthO/WFKqPmU8Ms8TllK1G4GcwU55zYo18hW+P0fB2wcQsXddSKZl
	yHMEOAU0GKIKyTBWZGPAHA5dkbl65axj2o3KtDKxamwkAPt331Q8cIc7GOjrmcCrz3eaDWKTzsH
	NZro1Dd/vJjN9qk52s9Wz7jBKUXrFDtYhxifGUQ4rEBwDCRl8v8FFhLQfOEGT1pAKJV/yDuxaLD
	2iwUgtkZNVXrviW32SGWbylov0X3efktlh4osrcEYqDYxFNsPtRg92Qg=
X-Received: by 2002:a05:6a21:2d92:b0:3e2:d2d5:68c5 with SMTP id adf61e73a8af0-41db2bf4a6bmr1527375637.49.1796886644013;
        Wed, 09 Dec 2026 23:10:44 -0800 (PST)
Received: from [169.254.3.1] ([143.248.188.96])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174704b59sm2952878a12.14.2026.12.09.23.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:10:43 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Thu, 10 Dec 2026 16:10:22 +0900
Subject: [PATCH net-next v6 2/2] rust: net: phy: pass &Device to suspend,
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
Message-Id: <20261210-exp-phy-rs-maybelocked-v6-2-9906ef758ec7@gmail.com>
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

phy_suspend() calls `suspend` without `phy_device->lock`, also right
after the state machine drops it, and __phy_read_mmd() and
__phy_write_mmd() call `read_mmd` and `write_mmd` with the MDIO bus lock
held but not necessarily `phy_device->lock`. Yet these callbacks get a
`&mut Device` and can call methods such as set_speed() that rely on the
lock.

Pass a `&Device` instead, and document that genphy_suspend(), which
takes the MDIO bus lock, deadlocks in `read_mmd` and `write_mmd`. Update
ax88796b_rust, the only user of `suspend`; it only calls
genphy_suspend().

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
index f0b1e3e91b14..445321a0471d 100644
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
+            // SAFETY: `phydev` and its `mdio.dev` are valid for the duration of the callback.
+            // `phy_suspend()` does not take `phy_device->lock`, and `phy_state_machine()` calls it
+            // right after dropping the lock, so this gets a `&Device`.
+            let dev = unsafe { Device::from_raw(phydev) };
             T::suspend(dev)?;
             Ok(0)
         })
@@ -447,10 +447,10 @@ impl<T: Driver> Adapter<T> {
         regnum: u16,
     ) -> i32 {
         from_result(|| {
-            // SAFETY: This callback is called only in contexts
-            // where we hold `phy_device->lock`, so the accessors on
-            // `Device` are okay to call. `phy_device->drv` is set, see `Device`.
-            let dev = unsafe { Device::from_raw_mut(phydev) };
+            // SAFETY: `phydev` and its `mdio.dev` are valid for the duration of the callback.
+            // PHYLIB calls this with the MDIO bus lock held but not necessarily
+            // `phy_device->lock`, so this gets a `&Device`.
+            let dev = unsafe { Device::from_raw(phydev) };
             // CAST: the C side verifies devnum < 32.
             let ret = T::read_mmd(dev, devnum as u8, regnum)?;
             Ok(ret.into())
@@ -467,10 +467,10 @@ impl<T: Driver> Adapter<T> {
         val: u16,
     ) -> i32 {
         from_result(|| {
-            // SAFETY: This callback is called only in contexts
-            // where we hold `phy_device->lock`, so the accessors on
-            // `Device` are okay to call. `phy_device->drv` is set, see `Device`.
-            let dev = unsafe { Device::from_raw_mut(phydev) };
+            // SAFETY: `phydev` and its `mdio.dev` are valid for the duration of the callback.
+            // PHYLIB calls this with the MDIO bus lock held but not necessarily
+            // `phy_device->lock`, so this gets a `&Device`.
+            let dev = unsafe { Device::from_raw(phydev) };
             T::write_mmd(dev, devnum as u8, regnum, val)?;
             Ok(0)
         })
@@ -626,7 +626,7 @@ fn read_status(_dev: &mut Device) -> Result<u16> {
     }
 
     /// Suspends the hardware, saving state if needed.
-    fn suspend(_dev: &mut Device) -> Result {
+    fn suspend(_dev: &Device) -> Result {
         build_error!(VTABLE_DEFAULT_ERROR)
     }
 
@@ -636,12 +636,18 @@ fn resume(_dev: &mut Device) -> Result {
     }
 
     /// Overrides the default MMD read function for reading a MMD register.
-    fn read_mmd(_dev: &mut Device, _devnum: u8, _regnum: u16) -> Result<u16> {
+    ///
+    /// PHYLIB calls this with the MDIO bus lock held, so calling [`Device::genphy_suspend`], which
+    /// takes the MDIO bus lock, here deadlocks.
+    fn read_mmd(_dev: &Device, _devnum: u8, _regnum: u16) -> Result<u16> {
         build_error!(VTABLE_DEFAULT_ERROR)
     }
 
     /// Overrides the default MMD write function for writing a MMD register.
-    fn write_mmd(_dev: &mut Device, _devnum: u8, _regnum: u16, _val: u16) -> Result {
+    ///
+    /// PHYLIB calls this with the MDIO bus lock held, so calling [`Device::genphy_suspend`], which
+    /// takes the MDIO bus lock, here deadlocks.
+    fn write_mmd(_dev: &Device, _devnum: u8, _regnum: u16, _val: u16) -> Result {
         build_error!(VTABLE_DEFAULT_ERROR)
     }
 

-- 
2.54.0

