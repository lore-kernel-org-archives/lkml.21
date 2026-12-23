Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018234;
	b=Jt35IkVogGk6/ol1p1T/yqN/f2V5YeE+wLHPx7jg9Y+Aqma5YwihHp1HVMe/kcUiXZph
	 ieX8tCw6qNTqDKXMSdGg4TU1oeSmBNxexe6U104bDUYcmpypImKzCq74punXNZo4/t9nZ
	 uugXAkc+rCIfZwHSkk4DcYLiqjKZIHNanYQRr77iOMwZ1j9Z3wYsxiXKPW8VEYD57ZHrQ
	 M5lzGPwj6k98sAabwtTH3/Qw6WyO5DNR9slDPCPEUFViueFB23U1Iolv6mUcFLm5oCkuY
	 vBxIIIN2INKhdl/iwISl5A2EEUsa3L8IfF7rFn+xfw6pkBgeZOpHAcXnJIYVdEiG4lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018234;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=kxyN/CWezhdBvwMU4tqgolt3DyZNdNWIKBTUtDAPlEs=;
	b=nubmePQcZoS/pnfWBaGHilBHGdNiQVBAqmBil/3BW67IT7uzyvTKMiwDlp1F9aC1CvDd
	 Pkm2hX29NOZjicbLdBp5xBkw+vTDr0qXt0hDuV8M9MelGl+An2H+HXJL3UC1TzAZ7dy8q
	 EKtZ3NHy31pwhdflnLHEsI6b4RYPeqH5YYtozxX1thVlogbMkDjXeMepUYsuvzF9LaVG6
	 Orc0friV8sLjV14rJqONm5QnvoUNOqoh4ZdJbmyMKZ8+RwbKL5DqRDK1nthZ1tLJ5ack3
	 dnpve0X6d8xG/Fl2mp02Uz10IChB3ZDqgoZBP0+Jt8QA6lX7IiZZ2MPtxoH7SDQkD+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=a1vMMSGC;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEAC6606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEAC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=a1vMMSGC
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=kxyN/CWezhdBvwMU4tqgolt3DyZNdNWIKBTUtDAPlEs=;
	b=a1vMMSGC/kZk5pdqw/gKavje4Q/Yqe4B+YPLdIc20gfmyDn5vYqBF7tz/PfFnG++sfyPQGmvU
	dLab1bWtGr0qM7nCWWD2IrM+Y7ZIgijZnFC4XAjnim4kSL29XjuSIX3Ijj9sKCGWzQH1jcWmPX7
	ampyu9ojCpzPJBnCgb9y5mQ=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jvRWb5PnTzmVCr;
	Wed, 23 Dec 2026 17:28:43 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 5B49A40563;
	Wed, 23 Dec 2026 17:30:27 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 23 Dec
 2026 17:30:26 +0800
Message-ID: <02b4cb2b-940f-46c4-9cb2-d4fafc7b79ab@huawei.com>
Date: Wed, 23 Dec 2026 17:30:25 +0800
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
Subject: Re: [PATCH -next 2/2] mm: move multi-gen LRU implementation to
 mm/lru_gen.c
To: Qi Zheng <qi.zheng@linux.dev>, <akpm@linux-foundation.org>,
	<hannes@cmpxchg.org>, <mhocko@kernel.org>, <shakeel.butt@linux.dev>,
	<kasong@tencent.com>, <baohua@kernel.org>, <axelrasmussen@google.com>,
	<baoquan.he@linux.dev>, <baolin.wang@linux.alibaba.com>,
	<linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>
References: <20261223085442.2106710-1-ruanjinjie@huawei.com>
 <20261223085442.2106710-3-ruanjinjie@huawei.com>
 <8630ba2b-0b0a-4f67-a653-a8866582ea25@linux.dev>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <8630ba2b-0b0a-4f67-a653-a8866582ea25@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)

Hi Qi Zheng,

在 2026/12/23 17:18, Qi Zheng 写道:
> Hi Jinjie,
> 
> On 12/23/26 4:54 PM, Jinjie Ruan wrote:
>> mm/vmscan.c has grown past 8500 lines, with roughly 3500 of those
>> lines being the entire multi-gen LRU (MGLRU) implementation wrapped
>> in a single #ifdef CONFIG_LRU_GEN block. This makes the classic
>> active/inactive LRU reclaim path harder to read and forces anyone
>> changing MGLRU to navigate a very large file.
>>
>> Move the MGLRU implementation, along with the referenced-count
>> feedback helpers, into its own mm/lru_gen.c, built when
>> CONFIG_LRU_GEN is enabled.
>>
>> No functional change intended: the code is moved verbatim apart from
>> removing the enclosing #ifdef and keeping the entry points called
>> from vmscan.c non-static.
>>
> 
> No objection to the change itself.
> 
> But the `MEMORY MANAGEMENT - MGLRU (MULTI-GEN LRU)` entry in MAINTAINERS
> should also be updated.

Thanks for the review.

We should really update the MAINTAINERS file.

Thanks,
Jinjie

> 
> Thanks,
> Qi

