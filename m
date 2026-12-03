Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316199;
	b=awiX0zEfnqxZ0bgjose2BcbSU0oLCqqYnFC4ljOSEVXXrLajrhtp2j3YdId3eW0ERw+o
	 6tzYpGYVQUv+WapAsywCTz+osLFn/fmRg1tA8zHIV9ppkJRcKpIWWHzFx/jeRjkJnt/7L
	 7w39VHkchGRKIV3vw5IDVGh4Jghl5BlS1j4J9+yUy7u+Y4+LWYWT/f3dRmT/7TjMAHypt
	 NU1+482MArUcGGB465J1wrRl9caMmR3GSdZLyPk9swpMdL/2rbrKDD4g/e4AjlqkH6VcW
	 Fzy3rMla7Wz7Ghh3KGV3P+ePakPapDBJMawhaA4nXXOi2j76+ed3TPptiBDo3oDMCwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316199;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=DqIYLrQ5jlEl1m/1YZiIvYDzCECkf2ftkSQ2n8VvkjA=;
	b=acuUePHUPcm7t6MQaGwp9YN5QuXnMA+o7rbwp9J/GLOt3oaPJbHokTbbJf651JUhp4zo
	 ngGRcaDnQ240BO35c8xmPc5tBW+oq0dEnv2ZEKNpeq622ui02O2Ey+/RnRV04ckxEfgYA
	 /tOL4ehAPKrHoZL5Vw8rHy08QREdZsuiVZOskttUWkb2MB2HQtMMCiVGQwqVBqGia8DX6
	 p1sfG6d09DMPVi6XjCVEAMTbqruFCbn1MyinzUMvevdbFITOK1gPXk+N2Fcqd/EtdGYNH
	 0Ew0HT/Nl5o43mOUX8J2vFH78/+mi35DLk8JLuci7r9pSY5KxjeMRSkn3T7lFwiMKXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C34TNRTo;
	arc=none smtp.remote-ip=91.218.175.247
Received: from mta0.migadu.com (out-247.mta0.migadu.com [91.218.175.247])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A67606A338
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A67606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C34TNRTo
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FOPG9eGak3VncTM21EXn62EnDFzacGK8ZEppQGt/oCo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796316196; v=1; x=1796920996;
 b=C34TNRTootdt7rsl4wniEISPJ/3/OfWxlhpPqvUdylUQkcLrbp6gjEsXac/k71KBp+VHgJTk
 qGV7+ty8znLojIdkH9xr9ak5mGM+JFlndTxc4aRwbPdKKoUDEiq8LTMXot2zejRX52q9hHU7ZuM
 KbgUccEzKYARi/T5gs9nKFog=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 40732ca38cf372e4;
	Thu, 03 Dec 2026 16:43:16 +0000
X-Mizu-Trace-ID: 40732ca38cf372e4
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 17:42:28 +0100
From: Andrew Jones <andrew.jones@linux.dev>
To: Robin Murphy <robin.murphy@arm.com>
Cc: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>, 
	linux-riscv@lists.infradead.org, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	tomasz.jeznach@linux.dev, jgg@ziepe.ca, jgg@nvidia.com, will@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, anup@brainfault.org, tglx@kernel.org, kevin.tian@intel.com, 
	fangyu.yu@linux.alibaba.com, nutty.liu@hotmail.com
Subject: Re: [PATCH v7 0/5] iommu/riscv: Enable MSI remapping and IOMMU_DMA
Message-ID: <axGbeEXVZvpck_La@orel>
References: <20261022154603.1374754-1-andrew.jones@linux.dev>
 <awQC8jVJC1mQYUTQ@8bytes.org>
 <8e957984-0a63-4a3f-991e-836c911ff166@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <8e957984-0a63-4a3f-991e-836c911ff166@arm.com>

On Thu, Dec 03, 2026 at 04:27:42PM +0000, Robin Murphy wrote:
> On 2026-11-23 9:11 am, Jörg Rödel wrote:
> > Robin, can you please have a look at the iommu/dma changes?
> 
> I'm still convinced the internals could be even simpler - or rather, at
> least more aligned into the current mechanism so that VFIO MSI cookies can
> work too - but that's sent me down a rabbit hole of refactoring the existing
> code more than I planned time for... So if the rest is ready, I'm OK with
> landing this version for 7.5, and sending a follow-up proposal later.
>

I'll quickly address Jason's comments with a v8.

Thanks,
drew
