Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201791;
	b=1aAfTqP8iNBLf7pkoxvgq9xeK875Brt2H1hsUslQWvEpDQFUjO00QY4g4A0j7TzJD0fW
	 ONAx2d6SoSJenC/jzQmZcbdPJajm/2IdMe1qYvHei7caC5j/nCLTFoUNDs/0692OFjuaF
	 G4eBXE8UemXM8s0Siva6gKkoywVBCBrEMniVzDyXNdPC4TYdfaQBrfEvDX3m8hudgFaih
	 +yMklDvj5yIKl1zqDzbhSeGfpxTNqijtdpaFZAdx/cmg7Nusc6P0ouWc+6gQ1lLj5d/fI
	 AVHUUJmmLUJP0Pv3Z963ink06RYLxssoqROeV3ThJTuWw285tSM49W5j3zzJ59qGG7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201791;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=d5YBHOEpylWn/ltzQ2kEja4f7t3JBqfkJxXN0nVF+Vo=;
	b=11QM88f/GWzSm5QRu7kyb5c82cqoYHofXvu+Nc4actfW04TKFRjanz5sJCFm4nI6OtD7
	 EW0CQwCd8C6uow/xU98cj+WyMFSQIfJurKnDj13j1s6mUbcPLAy+Uq9ZXkvcbQ+AZZJto
	 xC1tvS5IAnUupYOySDRbXv9lptHcgUJNaQir+KETcyJZf7JjfXSRQUIfrZD7QbqaPERxP
	 ZVZrS1qo6dC6n7kd2N9v3MZUt/BHqvgKQpl7yEXTARLY9nF9Dzj/mPeIlZBLJImF6FkJU
	 Qu3VJXSbLvl1lNk//Mky4FqJ/8pwpKpbD282dLppFF+7Y8pna8omstYC1vlJXo2Hp/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 511AD606A33C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 511AD606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 3BD622459A3;
	Wed,  2 Dec 2026 09:56:29 +0100 (CET)
Date: Wed, 2 Dec 2026 09:56:28 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Cc: will@kernel.org, robin.murphy@arm.com, heiko@sntech.de, 
	iommu@lists.linux.dev, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] iommu/rockchip: Fix device reference leak in
 rk_iommu_of_xlate()
Message-ID: <aw_c9oc_lkawuQQb@8bytes.org>
References: <20261202062923.1037-1-laixiangwu@cmss.chinamobile.com>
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
In-Reply-To: <20261202062923.1037-1-laixiangwu@cmss.chinamobile.com>

Skipping this in favour of

	https://lore.kernel.org/all/ff3f2a5137ae91b5519ffef242837cc7a8abf87c.1796130963.git.robin.murphy@arm.com/

Also, this patch is not correctly formatted and does not apply using standard
git tooling.


-Joerg
