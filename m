Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274769;
	b=2A8w6j+DEorZkW81YT7Z/CaFlIk+RdbrsJomcr7dk00lbIgITkokFEw1PluK7VdKInwP
	 xA7dovmCHWfJjlOy2cFZ7q4O2KB5dNF2Q61JmkjYNqWvTcmTNKnFbXUl1NR78M/E+gGfq
	 5C9G5osc2/LY3qpYXXHsfpEz57EGyvQjfhP8hAyQLx4rp72bUWYxDfxjOkqsZJvWnFK+B
	 LcIFM5vhAtzrAVjSrN3juiJKvkJmMsfMWRfrykhEO+3GQ/RlBOXu/kPV9Y3qurszSbT6v
	 ZL2zUHBy2G23+v/69s4Y1pI00GslqgloS/D8fjkO1nT+Poy8mP4r02JFtLI0TcrbnNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=NDaqPO4XheHmMvrFdaVJsyYnM6OsBTWPQumANiw1VBw=;
	b=25RSsA9zEx2g9naZqvPI0raLLnvFDihKdlc7jFbYtgMbkpAiPofKo6y/8RXB3Bhy8Er+
	 sNWUieVuk8NAZy541JjX2UAsOkD3h9meEZzza3ffUMGpQPW9WmIRUQiaZuDd43m/+FLV6
	 qkM+OScwUvIjRqbXCebLfxn7bmZ+Uuamli1OMX0U+59o+U80b/UDDDyQXlSXmwzRsrf5L
	 EHIwoumV0oOhUDZ+B2Wn1dCETb0RGL1a9W9wdp35u4IUq24JDTPKcxClXdbu8LBX33RH/
	 PVnIVj6Nf2Z3kQGfx2bVXTsE42G2o5eW0fOtLfpj60w9JeybWz8fTqFjZz18Pc1F4uQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kvz3pFrY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB976606A322
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB976606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kvz3pFrY
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94b067cc4bdso257125785a.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:59:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274768; cv=none;
        d=google.com; s=arc-20260327;
        b=a6f5fU75kZ+vUvfeYItANgxcWBRMJFyKvtPwDcL/yIJEN+jNCLlAVrbG6iLSPsIbOp
         Tu4sckCvTySDWRzo3mSEL3Z4CCAnxdO3GN2TLOfyC9ZJQF+d0nXnDY1StGsQSxPo2EnQ
         HoX/dMJvruHuZCQFwZV+/ydBTQEWRoek9yzB/lFBrBi4X7u9Am+sa0KUcKZuYF2g2VEP
         aOk/6SO2vD6tmS0Iyv6iSFxFSIFaKur0EwvV5TIsph5bu0kEe34qOcQpaEOHf5wo4r6y
         pOTcZWUqVU4S8hD1/32Cvw094XdzWErlxs6IDHRr5KpE+bVa35PLGPdEbk2mTSB9GPka
         TwiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NDaqPO4XheHmMvrFdaVJsyYnM6OsBTWPQumANiw1VBw=;
        fh=zeztmjoVg+/95DLRD1wi7LvyJ5yRQEIo8Us/V7oRXWk=;
        b=eDcTmliKYOPh6kINzvLfgXi5EdmQAhY0zPXsHZzEVeT9u4P5seTDdruoqV5J0eAEVf
         c+JLuNhJX2tEBOW0FDM5U42K2FqGq1eGkg7AwcWpFv6Q4cnvhsl9P3atW2V3W8c7GOU0
         UVjFxSsVSz3qOmdXKRTV8e5aMDT9OaiXJ76HvR2MfPL6DVqk5Dr1j3IW+g83Pl5LAxlx
         LuIl3IMw3bPO0IBQuL+DQ5DFgTrA/Ycng3rJ+WCN5p/SYmN4Gt022EY/aDHsBatswE27
         BoI3C+/NDWMPEJNXP9ZMFVe2dGjXfNyZ5vrtBLkSLZJPGrqtEJ3nQjs9gwG2lFYGFqCT
         aABQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274768; x=1797879568; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NDaqPO4XheHmMvrFdaVJsyYnM6OsBTWPQumANiw1VBw=;
        b=Kvz3pFrYCRTzgmZK4l2ziqov09TwVhseWQOrmVA/qzjmck2V3i+yrjBB9LhG1141QH
         WqJLQ3dwiIAoMzFkMhip/S/eWcyT55/lKf21FP1ExEsErl0L5JzO8AZcWyZq5Xkz4a+k
         NbNwszXL/5o2/8fH9Me67kdJ5bJ6MdlsLLSzVABmZK0t1hhAVCv2sBf+ijN2/Iziy8Dw
         4m7e76m9MvEpnl8NjYltvEFThcOqZby4SQSoHv4Nm9NoaVmoaDkEFaMcrwkV/KLtRVYI
         /FY1Cpi1HgY+MqGiFTXV0LDA1UngJKczeSzHoDAFqYMMgjdRG2ac370xC2s89JKlgvNa
         m0mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274768; x=1797879568;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NDaqPO4XheHmMvrFdaVJsyYnM6OsBTWPQumANiw1VBw=;
        b=0DSIOW5n3M+kfoBOpbwvL7PovVZ9rNXP/XcUejmgcwjfklYWBJKHu8EMhWPcv3DDd2
         hhFpUeCoPfuO70nXwJYvXhh0BCLx0o6323R4CTJPl8MF2ydjJkS3ykB8Ol/Kbk9ojoVa
         Ormr8JYAYPajYz9l6N0qX1EfZw2ORffCAAetJEZ8lZ8h9DNsRoDqptv4r2jqIdHgTwxs
         Ia4ja5hUVovwjhyUeq5BwizNH6580o27KZ0E6Ux5pV1a+PLbw/KXrMSFk08G0DYJSklu
         Qns+0CotY08c/+PVLrJDSTTqNEeArt+SmTS6FoUoPeDGqgFANznXEIB+zkAMrAutQ7rR
         pnZQ==
X-Forwarded-Encrypted: i=1; AL+hErEak+lMrwoorYraLoC2avBQGEdFvYYuj3trxyqB8bQOt+xx0QSi6qowcDd8u5hhPncPNRAGw1ZpahzLn+I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ao0PW/aZ/rHPWz7GGbdfWYAvIdEnpotgaulgy/F4mF9gU0QfX
	cTUHN7C41h0NnQo1ckzYE0wXSHlo9PDPFMmdG8oijxRLPX5NWbdcvwhru5qDeowqMUPcaN6Md5H
	keSfX+U5tfziEeWuB14rPQdVpzy06kQI=
X-Gm-Gg: AZFdTZeEIRGnMEHPehAxJ0RV25Q8VljO03aMwhhDZYHlNDOQ3KNTtYJAqwi8HWsj4aS
	zFdPHg+7JRMnnRKYCJw88QXaLW7pp2Ozt2mVTGmiAYEKuqevttZhXGF4wp0PMks94Xo50Lhitqq
	YPl8UiuH4zYvMXiLJ5Tge6Vzt/U0uaUAJ/9Yz/wI7Bt6gJkarMgUyW2CHP6KQ451FIfMwpOQcsN
	RqX8GNuGffxT+SCuJb44NkoJQMNAQY8evlZjayiNcfQy5RCgvRoc+J0TCO1bfnanggQnb58ocbi
	USBu3Oi66DHOfajWCd6BmsUmQbwwjQ2ez7vteHxkUWZz5LOUBJiuYH5dG18fmZaKhoCKHcXWJ4H
	unL3G0/Wb9AR1ZzviXWdu/ozRHwVelZDyOJZx8BwLwFfcrqp1nVIcx4b2E6G2T7ATu7mWaPeOzg
	==
X-Received: by 2002:a05:620a:4bc5:b0:94b:e58c:ddfc with SMTP id
 af79cd13be357-94be58cf0bamr730951685a.14.1797274767950; Mon, 14 Dec 2026
 10:59:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com> <ce86d792-23df-4294-888f-d27fd92467fc@linaro.org>
In-Reply-To: <ce86d792-23df-4294-888f-d27fd92467fc@linaro.org>
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Date: Mon, 14 Dec 2026 19:59:17 +0100
X-Gm-Features: Aa3M54pAASRsyRnmBwvuZIiuQAAJJblxgWfcpV6ErmBrDh5hrWUquELf-JTe1AI
Message-ID: <CALemegGAJP=ac149fa5YF6DcWo1YOb1ykBfpQQ4aAWEPOfvO7w@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Manage shared PM clocks with clk_bulk
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bryan, Loic,

Ok, so I will drop the clk_bulk conversion.

I tested Loic's pm_clk v2 series on a OnePlus Pad 3 (SM8750) with my
CAMSS patch reverted. The shared CAMSS clocks were unprepared after
each runtime suspend. I'll post the full results on Loic's thread.

I'll follow up separately on the two icc_set_bw() error-path
fixes, one to undo the earlier bandwidth votes and another to
suspend the PM clocks.

Thanks,
Lorenzo
