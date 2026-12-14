Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240670;
	b=hQl299HknioHr4lrpOs6tdbafJhWBfR/ldjrX3AcZKubdfxDk19P2HtihdlHGV1oMbKC
	 6esJ3R8hyc8yhFMsJTnycfRSTd9qYiLIgfQgYX4h0M2KJSVzbseMUWFSVmpdN7vIcZInG
	 F8hyvlFtpk/OLGr8//4DSMaFSk1tS4+c5u6P7hddJ86gTZe8LE5Wx4Pq5W8vqf1L2p+Ah
	 DuYghVFYG05rr8L1awHLIUbEkbZInDiDArWe07wupgzT0PNbmIJpmJY4LCUDQNZuFbTFi
	 6JqzwL08eiL9iIYEjNHZcbhXV5+8XxoQpVBz6Q+BJvDtj9+G0hUC65qENpwg8Ky55mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240670;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=LErz5fhG8aAo04VUMoUNcoCmTy/N46xlU2Ua1M8JsgI=;
	b=4L2Yc3PoEZbFgWKNpceXGtGaBCQbB1bwpeVfD/aWJ+CKYS3Axb/RVmNp9c6Xk46U/+HL
	 aTfHKrD7dPRJqNIzUI5CJl3AKs55dNlCQVE0LCPbdGQMEtr+aAaECpuTdPrvQjhf/VDCf
	 7O1qnFQPYmT/oajL0SI3groDKlyc1yPhD34fY7sUKeD+zyaKf611weWkH/WIqp9yleRn7
	 ZoMqvdhKH++wnR6vJ5kO8u6n17nALecpemGWCO3fzeJdJox+z0Fo/7h32w3ktVKUQNzt6
	 V3tDjH+Bqr2pQIRz3t6AAyTE2AqUsC42e4HUcDQqqx0UAvc3OQwabIragATZtXKQU0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=KnajnVHH;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=x9CcJwmK;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A66C606A68D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A66C606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=KnajnVHH;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=x9CcJwmK
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 81F307A0058
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:31:09 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 14 Dec 2026 04:31:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797240669; x=
	1797327069; bh=LErz5fhG8aAo04VUMoUNcoCmTy/N46xlU2Ua1M8JsgI=; b=K
	najnVHHj5hidkOnumrEHU+xOOIX4hQSL4aGBOhaq2SLphwi560ZayTt71ZNHNRtR
	wT5kpkvb/FUyTCQRsVv6bKUlq1pJiEII+7mUrNVg3X48zXElxB1nbkfRK7qYAOz6
	rOvS564wg/Ky7IsieAssMZ7PIWbNwWm7VNOnKpBtoFAntY35DgaEqesQDtIRvGDL
	iucgtq6kvxMUk5nazkxy0DLRoqgTSLOvZR2pqinkedtYcW6YSYoc9US5wOfbo2RO
	huffBtRLbrNJ98DU64dJ+/rMQ9aCm/vh39POQvWW8VdfTpv1G8YFHOxbstNCgXL1
	ddfBLqIDRw9L+2mZjuTOg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797240669; x=1797327069; bh=L
	Erz5fhG8aAo04VUMoUNcoCmTy/N46xlU2Ua1M8JsgI=; b=x9CcJwmKp22pARsGq
	2gpBfwxbUJ403gP46AoOVK+YW93Hk9hU7WrPHxY/0ZfCBkxytFTeRC2zbjpogUVE
	SnHiqcoFcW8VHLSwOoFc8i6hNurbp5T/0WkOUPWKx7R6adWYAcHUM+MIBRi6y1c7
	HLdZrXaxS9ZJxDEBj0YjXMQTMoxqSVo7a9CBPXKq0zurBNayZmeTwWSXi8JMkNzT
	C3pezmhJxPB8cqReZbu3HYVjHc5dSCteUXyNkN8wcyok0x7jfK+QzizCxS7peRWR
	vmhcqrQqA7M01YfsKwUm1F3Ue2v1XrOzlhIvGP7eOnImRnPBFEkcczn9KVA3tskc
	QvIsQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797240669; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:bDxFEeH1XrxwPppdAgtWRpLfDEmi33hb6M50S1swQ1p3qi8
	xlpQuX+sjXxYX2X24RDqEi0ALEy/ZezBY7Qb2ziP6FnXWowMc3hFTtFOsbfwFX9O
	G4tgUKwgCpq1J6VvtIvO72uF/h9S57FY4UZ1Y7mwL/NleSChDpZR7Py6Nd7mFXsN
	2IiehISsqUfc/ZjViup2XNyU9m2hrykWyonkufHDf+1ZF2ovcASu4d9vwh0dAS86
	c58rXk0cop2fZyEnNaqnClQ6i820gZw+nYP42XtjoJ0iixT+eb8QXZUvwGzSMFsc
	dfOIQBl/dvWV2miQcpBRbKFJhXnV+tL5jkb9trA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vqSQNN0fsf8NHll1xAE6rG2TEjX/2U+mUBUwkzfyr90=:uIldplHZiMflDFhZ6NkwJm66fRHPIFf32wBGtmMvrtI=;
X-ME-Sender: <xms:XbcfaycJ_apHyhU5dmiPBt8kE7IPWzTxUaf98el4DyvsrNP4doYTgg>
    <xme:Xbcfa8Vwe3CmEH1SlDPqW8ftQTsH0wfpdTHF9kqZTYqQdNwC2dP9O6zhXqtNwUoG-
    hgM90vf3nNnrvHWhpMQXGQmGijXU_lGw1rB-ZoM90h-3185C2oaIeL9>
X-ME-Received: <xmr:Xbcfa7cLTwXW8yrwld8wVxm_27MjLDezBIFk-co1luAbScQCHxJ-GM11eQ7iHqVve2-5jNDXdtvnMQ-u0Y9zD1IaPKFEWoZ9TikdC78x6j-g>
X-ME-Proxy-Cause: dmFkZTGXnH0XHwy/8fqUXpARgYUhakJ1c/1zfk+dZ6bfwgxRV8yPqC3KutmW25aRhj+d7N
    F2g+GUbI43nkNPHVUP5fLIJyRTe1dkHSpiC3SPnTbLmky7Au/bGRllM6jE/hwfq0uH4AIQ
    Xj2/oLYNSoqAZUnEiaEfD2+HVq0EnLCYM09jRTHTerL8NS+rzgGi6yRAS7ZnmUqT7IZKAg
    S0tG1HfADcBeEbXioe9NyZxArNxSRloqmjiE4rXl/poWrF0IOc+Ok5MzApWV9DR9QhUzYu
    s/z/ql6XTLUe9Al5mOKOx45dO96EdfMDdJ4BJw7EI96PVwO3CdpWp9TFLH7v9UufajrFXT
    LGKPc7cC0mLbhLhH0pgBG0v4H73fmGOUE5Ukrrvhj3Uauo7VJ2vSNgITgfmG91DUrPGy/I
    t3jMC8hy2hhaQ43aQsKZm96qX/17OtGVoUetDt5qAJSZvTzUkhFY2MD+devVjJjCK81KxH
    2FR65Kpc2kyF+qxiVR8dtREZn9ofp/wrF/SzUo5zgWfVRGLMPFiKI2x/b5T53dHq7ytPyu
    XnitD7r6STU9HUTVoJgrG3SndZOxXMPUEtcGUlvALhW3Qtkg0xYdQOmmq//2PRxufTu0p2
    HJ9wWdBnpeYoKiFnnt52AwEsIeUpR49OzNRH7tViF7duOc7PJgdH7b7RpZTg
X-ME-Proxy: <xmx:Xbcfa4MnESnyYvMBSyvV1tztueW-ypXHj_UX9JXYTqnC5BPp6giZJQ>
    <xmx:Xbcfa5iSe1rQ5nNXZBlmr1DeB-FdPavFH8jvOQl6lCdVuYzNpNzb1Q>
    <xmx:Xbcfa70IklkqgC-2oTjRn0IbKAFyfI-8v5CSnHUD_INkgw-HU21ADw>
    <xmx:Xbcfazi8hPgtbRI23ODr8tUmvvNHXog-ZpXDw1bFYfU6AFAmAXmR_A>
    <xmx:Xbcfa0yALm42j7RKf8y7ml-OV1AvfquxHgOmYQqAkX-ydPg6QYqXjdz->
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 04:31:08 -0500 (EST)
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: linux1394@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	linux1394-devel@lists.sourceforge.net
Subject: [PATCH 2/3] MAINTAINERS: update linux1394 mailing list address
Date: Mon, 14 Dec 2026 18:30:59 +0900
Message-ID: <20261214093100.13389-3-o-takashi@sakamocchi.jp>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214093100.13389-1-o-takashi@sakamocchi.jp>
References: <20261214093100.13389-1-o-takashi@sakamocchi.jp>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The firewire subsystem mailing list has moved to lists.linux.dev. Update
the mailing list address in MAINTAINERS to reflect this change.

Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
---
 MAINTAINERS | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c6..1244cf939f2f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10414,7 +10414,7 @@ F:	sound/firewire/
 FIREWIRE MEDIA DRIVERS (firedtv)
 M:	Stefan Richter <stefanr@s5r6.in-berlin.de>
 L:	linux-media@vger.kernel.org
-L:	linux1394-devel@lists.sourceforge.net
+L:	linux1394@lists.linux.dev
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media.git
 F:	drivers/media/firewire/
@@ -10423,7 +10423,7 @@ FIREWIRE SBP-2 TARGET
 M:	Chris Boot <bootc@bootc.net>
 L:	linux-scsi@vger.kernel.org
 L:	target-devel@vger.kernel.org
-L:	linux1394-devel@lists.sourceforge.net
+L:	linux1394@lists.linux.dev
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/nab/lio-core-2.6.git master
 F:	drivers/target/sbp/
@@ -10431,7 +10431,7 @@ F:	drivers/target/sbp/
 FIREWIRE SUBSYSTEM
 M:	Takashi Sakamoto <o-takashi@sakamocchi.jp>
 M:	Takashi Sakamoto <takaswie@kernel.org>
-L:	linux1394-devel@lists.sourceforge.net
+L:	linux1394@lists.linux.dev
 S:	Maintained
 W:	http://ieee1394.docs.kernel.org/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git
-- 
2.55.0

