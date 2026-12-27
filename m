Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376496;
	b=CQdl6gVTUGiE1HrVCrABNWBaox0Vn4TEqdqyVpaaEOWmbFKOiaT3MP5IEfaP7kyzWEqD
	 lcyKoZZ4jZ2gvTmT8qnWdh8JhHz+4Qe/ZF8+5+dnpBKJRVlau75tP7V6UQEkoO4W3dMsa
	 PCHKPT1aZwQqxDKrDhZfjXhCjgVQXGb7qnof1sGcksn6kB05ISnHxZTLa9xraMJF9MQ+B
	 Oq/kdVmKSk0ChHc9vb6eG1QkRgZLI/zVSttpPyqkvKQ3yp4VvAtP7RFuu01zsUXnSmn4v
	 tr3okKtrzfZoCq6RcMCrJpGpHKkPpZQTz+mnTYQSO2I7qy94U8GopSUXUOVl7c+SAmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JiR8Y0AwMV/PvKw8HPxVn/6R2AFHPam35r3zd3s69Ek=;
	b=zKJYJFR1Sr9IbyopmnMeQLc12xHXaDx2T7Y3vG3DoSIdiyb5MCBHj+afUvXBNAkSgQUq
	 sI8MOgyGYI/gLLqkE5mmHyHFXEgUJa5DjE5yG76LugN1CtDLphh6hJ7sZGje7wrLSqVVD
	 pvkoHKfNDFZQdIPfuKkO5MriKxrOAxKQdkVtcVCDRflesNRts9ihMtflXaxqqzeOETBoO
	 YV2lgnePx9SyGstbPWpxuCPHTLa4UasOA7LDsPQkCeuBXVg+r0zAtwWhIzoJUI+cI6M6n
	 tEay12O3THY6743fehs0reCxT9gZapQhBQlO7sqybpFO7yYVp9jd7UJzMT4MZ/cYu1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfbKISdb;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A36606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A36606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfbKISdb
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so31662955e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376493; x=1798981293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JiR8Y0AwMV/PvKw8HPxVn/6R2AFHPam35r3zd3s69Ek=;
        b=HfbKISdbGAyBY/P98sj6dOoyIs31CH45AG8cFmQtkI8AWdRtPDFl7P8Ln5CcN2+JWU
         P0WSD+4wXsBznkQjBT/TsOcybq4yHujEOjmd84G8OkH9I5FPXVkYORLK3uo13aoWVWd/
         NRr3YUJM+Y2u9LUFU4VW6nuaUraBrxsFfUSX68i+i4l7wtp7I6L/Re1KjeOdS0bxYQLj
         pbUivRguIzhGWxhAUOEZX8wdV66CikOPfU3vzVZJA+8KDmYQyhE6FV4YE1QHiX5pfWi9
         pRND1ecfLKBH5BRA8FZ8LytPKwFWpLAQD6dQWDdyIqU8mEUlFD3zZ+J7wCjsuVfsN/1O
         ZHUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376493; x=1798981293;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JiR8Y0AwMV/PvKw8HPxVn/6R2AFHPam35r3zd3s69Ek=;
        b=qiyhpyMmxVx+PsmMFWeU63sz0vv1qQYceNMLrjUMXEi27qMxcxrL/hCt63VlAmY9lm
         GC4L7Xeb2oM2dulIYxZsTABbcDMskGYVNUfaqzlyXGvwvZ19JphPq38gJOK0AgxNBoBq
         wAewYHeyBSl9yVFJX1+iXeRWs5TkC0G9YjJVNYisA+tMKzVfem3sxszNGI0v6Vwvl53O
         N7eAUlVhyEhf8BjDTmwMyMT8EbB6cNx8bJNZX8mAsBCvSfe/5JU4Y31PgZx5DpXxKQxn
         xRceSZeYVp6XLvm+V4sdSN+Oz4ZVREY5VNkGERQ5ih45YjPci2bl0TxVxkGI3sjkow2k
         /9ow==
X-Forwarded-Encrypted: i=1; AL+hErEBb7Cb/KoSUjxuB70U8r8Z+morBF1sw6KalTHwQI24PppQHMF5SeAPbSxqDbWQP8dk5EwgX3faptw5cvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+t7fSyp0a1rrBLYNI+9ZyC7r78rx/Y6+JZlm8M6e/lroKwxRY
	PoO7ZxxSto4kAO4/j+8/V1lX0WXn2POA7cgR629tbQiMRULal3qO/ezv
X-Gm-Gg: AZFdTZfbkVhN17is9aBMqZ+teyXfD3Za5EMgDrmz65hLEQvJE+CGAnDEsu5xd362FJf
	QmEnmleLaGcih6+/YS+9S9PLBhX8TchI6f3SF2j7BXWhjwv2fVPkt5h28ZxIwcxs7VaggUX2amf
	lZb46JGrAV3Is5yY9HnJaqjqE9VAmQlH/Q1HxoUbIGIDoUmVg+HPQr0fjT+XeKjUfARv4V+f+lU
	aFdH1U6x67An965SCDBL0aKdBxaIihLKTB3Fik6G7Z4PmG+6ZghEc4dhJWcUzaXCSoCT3dqjAOF
	SMs4VYz5OhG9okI2WDVZIRAG3FzFjWU0y/WWr4n+ol9Oe5S3KXHj+xujGLAeJnTalVxjCG8kpXC
	1QMAI3POyZs8uvJDbfIrhl+W8Ig37cB8QSlFUdnXTnRcq117UrZIf5tWXVrPyE6WkPtEt1zF49P
	OJwcrQDMW7V6kVu2NVZ68HU25/8k0ijj32kNwdVCbgOZkREnNTlBh49j1AzpAeyiCEglRTh0kLR
	iiDlH7Aih794+JPxy8XeR+xou4MjHPkOFqzMpnzvoHPP24uDn+0A8Hbbv4FV/559+jmKRgF7bMZ
	whQH8RZu9Vni3GCqD1+jKdLJLL7kEjFivpm8RvFQucWYq76bU7/mY9gQBwHCHWMiXeEyueeBnAr
	u36IRwg0VVOLRVZ2xgKZ4ZWn7jM9fT/ZlYNbVKCcG+J4L9rVuSkWaHOS6y3rtzwBK4uSPA2Tfz1
	cUhcXkuwYzYNeeD3BFu3fePpvCy7NJVAExojeYUTo8xLVg7y7TVpe0BSg0FZzaGdeMzvk4/zTJL
	a/LwsgzOWC6gWVHMaf8NQc=
X-Received: by 2002:a05:600c:4705:b0:4bd:b317:22e4 with SMTP id 5b1f17b1804b1-4bdcf85c81amr290470685e9.4.1798376493515;
        Sun, 27 Dec 2026 05:01:33 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm54622164f8f.17.2026.12.27.05.01.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 05:01:33 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] powerpc/64e: Align .text to 4 KiB
Date: Sun, 27 Dec 2026 14:01:32 +0100
Message-ID: <20261227130132.31195-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The .balign 0x1000 directive in exceptions-64e.S gives its input .text
section a 4 KiB alignment. On 64-bit Book3E, the linker script uses
ALIGN(0) to place the output .text section right after the 256-byte
.head.text.

The vectors themselves are correctly aligned, but LLD warns about the
address of the output section:

  ld.lld: warning: address (0xc000000000000100) of section .text is not
  a multiple of alignment (4096)

With CONFIG_WERROR=y, this breaks the build. GNU ld lowers the alignment
of the section instead and does not warn.

Align .text to 4 KiB on 64-bit Book3E, leaving 3840 bytes of padding
after .head.text. Update OPEN_TEXT_SECTION() in head_64.S to match, so
that ABS_ADDR() computes the correct offsets during early boot.

Reported-by: Nicholas Piggin <npiggin@gmail.com>
Closes: https://github.com/ClangBuiltLinux/linux/issues/1867
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Tested with LLD 23 and GNU ld 2.47 on 7.3.10 (corenet64_smp_defconfig
with CONFIG_WERROR=y and CONFIG_FRAME_WARN=2048) and on 6.18.68 (the
OpenWrt config for QorIQ boards, also with CONFIG_LD_HEAD_STUB_CATCH=y).
All six kernels boot in QEMU (ppce500 with an e5500). The two 7.3.10
kernels also boot when they are loaded at 64 MiB and have to copy
themselves to 0. I did not test on real hardware.

 arch/powerpc/kernel/head_64.S     | 2 +-
 arch/powerpc/kernel/vmlinux.lds.S | 7 +++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/kernel/head_64.S b/arch/powerpc/kernel/head_64.S
index a54f6f979..63e2eb224 100644
--- a/arch/powerpc/kernel/head_64.S
+++ b/arch/powerpc/kernel/head_64.S
@@ -203,7 +203,7 @@ CLOSE_FIXED_SECTION(first_256B)
 #ifdef CONFIG_PPC_BOOK3S
 #include "exceptions-64s.S"
 #else
-OPEN_TEXT_SECTION(0x100)
+OPEN_TEXT_SECTION(0x1000)
 #endif
 
 USE_TEXT_SECTION()
diff --git a/arch/powerpc/kernel/vmlinux.lds.S b/arch/powerpc/kernel/vmlinux.lds.S
index 8fc11d656..84db2c1e9 100644
--- a/arch/powerpc/kernel/vmlinux.lds.S
+++ b/arch/powerpc/kernel/vmlinux.lds.S
@@ -86,9 +86,12 @@ SECTIONS
 #ifdef CONFIG_PPC64
 	/*
 	 * ALIGN(0) overrides the default output section alignment because
-	 * this needs to start right after .head.text in order for fixed
-	 * section placement to work.
+	 * .text has to start at the offset given to OPEN_TEXT_SECTION().
+	 * On Book3E that is 4 KiB, the alignment of the exception vectors.
 	 */
+#ifdef CONFIG_PPC_BOOK3E_64
+	. = ALIGN(0x1000);
+#endif
 	.text ALIGN(0) : AT(ADDR(.text) - LOAD_OFFSET) {
 #ifdef CONFIG_LD_HEAD_STUB_CATCH
 		KEEP(*(.linker_stub_catch));

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)

