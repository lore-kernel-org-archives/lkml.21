Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115196;
	b=q1L52ROrTb3gTuSpN9eSePqnjq2V1wsuJKbCiRvFWKGas2Avi87HW4EXSC9ppmq+oVvH
	 e8Yqa+uPM7wBbV9+tOCn+EB4A0Wzg+u+qo3XpJ+pIdkPHUJ7gDaEoLsLd0gVEOrSXQXuB
	 6SZMmZgMAoQeJkeUJdIBc8t1eA1CRZOh3ZnEPfijFH3s59TriNy84j20pnuHFWdaI2AMC
	 y5VXt8tOkReBmw+wT7Fy9TkQIJamilgDl3aF8fBGAcrRnjFztgJAvAx4lCqZGDpT1I+Y8
	 +gP2Xz+8CJCZiqFuDuzQpsC3fFIHamLMAeSqrUIfQHVoi1VKrDCLkwGnAzPjPfTA/sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115196;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=CgixqWhLu0pCSqUo77zQl14ExvVq7EtpJEkMkwnODA4=;
	b=FCpGILZIRG3QEoKmCSbfD5ONEBWWJrT0/TjAzapj9Nhn94WgR2BqkyVGLOUAq+tksC4l
	 BYIKNKOopy3JwsoQpdt72n1VBqYPalyc4yLJjmFfZq17rACKdbZG1wOxN3PT8s4rk8BBo
	 HMb1ixTOAE/s/PTluvP7UW/uIyKt16weqDHFOJKAlnBKQNXRZLmY/0OeidQo1TFBiw0Ms
	 5zMQorgeYZOPWzNMmNXcF+axQOzmdR/3d5Eth2F6J9US91798nl2DAOeUVbG/S45Qpp6L
	 hbcGzyVMTcSbA0c1cZ99xr/5TaYKIHois2l0zQFXbrs37Lfdu3a3RUUlKNPSJlxCKRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=AhVyFlHo;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173CD606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 173CD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=AhVyFlHo
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 25C82EC4CAC;
	Tue,  1 Dec 2026 03:53:10 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Tue, 01 Dec 2026 03:53:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796115190; x=1796201590; bh=CgixqWhLu0pCSqUo77zQl14ExvVq7EtpJEk
	MkwnODA4=; b=AhVyFlHoHwhG2qs+q2EQdScYoa8GgSUzTOB3e5Fw5zUMusf7J4C
	j4iGtInND9+01u2G6u2lNM8u+hR+Hh4v1BbihAATf18Bi0UKvc+pf+fJKx2GMP0X
	C67qT7UY5uOK7fLH4hH98/MwDQgDOHoCSqvByPl6dT7uwDWrmf2zjaLTK4nAWQgR
	0A+0tv+SHe5pOKDI45EWRTeoq4SER+3cxDrtGEX/jOnQF+Mu7xYVw8dlps+z9Bzw
	iE+8UtMEAv2KrUdlj4/9bwB7NkrZyPnfFuazx9VujLyBOFI/nUBIc8fF9OItcxjR
	vENRpcjxVhiGM7wn4+2OYWh9ZFowD9GUOKw==
X-ME-Sender: <xms:9YoOa2MeH_p5q94FQbhFVeCil9PPALlf8GIbRQEI1uKCmL81UPsbRg>
    <xme:9YoOa-RRvjVk2_G1FT1wQLeHFlH7ynDPQvVY_JdZ8YciY6Ct99IKB3Yf5cdFVgllJ
    oGufTz1LAehh64dvxLUSkTCeccxqMkVk0pnV46NE4iNeEzT7pnU8zY>
X-ME-Received: <xmr:9YoOa0iFQXzDmdusnKBZIKK7jASa1WynJKABmGK2Uo74bMbAWOF48Gcj5ui8tV1z-yE84tMESvBCBioqPM4dsv8VUbLWwQlzqH8>
X-ME-Proxy-Cause: dmFkZTEntXJSCCneLrOoPy+8HhScoDsVDdjZotloXd+XXLIhUCSXjeH2SnL6m0I9+/ZIs+
    nty3tGnwbu6ZBwMFaX1zkRtmShNkx0Y4M66G5jsmEsgeI9Xhb54iYLtXVyM4KCrNdIU8fQ
    78kQQvWhlpRnsslTnNSpkJGOsgup2+spkpPG4AFffuMWEZum3Kna2v3huflronojK5EeHr
    KBObSGmuIMfEzcoYmENXXDXJHLPVbETlZ7d16Xmt1Yqt2CTU81s+i+8xsmjwvY3mlr+yvk
    BJMC+W6Fl2lHRAqlTfDd3nku36uzuYLZLIUrEKxPDdCrIjTIsldT1hLjdD005wIhMgNEEM
    yK9FeQWeGXQoukwk7yhznZQTF6S9CpIM/skXXs4+g7GDYE8jL8CT/aL1MER6YSD6jKLq03
    EXbHsiA1Poi+bkoK26FRZ8WQ0NZ1JpqyTTX93JJTe3sqn2fEjdNjudcvpTaFbeGRk2yt+p
    Sz54aBvrm9KveBy9eH0Au8JUGRFvhZ9REuGxyMBcIuJaJDfs/YEwtPpd5TG300YqG1EkJT
    QstziX01OsOl0ifoSAiZR1LrLh2ZLWM4BDyXIio+X6XuYHNTkWHN4FoUkoLyQa8Nf4Rnzw
    dACXeJYbfiHK+mY6R6jdA/DjqiSHfG5vsJgTif4aSAHiPQphCp/KbH4+1Dlw
X-ME-Proxy: <xmx:9YoOa3-ONKMNk72ggryTZr0EPeHK4tavUHQLdBV4lIQWrdEnpwnR6A>
    <xmx:9YoOa7E8g0IfJJRATdJaHqqCEpxFSDQ9MKU4Sef_diyikeeGLVN4Pw>
    <xmx:9YoOa6nhYar9dVqGiEsN51dsgqMdHMnZOeVSHh5JUl1zUjxsY0tmLw>
    <xmx:9YoOa_bGev3lFTjZ6J5vjxmOoql7L-VtyvxdgVMALNeincuFnzpujQ>
    <xmx:9ooOaz-9dXYPFjy3A-YAs-ixX4ehxcs-otKsL2kDj_PHCKsleVWydcEi>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 03:53:08 -0500 (EST)
Date: Tue, 1 Dec 2026 19:53:10 +1100 (AEDT)
From: Finn Thain <fthain@linux-m68k.org>
To: kernel test robot <lkp@intel.com>
cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, 
    Andrew Morton <akpm@linux-foundation.org>, 
    Linux Memory Management List <linux-mm@kvack.org>, 
    Arnd Bergmann <arnd@arndb.de>
Subject: Re: {standard input}:62623: Error: operands mismatch -- statement
 `move.l %d1,' ignored
In-Reply-To: <20261129045221.UwiLNasG-lkp@intel.com>
Message-ID: <de9d61f3-b3f3-b1f0-b78d-cedd4c0d9071@linux-m68k.org>
References: <20261129045221.UwiLNasG-lkp@intel.com>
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


On Sun, 29 Nov 2026, kernel test robot wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   3dbdc13bd4b313b3d94c0f719378a4641a39db46
> commit: e428b013d9dff30f7a65509e33047ba975cce8ba atomic: specify alignment for atomic_t and atomic64_t
> date:   10 months ago
> config: m68k-randconfig-2001-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129045221.UwiLNasG-lkp@intel.com/config)
> compiler: m68k-linux-gcc (GCC) 15.3.0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129045221.UwiLNasG-lkp@intel.com/reproduce)
> 

This failure seems to be confined to GCC 15. The other releases I tried 
(12, 13, 14 and 16) do not have this problem.

It looks a lot like the regression that was reported upstream by 
Adrian Glaubitz last year:
https://gcc.gnu.org/bugzilla/show_bug.cgi?id=122066

Andreas Schwab committed a fix to master and this fix subsequently 
appeared in the GCC 16 release. When GCC 15.4 eventually gets released, I 
expect that it will include the same fix.
