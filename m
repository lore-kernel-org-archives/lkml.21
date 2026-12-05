Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796442914;
	b=xG0dT1BZPd2Tq2BRuU+WQ0iduQLhoF2dFUVsGKJ6a8B1FStwnzSt0uRSMyUcxjz0zBBa
	 2if2RPaJWDpFh+frOCL0UWu/aVM7BhXVONv0saabH4bMyZPIhroseYChkgMD5J8xcaiPF
	 +SEkkSJlK3l8kKnp5DHwYXCIUxJeWAEyRNmFV4Nnsi83dYbxKJ3PFcSyiiQrNrQktOy4t
	 Xs/fIry77845R9+//EcY4pGLpgeWms4TCsjkA8qBWg6SfYDQkoJNrCv+rkfHlw6hlUOso
	 L3yM7cGOA3SccEvU+gNH1hbFWIaIODMaoHHHWdy4DIUCAiSRK7ek4uSJM+PbnMMvRog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TSC8t2IinID/S1rJYlxSRy/QsBJ73UQPZN1waZrncb8=;
	b=oOmOKEQ1PFQJD7kVsxEYCvZX6OKbEcnht/kssux18L7H4Gf+qXNWqcLuCfl4Dmv4aqtQ
	 wVq0iQtum5NA5uTzNvETSJfjDSilUVNYALZ9a7wyDl+7TiBivHyA8xLenivhhpehlNi7r
	 BBzrVtH8a4rTffx7X9QiR79aiCNdgeX0mEuit/4Jwqv44T/ZCOnrMo0X6IwWYY3SES0Bq
	 6sv/2L4+ZFsgmEVJgHIYFnPh4tsPAWs6fUt36FTPjiV83EGzuW/zE+loLN3yM9tSFBk1q
	 S9zMNMTqspUyJsj6ACnzU4VPzzWQU5VKezZUAerSR06FCz7mwYfbZ91kb4565GvaC1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YtQcu1mx;
	arc=fail smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDE9606A32D
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 03:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFDE9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YtQcu1mx
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5be4fea434bso2536255e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 19:55:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796442912; cv=none;
        d=google.com; s=arc-20260327;
        b=GTBCd7n1ivSVyNvSSLPpxFnEN+N+O5E6gMIvs0jteIclKj3+xsra8bR7/nM/DSEMul
         jKVwPCQxLCR7TfjNgqsS5jzMFToHUyKdbD13l/EFVGQ2/Muy7Lx9W/s60H3nnGbz250F
         GdnCJzqvFY1BfWwwPfTHp3B1b3V66SKIJ5+KBCetwEh3rm1IMnLEP9RNe//WU6ZnJqIK
         07ENn3tV7QIBgDBKNlacoJcRjnzudLvxZ2J/SBwIdnKoO3Xh1HoZh2sWNjxJlxwBz8yR
         xvi8f0ax5Xr7ruupTHSgJL3BlEZszpLx/lnHOKIsDZFA2KI/rEzt9ZbMBC7Gd2PcMq5U
         T8Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TSC8t2IinID/S1rJYlxSRy/QsBJ73UQPZN1waZrncb8=;
        fh=wa1DQoz8I8aK2pynqlDMN/zPLBlMRDn5w4r1/wLnXR8=;
        b=X5yoEndOopDG7ySdXceqea4OjsPnbPykT17zBEKmm9oCVm0Xqvnt5AGAll4AB9Nw/Q
         uUbc3R+yjQDinTU3jngrcHJ4/AIpGpfPK2Tl8efAxOJ/JTJo44TcUzvnGCC9guSGsF1B
         ojuEd1nfy7BFtysWRPL8WjResfMgmNg0PaPeIMXcWzDJPxHGgVjLqg67B7/bquFMBexu
         MH8XM9D9QBqReD/nVJzVuEzv79AE9r1u9m1tq/qhiF6gYZNdu915RKWlSNFcytY1a0HD
         Ujp+UIISuK6VguVKCW701I6BY+MlcIJfxgYqGxc13B4Q65DlBjcK4pQZrsC3+sRmDwFD
         Y+nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442912; x=1797047712; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TSC8t2IinID/S1rJYlxSRy/QsBJ73UQPZN1waZrncb8=;
        b=YtQcu1mx8p+SoQhXEpMgQOisqpXP3LyAt07cJ0oxXB1CSCYTfRXK84ncsFigjcsqox
         HDa4GWN9vinde++TOsm8yjaR7mu5jQbn0mpNOW9thu3ZsL0DXrYoUo8JmTgYqc0AUJSN
         L3Qt6oartZZj1v5eb9bg+5iTmtUBlQAmRUBreBbJBc+UKWmtJybuWyuyTOJxfuNujypF
         HK2bfmvBCS9AuvN/gNpQv1jPL44cUFugAgluwiWaysdIM+uic91NaMh7vCxR/AJL0eNG
         1eAh1sH12raRTgLApVm3jBem7WumohB7bw4sUP/0oyN3XDsk9wpXFAW6k5gcnQpr/zKq
         N1OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442912; x=1797047712;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TSC8t2IinID/S1rJYlxSRy/QsBJ73UQPZN1waZrncb8=;
        b=d02uHHYw1GBas5F87LKstfbJsHVoIDqA/FSOv5Dl0CUJsRz1AVCcMqLh2z24Mqk0lY
         NxEWz7yZnB4WEDy7vMpPFDUzOapKLCphc2/gDH8GuVHEoA//hwZV4xPpDdGbRFYdr0Zm
         Fu2aWr95PIGKNm0z55XakogrdgZFX1eUU05Cr/ct7Pin2qvBFhA3TGOdXwBW3XG2Jchm
         JKSEFhrXcqQEv1xzAmVkfFEEzZgEVr3Qm7/ITzsFJ3xk55E2/P7S2GYUs1jCOSM3OarQ
         n6F8Uqs2WKle7UMsw1IhuwqHnjYrh4AGW222HBiGQPNfa2rpSDcWvu2iheqH0t/fCG1V
         ctwA==
X-Forwarded-Encrypted: i=1; AL+hErGIhGXzrI/aVYaY94YzhLm8H7N/FNPbOFW2t8cLA6gCJoJ4BGGJZ5qaC368/F4L3JSfDZAuVgUw84opE9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQIGqaEUwUCe7OOVGk1hJLPfRnpp9YRFeR10pKLo/j5UbmFiu2
	8xbdoga3zpu44fG4B6LcBt9vOj8qx5xAt43+z9mTaqKkG13vKFa4OVnUZ+cqLTuHEOIe6+029Iv
	WgF0kOVXk0BntJXPIkmnJYcFpCaeNwK4=
X-Gm-Gg: AZFdTZdmgZXu5ewZr36eLkT/3+7RLcoWzqn66N+rTko94Nm0pTaF0kxWvUEZOPuAO+U
	YRlXkiu4D6R2FK7txOUT8gCOAlLZGDeRMKhYMyD2A48n0+fCNSfzoZ+TdkWxeN7FWjPOC6i37Xu
	pFssqZ9llhyMCCm3HTMZgtSfRyiVzce58bkOePVAqbrTyzrjpyfAD896iEgAEWKYYR6X8YPiKu+
	jsvY3ehpTTA/KazDeLlad+jR2bDp0YZcwzogMli5oCzn+26rfrp7Fw3aYGfW13gujrj+tR3NiBb
	PXHbwLauprS9RTJb3HdrzW/Z2sPreaBylCi7656T/8jnqmljSdToQMcvWdGxu91ljW4SsbEzds7
	vTTW9/oZxWTvSeokF0V+3Re+7RAjfwlChZ28n3w==
X-Received: by 2002:a05:6512:b86:b0:5c1:a96d:9120 with SMTP id
 2adb3069b0e04-5c3861c6ad7mr869110e87.19.1796442911738; Fri, 04 Dec 2026
 19:55:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126141137.1261866-1-graypanda.inzag@gmail.com> <31bc4b3f-5ffc-4a31-861a-48e00051a0e0@redhat.com>
In-Reply-To: <31bc4b3f-5ffc-4a31-861a-48e00051a0e0@redhat.com>
From: Junyoung Jang <graypanda.inzag@gmail.com>
Date: Sat, 5 Dec 2026 12:55:00 +0900
X-Gm-Features: Aa3M54oKqasCvPNe2gwEcHjBntnoXsQQ6n_TzvHq_lABNQ8YIlzKfQIrzCmYV1I
Message-ID: <CAO7ntTSoMDCs3kBHTv56q=Vsq8+vLjQjUQCM9BiN6Np2MHwabA@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: sch_choke: fix skb leak on packet ring wrap
To: Paolo Abeni <pabeni@redhat.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Gwanhyun Lee <gwanhyunlee@gmail.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 11/26/26 20:19, Paolo Abeni wrote:
> On 11/26/26 15:11, Junyoung Jang wrote:
...
> Sashiko noted the above causes a behavior change:
>
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261126141137.1261866-1-graypanda.inzag@gmail.com
>
> and I think we should avoid it.

Thanks for pointing this out. I just sent v2, which sizes the ring for
holes and compacts live entries before wrap so admissions below
q->limit are preserved:

https://lore.kernel.org/netdev/20261205035232.2243251-1-graypanda.inzag@gmail.com/
