Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691717;
	b=ONdr509ZzB1yK0BOWQTndYlVRHoX5a2tR6cjFGOS9KcSg0EcVj+vQ1+QZ1qbLfPMASor
	 mZ7VtBTOAKRHDJqxsdMXlaj83e8YHtu0ATHUbL11YeUR5rYjxBZ4aM+OCScqSJyXAUHdk
	 r4sFQm3Wm80UZBrRLKA6nhvMCGNdBt65lNZjUscd6Bnsd/2lOcL+Sep7wPdefSeMqQG9E
	 9qcAfcCANITQlIGPYwMJDQBPtEP6rfQr1GntOqwSfFmeL+yRauQOWgAXfPpaIN1azqWIb
	 rgEEa/HiwSpOgijW1ozGQ+pqJ4m4ALJ82UG9I+n8q6skyvCSCdaiUrfliVxHkFCzMbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691717;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=lqNWwPWJaKuUbt3er6cFcZ1PUanBnwoZDe6yj+JZi1o=;
	b=5Bsi6SriCFHqF34jRvBHhNo2icqN72TAZ53EMnCuOO5WHaWKHZ2nQLn9LP/68rS6ZDdA
	 2umVbbIa7a8J0PxjxnruInIodiremY76jxoB696XUQ+v9guGADU5f8fS0eClYTrIdkF6R
	 IzmwdsMcysQSUyk++HTSGGTv/YUFULy2FkxolOfc5LLla2l0esbllVwQOvjjNjajcSuuv
	 VnUgs5hdH952L/8eYX5sF15JqaYJfMpLx1mFXqlquvM9WggiT1Qf1YI4D2LqtJNyk4Z5g
	 5AjmLiEK9OzPnkZCbW2DaSVsudW40ZzcpgJN0RAMoq+gs35qy1KVTwJQqb/W3UBtscA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=LdG3VWQP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=n6Qhxn7y;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D73606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D73606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=LdG3VWQP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=n6Qhxn7y
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 398B97A01B3
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:01:56 -0500 (EST)
Received: from phl-imap-06 ([10.202.2.83])
  by phl-compute-10.internal (MEProxy); Mon, 07 Dec 2026 20:01:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm1;
	 t=1796691715; x=1796778115; bh=lqNWwPWJaKuUbt3er6cFcZ1PUanBnwoZ
	De6yj+JZi1o=; b=LdG3VWQP5+Z5eYwKrMDOajsMiIEl1Sx6UbGQwsd5HmwMAMvh
	zp7FBcR6KF/S8NcCoi/4ahTmr+g92BVMeUOsOz5dhIIdnxKwWesw1pzMvBs85voW
	QLtlTlG9J1uvHlEZ0N0XWI3EG6vKO5i5DomNoJQiZ9IxwtQ9yWwK7X/OkE1aporl
	maCIgqL/iLyJR2ErdStknFa4o2ZRi2KCLw7GV57l7RidQxUIQAJEaqy4G//daAGV
	WIpOKxKib5DPtRMCItU7yQwbPxymq3aAhFo05Dne9oLJOTzl+Vim6Jtzbu649TXS
	Uzm7c/cYrRKJ6B7AS4WGjDQ4ewTXMsNuLutQUg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796691715; x=
	1796778115; bh=lqNWwPWJaKuUbt3er6cFcZ1PUanBnwoZDe6yj+JZi1o=; b=n
	6Qhxn7yRtsE8nnGjheNas1dUlkhNxp23gWUVG3Eqe73oIST0zEx/RT1b6RNa2XlC
	xEdZttJ8UGCOFgL6KeVBiRAOpNzJxpwzQgQHJfyhoWMkqWsXEf1xreVe1tBfFv24
	3hifvh06zZCcZbAYJUEj59Tlc4qw1wwl29TPhkST1P8OA1JOHDLKjxa722qnYyYA
	G9fdjlP+UcmvLliMlQJy6GbFDdGEzXMtlCE/ljBaYBsZ82zNUUKJZJiimbfaOdFP
	CUZrVQlLWxUblIScSrM4MJ6wIoALDmXdw6BmdmnAVA5+LVl2I8DqyZfS5gN3oMh8
	UNYrR2S8BDAbxN5Yt1IJQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796691715; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:PK2YAheWsOBrNRQcI0O9n0rc0yGX+YiChHDMbIAG+nNWZZ+
	ZF4iFH7Tbo5f3p//XSGwLqZ+1tmE9vA9coTkaWqZd5wi6mcu2mutwXCRrGKNxsTW
	u0JLQ+d1URdBHBRLAgcwV+3mFPMGnYJV1cFUFhUmKUXH2+t0vfromHIdx6QF6FNw
	J2PYiko24yPuv87tVTWA7EMgPMbbHTWPuhMhHTq9nEOx9i+JMPA/j7F2NPShQdhB
	6WO2k1/bE2cBQ/GvZFugnPUNcH/s2VyURbLWtnBX2XQb9Hl3ckQoxxg1UfjFCqPb
	RxwaxA3dF/8qW+7OV0pHNrxxSedmcDC4Ga6eoew==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6L3FwT+EzoA0Nxp7F2A9i2J4n90hX1rsCGtHwOv5zo8=:MZ1V+XiM0UKO7FTSkwu0e1Sx4VnK+jY6E4Gec0dSjtY=;
X-ME-Sender: <xms:A1cXa-QixoqCLstu1cR-tteyC7RA8Qck_Jue1hh815a_b93VfbU2qQ>
    <xme:A1cXa-mGdNcC4Yuu15UEZzDx16yUb-AMySd6lxiuMK3o5eshYLuI-e5mXzl7FB0wQ
    8Z0G5okVArq_TKKI0zKrF4tcNkeKRxzmD314fdM0WkcPiTTaBb_7M8>
X-ME-Proxy-Cause: dmFkZTEZUpNu4ypw+4TQBOF5Apd58sO76RJLlbC684qHU4FZB/mBF6qC8YtM88835q7Gpv
    QCfVwfIqkYBOWEzCoAkTboX9QR+8yVNUDa3gw6jZYreAmKE/YtwHXsY6bKaKtK/FGZue7P
    VICn88nM7/cDlIaTBwJp2HoqyxdICe5xA/0CJa+VU1XP/9Pjgsj3vI+Yf6EfwVjZrssfbj
    kphtsmRdVzUH50+RkqB8xvZDwPNpkwdqIw62ATXDmDEZYOyO4nX8Uf3OvCyVNOlSbX/112
    qofVRus7baI9xOXmMscT3+2d8UF6l2Mxp9EL2k8rwYYMz1XHgvTfH7TwObaxCTN3y1K0Ta
    s1/xJ4hNpMP7099CdQCZa0dNHnLGR1CE3ff9lCmSXMY/3ArIoicnwJF3eydEFhHDlM4QGP
    HwCdtIfHjjKLv2BfBRwOIk056Dj6J9Y2Awey+qoBn7s5OE1iYashO96FIGLZ0Krge/MQDV
    yC+eIqr/B3twG33aWlZLhMalwS1dwtm9iJoHyNPAVYdk0dH8gGRIE1JBhjQroQDBaYjyzW
    le2SR8fziPomM4D2rNWBD0+EIiqgOzl2/MquGwXpNFB60HM0soV+C6sj4tLNjjimBK/dE8
    Nuyr95S3q2h858NL3EaxgUQkEuTTvlVgLSK/gINyJSs0huNUI3MT98UGr4gQ
X-ME-Proxy: <xmx:A1cXa33bXmOXEU4c6pyrzOC7-8nqZ7raatGf6hYcCzCakFQJ33fN1Q>
    <xmx:A1cXa2NDY1BIb_cR8pl3r9CmGNLAECQmyFGu-iRRPjBDn28UZ40qkg>
    <xmx:A1cXa_2s5c-ZPkG-oFPhPsUYE2y-ohSf4KpHgAnp2YSDva_pgAUgww>
    <xmx:A1cXa1G2oCBgcRYejy6FRPnkpNnk0v2In3RXCamTbN4RTuP7iTWMuA>
    <xmx:A1cXa7gnNI6ZiCi1rhRYqnGS_J4ww8E1niIrWUK7pkS4XHbwBpfdndke>
Feedback-ID: ie8e14432:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 980AB240009A; Mon,  7 Dec 2026 20:01:55 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AconhQKRNkEZ
Date: Tue, 08 Dec 2026 10:01:35 +0900
From: "Takashi Sakamoto" <o-takashi@sakamocchi.jp>
To: "Mark Brown" <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org,
 "Linux Next Mailing List" <linux-next@vger.kernel.org>
Message-Id: <52b2fadc-8e10-45b9-89e6-c93d46c5af79@app.fastmail.com>
In-Reply-To: <axarky4tRO0YvjsG@sirena.org.uk>
References: <axarky4tRO0YvjsG@sirena.org.uk>
Subject: Re: Missing signoff in the ieee1394 tree
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Mark,

On Mon, Dec 7, 2026, at 21:50, Mark Brown wrote:
> Commit
>
>   33fc113b2ccb4 ("firewire: core: use IS_REACHABLE() for modular KUnit tests")
>
> is missing a Signed-off-by from its committer

Thank you for catching this. I totally overlooked it and push the history as-is. It has been a while since I received a message addressed to both me and linux1394-devel that b4 could not handle, so it looks like I messed up handling it. I requested linux1394@lists.linux.dev last week, and I think it will help prevent these kinds of mistakes once it is up and running.

Anyway I am traveling until next Monday, so please feel free to handle it (or drop/fix it) temporarily if this causes any inconvenience on your side.


Thanks for your understanding

Takashi Sakamoto
