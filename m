Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369734;
	b=gwHbfFosVG3HpuN9uWGUQfnFpB8+6CsM1RTUN6KsJkg5tMZ2FVXmonMHz0m3UMRLte57
	 6tZMbCvaaKMMa6jMUzm0Ox1/UHkshMoSjxkgOevnirhEnW9vIQHGEG/n57afcTk81RIVl
	 D81XQIPUQSjjrC5bNgB0ho5X/eV+s7fth3HYAFgBqrXMObZkObKPBJVaBkFMsqRYadtel
	 UUtjHW4+PdPoY/qA9iwtJxnEa3b1DDUiiQBcg4Nuc+6C6/QNBeF9IUyLJYcB47+KGTDwu
	 Ghksz8O9bKDJ0PoURnbgCwrJMDuxu03GvDB3tbKfBIL7i1ugfaSq5iMxpN0Dpe//2Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369734;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=k0VmuVurNichrUBsGIXW+XsogTJr2IfbWD7Uvwqw+AX3vpTNxL2SS/tJSYZsKSpUE1Ji
	 06N6nEM1TRFaR1LCxHRse/NlUof4ee5oHC8AGB15ju5O1y3/6PV5negLwpUbdiyePIPca
	 S6X1oZOBr3U7C4RwKt4dcVPMEAlrwkdY9CW17pgEwr/c6Vn5jU4gcyMWY3jCgyvB+wrqA
	 40AZxtg8gbqspsY48FXfUbNL9mueg7ktAmi7l9atmyjJc6eMypybhlDW1ZoCIBzkc2qLE
	 F0K1S+AIzyJcwp+V1a38xGwRgSyLQKkW4zq3i8dUo60ePbNj7p19B9rsADMJkevNcDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B664F606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:35:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B664F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id C6579244763;
	Fri,  4 Dec 2026 08:35:32 +0100 (CET)
Date: Fri, 4 Dec 2026 08:35:31 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Joe Damato <joe@dama.to>
Cc: Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] iommu/dma: Skip iova_to_phys() on unmap when unneeded
Message-ID: <axJtNwKsJXU8MqUg@8bytes.org>
References: <20261202153325.2819538-1-joe@dama.to>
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
In-Reply-To: <20261202153325.2819538-1-joe@dama.to>

Applied, thanks.
