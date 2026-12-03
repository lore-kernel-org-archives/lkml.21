Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323389;
	b=UCS2x8I3RFiXW/YKSLDdx81XYrSriD4U74P+Yl7r18XjNIeiIxTJeUx8gF07bb71+Ds+
	 lVLIe7cqelCA1ooIa3R4p9B2vBVRIE1xIgGOOzdcZIWVl5T39dfH0QLdErfhYTQMkdRPQ
	 WyWJ+byKAxKc7X8AyxoIQqbuGSed9UBVw3KS4UzV3vdqendiM/BqavQRgmDA7jaDnHPgK
	 PRQLsl/Qq7uBaGJYYV2BgwAOaCEg41XYLSwdnLNCorb0UWvNK+DqKYEYC8w4vOFZAfkEN
	 1g682Hx3pScBrDWohl/fPMrQyw1X/RDdZoIKYdutImvuyRLIujbmLfzRMjoihBMzChg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hjI3Ro/1fy44ja8XmXtuQ9y3CqJ1KNnqOzXTeLTnl/w=;
	b=YVk3m32aB3B13XIEnGoJfyKLEe8qLeyRocXJx9Y6X54lCaWYTYtihTzx16sauq41903T
	 cTRIgPrReDYOGKJpmC9vwtoMRFshEPbAyyP4oIkc0/mBOgnU4fin5JnyShjy/2t7WYE/Y
	 i9HEUbJDn2i8MWFXjObypjChle8sfzYLjZxW1TiIWtRWC7RonPmAfto/E4eP1YTtYd6EL
	 ubJd+pSsGg8++D8b9aZmIGZXJMWtojD7OWwYZtYtpNTQrphWY7zQ9+IlQa1AIV40MICYG
	 VFLimuFAd/WjRVJJ9+w1aGNTm8RcB6Nrp7mpn96bC4dkjj2Ld6QvCGmIDiWZ10Ycg+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wY0Vzma1;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4394B606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4394B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wY0Vzma1
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso607375e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:43:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323388; x=1796928188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hjI3Ro/1fy44ja8XmXtuQ9y3CqJ1KNnqOzXTeLTnl/w=;
        b=wY0Vzma1TX4ULzNUuS9crNsX0CL45NcX/K5kQbtTLfTUhTL9f8/ZiyN+W3IyeF2rDw
         c1P52lke4YNBJLhf1Hfn6gWoeQH1Q272bgbUrxCgixEVP80HWvIJ/emlSzG6TfaP5Ztw
         hZ9WC8olmiNBeFDIn+cfMEuaj0iMKixuC+EV19tAYLNvK6QIADpqPe8dUgR9ctGJ32KL
         LOtSyxI+fEXtjQapww1Ie/fj3Fg8f7ZDV0qVerAFrXo/M4yhnqgAFmIyO41DnM5urNen
         ZnHLwBEKah4qV73TeYUGZLUGURQaKal/6oAVMZd9qXIijuKahIHdJSiQW9ZG9kGU+/lN
         Ebig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323388; x=1796928188;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hjI3Ro/1fy44ja8XmXtuQ9y3CqJ1KNnqOzXTeLTnl/w=;
        b=eHLq3DwstlXQNzkB0WztWB8+nr5YZP2cUB4GwyQIX8qsouivqGBZ1UcqfJg3w0YSDN
         2J0PmIssVF3M6yquQExmIGj65Aep33z+J8VuTvjtFdzftSibZw6V1vmlU4/gyxB/FeN3
         z2UQuPGPDekdl778OMMyL5G9IwhP0ZELRv6OqUZvliSzs32Hbz//yBhpWAWryZ/iUck3
         KTtmrFI0ZZ/4cowk/cJRq+SkALEzU7gjqvN9TXPnEkdLC8QZDrn0prQzXZlfQfwscrAu
         M/GF/JSkDWtHXIYTZFafoXUOTNpMQhuKQ6mOoaNHYwzeHbGOjzER8KlmPLenXG4DLKu1
         fMFQ==
X-Forwarded-Encrypted: i=1; AL+hErHe+iShptwS2FmpEx2Q08PlDpzGd30F9CgPTkOiW8MqyaZMAu4D6ASw+pHH9EQmhGHREG/8XwjYVhY/jos=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Pjl9we4PAh21xBsHyorhuHSpmWtwumzvb7Jx6DfwQXMKpH8jK
	xGzovLJ6oaz55pv9YxWbRmSGIy5mIx1ZrrgQzH8hkE8Dfpu4Ce26sVth
X-Gm-Gg: AZFdTZeIW7jY/98P89LO2TcReojNI1rsPG8borwQqAjPvjgqJIkqJ7mM8XK5RVcS0ng
	xx49+y4SiRj4y7EfzsHIkmToITrawfySOY+HoY6gucH0YTRpQqGqIcke7HBdyI1QdKrJ3uilbSA
	Iyzjt/I4YvXGUeTXVnZc3XVsnNLEihCwMAY23EMPxsllLX5N8FytBX80Ckb9nCKZtqWiMOXs/t7
	h8UndHTmtucBiymDPXiTin7n8wi569oe7cGDggoqFFrneMPMTK18uuR1/q+NdjVX03/D0vQKkup
	t/TSi/m7sByeWnJkXosPIbRH1+OdEHwIwYEbmR0X7BrjcuozMqfMtqNJ44kdtEtD0XTWnSq1/AF
	raauRgKcALVafP7TPXV+ySM8RivPv7CrjFk3vMq18ghmxYKCcf1gI9UooMc72SwZdfGVEyOyJSL
	jMK5oAmT923lpMoYbdLWaPZHlA9gnUKVT2pGfxewbKWOtoaWi8RG5D4ONSbPKDRdaFUy1aWpbl/
	ltGJE5hqNTR/d7GFB2PVQEs1bhZtrd+ZpVsl8QRIec1dMBrX22WRPDGLysP/OtjYUH7ZJ1C2UFv
	sjYbL2qI1oQUXzcxEmrHwJd0XMnYHXeG7dE/4crFT80XYSr4RTwqbmvw9ipFtjOaL4XCYPxZZAl
	R9J00JF6mB9B96U2z5mI=
X-Received: by 2002:a05:600d:8402:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bb88806287mr723531895e9.14.1796323387621;
        Thu, 03 Dec 2026 10:43:07 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm715878f8f.57.2026.12.03.10.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:43:07 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: maddy@linux.ibm.com
Cc: mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] powerpc/powernv: cleanup dead opal-tracepoints.c
Date: Thu,  3 Dec 2026 18:43:04 +0000
Message-ID: <20261203184304.2549750-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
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

opal-tracepoints.c is currently dead code.

Commit 75d9fc7fd94e ("powerpc/powernv: move OPAL call wrapper tracing
and interrupt handling to C") removed the Makefile rule to build this
target, but missed the file itself.

Let's remove this dead code.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 .../platforms/powernv/opal-tracepoints.c      | 87 -------------------
 1 file changed, 87 deletions(-)
 delete mode 100644 arch/powerpc/platforms/powernv/opal-tracepoints.c

diff --git a/arch/powerpc/platforms/powernv/opal-tracepoints.c b/arch/powerpc/platforms/powernv/opal-tracepoints.c
deleted file mode 100644
index 91b36541b9e5..000000000000
--- a/arch/powerpc/platforms/powernv/opal-tracepoints.c
+++ /dev/null
@@ -1,87 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-#include <linux/percpu.h>
-#include <linux/jump_label.h>
-#include <asm/trace.h>
-
-#ifdef CONFIG_JUMP_LABEL
-struct static_key opal_tracepoint_key = STATIC_KEY_INIT;
-
-int opal_tracepoint_regfunc(void)
-{
-	static_key_slow_inc(&opal_tracepoint_key);
-	return 0;
-}
-
-void opal_tracepoint_unregfunc(void)
-{
-	static_key_slow_dec(&opal_tracepoint_key);
-}
-#else
-/*
- * We optimise OPAL calls by placing opal_tracepoint_refcount
- * directly in the TOC so we can check if the opal tracepoints are
- * enabled via a single load.
- */
-
-/* NB: reg/unreg are called while guarded with the tracepoints_mutex */
-extern long opal_tracepoint_refcount;
-
-int opal_tracepoint_regfunc(void)
-{
-	opal_tracepoint_refcount++;
-	return 0;
-}
-
-void opal_tracepoint_unregfunc(void)
-{
-	opal_tracepoint_refcount--;
-}
-#endif
-
-/*
- * Since the tracing code might execute OPAL calls we need to guard against
- * recursion.
- */
-static DEFINE_PER_CPU(unsigned int, opal_trace_depth);
-
-void __trace_opal_entry(unsigned long opcode, unsigned long *args)
-{
-	unsigned long flags;
-	unsigned int *depth;
-
-	local_irq_save(flags);
-
-	depth = this_cpu_ptr(&opal_trace_depth);
-
-	if (*depth)
-		goto out;
-
-	(*depth)++;
-	preempt_disable();
-	trace_opal_entry(opcode, args);
-	(*depth)--;
-
-out:
-	local_irq_restore(flags);
-}
-
-void __trace_opal_exit(long opcode, unsigned long retval)
-{
-	unsigned long flags;
-	unsigned int *depth;
-
-	local_irq_save(flags);
-
-	depth = this_cpu_ptr(&opal_trace_depth);
-
-	if (*depth)
-		goto out;
-
-	(*depth)++;
-	trace_opal_exit(opcode, retval);
-	preempt_enable();
-	(*depth)--;
-
-out:
-	local_irq_restore(flags);
-}
-- 
2.56.1

