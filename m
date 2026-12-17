Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507279;
	b=4WLAtCTHY4PHf0ircUutRl5ptj/Ckjq8+Xik8RPJQriRaYtIngqC1YEtIT4ajeiQPj/J
	 1BVqGOqNnI7Kw2xtK/pKbd4BxPQY9zzeYWIbVRjBZ8LLG5twMH+YOGEPULR/9eK+DGU+J
	 IE+uSdrhpRY6G3Nnhfoki5dH1XhPci0+jUDzVTvG9ocNEDlpO8gXbp36xVc7W/kBPZ9zK
	 kEvZAErW8khjCaUopEm8XmJGNch+e08Rwv/vh2Wj3+PGXPHDRZlpxe0nlZNgA42J2ORSX
	 Pibr9VVHF3mFQG/QXmExM1YHBTBuGihxZiA0x56o46lSIhj/mxYzmpexKxxnwHP9b5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YYSbYOq/knn8D3KpcizNaNrEnMRaWMXcxVcGDfVl3No=;
	b=wO+7TYMo6pR6TSUpxqMvfK+h6xDVT+biBu2j4Cby+jyOfKeEVODp7pI1tHVQaeu/a566
	 NaQ22z06uIMRyn52Eny/GhDkMSr3ML6uAd7oAzyc1F8FHXkKKX/R5IQSW0JxvGpIV97JG
	 hNM+eHUHlxcMpXWKnodOj1hLz93Zl+NohMzO6/3VZ+fAdyiY4kdhxXFGMNaqGwoOTQoGz
	 hK5w9O9Q/IAkP4P9+haVksrTNsM2dKfoDWHwVBrtrtsBNbUm27TEGlVfo9QxhI1R+ey1/
	 kSQyhXZB2Gvk+JwN3Il244BVkxSamJBPlGDAEWyb0x4cU9y5B4PGwf0znGDZiODxDAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i1Ttgikt;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF402606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF402606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i1Ttgikt
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd82ab7a80so37955e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797507277; x=1798112077; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YYSbYOq/knn8D3KpcizNaNrEnMRaWMXcxVcGDfVl3No=;
        b=i1TtgiktFQzL51GGS3ybNkq5lirGEtYFB5q+ScDMQ8/19yeFlSNWEG4Tq+OS5g1dCD
         YBvPN8rOkxN6dyO8+SlfJ2YQWV4wUHqhX+UISPFZwKTa31EgiVp04b5x928tOORck38h
         L/Q6ptLOngssvRwaXmpp5YJeyR0VtSoxEIK3BRZjOqIwXul3OoQEHyfenLcErmWc3Lke
         alyqLCIrM/QwrNSRkD6m9+aBUL7DeIgFbVIOGc1XFfd0dWhQEgZxu+xMozalUNKQx/u/
         PvshSWcp+yzgq3fkaAf+2vLndDRPzwz/FYs3SxGpLP5LHiIAXJX/lu1R030IA5h8c4N4
         /BTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507277; x=1798112077;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYSbYOq/knn8D3KpcizNaNrEnMRaWMXcxVcGDfVl3No=;
        b=ezpfJrv4WX0MWJ+J4R0oyIz4NHAgBjx6Q4PVwGouNBLiWJiM+5ly88C69NUq9biqx5
         A71MhNmODEazp4Mlmm4tPWkVSHIy/loaZGVaZkK48zEzRnRYVxBIQM/EavNNRxMkDHZ+
         gr/GYTX+TDyDCnN7JGhI/ooUDxKB5dn+JB4o6SENBwoCWrqAut9zKaQuIN4p06EfpZGg
         Jh0g+wqT+ocAfY8RfUCRWCJbRimeUeXXoSy/Li/wQdboXS2h08vQcRxWZWBydAcbzuyz
         doad4F9El4Duv6IA1mka3IShc1OiWVC9JgksedfGWjvZHWIoTPrsiUTVox+V1WI3Q/F5
         CxZw==
X-Forwarded-Encrypted: i=1; AL+hErH5nxXQV1R2cPJU6/pXiu0W1A1XVh5gh/bvaxq0ZiJiFjsX7Tew/D7e6E+EY2f3JNI7TnL7IoSPfNo5nz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXE9Q8Vqn3zU1KJ0ZphACruHRzY7Gl49/eLsIAtmDd/dZ/mEK2
	ec0+G34f1zUxMCfbgVCuFQiEDn7fuRP11KO/usbjJOkgaqK0iz2itp1T4OH2K8Gjbw==
X-Gm-Gg: AZFdTZd65q/Ep8FuYLCJ9KteL0DzAfOByocchOPgX1aZEoBNpuw+FJBXEq2jIRU8nUF
	PUnu9L+ccN8GTU2uC9PLJbXqunEs/mXBBbx0de9p2T6aO7uVdEgsdc0GzcLrvdqXhB/dFi9FKn2
	B1iTfIlkJZLDl5QYMgKpS+V211Usm/fbFslIby+33eqv5jUVp7LKxQ7GayAyflLpIS3f1SvZreC
	X2KsCoyJNe+I0i1eCykX4B3ovBokh3AqUrK7AIKv07rmljRvmCqow28QpaVdqdGYKm6ERBDwKCZ
	0HT3i2MDSTegbheVVQbTh8worRnkaF0OEbWUGOqOjWtGWJ9tkZxifGx8WIPGd5LjnaS8caxpFpH
	Qn7/B4ijyQRVmmLyPMTWTgLAIC+RWGubmpWj1LsK0H0spGkExr9yBxtlDUyR0m0Z3BSZBrVs2lf
	AfYN9miuwBHOxEaQkpaTPb/djCh0NlcvdLzZYFWJQ6gDVpPsJT6XcpgmkaYc6I+4ZHIJ424rbpG
	cauefAXbmkaJUhMWLJOU6euKRsOGMdfhH5bqGG8ONouZ/RsbrhgWukQ4Ox0SjSAyz3B80vZPtiF
	GzwWkYFBIkli2GxyaDWJOVhvZQuDHUyCJTiEvhxkzvQJVHUezBfAwzEnbT3ZjjRzICB1s7LSLtX
	NUC49lnbPiQ3hX1WK
X-Received: by 2002:a05:600c:620b:b0:4bd:8010:3945 with SMTP id 5b1f17b1804b1-4bd9eae1594mr190325e9.29.1797507276894;
        Thu, 17 Dec 2026 03:34:36 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec1eaea34bsm3780054f8f.21.2026.12.17.03.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:34:36 -0800 (PST)
Date: Thu, 17 Dec 2026 11:34:26 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, joro@8bytes.org,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	aneesh.kumar@kernel.org, Mark Rutland <mark.rutland@arm.com>,
	Pranjal Shrivastava <praan@google.com>,
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
	driver-core@lists.linux.dev, Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	shameerali.kolothum.thodi@huawei.com
Subject: Re: [PATCH v4 6/6] iommu/arm-smmu-v3: Probe a guest-level Realm
 VSMMU via RSI commands
Message-ID: <ayPIwqfWpLVZYClX@google.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
 <ayLb0nMus7Nw6dHx@nvidia.com>
 <ayLpwmTtdOXym2V_@google.com>
 <ayMLTHgvf+ujUe3h@nvidia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayMLTHgvf+ujUe3h@nvidia.com>

On Wed, Dec 16, 2026 at 02:06:04PM -0800, Nicolin Chen wrote:
> On Wed, Dec 16, 2026 at 07:42:58PM +0000, Mostafa Saleh wrote:
> > On Wed, Dec 16, 2026 at 10:43:30AM -0800, Nicolin Chen wrote:
> > > On Wed, Dec 16, 2026 at 05:20:27PM +0000, Mostafa Saleh wrote:
> > > > On Mon, Nov 30, 2026 at 11:33:58PM -0800, Nicolin Chen wrote:
> > > > > @@ -5545,6 +5547,15 @@ static void tegra_cmdqv_dt_probe(struct device_node *smmu_node,
> > > > >  	struct platform_device *pdev;
> > > > >  	struct device_node *np;
> > > > >  
> > > > > +	/*
> > > > > +	 * A realm can have a CMDQV. But neither the RMM spec nor the firmware
> > > > > +	 * supports the CMDQV yet. So, a realm guest has no way to verify it via
> > > > > +	 * the RMM yet. Thus, its MMIO space cannot be used. Realms only get the
> > > > > +	 * standard SMMU for now.
> > > > > +	 */
> > > > > +	if (is_realm_world())
> > > > > +		return;
> > > > > +
> > > > 
> > > > This seems like the wrong place to have such checks. Shouldn't the RMM
> > > > or the guest bootloader enforce that and not the driver code (i.e
> > > > there is no handle for it and this function will return anyway in the
> > > > next line?)
> > > > 
> > > > For example in pKVM, pvmfw will check the DTB to reject any silly
> > > > configs from the untrusted host.
> > > 
> > > But CMDQV is not a "silly" config. The SMMU HW supports CMDQV in
> > > both T=0 and T=1 world. Rejecting in the firmware would be wrong.
> > > 
> > 
> > By silly I mean inconsistent, if the guest can see a cmdqv, it should
> > be able to use it, otherwise it shouldn't be in the firmware tables.
> > The device tree describes the virtual topology of the guest not the
> > physical one, and then make the guest rely on some heuristics.
> 
> Kernel cannot control VMM, thus shouldn't assume VMM won't do that.

I agree the VMM is not trusted, but the FW must be trusted by the
guest kernel along with the tables it provides.

In normal KVM, that's not a problem as the VMM can corrupt the guest
in many ways as it can access its memory. For CoCo, the model is
different as the VMM is not trusted, the hypervisor/guest bootloader
have to be involved.

> 
> > > > I'd expect that CCA to have something similar or it can attest
> > > > it from RSI?
> > > 
> > > That's the missing piece. RMM spec needs to define the RSI first.
> > > We'll have our CCA team working on this. So, until the kernel can
> > > attest via RSI, it has to avoid enabling the feature like this.
> > 
> > But that's more than just the cmdqv, if the device tree is not trusted,
> > what happens if the VMM adds "arm,instdata-override", or add/remove
> > "dma-coherent"... at some point it becomes hard to reason about the
> > guest correctness.
> > 
> > I am also curious, is there any sort of validation done on the DT/ACPI
> > (for virtual devices, GIC ...) in CCA?
> 
> RMM validates a given IPA window for a vSMMU. So, anything related
> to the vSMMU, so long as it's within that window (e.g. IDR values),
> can be validated by RMM. But CMDQV lives outside the window.
> 
> And note that, in ACPI world, SMMU is described by IORT that has no
> trace of CMDQV at all. Instead, CMDQV is described by DSDT. And the
> kernel probes CMDQV unconditionally (in acpi_smmu_iort_probe_model)
> as there is no way to tell from the SMMU properties in IORT whether
> CMDQV is supported or not.
> 
> Once RMM spec supports CMDQV, kernel can add RSI validation in the
> CMDQV driver and drop that gate accordingly.

But the DSDT is still generated by FW or the VMM in that case, no?

And again this is beyond the cmdqv, will RSI provide a validation
for each firmware property the driver consumes (as
"arm,instdata-override")?
We have to assume the firmware description is trusted, otherwise,
we will need to add such defensive checks everywhere which breaks
the point of virtualization.

Thanks,
Mostafa

> 
> Thanks
> Nicolin
