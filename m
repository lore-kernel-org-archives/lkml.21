Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318384;
	b=3F1YtVI36T9Du4NBiO2QakhaUMSevfKprOczZCTcuU831pwFwXEAndE5Yy4+QRfDHpsL
	 Glvv3tybFYPPzO4UxUdBBVT609YOxD0wklgRuvJvOwFqmXIj8nypWBxCCzRmg4tSgWleg
	 Sc2VpbQ4ki2MnITy24Sim2M+NbJDMTrnBmPaZ7vo/Jyt/C5SXPyYdrL/pD7dRgh8Wglvc
	 btQbj+kvDZTggnYpwa4XPSV3JZ9q8J8QjhaSzFjlYF0pwzqhUr0J+gCeunP7rS0Hfp+Yj
	 0j2tLl0y00n7Hnn7Do59perXvJxpkPHvvjzFDtVw6UOD/XcCnsHOVRBxQWD/U5RGstg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318384;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=gVNbjzgfDMwjqULavpvoCSzXUgz90BuEfIfAr/5i1G0=;
	b=FBMp19TNN5iHEabu7tGt7oa8I0AGIWvodXJmAg0UOuRtMiLAlhjDuWBKFVvAOGr7alOY
	 m3HPsFsRfApYoKfYIxWoJ4ZRQYoS5fG7jwqgQOIfJQ7FkDE2b+Ice87Qa18CGLll4vf1B
	 EJv177gI2ASI0aIMSQ5EmnZQSR+TQff2KZZ2+ycGxuouFZ0/rAUhcO5BrClThVVDxlDO1
	 6SHQRyD6L11I/DJT6zF5sA5ZWgnQC9Hlg12N0aWq08P7voU96CtmK6Q+yj1ZC7lGb7Szz
	 Ib6cotnM8YCFPH+KYmSOYy/4pN0fjMTLMZVRSAKkVhTIBzOgIQx3C4NxJccfkLfwrAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E578F606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E578F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8DxytHo5iBr5KQoAA--.46150S3;
	Tue, 15 Dec 2026 15:06:16 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxg8zg5iBr0yA9AA--.26215S3;
	Tue, 15 Dec 2026 15:06:11 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: George Guo <guodongtai@kylinos.cn>,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/2] LoongArch: ptrace: Fix breakpoint slot reusing between step and hbp
Date: Tue, 15 Dec 2026 15:06:06 +0800
Message-ID: <20261215070607.28522-2-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20261215070607.28522-1-yangtiezhu@loongson.cn>
References: <20261215070607.28522-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJDxg8zg5iBr0yA9AA--.26215S3
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7ury7Aw45Ar4xXr15ury7twc_yoW8tF48pr
	W2kw1DKr4kJr4xKanxZa1UAa47A392grW3GanIy3yFk390qFn5uFy7G3s0qF4fG34kWa4I
	9rn5Z3yYvFyUXagCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUU90b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1ln4kS14v26r1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12
	xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r12
	6r1DMcIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64
	vIr41l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_
	Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVj
	vjDU0xZFpf9x07j5xhLUUUUU=

On LoongArch, ptrace single-step and user hardware breakpoint slot 0
share the same perf_event slot (thread->hbp_break[0]).

If a debugger single-steps first, set_single_step() creates the event
with ptrace_triggered() as its overflow handler and sets the address
mask to TASK_SIZE - 1.

When the debugger subsequently sets a hardware breakpoint in slot 0
via PTRACE_SETREGSET (NT_LOONGARCH_HW_BREAK), the existing event is
reused without updating overflow_handler to ptrace_hbptriggered() or
resetting the mask. As a result, hitting the breakpoint later will
not deliver SIGTRAP with TRAP_HWBKPT, and the address match range is
broken. Reset overflow_handler to ptrace_hbptriggered() and clear the
address mask to 0 when reusing the slot for a hardware breakpoint.

When switching back from a hardware breakpoint to single-step, only
restore overflow_handler to ptrace_triggered() in set_single_step()
(the address mask is already set to TASK_SIZE - 1 after calling
modify_user_hw_breakpoint()).

Cc: stable@vger.kernel.org
Fixes: 424421a7f34c ("LoongArch: ptrace: Add hardware single step support")
Suggested-by: George Guo <guodongtai@kylinos.cn>
Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 arch/loongarch/kernel/ptrace.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/loongarch/kernel/ptrace.c b/arch/loongarch/kernel/ptrace.c
index be38430f7e28..4970fa04395e 100644
--- a/arch/loongarch/kernel/ptrace.c
+++ b/arch/loongarch/kernel/ptrace.c
@@ -533,8 +533,14 @@ static struct perf_event *ptrace_hbp_get_initialised_bp(unsigned int note_type,
 {
 	struct perf_event *bp = ptrace_hbp_get_event(note_type, tsk, idx);
 
-	if (!bp)
+	if (!bp) {
 		bp = ptrace_hbp_create(note_type, tsk, idx);
+	} else {
+		if (!IS_ERR(bp) && bp->overflow_handler != ptrace_hbptriggered) {
+			bp->overflow_handler = ptrace_hbptriggered;
+			counter_arch_bp(bp)->mask = 0;
+		}
+	}
 
 	return bp;
 }
@@ -1061,6 +1067,7 @@ static int set_single_step(struct task_struct *tsk, unsigned long addr)
 	} else {
 		int err;
 
+		bp->overflow_handler = ptrace_triggered;
 		attr = bp->attr;
 		attr.bp_addr = addr;
 
-- 
2.42.0

