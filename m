Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744668;
	b=EURkD4LYmCZL9TVA2n/zssZ52DjHPtGZzbRqqBC2CjCGAcsjDBaeqnYpsXKMon79sJva
	 4tM6uMuVrj0mjHvLJ+MNv/dKWEo/v2Ybv78yXmH61j6K+MRrhVIN9FhWqJrgeI33ryf6X
	 4YOq8nFUw73mcTRYIbN/gNTabed2U62fWSVy3oqsBWAl1plWzt15cFexLgYdqJI0b2P36
	 9lJ+IRWhLzZt0/YsTFAX8asWkbQxlSNJU6jIMj6kVLAyq4xXOEVog6jDu3BjCTmF6WUBn
	 3zAvKKPrjfELdy2ajmuD5AKG4xzI8YH/0ABtBN4W4/RWYZxG+n29AFWBm50wvgI013g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744668;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=fWIo26ImMPDm+quwG8uT1QKqWyeYfnqJBr+O5P7idKE=;
	b=KMHIbBSxuPw9qAMY7x/fwNrymINEh4MKphk+6F00nJD/yH3xx0Od6z63GBVKvQM+ajMU
	 jmSFotI794MAOTyjNDdwfsonvlniAy+FyWLLQohKqof+PEPqYw7rHoOfdDQ1mbNN7AKQA
	 7cYVkByMV3YGTVVXZMH9iHUuLi/vvZeoZQC+hMC72HRnlADQZrPHob/rBtiK60K1ijtJn
	 j7b95PjDMkkqdLAqCoWpcP/gq7yccDZWCw/qKWxCVhHQgSfZopDEvA8OrrFpeBcHb/YW9
	 pLVwikYzSD+gV4AFA1o56+7a2qvvMCwppOpdbXHrpg6QJ/7GKDu2AaSFX7UNvDxx0iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZyIdaTKr;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E147606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E147606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZyIdaTKr
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id asDvxBcxRVK9UaxMix0pjo; Tue, 08 Dec 2026 15:44:28 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id axMhxzQeMDPUgaxMhxsvVx; Tue, 08 Dec 2026 15:44:28 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b1825dc
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pcl_BSsBmK9Co3tdVogA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=fWIo26ImMPDm+quwG8uT1QKqWyeYfnqJBr+O5P7idKE=; b=ZyIdaTKrFieYMjsgIrCuTRUBJm
	XWLHI1FYhdpD8k3UvCD/2nIhBCOgp0M2Rii6uNXF5QOXt8jog6bBpFko3yhCjEipbUDwp1PeFPmoO
	RO4B2ce9pONzNF6NUDR7hjf2GLytuAmfa7lSVKUG/o3Gl2y6Kf6SJRLmyLKrj53TV2NxW0yQEHr10
	k9kybGeD9SYLfBqmT1FE6SvplidJgn0vevWCk9xGpWJH25r8EpAwTDH68lFe8G1dMGzN1BEK6VbEx
	yrusgsAp9cglLvX7MpcXJBqz7JqKtGFKx2gYd6AZNTH+tZ+bzALE4eQOjskq9cIx6jMK6Hvq253Wy
	Jam6E34g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:33122 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xaxMg-000000004Kw-1tK6;
	Tue, 08 Dec 2026 21:14:26 +0530
Date: Tue, 8 Dec 2026 07:44:25 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org, Maxime Ripard <mripard@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>
Subject: Re: [PATCH] dt-bindings: watchdog: sunxi: add Allwinner A733
 compatible string
Message-ID: <11fe4660-d453-45af-8530-45c0b3b09189@roeck-us.net>
References: <20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog>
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
In-Reply-To: <20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xaxMg-000000004Kw-1tK6
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:33122
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 42
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfLoS+jwdf4qMfkn0h+Fc0jTi2kEyvETdVkkdanR67PwIbwubkVP5ZZYVx35VSnrqToWTGDLBzHG5DmghufO+6xhYZ/YDOab5BL9ojr/mqcZ4XCPKQOKM
 trrTrrS5t9M1i1kupLhpPf8WTyXNSJVv2glE6IC9BnDpTvvV1xueV3IfO5u73tH2CV1NOX1UbCs/kn5EC3yDaVmmhadAvuSH8N6JWEQC6lqZ0rIZuFwymYAc

On Sun, Nov 29, 2026 at 11:21:18PM +0700, Nguyen Minh Tien wrote:
> The Allwinner A733 SoC has a watchdog compatible with the one in the
> A523: the control, configuration and mode registers sit at the same
> offsets, with the same key fields and timeout encoding, and the same
> choice between a clock derived from the high-frequency oscillator and
> the 32 kHz one.
> 
> Add the A733 compatible string, with the A523 one as a fallback. The
> A523 entry is already in the list of IPs with two clock inputs, which
> the A733 watchdog has as well.
> 
> Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
> Acked-by: Rob Herring (Arm) <robh@kernel.org>

Applied.

Thanks,
Guenter
