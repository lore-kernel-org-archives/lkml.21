Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315270;
	b=T3mhoFI6Di3KJuTvRjw3g+u23N1OnpHIUH5f0mIUpzJanZeTHFDx4i+apsfHWKlHT3ne
	 KqlRSqi0pGX36TVWFFY/KcGGEFc9/PH11iBQT9ed74wOlfTvGE7jK5ZCGU87bWVF8WNTZ
	 8+XMJekz2+belmHE3bLnDewlJOuEX/9GUblPgkKQuPiExPaiz0HcKzuASC1m9gdjz3lrL
	 SSnwhNrxM9cZUQ3Zjjgnr+nkTW8ublD1JCQ19R4F7gJnd3bvSX1BqsfUm3hrI4Glt87t3
	 0QQBsTjmPjI5DlsHQrfOV6gYavyn9Y+Lxuj7640WAIv6aA4Sd4NqVjjsf+Crzax/31Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315270;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=XFkWmKS3BuXxfpLIfNdK/5mmWvYDHkpc23ZKRfx9rwE=;
	b=lgntAbgMhHwp+sYWj1bysjPn75NC/eYy9b7fLeS0vCZJ8MJWk3CYPEYKM/2ejN411bnO
	 GHbtCOg7r+yjAxVm2dnWaECHtzT30Jw+UvVtG9lnNtv6Tj1YSFSPsVlLGtYUWCsaTPtMA
	 KEwG9lQZcZMw8MegaVabOCc8+iuSN2qTQzHfPtPuh53AGqeKRt8LWkdMFew5QlmP862fd
	 9Nm72qxRKHXUFxTuWcA2dcnJEzGG9UuoXypnnTGzOSMza+2zpB7BEIH9hcMVYZV/QDL1M
	 cGaKXFHiqmB9szw9jVFUl8e+Tt19R3FawUDZOYCxpO5MBdVCXHsBGJ36qXIFJGhkzqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=obQFIn+8;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D71BB606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D71BB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=obQFIn+8
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1E62A1477;
	Thu,  3 Dec 2026 08:27:46 -0800 (PST)
Received: from [10.57.93.206] (unknown [10.57.93.206])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 17C273F86F;
	Thu,  3 Dec 2026 08:27:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796315268; bh=jhV5v8B6b9DJ/D6W/GoOOAs6jAcNK9xLCGIwrAf3q8Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=obQFIn+8/ZoGmf6RLigc+0qeTVudm5fA8YraC8unbV3qL1HlzhCoD+6e4DT4VlFO8
	 3QrdW8+qqP/TajplqDB94aBZu+UCjp0rr+P3Rif9Q5XUQ0hRTxC0JVayesM61EGNeM
	 QOGWwgwXL/bgmHSeeFUOBk+hbvZhE+Lmsrqikgsw=
Message-ID: <8e957984-0a63-4a3f-991e-836c911ff166@arm.com>
Date: Thu, 3 Dec 2026 16:27:42 +0000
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
Subject: Re: [PATCH v7 0/5] iommu/riscv: Enable MSI remapping and IOMMU_DMA
To: =?UTF-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>,
 Andrew Jones <andrew.jones@linux.dev>
Cc: linux-riscv@lists.infradead.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, tomasz.jeznach@linux.dev, jgg@ziepe.ca,
 jgg@nvidia.com, will@kernel.org, pjw@kernel.org, palmer@dabbelt.com,
 anup@brainfault.org, tglx@kernel.org, kevin.tian@intel.com,
 fangyu.yu@linux.alibaba.com, nutty.liu@hotmail.com
References: <20261022154603.1374754-1-andrew.jones@linux.dev>
 <awQC8jVJC1mQYUTQ@8bytes.org>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <awQC8jVJC1mQYUTQ@8bytes.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 2026-11-23 9:11 am, Jörg Rödel wrote:
> Robin, can you please have a look at the iommu/dma changes?

I'm still convinced the internals could be even simpler - or rather, at 
least more aligned into the current mechanism so that VFIO MSI cookies 
can work too - but that's sent me down a rabbit hole of refactoring the 
existing code more than I planned time for... So if the rest is ready, 
I'm OK with landing this version for 7.5, and sending a follow-up 
proposal later.

Cheers,
Robin.

