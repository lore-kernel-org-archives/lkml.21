Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726294;
	b=FRAJAJ4lbFlZ29oE+pbJYHGdJkx1dfMpDG4hOUzEV65LJLdNfV96x1P3LfGMYuzDrSrF
	 RK0bjBNVl2nZ5+wqMUVQSq8UjyGQ5GaP50x3SnYdj4O1c9EM/zqraUQNTmSI9/uJS0+nu
	 Q/dF3G66lF2djzFHXxoogXjyeEVgBkFSpjrL81zz0iZje7QVmTyieHT2w9NnnmR7BTR4r
	 vmZaeRsdInClZXdqcx3neIVs3H020uNXfpmufpmN0mOtVNYkpHXjW7DdOOAhsWtj100U9
	 s1axZgKvKVkUY5m/nQN9bO53QAD2CjE9QHprVWcWBr5+uHIF0X42X2RpDlVcqYp9i0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726294;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=AceylFuez4B18TmA4TJdSO7wETP+3M3tDbuVx5euHbU=;
	b=I8XLrjVPonp58VtmNIyW3+UkghR5sRceX+rVvXOrnFvtmza6VIpHv8UJre5qem58WsoC
	 bQSF0Y0P9VIZ8aP1Rq7rDURhVG1t6bbNm4v1Rob77lmGmUnLgFHHd+R46cr+ueroJnICF
	 LOiNn/mG797wi31+tiqwrqJydtJmyna2ujeB6pGDZLLzxTkE5N58zmsfolXlcNQZurZ84
	 e3MeAmLM+VlndXfgjsShAfTE9mLl2vjsGGm+zVB6qc+2UnuIIKLgHmxUxjyypje8F9HA4
	 S4E3Xtkc0d5iAWTQiuiRwofJ1KkOKxaqd2lRJcJ+waU/ZeWzz+LAiCbjpbzp68KjUvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="GhK/WwDs";
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A5EA606A31D;
	Tue,  8 Dec 2026 10:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A5EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=GhK/WwDs
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261208103805euoutp024986b5e94e9f5a7bfc8f0c0a73956ef7~vQQl3wKZe2534025340euoutp02S;
	Tue,  8 Dec 2026 10:38:05 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261208103805euoutp024986b5e94e9f5a7bfc8f0c0a73956ef7~vQQl3wKZe2534025340euoutp02S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796726285;
	bh=AceylFuez4B18TmA4TJdSO7wETP+3M3tDbuVx5euHbU=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=GhK/WwDs7KLC51wDe6mtDNcNxAHnlvBadzAc43PNIEHMkzs36SRn2ZbS1lYM/MTpa
	 SwiZExndDVCgpkSn+jdOmMAH7AtTM65LpdyeSj104Tcu5mS/FgAEM8fZzQsQuIhlec
	 GKkkQAGAJmTvsgBTKEU9uNAfqky8IJjZlCkAddVQ=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261208103804eucas1p1fc011014526369da246585c4adb8b522~vQQlhefIK2523425234eucas1p1-;
	Tue,  8 Dec 2026 10:38:04 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261208103803eusmtip236c0da9d43ae7d910faa4e726168d50e~vQQjz8SJ82613026130eusmtip2c;
	Tue,  8 Dec 2026 10:38:02 +0000 (GMT)
Message-ID: <397762e6-7cb9-4aa7-bc7b-62274c757376@samsung.com>
Date: Tue, 8 Dec 2026 11:38:02 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries
 with MEMBLOCK_NODUMP
To: Wandun <chenwandun1@gmail.com>, robh@kernel.org
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
	chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com,
	bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
	saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com,
	pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com,
	ruanjinjie@huawei.com, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
	kexec@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	baoquan.he@linux.dev, rppt@kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <06f1d27a-3565-4a23-8178-febb0ad7ae98@gmail.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261208103804eucas1p1fc011014526369da246585c4adb8b522
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261208025933eucas1p1bb64459bc4f28e1d4ab21279f6c40ab0
X-EPHeader: CA
X-CMS-RootMailID: 20261208025933eucas1p1bb64459bc4f28e1d4ab21279f6c40ab0
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
	<20261208024932.2843062-8-chenwandun1@gmail.com>
	<CGME20261208025933eucas1p1bb64459bc4f28e1d4ab21279f6c40ab0@eucas1p1.samsung.com>
	<06f1d27a-3565-4a23-8178-febb0ad7ae98@gmail.com>

On 08.12.2026 03:59, Wandun wrote:
> On 12/8/26 10:49, Wandun Chen wrote:
>> From: Wandun Chen <chenwandun@lixiang.com>
>>
>> Mark non-dumpable reserved-memory regions with MEMBLOCK_NODUMP so
>> kdump can omit them from the vmcore.
>>
>> The marking is guarded by CONFIG_CRASH_DUMP and either CONFIG_KEXEC_FILE
>> or CONFIG_CRASH_HOTPLUG, so kernels that do not build or update crash
>> ELF headers do not pay the cost of splitting memblock.memory entries
>> at NODUMP boundaries.
>>
>> Mark the regions from an early initcall, after iomem resource
>> registration, KASAN initialization, and arm64 pKVM setup have
>> completed. This addresses the boot-time issues reported in [1].
>>
>> The main reason to use early_initcall() instead of any other initcalls
>> is that some drivers' initcalls (e.g. virtio_mem's) can trigger updates
>> to memblock.memory that may race with fdt_mark_reserve_mem_nodump(),
>> which does not take a lock. Therefore, run fdt_mark_reserve_mem_nodump()
>> as early as possible in the initcall sequence.
> Hi Rob, Marek,
>
> This patch was reworked since the version you reviewed: the marking
> now runs from an early_initcall instead of unflatten_device_tree().
> I dropped your Reviewed-by and Acked-by accordingly, could you take
> another look when you get a chance?

It's fine from of_reserved_mem perspective.

Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

