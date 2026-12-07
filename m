Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630132;
	b=OMzBePwVDKsz23zXNYVA78XpmDguealYCtiHmba0w5mZYasEI+FIv76U8Xm8Zsm/5pWt
	 6dETZBTrg9EO0h+NMNUXtIdIx4vTewfijuokeO8yWYHQzOWv6aftejCsysMIEbjkcTS72
	 IEQ2gb5r1yPluxAlkgMlt7fwzDkmsi+VQ3Y83ZG97HN7i051ocZPdVajcusaN/nv2qyYy
	 vuOO2br3dKe24aaRLsQhrl5TqZV1eUAQJe8vK1fAPns8kRBlcLg9bLVIppLwXOIR5fT4f
	 8Ef+aXqBDJo03vHdwwrtho9XnLUqMT4qhbeD523iEsuzf/KqPGEh2lI4URztAKqcpuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630132;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=01DEz6VnEhrfeeDc1dpdyNxnWYVEu9wgYPMkMwvWIIg=;
	b=OvNkBb5pvzUSnsMNrDMrotPOUf4Mo6H7YZbmUHwL4KhlBcafTNWyxi7RM1Wnbcq9nfFu
	 0qLSCYDk3CMBHOlpBzx45QljJoBYlsw8W7VWSRMQxXT1JgsuSZuf8KiHyrVmtiP8NIvd0
	 UCcSS0aAQDpf5bSAIWQXXcCd+8M1F/uP/W+C9sm12WFr5TGC7QZIlRAKy/O4MEo7CPYNg
	 Wi7oyijjNwsQqqOJvB28u9eOpMy1QCQWy07I7/c/loNaEtk1xUJgLzX1R3uoHxE7iQeNm
	 kiT38qmR5lsrKfLBsYMdnkXsULpEdM7J5VLK/wFijO9TuWabfyF464Q/YBHL2/OshTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=on29EqbJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wDHVSaPF;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD173606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD173606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=on29EqbJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wDHVSaPF
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 08B4114001BD
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:55:31 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 02:55:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796630130; x=1796716530; bh=01DEz6VnEh
	rfeeDc1dpdyNxnWYVEu9wgYPMkMwvWIIg=; b=on29EqbJmKx1Ji2rt6QlKe2u3+
	CvypemHCYNz4EmOGpRjaBJ0nuXci3722YbS/6foDtgs7hWbSmW7ePBmQ2SJeXVxY
	8HRLvVIw/Vi74Lb+nx+/zNYtRolnwqadrtnehyUFaDNkNTPafs8P4l2UMidQiaA+
	5Vj1i8+Y98yb0jo1UpYf1fRFOjYtIODvLyc4VTekzm/MPR5+yOQol+BLuB0gCrDm
	FzuWO1UPNGZIKxuFrjSa0W/OfInUXgtr/pt7mnqdXjXkttbmsfMeD3TGaDOMs4Tp
	AaefNnPamzUf9ldxyN0frfHRn6o76hu8h+06Jq9Tmt8sVOcCEYqLmsD32MiQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796630130; x=1796716530; bh=01DEz6VnEhrfeeDc1dpdyNxnWYVEu9wgYPM
	kMwvWIIg=; b=wDHVSaPFWkTnK3JATkyH0zsRD+BINkJ3SIfr+QnT8Ijrye6ibC4
	lMdbumBGZh3rHIDFJ2YvyeJBWXTyhT79KWLy2P8TsFoZmantg7l642uxyotu+m2x
	UNDSMkZqrgqhVkq3LLdUX8ZvmdjsM0Po/585sBrxn0IsGQ6iJRrS1ngknDndBWmb
	8NOLs3qEzLcUe8q6+ETK9L1m/tkQ4v8ezoIsPUoYJ0lWTiCBnSb2M32A9XFw7klq
	qRLdnJ7v28YcQtC6xtaXb2QAjtusR0qJLMgwGTJOpeyLPKZtK0OE2mNCoFZzWt7K
	gGFO/JbPnR7Bhj7mWDZL3BCyXJVsVd6RGnA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796630130; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:RL8QsxCbqAx18dka3JCYCigrdJIekOysyth3BN4wFrvTkRZ
	mUz7CIgnNE/rIEBGjxy3l9KL3l2OBaawYt34MZXMoVm8JSBcyap/tu4j1OD/Y7dx
	DVgFrXxpEMt8MK7lkrQVGm7tkdlrUvZeYvw01Bdd+2qPSFbJyJY/woJwdV0w78bo
	JfIjVH1DUQKcUtrjGn+yBbjR1OrymyjiC43HBy8GpOcyEWlYZsRIJrTBuhfYfsPD
	isXl0wNyxd3tXwnqMW4v40HxLDtpSZCScABjBcFH8w0D+eNLRMFWWkLMarw572Hn
	59LZYds2JN8VUpoqkH5n5cOPBQUaxHoKNF6vJnQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:q4a8J7XzuWwLJ+uUk52K77JjHLrMXnKaC5yUWiTej7I=:Hdw7GALTZuWVUCTSf7tXAzCra5ach/r0CIlh2aESejQ=;
X-ME-Sender: <xms:cmYWa7ADNs3fw8cZA_Ml0uAFrpIfGG-dDRcqpvKM1uKNkpqbangCPg>
    <xme:cmYWaw_W9gjTnoE2-shHov_pWj8oXjDgGegQwOKvd-sic6vt87yUbAEsMmppNLN9z
    M1klqJ46uqhAelyQDfCODAUM5mME7Wu0GfSnIZdH-cHtngmj1Y>
X-ME-Received: <xmr:cmYWa3qjaYHq1I6mgJvYOKh6nkUreNUULugW6-rI0BpNtqt0zJ0qfhTvLqbOaJqR6bqchtajDiuduGlFXrZP66jXyQ>
X-ME-Proxy-Cause: dmFkZTExQCcRb4koK0p+slES6u6wh85Yemb5Ofv08u7Qb6vCIkbHyxzpCcxkark0wII85A
    JAYkzgiTi1XA2ZIi/MyFI0iR2O/gopayIJCAZ2HUme0eikVAb8P1QXOQDydQ4MXqFnXKck
    kGrC+titBVqU7HSQBdw17T8ivxnF61xsdNQQOfBgt7mQf+At00XVcVDz0WB3jlcvwBw9/3
    jEs1wImrgP8B+9MSIQRgWmDrLlUTnBd5fJ5/HT/X+AVe18sjRqToAjtLJ09QHHzTigMDvV
    skiPTpT25Vjj6gOTxnieoQrTwKrWr4R3OGQI6kjgCEm3ZoCfhPNm6LLxx6vsTbJY7LeNCV
    jtA+3tNBRojoY4CGoZli1FiXURLXbdK5OgMWFTf74k46FA7i+U3EQFtssTYay05rIekOBK
    qz1ZgNskWgN4xbKrl+Tdyl0pyMPhwTCZEBJmh6QpVgSV7F6L7PUEmaPvCLha1Vyne2zuiV
    /Msx6Kfx+mFa1ir/bBIwUuTihe5WRKGs+5mqCcBUQp4v06oReuZw5rWnSnCTIiGKNZqUro
    USHJWVkgzXyJP1o25N7QhqkxwSldZ07r9HE2bfXwzzSCKUft0wcUXnpzmrMTilQPc/G6Z/
    xYaDNcgyjaHQGz7KswR/QpKjd/BBMiNGLLtMa38fkFahiG8bP5o2N30jqEfw
X-ME-Proxy: <xmx:cmYWayGq_LaWP8zwhYORPi8aF6MEmrBhSQZCLadLnQ7-oAR4lSWjZQ>
    <xmx:cmYWaz-Gvb95ycJamq1-Ub0EnKpJ52Y-64NwMn2Nus54Q_Vv3-VfWA>
    <xmx:cmYWa3SS9KQYVN0jYngIoBOV-WhoEt3cqrVSUVzLbts858j-aNJmqw>
    <xmx:cmYWawqeUa12285f6J_yvvDLcw1qtg5RlUjJVmLBFXghG62PJA8x8Q>
    <xmx:cmYWa5eOINcsAtsz5CJtA1XUkIsu9qFrOpVUvWS4jWM0H4xYVjPqVaxG>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 02:55:29 -0500 (EST)
Date: Mon, 7 Dec 2026 15:54:56 +0900
From: Greg KH <greg@kroah.com>
To: pg.radadia@gmail.com
Cc: Linus Walleij <linus.walleij@linaro.org>,
	Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Subject: Re: [PATCH v3 6.6.y] pinctrl: provide new GPIO-to-pinctrl glue
 helpers
Message-ID: <2026120750-dock-shuffling-8305@gregkh>
References: <20261207035220.15620-1-pg.radadia@gmail.com>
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
In-Reply-To: <20261207035220.15620-1-pg.radadia@gmail.com>

On Mon, Dec 07, 2026 at 09:22:20AM +0530, pg.radadia@gmail.com wrote:
> From: Bartosz Golaszewski <brgl@kernel.org>
> 
> commit ec963d04ca8651cc3738bc8e013b3ab7fdb95e3d ("pinctrl: provide new GPIO-to-pinctrl glue helpers") upstream.

No it is not :(
