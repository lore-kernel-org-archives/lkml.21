Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612652;
	b=PA0pEXqbCRzIBoI/DkcKZ1umrMEaz26vKDpAVzWfXuuRjP0i3lO21bAXOepB/SMebWPo
	 WJmDB+p4uJ/8dsXjgHeBVaIHbyeKSTqOA9bukzFqGeY5Y+rvUPqOupM5KZ6LjWDt6KG18
	 W+UQRDukNC4YDo7JHEY8WGH1hktY1n6ExizobQZCr0PXviAnEbH3tTvrfAp/Urq3G0Ql7
	 w72vtgwKXhGblyCmFJl2IYWURB+xvA4oYxXjjz68fOq1vWWbcOl0c8QIK665jZwblpO7F
	 1nP8gPk7axA0LYcYGrEgJVDt8iJwFt1xJk+kjnMVMYg1vtGnyfRtVI3vUDPCL1VPj4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612652;
	h=DMARC-Filter:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=L79hPUFJB34OIu9PfrYVx9e9GfnBfNQqp/90gE+RRBs=;
	b=I14PmSV7lrbm//iKch5qrP6DjFXLP4Avyqcunjwr1cUHGTB42AMOcc5CgWZs/VpZUQFT
	 FdV36KGqwG9HkJYh/imTptxWw3r2UQjOPQLQZEcUASGLvkCku6ZFPM6Fbf91paMsHgpxP
	 WlFKJ1Bp9IqmnPbjpx4FNNaqGuDPAa/r+l0PjvxnU/1aLs3KWE7Cb5p0IiU45/Ii7qELS
	 AH8WgRwfy6F/6YSY7VwpTyZ68EbfCcq8G8TZyDO9IdTQKjnMqJZggHHmr+0EmjrGit2y9
	 lJ1m8KQk4ftc1Can/bZ9e/pKZULMVVr7enSzNuHc8xG7NE9nyQllbORYj7lPCcn+hnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 420C7606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 420C7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8BxLNKepjRrF3YtAA--.55940S3;
	Wed, 30 Dec 2026 14:37:19 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAxILOdpjRrf6sAAA--.3778S2;
	Wed, 30 Dec 2026 14:37:18 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/7] LoongArch: BPF: Add support for HMUL and stack arguments
Date: Wed, 30 Dec 2026 14:37:08 +0800
Message-ID: <20261230063715.13495-1-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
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
X-CM-TRANSID:qMiowJAxILOdpjRrf6sAAA--.3778S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7Zr45Jr43uw4kCF4rAw1xtFc_yoW8Zryrpa
	4kZF9IqFn7CF42v3W7AFWUuryUtFnY9a4Ykr4rArWjkF1UJry5XF4xKFsxXwn8J3yxurnY
	v3WI93sxJa18X3cCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkYb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2jsIE
	14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
	0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU1QVy3UUUUU==

This series is based on the latest torvalds/linux.git tree.

Since the merge window is currently open, these patches are sent
as an RFC to gather early feedback.

I will do more testing and send formal patches after the merge
window.

Tiezhu Yang (7):
  LoongArch: BPF: Unify sign_extend() and emit_abi_ext()
  LoongArch: BPF: Optimize signed word loads with ldptr.w
  LoongArch: BPF: Add support for UHMUL and SHMUL
  selftests/bpf: Enable UHMUL and SHMUL tests for LoongArch
  LoongArch: BPF: Remap BPF_REG_0 and REG_TCC
  LoongArch: BPF: Add support for stack arguments
  selftests/bpf: Enable stack argument tests for LoongArch

 arch/loongarch/include/asm/inst.h             |   2 +
 arch/loongarch/net/bpf_jit.c                  | 157 +++++++++++++++---
 arch/loongarch/net/bpf_jit.h                  |  27 +--
 arch/loongarch/net/bpf_timed_may_goto.S       |   6 +-
 .../selftests/bpf/progs/aggregate_arg_kfunc.c |   2 +-
 .../bpf/progs/btf__stack_arg_precision.c      |   3 +-
 .../bpf/progs/btf__verifier_stack_arg_order.c |   3 +-
 .../plain_c_tracing_stack_arg_tailcall_tgt.c  |   2 +-
 .../bpf/progs/plain_c_xdp_lb_bench.c          |   3 +-
 tools/testing/selftests/bpf/progs/stack_arg.c |   3 +-
 .../selftests/bpf/progs/stack_arg_kfunc.c     |   3 +-
 .../selftests/bpf/progs/stack_arg_precision.c |   3 +-
 .../bpf/progs/tracing_struct_int128_tgt.c     |   6 +-
 .../bpf/progs/verifier_aggregate_arg.c        |   2 +-
 .../selftests/bpf/progs/verifier_hmul.c       |   3 +-
 .../selftests/bpf/progs/verifier_hmul_arena.c |   4 +-
 .../selftests/bpf/progs/verifier_jit_inline.c |   4 +-
 .../bpf/progs/verifier_kfunc_uninit_multi.c   |   2 +-
 .../selftests/bpf/progs/verifier_ldsx.c       |   6 +-
 .../selftests/bpf/progs/verifier_passes.c     |   2 +-
 .../selftests/bpf/progs/verifier_stack_arg.c  |   3 +-
 .../bpf/progs/verifier_stack_arg_order.c      |   3 +-
 .../selftests/bpf/progs/verifier_tailcall.c   |   3 +-
 23 files changed, 180 insertions(+), 72 deletions(-)

-- 
2.42.0

