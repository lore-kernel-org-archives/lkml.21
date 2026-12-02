Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796197201;
	b=yDIUiC0+Of0dpiRnlWYbVc9wRb1pjRT2vb+R/YclzgRPSevqIx6j0CJix3odFRsFFh/d
	 CSMfnu0jIJufO0Q54nsHH6yBumUud11G4KbymUPnw0xq+gfgEwLW1lvLiT/3DixImCcRi
	 aTrPYPBSSLyR/tgtxT8Q7LM01AsLjdt3Koju8/qr04wZxIvCP0Hsrt/kCn8lhT9J1b1Sy
	 w09piXBqw8Bcg7bfUNRfp6UvzxKLqv2mmtnOucbAf9OB3qjdAKzx91UaGa32RZuvCG4UE
	 2QaX5Q6T36lsbePlQCWFzq2vhgGKnd/x3ZKYPyJttbfri1DZ8FdoqXBCGKpuF5hyCww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197201;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vI3jzeYr761fTT6lDIL/2wk6JMrMWzkfU2LWuCSB5gE=;
	b=hhV7/uitA/RWHEuhjRb5vLN8gmfPRoUSeMpW4udF4R6rC83az1RabRcnAvc3m9rW8BAy
	 ABUbltZTBDOflIRm2L87LaULAia7phEf209E1B5kuT8UO3QfU7JsaxlnFSkz2X1ySFzLB
	 2PoPiA92Ojel/FtTPDGK4ernfaKnQmzircWlrgMMvf3vBjEcnu46d3jNSACObeoUKeQm0
	 1oBW+mPc7zjWWiigpb0g9aDRyzRYRNEOCpSqjB4Erp4FljjEC3zM/7HQefoyNXmbIWuh3
	 TgCSjhR3R7n5iRlcT6fRVCu6AfXlTjVjuzo3HnNqOD0ZmPUmk1ZEcS3YO5a+MdJUluQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm3 header.b=FlYVbmTp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=iiobbpij;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0547606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0547606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm3 header.b=FlYVbmTp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=iiobbpij
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id BCC6DEC0563
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 02:39:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Wed, 02 Dec 2026 02:39:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796197199; x=1796283599; bh=vI3jzeYr76
	1fTT6lDIL/2wk6JMrMWzkfU2LWuCSB5gE=; b=FlYVbmTpBRvli4qp+JEHRaAR5M
	WRbvHvghdWWJIlb0EiFEg4JOmX0mj+F4RBwoe3t+0ytI9Jr1mmIHbF0+SqiebH2g
	9tCTbMtSc3r593JQTNq9152TbaelhixLK69nhR/tjZERbI+WroV6bhInZF/TBueG
	dkfDalU3mj/YWES8rRtfykVGA4axK+6q2Pqw9w91pIXo51f9fEK9+opnfWKCi+0D
	qtnjN5hMnUD0vj2FqA3bJULhlCSB2XEUfgsMgYl+6loyk3jtTtRGiBvufADA1HA7
	HNDv1Z3gombdEggp1vRY6fqjpx6AS7e3hFYaQfJF3GHKw3d1H3VLp6gkmF5w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796197199; x=1796283599; bh=vI3jzeYr761fTT6lDIL/2wk6JMrMWzkfU2L
	WuCSB5gE=; b=iiobbpijBMXg06oH0u/dYhNujEbWIM6u+f6aRJX675aFGlCCa2N
	7RWmnlcJGTC3n4DSkAWG5VPSDiAuZFv++mLeDZJL7+XL/bVcw+5brA03oUoxGvpz
	lt3B8JVI0saE4k4pBqPMg24WJejiF1Y2UEVuo0rPI+RN/0cyKEkMNNwzHH0pNo3D
	IHw2oV9J672DEhp62Ady33gds9eTvm1grGINLcrzLoRdVlyB8nbq29N+M7MJ0TmS
	bzazkWmKyG1v7K8i3BqWajzXywLdHPR12zCFLeyTuKsJmlWwaKYQK+vWq+AdvU74
	KpYkijFL3mCka5d2W44raHQTGMCEuHZ/pog==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796197199; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:FW5NytCvDA+P4kosnbVYy+/7YP0Scyd+AZarxXoMaurXWIr
	njrj1wVNH8BUWnvbi0Wg2KkpXDj3ePZyDXwrn+NC2ID3yoOHAe+hkk7LDFX0GhFt
	5JdR9ri/nXd51FH4PH3i9VoJUAfdyBBq5FIzMXB32HZ/eAZY9g4EpQEX8db1r038
	JvV99UBVe+pyIHiZOtzTJgSKTYX1AjwC/6Qp+BUQPC+hHoTIGM7iUze0E9WaR34z
	8UkR5mbjzOFL0j7fNWlS+Q9jBWsbJE+KN+vBxYZufjen3jzVZP54g6TKlR57yXRa
	ZArIMwyafIuwpOtKZDc3xCXU/v1yvJ1dr8eOASA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:W/KAZ9ntKsoWSDbOft8LxOoh2ZKmQnNJ8i6DsUgAn1w=:1eGNpZpDNPp2jimKje6cFuJsy92LCdFvmZlwWun59OQ=;
X-ME-Sender: <xms:T8sPa3NGkrHl5sd8DCXJWu6hFmSEzwbJ43kLLz95-FCRxTl_bgesow>
    <xme:T8sPa-qcQcB6e8aR66UrrDSybmr_Y_zo6_eVZR_J6YEXCgsualUMAqbctAY86W4Ar
    xGX7qalU5V2mRSljHt1_BifD3I5k4RKiwESTXs7QMQw9E5J>
X-ME-Received: <xmr:T8sPa6Luj9xEvekmPU_sBOnBGh0cD1qniln8CVMMfnagCkZNoonew9eVHlXrlG8DzMDt3lcxbAdn-AkqQzdTIZs4>
X-ME-Proxy-Cause: dmFkZTEY5EPOQKN+6YYZDx56BYjDQyfoyhSHNY21BzGNR+ieT2BFWxZTVz7R4vvHZALrjU
    FukT4g66vX0aAsgWA6czMou9jsrglrOuHCqkIowns8ggtOmr+l0xw9C42AYj1RY0LMm2gV
    TpjaTN6S8fAiF0xZwa6se/leqNZgRF16bAnWkHi2wN48N67jo28NaQZvw2+zhuqcnHbeDt
    p6qhoC7ZiJSKQGsyz0DXFCRxlEyDaDCXx4SxK22hKLDs7ZcnzVW1dsUqeOt2JEvutswl2U
    CFAuSLlmULy4chV4faFXJsE/8vcxAqXyBqwXpv5ehS5pTOrbucSOz66R6Pb1Nr2AEhYrNc
    xJl0SG+RbzoC26Sz+idth3+hoyhthJaVA9mX2a6NMeypb48WSsdVsiM7QPxyL/MxXg4WJw
    vr5eWhB8AfVsA6pgeR9Nt10zfW0zmE0jDVmtglyYCuglfmd1LGPnpbBlBTCqE/xoyYoAne
    S8bIYWDJ3yaAwmCrbxUrGNK8qSoskX40EiqZt3tWdUGWr/lJmM2UVqDG6EwUcTNPfIzfGl
    BqnhLiWCPKwGIQGXKOMKT6c8JDVPgWGkn8FEDBCs8owJHkykFiv18ZM+7pZro6OaZk/Jqk
    mCr+6LOxx9dWKHabkkCnYM633C7Bwp7zWbSEpW5r9x2nPWInEHG5LiozvQPQ
X-ME-Proxy: <xmx:T8sPa10azFC8qWmCX6vCyHptEA7PjZBxaDQSz-KRvHAuQ5erWDQOpQ>
    <xmx:T8sPazUVyoG2zBnq3Bi6pFZU5FPf3VvxL9K-cEx_Thegjxnb72eRZA>
    <xmx:T8sPawztdIV5eENRjCXBjveZ-CW-KYSdwI6MEw9XgVIAwXmZZmLezQ>
    <xmx:T8sPayw-PO5T6OKHOjMWrIofMANXfq3NarBx0Rs6w2q_Yi6mpnFIcA>
    <xmx:T8sPa0YynJMHmdHMML4wMkkEizpQ6gwJ4hRKf0M35J5b0zKHkpq0T5AO>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 02:39:58 -0500 (EST)
Date: Wed, 2 Dec 2026 08:39:56 +0100
From: Greg KH <greg@kroah.com>
To: Farhad Alemi <farhad.alemi@berkeley.edu>
Cc: Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>,
	greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] KASAN: slab-use-after-free Write in gb_operation_put_active
Message-ID: <2026120245-dizzy-viable-a3b7@gregkh>
References: <CA+0ovCje8GSjic0UWa0ahm6EvYuUB_7j7zv0eRoFjdwUt2D+tQ@mail.gmail.com>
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
In-Reply-To: <CA+0ovCje8GSjic0UWa0ahm6EvYuUB_7j7zv0eRoFjdwUt2D+tQ@mail.gmail.com>

On Tue, Dec 01, 2026 at 01:12:34PM -0700, Farhad Alemi wrote:
> Hello,
> 
> We are reporting the following crash (reproducer attached):
> Linux version 7.4.0-rc5-00048-g693c2e04e3f1
> Build Config: UpstreamAppArmorKASAN (KASAN + UBSAN, panic_on_warn=1)

Great, send a patch if you wish to resolve this.
