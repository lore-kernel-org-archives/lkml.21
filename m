Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785789;
	b=3u/3q8GImmJ4sJhj81Q68cdAANfAyIE3rKpBd+SeGjd4rz665UHhCzfFToTbGSsALQMX
	 lbfmLhd5LxX5FzqV1oZu39tzRjZAGnKt1/k6kSmAXaJVwdpM1ZjqErw9ScGQ88G07KgZH
	 8FK3q4Skd5BLMLiKf0xM2m0jeYtJpm9/AQgrwhXpx78cHxCwy6VwYhqQNOxKq7AZdT/IX
	 Af7ZHu8ZUP/bA2dTbZaNl8uBe4tGKPSgQ98LvbU6WTpNafb26+025gcHSVTdnYiXSetgp
	 bWzW1B9p/Y+QGLwZlSGpyBLaHqwX/zAFkm8fs0XWzZH6W8z7ImrMIQ1ooFl6ZkfSUvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZUqg8bjm/coRchWYRaSBlGRtVa1BjOpznTSZ6wr/04c=;
	b=OiQGRC+Yw5GFXxsRfe9yPHkQRxgEeBryEcBsM0LsIOuoYS6fR0dsH7i75/4TOLnulSOE
	 zr7MHGriwqpFiwn6GcaUAU9LgJ4d7kpL1OHJj9pgGL2inbBhtPx9Kpe1fKUEoPTyYE6hb
	 VDnbKbXL7j53s5zASiHJWrQkjdrD+WEOJBPWRpZE3U/cSXdXSVeEVNIeBZC2+RvScc3cL
	 MsL0WxHlYpCMabZnV8Q/dxkwhMFJJsviijtCGtVuH0CEJNVZ0IZ0A2uLpJPFuTV64hbRL
	 xKICdN7S0wHsNKvfYBNUCjE1Kaas0GbqNji4pd4oDZ662eiiSM1OOK9Aa5CsEWwFVBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl7uHZYy;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD15606A333
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD15606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl7uHZYy
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38aa42d64daso1646222eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797785788; x=1798390588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZUqg8bjm/coRchWYRaSBlGRtVa1BjOpznTSZ6wr/04c=;
        b=nl7uHZYyrr6+A7OTNIEjrDlQYfnvLpHeFg5jeVpnEEcHt2DZ2pyg1wNBJX0sG7RYhN
         3BPBUarh+yJksNBs6SDzp1re/gWMjzk1dNenNQb+sc+9BpulJd6mgJ2ojBpFosNEXKkB
         EhlTuCE/QEb/+wmk1Ui4ZhsUubeOaGBhTWAuychMe/W6KFP+0wlMQgaOQVjqB7HFqqKx
         HFrbOBRiBhxRat60OBr8l+3eY2dJCz7DPaW3EBTWE1VPTrPa1BoUAoROKRITOBqpPtNh
         pMNChAbpJXnOSYduyjV/3FiKJyWn+IBg/LniI1ogUl6kDWN57zZwMhXJIlOQ/EssV00b
         vC7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785788; x=1798390588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZUqg8bjm/coRchWYRaSBlGRtVa1BjOpznTSZ6wr/04c=;
        b=V1lVlYpieOHs5kyPfRtC4+/6GCAe0iNmmPEJ5pvJVB7zybyqm2U/SR9dyuvbTBmwBr
         wAsKrdB+qQB4foYnMIUma20TdWURA0ke2x5C97gatiTVduuO5ep+n5KmnES9GRnWM4y8
         blV8pUxXRGOWbpZPBsVuo8aJ5zH7U0AYkrPeeHo4NxNON6GvlRx0sz7lqvAaMQ/9wOG9
         BBFuCCyERzKBaML3IOt3d/aJKA1ySQMTPZ/x6gzVd6XtUbkzu4Wv9SpQLg5GvF4WLHUe
         2EWT16k0qtlCGdZ933kHSQlGgCiX092EBHrOpXxGE0r6K9pc9HhNDMnNJ1Xmeo+BuxGy
         e8EQ==
X-Forwarded-Encrypted: i=1; AL+hErFZbyj9kP6OWCOIqwt+3zYZirgILmm4sfCPrwoObsgjtiA+gNRRJVRhuNlRCd+sS15CwoQXxJjRy+xRsvA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrEvr8Lu5Mn/ChcRfDxzpc4jiHZsnoz7UWmtcN16bEGaZXJsVp
	mRitqTjsQfXXncUY8IIxkRW4mK3dRyQoqZwmeP28QymOlkJeXV3IMcpT
X-Gm-Gg: AZFdTZfEtZB/wnC81EGg3wcYT7PNtMa34ZLjB41voRghIqS+esanOlt7ZPQvmxv5ymb
	imgq8UHoVNowubBCcNM01yWZpPUXPOMnij+saa0/j3HOv3TE99+MaRgyLHI1M4MWusmzCMwGrPN
	cK0btZzx3fW8H/2d5CVh/BPsE86Oz0Fr0knRVmBCSiEd6fhHs462B82WzZkW0I9SygUVbWtA+Jc
	wFp05wfCprH9DRwxd08/9WyEAR/0cI/LnbNGBk8DoZsOt33UZt4WAYifiOqVHnUO8f6rNhHdz6c
	tA3N/xyNiBsP0wmY58t4u3H4KliyPjgMs+OyBUoPKSgjFU29PdilqyhsHT419cxtwc4jtz9BciO
	+R/H7XPQm4dbPAUr8gFfnMbiyV5Vuz0r6uex50knjApSKx50ECi+hTP3fStOzrLUUIEGkoMZCJi
	25hURcFdT/qZDyQ2OmSBMYcw+duGkEQNR4jVvaCAhfPPQz35faGvx3dk7hdpAfwR5xJG6k9rRcu
	PrgdCCdSA4Smiu/rsDoZoyUodeTOS9ubi//Ztzq+0ETxB4C/AHzJOudIpUWr1x4w2rl8YmK6CSz
	rY6tel0vPF1WdJuQvaa9cSn4cdJsMw==
X-Received: by 2002:a05:7022:b052:20b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1c1c3519bd8mr4373925c88.19.1797785788178;
        Sun, 20 Dec 2026 08:56:28 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm16516250c88.14.2026.12.20.08.56.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:56:27 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: geert@linux-m68k.org,
	kaloz@kernel.org,
	tsbogend@alpha.franken.de,
	Florian Fainelli <f.fainelli@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 3/3] MIPS: Use the generic compat signal set helpers directly
Date: Sun, 20 Dec 2026 08:54:36 -0800
Message-ID: <20261220165444.2601479-4-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220165444.2601479-1-f.fainelli@gmail.com>
References: <20261220165444.2601479-1-f.fainelli@gmail.com>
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

The MIPS signal set conversion wrappers delegate both directions to
get_compat_sigset() and put_compat_sigset(). Call these helpers
directly when saving and restoring o32 and n32 signal frames, passing
the full size of compat_sigset_t when copying to userspace.

Keep the checks on the signal set size and native word count as
static assertions in signal32.c, which is built for both compat ABIs.
Remove the unused asm/compat-signal.h header and its includes.

OpenAI Codex assisted with the conversion, testing and commit message.
---
 arch/mips/include/asm/compat-signal.h | 29 ---------------------------
 arch/mips/kernel/linux32.c            |  1 -
 arch/mips/kernel/signal32.c           |  4 ++--
 arch/mips/kernel/signal_n32.c         |  5 ++---
 arch/mips/kernel/signal_o32.c         | 10 ++++-----
 5 files changed, 9 insertions(+), 40 deletions(-)
 delete mode 100644 arch/mips/include/asm/compat-signal.h

diff --git a/arch/mips/include/asm/compat-signal.h b/arch/mips/include/asm/compat-signal.h
deleted file mode 100644
index c3b7a2550d1d..000000000000
--- a/arch/mips/include/asm/compat-signal.h
+++ /dev/null
@@ -1,29 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef __ASM_COMPAT_SIGNAL_H
-#define __ASM_COMPAT_SIGNAL_H
-
-#include <linux/bug.h>
-#include <linux/compat.h>
-#include <linux/compiler.h>
-
-#include <asm/signal.h>
-#include <asm/siginfo.h>
-
-#include <linux/uaccess.h>
-
-static inline int __copy_conv_sigset_to_user(compat_sigset_t __user *d,
-	const sigset_t *s)
-{
-	BUILD_BUG_ON(sizeof(*d) != sizeof(*s));
-	BUILD_BUG_ON(_NSIG_WORDS != 2);
-
-	return put_compat_sigset(d, s, sizeof(*d));
-}
-
-static inline int __copy_conv_sigset_from_user(sigset_t *d,
-	const compat_sigset_t __user *s)
-{
-	return get_compat_sigset(d, s);
-}
-
-#endif /* __ASM_COMPAT_SIGNAL_H */
diff --git a/arch/mips/kernel/linux32.c b/arch/mips/kernel/linux32.c
index fe9a787db569..6f5892131ac8 100644
--- a/arch/mips/kernel/linux32.c
+++ b/arch/mips/kernel/linux32.c
@@ -37,7 +37,6 @@
 #include <net/sock.h>
 #include <net/scm.h>
 
-#include <asm/compat-signal.h>
 #include <asm/sim.h>
 #include <linux/uaccess.h>
 #include <asm/mmu_context.h>
diff --git a/arch/mips/kernel/signal32.c b/arch/mips/kernel/signal32.c
index 73081d4ee8c1..566a393e7085 100644
--- a/arch/mips/kernel/signal32.c
+++ b/arch/mips/kernel/signal32.c
@@ -15,14 +15,14 @@
 #include <linux/signal.h>
 #include <linux/syscalls.h>
 
-#include <asm/compat-signal.h>
 #include <linux/uaccess.h>
 #include <asm/unistd.h>
 #include <asm/syscalls.h>
 
 #include "signal-common.h"
 
-/* 32-bit compatibility types */
+static_assert(sizeof(compat_sigset_t) == sizeof(sigset_t));
+static_assert(_NSIG_WORDS == 2);
 
 typedef unsigned int __sighandler32_t;
 typedef void (*vfptr_t)(void);
diff --git a/arch/mips/kernel/signal_n32.c b/arch/mips/kernel/signal_n32.c
index 139d2596b0d4..f8106b663bb5 100644
--- a/arch/mips/kernel/signal_n32.c
+++ b/arch/mips/kernel/signal_n32.c
@@ -18,7 +18,6 @@
 #include <asm/abi.h>
 #include <asm/asm.h>
 #include <asm/cacheflush.h>
-#include <asm/compat-signal.h>
 #include <asm/sim.h>
 #include <linux/uaccess.h>
 #include <asm/ucontext.h>
@@ -59,7 +58,7 @@ asmlinkage void sysn32_rt_sigreturn(void)
 	frame = (struct rt_sigframe_n32 __user *)regs->regs[29];
 	if (!access_ok(frame, sizeof(*frame)))
 		goto badframe;
-	if (__copy_conv_sigset_from_user(&set, &frame->rs_uc.uc_sigmask))
+	if (get_compat_sigset(&set, &frame->rs_uc.uc_sigmask))
 		goto badframe;
 
 	set_current_blocked(&set);
@@ -105,7 +104,7 @@ static int setup_rt_frame_n32(void *sig_return, struct ksignal *ksig,
 	err |= __put_user(0, &frame->rs_uc.uc_link);
 	err |= __compat_save_altstack(&frame->rs_uc.uc_stack, regs->regs[29]);
 	err |= setup_sigcontext(regs, &frame->rs_uc.uc_mcontext);
-	err |= __copy_conv_sigset_to_user(&frame->rs_uc.uc_sigmask, set);
+	err |= put_compat_sigset(&frame->rs_uc.uc_sigmask, set, sizeof(compat_sigset_t));
 
 	if (err)
 		return -EFAULT;
diff --git a/arch/mips/kernel/signal_o32.c b/arch/mips/kernel/signal_o32.c
index 4f0458459650..a8a9f654d533 100644
--- a/arch/mips/kernel/signal_o32.c
+++ b/arch/mips/kernel/signal_o32.c
@@ -8,6 +8,7 @@
  * Copyright (C) 1999, 2000 Silicon Graphics, Inc.
  * Copyright (C) 2016, Imagination Technologies Ltd.
  */
+#include <linux/compat.h>
 #include <linux/compiler.h>
 #include <linux/errno.h>
 #include <linux/signal.h>
@@ -15,7 +16,6 @@
 #include <linux/uaccess.h>
 
 #include <asm/abi.h>
-#include <asm/compat-signal.h>
 #include <asm/dsp.h>
 #include <asm/sim.h>
 #include <asm/unistd.h>
@@ -123,7 +123,7 @@ static int setup_frame_32(void *sig_return, struct ksignal *ksig,
 		return -EFAULT;
 
 	err |= setup_sigcontext32(regs, &frame->sf_sc);
-	err |= __copy_conv_sigset_to_user(&frame->sf_mask, set);
+	err |= put_compat_sigset(&frame->sf_mask, set, sizeof(compat_sigset_t));
 
 	if (err)
 		return -EFAULT;
@@ -163,7 +163,7 @@ asmlinkage void sys32_rt_sigreturn(void)
 	frame = (struct rt_sigframe32 __user *)regs->regs[29];
 	if (!access_ok(frame, sizeof(*frame)))
 		goto badframe;
-	if (__copy_conv_sigset_from_user(&set, &frame->rs_uc.uc_sigmask))
+	if (get_compat_sigset(&set, &frame->rs_uc.uc_sigmask))
 		goto badframe;
 
 	set_current_blocked(&set);
@@ -209,7 +209,7 @@ static int setup_rt_frame_32(void *sig_return, struct ksignal *ksig,
 	err |= __put_user(0, &frame->rs_uc.uc_link);
 	err |= __compat_save_altstack(&frame->rs_uc.uc_stack, regs->regs[29]);
 	err |= setup_sigcontext32(regs, &frame->rs_uc.uc_mcontext);
-	err |= __copy_conv_sigset_to_user(&frame->rs_uc.uc_sigmask, set);
+	err |= put_compat_sigset(&frame->rs_uc.uc_sigmask, set, sizeof(compat_sigset_t));
 
 	if (err)
 		return -EFAULT;
@@ -265,7 +265,7 @@ asmlinkage void sys32_sigreturn(void)
 	frame = (struct sigframe32 __user *)regs->regs[29];
 	if (!access_ok(frame, sizeof(*frame)))
 		goto badframe;
-	if (__copy_conv_sigset_from_user(&blocked, &frame->sf_mask))
+	if (get_compat_sigset(&blocked, &frame->sf_mask))
 		goto badframe;
 
 	set_current_blocked(&blocked);
-- 
2.53.0

