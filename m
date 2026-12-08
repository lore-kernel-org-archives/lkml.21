Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759059;
	b=Hu2SexrVIpWF3MvHfSFBBXOe9J4atDGKtMhe9J/xYskLVGy4K+kBTNPgo5cYrt7OHiXd
	 epltsyuYwqchFEEUE4IimY/JQ6HMFYCS40lrcu5oi3xNl8AcBjZ/I73jLzj6SRMuSfF08
	 1kMjSG1OGTt8BkBhwp6pKGl5WIoac1rplYA/a3LvFSHoRHvI44FAVzrlnSExOjmeZLN7n
	 O87EfaXWtvX1ByoSLRkrMKQmv1jhNLMAS1igfUGMaUUvQA5vzLz46oUxRodcCf7Zxs+8x
	 /tgWbqRO+XAQtNYHbtZmpme2fZw/Dk01zupyX8gI27y6uaa3Zb+P51VExy/7KReHfFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PlzYn/L9iwT+7NQVsxoHlXlKTex9yRkFOZyuXswg4kQ=;
	b=YAHp0p6q8pfSqNyecxiQI1H9jOs95IpyuQx34waE/hkEqIFr3gOMjDck/YgNfxpK+pln
	 A6LJY4MP6HJi5G0q9zUoGOOcwQUwLiohYwqmX0V3ZODU0cd1KosfwrVZtaj5+SzUuVzLm
	 sOznUHBIBDJdknKTHZ7Dbt7E/e8FAG5EaF3rf7SK2XS4fZIdMY6MZPjdLftK1onjcGyDY
	 wSwWR1Ppzq64OutbPGQb1hokXmVTrFqhjqPGCWJaMws4oh+HLH6EbQRhyk+GxYV0zBar/
	 VM5lpHX/RFjsnhjnOR67xqam3urKIB/lONgYKr26ajINwGRi3zxYKlH8AKZWeSccj7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="itNFbdK/";
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993DE606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 993DE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=itNFbdK/
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9213fddb596so2335656d6.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796759052; x=1797363852; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PlzYn/L9iwT+7NQVsxoHlXlKTex9yRkFOZyuXswg4kQ=;
        b=itNFbdK/GGMW/v4uYJMXSa6yGF2VBcQFI63dI5BcsOl24nAaSbMdqZyQlyoH7ew1MP
         cNVV2wAm1WyCtpJJgC+0M4KSvgOAamuGQRESOg1o9EnJjD2ll7uLFX/m7E6Sv7DPdpC9
         1/p2yhzKFiZztGH12Rc0wKBFTxrE2Gf5mhug5O6qSkyCCV3xCCX/lCsukg6FNMLjWfWb
         zcYSThvAJN5wR9XNxYzNYO1a8XBAzNvyr5dk6jsQu4etbfk5ZZgPKJXGVlLrLM5C7e8M
         VfZq8KwSQVguqnhpK04u1da28ky4ekhu869XaBh/VDeD1ShqvqYoDybOlUB2kJEIS3Zk
         g+GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759052; x=1797363852;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PlzYn/L9iwT+7NQVsxoHlXlKTex9yRkFOZyuXswg4kQ=;
        b=WJyUQv5GssJWGC36RpZVCjoTucDXXp0AOYeMcvGFJPZTg/K72WNn/qGpQBUQAMzdEn
         3ubgOp7KVKdxFOsTqUYOjS4S4ocEcIKuz77+eoj0g3UdwOCAsTn5lMcBwT3/BoThs8hK
         02DlT/4wLkEb4LfRUxnmeNvL8ZjZ4cgA7LkSQ5y4EK4MWTgGg9dE+DzTWir/kqINFHYC
         IAhrTOKexlAdXk433Tt1IA9bNIjZgwUdH/X0z2RF2xjlX5QZuPacn7tiy/QNrERImywN
         ToCK3OE0Jod+gqfyTbSoM7+4HVVCquPHyRNq+u03GK8sVgsnQyy8SJYAmLnLUtCW15Ap
         Ga8Q==
X-Forwarded-Encrypted: i=1; AL+hErG9NALxJtv2qmR0Ts2F8TxN5wFHenycj8ivaKwVq2/69zag5J0Hy9SvmXv5JWMPIvfTSLOlp4OQkU4kYjw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjAaOED+yl33ioynscZXP0ltePBMn+EVcSIxl7AvS2Pff/b3TK
	f7kbpBVFGohEPt9TXZ/MYMP+KBIZwjbWDrn8HxbmaAA3nhBbr/ga+uK7wCsg3vCf5nZlgAnH8mq
	5tDPI
X-Gm-Gg: AZFdTZfhAPkps/5R2HOZmu5XDq79fBnYX8zqYpf7NEK5UOTlRMV4kmKl150mE5GPowx
	fMSrFY9a8Q+RZE5wWSTJ0pzbHTv4n22PDBHbx7bZlT8AzonFh3pFKSXxvxholufel58qra4IS79
	rIfPQ1rgvOJrXXT0fS40xhM56Z2L7O5vi2gNl5mp1aX8UqgdLHEiwLdNHdhE4veYwhByRkSfQSp
	4RAoen/uscM+Q9ljjMUmg3ia9Mp5GAQJGroMqZGVmTvnSMQu4Ts1K3bcrjG1puihM0miREyfX8s
	/ZHlbylKF+kdLQkn2+m9cjzNVMUB2BCtMZ0Xtji+/xLffhS9miDL0Xp/wUzuW51yQ85MDQ5gQrt
	mLJuh3Ywk7VEZI8i5KjMV83ZXuWhEugvZbWvWCUd9mOKgnz+l7+MK2tu+HjRbPBbGQ8Z6m7lP7L
	b+5WRxxSIuSQ0/toioGshO7DsUp2S12cpMHHdFIokqispCpgl8XVLdD7gJE8fCU06ByAmCsTNmN
	J9oAs26k5Ou9LuWQ5RYPd5N67Nyy3jT/BA3Z7V9wzcm8NcOCvjpgEDL57lcZnzdmwobpnXMeoed
	foH09Inya6GL4+NO2F08qoNzWRF6MWUBWwvhpWkrKCrQRA3g6/ocx3C5V+HLxNm/IOvET5QZ5gG
	BjSNarPK7
X-Received: by 2002:a05:6214:3186:b0:921:d4c4:9e6b with SMTP id 6a1803df08f44-923c36e16d5mr2594936d6.58.1796759052561;
        Tue, 08 Dec 2026 11:44:12 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318bc62sm2269136d6.40.2026.12.08.11.44.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:44:12 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xb16h-00000004fJ2-1Kag;
	Tue, 08 Dec 2026 15:44:11 -0400
Date: Tue, 8 Dec 2026 15:44:11 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Robin Murphy <robin.murphy@arm.com>, Fred Griffoul <griffoul@gmail.com>
Cc: Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
	alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org, iommu@lists.linux.dev, joro@8bytes.org,
	kevin.tian@intel.com, kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com, maarten.lankhorst@linux.intel.com,
	mripard@kernel.org, oliver.yang@linux.alibaba.com, robh@kernel.org,
	shiyu.zsq@linux.alibaba.com, steven.price@arm.com,
	suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com, will@kernel.org,
	xlpang@linux.alibaba.com, Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient
 contiguous range queries
Message-ID: <20261208194411.GZ1074888@ziepe.ca>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
 <20261208000127.GQ1074888@ziepe.ca>
 <cf60d065-df45-423a-84aa-f765e10c0a4f@arm.com>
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
In-Reply-To: <cf60d065-df45-423a-84aa-f765e10c0a4f@arm.com>

On Tue, Dec 08, 2026 at 06:54:07PM +0000, Robin Murphy wrote:

> There's a further idea I had in mind but didn't mention, but chatting with
> Mostafa earlier apparently he's been thinking about too, is that for
> iommu_dma_unmap() and probably various other "do the thing for every PA we
> want to unmap" cases we'd rather not have an extra walk at all, if only we
> could give this same "walk" callback to iommu_unmap() itself, to call for
> each PTE as it's removed. Plus that starts to look quite attractive for all
> those partial-unmap-failure handling cases to be able to inherently know
> that they have definitely done the thing for whatever was unmapped, and not
> done it for what wasn't...

So Fred was working on this:

https://patch.msgid.link/20261111185931.94882-1-griffoul@gmail.com    

Should we try and focus on that instead?

Guanghui, I forget your motivation, does Fred's approach help you too?

I think the API design here is a useful one to offer from the core

+extern phys_addr_t iommu_iova_to_phys_length(struct iommu_domain *domain,
+					     dma_addr_t iova,
+					     dma_addr_t last_iova,
+					     size_t *mapped_length);

But with Fred's version you wouldn't need this.

The upside here compared to Fred's series is that it is much easier to
retrofit iommu_iova_to_phys_length() into older drivers and to provide a
helper that uses existing drivers.

Jason
