Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331719;
	b=U6GKmu6ZuhZ8f4sm1vhPY4QeTsiuuT/4o0XiZCEpyTH/cN3x3735jRDWW6FR6kH+A6F2
	 VPud6vADJns/w7XGkh8QzF15i3zLgFSFUxJQoUKERaTEtX28SJTWj9il0XDFoniHUezAF
	 P6tbTF6PUdsDGSleYhYYhRdf8tKeyHwJ/AEpaDifCXDau57zcchcfyhJyi3M7RvwxzXxk
	 zqGuasUvrpXiqekRzmhBwynR3UZhS8Q1BL8OjgTP5NkchvDQNQlxhvleyRewtGKXDoW1V
	 tT7+y8sjI3c47u7x5ZiEkhrxH4sC/i5PX2VQdCtCY9o4Sk/LWnwnDPEXrFDYJC3ZgZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7vdDufq0rc5+zQXAeoezTqPNXTioNez0esBLGaR6TgY=;
	b=pouL5VEUQQ6fFsfHZpTc4oK9CJHtACGpZSZxOLARQsHb1ppA3ZfIA137uQ/BYpYQtTXU
	 6nDTSfmslaW+AQBoTRl56+yFRmJtOLWs1FaNCz8hQeRIezq8pY3niAZi8fSKWZIWMOcnk
	 qS652J3a6Z+sRrEv7TjkA+jr1n8VnkPGRAXV35vz+GoURHg6OYCtiCXJ9TWnD389bxTax
	 lPGHdz4ytZ8AQs1CKSvWnpfO2/MpFvIwKCskHgw5ZHUXqCtCxrw8t8mew+iyZv+CLJN1z
	 KOsk2fU3DM/xr+HchRg2Et+DQCzUl2Qaej+HaYP9qaIWxdoaI+DN0skxtsUIO5o+6YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J29KduBo;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FFD606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62FFD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J29KduBo
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so504921e87.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331716; x=1797936516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vdDufq0rc5+zQXAeoezTqPNXTioNez0esBLGaR6TgY=;
        b=J29KduBoOgvgTUhtTAiMycdSfBZP4ANKG3t2r1OXwJxJcSRoLbfoPNR3ZxHQFAYX0S
         dbdOjFSgPBaP+TGS1P7eyIn7BxdAc5+6O3VGJr1NB52jSJ6t/3p2kzH+RXRzbFb2He9s
         /GccpEWrTwzSvtaSLz4e9q3UNHfY2x1v3z2+kD8GhlrntN/MVUx0QlMPLH71ar9Eg+Xl
         95LwMMdKSEiW7AAuvFxiDyRn7T5y6J5XDovs4nSTX4nrf2lllSj8m/lIhZ3LAxIvfJ6+
         ZttUQXvmcU8OdunvoX03zfb67pfSSXQRdN3kHwmpeChWLXaVrj8oy7WLZqY6twMiARtd
         7cPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331717; x=1797936517;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vdDufq0rc5+zQXAeoezTqPNXTioNez0esBLGaR6TgY=;
        b=dys2mJxeL3HF5Qjx1OGqmQH9FOk1x/CDRw/ohtSYo08g/df/b1AybSRH4oe5Bi8MR2
         JGWYG/gHQ/0rtXJ0BiVAla+/BH9ttzm7ToP5LcG12+8yZaOkdb8JPRTUPwZYKnhfubwz
         bp9T71rQFtdUGaQqkmQid89wMR1XR7YgbktaFKKCoe0vhS5219orOXHbtHpUs8mJRjhm
         eAXcyO18wTMUdU/biXowfre61LTaVpQk3fLHU70DYcHHGLge/2bgAeS3zBe6KeDls3pP
         /7ErUNfQX8Ii68Qtwq5MGPGlC2tdnAI+g19s83sASuFjtCcxidsgzrgQJmb0Z3l1EqI8
         yzBg==
X-Forwarded-Encrypted: i=1; AL+hErEJubtQDy0WsE3nM1tAUV4JnF9mX1hLWryVZd6K0YajzdoJ60xyu+E5oKR5tsgA8QOobo/WWs1X7Nj1u7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwirUZG4E3bKAzXACvjAis6enbk9/kfwzk9Zsx/4k76L29wIhM
	2l5dq+ywauoDFLyHZtFW/qmZOv3z1LBPBhGUdiH+6J7qvD7m1QXC4dDE4a+PBIoV
X-Gm-Gg: AZFdTZensh8A/xwee4zEuR+h7Bd45bgmaBy9saTqsYOlJ/zXssRs/Vq1CK2X+Oe8Fq2
	RFg9O7H87bod8H3/DA2B3K371OgpFsnm5ZqlXxd1vYWl/AmtRVDIryGa2o8DN+RstbVE1SNGJTG
	e8YnBl4vr3MxfT8MaO5osQAgKkGFIMo0KxYVy4xfreTgs0czR/yvIcvEQBIc1UpAni4OlJeYQwq
	fG0DZU2WyniZqBYfa91S9l8GkIt60i/fEP142z6XYKm2UzUZPqCo1qGvEVHpKaYRcoCsuHbsvHi
	N7IjKZBR/5a6ZjnhURhnj7xajc8BrMUqs3HJBUl3+KFprEuU5/Jtm0edERzXJAHM1nVr/UFng1V
	pg/ln8Cguw82vVLeLk1/t/D2+KU0PKsVOfj1TZ/dEXpUihSuYhr0meExaNGB2CGoxdhvmZD58W3
	zFewh212avHmNp1sy8TSsh0G/WXM7jq4hI9pUSxE2wys9CHG3D5u5Y90eUgqxXXSWQV8JdDLShQ
	NGr5n7S02g/Y/f6iCi36WF/592gofbvL2K4W3V5r+iyyo06eZsf8g5yV6hq2oXWfldqcg2i2R9o
	x3f+uRvTAfIWc9I5yoodd9BzhfFTCxnkIus8ZnK8uPidYG8ikc5d60Lx47sEF19ZZIsTk35Vyhi
	yVohIU+io0ntDfMDLC5NvtA==
X-Received: by 2002:a05:6512:3b1e:b0:5c5:4010:1233 with SMTP id 2adb3069b0e04-5c540101372mr553320e87.64.1797331716364;
        Tue, 15 Dec 2026 02:48:36 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a07sm372237e87.28.2026.12.15.02.48.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 02:48:36 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Mark Brown <broonie@kernel.org>,
	Dave Martin <Dave.Martin@arm.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] arm64: probes: Reset BTYPE when simulating an instruction
Date: Tue, 15 Dec 2026 11:47:25 +0100
Message-ID: <20261215104727.74721-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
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

A simulated instruction leaves PSTATE.BTYPE unchanged. If it was
reached by an indirect branch and passes control to a guarded page at
an instruction that isn't a landing pad, the task gets SIGILL. For
example, a uprobe on an empty atexit() handler in a program built
without BTI kills it in exit() if libc is built with BTI.

Reset BTYPE where the simulate_*() handlers set the PC, as
arm64_skip_faulting_instruction() has done since commit 0537c4cd71e3
("arm64: BTI: Reset BTYPE when skipping emulated instructions").
kprobes shares the handlers, but has no known trigger: with
CONFIG_ARM64_BTI_KERNEL, every indirect branch target is a BTI or
PACIxSP, which kprobes steps.

Fixes: 8ef8f360cf30 ("arm64: Basic Branch Target Identification support")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20261214184053.7427-1-od.bjerke@gmail.com/
Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
Changes in v2 (v1 was the report, at the Link: above):
- Reset BTYPE in the handlers, not in arch_uprobe_skip_sstep(), so a
  failed GCS check leaves it (Sashiko).

Sashiko also asked [1] whether the BRK is taken instead of a Branch
Target exception. It is, as BRK is compatible with any BTYPE, so a
uprobe hides the exception whether the instruction is stepped (the XOL
slot isn't guarded) or simulated. Without this patch, the next
instruction raises it instead, also after legal branches.

[1] https://sashiko.dev/#/patchset/20261214184053.7427-1-od.bjerke@gmail.com?part=1

 arch/arm64/kernel/probes/simulate-insn.c | 29 ++++++++++++++++--------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/kernel/probes/simulate-insn.c b/arch/arm64/kernel/probes/simulate-insn.c
index 89fbeb32107e..8375c04d36e9 100644
--- a/arch/arm64/kernel/probes/simulate-insn.c
+++ b/arch/arm64/kernel/probes/simulate-insn.c
@@ -65,6 +65,17 @@ static inline int update_lr(struct pt_regs *regs, long addr)
 	return err;
 }
 
+/*
+ * Set the PC once the simulated instruction has completed, and reset
+ * PSTATE.BTYPE as executing it would have (BR and BLR would set it, which
+ * is not emulated).
+ */
+static inline void update_pc(struct pt_regs *regs, unsigned long pc)
+{
+	instruction_pointer_set(regs, pc);
+	regs->pstate &= ~PSR_BTYPE_MASK;
+}
+
 static bool __kprobes check_cbz(u32 opcode, struct pt_regs *regs)
 {
 	int xn = opcode & 0x1f;
@@ -115,7 +126,7 @@ simulate_adr_adrp(u32 opcode, long addr, struct pt_regs *regs)
 
 	set_x_reg(regs, xn, val);
 
-	instruction_pointer_set(regs, instruction_pointer(regs) + 4);
+	update_pc(regs, instruction_pointer(regs) + 4);
 }
 
 void __kprobes
@@ -127,7 +138,7 @@ simulate_b_bl(u32 opcode, long addr, struct pt_regs *regs)
 		if (update_lr(regs, addr + 4))
 			return;
 
-	instruction_pointer_set(regs, addr + disp);
+	update_pc(regs, addr + disp);
 }
 
 void __kprobes
@@ -138,7 +149,7 @@ simulate_b_cond(u32 opcode, long addr, struct pt_regs *regs)
 	if (aarch32_opcode_cond_checks[opcode & 0xf](regs->pstate & 0xffffffff))
 		disp = bcond_displacement(opcode);
 
-	instruction_pointer_set(regs, addr + disp);
+	update_pc(regs, addr + disp);
 }
 
 void __kprobes
@@ -151,7 +162,7 @@ simulate_br_blr(u32 opcode, long addr, struct pt_regs *regs)
 		if (update_lr(regs, addr + 4))
 			return;
 
-	instruction_pointer_set(regs, b_target);
+	update_pc(regs, b_target);
 }
 
 void __kprobes
@@ -169,7 +180,7 @@ simulate_ret(u32 opcode, long addr, struct pt_regs *regs)
 			return;
 		}
 	}
-	instruction_pointer_set(regs, r_target);
+	update_pc(regs, r_target);
 }
 
 void __kprobes
@@ -184,7 +195,7 @@ simulate_cbz_cbnz(u32 opcode, long addr, struct pt_regs *regs)
 		if (check_cbz(opcode, regs))
 			disp = cbz_displacement(opcode);
 	}
-	instruction_pointer_set(regs, addr + disp);
+	update_pc(regs, addr + disp);
 }
 
 void __kprobes
@@ -199,7 +210,7 @@ simulate_tbz_tbnz(u32 opcode, long addr, struct pt_regs *regs)
 		if (check_tbz(opcode, regs))
 			disp = tbz_displacement(opcode);
 	}
-	instruction_pointer_set(regs, addr + disp);
+	update_pc(regs, addr + disp);
 }
 
 void __kprobes
@@ -215,7 +226,7 @@ simulate_ldr_literal(u32 opcode, long addr, struct pt_regs *regs)
 	else			/* w0-w30 */
 		set_w_reg(regs, xn, READ_ONCE(*(u32 *)load_addr));
 
-	instruction_pointer_set(regs, instruction_pointer(regs) + 4);
+	update_pc(regs, instruction_pointer(regs) + 4);
 }
 
 void __kprobes
@@ -228,7 +239,7 @@ simulate_ldrsw_literal(u32 opcode, long addr, struct pt_regs *regs)
 
 	set_x_reg(regs, xn, READ_ONCE(*(s32 *)load_addr));
 
-	instruction_pointer_set(regs, instruction_pointer(regs) + 4);
+	update_pc(regs, instruction_pointer(regs) + 4);
 }
 
 void __kprobes
