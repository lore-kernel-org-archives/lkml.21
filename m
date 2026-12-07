Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638898;
	b=y8tT6DlPZhWbTvo2Hw5T+Nc3NyOTFdQFghPDY3sfkfCr9YktIZnyfWGTZn66TyhAO1fF
	 VAf1HHhWqrcI1LkLUl0VIhjF2l5W3wkTOVwn1EU18UEwdY3pEMKsuuU9XlUNarmBBpYUR
	 AhCLq9k6rX+n9E2l1n7a5AapLMJRGnb7WgOnI4XvrgL8mHGfN7FIQo1KD72wTJ0BoXXh1
	 f0zPLLUwYOSGG/lpWgbQLmwwi32gzSSCM/qMvkrfR9ZgdMheKvpXTn+eFGVF/x3r9R4d5
	 N8VUmSYeWGP7HLMjHD6G4xDQ/K+tF/kpcguRQzx3UMN4Mmt4DNmtSNWAI9U2RCE6oFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638898;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=vz3ki7YrVvHW6al0Vwn0xxXsEB3lJyJa8KnwRMBMjxw=;
	b=iDB4VwjFsCmXIGTn+ZwHPQFHiVJ2TmnaY26qpJtIFR5NXZNb59Pbl54udXmgXrGwcQVg
	 uB+PLAWRV7BBorgqhJQt4AarPaH2FfR7lS/TEXu6TVXrb9pKInT86/6gV/d7EWqH/t/lT
	 iCnygDAnsxEYYnRRYzZa5+ZnIice0HwDOzOWG9jWC73my96Wj9noujDdvneO3h0X/NQdZ
	 gXNFvyHsXl96DRHU0C3gtQ/E2+7Aqlp6sRT3PEe7DhOMXx8LEaXckOh2hoWydjp/CDU0l
	 E2WeT5+W3dx80m/VUCQWgSPy7uzY2kAnQqP84EDvaq9V8QT6MJx5UhXZvqEQs198KTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF55D606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF55D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8BxNrWtiBZrRWImAA--.13491S3;
	Mon, 07 Dec 2026 18:21:33 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJCxPs+piBZrrjQ6AA--.47941S2;
	Mon, 07 Dec 2026 18:21:30 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: Xi Ruoyao <xry111@xry111.site>,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1] LoongArch: Make ARCH_STRICT_ALIGN configurable without EXPERT
Date: Mon,  7 Dec 2026 18:21:28 +0800
Message-ID: <20261207102129.29681-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJCxPs+piBZrrjQ6AA--.47941S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7ZFyftrWUAF4fKFy7Zr4kXwc_yoW8Cr4kpr
	4fCrWqkrWYgr1rGayDu3s3WFWavrn3GrWxuFWjy34UurZ8Z347ZrsrWr9rWFZrWw4kJFy0
	qr93K3Wjv3W8JacCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkFb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv
	67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6x
	kF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jUsqXUUUUU=

Currently, the prompt of CONFIG_ARCH_STRICT_ALIGN depends on
CONFIG_EXPERT, which implies that ARCH_STRICT_ALIGN is only
for expert users.

However, most modern mainstream Loongson processors natively
support unaligned memory accesses in hardware, making this
strict alignment requirement unnecessary on these platforms.

Removing the CONFIG_EXPERT condition makes ARCH_STRICT_ALIGN
a regular configurable option, which will always be visible
when running "make menuconfig" even if CONFIG_EXPERT is not
set, allowing normal users to disable it for smaller kernel
size and better performance.

For example, disabling CONFIG_ARCH_STRICT_ALIGN with 64-bit
defconfig reduces the vmlinux text size by ~583 KB (-2.35%)
and total size by ~602 KB (-1.17%):

  $ size -G vmlinux.before vmlinux.after
        text       data        bss      total filename
    25396168   25552384    1788916   52737468 vmlinux.before
    24799352   25542121    1779700   52121173 vmlinux.after

Suggested-by: Xi Ruoyao <xry111@xry111.site>
Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
Previous RFC discussion:
https://lore.kernel.org/loongarch/20261205100121.3605-1-yangtiezhu@loongson.cn/

 arch/loongarch/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/loongarch/Kconfig b/arch/loongarch/Kconfig
index b5ed4881d3c0..0ef660594022 100644
--- a/arch/loongarch/Kconfig
+++ b/arch/loongarch/Kconfig
@@ -603,7 +603,7 @@ config ARCH_WRITECOMBINE
 	  You can override this setting via writecombine=on/off boot parameter.
 
 config ARCH_STRICT_ALIGN
-	bool "Enable -mstrict-align to prevent unaligned accesses" if EXPERT
+	bool "Enable -mstrict-align to prevent unaligned accesses"
 	default y
 	help
 	  Not all LoongArch cores support h/w unaligned access, we can use
-- 
2.42.0

