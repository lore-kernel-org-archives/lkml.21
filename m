Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291882;
	b=I8JegIzptGDzpoc1JXTD+ttTCznxTnIjRMDSNMCEtQV0BiFC9Jm5J0cCCdfZBb3WOean
	 ofmGdrx3QxeYNz4rEFdvFSJ+SDWH9neZVOPU5QTm354tz96vs6ocoul074fV2+BYxvFoZ
	 hH8dyoR82n7gQH/3u1mr/116ARTbxTJ+uz98zIqKUSCh7DXetB0usyKVKIbvA7ZT2jths
	 ag0Tla9Ocb11ueu29tkJ/YfeQ0raHw7pstLT9d+8fWBm8WdWftBuKsqQBg+6Qx5ydZIcD
	 8TVjxhC9t3oyWyHleQmq4MPKAyZgk+MuOIOoFCrve+j3W+BEhRLa3NBMQ36GNPM5LHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291882;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:Cc:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=SbH6CFCXPz2dfBq5VsK6nItdaI4UsgqxcuA4nUSA/eg=;
	b=eOlmp5YAMEK7R83IWg/9H+HkdMwM0A0i+ZzV3doLA4qqGlQogYHFq4SjdHUWMuCw9aUA
	 Nv/HBqFTJIdgzaVLtOMhqjRL+6jNOzgiM0AO6CA2CuThuhvfO+1gwSjYj98PuiXokDC35
	 KWYbie+UTAPgRchyObp6ztlb7mVo31/aGgUc2rsDKeGUi5mtxt1M9c7NPqWXoUIzdaflK
	 z+F0AsgCfTRE4DIznSrRr6ucJbBG67BoXlYIUjY/K9oBzwbFayObKGuO+fmJd+xjk1DR5
	 e6O2xkrzNHin9ePwOUsZeGr10KZWQ4HIvUPxSThqwam3Ts5BfnpMWTM4mG2Bl0Qi5+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IRjGMd2+;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6385A606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6385A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IRjGMd2+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=SbH6CFCXPz2dfBq5VsK6nItdaI4UsgqxcuA4nUSA/eg=;
	b=IRjGMd2+ScBFFgIT6Mi0zwj0nV5PlmrmATg3h/Vlm/KE7ajQci8f+spJjo+cuj
	fFPuBgritivV+nvj7Jy8CizoKpPYREic3RQ6QCad+xBbnYQwIpUUTmYFoYkwnjVc
	ijPGP+dyrMnmqKA9HFZZsB5wJVy+09DkWdtjynERjOjl0=
Message-ID: <f173132a-d234-4736-8fbd-cff93b4525f0@163.com>
Date: Thu, 3 Dec 2026 17:56:25 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] riscv: mm: Disable GCOV instrumentation in
 set_satp_mode()
To: "Palmer Dabbelt\"" <palmer@dabbelt.com>, Alexandre Ghiti <alex@ghiti.fr>
References: <20261119050049.174124-1-evers_chen@163.com>
 <390148175bd6ad32b78b63ecf0f93b1325bd3f3e.97e6a8d6.b10d.4af0.9cd4.cd65446467db@feishu.cn>
Content-Language: en-US
Cc: "Xionggui Chen\"" <chenxionggui@lanxincomputing.com>,
 Paul Walmsley <pjw@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>,
 "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Jisheng Zhang
 <jszhang@kernel.org>, "David Hildenbrand (Arm)" <david@kernel.org>,
 Vivian Wang <wangruikang@iscas.ac.cn>, Muchun Song <muchun.song@linux.dev>,
 "Guo Ren (Alibaba DAMO Academy)" <guoren@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.dev>, Nam Cao <namcao@linutronix.de>,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 evers_chen@163.com
From: cxg <evers_chen@163.com>
In-Reply-To: <390148175bd6ad32b78b63ecf0f93b1325bd3f3e.97e6a8d6.b10d.4af0.9cd4.cd65446467db@feishu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3n7TJPBFrVl4+Lw--.10518S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CrWfurW3Kr18Gw45Zw1rCrg_yoW8Zw4xpF
	W0kan5KayDXrykKFn7CryUWrW7A3Z5Kry3GrWUta4kCw4qkFyfKaya9w1Yva4DZrW8Wa48
	WayYgry3uFWDAaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRiiSkUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC6wpgamsRPMrOywAA3i

Hi,

Gentle ping on this patch.

Any feedback would be appreciated.

Thanks,
Xionggui


> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>
> When CONFIG_GCOV_PROFILE_ALL is enabled, GCC instruments
> set_satp_mode() with GCOV counter updates.
>
> The function temporarily enables an identity mapping to probe
> supported SATP modes. GCOV instrumentation may access counters
> outside this temporary mapping while SATP is enabled, causing
> a Store/AMO page fault during early boot.
>
> On QEMU virt with Linux 7.4.0-rc1, the fault occurs immediately
> after writing satp. The faulting instruction is an amoadd.d
> updating a GCOV counter in set_satp_mode().
>
> Mark set_satp_mode() with __no_profile to prevent GCOV counter
> accesses during SATP probing, while preserving GCOV coverage
> for the other functions in init.c.
>
> Without this change, QEMU fails during early boot. With this
> change, the kernel reaches root filesystem mounting.
>
> The fix was also verified on RISC-V hardware with Linux 7.2.0.
>
> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
> ---
>  arch/riscv/mm/init.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
> index 070ee69eabb3..f1c778a82157 100644
> --- a/arch/riscv/mm/init.c
> +++ b/arch/riscv/mm/init.c
> @@ -833,8 +833,11 @@ static bool __init is_vaddr_valid(unsigned long va)
>   * The maximum SATP mode is limited by both the command line and the 
> "mmu-type"
>   * property in the device tree, since some platforms may hang if an 
> unsupported
>   * SATP mode is attempted.
> + *
> + * GCOV instrumentation must be disabled because the temporary identity
> + * mapping does not cover GCOV counters while probing SATP modes.
>   */
> -static __init void set_satp_mode(uintptr_t dtb_pa)
> +static __init __no_profile void set_satp_mode(uintptr_t dtb_pa)
>  {
>          u64 identity_satp, hw_satp;
>          uintptr_t set_satp_mode_pmd = ((unsigned long)set_satp_mode) 
> & PMD_MASK;
> -- 
> 2.53.0

