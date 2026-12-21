Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876081;
	b=msKqpx53QKmbggF/ywzL5LyngaSIATrsxDsGoIQTYt8vpwLaUoSgqsiHkz/ayy0uSGwz
	 a4dXew84oYwBDkYhgie1TxTfNA0MYKVaZO3HrJzN8MWnpJH2OkieYejY8GkeAfpn2eHIf
	 cevKyI/puVpIVscR5K2Rg9QaisAnbptY0IeppAe+FInyfEWZHchXLX4/SaTW+zBOPmtrq
	 BHXcMMqVMI443yde+E/TIKD2UJqm3q4cknt5m8pKGuq8DC4/U4gZBK09qlXIBKE36GXSB
	 WRaytF5/v4H7u8Ori4sEwJlbPvXgyZ1okwuzLBTsEG0M7GruaKbpqIo08pgalp3eCag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sjge7lxI5bbCd5fml4nCqW71xGbz+2G/IuVer+tVLec=;
	b=o81986x+RtmdAdvBnyjHpdZwamKHK0u9VrOnF9lbQAkFEp7GEHvskCfTSg+YZmiwteUt
	 Qz3RlSHEqKkt/b1NdtNKe56RUaox3UssIc5WJBKhJZUVjTo4d70M+Rph1ynhOelzP7Z1d
	 Kq+iMviCAaUMu1vbw/LJzJwNSD7tboDrwVjkVY18Y6SNV2UUzbxde1jjwyjbKq5zXBdoO
	 j4j2sSZnrapmWpv224QCZN8r1qiJIg3GJbUeis6rXCiCqx4/+MIRRwgopnV+hTGz2zO/w
	 PhrQAOwFX/PQ6ukBtjPxCz1EUv1kUUxK2nPwDIZr2QLu9ohvgTMxbeHKK2pJ+Un3QXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FT14u4+1;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAD86097B1E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FAD86097B1E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FT14u4+1
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1c00498b961so5012550c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876079; x=1798480879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sjge7lxI5bbCd5fml4nCqW71xGbz+2G/IuVer+tVLec=;
        b=FT14u4+1h65XgRTei5DXSJ7EsvLhy36xcllRGPHz2O/7nHTCNs6INvSnpGzBA4bwae
         bTuDZUfmYULH7sD4T4JLC+lIWLKkH/9JubZGC+biM1D/h2mjMEIy1Aec6Es+cgFxztc2
         gyPMBzi7T7HUTZpAHyFwvKIsUzBzFAo1REPpKfZ9d3CXjFCA0+PqB9rroyTe58WBl7Un
         5dltH6CGmu70q9pVv/p+B8MXcZbrHgEMisBTp9xQ+qr0THr6yIRWrMYYeLtnSH8xvBVE
         kcEiCXGVOxIo/kGHbY0zhGpnvx6Zg2bBaB/13mRvcLvRgnaYGNYJTb6RRDKshX3rJBhI
         KpIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876079; x=1798480879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sjge7lxI5bbCd5fml4nCqW71xGbz+2G/IuVer+tVLec=;
        b=Ogp84AotyDCSEuJI6u0Y6SuB6dzW4xYGiUseE80Tky8g7m7wJ+nhTylkXnv9KPQFCN
         i33u5FjxjeeLEKVa0VH4HQBCVB1e1ViqYTjbtK7ZoZvlqnOLoyP7j3AzhojcQqrT97c2
         pVfg2192KwhQNmhQcvLb7hfcCnkVCunlG/nf99KO1UFDmmMfNXiGssonCYbSUkA/A5s5
         Yd7eTVC0q+/HfrwYhLZpUS4qAdhZodjDGoTgUcJPDzdHh0ug4OB31AE+0jYMJnCR5TTF
         Uh2v0Llfzam16/D6lETCo1z02iqiwhzLvrT04zkQAs0zUisdfusy3toob5pql0sWsQrZ
         x9+w==
X-Forwarded-Encrypted: i=1; AL+hErH+5TBLaTdg6VOlHtWcWDERxiulujA8lI9UE8yoiJkEnLK3k5k1Mj2E7DbgacG6ncvq72U06j+itvzOM48=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEzzqrBT1xrvdxZcvCLaC1ojo5jiiCchIrxJ8bCuDSDwGyxkng
	+k3E5BDZHtx3+FpKGXAIhS7v+PDo/bbmsJ2EAVlaBumzrEk9icLP3IU6
X-Gm-Gg: AZFdTZeFpSg6mPDygPNm1JM1PVQVTlDpzozG0sy5u/ubkb9c+ncKBa/6/5lc3ffpgrN
	P9zwijaiKDcjDZxvMt5Z987ZmCZDhwn7rdNB7rKrZi5g3yAA47uInOHg05KLMF9CAWepn6/dRPL
	gRXcutQ93E4uCUezjyuIn2GKqAI35pn/yDwxD7DiZZBOg5Q5H+L78K+yYkaZfWxF1JEwIe8EDNM
	g3hDzqilQ1pUS5vlQi06aTA5HkfPaCv1RKjFU9fXxeOOdq7GCAnfQnljIsUOtcr/SRFHStFES9F
	a5rJ5uYY7aWvbpK5IZK4bf6ewVDdvSrXacvDe4K1VcWf9QCapNWXgfJooyNKDr5A1wBTYjfpSwH
	xD454NkZ0WtMICX/xv6qg5Zz1PA5p5KPYEOV/22ucyv13GvquVMxfUOFmjREnjFu2V+XGICEEht
	gI2gxWrAo3ci1KxZYT49qaVDWDHOm2PP1sKR6evQSFiEgHcu+53d9KQdMZF36OrNdLDSrFXEud1
	8e5ISzA2jWdFbAwH/2+dO7s8Gq2UOiH/qTnPpwM5ASQ0biDLVNyBz5s3bW08D2IgL3Ji8u5w2mN
	UaDp7xzo3LQB+ijRft5UvyXQMm+JKZy/x+zmPei5k3qhlFD3mhA=
X-Received: by 2002:a05:701a:cc81:10b0:1c4:cf99:8beb with SMTP id a92af1059eb24-1c4cf999162mr3721392c88.11.1797876078945;
        Mon, 21 Dec 2026 10:01:18 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm27093253c88.0.2026.12.21.10.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:01:17 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Jan Kara <jack@suse.cz>,
	Christian Brauner <brauner@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	kaloz@openwrt.org,
	=?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
Subject: [PATCH v2 3/3] MIPS: Use the generic compat signal set helpers directly
Date: Mon, 21 Dec 2026 10:00:59 -0800
Message-ID: <20261221180103.2650564-4-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221180103.2650564-1-f.fainelli@gmail.com>
References: <20261221180103.2650564-1-f.fainelli@gmail.com>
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

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
Changes in v2:

- added missing Signed-off-by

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

