Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930799;
	b=To3CNKfhhw9sDzmj3EmRM5dPXP9Fke/lZH6PEphfLZdJ0o3gbK3lZUpu/jIcu21XtSfh
	 pmh8C959pWSnHlqmDHLpaEYOwdy/lLtQ9423MBdiJMrCJxUmRr5Ye9othW5DfezIS7gBT
	 7Z7fLCDFMKW3vGxc7uEEhxLJbXBZx1e946dSWtXlaoFmurY2k8rgqwdm4n/gKQUIEmLlC
	 S8TDyMmWzplkb0z9hRyaJA4zr5zpEZe6bhuHpbr8W3eD52wFuyQKFftPTSUnpu0k4YgsT
	 cfcjrMQG0C5mGpBolN4s9DX+STyzY7ent8MKMB1eE/rg9aMzHPTCwm8MG2H0kne7fNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZzBvliGyD66lInSAse+UwZj3InhvBjdSZAMa1lE3YXo=;
	b=m5NimHlDViXvlbPL3QtcJIyLsMLLMM3q/cVGTT2AcUgN8cs3RhUZSdSh969Buw15Nyiu
	 QVfNOTiyXb22F2d2PL1RF2MrAeNwJlJgETrt9FSipBAxOaADYDL7v04AzoTEmOI1/WwYH
	 ewRYBTeUgzlp81iWUBpP7XXickuP0gdYcxhOR0t9DBH5/xPNjDCx72omHypV/E5iXxcFf
	 bLrlrnD+EUkd1aNfURpSQHyMXxW04Kke4GrqmluIms4aAZA6YEIoMozULB9nYtM4j7iQZ
	 3Od9KZ+bxV14lEs3Ru2Rb2EPsc71OVxO/m1tDWezEP1D3c4pM5V+G41XOQQP63O+09g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=UF+vCEse;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5EE606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E5EE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=UF+vCEse
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-91e7fc8265aso2023466d6.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796930798; x=1797535598; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZzBvliGyD66lInSAse+UwZj3InhvBjdSZAMa1lE3YXo=;
        b=UF+vCEsew6h3J7hegLKChLd86IPwExOHYPMJTyE+ESdZ79YUOefv/NU43VewJpsRZI
         O3wKuUzcQ93IjjA0yDpNqgpydhCkIgFUQbJ5ObPXecp0TcFpMM3cVeDzM2kvS7Y4ROdS
         vsVVptlkaL4Uuq0Z1t30kjgGsWVfkv1TmxI8KKzFB74PYhS6okpbsO7P9Xryfl6jRTD+
         r2/1Yg/xCsoz43MLol3cNbWUxH9sbmYe9z+ZWnRifCX8r5E0HAffgcBCyw0lbcCjBbPd
         mP9BhSvy3MEamiqPo8uqA5Th2/TO2iB6i0FfSVYdbOk96kZ4gV3Pda9lc5Dq+SFIdIES
         YNqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930798; x=1797535598;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZzBvliGyD66lInSAse+UwZj3InhvBjdSZAMa1lE3YXo=;
        b=FF5fSLkRAtGGtj1Ky1adutUCwg+G4DgQpSuCEQt9dvkQbjpCIYJbUKAu0z5m6Palla
         2N+z5BaCO8ZsV+UQSFxA+6VOD2K2pMWZ4NR3h3dDsAwXjfUVWnAeujKejyAwbgyyjfkV
         m8bJ0qxDnuenLTbanN0XQRBIkWbXoDuV0AEQE98qKgQYEU7uxxiJhbxzpmswfKE0oNLV
         2IPnK/r0yzvsEsUbtKSJTf1stlnYORRinuf7BiiQCI2L/gXMQuv8IcqdwC/Bw8/5NxoS
         SRZKZ2jISF4m3JMo1DEHgeW97XaNk2+fJtfwW3a7VMshHzML7smrkIaiq/4OMA13rGuo
         V5XQ==
X-Forwarded-Encrypted: i=1; AL+hErHG//yo5p+4U1OZLLrEUhJcehn+PiIH7ZVpDmK/KKJ5ICvSuJb+K7VPGOgr9u2Ejin0Lm5+EWCnL9jkZ1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkNNSQHVDhr4mwSgy1hOTdPewPO/qA1uVv9y1w6vSr5i7yVTbs
	QBWTDTbL6iwxdWNfX9a2NWdjylqDksYDE/1yQQxvMEhGWawT0EaBYdeuJ2nPWuzYMWE=
X-Gm-Gg: AZFdTZeBGMYUGOdmbWv0erxO/IrvAyolXt6pwNZHC7Js0udhV2KnMhlbBdMRarKxRgR
	cRPxD9eM8NXxhy85jA1+WD1o01KaK3dbomMxJNvgG90sxfdMLLhq1X7yAZh7GSBPK0aTq71XB47
	koCCQSmVTURZZHKlP54B7ANocxSqPkp+U9qmDYnZdGbTnOQSCikniErb13AP8BT54TYboSbTj3P
	KGuycq2B8d23ZjyK7dp+gYWRgX/TD+ziRsa7yfyijgcgyUnB4T/nHKjnNcuT5jOi5RDrp0d3+8j
	nl/nmxzIt0DWHKIYu4Wch9IXNmRsk7MTxkxWDsymMDzU0e5E2x3+OYDKT3Na5neo2gBOQ7QGCVp
	lA74VeRT8rguI561diAt6u8agPfHxOCuQ0611rDoyOpmMh3A2d8OSVYpFEQN5xGk+Rqf8tULPC6
	lITyhg+xadsg5T/5tcC0RSt4Uj978HmdJam/BTkcaPebvY0WmJNgqJArvVPCBMopz2sDNfdtTsw
	boeX5Xfo9vCM8K82Ku6kv0ffjCUv5VlyKMEYxytu+hdYT6KEyJag/75uJnv9TgWZPdqL4DUhSKT
	xQCMmei+gAQ4ir9uoHO796kD9h+MZKML9avg6FhUcAbDxe3fwgvb3amsEKt1UvXhj+BgPpDkze3
	vnDFbuEJHCA==
X-Received: by 2002:ad4:5d64:0:b0:921:3dda:a7a7 with SMTP id 6a1803df08f44-923e49b5e79mr1975916d6.5.1796930798020;
        Thu, 10 Dec 2026 11:26:38 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3be7122sm2525276d6.0.2026.12.10.11.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:26:37 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbjmm-0000000AgN9-3rr9;
	Thu, 10 Dec 2026 15:26:36 -0400
Date: Thu, 10 Dec 2026 15:26:36 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Chris Mason <mason@kernel.org>
Cc: Joerg Roedel <joro@8bytes.org>, Vasant Hegde <vasant.hegde@amd.com>,
	iommu@lists.linux.dev,
	Mario Limonciello <mario.limonciello@amd.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/amd: Keep PerfOpt off while an iGPU is assigned
Message-ID: <20261210192636.GB2497031@ziepe.ca>
References: <20261210190452.31717-1-mason@kernel.org>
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
In-Reply-To: <20261210190452.31717-1-mason@kernel.org>

On Thu, Dec 10, 2026 at 02:21:04PM -0500, Chris Mason wrote:
> The driver turns off translation for a guest's integrated GPU when an
> older discrete AMD GPU is returned to the host.
> 
> set_device_perfopt() assumes that only the integrated GPU toggles
> PerfOpt, a per-IOMMU bit that lets this GPU bypass translation. But the
> driver misidentifies older discrete GPUs as integrated, so they toggle
> it too:
> 
>     integrated GPU is assigned to a guest
>       blocked_domain_attach_device()    /* PerfOpt off */
>     discrete GPU is returned to the host
>       amd_iommu_identity_attach()       /* PerfOpt on again */
> 
> The fix used here is to keep PerfOpt off unless every GPU that might be
> integrated is in the identity domain. The discrete GPUs that radeon and
> amdgpu list are recognized by device ID, and no longer turn PerfOpt on
> or off.

That sounds logical, or just reject perfopt entirely if 
more than one device was detected.

> Fixes: b32ecac779bb ("iommu/amd: Enable PerfOpt automatically for integrated GPUs")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> This is an AI generated fix for a regression in v7.4-rc2.  It was only
> tested in QEMU with an emulated PerfOpt bit, not on real hardware.
> 
> Mario's "iommu/amd: Don't force identity mode for dGPUs with a ROM BAR"
> also avoids the bug for cards that have a ROM BAR, but it looks like it
> misses cards without one, and virtual functions.  The two patches don't
> conflict.

How does this feature work on Windows? It must be able to reliably
identify which GPU is the magic special one?

AMD guys, if you want this kind of stuff in Linux you need to do a
better job making it discoverable through some reliable means!

Jason
