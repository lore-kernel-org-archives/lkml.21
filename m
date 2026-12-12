Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041506;
	b=Jmw08zoiXf5jVsdCzhzp8MKhvfXYBQQZBr6A6GenIkLITp1YPY/Ro1bBIZfDkv4TG0AP
	 11QCS6mnBYQaRYbfAILIncyBbJW8BSbJwHCGzGFg8Xa2tR2aVew1SaKKMVLFEWlpnI8Vk
	 Tck4j1CgJkHIFG9FUzEsskmTaRAQRrkKq2p1EhX6wTcKqpZj+6TR3A2Mh7aMGS73vXtYN
	 fW2yYcGvmp+R8hahVOBCsr5EX/x8HFyZzlkK+MmwRGSS/wFVDtHTeChfb4zFfxwyfNjBH
	 ouz15+mBvokwsf04DlYsGf7ulT4iCC4OGtToV8uY9cSJcbh4KWhdEtaKVddI2OfTrPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=choyivjYCsKIrLVnfNq3f6pmLCxJymwOIKKrbacw+2g=;
	b=PO0mI1bz6cK6yzz9FsWtTcCjpplSJ/PK8qYMenAAOF9WXlPr1Ld5GA1RmbIATQKjOOLF
	 2ao6RBs2Gxg1fcWQqEV1GHMD9kKbCB/pwyucRF6pouM5qwuxbtUj4fdnVZluAes/FT1V7
	 JuWpywU76C/wwuLTKaIREiAGWa5siHqhW3x2F683sF3AYGUx6oR7Cc6uazzs6N9NviLC6
	 oIA5ok95IKrdZ/zxGPHhy5Kr6vonloQlOsPZGQZkQKeE0IoD9vl1cE+ro951/pew+fE8d
	 ZMcE1Lh7u6QrnPmgzmVd0xgv/kCANnzDmx0+lzFBTaXjWsmeVAg3bkdw4jabzx8mb5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=YOPQfR5p;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BB8606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BB8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=YOPQfR5p
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso764265a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797041504; x=1797646304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=choyivjYCsKIrLVnfNq3f6pmLCxJymwOIKKrbacw+2g=;
        b=YOPQfR5pUDJfbBHUiKMndseoIviQ4GDwqiDDNUI7VQGxBMYWY4Hb7aBt9GnXFmsE/A
         4baHDDi2Kny9kM1cA6yyG3dAm3YqQMxlchTTCIpwLDOBzL95O9Xw0vPC+/nAGw3I9P+K
         Md/Y4Sq3SVCUI3VsVE/0pn5c+beEApQsMZfJ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041504; x=1797646304;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=choyivjYCsKIrLVnfNq3f6pmLCxJymwOIKKrbacw+2g=;
        b=tfx2HFq3Zynk+mstaBf+E3COunHDalO6RnlnNiNK8NkemuaeaIc/DzYrdFbKnlzINL
         OjqbY/ngZs/+7MBHsPsOGBtrr69YiQFrR4Uuk3ZR/oaOdkwTdMk41gsxwWqHpRnU1vgl
         uFJJJWqpWC+AmnufZOvqcGbqRsGizPS/r2DbQCq1UCXTwWOaj8jG2mUVSrDyBD2rrgLq
         PcCvrm/RheK2mKxKIHnKMG2SgzprX/enLesjkrZFsXTxvStnKhp7isVCl+UrgPPC+nL4
         S7OJwMLeqDENE50EgepAr7/mTZAwc5ET5Hcj4uLu+y9/TfaiNZ+Ko8vgWf1hsodPDw2+
         CvVw==
X-Forwarded-Encrypted: i=1; AL+hErGkJm0gS5hYiU1t3NP4hXgTAm8Rvcj2AnRSbXCUGSqhmc4Fjsx6HE5MDJlhPdGS8XxWx6ajvqMI26wEsvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8Nkt6mX1KrssV3Ia4JZsd0Poon540r2WrZUOMFKgD5yXCqtDt
	qvmZDpQhdNQMKEM3ZyjZsExcWYG0IQ8deviRBx+vps1EJ4m3smO9YICG+j92Hcy9Y/0=
X-Gm-Gg: AZFdTZctyTkcmOeLBzT61xB+ezK78xraqvwkCiMAgVdGKT98roMBeB8fIDbYyUBhk19
	bhxgO0BC/VeGocX6BRP59M/d/qKp9HumxhxDDYEq2WFAzIK+NGH1KuYsWat2ekM3OYhQ8Hv4Ngj
	ef5nNU07OZ/prgacBU1Sy4fgp76az3frJzmsvU45QRdFduZQXCuj9khv9wivC4d0aWDaKatqFEf
	4sIxQ5B9gB28iacxy/N/4Ql0CLvp9lnGXpMuw8PSJgcykZagffQiDCLqxygofeuTRAwuV+uTWdy
	t0I+p0F/VJCwXw8mtOM5SCkJyQuphKUX/W8Ukj2gonemff4LmN+zGec6kRZ7qhjI1rEo6qFVP1B
	6W170rSp3Y+GAkDFTjytREgnrbT75gTLleiR8lzllu/8WDpzNS8F4c8T+X+Sc/zdMQF4yTZeFM0
	5NkD+gVri+tQotPw+ZWtd3ltegxGJV6cjoAPdsvb3+n9YLSLXXZ+12A4Spo6+4Pd7znpN39E9gS
	ZuBzZcMofGvurBy9WcPeJDDsaJNVoKaz2VUoBwLAYZ0Qa1qChRWZG0bcfAULvx8896yZFoj86yM
	1Vs3YeAmwY9gsL4djB4EgFI7Zl8ldLJEVV+d0RUMrUatGQUoRehECHV2YTrmTYwW2hxPhfSWfy/
	40ba0v3BOMInLIeI=
X-Received: by 2002:a17:90b:4d86:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b8ba8803bcmr3743928a91.48.1797041504458;
        Fri, 11 Dec 2026 18:11:44 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b8b92cf399sm3260814a91.1.2026.12.11.18.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:11:44 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: geert@linux-m68k.org
Cc: linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	visitorckw@gmail.com,
	schmitzmic@gmail.com,
	sunyiqixm@gmail.com,
	Daniel Palmer <daniel@0x0f.com>
Subject: [PATCH] m68k: Fetch all six syscall arguments in syscall_get_arguments()
Date: Sat, 12 Dec 2026 11:11:24 +0900
Message-ID: <20261212021124.3869518-1-daniel@0x0f.com>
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
known values fails without this change.

Fix up the order in which the arguments are copied to/from registers.

Fixes: 6baaade15594 ("m68k: Add kernel seccomp support")
Reported-by: Yiqi Sun <sunyiqixm@gmail.com>
Link: https://lore.kernel.org/20260529094023.1428008-1-sunyiqixm@gmail.com
Suggested-by: Kuan-Wei Chiu <visitorckw@gmail.com>
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---

This is a follow up to: https://lore.kernel.org/linux-m68k/20261209094848.3559699-1-daniel@0x0f.com/

I trimmed down the LLM's commit message a bit and changed the way
the registers are copied to the way suggested by Kuan-Wei.


 arch/m68k/include/asm/syscall.h | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/arch/m68k/include/asm/syscall.h b/arch/m68k/include/asm/syscall.h
index bf84b160c2eb..8a71a6cc2ac4 100644
--- a/arch/m68k/include/asm/syscall.h
+++ b/arch/m68k/include/asm/syscall.h
@@ -52,20 +52,24 @@ static inline void syscall_get_arguments(struct task_struct *task,
 					 struct pt_regs *regs,
 					 unsigned long *args)
 {
-	args[0] = regs->orig_d0;
-	args++;
-
-	memcpy(args, &regs->d1, 5 * sizeof(args[0]));
+	args[0] = regs->d1;
+	args[1] = regs->d2;
+	args[2] = regs->d3;
+	args[3] = regs->d4;
+	args[4] = regs->d5;
+	args[5] = regs->a0;
 }
 
 static inline void syscall_set_arguments(struct task_struct *task,
 					 struct pt_regs *regs,
 					 unsigned long *args)
 {
-	regs->orig_d0 = args[0];
-	args++;
-
-	memcpy(&regs->d1, args, 5 * sizeof(args[0]));
+	regs->d1 = args[0];
+	regs->d2 = args[1];
+	regs->d3 = args[2];
+	regs->d4 = args[3];
+	regs->d5 = args[4];
+	regs->a0 = args[5];
 }
 
 static inline int syscall_get_arch(struct task_struct *task)
-- 
2.55.0

