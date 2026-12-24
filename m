Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099730;
	b=gQ+AHaOQLZhcqkkv5VmyebPfoasYHenoexix3ULi6vt6fdWZ8FBjJIQV0opykVSJPnpw
	 Iral99lcDC3VUDbvAjL1saFHEVzDi0UGTbtG2kcl/ykRuUU5SBSEdT231vseenzleLM9k
	 nRLhNETVm/mraUmgOjq3zyq7RGK/3fsoKXZ6YXwmmrYq46pSncX60LLPF4or9R0PBjjr/
	 jM/DqxFdhn3x5L7Q8mXXwdIYkgPCD4zsDbmP8I4GaqYWGdqJdbIPYbU3T0hTmhpidPvXC
	 0HUHDOz7+Kg3kX7e746EylDCYitm1e/vGFQKvhn7yxCGrVMf1SYueO53G2IIv71O8dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099730;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=gEAz6siPLNvnQ+2PO9XkqLf0bYBRWwS7E2aXmrj6dbE=;
	b=dCpKwvwETxiu/l9z+qXSymQg6D6JVieq6QkrFqxlIASHxMRliO3yNcD9OPXKjsgPjVFK
	 SeuE2vaAWpRsOjg4hBzv0zi1oatWyGdkHgAPiklCIQ2MCnrRIFWxJh0JJ03Sfh/p5+FxA
	 rv0WfKrwUR6Td/YjG4AuarpMwrI+5p8744BdCuBfFBU+eovA/q9IfTpsAxKUUN6zDY498
	 f+LUg7oMoJ8rcuRGhguR16xYvxYoHec6DcMpEoztw/thsq+b2fwCLVjvm49TP1VGu4zbR
	 bxExX1ydf6SH6y+xf6InOQ5IoQkzRe/VAZpY7zCsEp9qtur+WnMciamcq/ad3+U3d0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB1B606A321;
	Thu, 24 Dec 2026 08:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB1B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowACnMV0O0yxrEPXGAA--.18067S3;
	Thu, 24 Dec 2026 16:08:46 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Jianbo Liu <jianbol@nvidia.com>
Cc: Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leonro@nvidia.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net v2] net/mlx5e: use test_bit_acquire() in __flow_flag_test()
Date: Thu, 24 Dec 2026 16:08:46 +0800
Message-ID: <179809972648.2481829.980539892306125674@otcaix.iscas.ac.cn>
In-Reply-To: <aa5f9a49-fd31-4c88-8b6c-43d50434a006@nvidia.com>
References: <179782992658.3852368.2380872140482444780@otcaix.iscas.ac.cn>
 <98adbad1-192e-44b8-a515-b7d09848746e@nvidia.com>
 <179790806010.1290947.12869728784890870934@otcaix.iscas.ac.cn>
 <aa5f9a49-fd31-4c88-8b6c-43d50434a006@nvidia.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:rQCowACnMV0O0yxrEPXGAA--.18067S3
X-Coremail-Antispam: 1UD129KBjvdXoW7Xw15Jr4xCr45Kw1ruFy7Awb_yoWfXrgEga
	1kAr15Gw1UZFZ2k3yYkr12vrW2g3yUZryIqrW8XryIvrn5Zr9xGa4kKF97Aw1rtw4Yqrs7
	KwnFqF4kArna9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbH8YjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r18M28IrcIa0xkI8VCY1x0267AKxVWUXVWUCwA2ocxC64kIII0Yj41l84x0c7CE
	w4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6x
	kF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEnc
	xIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E
	87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2
	AFwI0_JF0_Jw1lc2xSY4AK67AK6r43MxAIw28IcxkI7VAKI48JMxAqzxv26xkF7I0En4kS
	14v26r126r1DMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2
	IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI
	42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42
	IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280
	aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8Mmh5UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Hi Jianbo,

Thank you for the correction. You are right that arm64, riscv, and
powerpc all inherit asm-generic's __smp_mb__after_atomic() -> __smp_mb(),
so __flow_flag_test() already emits a full barrier on those architectures
(e.g. ldr + dmb ish on arm64 SMP). Describing it as a missing hardware
barrier in the v2 commit message was inaccurate; switching to
test_bit_acquire() is an API/barrier cleanup (using ldar on arm64 rather
than ldr + dmb ish) rather than a missing-barrier bug fix.

The candidate was found by static analysis of non-RMW bit tests paired
with smp_mb__after_atomic() followed by manual code review. For v2 I
compiled en_tc.o and en/tc_ct.o for arm64.

I will hold off on reposting until I have a clean v3 with the corrected
commit message, full get_maintainer.pl recipients, and broader build
coverage.

pw-bot: cr

Regards,
Yang Wang

