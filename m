Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612652;
	b=oSV/Hn09do38XCKLrM5xZxL8t6GbLVzrYvr4LxBHbrT0CDZGodxB5xhY3jmhOn3A+Aj0
	 MN9S75QeUCNvDyZ+pPiR3xQcBUSznV4n48/rapQN3JOjIBmNyjxYPXXrw6sSuSiTfKGRM
	 QCYj1AXsObQT+TkAykGcvdZ7NbXmmaIQepdOD3z9O4GbZE1Qm8LhW/tRKYK61PLL71kjr
	 LhE8lcmKRkbVn9ftgv17T2u2Lm89jChzSzYf2bJ3D/ETWS+8ylHRagbXUs8SWzArVA9uE
	 ia9tuj8znvlGOu6iZjhyFa5B1S7CXKuupoUtEjSR86VaXk7ekmO8zRjzJ8HwEAVqYvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612652;
	h=DMARC-Filter:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=G1HJooQg5D/HfV8/JH+EMJe1iIQ+H4O79fNlZgXsL1k=;
	b=mXHLWVOiev4IgxZjQnx5CElLeEByGvvUElnpPsq1L9vXPyvTgpVUKw6QdczMi8n5xGPT
	 yaW9/qPB88barfF6iX0uLi3Yri7ykcJxo+UUEK14wO2Wx5ps+50ShhlqbY/DDZxB6GLl0
	 86HBypIH9VXrg+I9WmSpuJbHFGMPMQ7pM0P5tZweCyYpDLRy/bR6Of2deleq5sJ4KqQ9J
	 k6efnMFZVyDu481pKtdW2jyOa0dTwNC4Om3IlvvJga6y+92Tt09KpwsC5YAD9jxvP45BN
	 F7URVnIe8F7800jAPzuqzb3bu6IYcxm0/KXB7wgovooSwSHhoIAuLHJogAUHPVPzArQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4044F606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4044F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8Ax29GgpjRrH3YtAA--.16144S3;
	Wed, 30 Dec 2026 14:37:20 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAxILOdpjRrf6sAAA--.3778S6;
	Wed, 30 Dec 2026 14:37:20 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 4/7] selftests/bpf: Enable UHMUL and SHMUL tests for LoongArch
Date: Wed, 30 Dec 2026 14:37:12 +0800
Message-ID: <20261230063715.13495-5-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20261230063715.13495-1-yangtiezhu@loongson.cn>
References: <20261230063715.13495-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJAxILOdpjRrf6sAAA--.3778S6
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxJr48CFWxKFW7uFyUJrykXrc_yoW8KrWfpa
	1kuasxt3yrAw17uF1rCF4UWFy5WFn7urWjvw48trWrJ3WUJr9Fqrs7KF15Gr90gFWF9wsY
	vF1I9345Z3y8AwcCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkYb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE
	14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
	0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8QJ57UUUUU==

As the LoongArch JIT supports the UHMUL and SHMUL instructions,
enable the corresponding BPF selftests in verifier_hmul.c and
verifier_hmul_arena.c for LoongArch.

Before:
  $ sudo ./test_progs -t verifier_hmul | tail -1
  Summary: 2/0 PASSED, 3 SKIPPED, 0/0 FAILED

After:
  $ sudo ./test_progs -t verifier_hmul | tail -1
  Summary: 2/20 PASSED, 0 SKIPPED, 0/0 FAILED

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 tools/testing/selftests/bpf/progs/verifier_hmul.c       | 3 ++-
 tools/testing/selftests/bpf/progs/verifier_hmul_arena.c | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/bpf/progs/verifier_hmul.c b/tools/testing/selftests/bpf/progs/verifier_hmul.c
index acd92355c636..47f70467240d 100644
--- a/tools/testing/selftests/bpf/progs/verifier_hmul.c
+++ b/tools/testing/selftests/bpf/progs/verifier_hmul.c
@@ -25,7 +25,8 @@
  */
 
 #if defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64) || \
-	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64)
+	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
+	defined(__TARGET_ARCH_loongarch)
 
 /*
  * BPF_PROG_TEST_RUN reports a 32-bit retval. Fold both halves of
diff --git a/tools/testing/selftests/bpf/progs/verifier_hmul_arena.c b/tools/testing/selftests/bpf/progs/verifier_hmul_arena.c
index b4bcfb6b9646..47ba2437a5c9 100644
--- a/tools/testing/selftests/bpf/progs/verifier_hmul_arena.c
+++ b/tools/testing/selftests/bpf/progs/verifier_hmul_arena.c
@@ -20,7 +20,7 @@ struct {
 SEC("syscall")
 __description("UHMUL64 with arena pointer dst")
 __failure __msg("UHMUL/SHMUL with arena pointers are not supported")
-__arch_x86_64 __arch_arm64 __arch_riscv64
+__arch_x86_64 __arch_arm64 __arch_riscv64 __arch_loongarch
 __load_if_JITed()
 __naked void uhmul64_arena_ptr(void)
 {
@@ -39,7 +39,7 @@ __naked void uhmul64_arena_ptr(void)
 SEC("syscall")
 __description("SHMUL64 with arena pointer src")
 __failure __msg("UHMUL/SHMUL with arena pointers are not supported")
-__arch_x86_64 __arch_arm64 __arch_riscv64
+__arch_x86_64 __arch_arm64 __arch_riscv64 __arch_loongarch
 __load_if_JITed()
 __naked void shmul64_arena_ptr(void)
 {
-- 
2.42.0

