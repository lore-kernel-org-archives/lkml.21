Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985900;
	b=voDxyAw5RnGNOXaezSDhDxziofFQ8G//GS03D7Qq7lon7SA5kKNBRep3l1cHT3kG80aj
	 SBOBmkS/JQKcn88cvqXry5lLiWhpzB+B6ggFouSC90P22rLXtov2qN+QdWFmlPyCivwMx
	 CUdaUVfOlX3wk5EZvGVUinuF9iuMKrNOlNGFUAyda5Zvw9a+I2H8fvGtPeMHgw/uSmvwx
	 3zLJaQsb4rHpK/7jBK2lM1vxEZKksosbMZyzQTIU1vOWPhXq2UWZmRQtf53Xoe3I96jLc
	 ag2hmPj7W/ytwbM221kJaFa1c8turYjRW9nUnTu4eFLgZI9JfxbDS+rlNAeNmQTbcNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=;
	b=ddXxuivuDfvzCAdOnn+hu7xmti5hWVV9jgIBMCpW/I0oxl+e3IXYfTPsx4oVnZHi3Ns/
	 3QHJ09SKL2eAAbk/93OoCgCLx4gcsaDCziSN9Dk7yKvEoShrDNOgqSpH9oPa7N/xrJxPa
	 MnGFZyDH2C5XVIsxka+rEizn1uC+ReMiqMz3f4KSSOD4utTcTbWywqCfwlZKmMjtHUSMk
	 8Rr1OXZsNAq2TWXol+qlge/yXXYMZp6XlvBQrxZrCi9t1RxMAqh3a9edCxlVYmLM2pNT/
	 tSeTrKWtjilPD3B7yyqLGXPTbpDZGj/WY3ImJzrH9t4MtsC711i3N0OKx0M5qrZTZiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LgpFDLrO;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1084606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1084606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LgpFDLrO
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so9116135e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796985898; x=1797590698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=;
        b=LgpFDLrOuHVhZue0hw0iOioaKfdF/Zc2OetTv7N9MEZ2hCWk5LKgM2fYIjuPUR9A7L
         GaFpuYGAhIvjaFfxUcVrxQwczMUVJMb9YBsMbP+iX6tM9vDxO2RIg2nbWTm7MLRPBEHt
         EI5foWnfrj5MYE+CQX3P4WgjnwNx2sd65DAGkyM1rBn0JiYPciyDnwVm0h2iuqZBEwTR
         PQVLTCFL3hbl1lP5J/Zx2X1WmCypHOdK6H/Or9Gd/xgLhFxKo8Gr0tt1NbRQ89Ep9KTK
         X3HOb/BbtrpwPt8l5sg8YXZQPl1uXJwl/KzrKQI8ojCSIRb1IAYXQq7I5rh6yhqAJea0
         Tbhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985898; x=1797590698;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=;
        b=1dLJ67bu07soeY3+B8rsEmswHDvxuRB2exYljGujd7WoJe42aBf4ecxgUyeYHZ7Xko
         vl8+w8joCawhyh4Ns9z5m4UotRWoDiSJvy6WuJ5nBUj6EVTBWC/hvqoLX4u10ZD+WrIS
         lJD4+9oPspg5+xQqjzYw9qsmzmGC32kb8L5p6KrlXfkao/Q+Hf3If+9h6JC4Ve4RgUCX
         sFzmJzep2xEy1MpV1iwFFgRod0i3q3KYYIKuMfz6FX70/8eenFmGZvC/1yRU5cnr0xDe
         A7dm6kxzZ+0rB9/+d7RnWWBMoyIvDLT+ZLZj3QkKKFdwRRcAcBUI3wTkInWiCxcoi8Mo
         M65A==
X-Forwarded-Encrypted: i=1; AL+hErHsH12z3pf3Pu3a3N4YTUyEp40mKL9EGGYkArMYpp9xkddjXNQe2URrundttdHwjUwfdm+PVTNC+Bm21e0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/a8Xv87DeXb2b/GALjqsYsDs+CNqk+UUrT0G+dFfupHG3fOOZY
	XhiD23YHiv2GnApqSgOEM7yA7CJbBxXvwxZpoylsCgetcKIUkSOEXYkWzni3Qm0y8uI=
X-Gm-Gg: AZFdTZfUOFoDCerwn8+wuBnHEbWi2+kQamXBVorModZBExSjMo3sFpIBoyqV+VyXJIW
	2ufF73vo/B4Tr2Il6Z17esK/nPRWzx/P7t59NPK3aiKBSRF30jV3Ur7X1t0aw04PgGEHBFmSZCa
	c1RwpDJn79aSNFbNzvnIsRCok0QHJCuvcN6ihzSFppn3rYEIuJumafCUuQsUG0Y2QgQtVHxlFBa
	j0WkkT66aZDu1wFijaCpxgz99Yz5acqGFUnrQuNiMIgjJTM4pmho7zBEz+USRB2rx+LZdsv+X/j
	VF7Y1o0tWi1QsBfTVilrYOrknAWjfuoXU7X5o0cDe+H0F4+mtaVopZj1Q7ne1YZqmTynH/IzTtE
	gbm5PXOC9z8/HLlbPIAljJrmC4Egvilt7xy2BLmJ4LyCt+VM6epnyzCmh+wsz39GiTuekMFAbAm
	MLZs5uX1AGwABfVydc8B7HqcxXRRpDOrmKZDSIuUIWxUzlZtN7FuJOmc4NM8JAdWEfcCPjcrjJC
	xvyFIGmMbeXyDOfYenMEo3k5Cjc+PsHEdsLBhSBtcXNSj9GW57GG9np2Htw9tWKKiFQoORN5rfc
	xDgPSUIFsi2pnMp2PJYDNQjmv8cn0eObrPeb1rA=
X-Received: by 2002:a05:600c:83cf:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bc27a0b6ecmr47005005e9.17.1796985897895;
        Fri, 11 Dec 2026 02:44:57 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm39536555e9.0.2026.12.11.02.44.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:44:57 -0800 (PST)
Message-ID: <2e6bcc58-76a0-47f8-a4c4-ba1b989e330f@linaro.org>
Date: Fri, 11 Dec 2026 12:44:56 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/4] mailbox: Find a matching mailbox by fwnode rather
 than device
To: Douglas Anderson <dianders@chromium.org>,
 Jassi Brar <jassisinghbrar@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Joonwon Kang <joonwonkang@google.com>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Brian Norris <briannorris@chromium.org>,
 Peter Griffin <peter.griffin@linaro.org>, linux-kernel@vger.kernel.org
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.2.I23f9ba38d31789f37c02843132172236b96caa6c@changeid>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261210185604.v4.2.I23f9ba38d31789f37c02843132172236b96caa6c@changeid>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
