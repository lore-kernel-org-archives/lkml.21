Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994414;
	b=158++0VecRHeZ5tU79l+KhAjpAr0eqWju0ifc657Gw/BG9S27XBfmIfHhE5X7cdM1nT3
	 xyQnCbVG8SpAYv2J0AZJkVeU9EUp6zr6+fZpS7Gz/HVGJbqyjkMHehzNX57ZKrgAbwLVO
	 5MqWwKIUPdBOd5Gnb0w2ae5mEFRnjrogG+105FajuWVFUEdAO11X1EeOOT9psq/qQZtRZ
	 Q0V0w742qig7ATtFcPZ9PEZ09BLITHRaJ/rx92MzJWpFH7zxzMkIXe1YcVHCfVvUdtacP
	 pHL3b/PmLWa0AFNU57xasKv9Jgy47ZKX1V3LrUfkGg6aKJxlhh+9DIKaBx1FTx0WP6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=yhpwJgr3lWbycYSvk8lHxzsJM725ktdmW4DSkjiqPVY=;
	b=rTbQgLQkqfhUT1EhGyrNvN1gBpcxw760N5GDRH86KqkZX0B2i0yzk6ZmZhIgL8r6ADEy
	 iVMoIr3mRjaCvYsS5KK/qzvIIkfiVJTj200KKC60M3ZBt6BruQcecRACJjcZ7G4lZtSSY
	 +FcAfWs0IWkus+6LtP9+METi8vRzXiXnyfnOs3i4KCb36dss4uXn37SYG8YgOz5aLTNJE
	 bwXuBbssV0seA4aWaN+rGGbO91zaTLfRexEBFG+L4oedzlEMaIxtfJwjowPSXAsrrrFN+
	 PifjXQdHdboU+ujsFtRQKEiRsYKvx0Z69J3dCtlktEXevOcYTiem9RTkD1CjD7bqVPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F52Ncc+B;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B7EE606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B7EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F52Ncc+B
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso630629b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994413; x=1797599213; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yhpwJgr3lWbycYSvk8lHxzsJM725ktdmW4DSkjiqPVY=;
        b=F52Ncc+BYiWN+KLoEj5jz54n65MvZWBy17L+IJTpEYa7co8VuQdTShV8Q3FnEWMXhB
         D83RXPWYYFJjQrVqjvTpmXcF72/A6L4a8scPgRnrWygSnuXvu0V1h1LaYGLP2frW2UFP
         mtjL8u7ZuW/mZiw/YHDaeo8vWUAWw+cQ+ZabuCcscX4yvwbzMct8vEo7aQmU7BJDoaqg
         +l/yhey0/Pl8rdnlLxe818vnzuGfax37gHgxI/x51cCecjA6SiYNK2TzNTPhovhCCqji
         gWJGxpp9Wb5pMCJxW8bRwsLOtDGoolyzSCU4ut9Niy95E3TjvgzLirVPD24yytEPtU2b
         u27A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994413; x=1797599213;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yhpwJgr3lWbycYSvk8lHxzsJM725ktdmW4DSkjiqPVY=;
        b=sc4kY++XZwPstPA55jhBset3b5rInbcdZcX2DalFuqo7KlP7vMNqpDXigakzQsPiOO
         hGumt5JtqdmEsD8+MH0D24y+1GHohbipOJIfrG8Xp9uHSUKDCgswG/4DXHyR+HuudgH2
         WO9wzSsXuTFmI7Yj8Cc2f7DU8YsqUxpeAFeHng2OL3Br65rdWunB3mOzcVwqQsJ8uRt0
         bR9pLsfp4HWkP0IUR7veTt85Ii+r/zgiF58KSiHxn/0iYqpaacbp8QtLZ4iL11GtFG95
         5cLjO2M9xk8r8HIDaelW/ia8RaoiNbgMtzohNJTWxE+rdkTQjQxrmNihwq+XNwfL0v1K
         l/ew==
X-Forwarded-Encrypted: i=1; AL+hErGEou4AVzStX0U79PAGUzNGMYtqDir8kb+8tWQVzcJSKXHRuUOur0AclV6MdRZw0zXfolJEkqV5FfaT0/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDIi/Jgtq1wwMm4MeQXsQY0Fu2CfgKnPu/4lGw+BNL9X1yENoh
	yq6ftxfbPhff4tP5VkMaf83R2S7+rWGRkToKUQs6o78Lbs7b4Mkp0Rkt
X-Gm-Gg: AZFdTZdSFx28sv36XwsFkbdwKOWrSALbcyonMIIuugByOknQU/NWgACaF2Lcg75yYcQ
	IZTQyxialeLKipyx+SoKKMDQ2xvyHLKk6UFJ8EEBo6RTiCiMKBHOR5273uDXp0Gbhc6wXAW9Yye
	dusbB4rH3sTQyg9wBf84dR9MkqkMyvXbkAbcE/vdf6rOsvUHeOOjYkCvFWZ+8bGDj/Fwvcgq5AO
	QsxBIs0nx4NSRSS5h7oyy8NATVSzwR3ARJ5D/1T/ly72sF7/6ENbI09aZariRyNv+FGygru5fOG
	9VoRTopKIweasjEGGiSru6whA7dlUBuVtoopz6aAjbva/ULawqNBU6YOPHJBvRg7C/xNYMbEZVR
	tQuLslYQ7C6sfMeY6hphdGHQ8UPP+7p17Zwwk63YMSgcZ1sq9rB1exc3Z5JW/jlmyuez5OyOp6g
	w8tbGIkcV2ewAR1Hz/1SAatWDPAAnNA8GmsofuWkQYLpNegDq74hcmj/jGvmzjUfQZskBlkHTJ0
	ts/fztpjhDOJsrkalQBwPBKHNaLAvH2vA3p9fewKyic7CskcYmKalacX4GaLy2lIRt3OOetgg7J
	LjgQsuL5WlBjzwlpMV4aXUK9JY8TgDFfkCn6xvOC/iQhQSSzUqq2iyZTDx5RqKfVF7xsnmFYYbo
	WPR3GFhMWsHvcywwGG2ottqozGg==
X-Received: by 2002:a17:90b:3d88:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b8ba6c4daemr2178719a91.20.1796994412944;
        Fri, 11 Dec 2026 05:06:52 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1f781d5sm1754668b3a.28.2026.12.11.05.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:52 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] rust_binder: check freeze notification state before allocating
Date: Fri, 11 Dec 2026 21:06:41 +0800
Message-ID: <20261211-binder-review-19-v1-1-1e03b9c00428@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261211-binder-review-19-02ed55621aa5
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

freeze_notif_done() allocates a FreezeMessage before checking its
cookie or whether the acknowledgment needs another notification.
Under memory pressure this can return ENOMEM for an invalid cookie,
or fail an acknowledgment that only needs to clear is_pending.

Check the listener first and allocate only when a clear or updated
freeze notification is needed. Drop node_refs before allocating and
retry the checks after reacquiring it, since another thread may have
changed or removed the listener. Keep listener state unchanged if the
allocation fails.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0019
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.

Cc: stable@vger.kernel.org

Seven source-derived host checks cover validation without allocation,
allocation failure and listener changes while the lock is dropped.
---
 drivers/android/binder/freeze.rs | 72 ++++++++++++++++++++++++----------------
 1 file changed, 43 insertions(+), 29 deletions(-)

diff --git a/drivers/android/binder/freeze.rs b/drivers/android/binder/freeze.rs
index 69e058e6d818..228fc0f8cde5 100644
--- a/drivers/android/binder/freeze.rs
+++ b/drivers/android/binder/freeze.rs
@@ -269,43 +269,57 @@ pub(crate) fn request_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReade
 
     pub(crate) fn freeze_notif_done(self: &Arc<Self>, reader: &mut UserSliceReader) -> Result {
         let cookie = FreezeCookie(reader.read()?);
-        let alloc = FreezeMessage::new(GFP_KERNEL)?;
-        let mut node_refs_guard = self.node_refs.lock();
-        let node_refs = &mut *node_refs_guard;
-        let Some(freeze) = node_refs.freeze_listeners.get_mut(&cookie) else {
-            binder_debug!(
-                UserError,
-                "BC_FREEZE_NOTIFICATION_DONE {:016x} not found",
-                cookie.0
-            );
-            return Err(EINVAL);
-        };
-        let mut clear_msg = None;
-        if freeze.num_pending_duplicates > 0 {
-            clear_msg = Some(FreezeMessage::init(alloc, cookie, self.task.pid()));
-            freeze.num_pending_duplicates -= 1;
-            freeze.num_cleared_duplicates += 1;
-        } else {
-            if !freeze.is_pending {
+        let mut alloc = None;
+        loop {
+            let mut node_refs = self.node_refs.lock();
+            let Some(freeze) = node_refs.freeze_listeners.get_mut(&cookie) else {
                 binder_debug!(
                     UserError,
-                    "BC_FREEZE_NOTIFICATION_DONE {:016x} not pending",
+                    "BC_FREEZE_NOTIFICATION_DONE {:016x} not found",
                     cookie.0
                 );
                 return Err(EINVAL);
+            };
+
+            let needs_message = if freeze.num_pending_duplicates > 0 {
+                true
+            } else {
+                if !freeze.is_pending {
+                    binder_debug!(
+                        UserError,
+                        "BC_FREEZE_NOTIFICATION_DONE {:016x} not pending",
+                        cookie.0
+                    );
+                    return Err(EINVAL);
+                }
+                let is_frozen = freeze.node.owner.inner.lock().is_frozen.is_fully_frozen();
+                freeze.is_clearing || freeze.last_is_frozen != Some(is_frozen)
+            };
+
+            let msg = if needs_message {
+                let Some(alloc) = alloc.take() else {
+                    // Allocate outside the lock, then recheck the listener before changing it.
+                    drop(node_refs);
+                    alloc = Some(FreezeMessage::new(GFP_KERNEL)?);
+                    continue;
+                };
+                Some(FreezeMessage::init(alloc, cookie, self.task.pid()))
+            } else {
+                None
+            };
+
+            if freeze.num_pending_duplicates > 0 {
+                freeze.num_pending_duplicates -= 1;
+                freeze.num_cleared_duplicates += 1;
+            } else {
+                freeze.is_pending = false;
             }
-            let is_frozen = freeze.node.owner.inner.lock().is_frozen.is_fully_frozen();
-            if freeze.is_clearing || freeze.last_is_frozen != Some(is_frozen) {
-                // Immediately send another FreezeMessage.
-                clear_msg = Some(FreezeMessage::init(alloc, cookie, self.task.pid()));
+            drop(node_refs);
+            if let Some(msg) = msg {
+                let _ = self.push_work(msg);
             }
-            freeze.is_pending = false;
+            return Ok(());
         }
-        drop(node_refs_guard);
-        if let Some(clear_msg) = clear_msg {
-            let _ = self.push_work(clear_msg);
-        }
-        Ok(())
     }
 
     pub(crate) fn clear_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReader) -> Result {

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-19-02ed55621aa5

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

