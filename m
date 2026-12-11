Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971811;
	b=d3aDlfuvpRzFYKYsSRM/vYDnLiQeIfzWmASA6Pi032IhhlWlGavhsXmQK64cKfpwdJYx
	 p6UzEvhnbwe/GeRJTEKllG0MezcwacMlTrOWtv2AO9/Zj9u4b2kCx7elFzE9jR4usr3Xp
	 UM5m/4EqMxSTH5eI1f7ldk+Uy45y8wREgVo8E2ORRN5a2NA8PTvTsyFSFezOPYMQC03sC
	 qE0dFw6MlDb9PzR7nn/NLxZo+hNGxhdJsGFE7fSTJabp+HIxJf2WeMJLpMJiIv54E+MOa
	 rXxMXuCyh/1PnVmYtbKbMAsMiPgK9KEt+LiFPLFScYwFZaVpBL9HrsIGJec8oi+R1Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971811;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=XGguZxNV8/i26Nal2/JoP76TMfz5zLAUf/Gfv2C1iAw=;
	b=HKeXMLkQOu5g/4bFB0gx8I+FVZtGVeP50SaDiOY3M+Wg9RK7H1O/EsO+pDNhG860mCIW
	 8IznEzcwA9cUgN79cx3RwmOAD9c2UBZ86eDr0C/tgxyQ6PQbQzOEaGkdSKN79ZMWt/fd2
	 /gt80WAG8u9IgRyBgQnBFri7xm1r6evGubQWPhq5B0ANHX8b4RbYYtpnBjh1IdZ8bwYaS
	 viaoiPf8OUFS5f/LrnY9gC53C7GYy7P8Er50Q+JM7X/KdFjnjPqSEXduu1UQhrCvux/X1
	 WqBtmmCC+FhbmrXQ4wNtthYM5ZtsYgrOptr6PW6gKtRhFpTjdlcz6FAAcRxQ9V7fJoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1A2606A699
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC1A2606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 9AAFF68BEB; Fri, 11 Dec 2026 07:50:07 +0100 (CET)
Date: Fri, 11 Dec 2026 07:50:07 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
	Jens Axboe <axboe@kernel.dk>, linux-nvme@lists.infradead.org,
	David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
	Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] nvme-tcp: stop sending after a truncated PDU
Message-ID: <20261211065007.GE26950@lst.de>
References: <20261210192717.31744-1-mason@kernel.org> <20261210192717.31744-4-mason@kernel.org>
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
In-Reply-To: <20261210192717.31744-4-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

I think Sashiko is right when it asks for WRITE_ONCE here, but otherwise
this looks fine.

