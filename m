Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113985;
	b=LrvfD1VXWMqT7hRkNB39Om0wb1pje3PrR2HfiMKidmOe18wT0RLO+MipuS9oHJJyNXPD
	 XPcdH35x7mbvNrRkHVUlJI1qNNEb7BTF6mu2q9oFDcms5Abn7RRB6WqNvi04dihTlMkcW
	 c/jandbanE7y5p/EUy42EyWTYadwhveMO0xDiRNG/yvnFr5bmFgodzumR7bPcwnry0Lil
	 jTlQaOZ7rulIxomIDvtTbxgJMBF976n+tIRRyRCfGJGSwuGDBeGpaToiSZfnJCTCsMkkk
	 S3aUxqWRWyh+wrOT4d7gKygmczKoEpCSKHYgSpcwE3v2BN0gzzygjnZMC4ga7hodvnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113985;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JSGcfHFWTUOX7tDuhU3xSTbargcRc2JRWr9dIep0mCc=;
	b=vZF0oX06ums+3BVt7mrMa9M3Poqf9dYJdcmZgied8P1/r3mxynzxzGwXpJSPgjOrv41u
	 MWI7TwFMTNqjzlhgNiVV2umloFukPEo+oq4f476oNOwD/nMrGf3e5tNOL+MnrTot3+Sbf
	 6lGwZrWN4DpyRMrvsfXXJqpsuJLhvnPm7zXAAWxydNFoCKDaRNg3CIumz8AFGymTLy2uZ
	 lP133SXv5IQdzydnmykCBXQOirLG7NJ06uQlPmJ1sI5EgaJpWpxINKsLplal7JExJeOh5
	 E6AXWIKGm0JPwNJcgKqK4aPKW5QPQncC0gPEtbf3838QsoL2VkUeGSWFM+hVyip/4cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=YV4hsTze;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=HA95p5bT;
	arc=none smtp.remote-ip=104.30.16.101
Received: from bg-bab.cloudflare-smtp.net (bg-bab.cloudflare-smtp.net [104.30.16.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E325B606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E325B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=YV4hsTze;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=HA95p5bT
DKIM2-Signature: i=1; m=1; t=1798113984; d=exposition.systems; mf=PGIxYXVr
	bDVvYTQ0d3k2eTZmbDVzZ3Ricmo2NGE3Z3g0bXI0dGxrNTdjc21rNHhsZWRlaXFAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5v
	cmc+; s=cf-bounce:rsa-sha256:KJkXORCv6BFm8dD9uTXcULRXMPnuP36DlvWevYjoSHDF
	Uiha8npN1E6Yqs/iZkj5sxbIXYQXNUDqDnDffT+/yu4UyOy2wlbdtC3t8BK4JVEO+tlomHBr
	vchpnDfYO1Gr1X87+/eOY+rpFnQmniradxdMJp7abPZH60AIsGxMK9VNgJHZQTfxjDxICViN
	MiGcOuHzV3VFUkebMYXidXSwuXs97dKuRV9U3+PRommz5HNJW2nKhI6KdcTfC55e2pXBqWna
	eIQtGyPKJdMsPK+C/TDDUNsrsE/rrsl6Hm+gDSOkDrHK6jfR5RTukTvhny7CFTdnxW+g/Y6o
	fqXb/gJiSA==;
Message-Instance: m=1; h=sha256:uFPrH3hmnm6wr3nqDC5TBhjtNQ2SLKmLIZA8A65K
	g80=:JSGcfHFWTUOX7tDuhU3xSTbargcRc2JRWr9dIep0mCc=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798113984; x=1798718784; bh=
	JSGcfHFWTUOX7tDuhU3xSTbargcRc2JRWr9dIep0mCc=; b=YV4hsTzeZDlkjuJjOGekvi9KnlI
	hFnmZ5yAxk56GjMtoacJu0Kwj8HKDAAU4ykFJmOGOUdfu5NvWbuGaq0bq40a2KBD/w4acUvZxbQ
	NxOCpuPUI+DomJuF5x+ti1nh8IPldhLmtWCqQlg2rMNliJyIlxMIwtKMni2emlhOs8OyYzDo/zd
	aKkpZvfAqYUcMEw7xno8dVX390wsrWelQRzYuItWJx420wqijsBEgzYqB0dHNo75y9d/JwaaDX6
	6P3csEO+WvS4zarYPF1Qzy8Dfr9WCPOeZ+kRxUpOCyINVhhUQjyvTnMpGq3KlG89FXKp7lxjeiA
	VTOMUxLCiDdgLOA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798113984; x=1798718784; bh=
	JSGcfHFWTUOX7tDuhU3xSTbargcRc2JRWr9dIep0mCc=; b=HA95p5bTYwTGc6Pk0U5yZ/TPYk2
	9VxBODFsT9OXwCAQTsGBR/kAA6Q6aX2gMu9B9wq6TJzriiPK8GKlsp7wbALh9d0WWquCn5pFmsK
	pPSvVO+iVRzdI7rBdqIqBm8POeC4HkOplch4v9kFmy5qBig1jUv/hQH/tZGCYr8cDzFJbTi9mbC
	3LquVSwqGpG77i+Fnl7fDDoznJgwOWMRkCVoqXkJDICf07yeKqUxenRz3LMgCZv+GNfOKCnCG5K
	MJmcKdVJzVN4APUZ2ZUv4o7QtMox2CbkUG8JCf4LHgSOA4L81e2g12dXlV3bQrlw0s13jsESb/+
	HS5nM9wc/apfVPQ==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <0HoznlJwUOOYXyI6MmrvIoDjRyLMZXRflHdw@exposition.systems>
Date: Thu, 24 Dec 2026 12:06:19 +0000
Subject: Re: [PATCH 3/3] md/raid5-ppl: check entries_count when loading a
 PPL header
To: sashiko-reviews@lists.linux.dev
Cc: yukuai@fygo.io, song@kernel.org, magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <sashiko-outbox-287169@kernel.org>
References: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
 <1qwEloS3Rx5wjpZcMUa4EVw8u0vcrlzyf34p@exposition.systems>
 <sashiko-outbox-287169@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thu, 24 Dec 2026 at 09:58:50 +0000, sashiko-bot@kernel.org wrote:
> Moving the entries_count check right after the checksum check, before sto=
ring
> ppl_conf->signature, would match the bad-checksum path.

Yes. I reproduced it on md-7.5 with an external metadata array set up
through sysfs: the rejected header's signature is kept and the array does
not start.

v2 will do the check before the signature is used.

This reply was drafted with help from an LLM.

Thanks,
Scott

