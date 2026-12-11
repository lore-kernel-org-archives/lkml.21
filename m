Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005271;
	b=XCqNZxTf6IengsR59v68UUvzDkOX7QkZ+fXDS74JTGU07Kzkbhpx5RZhq0u+eRsIA/ui
	 zGHVuXZrq43crWvoI/E2kRG+FDGRv3J09rQbtYRhI1NRD6hrJepsEfitHMWDNVh4T4pSt
	 oQnGHjgJ05TJhFpDfMRxHnVKMjUsZkkD+3LVq0SFLRLaWSTGYQ7rXvQW7Y7tYx0R7mPLi
	 vCeivSaLTARoah/g6zYDmKwLR/IyGF5ff01kxXqwpeTfcY0sBd7znjtf3b5KOo1ZEwzij
	 gbyRR7e3kN7kzyts+WA03aGs8BiCl5FtjMCMX2VPxW1Br4dyGJ82i5Nmj6k8EHrjGUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0VIvy4XocoFufGkC77z7FzvvIG14yPd5qG7D8rP2K0U=;
	b=s9Fq10byMFlhMpUwH4uEsbSqiugyLTsefXxEH7W68ayTL4qquyFEHKSUdCt/Ob39csaW
	 ldypS56s/JEozJ5oTeEwiWvJOexiEDeQyUXoQRJiu2n5eFN7VYnAJdP4HR3uKCXYPb9hQ
	 bUWxpH4LAgyG53xO79MGTyyyfjCJU8mHUXNN38x0KLfRKesMzh55HgsAEvAU1V4JcPyLY
	 v9NJfglG0TijQ5ZMXl33BBDszRJ/qcYwzr2zWRJ7+GHY3wnHSa8coBXAn3pvAAWhUroj4
	 9tcF49ekAYQlRP316CWqF6d+a2HsDXLTykgAv0ucELLuFWIPo1DrHfZWqLunL2v2mMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nkkZKXTd;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B27606A689
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B27606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nkkZKXTd
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55d03bfd477so12138951cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797005270; x=1797610070; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0VIvy4XocoFufGkC77z7FzvvIG14yPd5qG7D8rP2K0U=;
        b=nkkZKXTdXnP4ge7ApvYINNzQPksI09UaUM7QFiS6Zgu3IZ3xbOjHiXzeR6uyzaLqss
         OBtMmXhJuXLNJkrklfqk1c4zCs26Yf2m/e5c3tFSFuRSfBSGCDhFBjFFMC+eV5DSqslU
         /QPKpajF5x7shM7cV/P7FiL3SfdjuDY8xXqxGAQIxCREeUCk0BolupMVX/KA7oHmTuYu
         GGC8/HJGNDRVMY6GbzD2YipNMhXW4CFZxaLdwphkQrfvTGcVvFL6X/sjQ8MoIdpvdOhs
         Q/5abA2wddMDyum40t1wNkrbgvI1r65SGWGrhvyf7GN79S2dqr41Sr8MlYl72yUO2PlO
         1iBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005270; x=1797610070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0VIvy4XocoFufGkC77z7FzvvIG14yPd5qG7D8rP2K0U=;
        b=IL9j08UFb2fVOA4ymOcwrRVrGvQAiK39yXq6ecRbebTWPHLFwW+RmMGufobSGSFzYT
         mo3ENZwR+Znj8fkRKnDJwLjAaNE1dA0WFZnxp8LIZANVeW579eKrtmIYqvmzPC+AGz2C
         2upN3bDLkahbYBPd8L3/JAHbLR5wMH9RLh3iURxI+XH3S9e3fZT+Qt+0xbF7Dfo4oSOO
         Y/DTO+6WSCDowi9QrMHunhSTg8SnD39zSdUV/ZY3DuQsg74dq9La5qZM6Q0D2NseM5Am
         jYwm+U4lYEYjLh7MUj31WgmG2YJVbGgNYnjKLhFA2rLv5zSwi20ASZZg3arJwBiR5x9e
         sFbA==
X-Forwarded-Encrypted: i=1; AL+hErGSRE96YT2n7PYbVlm282IGvPTPrKcQrSeUF4jTWYjJ34TkDvLCJc/7FyFxjmv0tWskQRu6e+Ma6dFXLgI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NFhLMEKjK05y0FLMVrGt6fUQpmgJgI6O9SkpKRsVQpCt6x4ve
	HcLK14WmnZBLBCPfDrYXIW7a31v4tv67Nn5JnDCgy1gLDBHESIHWdjV9zi2bjYRc3Iw=
X-Gm-Gg: AZFdTZd2k7vjUiLd5w3t54l6EblVexyliRlq+cATxFx4/aFv11sIRWsFQhYbO3gT5nI
	GmIkbmk0muCsJ7QqApPMWoGuqf6zx28eIT+J5mIXrlMZyqDRzIQOEd0oFzE1yOl6Bel8g7dIXj/
	MuRZJFS+iNC9YUgpKMvJKqFkSj6TuwuQ+HIk0xy8Q/8T/dfOrKPCM3eAAr/3yxiqAccYZrAS/6V
	D/niwEjBFTLNJ5BSVJRqVNYipiYaN+wkHPV8yA6nJB/PqKHgqsE+TcSxxmLcA1fZaiSbBFlvz+R
	yzNwvvgc8Iz5yImAslLI4kvg1UWCCxYxX402XSF2JhK+AgXPCGimeIB0jsHPZtZgKThcON4Z9S3
	UI/kVKJNr43vmirG47+p45VPLElyIMwDmFV4N5vUe8b2rbC+VOEMirMmWR6VigvtOOQZ1cZg9Kh
	3naxWf+xCn+tvagCQBVJoqWGUcWzjmVHHWEPG5HCSTUee5vUcv7yiWVWtNrgQl1MaZO7wQMOz1l
	4jtgGwQaoDGtttJoEmaS4f0qHKZpMalnV8AfrSR1zfqT5hD35V1ybQ8keJU0RldKl5DOI1Q6MHV
	tT3vLXgNXgaclzebZz7Egje/T1beNBUj/Kyh6l0HTwxiKJ2FJHehiq002zj2C6uDHEze6BIzTsN
	gW20mih4eUe3iZXMLmvx/AjEMTMKFO2g=
X-Received: by 2002:a05:622a:1391:b0:55d:80af:ecbe with SMTP id d75a77b69052e-55e990ffcc8mr55099771cf.67.1797005269955;
        Fri, 11 Dec 2026 08:07:49 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f144c4sm24299506d6.40.2026.12.11.08.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:07:49 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc39w-0000000D48z-2sSb;
	Fri, 11 Dec 2026 12:07:48 -0400
Date: Fri, 11 Dec 2026 12:07:48 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Detlev Casanova <detlev.casanova@collabora.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Sven =?utf-8?Q?P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	kernel@collabora.com, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 3/6] media: rkvdec: Use the DMA API to map SRAM RCB
 buffers
Message-ID: <20261211160748.GF2497031@ziepe.ca>
References: <20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com>
 <20261211-rkvdec-multicore-v3-3-4046795546a1@collabora.com>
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
In-Reply-To: <20261211-rkvdec-multicore-v3-3-4046795546a1@collabora.com>

On Fri, Dec 11, 2026 at 09:26:08AM -0500, Detlev Casanova wrote:
> When an IOMMU is present, the SRAM RCB buffers are mapped with
> iommu_map() directly in the device's default DMA domain, using the CPU
> virtual address returned by the gen_pool as IOVA. That IOVA is not
> reserved in the DMA API IOVA allocator managing the domain, so it can
> clash with other DMA mappings of the device.
> 
> Use dma_map_resource()/dma_unmap_resource() instead, so that the IOVA
> is properly allocated when an IOMMU is used, and the correct bus address
> is used for the device when it is not.

dma_map_resource picks specific IOPTE attributes assuming it is a kind
of MMIO, this driver is OK with it?

Certainly map_resource is a better choice that iommu_map..

Thanks,
Jason
