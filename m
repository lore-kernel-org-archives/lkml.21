Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018126;
	b=S9i22tjQr9cRWQvSor1sq3ofDBLa4yeRX3Yu5hFV40R+XfzRMwfO/wAH8e/cPmbXZPSV
	 GUJw+/11QZQC785EWcnA6kg0MDF0gy/Vs4bTdsrVNqIEkMV7xsP6ui2IJKyj20Wkj2ra+
	 PMIO0iBWMdiaVkUstfzZ91Cdn1TvNCImF64sWR/P8GyL/ea42XVV5IxCXQeTqyOPVSQhG
	 w7MifvSGWYAgFVV7ZxCnlHXuUAXg6fwFF0qrWV/5TQ0run9r25SwnLWak+KcgxMfPVL5X
	 xTHNNkya7257JUGQHEZkN27iABQ0SiWiO9xekKFHjGbgvM7Ul+7zU8Y+j6PcSMmURPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018126;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=X2CffZwm0mJRnNnaK3tll2hcDGeXdeyyEakmIzeA8Ag=;
	b=i1II+zfzKL6FQ6eUtB3lw2Z4Q1wGssgo5AsXiDmkRa/7eFo3xEn18DRAr9Hd19wxhVRF
	 O5rPGsUyGRGXQVSWOSw6PNum2lrZqGIdSOiRJc1yr4ItAd9+H+tJfBGCPtnW0EtRAUoBp
	 VH/B0dASBbiISJ1yT/V9b09K5oEayn3kEdQjP6/n34Dt6wsxvt9KP8NMy+w2rNkY353G8
	 5ZrLG0ZPITV+N7wfTq/itsHl4IfDibRI2LE9zr0o1k9OIGsXJ7dscr1dd5MFSJWxEjCqe
	 1Rz2brvA1PGZEMV3KifR4krwaWx/P3z6r1S1s4wHmqhtZBLQpwoxdJYh14ferlIF9qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gahingwoo.com;
	spf=pass smtp.mailfrom=gahingwoo.com;
	dkim=pass header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=XNmY8U5e;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="lXg/jjZv";
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55AF606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B55AF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=XNmY8U5e;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lXg/jjZv
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 35A497A0359
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:28:45 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 23 Dec 2026 04:28:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1798018123; x=
	1798104523; bh=X2CffZwm0mJRnNnaK3tll2hcDGeXdeyyEakmIzeA8Ag=; b=X
	NmY8U5eVzYTsJVuB2UlgknyDF9XOu4von1EkJ9ZUVRpmmYPMvvke37JK4fvduH/I
	gicHA5z/jVKJZqW+XO7XnoOBBxiX5uNYaY6lZj94qf6b7BDNGQlnuiKTrXmtQbm3
	Z55rDbyx+HhFyoIzfngkhyhjeNcjqK7D8+4YmrxNioN4DFbF+YSjOQlRYO3rwBBg
	xEAIZgi4trfXPn8kuubbfKjhrNuUoLQpiF9qxBZmuN+jDwUbLGLDK4LnEIoqrUqV
	SPZK9s6MXQJVsNfsUE6oax02TbenYQaOjAQbZ50NjD3JjYTEdnF5cJR/aDMFqQ/g
	sRZguREEymhnAx58EG/eg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798018123; x=1798104523; bh=X
	2CffZwm0mJRnNnaK3tll2hcDGeXdeyyEakmIzeA8Ag=; b=lXg/jjZv3yW38qxpo
	RQ5oBhl1419u5TvRHUAQRm7E0I+UHDUNbnWGnHv2FvL0gJR8/7gJO2t4CBCaKQ1D
	O/krdfsh31DTEx+qoNZtw9qRa09vB1J6DZwY0+cVZ3JVZrGXFDjMXbdlhdOsF8Tp
	7DWRCooKLXnGHAD90GVNgEzQ3PH/qU2Ho+YS6t/KcRRRzdFynAbc96k/grtRx4YF
	AqKy6xNjFyDPpfPJccP4KRHk3SFVjfFDIqaSNv82ttZi1XCrjem+PTe0p2ptpbsI
	X5l70c6+qEo5q+mDgQKeT/t+5j/IAkvZJ/s1Zdz71FNOll4aualX/edYyHOETDKi
	GScMg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798018123; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ADtTD6nbkcC7XZpR19hY5gk+GKy9N3QTkuO/gHuBeryorOJ
	oSyeUSRMDHmZZ1N6CdQvw6YB6AaOEDwEdPdDzDButYphLLjRWPOFVm9cqSe9lX0Q
	iX/u7TIa7BJyKZe8e/vNOkWykfyMK0hj8wkyq+gT39CWdh8+X6XfGyOJnMjo9uqD
	UqozIoSD9rNyabSqFW5t0dONBLR9eTLoDZJgp7LfsNYSUh8IR1/HIQYOYgyMowDI
	KJ40vYlhcRAxBpP5NXtEZT9mHJb94bKAxekBRZMPBYoybdFv9GBmxyZg/botB7aT
	4a4/H1YB5ie+drf6LH2lAJgFaOdkRhALp6JtJ3w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cbhxwrejNn9lgqI1ZO3iNDwWWjEUGbkB2qiVF0y1sww=:X2CffZwm0mJRnNnaK3tll2hcDGeXdeyyEakmIzeA8Ag=;
X-ME-Sender: <xms:SpQrax6rT1PUbuvUzaqrL3d2yw_Bpubwmqs_Yn6aNiduAHftxNiIOw>
    <xme:SpQra5TkhVeX9WZJ5F5QdE3DxFbnY8mqIhLB8YEWcbTsV0GOUdcIrIpTDTDOdheUJ
    U4tAUIkBFhqV6NLgZxltq-IkxKIKuT5XrRllL7dO2xK3JvdUeIxbEo>
X-ME-Received: <xmr:SpQra-nqlUz2rTJvppHkEHV71rpPKTPsaADv-wqkiUzuEz8aXQnoYYp9o3_E01v0s1sGOSxHaPRocBHVw7FY8dkmswh9fZ_q4cqTl526Pg>
X-ME-Proxy-Cause: dmFkZTFQIFqK+Gx/yK4j16+7VZK85joRGMJLtopV83nryAlxfcViyqL3/akkNiFHndSVZS
    JimlttwIYLtal8L0bG3tsvn2iZz0eAtttOr/Jj2yXqzGZYdcnac9mg1uVqz1by0CDcvM0V
    8MMV2iV7aFShA3aw8adAmZgAhcHvDZ0rinFpvZpKVciwXiTagfklSOHU4xKMywRhFJhUk5
    cZgjd7wtaPFsjVqYW5a80t4yV4qVN2/hdlIWwfMBod4yXT+9XjIt9OimjvWiMdqBcq0u8Z
    eMiCeHAoEJN+BrSXMrEiopeB5UeJ1n0IidsHmSKmZ/P6Dqw/OsF2PqAwT2iKRmy6hVLwsP
    wJo0SaBg5PMp8w5u5yHbFh6kG+LplDCobgjDx+cVv1WxIg4rq14Bl/IbGqNLvcE4LDBSI8
    XhK3/vB89nA1Nzzg98RmUY0628v+0HIQ0woHDTUe1quMuq6oJEZE11fsFs7d06oXRsKV4q
    Z2PbgFJPRRpAKS5Hx3gtkSsUuu9lmmpRk0rvSRUAaSuwvvLn1k8jw8xisv2fxxJWc9qP24
    NGRP5sebR9GirYq2wSh3iwlegaY3HddRCRLoBwe1FBaINIzWh7M8V0zbNaIz7WV9TXxzbO
    m5a71RqwSSqOUE3WRPRi368RZBw4m0XJlM/1U0KxuWJ9yg3IuBqCRpNx+dDA
X-ME-Proxy: <xmx:SpQra1R_FQUARxNVvUKC_jwHjk1ZPLnL53cUkErw_GcEL80mu4GbCA>
    <xmx:SpQra9uzJ0h6bmVsW24bJbUN8P0Mm7xtLasCxXEa81H44cmk7puBhQ>
    <xmx:SpQra27JDFBsWAfvuSlsJylvxrt7k6UVeD_ApUaX6lTrXd_Z7RT94w>
    <xmx:SpQrawgItggJHAJLQ4CnmfOdcjxVUoaQxliktnmlDvA2tRSdDxyW5g>
    <xmx:S5QrazzF2n1VWgOJBAbjV23rjZo2O9XeTTFI6s2DAbC8BAh-aSwcq2b_>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 04:28:39 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v19 2/7] dt-bindings: npu: rockchip: add rockchip,rk3576-rknn-core
Date: Wed, 23 Dec 2026 22:28:17 +1300
Message-ID: <20261223.reply-v19-2-rebase@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179795421476.221401.13470484182166941515.b4-reply@b4>
References: <179795421476.221401.13470484182166941515.b4-reply@b4>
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

On Tue, Dec 22, 2026, Krzysztof Kozlowski wrote:
> All this will conflict with other patches in-flight, so be sure one of
> you rebase that part correctly.

Yes. If the RK3568 series goes in first, I will rebase this on top of it.

Jiaxing
