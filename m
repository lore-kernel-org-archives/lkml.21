Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618181;
	b=ESU557Anrf2EebiRiGGKZQmxLlh6eR6jlVYuI7TSCCKzwyKyCN/ILQ5E1MGa9l++rRkj
	 RsLLya3ttVHjbF/1QjVAhsy5Q+RFCayq34EzPxt3Dj6Bs4T2kJldf6WIlr4GjtgNsCGWK
	 MWEtqJmrx9rVw1bUmZrbq4woKCl0GSP4qrZ2roM9zsvbhzov37Gm2eTVX4oQdjOhNfFot
	 tAahxUmWYm5wWm16l2BD/rQlEpvAwOLakfST/2yo4acIHXU1Vsl5C8UWjiC5c7fQpQL93
	 19aSwcryb0jgsyC2cl49kIjWULf55Y4Rc6Xmnp1kTUADbFrM4ctfJSSUEiUV423mRpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618181;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=KY3pVBZH+RhnKbLSipX99WyXGWVEcghaleDRPavEyNg=;
	b=XO9GF27sjT4/pf2bMlouy1+6C3TClluLCI9hRdWieKhOgH8GtruLNBeat7DgdNmNDUzc
	 IaykLXRw1yfPLiL8kf47SmMHcSxDLoYOCdqr2h5XwcZJMQseVvzP4GDnEjurrP8vPOJeL
	 6nDq6WnIbhcCjlAJ8GoVR724ONSPszK+henAxpaAUzzrA1sUnE1jFB9rIe+V/dlmaMuY3
	 LjvaT5+K8VswFoaACplrruYYdU9gPb9Hgwwh+ZdbiQycneNmAWJ3R/6Wgfqvl4xv1h0n2
	 i9AdXR7u+FbSJpkBYQgwAME7SinGmdcBRxaul/5OYAORZ8bWBULX6WT5B6jsVhLL7Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=104.207.68.11
Received: from out-93wp-a11.jellyfish.systems (out-93wp-a11.jellyfish.systems [104.207.68.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA85606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA85606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [185.220.236.198])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jzjQn0L23z2x9B;
	Wed, 30 Dec 2026 08:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798618167;
	bh=KY3pVBZH+RhnKbLSipX99WyXGWVEcghaleDRPavEyNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=X2R573UY3Gf3ixWk2sxW49VPSAKj0isl8sBZC/lYNdslGhUnbDhW5PkRlx/CgEiHV
	 4WB+ct/4beDm09zMbX9vpovlchTwBHpSYy3KTnw2MQnkrxn/hkWjv3CNBjowEmdw78
	 ZK9WrC5dXKdxXuOryQCfYd1PkmgcfPVG4NZF+zw0sZQHxVmpTvGrfCDZQo+03R7Zrq
	 1TCRQOZ9r8H8DvWAJYYiUsbD6sjQamfq28Fedcr99Y9sP6zcQ7SYbIrsRDYsR1KU44
	 rGfqYRf+6uLo0BlX2osP1QScRcy9EoH0Q5bPkJvdt0dC3KpCKCw1niv6IGPH4eL/t5
	 pZSp+qyhCllcQ==
From: eltavine <me@eltavine.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Yi Liu <yi.l.liu@intel.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] iommufd: Validate per-area alignment in iopt_insert_area()
Date: Wed, 30 Dec 2026 16:08:27 +0800
Message-ID: <179861789050.49394.12561425512647990223@eltavine.com>
In-Reply-To: <20261213150656.13514-1-me@eltavine.com>
References: <20261213150656.13514-1-me@eltavine.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Envelope-From: me@eltavine.com

Hi Jason and Kevin,

When you have a chance, could you review this alignment fix? I'd
appreciate your thoughts on checking each area individually when a
copy spans several areas.

Thanks,
eltavine
