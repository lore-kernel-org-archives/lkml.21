Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392173;
	b=Ho2ydiPhXPPykyZp1B3GzeU+CqBn5Gk7GrS5Dox5lTpMuurko4YqE9hE4LUQPbR0imE1
	 A/bMrsctdXlUkgFaQj8rvtimtVZ6NsSFYXMWIOtah4z06GK4UddqeEbwkEhkmUF1Ygv6I
	 P5I6tWH+dTHv/4MS9NzQW17KvIg+DZAek/WP7EGn7CSkUNQHjlH7JaP2Ah/NOvqaESdli
	 Sx5cmQZnwLTZb0wbLB62uC9Y7R+Kbw12CMwglimNGYCLN4Su0EKkjyS//l6k5YWful0V2
	 M/MCPjrNpK8qeCuns4di13joOg1STEDuj/R5RpmvbXG8FSl2RzpegE+M7MQS+OsOwWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392173;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kEbAC+1wwbNGdf9hOcT+nGlqsnH6NfBc8F5ro/4Sehg=;
	b=R07/haDE46qpSC4Szjek1ogZ1Yh3Km0LtD+a68sHk94XbgZ6vBCN9Kscerb0vD44l/pV
	 NW/ejjvTqY4ex7Mg87e5ezb+4QgFKHNFYCQGkOr5Y1aPOTNiAp8dZJFBabR0QEAdxmZNv
	 GyHK05vQe1Glr7pMGMq3Zk4kPFgDdLjqmABXotBrLtjh+V7/Bk+9g7P7jfBOCPsdjPqHn
	 Ots5oZ0e0aMR9OB4/VrR+jN+0vL721GUu9auBuwrggj8etUFltAhCGiO3Dd/BGkYwXmDT
	 HL3F85z9bD0OZju9sffMjjU0vzxdor018RHYCe4+WreZ+38R49dGxwB143EUk2J6FRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cSD3JsiY;
	arc=none smtp.remote-ip=95.215.58.169
Received: from mta1.migadu.com (out-169.mta1.migadu.com [95.215.58.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E93606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E93606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cSD3JsiY
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yWY+0CrSkAY+o+8cilpBAdw2SD+6rnwKdkFurg7dWDY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796392171; v=1; x=1796996971;
 b=cSD3JsiY40ZupVQo4I8aimhajNmokxA9pnArd6+lXi+0NID/in/WUH3FXfn9AXOwWR7XaG5G
 gL1/XBmHvi/lYXW1y/qAUv4nquwvZAFeNeFMOgzzDG9R1Hx/NMJISsfbaxHwkPtrTOuN0kXcx0y
 ZQTL+c0H5BoUcTxK3bSS3iuQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4d7f2c89061c5ac6;
	Fri, 04 Dec 2026 13:49:31 +0000
X-Mizu-Trace-ID: 4d7f2c89061c5ac6
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 14:48:44 +0100
From: Andrew Jones <andrew.jones@linux.dev>
To: Robin Murphy <robin.murphy@arm.com>
Cc: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>, 
	linux-riscv@lists.infradead.org, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	tomasz.jeznach@linux.dev, jgg@ziepe.ca, jgg@nvidia.com, will@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, anup@brainfault.org, tglx@kernel.org, kevin.tian@intel.com, 
	fangyu.yu@linux.alibaba.com, nutty.liu@hotmail.com
Subject: Re: [PATCH v7 0/5] iommu/riscv: Enable MSI remapping and IOMMU_DMA
Message-ID: <axLEJdkqCXlPkGvD@orel>
References: <20261022154603.1374754-1-andrew.jones@linux.dev>
 <awQC8jVJC1mQYUTQ@8bytes.org>
 <8e957984-0a63-4a3f-991e-836c911ff166@arm.com>
 <axGbeEXVZvpck_La@orel>
 <2e9c194a-7bf7-4ccd-b558-5aea8de5afe5@arm.com>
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
In-Reply-To: <2e9c194a-7bf7-4ccd-b558-5aea8de5afe5@arm.com>

On Thu, Dec 03, 2026 at 05:27:28PM +0000, Robin Murphy wrote:
> On 2026-12-03 4:42 pm, Andrew Jones wrote:
> > On Thu, Dec 03, 2026 at 04:27:42PM +0000, Robin Murphy wrote:
> > > On 2026-11-23 9:11 am, Jörg Rödel wrote:
> > > > Robin, can you please have a look at the iommu/dma changes?
> > > 
> > > I'm still convinced the internals could be even simpler - or rather, at
> > > least more aligned into the current mechanism so that VFIO MSI cookies can
> > > work too - but that's sent me down a rabbit hole of refactoring the existing
> > > code more than I planned time for... So if the rest is ready, I'm OK with
> > > landing this version for 7.5, and sending a follow-up proposal later.
> > > 
> > 
> > I'll quickly address Jason's comments with a v8.
> 
> Cool, feel free to take an
> 
> Acked-by: Robin Murphy <robin.murphy@arm.com>
> 
> for these iommu-dma patches for now.

Thanks for the a-b's, Robin. Unfortunately I forgot to pick them up when
posting v8. Please reply to the v8 thread to get them on there.

drew
