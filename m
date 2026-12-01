Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121275;
	b=IJNCpl155w7ZpLSS6528/ZJsrwLxwzWyIBS3++G1203xpH3Awcgpf6GMLfS7f7jN5UB1
	 azDw1v17iY7fsrPFWIImK96fvFOBhSDfZI+p0tMAjRngQvO+RmF19T9rcjqBvYn18pZ5t
	 u4mOleplcqXLJoC1zay4oAQLn7Tpl2UpNxMbu82Zh2TQWuHoJiM2h1vOVNTBpUyrNO3KM
	 M4de3ZiQcY5RldwpwbHsXppnV3Wmbddpj7GhzIlLmcBnwbp+c/59u3hM3hth3rKcOZA5C
	 hvw+4/f/ziL/ZNLOhf5+k4i/kJA+DkwdnP0f5eNEgANttBdAkuwFFAydrFcCvXIXrXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121275;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VX1S1wnhiIZEYQh8qrKRYHyB5cwwjwX4NqZC+JbjoV0=;
	b=oxLXzNGZKBkRPzUEXyVZxDqatVrijpNFQGyYbFT08Ziwk5svIRHVU64HcqECdeqlltYM
	 1KlcT4XySQqy29acRP7qx9LLXiP+jdwFrHb+545U2ai1jMKDkaE7HusxOEDgVxonSA7ma
	 Nw/LRrh0MZQdaizVARUcYw++dE1XH9zPjiq6gzTXRrrcTUOc6x5nz9U0LVTL2VA1w5l9X
	 ruRz4xDPOz3fDhzx21nBzZpD1RhjqIwfFrcTiQlnXARNMTIUDPOw9noQZy3cywn8Y2axz
	 YghSZ3gtFqVUgDebExHqERmRlH0R0HgzwuyaZpNQI16kjiiZHRo83hrjytwvpNzrBew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35E99606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E99606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 9DFA8240D1F;
	Tue,  1 Dec 2026 11:34:33 +0100 (CET)
Date: Tue, 1 Dec 2026 11:34:32 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Cc: will@kernel.org, robin.murphy@arm.com, heiko@sntech.de, 
	iommu@lists.linux.dev, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/rockchip: Fix device reference leak in
 rk_iommu_of_xlate()
Message-ID: <aw6ik0vXBxSmpMBO@8bytes.org>
References: <20261112021845.1867-1-laixiangwu@cmss.chinamobile.com>
 <20261201074700.1867-1-laixiangwu@cmss.chinamobile.com>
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
In-Reply-To: <20261201074700.1867-1-laixiangwu@cmss.chinamobile.com>

On Tue, Dec 01, 2026 at 03:47:47PM +0800, Xiangwu Lai wrote:
> A gentle ping on this patch, sent three weeks ago on Nov 12:

The patch does not even apply to 7.4-rc4. Please fix it up and re-submit.

-Joerg
