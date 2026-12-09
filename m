Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809741;
	b=knUxW61Wl8HL64mW/buk3ZqzcNsLtUyH9D3tK/93R/t4cWMmoVyeBiOqz0cG0SWxlNmu
	 IrUbghLYQKfDfQWMDrAEYiOYqOl1Lq/EnpxKvVSxqbBI0qmrYVq6WLTIiWnuPVp03nlR5
	 XE+DSSTOL+9JUa1zoC32K+Ys75NQYg048NrfmaouP+eY8AeeYgkl65ADQp1w2+O8iIGwE
	 n1V/dwRamREsBC9sK6EzXk7KZMGpULojvVdIETdXJEoCvMWHyKnUhTQG1le88/N9jFJcc
	 maleCXqtvGonF0cLw+JXUmv2lwJDjxnNJCsVid20ID5v2KVMehBK7tpB6VRD/n3VH/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dft81epUkoqPtz0JMc0Nukl3psvftosSWVDNSEUdj/g=;
	b=v+ydIIGmgw7zw5o6flAnn4ww5ASwMMDiyiCiO90tyZVWM5MVaeZ4rjwAm02EsD5UxKqW
	 hvoXtZ8KT05kG+GjrEXqRxtScbm2dq1LLlOiCKgH+zTRGs2sYvlvnSMaIHRbBWIsG9Fn5
	 apzxREYlxWNl/E08QjtLa8dgYDVK+18aE1yuqaeOQdT0dgGA5Zq6X4MoWj28BoT9g1mj8
	 HodLxc4UAzjJV7u7dIjuOpgQq9syD0iSwZ7FKJJW9xxvoUe1+ebg6WbVt6WPlhk6sScNK
	 /Pb2fBQXXux6sag6bGltSApu7jmuhvRY8RQe8rrKgzwzVHLWKt5fdKByxByslzZTuyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=XWo2pMM9;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C7B606A687
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C7B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=XWo2pMM9
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f1a4443407so3194355ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:48:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796809739; x=1797414539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dft81epUkoqPtz0JMc0Nukl3psvftosSWVDNSEUdj/g=;
        b=XWo2pMM9AXRLzucNe8BLEiks/4ql5vwcdYm9cA+u4NGISPztHmDO0By6DVhlJMdc2/
         sgI/YJKkiEz3HDQggZD/yw74GdmtH0ngjxXnkKeThduz+YtAnHsJCSGbTS+UFGKoeC1l
         tmKxvEtbf/KJtV9gM0z4i6dGDfSyhsCaiRMiE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809739; x=1797414539;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dft81epUkoqPtz0JMc0Nukl3psvftosSWVDNSEUdj/g=;
        b=D+Za2PXnGBNfZg/yd13KjUKlOd1drP3Ni6GLgYwmIxIVNJaOHje0ZujDEoQYcsIXLI
         L5LldamLFcsuM0otkEP7cLeUs1c2KG5PYR6dxXPQT1b+Qcp3s81+hFwxnhY6Emk6Jz7J
         1ecPS1PSM+GF8JYUJq1fqv0RlSPNbJqlqeRwd1SlubIYVd0KVIKoUCN2aJBUluKQKyZy
         ch5MdZbYf7AZLZ3UZ3i0TMrdiqoF3X1BWHyzsOSxQahmPchRpfKT/+sXTIl7xjn2UTWR
         tUANAb55gt9P0Dofh11gcnqPbJvwg1ZypjEQkof4WIK7oWRBsx5fLAIqpRBV9LsX1Y/r
         43PQ==
X-Forwarded-Encrypted: i=1; AL+hErGd+e4eq+VSsVzJcjbAWTxKPOIGUG6URD9pjjHAqlNCtaLc5hvayqtBgunnjNlSeqbKRfUbDUIoivR+v5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeDt1Ev/rBdA2t8ah15IsjcNxw7LNKrP+o5ALG7Si46Rl2gncm
	gPiPK4ZLuOA1ZeVx5Jy2Q29Wop7FqOk/6bSVeN36YluUj+MfbQf7nqFrNXY0HV4ObmI=
X-Gm-Gg: AZFdTZcAGlXVTwvSAQU1IvO0349lpsqjHLFOWaPibPkez6P8TQnPHuuDmLzadX6dZBi
	t7OWD5lwZy6gEIDzgRUUdaIQuGlPNI4rujSJ6mSYsRIxDUoiYOvMlK2Wt0ReRopCworX+VUCyMP
	w1yLRuG4fnVikBor+LRKoNp0HHeIjzMQtByx72dKq2HrmstKM0xCcTUdezUgP6Zb1Ur7Y3fWpkk
	7I2o0y8uNgJdsGoMnfjSRwqZPfYffleS/lfPudigkp19Z4khrcn8gcjw59alyQUFtDGXYd5aFDz
	vJhNMxW23yGRzmJWqq32/ooswaBmtebSXS6Om0Fgo6/5rVwRYu6tvMF19S6UJc5kbrBHN+EPEhC
	jw2bDZfv2UMNPQOOjoHexQGW2SvL01lmFoF3sZx+RDfxAn4fuIdnasqGiVn5TwDqu0+vcHDld3X
	4/RiqqlvLIDH6r76gzHvbCJILmyU3Muyf7EY35pOZuRCRIJinDjQCaKNY4hy55W+NjovMolDmCw
	gdPC9Lb6VACAKg/uJCl+91bS+kZY70yP4D0g5VjMc2d+jCDyhjRRRTIa8rHbDcp4bku7pWDOIlb
	IOI4lB3qUvxKy5niVkC9PBO1+qQRxSaNoytm+i1WhxJX1lyVucj7G1bX4RcWa9xhCrrziA==
X-Received: by 2002:a17:903:22c4:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f42c58c5b8mr22414045ad.35.1796809739163;
        Wed, 09 Dec 2026 01:48:59 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm12630985ad.73.2026.12.09.01.48.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:48:58 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: visitorckw@gmail.com,
	schmitzmic@gmail.com
Cc: geert@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>
Subject: [RFC PATCH][SLOP] m68k: Fetch all six syscall arguments in syscall_get_arguments()
Date: Wed,  9 Dec 2026 18:48:48 +0900
Message-ID: <20261209094848.3559699-1-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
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

syscall_get_arguments() is meant to return the six arguments of the
system call, the first in args[0].  The m68k version puts the syscall
number (orig_d0) in args[0] and the first five arguments in args[1..5],
so a seccomp filter sees every argument one slot late and never sees the
sixth: a filter checking seccomp_data.args[0] gets the syscall number.

This turned up while testing the m68k BPF JIT: a seccomp filter
matching kill()'s pid in seccomp_data.args[0] never matched, and the
pid was in args[1].  A filter that requires all six arguments to hold
known values fails without this change and passes with it on an
MVME147 (68030), an A4000 (68060) and QEMU's virt machine.

The arguments are in d1-d5 and a0, which follow each other in pt_regs,
so copy all six. syscall_set_arguments() has the same layout in
reverse; nothing calls it on m68k yet (PTRACE_SET_SYSCALL_INFO needs
HAVE_ARCH_TRACEHOOK), but fix it to match.

Fixes: 6baaade15594 ("m68k: Add kernel seccomp support")
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---

** The commit message and patch are 100% LLM generated **

My setup was testing Kuan-Wei's m68k BPF JIT on all of the
m68k machines it has access to and found this.

I sort of understand what its saying but then I'm not sure
how it was working up until now?

Kuan-Wei & Michael, does this make any sense to you?

Thanks!

Daniel

 arch/m68k/include/asm/syscall.h | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/arch/m68k/include/asm/syscall.h b/arch/m68k/include/asm/syscall.h
index bf84b160c2eb..ca184c76ef32 100644
--- a/arch/m68k/include/asm/syscall.h
+++ b/arch/m68k/include/asm/syscall.h
@@ -52,20 +52,15 @@ static inline void syscall_get_arguments(struct task_struct *task,
 					 struct pt_regs *regs,
 					 unsigned long *args)
 {
-	args[0] = regs->orig_d0;
-	args++;
-
-	memcpy(args, &regs->d1, 5 * sizeof(args[0]));
+	/* d1-d5 and a0, which follow each other in pt_regs */
+	memcpy(args, &regs->d1, 6 * sizeof(args[0]));
 }
 
 static inline void syscall_set_arguments(struct task_struct *task,
 					 struct pt_regs *regs,
 					 unsigned long *args)
 {
-	regs->orig_d0 = args[0];
-	args++;
-
-	memcpy(&regs->d1, args, 5 * sizeof(args[0]));
+	memcpy(&regs->d1, args, 6 * sizeof(args[0]));
 }
 
 static inline int syscall_get_arch(struct task_struct *task)
-- 
2.55.0

