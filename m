Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994376;
	b=JUi+JosRcoFSY1vmgTSHJZyYhhit934AD/oldcL0b2a6ywx5/R0Ghfxa8oaGbDasml2O
	 euwM33T12dhhgKoLW/DipX7tAlpqFB7xt7fvxr+m3BQhQy6pLa794QihIdCuWIbKH0LoL
	 gSCmOOEQl9BtgDYoXFJKhbm+C//2iWkMWr2+ag7XBG1BzP9arRJWmZ86fH0814OGFjCh5
	 OHUOn13k1+wL+wbBuO6i8Xl1irnIVt/3/N0nMNWjpklVRYQ1Q8CHr8VyKvTAk4l+IUqsm
	 FbY1vB75SDz44yeChdjdNt3FyrPZS74EaE37e2+GlQP17HfFPEk1Rgz2CgvrbAOj5fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=h9FDNrT6U9n/xX8eohIgB7XbAweDX/GD538qV5Azc6g=;
	b=QAkZJJocfhsulnOyaif8ybQ5RBCIUvCa5iNSCAVTv7o56XUmDFdJdGf7fU2IElRZ1coj
	 aOGZES2pL5XbtjdidzsjOSVMmANjfVKkmtX25WZ+VOu3gtXAxNZWgKxHLrrMwec8wiLFb
	 YNunaR/VL2KtFc3Sy6otbp7WpQFkpQpXuvJruT6NRWTgOtnbr/djKKIqnUQnD8qUdoYm0
	 TRrvr7Aaykqf6cJ9emP62IVUOglaq8y3DvBH+5CvR2Me4G5+EF4gthvH8xs2/jKqIZsa9
	 GSY4c+Tm9UKwVU/bfrU4nmbwOYK+fohBPFFQeXr61nvRBRYFdDqdrL1gD9hbn7yaIvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFASb2h3;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCB6606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BCB6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFASb2h3
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso410025a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994375; x=1797599175; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h9FDNrT6U9n/xX8eohIgB7XbAweDX/GD538qV5Azc6g=;
        b=IFASb2h3nr5ER2nkpVcVnFoE6aanAfjVYYupQjRXOsuRUiWDcpcUgDZ4ljkm4sANZ6
         Auo8rbJtndV5sZfwvV2ofOREl2bR+Vuy7/cWVyt1vITI+R3wdU0WAIvDFF09CU6mfytW
         dusC7JVKqRmi257vtuOZoRxUrLcWAQlMsw68FIdP+qk9LJt0WyG9tOhJ7/czK2frF+Dg
         3p6i0idx6D61BG2srWC0JjAFw44su6ZiXEemxT2kjmJPgEKdN2coCnZ7GtThLYDzfK+m
         E/Nw7Xf/oxgSyMPeHpba32w9q5N2ATiY6TR71AZaiZRW9C2fYRrtjTFX76WkCR9BtMXg
         Rjuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994375; x=1797599175;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h9FDNrT6U9n/xX8eohIgB7XbAweDX/GD538qV5Azc6g=;
        b=cwTcMOAel59y4ohvuS3xpNgiQpmprWPUCtkNg7VhVml4jgynCYr6+NmhlLKvTGvjI+
         yXL1iv/t7bXiRFU9gjggiYCQsDqaXv0E6oQmyCumnk2sp2Q23WXVJp6F52/8l3f9Icjw
         6inwgFN+767CfuBe8HHs8bWxNTDRkYRQLq4H+lo9el35HSDfBpsVXZWlOA/wCD6VSQme
         7adXrpHMaJ5XmmD+utDoMSrt4GqUcDxG5KHCdXX1VCBVOG3vsrWbPjnk9S9Vv1Gmw8ue
         65xX7RsvFikFPr1vm4VCzp4lA5RoOtWznzF4TOgnVui2TH9Q4TJP/CyUvfA91pnhXi29
         oCIQ==
X-Forwarded-Encrypted: i=1; AL+hErEdZXpynR6oTaVB7I1Vi1MVHdRxm6i8oHqWKFNq1W7WSwoxCbttJsVAROZX1uvUO6KN7nI9d5Y+bTPQzx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHR/A4k0NKQrbUZaCdsmcujMYA9Rw+QCVsZOG78JYwxW04Fx9Df
	I/CD+c5wxbpjfZJeCMJJ9pnKmp6KAoRuJHHc0gmI7aXMndUi1Lpvp7AJ
X-Gm-Gg: AZFdTZetaqMC2wIn7/2vM2rLr1r0gILFEvuRdsiB95paCJeeiR0XIDZ1zkTsV6gJuSX
	jorgataKEEOXWA26Yx1IILOIusoe0yTiL6Vafrif/tj0BcTHmXVqUTXBRKJUrAgzaCqk8DiMC3W
	BA/Spq6cYBHiPiSwYJ9Wag8N/GRdbA/x0JDagGGx8rcT5Z5WMd8AyfnW74dIejg+uZln8vBeMvn
	EG3GOacuhx4Ty+i+q/vr2bLvIlcg+tCSv0OaZ/YXHwGyORiR8umepMQ4C0u627hK62lOTln3h7M
	oQvq5oH7OPAKbZSg7Edh7FbgTfT38VFfrsTAr/G5UBSZbkwhLBxpzatL2t2CEFiKIKPYEPo9X2p
	/zY9+u4sGRhTWzzYuITIKfHy3W0hH7RNnjNq4s0Ca1o0BzFF6arcCCcOXmATPSJrqLlCHjR2XCO
	SVrNq4QiBiyUQlToa5G4UVNrG58/cPzKL6pvNb5rXSd1dmHqECJhnR2YhJE0n+isOCBUUqKGCYX
	cyBLUMJStlHusOv0ImtgtCR2LcLi1hwgtbKSeuOsbFvIQeh3k/lKAh+jV7xLynu0GrhN5xEfvAc
	QvysCjVGrgBlO/+3hfMBrPNQyXoRpjLjHoFbeVYW40wc4iPCMK33pt8ojC99xGfv0KTNo4A9k5I
	X78QzuT2Zgwu2q4ykLXmAtcMglw==
X-Received: by 2002:a17:90b:5628:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3b8ba6e272dmr2376988a91.41.1796994375411;
        Fri, 11 Dec 2026 05:06:15 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf5542b7sm3712074a91.17.2026.12.11.05.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:14 -0800 (PST)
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
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: return EINVAL for failed ioctl argument copies
Date: Fri, 11 Dec 2026 21:06:03 +0800
Message-ID: <20261211-binder-review-16-v1-1-109e10664c99@gmail.com>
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
X-Change-ID: 20261211-binder-review-16-9eb67bc915d6
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

The C Binder ioctl handlers return EINVAL when the BINDER_VERSION copy
to userspace fails, or when the BINDER_SET_MAX_THREADS and
BINDER_SET_CONTEXT_MGR_EXT argument copies fail. Rust Binder propagates
EFAULT from the user access helpers for these cases.

Map copy errors to EINVAL at those three call sites to preserve the
existing ioctl behaviour. Validation errors from set_max_threads() and
set_as_manager() continue to propagate directly.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0016
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/process.rs | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de6..13bf93c8da57 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1185,7 +1185,9 @@ fn create_mapping(&self, vma: &mm::virt::VmaNew) -> Result {
     }
 
     fn version(&self, data: UserSlice) -> Result {
-        data.writer().write(&BinderVersion::current())
+        data.writer()
+            .write(&BinderVersion::current())
+            .map_err(|_| EINVAL)
     }
 
     pub(crate) fn register_thread(&self) -> bool {
@@ -1671,11 +1673,13 @@ fn ioctl_write_only(
 
         let thread = this.get_current_thread()?;
         match cmd {
-            uapi::BINDER_SET_MAX_THREADS => this.set_max_threads(reader.read()?),
+            uapi::BINDER_SET_MAX_THREADS => {
+                this.set_max_threads(reader.read().map_err(|_| EINVAL)?)
+            }
             uapi::BINDER_THREAD_EXIT => this.remove_thread(thread),
             uapi::BINDER_SET_CONTEXT_MGR => this.set_as_manager(None, &thread)?,
             uapi::BINDER_SET_CONTEXT_MGR_EXT => {
-                this.set_as_manager(Some(reader.read()?), &thread)?
+                this.set_as_manager(Some(reader.read().map_err(|_| EINVAL)?), &thread)?
             }
             uapi::BINDER_ENABLE_ONEWAY_SPAM_DETECTION => {
                 this.set_oneway_spam_detection_enabled(reader.read()?)

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-16-9eb67bc915d6

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

