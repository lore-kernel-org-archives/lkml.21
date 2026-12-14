Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260908;
	b=GFbv8uqKcB7oyLnw7MQ521u1kb+QkrM97sV7AV6m9oeGzEOuS0gRBgNscGUwBsna8J9U
	 qRch6I1+PxgVkuhj3X6E8s9AfegOOsQ8ajx0GhU5Qmh7W0mRWoFDxoyWXQSLNUzl+DjNG
	 tcWIxXPh+kyVNrfgqLc1Fihmn7uy5aXBMxaJZFbe1Avo59BrdKTVHk+0uv3bESSaMcIL5
	 0dCEDTx4mWq4Ml13D5698av583RyERbmVgFKRPv2jfS+++Ipv0xE8fYNkUnOqCSyowz7u
	 BZO+QOW1Yevnvb+VL+r+Alav3nwhNTBrAwazG0DfTvlAB5phU7CowNlQW6PktkU1j0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260908;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=mobllxPjmynedUyLnzKGENKvgD4vJNv8f6CHpr8YSnI=;
	b=PEIkJa40fxbMtMzMD+KKpfq0u57ZpIp8AMcswaUy5E9QvR+dOnprn8i7vsL6lSkBCMZJ
	 PTE+l3PhZXjfr3IRATyVeTNuPWsqDmEdyCW9PA0G6Rv/v+aehBix9Q5+XQhqMT5KWiHJ7
	 I3xEaqqLHbyY8/0JE/K0JfvN1o0U+L9UjW4vu1DFP60SaBnI9YSrKxO3ZqdHb6zTd+XkD
	 AHMHBT2ZGagU0Voxz0UU+ND0LECYK5XANpK0U03UNV+EyKyx47oqPcs2hEk3zmRESuerM
	 tPxpeVlAhepmjJKhRv6xtqoRu49/8/wslnEixAzqFMe40rZ05L2UfS2ZS3PI6i5rItg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=l88KAm6P;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="lM/t57tW";
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CF6606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04CF6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=l88KAm6P;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lM/t57tW
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 2FF6813802AE
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:08:27 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 10:08:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797260906;
	 x=1797264506; bh=mobllxPjmynedUyLnzKGENKvgD4vJNv8f6CHpr8YSnI=; b=
	l88KAm6PH+FGC/PGZXF8/ExPHf7eiEUv8NGCFNimFVBLp87RAIF0cD8VzSPjiJhz
	4ZjsS4lW+kLQ8y4cQx1asw1IXgZyyIYM3Bcpigu6NbR1pH2AY9xF3W+cZ0V+uASt
	h3idA7Psm4HHbS+u7Fl/odBtm0tVYrSGyMLIKF3LzJJBZLKsMLwHNtUymvc/+s2R
	XPePUxPyQ/3So1e5occRn4Ux5k3+SBPEfR6vGLwWnwL8o5uYLE6c7+EY+XeTPSoW
	76KPwc3CFhWmoJP68bvBPZiGDzXK+Ds5102yLMkfGjodrd2aMgyXlw9tuEkLJDSv
	FK2nt2sCX7ocQHAW/4aFeQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797260906; x=
	1797264506; bh=mobllxPjmynedUyLnzKGENKvgD4vJNv8f6CHpr8YSnI=; b=l
	M/t57tWXzIWskMFoxv0Vr9QYrM7mxOo0GesqUzt9ODz/H04NeAxyPKQkJFbZRrIS
	kLE8OebrBRytaQLnz6wuSuRMz0V1mqE3//YhbP18U04SR2dFkGwcWkObO4J2H0x0
	9LCRq/iX5WEc/m6gseM2Dw+Lg5IKuPYA+3UjuhmDFaqV5s5XjkEjQC6ICIp/a5qj
	tczXsvZG6xHba702+6E4nAdt2jE7vS9eusTf7NrH8yqET3jkOJLULocRfR/uiO+0
	pjFyH3sYH+v9Gj00kvtExSdInbyCDBur1MsfkKHDLbWQIkffOTJkD8sB0m1g+EBg
	jM6Z6g/3r7Cw3kZgazKyg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797260906; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:O2eCDu98OAaxCknWQhSmV00PHcUagNtQva9MCFtWyXtcQp0
	CH0Shvm/mUaGsym/5D18Nq8H0f9EWb7AyfBviMH43LZeKqjwTtXx+kcm716hY7qj
	SGbeai78C7xFxkBaz1zUk8VCi42lyuci/F68OIG+cR5u4G+HayecSckcaQsze8BN
	jozLm8FX6uu+YdG3gE6+dcJECa1RRaKMXVqkoaNf2z+r2Z+2Uojp0Wt0Hm59UJSK
	q3CGOGpj1ZvJmjIsfeJHjGeh9uxDstwk0Zzjpr4zsl9Hj6VCLfo7Ms5VfMJooLg+
	ot9rC32LUeDNc9sF79ov0m+ye1gN1FW+TOFq7LA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:GPKSXo0MjfHIwnon2Q0uwj42laEjkWVaxM0yD2sgp/Y=:FhXG1rWAm2JtRYsHmp7lFAFh5/StM7ELw6eaXL/XFeo=;
X-ME-Sender: <xms:agYga8O8n3KGvDWlW8d2W55CP5-lzPpEb0Ekng3Vj_swtqNT67EJDA>
    <xme:agYga9xk7UpYUT-8RY54d1c2GW86R9QZRPQdy3Ah3p76T0P2nf6Rm2saSLa8VLVJl
    Cththa1M_q-W-qogXlKkJurYKgP2TCIJX5Z3oK_2Op7bfplB6zRr_6I>
X-ME-Proxy-Cause: dmFkZTGWVZPZHcHLZ+nGai5g71KOVVgTKGPd3qJn1GiBR+wKSMVUOgUsGEjEMI2WeNmyHX
    SmXOIyhGKjAZz3kTIuWq0M3MuYb/7V6x4Rel49qnUIxsmKDX4lTs0EYitDb9nXHQSvJwrS
    plIBiqEK4TDY4+25QPiWGhrFKqL6wr8C5kWpqDaNahTpfuTRzDag2li7Jd5LRQwg9d15tw
    DLxR06qs3BY7LPXaYzQjLGDMXIxg3OaADwPmJqGaYOVTXhy1frq+/M35XtxM1p+SPREe/L
    1/8/r/0jsYgY6unK3n3iYd3SOLfSrovsmaaNZoPInGkeZIttEsIybM873Gcg6Z7HiUfeIc
    tNPVTuKS6cW16ZT4haF6ZGbnO2XQBQF9olobRtuzmAJ4I80TJyvkfgMfGtSI6g3LESnE7t
    Vdvt/qynxzomiNjNrfVQPV0K5uOzodzLuGAOunoBLMoIj8IYOUW7tIijK0F3XVwGcdGw3v
    V1KsoAyaT3D3a6BIlf2LSssddxP7r6Op2pXriDWkkgrdPGlxcZlI1x5MAHzJGuJxRMtaf9
    gPU3kVidxMH99ZF2PEwySXYb7JeVcz6St/6XOj4NKw0SHrbHbFki9TlJsLM3SlvTASHWKn
    pof4kDTQNYy8SJFDFn4KPHkY22g4JsC/9I1gwfy07uXy3t7f72tGppZplpGw
X-ME-Proxy: <xmx:agYga1yH1o23Q2phzSqACFM3CJR5y5ShzQapk_lRw4Siuw2opgx96g>
    <xmx:agYga3hOkrF8vxPcpWxhfzGatNbXfNKp1-eQtuL8NXhxgR1UVwdHFQ>
    <xmx:agYgaxkVr18I9OpNB6WlxsPJB3mykurx1eRPho-DFPElVyzE2m7Eug>
    <xmx:agYga9jfO7qNaDcgY1mnaRHOnpnXbdJwzLeHfaYVNw4HJZ_94Wuknw>
    <xmx:agYgaxmrlWMq7WHtpU15PkogdwOlkLJLT5qS2ka-AsGFbQGV1rUhLkUz>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 86FF5B6006E; Mon, 14 Dec 2026 10:08:26 -0500 (EST)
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
X-ThreadId: A--0N3s8sjbk
Date: Mon, 14 Dec 2026 10:08:06 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Bin Luo" <luob87709@gmail.com>
Cc: "Jens Axboe" <axboe@kernel.dk>, "Ming Lei" <ming.lei@redhat.com>,
 linux-block@vger.kernel.org, nbd@other.debian.org,
 linux-kernel@vger.kernel.org
Message-Id: <1797221304.82e0cebeabfaa639@bacik.io>
In-Reply-To: <20261214033353.481-1-luob87709@gmail.com>
References: <20261214033353.481-1-luob87709@gmail.com>
Subject: Re: [PATCH v2] nbd: serialize nbd_start_device() across config_lock unlock
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 14, 2026 at 11:33:53AM +0800, Bin Luo wrote:
> Changes in v2:
> - Drop the redundant post-unlock NBD_FLAG_CAN_MULTI_CONN re-check and
>   leave the existing multi-connection dev_err() line untouched, as
>   suggested by Josef Bacik.

Reviewed-by: Josef Bacik <josef@bacik.io>

Thanks,

Josef
