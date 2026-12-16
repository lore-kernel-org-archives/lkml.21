Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797386286;
	b=t+aN2uxzAgjZWvGJ+qf0SiIlNcB+hdkJn303y1kBNsLPlMmujGrbJlJyxVjG8bINJk8K
	 z++iM4UM2ZVQxw72miGZsLghf4S0IkSQ/p1tnw2buis98/LoMlvI7eWHSZHFyGQrrBy6H
	 7JuV1mniCaUV47rt1W601+swjIprO2P8b+3MwNWTMamjE8Wbj24J38SlErdzVnxr5RsnS
	 8kbJL1FY8S56TqRaZHx1hvAaaZgUVenjxe8a0tt/YRMmIJV+0a3s9GMckfENdk3lM2CTt
	 dNk2wV2IkemGS4SwZBf9EQY4kSWgBTfK1OEnBQxauRhf4bmCuXL03ck6Wnlk4LdZ0gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sEady0uiXJV1zrt7ZdmhCJGuq1qwWK6rl9YqUcwIVgA=;
	b=EW9wcvBcooJSUIBN1SetyjxTujfg+w6/5uJRjN1hfuG5oIH2DVwM6jeA3bCx0Eqs1WUg
	 W0PWpIs7crlpOkWrWQ3rISnclhRojwvbsuk2ZNuWeV25RQG6/wCa4hswT5+I8ug/QrKUz
	 jbuyoLwZuON6LM2iTtQTHcTHeaeyf+sd62lkBslHidzWeh+49lWEuyYZBsjuukri9ga+B
	 YOXHCKVABOlJGuoWQms+Cn/Uv3xj8BkBQYQ4d77/GFrTEOrsJy6AuwThV5D1mgLsGlgHD
	 d5n52eA1nQ0CKgPmBb10NI10EBpJI7xUr4sCWjwdc9kzuIpFqlVvZfG0C0YiRTo4iJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQJbX8F0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F09606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F09606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQJbX8F0
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92134c4592dso12882076d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:58:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797386285; cv=none;
        d=google.com; s=arc-20260327;
        b=SIUbcJmQ1OMGW5Pf41vkHo8DkYG8uw2B+Y9bhujMBJ63w1ai+gR+PTquXbiusi2qOU
         a3aDOo48Tgc8a/JQwbZ8vqMX1y7hmESkjdwnrUyvUdOZAR7vIF4CJ391Vz3jwOGOwwL/
         siZr9o449Nkiboku9k/X3CceOuvrSjDKsT7AjL2a6SciUL95LzCwXGkEo5r7i6pcRQtG
         eJlHPba2VFMy5vI8PK13lt9lKvmvTg2cwoRxlJqWmWvwUF+f41y42EJ2X+b0sY/wrKF6
         UYFX0YkkpudQ7KmRY5raDWQ4KG9r/9i2ak9uhHUdNmLFSyS0o71ruUa1/mwwQ5EEEzT+
         39lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=sEady0uiXJV1zrt7ZdmhCJGuq1qwWK6rl9YqUcwIVgA=;
        fh=EiVp5buoKYJl+2C7mXuzzIAa9GTe+l93JfugEhVB3p8=;
        b=gpvpTg9mRUQCtuY7Rcfg5PccnmEtOOJCN6E3zY70q/0FMSG9bZnpkdUL0X8eLMDmcK
         0xhrPeoutrFilKYAY07A02D/36To8BIfMbhxP3ja9vG+9OePgZO4X7euQR//acKkhCBD
         qzIuBn4j3f7u4e0Sq4NgnsrxIfSGaBCurcKEVVAQiOy281JqNxCTWhiHSOTmouSHoNz0
         8e/CSJSiPDACtzZHpiAUNthCSLZ40M5ke4F49nIsDmoQAEvR74xqq0Ah6bdy/Dj543VF
         B3dbRgTwJhUlUaeRBaypmzCARz9wHRSG+DWIjp0xbspEw4AUOS9gM9Tsvw6bYpfmqqRY
         aNEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386285; x=1797991085; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sEady0uiXJV1zrt7ZdmhCJGuq1qwWK6rl9YqUcwIVgA=;
        b=nQJbX8F09pdHzVGCbAa36+dlnoWsc3utbOMXquYTLO7NQbGFmp2SGO3NiOUAaqSONy
         iNLec2dXLBC8zN7+dlhl0bAFOY0pno7ON/fJdD1U4flBS39476kFhELBSWGvmwx3N5JB
         GRVAcdpxg0RL3r3Sc8Qw4UCIRkJUCjRH684z9b1gOLNVrDu9X2S8LJzE0h6vI6RSx+yp
         RtR2i8KLFdpSLEY8Et0GgeoS2lTkJxbr2qpBsv15/ReL5XGuhZVfuaREAX3R0fUd242w
         6STUiyz0PxNiy98qp1QCTJasIeJYn+lkFysZcJc73CEY6HoqNpaOO768q737sXR4aEQE
         9CHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386285; x=1797991085;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEady0uiXJV1zrt7ZdmhCJGuq1qwWK6rl9YqUcwIVgA=;
        b=tEZXi/f75rvm4/2p0A8EVxHnKSi6o5bZn+RHEz9fdQFQB42nTMUPJlBKt1eiVGjqxw
         BAxkAxJM9DkyswNacx+nWmdPUHwcwFfn0/8a2CdjpZe+u+Lypp0gMlpiXLHjTLUNSNfr
         t8YUzzZJKjBdbzYEY6ca/0HoZWTMMJyWSdPRdxizr6+7cBVFVclHxKkXYqhP5qoaCL5j
         rYIj7aq1V2MCpnoJCOHlJ4ZgmtGCMxDw9HBj2g2RGQX9vBTHVhB0t4PAVPlnHN7yqcoo
         gwDOJMTKXnfRi7EGG173/r6yMBfsKl0vSJDLOEVGFd65IpO30tJnf8l75SFNhDPOvyJk
         hRfQ==
X-Forwarded-Encrypted: i=1; AL+hErFQRHWZvtWAkckUbEfB4vhwyUEsTPwuZ2t/nsZZahYuIlJPKa3Hw7VVXrygvuir7mWmLKE9KnlqvfH/fHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyc/oor3o4uu8SXMlO7k8pVR3Iv82cSWUOZCm+rwhZsLRPlRtp
	Xp1bVNEjmnUqGUaGAMj+4yapx52Q3nfSEOAdcKfwKvECBcJ2NT43TUy0HpDYm5DjUPHC25/DSqP
	CzI/yyEhU067yWFfJG3sxacW1Vye6ymw=
X-Gm-Gg: AZFdTZdmhsKpef3kLhVKPTXp73nm3NwSZaZVvl8afuLjLDCcY4w77jr6502AFAyHGlf
	pAnyPys0jp8NVQ2nXJvoHcH6kf3/I5l915+BV6AO84xdDtMyXwut0GogOF/LGt/K0ESEyLH33QK
	o4IPrOye2j/HnJMUAM83cqCPTYaG1QYGrKud1HCrAvDem5iR2dB37ZE+9TzEYoQa/u4IwqIXFYJ
	jnczUG+hUA8Fwsnq0HH8DD39+jArLe96WWb+czqK1wCLxlPZ6DWnq5O2RfGuZcgco4OfwavKSNs
	le0CjnQXqbn2wFLi334cUIp+/wxOdBms5XwWoL7mpTiXFVc0pMBvNSVqRD9kDqvOmoudS16Qwu3
	dKqekpfugKj3+PyyN3vRtomfhZc6HAZCQl4oG/gWA0wmTSPEExYH+56PSOz7qiIGkHiGs76lkmD
	88Kztn3lGRGsg54rnQjWA=
X-Received: by 2002:ad4:5d42:0:b0:924:258d:2158 with SMTP id
 6a1803df08f44-924366e182dmr18133016d6.26.1797386285221; Tue, 15 Dec 2026
 17:58:05 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 17:58:04 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 17:57:48 -0800
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
In-Reply-To: <7608bcf9-5328-4205-90e7-cab94c899394@linaro.org>
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-1-5a262995f188@gmail.com> <7608bcf9-5328-4205-90e7-cab94c899394@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:58:04 -0800
X-Gm-Features: Aa3M54qU05H4u_mGxRMtgOFV-rMEhIzVWl2x2UBfEIhWrhvk0TzGyMUHImCJxiA
Message-ID: <CALemegGcHFC0CEqbKvZ0nYogZ7yf8w81x_qfrHOY3X8V+O3gaQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: qcom: camss: Roll back interconnect votes on
 resume failure
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 15, 2026 at 02:47:50PM +0000, Bryan O'Donoghue wrote:
> On 15/12/2026 13:12, Lorenzo Golluscio via B4 Relay wrote:
> > Fixes: 5ba38efb2622 ("media: camss: Add SM8250 bandwdith configuration support")
>
> That's not the correct fixes tag.

Hi Bryan,

Thanks for the review.

5ba38efb2622 added the four SM8250 ICC paths and the early return on
icc_set_bw() failure, leaving earlier votes active. The leak also
reproduces without the CPU latency QoS change (b2aa42597d06).

Which commit did you have in mind for Fixes: here?

Regards,
Lorenzo
