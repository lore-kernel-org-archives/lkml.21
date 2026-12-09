Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821698;
	b=UEQXuuAM8dMTwJhFWdzRVV+auQHQkgwOhnxOS1zkU0AjO6XyXW6NxLFt1voHzFVJkwIK
	 0E/x/yzsletQXSdU27hziKIyzoS/A9UFm8yFdf9J9wjTigDalMX3/bUD07T+P8AEW/Iqh
	 i+Bbz/eWYJjxeH5o4VFZyvx9pzI7Vw+PiCN7k50yjm5JwjpELnb6KNZQ00Uhd2lS23JWP
	 YvwmTWjlVJVHxGg5jQuI8WjIDioiUVlmr/t9kNuNhAeaUwFfo1NQcrsgBYPCCamEyBkTJ
	 Ly1YYWV8T/kLGexKHf6dlYio1PrdutW+AB/gz5jpXlNMlH18Hb6cvyGeqiaOFikXFNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821698;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=hcR/2UxjlR4LTYtZAmp1OCR9Oqs2CT6QedsNAY9/hGM=;
	b=ne6SohF8/kAAFxPxSynPKKsXf3TlV5xBpqVbJhsfoho4AiIOmnZ/DouxA2rUI1/BwP8J
	 Fb2KFEZr7KvQzlN5FiWhUJGY4gVBw140MuwLb1FZIhpG1qE+Bn6//Fy2SWDDxO4m29vOK
	 jOZ59Udc/6iFa7NrG4mlhl62mcs8fIqjZi+T4Su/2iTGaptCTVc9J9bYV4daYXEkX1w4C
	 e/hM03UMELBBb74hRsS+rvHEwFUF6fP7FxxNeyvC+GIb0IBhwU6ocOzrz7r8ff1C+U8Yy
	 0K0PfHxOvIB5ovPW7MJqvJMRw5BmIxWRBRbUyH00WgnbZzIpq2Abvoovi8nRrpH4cnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FA62606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8DxjdJBUhlrzBMnAA--.2448S3;
	Wed, 09 Dec 2026 21:06:09 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxBc09UhlrhjU7AA--.21947S9;
	Wed, 09 Dec 2026 21:06:09 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC 7/7] LoongArch: Select ARCH_SUPPORTS_CFI to allow CFI support
Date: Wed,  9 Dec 2026 21:06:05 +0800
Message-ID: <20261209130605.22237-8-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20261209130605.22237-1-yangtiezhu@loongson.cn>
References: <20261209130605.22237-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJDxBc09UhlrhjU7AA--.21947S9
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj9xXoWrtw4kXF17CF43tFWktr43urX_yoW3ZrX_Ja
	y3J3W8Wrn3Jayxu39agFZ5ur15Aa1UWFy3GFyIvr4fZa13X3W3J3yDJ3Z8ZF1ag34UuFZ3
	Z3yIyr90kw1FgosvyTuYvTs0mTUanT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUj1kv1TuYvT
	s0mT0YCTnIWjqI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUI
	cSsGvfJTRUUUb28YFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20x
	vaj40_Wr0E3s1l1IIY67AEw4v_JF0_JFyl8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	W8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE
	14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
	0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVW5JVW7JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07j5l1kUUUUU=

Now that objtool, indirectly called assembly functions, CFI trap
handling, and the BPF JIT compiler all support kCFI on LoongArch,
select ARCH_SUPPORTS_CFI to allow CONFIG_CFI to be enabled.

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 arch/loongarch/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/loongarch/Kconfig b/arch/loongarch/Kconfig
index ed25f74fd136..e84f37dc9f32 100644
--- a/arch/loongarch/Kconfig
+++ b/arch/loongarch/Kconfig
@@ -64,6 +64,7 @@ config LOONGARCH
 	select ARCH_STACKWALK
 	select ARCH_SUPPORTS_ACPI
 	select ARCH_SUPPORTS_ATOMIC_RMW
+	select ARCH_SUPPORTS_CFI
 	select ARCH_SUPPORTS_HUGETLBFS if 64BIT
 	select ARCH_SUPPORTS_INT128 if CC_HAS_INT128
 	select ARCH_SUPPORTS_LTO_CLANG
-- 
2.42.0

