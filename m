Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821576;
	b=ja72EB0lu8cx7t/7S7UH4P1hO7L8N259zOuyEccXLQk4Z2Xl7X95+q5kCYFqvJEMdrBh
	 XPXjEfG6ynGAr/Fa8dGF/XxAuqXMk4MEqbeux7qjeiSSWQyCfgvzaMJrXBv4EJQ7d2dPc
	 GqAX8d3Uwj7bhU2/Tw/FEySKcgjmmRjM0S2AGWXFAi4XCvYKgZlmBTHivUi+viVgk6eDp
	 ohKv4b1QxvAhtUh98H8JyZblDqzQvkxT/hdsTTlK+woAL1ZHi2fHPa9JrEteO9hdasPTJ
	 ilBauz1Ye9t76G/OLpMt3yvsjvTNfq/tBEWF19ErYfVqbqMfYJ2muSAuGmdZmI+5IEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821576;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=fNV3SGixg8tUmLFrTd/q2JW7asv3tcODZlkpLAOdiB8=;
	b=NuYhq16wcTwMwKAGx/tQMaDeB7wlaOkqJIJfrkq72N12RpayZlUFJtPzmlbt+MxvS5aE
	 dirC1FpczQHVwEjmlandpuzsaH2M2Tm78zcQYSXsR+ln7bEkz92SR1h/cRag85/zw9Uct
	 uos9iP5Z3+Ui1GqJkUF3+IznfpdCcjAJHF5E8oBo9PpUvIjMndMGQBcd8ZiL7mcFuISS2
	 dvWjSx7gZw2so/Eqs0w6fXYA2r3nwZ2Q1SkfDMrukoscOC659oHbFa/YLM1j27h96Rzi/
	 /8RPVsWYFSet78eM3aaK1pGokU1eHVlnl5R8ugW6Na8pJ8SE5V+rm851pqovVH2JLiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B277B606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B277B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8AxntI+UhlrtxMnAA--.42824S3;
	Wed, 09 Dec 2026 21:06:06 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxBc09UhlrhjU7AA--.21947S2;
	Wed, 09 Dec 2026 21:06:06 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC 0/7] LoongArch: Add Kernel Control Flow Integrity (kCFI) support
Date: Wed,  9 Dec 2026 21:05:58 +0800
Message-ID: <20261209130605.22237-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJDxBc09UhlrhjU7AA--.21947S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7WFyfXrW7tF17Kr4DAw4rXrc_yoW8Gry3pr
	nrursxGr48Crn3Awnxt34Dur15Jr1xGr1ag3WayryrCry2qF15Xrn5GryDXFyUK3yrJrW0
	qFn5Gw15KF4UJagCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkFb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv
	67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6x
	kF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jUsqXUUUUU=

This series is based on 7.4-rc6, compile and boot tested only
on Loongson-3C6000 with Clang 22, need to do more testing.

Tiezhu Yang (7):
  LoongArch: Make syscall table const
  LoongArch: Implement syscall wrappers
  objtool/LoongArch: Fix build error under CONFIG_CFI
  LoongArch: Add types to indirectly called assembly functions
  LoongArch: Add Kernel Control Flow Integrity error handling
  LoongArch: BPF: Add Kernel Control Flow Integrity support
  LoongArch: Select ARCH_SUPPORTS_CFI to allow CFI support

 arch/loongarch/Kconfig                       |  3 +
 arch/loongarch/include/asm/cfi.h             | 19 +++++
 arch/loongarch/include/asm/linkage.h         |  4 +
 arch/loongarch/include/asm/syscall.h         |  2 +-
 arch/loongarch/include/asm/syscall_wrapper.h | 81 +++++++++++++++++++
 arch/loongarch/kernel/Makefile               |  1 +
 arch/loongarch/kernel/cfi.c                  | 85 ++++++++++++++++++++
 arch/loongarch/kernel/mcount_dyn.S           |  7 +-
 arch/loongarch/kernel/syscall.c              | 26 ++++--
 arch/loongarch/kernel/traps.c                |  8 ++
 arch/loongarch/net/bpf_jit.c                 | 25 +++++-
 tools/objtool/arch/loongarch/decode.c        |  6 ++
 12 files changed, 254 insertions(+), 13 deletions(-)
 create mode 100644 arch/loongarch/include/asm/cfi.h
 create mode 100644 arch/loongarch/include/asm/syscall_wrapper.h
 create mode 100644 arch/loongarch/kernel/cfi.c

-- 
2.42.0

