Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994438;
	b=IBh7xJj9+xkmk/ZN1UoVmf9yVq0KBVmWV+rrsuiHdQcZmxd1L3IZQmHPCje9Mia73r7h
	 OzZjhQkZt1niyZA80x+B/Za/MZ5L8RfjTXcG5bwBwnbB+QTHUqQU+2fh07N01OWr7XR3f
	 ajJ05zT6BNo6ipKIV/WAKPpOHEpAxaF6fs9Cd8zEOm2e+jQ/l1FnfRqS/IDoUDBraHiT/
	 sGDD4lbCBn+toGYEs2ybOGf7AqvlVa6BRFwU2a5U2saKT13jvPPU8oOreXyy1W1Xkhrt2
	 4M16U6NOrk2YBNpRec0LedPZ+qSlioP19CiHz23aLg3dLEjeH9b5l7QcvT9+yYo/U1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=Iuxfr/ABan/r9bst3YPbZlq1ZOQGuMxfAioHzejxSVc=;
	b=cExj74q0zaisOxdbrSSfxlboIc9UCyX7EaD3mvjAYkVmjJTqzrpr3wKul3LipG8aVf9t
	 97NitMU/o/oqMZ93jLyxjARFqQ+AZrarM91XdTL4sf/AtoYBsCKOfwqe2RV2wtnrYF6iZ
	 ycxPbZv3BW1kKRxHESlDI+shXcMEMT61AhbeF7FC5d0TjI5vYzPz5TpyKSKkaiYdzpsFh
	 c5unvAX1cL8qB1YITkABwqbBt3RBtMzOOVpL2Qga8K7txi8VKeTRd66Me/uAcZwHNrFWQ
	 59B1Zf/4O3w5eILNdNxxWUFFU53Mk8RTYHPaVpM9cGf1BZ5PYXRqYAS15qzXFtyL9EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g+ErV/9V";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD867606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD867606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+ErV/9V
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so831225a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994437; x=1797599237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iuxfr/ABan/r9bst3YPbZlq1ZOQGuMxfAioHzejxSVc=;
        b=g+ErV/9VVYSeNdFXSoeQE9I0/cOrGTWXOmghP8o+dHVPHZwt8rcp2mJ+GZOhvaX+nF
         Y0UunMVAcoVGtA6h0lFPXc7816pma1vhRRY6BbIkEQcAO2w0cy0BYdrAC06Ejn+9GD00
         mwVEINP4jnrCiqk+pApg8sZXw1vUtysewqlm4vNP8X6aPDTp+UwuRiNZm4QEHKSO3Ke4
         r1Ut3I8+t2BmEqk8vweteglXUTLytr2t9IVFwTNs8/ewUOPAKEO7TQ8Ugm6g1KNkCXiU
         Gsv+BI9DwzR2zt0++IZcDsVIzxjLcbfTZnDgDrcYhdkJ9wLEUWFFUenFlFAWopAnkj7y
         50dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994437; x=1797599237;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Iuxfr/ABan/r9bst3YPbZlq1ZOQGuMxfAioHzejxSVc=;
        b=EwJThPFdlsHKkzlUx2+zi7sfBFcmjjMKaxBnqqhTAGWZicjNTcburGO0VAvsDR5eDd
         nDsCfDdKPPCllNeWGESiRfoxQp3TTpmTLG5EFTl4ImucL6cbZ1+3Jz8/hZIl5PNWnqFW
         TIRjRD8AdCtJiYHtUrFszcR7gh7a2jyKGj/7xzdoPKs3VgrQT/54jnyB/3JKObdFhwGL
         ObztKXPTKik5OgFNlY12w6eqijGVDw1jhxC9dMoUIF/RY3KPb0m5//LLRi2nbeDcmd52
         CIDrB96MxXmFnPJFthk6mEDbbVe8K9uSRadzhNuBqISqKZZUDKIQwKfgMZ1NFTztMZgW
         FtTQ==
X-Forwarded-Encrypted: i=1; AL+hErGClugcVktIax0X08vt5l7H1pWbI1BG1u8GGdTUz1213efDEYFQM4LolZE9JeKmytfee1BymYPBtPvHN6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpnPBmNlTOVGMnNDGrNkOVx4TDfREYzHKIfBAFhMEqCG/sWjkl
	o+u2W3n9pYXCN6cSXRmH8iH/TqvNnxqBJSVxug00Vj3VOm1kDR/J7VoV
X-Gm-Gg: AZFdTZf8fWnSqGbUhaPCSNHKx+s7U/x292em/VD9pcs69HygOQzDzwMokkpEppYTRtE
	0XIoth/5TDR8MLpbXrOzfhfwMGyZI7KOTvsUTQV6tDGtbkgaagkHHueyq9zL0uaFfR8jE8534pG
	ao+0FiuSQCnb8Dg6/5bPcKWnzckYeP+xryb6XPBKgGdtAuJ2ZAXGWDncaYuJxA/7a6tXOwE8IPB
	aPcFiN1NoTTC6sMbF5iE7LFjYZtKdcjGwI40GzK8TvjtyaUHajeODnIpe2rIA0RmLDGkJkx8qnC
	v8qzlpceL50skazNq98zm1VM8/TL/KxfC0G+xmOUfjHPS/FwrAXK1B0fr9H8ha8LGQVOzMyZrqH
	T5D4YeVOKZ4n8YkL+D64sF3JbFH39Rd8pGAgDo9EpxTFz6KOMHqv/d6VwJt+jjtq26tQPAQqcak
	gj2gYd4slkFRfZa9oGzzjfd6Xf/mYb58MNM/PsJ8OHOhG1h0sCc9SKgOcww3sa/lyZSQEJf65s4
	MpkbYKbsbMevG3ofyTCyDoCFwAHVRzKwBxryKeI7KLiei+mBUbvqAc5VzX4Hu4Dcp0Tx231eWbt
	HwZi17GOn8QTgP/KfAee2D++If1A/6MJoUVzTtm2gWqVwE9blhxBEdtjZjh64Ji3Mgnke8JHgJ6
	H8Fw8QW5+1eESihC9tEikeRTXxQ==
X-Received: by 2002:a17:90b:1c83:b0:3b3:bcc2:6f8a with SMTP id 98e67ed59e1d1-3b8c3008323mr989019a91.35.1796994437090;
        Fri, 11 Dec 2026 05:07:17 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf504783sm3673020a91.13.2026.12.11.05.07.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:16 -0800 (PST)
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
	stable@vger.kernel.org,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: record extended error for failures without errno
Date: Fri, 11 Dec 2026 21:07:06 +0800
Message-ID: <20261211-binder-review-21-v1-1-5249b6dc8b4a@gmail.com>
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
X-Change-ID: 20261211-binder-review-21-c300045993e5
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Thread::transaction() updates extended_error only when BinderError has
an errno source. BR_DEAD_REPLY and BR_FROZEN_REPLY have no source, so
BINDER_GET_EXTENDED_ERROR reports the BR_OK value installed before the
transaction despite returning a failure to the caller.

Record these failures with param set to zero, matching C Binder and
the existing reply error handling. Leave the extended error at BR_OK
for BR_TRANSACTION_PENDING_FROZEN because that transaction was queued.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0021
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/thread.rs | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc533203..5f60bbaff681 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1337,11 +1337,15 @@ fn transaction(self: &Arc<Self>, cmd: u32, reader: &mut UserSliceReader) -> Resu
             self.push_return_work(err.reply);
             info.reply = err.reply;
             info.error_line = Some(err.line);
+            let param = err.source.as_ref().map_or(0, |e| e.to_errno());
             if let Some(source) = err.source {
                 info.errno = Some(source);
+            }
 
+            // A queued frozen oneway transaction leaves the extended error at BR_OK.
+            if err.reply != BR_TRANSACTION_PENDING_FROZEN {
                 self.inner.lock().extended_error =
-                    ExtendedError::new(info.debug_id as u32, err.reply, source.to_errno());
+                    ExtendedError::new(info.debug_id as u32, err.reply, param);
             }
         }
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-21-c300045993e5

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

