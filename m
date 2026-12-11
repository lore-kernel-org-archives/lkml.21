Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994334;
	b=Fn1DbhzS6R2wDkv/iApdkT0Kfp+EtnFBNBGshmjv5GvO/SeixXmVkdqRo/igSsJ/QKJA
	 RmFj7VlSFgmvI8NlKZj53HCVlveE1bb3WGrY9EsoBxBMzyYmVLyyDP4suTAvBmnw8tebr
	 3+Knutf7+9GL4Qz1wKXLxm6w1X+wJPWnlnZ87GykQeXjSHv+pb84K3PG2pvshR9lMsMrM
	 366ILqgvhy5vmexIvjOHCL40+IJO9zqDZSnuZZejeeK9t7l7Kfe5vOE3DuXmFGMFc8DQ7
	 4LF3/qU27m1cUhIy2W1gZ51EkLujmpUIbEkZYrltM75+CJ6rz1PXl1CD5nU8VSEGegQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=5BBhgmZjcNvCCfbPWjudCYKcMK18FfmyGWxC+B+NLnk=;
	b=AzaeDng8oHh9ffkZUP/XMdSmANp67aZuGDWO57rs79mElMqAyC4HPMjTHLZWkwkSoFKf
	 B3xwd5e43+gmbOdspfDzPj0i3EBT938wE18oU2ZZp8PASAFbqKgetCkCWITqxz15DBrrA
	 Rq2mY4FcLlAweOQ839Qz4SwtE8GkhkvQRoMtQySsRpcR3KJyaAkpv+EDMFGHUWQOs59ky
	 LYrjojEVlMuOTYzTLRUkzIpay88XXlr8qLr7hTpUqp+TNI8UfJKVWRvNgyGH+XJvTePkT
	 vMjl71+GXPJt/2gIDdoYmBjFKUnc/NoH1jsk29Zzt2VJ8sja3cUMhnmqyE27Hv0UNYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxEDS1M4;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD91606A338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BD91606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxEDS1M4
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so344745a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994333; x=1797599133; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5BBhgmZjcNvCCfbPWjudCYKcMK18FfmyGWxC+B+NLnk=;
        b=AxEDS1M4dcaSKmMENlQauooIx9YDqF6zrPo5cUcykrS2Py3YL4fe2Mer9mMCzrHROy
         OxwdSKKV4Eskfzw9iQOItKBwTIDilGbEEOWgpQRZ+zFMnqdglDiLBLf0ZDVhhLNPdL+Q
         oUyLZlH3RdiLmy3U/Fti3djlvrLqbIbHkEo8YluW9lxxU1EURo+zsGItjuJzwgUYIrj4
         E/lwvy8peSkPRIzhepgd8mqGxg5cEpq27GKnR+TAf8n6kwqV9O7dfhmULjJiq8PSSSD3
         WnIZuYsw77vZ8HwqyJR8QE3Xc7iMjrPBuEp0t4Cx9vEY5iFZqNMvtYFN/Jb5gMZhyhpB
         UNmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994333; x=1797599133;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5BBhgmZjcNvCCfbPWjudCYKcMK18FfmyGWxC+B+NLnk=;
        b=Av2wOxsDkhlO3BLFHKqID3Mz6Tx7qdD2UlT+ESHkIKXloXEcvvWUzyLk7d5qLrpAnN
         sGdlH3o7wFcr69iLo+6Jvhbgeo/fxOxWuzMeyHHcQY9s/JwOYZT4UhYFKqlyr48RwflD
         ajltB3m2oSFeO0t/hcTXJS41pru7/MzdP/D/s3htm9DvDcn9NYl7S9OP2U6wbDfOjRi1
         SnG4SFXhevnoy/oitvYEK4xp8krmvHdScsMY9B7Mx8TLO49XMAO1fsXkOFERcOpsADOQ
         TBER/Z95EQrgXOcCRgTP20nRhI1YQBB0kEC9yyS4boOfXhGTTS4pOuuh9VZbRXrfLxjj
         kvSQ==
X-Forwarded-Encrypted: i=1; AL+hErGWQg2CO8lGGvjhLPE6doTm0uSfZcpvqHm/3WQhaen59/4+MI3oslFEP3IZS3c+ZxhSGDOItA4EIlKGzyA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIWhqlJeek5i5SJBqy9HXR+yboeFX1Ckf4aTcVU1OefWqYEco8
	TrSlxtj6l/XRTv49JyA9AXd2dqoQc8e/ZFVguOeChZtEhmTq2hB1NB57
X-Gm-Gg: AZFdTZfYgipPZZe/qslHj3yyk+INplu04JXYrjdk18MAy8PhMnueZU2xN8kXoVBMfV5
	3amywY0hkY5ZKjPor59eYJh9m3xPFxbTjsfGTkFiR+FWX3G6yiNvPoRhYhaU5MuYASHD9jaSZ9x
	QvA1l9AiuMZ/80/W2dmYPJk2Ob727idYIuUO6sVx4/0dH3whM7kJy3i6PnOb1GC1GyElHkLjEG+
	uY2+1oJ+cN3DvLALGHd/CAx1EsleXCpsLmxFK4GyhvJra/JTYDvAxqJCFLEugdt5Ew6xdLAbfsI
	aJnolMEC0/p4B4Unp0pmezOjAneE9C9Qe1WS08wvqXeLk0UriG0M1c6Du9p/t6T5TXtk6qtCxtg
	0TASOmzxRAyoQ3yOI7Ytj4gKaF5zqjij2YeVzcp8ZgXbyw8pWuNIyVArklNtQmlIf/rOJai4tQ3
	3ESt9zfO2uz56IeSOC1Dw7uOlQ+ctw0t9Y7H07IKs+O5gUzvkQw2s1UnAn4t93SbII+OLcXKajg
	S1fNo6j2u8hWGCRSIRNi+RnOd1mEanmRC2gdVuWpEWRZ8K+AYyNxqmw79XCjFJ62E5GMSwlKtW9
	voI86nBKt92byTpJtVP1FVNb8dZqs+1eycnSEJ11MGXvqwmiaCUasSIGSuIc/9MjmxNJ/hbaff3
	iubzxKxzCehPY2/0GmfAq0NOYiA==
X-Received: by 2002:a17:90b:5810:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b8c300fd14mr957533a91.39.1796994333145;
        Fri, 11 Dec 2026 05:05:33 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf53dba0sm3635980a91.16.2026.12.11.05.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:05:32 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Miguel Ojeda <ojeda@kernel.org>,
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
	Matt Gilbride <mattgilbride@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
Date: Fri, 11 Dec 2026 21:05:20 +0800
Message-ID: <20261211-binder-review-13-v1-1-46874d536171@gmail.com>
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
X-Change-ID: 20261211-binder-review-13-85ff6e64d293
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Rust Binder registers its filesystem as "binder", but sets s_magic to
RUST_BINDERFS_SUPER_MAGIC (0x6c6f6f71). The UAPI magic for binderfs is
BINDERFS_SUPER_MAGIC (0x6c6f6f70), which the C implementation used.
Consequently, statfs() and fstatfs() return an unexpected f_type for a
Rust binderfs mount, so userspace checking BINDERFS_SUPER_MAGIC cannot
recognize it.

Use BINDERFS_SUPER_MAGIC for s_magic and remove the private definition.
The source already includes linux/magic.h.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0013
Checked binderfs registration, its superblock initialization and the
UAPI constant against the former C implementation. Built on Linux
7.4-rc5, x86_64, with LLVM and CLIPPY=1, including rust/kernel.o and
drivers/android/binder/. The existing static magic-value check fails
on the baseline and passes with this change. A mounted filesystem's
statfs()/fstatfs() results have not been tested on a running kernel.
---
 drivers/android/binder/rust_binder_internal.h | 2 --
 drivers/android/binder/rust_binderfs.c        | 2 +-
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/android/binder/rust_binder_internal.h b/drivers/android/binder/rust_binder_internal.h
index 50a50df14c77..6128cc61035d 100644
--- a/drivers/android/binder/rust_binder_internal.h
+++ b/drivers/android/binder/rust_binder_internal.h
@@ -14,8 +14,6 @@
 #ifndef _LINUX_RUST_BINDER_INTERNAL_H
 #define _LINUX_RUST_BINDER_INTERNAL_H
 
-#define RUST_BINDERFS_SUPER_MAGIC	0x6c6f6f71
-
 #include <linux/seq_file.h>
 #include <uapi/linux/android/binder.h>
 #include <uapi/linux/android/binderfs.h>
diff --git a/drivers/android/binder/rust_binderfs.c b/drivers/android/binder/rust_binderfs.c
index 5f020226720d..0e5db7bb7a28 100644
--- a/drivers/android/binder/rust_binderfs.c
+++ b/drivers/android/binder/rust_binderfs.c
@@ -668,7 +668,7 @@ static int binderfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	 */
 	sb->s_iflags &= ~SB_I_NODEV;
 	sb->s_iflags |= SB_I_NOEXEC;
-	sb->s_magic = RUST_BINDERFS_SUPER_MAGIC;
+	sb->s_magic = BINDERFS_SUPER_MAGIC;
 	sb->s_op = &binderfs_super_ops;
 	sb->s_time_gran = 1;
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-13-85ff6e64d293

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

