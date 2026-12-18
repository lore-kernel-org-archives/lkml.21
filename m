Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797562849;
	b=BNBj5EhsJRqzPRrvsosW/Aq4jAnj9e7LHzOWMAQJzAbxgXA4/uLXwq15mYPWzszSofF5
	 KK+tn4TA2E95ajHO0K6dHSPlZHHOcU7uDZ1RiyogD4KSvIgbtD+yySDxv6Ud5Y2zBvGCL
	 2dnjhJ4/7N9ocOeS5AkeAHQzWNH8lOL46vTrD6NziHUKb7qemcaFWkmehQpiqCgZJqgkM
	 iI14c7Fn5AQRuAs5zpQ/ROHq56LHyG2W9ecoIkropopPiwE+2hJ3AGH/6nKIl2k8IhF7m
	 PaDpRuXtusKUPIJIPYq0w9GC4X0WRXK6pvvTifpLAj4zH08V7Xiz4VWlQBMcNC7UtNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gHzqDA8os5FrB87ge5qM9ce5Uhf5ekI5ZVdkBQO2VwQ=;
	b=TcU9FgVYfSqLmdJCBKb84wtZlXt84NRJvVMCee03aR+blHApZfr6ZHIlhm4OkUyfKGtm
	 ohWvL3LjLI9nToUctLHDFOHoXirmm4TAQUOtPUx9ASh+GEAZ7omZJkCtOcrdPclF4jOPq
	 cPVb5eg6lXGmlJ9Q4j0WRS7D7iAzEXHY5M1GXiILeK3HUo+gLgN//dSm1QCpWUDG9iMvj
	 BKFNK5BPcOnopTOy7qOjdvu/vgLpq+0/mBLXoEOYSG24bFKdbtSpEUmCnxnIs4VCz4OGu
	 9IV6TxbvvVi4IH8g6DALFU547GPSRy2A/lhpcC53QQT6DXAeYkqUeyIVRHsILkB0KyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rivian.com;
	spf=pass smtp.mailfrom=rivian.com;
	dkim=pass header.d=rivian.com header.i=@rivian.com header.a=rsa-sha256 header.s=google header.b=cSoVek4P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DA2606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15DA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rivian.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rivian.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rivian.com header.i=@rivian.com header.a=rsa-sha256 header.s=google header.b=cSoVek4P
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso851769a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:00:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797562848; cv=none;
        d=google.com; s=arc-20260327;
        b=lL4njbQn4QA4imhVuZ064vb+NZKGLGXHGMUNjom26c8Sis98rNK0OYxtd+rWkPSi/s
         dU05fwpGk36Y659W1vdy6zVOIcvGPMbaAEmoLbtPaX7+nnjHT2kpEyiTfDIvDKbhgNsV
         Kjj4+83WRVloaKhc2WdLj21eZbUd6jHGXS5IR8RCpChK1d31KTwgeBnAs8jJuc8a1Fi7
         YOV3kECwNM+fSl0BaSDMYRcdEa0MA7Ipms0psh7br6nF6Rx8SbAcIq04BMObSrcjP5oY
         SysbVum+i+/dSzUUB/Hn/adPcMAhOJBSsWMB3S/n3y25K3gZytYXlCvF1iAWRdc5tPq/
         hhdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gHzqDA8os5FrB87ge5qM9ce5Uhf5ekI5ZVdkBQO2VwQ=;
        fh=g4Uw48O+ho+SEbdUcH9pCyaWLiweixbEy+1lmZdgaA8=;
        b=oTPb11km6HhCF6+t+klruNts668kIw5ymLClPydIc2wDL7DxWYROp4koDYfsU0tkJh
         oSfz692HsomQyVQj8qePTNw2Dul4/Heh5BMMfVVDww3TIXHHTZCZnu9Sd/KaekzXPBAV
         NXAsvbEj9CKKZwwCWm07Ubpn2++eJboAnqLKYuWlMg/Mb7KKI2cj67SXI7e5zmxprYep
         Og8iTE5ysqUWhAHwPJBmbDWkdrlqqdi1T3NkDY+OVeVsixUvLI3QMw2DzatZprtagJOL
         69lzEbytu13cm7qOPnnmFayi981tl1n1fWZ++7qLNrX9w2NqhS+3UZ60iotmh6rXGNtW
         Jwag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rivian.com; s=google; t=1797562848; x=1798167648; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gHzqDA8os5FrB87ge5qM9ce5Uhf5ekI5ZVdkBQO2VwQ=;
        b=cSoVek4PiFLcDN2ldkKIszxuoBSTHz4ABzAMhjtRH3J+zbD2l8aSRujy7W34wlHhWy
         ZUbL35omcZyA/1tmE4bKGUaKiLAsWNvMYZXPcEtMQ0AYAVwxj0CiQtpDLxhbTTDHWaLk
         6HzAWoNclSgND7vFPjhbjAdO1Dx0igMu82oIBrP1kxlhgsZ1+8H67GnfNoWOreguXGRY
         2BfbwenRBASnZGmTcJ1+aUUogkgdN9a5Ri23OmzxOgmaQntZS3Vwx0LyhF4DkLV0KJxn
         kdIr5v2q8b10Fr9yM/pqGM/r1J9di4t+6VgtsQ1YoGGcF9isFWISoo0rR32SX+XHX9fH
         HmvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562848; x=1798167648;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gHzqDA8os5FrB87ge5qM9ce5Uhf5ekI5ZVdkBQO2VwQ=;
        b=qSpXFX6/KTHXMOkpyke8wxQ3wfVSvjgrPMtYLQ/ZWEA60wt6gs8PZzC0HTNpknY8p5
         8Q4Bf2zbTCb9CvjEtzzw9OnrL6DwW6E3+IFxfKW7GS71aqVkio0bXTpSQEkDpzbEkCmQ
         CMe25BtjpSm+3M9k6rfURYQdivFv+GB9ntRmjy5oEdFfQcAsmW62ydF8C3SqJGFUlr96
         ROT/CckIsNQUfe5QRNUxhdDGaJJ0TUDszwFzbgvs9prTyUpQsVmytkTh1/yhKj3OK/9h
         XYRvzWFE5VpKcsLImIAqwU9D9C292fNa7uMzILrohLiu09tYFmgqt3cUI8rpq8G1NzgO
         Hohw==
X-Forwarded-Encrypted: i=1; AL+hErFqSgtqW+rthmpKNvMSk2lgRzss++LF5QGmCWTyiR2dY+ScoIVZAaQgF0n/wSVy9pwr/IKxmyigdIdqpGI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpETyvBfeDgtxOKNGwrDoNDfUL+Eb+V8HGgXjOPOM1XpWItJuG
	r7psLI6u45OWdBPSPfL6Ym4qSMT/+rS4b249PYnwQzDt1MJqNpzQwCFa6C1IxVikWAZ0rey28jf
	ozhIcT4AfIisamLrA9mBzHNkzcUnydaokl0nkWj2wireM/ImLeThprTrI6SkMp7i/lR/JbWkvfo
	oY5CEaGf1/w2HIXvAGJg6iItTP0EOwSdutBg==
X-Gm-Gg: AZFdTZehZb31LKlpKgCOFvNyUM4amzgUCL90DdLsK2HsgoZBDtTHxydgByNOzEsIgGh
	Zng2PPBBrZsowPlr6kqBR/LkVZ6QYtMEDTvgPEu4RpF9hPpvr9v6emtScs1WySlw0qTE/962IKb
	GaqwWiyvthntWFItbgJcpdPEScXHZNbhcmcK6zjTtALufUcsgDluarVx01Ym7uuhh/U+RVhTGdm
	mM8Dy3YWqyG9zSMLFVIjLo6JDgLQS7NRyOA0x73MKJJjooo7xDZGcy3hqzVJIemvdDM874v4P13
	AFvkXwIAjCnc9AY+3lm4NeaLOvjrxsz2EXm2qdtIynnZjOzFHuKzjpOi/KPwNs6op80XiAOvPLB
	/OWyNNpyamWy+H8T/BwcjkOE8akaTMOUqUeWMTYJbSwh2ORXc3m9BsNGq+oo=
X-Received: by 2002:a17:90b:4c49:b0:3b9:91be:b904 with SMTP id
 98e67ed59e1d1-3b991beca2emr438129a91.50.1797562848077; Thu, 17 Dec 2026
 19:00:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261006-dw-axi-fixes-v1-0-3b319e456d93@rivian.com> <awAUG_fO8eAkQq-c@parshuram>
In-Reply-To: <awAUG_fO8eAkQq-c@parshuram>
From: Roland Dreier <rolanddreier@rivian.com>
Date: Thu, 17 Dec 2026 19:00:37 -0800
X-Gm-Features: Aa3M54rPjJLVYXSHHF2ZtxLmkRgcx9gQrNrSEOtHqw7ISQgneVTBi8GWPC42lIs
Message-ID: <CAD1QhiTvR0+OdMT0uaCturu6ti+t_d4otOXG6yyg==bmAOM6XQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] dmaengine: dw-axi-dmac: Fix LLP search, error
 reporting, and error dump
To: Vinod Koul <vkoul@kernel.org>
Cc: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, Frank Li <Frank.Li@kernel.org>, 
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> This fails for me against current code, please rebase on dmaengine/next
> ~Vinod

OK, resent the rebased series with b4 (so I hope no annoying legal messages=
 ;))

--=20
*CONFIDENTIALITY NOTE:*=C2=A0This electronic message (including any attachm=
ents)=20
may contain information that is privileged, confidential, and proprietary.=
=20
If you are not the intended recipient, you are hereby notified that any=20
disclosure, copying, distribution, or use of the information contained=20
herein (including any reliance thereon) is strictly prohibited. If you=20
received this electronic message in error, please immediately reply to the=
=20
sender that you have received this communication and destroy the material=
=20
in its entirety, whether in electronic or hard copy format. Although Rivian=
=20
has taken reasonable precautions to ensure no viruses are present in this=
=20
email, Rivian accepts no responsibility for any loss or damage arising from=
=20
the use of this email or attachments.
