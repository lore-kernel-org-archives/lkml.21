Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006636;
	b=VxP7Qx6V1vKhvN4MwINM1/GVGXYFjIQGA1ItMr8O+fOptTkPr1FNf1KhDfMQuGunldrF
	 FMt85z3fmSh4OfftxZs5QKS0sjLF2qMqH3gcKAmnrnW9MUl42mQM3ML0w+gOf+NVuF0dM
	 biAedM8JXm9hITD2ZuvQXgn6skzzImK8oZL7xqKpzHc7SLQS8jlKRyX3qClHwSZ2PfBVu
	 uvjiAG/Z/tKHTcrYhBFcAc9daY2i7iO0JGbGDfUXlIg/gkOS4DYuvUaDKIs3Uj3JPa5q+
	 M/9LPNNDS9wGi8giv3loYrakJmUb4FHHz2ohMvkaY4p3VLVBidts0aeLRGNMvE/8wig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006636;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type;
	bh=PrxvDykbv1e5qZrf6vJFCSdEfUTo9zKcyx8qsf1lS4s=;
	b=Iet9okTz9rHopYaUDf4S++M3oVp2asvebIoR0/lXGoqhIGmy2f4RBNBJFf5H3Dr1fkAD
	 IcYSosKJ8uBVVF90MDAfn6cYSQMQ42dnkKFPXhXNFLQ35dJv5SqExoqa69xagjpUvj/zw
	 VN30bFP5zrycyhX2YG74N0q3ZtuLjqEjUpAmIrQYXtFRSMNln1WN9skqbU7sV1dIBEEfc
	 P+IHQ0lwIWVajr1Sf8SR/RNXtdngvP2jN4/VPpHwcOw1hYSblFR6TXVYKDPQPHFLqxd77
	 F04hRR/EEaqwipxsL21xDkYgz4fcoreB+ho5wemDydqS7r8Q2IPIFW8hzN+29ZPxopA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=rR0yqCdT;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60E9606A325;
	Fri, 11 Dec 2026 16:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60E9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=rR0yqCdT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1797006627; bh=PrxvDykbv1e5qZrf6vJFCSdEfUTo9zKcyx8qsf1lS4s=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=rR0yqCdTXNukFG9/HwwqDXCOfXAjUN444dh5aAcAXiArONDNZHyMhjQlLSbFRYoy8
	 9dEulY+RkSDNp5ZOPYEsmQWl+n7HwToK7B9BlYJ7qZqiq4vtUrnqmaOvaFopqFkVvf
	 z8kYdAp//ouxjenpeRXCWtzXkC0Yiw6BIXROhwKYX0KGcKiNmvOzPyyLgzvABHrjl0
	 4AZIfx5Ap5cubyaA00C2zxS1epODminJrzC5aW7zdAVzzFX7uun74mfrGx45ZBUTOk
	 iJizHIYQPkLWuOPoXrcJWzi87GdcZKKxcDY2RLZMpDvT+GqnPDP5UKWBqsoYAqXEjd
	 Ymn20KurxjamA==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Benjamin Koerner <bk@simonwunderlich.de>, Felix Fietkau <nbd@nbd.name>,
 Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>,
 Shayne Chen <shayne.chen@mediatek.com>, Sean Wang
 <sean.wang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jeff
 Johnson <jjohnson@kernel.org>, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 ath10k@lists.infradead.org, ath11k@lists.infradead.org,
 sw@simonwunderlich.de, se@simonwunderlich.de, Benjamin Koerner
 <bk@simonwunderlich.de>, Harshal Gohel <hg@simonwunderlich.de>
Subject: Re: [PATCH RFC mt76-next v2 0/2] wifi: mt76: mt7996: spectrum scan
 / IQ capture support
In-Reply-To: <20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de>
References: <20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de>
Date: Fri, 11 Dec 2026 17:30:26 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <87bj6rsrtp.fsf@toke.dk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Benjamin Koerner <bk@simonwunderlich.de> writes:

> This patch has been tested on a board using the MT7988A SoC and MT7996
> Wi-Fi chip with a recent OpenWrt kernel (backporting took place as
> necessary). However, the patch should just work fine in the normal
> kernel tree.

How did you test the affected ath drivers?

-Toke
