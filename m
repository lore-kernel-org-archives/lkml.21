Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450184;
	b=HjtXFyhIO11yRxvK8U4yODH6qqhUnZY08bB+dKpx1oFtE4LS+DjfIxsd5Q/11TN/Lfdy
	 wnGg8QLcVYaIkY5fcoDeIbmE+DgiW95HnliVPvtr06KcNCKygDu5kjlzoP0/+PDTWuIHn
	 4gkL0G7yfNBO+thW2Plze87pZL6Ks2RUOumB9Yoq+cWRUO2ZLCsdsTaSCV3XcREjsObPG
	 472HqkLzOMvZjbjqWTZC3Ji8a1AO+7Rdh1Q8uIknJc2PN+xMrfs+Nge03vLSEFD23J4CL
	 FIn8kgRAyIEM6M+O/m8pIIwfD2bPO83DN5kxSRsOQq3ti2lUOjnCM5WqpfZebLKR3XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=D2EjgxIX3QK3Uary96geyTiHT+FYqnndMArb8U1rlk0=;
	b=FbulGUqg13/BX2+ct0+MgU3ptcQUz3OpjCvLOxowPmIAecdjL4bpZZxMeGKSAkQZGhxM
	 FpCQYaTY2no2vzvpVPtwSzrjsqxhf4K9y1rjd8l/vWWTLSu3Pm6DxtAabwxCUxHWFbgNo
	 hsXF6CAdWhhcgp1R7VxF4jVsOVFCL/TN6ncdUPgkPVjIkFggUZiANdEFOQ+8w9ThIEF80
	 Z6RvOrM0zW4aoLR65y/vnlCgaMK7I4LiLv8z2axAJw7i9LX1vwbEDrImFLDfCwCGUjJCX
	 P3p8ifqdKO+Pc1UJqczXEAOzdVTF/cUnko8sgB+Obo1sd9lZGlOqOJ4drBI3CkXxUrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CCGXUje1;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380C9606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 380C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CCGXUje1
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1e18e2faso6005e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797450183; x=1798054983; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D2EjgxIX3QK3Uary96geyTiHT+FYqnndMArb8U1rlk0=;
        b=CCGXUje1nD8Q0RZ8d+P7+Q9BnoObBIIJoOtz5dJ/kay/mFi1xfVdJY4cUEW6goX5qv
         a+d9qk6mmLTeJMdElRhDJODyI/MZZD/YrEiGBqYQtGbzxuXYDgwrZYZ4JScdtOt+30ai
         gMGjD2svmUOJM5z+rIA0yGbq5PUUEanKIO8h5ixqhvjxcQRuncgmxCm4FTwAnLs2nHEX
         tywTZgnClL50MYVltlcuKnN1szl7D/TS0woMdstdtxcMm7KTsg+tNzSpSgW+koYERYHj
         MJARritTizwjpEgjhEnXC/nwwSilpXwU7Fw9BgIWsf2ZQV2NsmOPrMTkko4llyYBZxO+
         iY1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450183; x=1798054983;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D2EjgxIX3QK3Uary96geyTiHT+FYqnndMArb8U1rlk0=;
        b=iDVcwTfMms+B2rqm/DQpMN6nOWPyDDHYqWxx2NKEiVJU66SH+cthUc13O7cfeeU9zB
         QGuD0NYh/g5fEEyjDb1MUcvUF2X23k5u+A+h5Qgz0XVmMG2XMtUNtVtUDpspObpl5Y9+
         ftcR7HuqBunJs4ijn11pnisX7XeaaL9cwuMbZeyErLNym0X49kbV1zAt79J59feYx1ij
         57p+qaYOO0fnc/whzh/EQcA2/lc86PrrH641imbhNISmgS/611eJBpkv2WiTirQ5NmcE
         63mDzv8sWYWhgq8eiyxLx3FIEYWZdg3u1wtq0BJszTRkZ6YMAjhckyVsyo1lDbkrGnSX
         8GkA==
X-Forwarded-Encrypted: i=1; AL+hErEvN6gXcPRtYR9Hifrmm/ZxrzzfmZ2Osnn4b6CiPCGpnkdAlpj0LuuX85qO4iDL2dgk/aw8ljjY0jpJFBE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX8TxHpEV13+Lvn6unogINnYtyix1Z3claJqaMHofgOiQh4Ov+
	Pysk3mKTQXOlp0tF6/LsVg9HMs+BfiUUyXJ2twKLJZDr5S3skK7VOAgqYFkey9geAw==
X-Gm-Gg: AZFdTZfNpxXFbS3w/wFoUoGVzAoyuAk34uvC4hnoZlOijgBpJltyftA6Xi2rW0J6nG7
	eVjhEoVXdZAugMYGs3H/zCuurRH+76sni+uOfKygbSQeHYULXoRJYye51BAbY6ryyhTknw2XAXL
	+D5WGYS81FBXhvJpmk3Wf6a+H7IDE1dsCKJRQKOP0XXuVo5SzIX6QJRdcfK9xxg99el1s9HuqVy
	XTBzObu/NamHxfZkKGswgft7Bh3eWNn+11lOT9p34875RwzQ9pNcLznSvKcXGewflZOSLGNTcrq
	D+KBsfTMzE7HzOaOWFsjAXxCf7Q9pb6C/bgwy15WIZQUkQL+NveJIW5GW5edYWbalq/KrscWkN/
	F1xWSafu1DgBGrv9vOY+0JlCdOBbZw/ZC4NUEFK67zA1iLSa06ueYFPCUWubdkDKsb6VqDoBTYZ
	eP2cGoYAhkcDPh9LstKkiN0RWY496guyY1rZ48ZN5kRhyJm1E2jx5r1qyX6U9Gc4pJSnS5hTcol
	AGqaQI59cInG0An7kR11sgaGEXyX6KBdXu4UHiIln7oC0uTSiLOJ5/L1bGWbJ1El0SHtJnpMYa2
	WIM2jumr4w3O/wqfeCxTc/WdJTuboJ0gXyzuDEOGC080cz4XvsmYLj9/y+cehyBI5/TzyD5sA2n
	hj05irAzFHPOL8YdM
X-Received: by 2002:a05:600c:a30a:b0:4bc:899:729b with SMTP id 5b1f17b1804b1-4bd9a243ff2mr22105e9.32.1797450182196;
        Wed, 16 Dec 2026 11:43:02 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm150215885e9.5.2026.12.16.11.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:43:01 -0800 (PST)
Date: Wed, 16 Dec 2026 19:42:58 +0000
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
Message-ID: <ayLpwmTtdOXym2V_@google.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
 <ayLb0nMus7Nw6dHx@nvidia.com>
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
In-Reply-To: <ayLb0nMus7Nw6dHx@nvidia.com>

On Wed, Dec 16, 2026 at 10:43:30AM -0800, Nicolin Chen wrote:
> On Wed, Dec 16, 2026 at 05:20:27PM +0000, Mostafa Saleh wrote:
> > On Mon, Nov 30, 2026 at 11:33:58PM -0800, Nicolin Chen wrote:
> > > @@ -5545,6 +5547,15 @@ static void tegra_cmdqv_dt_probe(struct device_node *smmu_node,
> > >  	struct platform_device *pdev;
> > >  	struct device_node *np;
> > >  
> > > +	/*
> > > +	 * A realm can have a CMDQV. But neither the RMM spec nor the firmware
> > > +	 * supports the CMDQV yet. So, a realm guest has no way to verify it via
> > > +	 * the RMM yet. Thus, its MMIO space cannot be used. Realms only get the
> > > +	 * standard SMMU for now.
> > > +	 */
> > > +	if (is_realm_world())
> > > +		return;
> > > +
> > 
> > This seems like the wrong place to have such checks. Shouldn't the RMM
> > or the guest bootloader enforce that and not the driver code (i.e
> > there is no handle for it and this function will return anyway in the
> > next line?)
> > 
> > For example in pKVM, pvmfw will check the DTB to reject any silly
> > configs from the untrusted host.
> 
> But CMDQV is not a "silly" config. The SMMU HW supports CMDQV in
> both T=0 and T=1 world. Rejecting in the firmware would be wrong.
> 

By silly I mean inconsistent, if the guest can see a cmdqv, it should
be able to use it, otherwise it shouldn't be in the firmware tables.
The device tree describes the virtual topology of the guest not the
physical one, and then make the guest rely on some heuristics.

> > I'd expect that CCA to have something similar or it can attest
> > it from RSI?
> 
> That's the missing piece. RMM spec needs to define the RSI first.
> We'll have our CCA team working on this. So, until the kernel can
> attest via RSI, it has to avoid enabling the feature like this.

But that's more than just the cmdqv, if the device tree is not trusted,
what happens if the VMM adds "arm,instdata-override", or add/remove
"dma-coherent"... at some point it becomes hard to reason about the
guest correctness.

I am also curious, is there any sort of validation done on the DT/ACPI
(for virtual devices, GIC ...) in CCA?

Thanks,
Mostafa

> 
> Nicolin
