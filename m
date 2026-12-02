Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231533;
	b=sqvrMx1wuDrArrZiXQwct/zjL9Ud5kaMXkijLnMzdpNZD+hKw98OCVDa4fHxeT5zllP2
	 Mo3hI9bol3dFgt9q7qrp4xQ24Ep3HQ95clqYm8Dx5nX9YRpzTSp7gKKAWiJXN58RIwi3Y
	 yvA7lHil4x+x/IX1H9JYOMTKh4wypn9jxoN72xweixtcEhgry2Yc6bUySNuUWSADQXXz/
	 j6uHAokajzF5D66NMyizL2VM0WLXW1ztrGji2H/Knj35UgXU4YTIsAzr+G+30r+c1VEOg
	 VqNGQA38AQ0JDLT0s3v3vO30BPZGK7tp4dgEUbVU+Hi3w0Ksroj4whrIq3LVymjGEbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231533;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=+RzQKURtoKYHKvINU/3qYfhbpP/MdYAKt61SI6hv2Pw=;
	b=HUtTOfvf2rJluBH/0sOFOQ62oSqvre91jbg/c+ait8ImujR1UsfPG10vRXu+8Jo2nOuv
	 ERqztaivZ7gb+dgCYtc1/8uPpzqDnBvem58WjB4nwbqKyGmpJbyKZccxfO8ESosgMjARM
	 UDGfO/hMg4lm0zR1oIkYuB+zqZSuBDq/CLyWFtFdfMw2TEQWvpHiJTITMPE/QsyZAJCYx
	 AUanJaFsfnQqeEc9w94SCwDVwzwG09IDXA7e96Q+qFL1n5Z6hPUTOnexXaPIrshxd5QZQ
	 1WlgAlrfALVe2B4iGmdyBhI7oJQGwbe4ikMWsdYbFsPugy1fHTq0qX/Lep6mK2L+lqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=Qq2Kp8jk;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=GxP4IDvx;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE14606A335
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE14606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=Qq2Kp8jk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=GxP4IDvx
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 707731400069
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:12:12 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Wed, 02 Dec 2026 12:12:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796231532;
	 x=1796317932; bh=+RzQKURtoKYHKvINU/3qYfhbpP/MdYAKt61SI6hv2Pw=; b=
	Qq2Kp8jkL6ZSiEx5Z8JTTssiKu0maJkS9kCE/QnfABPU3J/lIRVP0ONs4W9766Sn
	qvIZ+RGvrEtLAhJunYe0vrWIgiBr1eE2+i6wzzkf703GB1sbkX4bBkellrynNO1J
	521zTQqVOXTpqeI4IFMYCMyYGIiegsNcW8FUaOoc5Dm5VknzAdbAi0SLbGas1ivc
	0o1uToF/55iyfrAkrWeQgqQYrRF3vwKV6GqQSK/ft8XxIKJOdxhak4tdPi9fTMIW
	jqDRrs7VcmU9F0AWlo7tDmaHajEhQc5hB4gU7TgmStQ3y/AQqDfw/3Ko5Pr40tik
	gHYte0lHwZK90SoputyY0A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796231532; x=
	1796317932; bh=+RzQKURtoKYHKvINU/3qYfhbpP/MdYAKt61SI6hv2Pw=; b=G
	xP4IDvxNDsE/rIKWthO5gn4ZuCWV5TU91RlE0W1GPu4qwThMqZ6H6RsZSr7cKjr/
	lZViHwZjImSWWsWdKu9euaMgR3KkET86PcM3PSxDQHVD4yVxZ1les/D7rc525pVE
	9AyrRYPenEw5Xvxag9WgGfnv6+iYwv2fFw4s+fz5amXfNdJJcQqzKL84IC/68wup
	NR5JBaS+apMiaEuDo739rLkzvRiC6HzT6a7hcJVK7Z1+bxSJUYYc/PpS3WO26rKe
	c/vQTJ2pXjNTjNVi3bWf5wJpDiMgoO0djYsldiAMaSxRy9jp+9fOt3pN8uKjcUMN
	jH20FkHVmf7PPTUNSq9QA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796231532; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:hMFL4y+rfTPmoUejneBMFtB7gWLBoM3CrdI9BwE+Z84j9Zj
	hj6RtkCGkm9eq7CR7O77spJ89LQz5xK4MJce9nYTEHTpWh7O7VLBDVIIhfM5oOkN
	Cdl8FTLsa8ngY6BZg19GButT3neDvumm7hskDIWX3Z6V4sUwykej5UAyc4J6GlUw
	2Hyi3XTl5QAVF643aRHZpV27iahMQQwa6JaanzRWB+fkIRn1FqHUypAEhMLb2x30
	/YKJJtp4bRLtUZIS0kpFGfsFY3OZ8mEvt0zRFVSKuG346iIAlvdo2rjvErJPQ7tJ
	LqSUcFL3XT4S5+B0geM8TaD4jEkGQYSe7TitIaQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:hV4/VWGM0v1GH6V1utHW4ojyM1PjADZRUFJyZtX5lHg=:l6a5vvMacVwEdhde0alX+1ZFy20VtdORLUNuK8yEE4U=;
X-ME-Sender: <xms:bFEQayKjjNu8Pg_c-7COWjKUUamWJ2hpSPsnVA4TFhAvcMjCP2UALg>
    <xme:bFEQa8vhfedMsw9Seelf0TuZ1-JhRaXAHP0e-4HI4ZZSWrNxcBiqQA60pPUvqa3Vr
    Hs8Qcj3NrSHBwnDR_jMgJd1y2GQxXGjx3BAldyfuitjWbjr8dl0lQNp3Q>
X-ME-Received: <xmr:bFEQa2Vat2E5aH-H27TSzv9R82JgLx_-nB-ccvEzw9zdTNTQEJQL4XTMsCRS5yVqxMmmpei09eDwW5cmip1uZC7NPkLC09g>
X-ME-Proxy-Cause: dmFkZTEyR3BBHaDRoJZBC1ZMPm+nSJ9PrQokUNrlk41yVueE6pK2v/6R8wyyj3pKr8Jz6b
    DxnJ3HRHgBigM+3eXTB4kkDQMJXGkp+IJft4d2mpv9MU/LRF/tbgdkPACjF/oUOjIlTlRK
    nKSo6mGJIzhAfF0wadsBVxnUhJ46BljaNKNzs+FKt61C5jSLgEUnw1glkCCO9wp5VSUSnt
    M8vytDKxB/XUKly/QzSow/b6lUEroagfDsZ0EEv0KU6iEKbDTaBVJv3XecI8UzV7sdkqAn
    wgwKk3iAQOJLtX9G2JzT9j2ehgJsklG73mpIq8f5t+XEMEXV4nlSfcP2GePyDCMKxH/dK3
    QAoHVVa+7+bEu0woP41HRu5SNliZQkzZ5sC+EMcofB85hGQEP8gW2Gs4b96sPqlVywLyPQ
    h/valCSSTp/M2srlDL8MTv5VazA65f6kk7eP92SSQACHjPm9HGvc2myXBBkF//24107SgA
    ZKu+969BeHiEQrq6YwQLKga3Fq+GjZK3W9AmFDWdKAEbLIeehsdUKDrE1xhWuSlpi/Puqz
    5OA5yieUEBD0XUw5B+iUfnarT0iVxC5A1PUcaz5r858dRh4cdvZ3eoo4KcKyk7/XA/66Jv
    fxm5OCNBDcDWa5qP0mYFk38UiucN1xSeDCPRk5CgbcXrY5kDBvmGQC1yJevw
X-ME-Proxy: <xmx:bFEQa3jw8E7MKAy98cXkd4l_sQQLXkPt8xbmMlcMVs0VU0a7idGbTA>
    <xmx:bFEQa-piwlTlnoKHgbgB4xK8va6MkoPTUzz9wsM99lDrDDk4PxDW6w>
    <xmx:bFEQa9EP_OjlgoxPPorjX9S_BOljVseEfBFR6qEk9afmwEu1PUVRaw>
    <xmx:bFEQaz5-O0VRsY6AfMAHweqVRnL-dtAcl7aib0B30bB_skBEFgWK6g>
    <xmx:bFEQa_2gBqlCUtDz55aEwrYAJz5bR9by7_WK1TjFl4AccirHcEOToh6y>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 12:12:11 -0500 (EST)
Date: Wed, 2 Dec 2026 18:12:10 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] media: rcar-isp: Account for the header in the
 ConfigDMA bounds check
Message-ID: <20261202171210.GM3157946@ragnatech.se>
References: <20261202164342.GI3157946@ragnatech.se>
 <20261202165205.749426-1-hyeonjunhong330@gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202165205.749426-1-hyeonjunhong330@gmail.com>

On 2026-12-03 01:52:05 +0900, Hyeonjun Hong wrote:
> Hi Niklas,
> 
> On 2026-12-02 17:43:42 +0100, Niklas Söderlund wrote:
> > d00h this should have been / 16, not / 8. Maybe add a define for that
> > too, RISP_IO_PARAMS_PAIR_SIZE and use that ;-)
> 
> Sure, I will add RISP_IO_PARAMS_PAIR_SIZE, and a patch that makes
> risp_core_job_prepare() use RISP_IO_PARAMS_MAX_PAIRS.
> 
> One thing I would like to double check with you, since you know the
> hardware and I only have the code to go by. I may well be misreading
> it, but a pair looks like 8 bytes to me: risp_conf_dma_prepare() stores
> two u32 per pair, and vsp1_vspx.c transfers "pairs * 2 + 2" 32-bit
> words. The check in risp_core_job_prepare() is the only place I found
> that counts 16.

Good catch, and really shows why it should have been a defined. A data 
pair is two 32-bit words, so 8 bytes. Disregard my correction of to / 
16.

> 
> Either value fixes the overflow, 16 just gives 1023 pairs instead of
> 2047, so I am happy to go with whichever you prefer.
> 
> Thanks for the quick replies,
> Hyeonjun

-- 
Kind Regards,
Niklas Söderlund
