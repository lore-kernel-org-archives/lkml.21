Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316569;
	b=M2n7ev8JVy2RyMylpblrw3tbGedSkeH5s0W1uLJguMLlDW/xixLDgSwdNs3aqXWQwqY+
	 mLbYdyXqWvBxEw5P4ovS43/rUsQ9LcEiw7afzBVod20qMWd6G2zMYDAj/UT+QgWVmL6Gm
	 sj5H4HzVpyReWrXlP2vJhWXlqfPQtfaXd5jHGq7aZmjnqXSk8jWKmAk1RllV9C4aiwtrx
	 nCXVxFvQPSZs+rYIu2O1ySXlcuD6wQc/e5ia8PzUW4ZQYpYF+4w2lbLqeWVLg43oQ0/oc
	 uLEDzjp83nO2Tq2xRlzxK2IG8jpUs9YpEqyDIDyEwcq9fS3ZXOrLzylSOgHkbOiZRFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vxnwi7gDzc73ztUYEfLH2Bmew426fxxzPeP8NPt9QO0=;
	b=eqqX3TsR05gdCANxXtivzJhPL7/ZTpIa03fMLRPFWqiqvNbSt4XSXS5TvRFixHAhuu02
	 vRhhQbTtdbqMqS65QwX+QzgBHVcU4Se4SjxbOehGN/z/HGHbDCrMm3fL6/wvf+BVokOHV
	 7lCBrkhPQ5fasYHvDpQGdY2zp7X+wjELNSpwg/0I1ECV7aVkfiIyiHjlOtUTAqNmVO9Vn
	 sUtZiJo0n+qbhB5mXk2UFAl5e6s0uKRHUlWzUgQrKMQEXeUN7tD94Rqp7PMBSn3NQtLhJ
	 xjVPCC6vFQ0H+p6GpBmaShTvacpD4tGW/sxj1z76MBZm415ZX/M9AiGxfyAu2BhPf2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ILWSQgv9;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F9BE606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F9BE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ILWSQgv9
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c84abcb549so54238f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796316567; x=1796921367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vxnwi7gDzc73ztUYEfLH2Bmew426fxxzPeP8NPt9QO0=;
        b=ILWSQgv9W9At1CfVyB8p4UsiSqCHWbxn77UUYQZttYr6UcggakgsTJQbCVZGVTRLNe
         Hbum4wJYcSC2WWjy8c8Iv8c0ye2puCNckpxlq4t2lLvX8n6eQ+bSSKr8VV0DIheV7AYm
         StbfTlgzdS6w3I2PSlNzmEB8c24NZLk3XLpT5AFkdsTL/Dx0PwSUNjvNtpc8UvLGdBSe
         JJpdg2C2QcfaGW8DWoC4V2GHHp7n3rFlMZhJcah4C+QIPtGEOQBGE2Ir9kV+inAanuXv
         1HHx/ayAwhRMQn0hPFowutXPVhOlUXw8KKJDQH7DHgUdPk4AtfmGHjcSdsQLiqFR/YLG
         3WRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316567; x=1796921367;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vxnwi7gDzc73ztUYEfLH2Bmew426fxxzPeP8NPt9QO0=;
        b=WrxCH8dL9US9Q32LnfqlmdZMsxubQ6FZ25eZcvJMrOrPfv4chvqy/xY2bJiJjV30BN
         7TKqsVEbxAP4GTaz9tkkXdvhZv37ifd2cPtrYY4ZTnu4qY7h5QGlm8YDSEOsYprJuN3m
         IHbPd4hNNzVpcnSLHpUbqPmH6pUhvxR8xSFrxrb4ncd62W5GEF1TqJjOxus9dNasSWyH
         fVrU+3BugClyWRMG0PplfxLhkGwRTSGkop5Cyw3Ukhrtz8iBq1AOFyV3zwEvi4XR2Oiu
         kttQYU6Y0phuYLyl6DvmQiK9IJzPgrGr2/e0dsTI1llzTVlJlIZWCOluJMRQgVElGu8n
         /MFA==
X-Forwarded-Encrypted: i=1; AL+hErH0XBvyhJcGS2lbNJefH51Q6IAURUI+Qv6upSw2bDI4uxNEpFcraUP6f1Rt7OBnAhVg85s1GgBcYnki0CA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RRj5lGzanz8ztJ3eyQ9o/5WLRVYxE1WT4H5TNew6Mia/ePwOw
	mwte5i3AAE5GHSd+qGcUX9Pw/Wm4fCYRusVF/vvvTBygbRwdeT7yejk0Rjw3DVScR/c=
X-Gm-Gg: AZFdTZfWo8hhMJn/95LMVuEBRo0ejiKyQpbtCJWOvJlZEVhbPAYr6ct7zZGOvYWYVFH
	DTuvRkzwXBj5QO7TomloNCqkXV117VM1VXxlvp7S55Zgyt/GdG2SWoqZP4sXssnwMXWLTuucTOM
	bKlCGelZdy8WH9XrChi7wOhJZYO1j2UXrm4shJwylrg6Co+2aDNlq1tuQYiPy57O7mJ4Ig+Srvq
	RXOr6z+rdQtOYVIah1zbQFuomDO5X0UWikRRncUCUz72hDX/SPBLIkWGvc0S2dOFG/WZlpKFjAz
	2AwxeRGLb4x6A4qN9aRAx6yhSfD8mnr2+2q+oSpaBUJDIpajOXxkNXKuSxjUfPKzYilyFghEP6v
	yzybUish4u3KCe1w1tmJLoQ++NHx/1oueU/6QpHuTmRey5u1hoe8xCaX4K9iBoGCHE9H6tX8j5n
	Cqg88k4/nWwv1UZpJPN2raKKG+lTuEQGhN5M6ERpvj3XhpbaC2zbf+5G+phBo1mDTFQbDiQ1JWP
	q8I6Qr1AjW9stugzJfdqkBATGToSLvldkkEKL9BVyPRj660YdF71e2JHMUk9IQOBGnMt433Df1T
	oa1ovKedmpr2R27MQZmFriVBGOx19YGMWlN5Kckr
X-Received: by 2002:a5d:5f08:0:b0:4ab:f5b0:a7f9 with SMTP id ffacd0b85a97d-4abf5b0a8fcmr77712220f8f.4.1796316567557;
        Thu, 03 Dec 2026 08:49:27 -0800 (PST)
Received: from [192.168.0.167] ([109.76.79.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm152956f8f.53.2026.12.03.08.49.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:49:26 -0800 (PST)
Message-ID: <05a5ab30-ea60-4bcc-a8db-0a2b2b380a96@linaro.org>
Date: Thu, 3 Dec 2026 16:49:25 +0000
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
Subject: Re: [PATCH v5 2/2] media: qcom: camss: Add Glymur-specific resources
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Suresh Vankadara <svankada@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Jesse Casco <jesse.casco@gmail.com>
References: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
 <20261203-glymur_camss-v5-2-960a6030ca6b@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-glymur_camss-v5-2-960a6030ca6b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:21, Nihal Kumar Gupta wrote:
> Glymur has three CSIPHY instances while X1E80100 has four. Reusing the
> X1E80100 CSIPHY resources also exposes CSIPHY2, which is not present on
> Glymur.
> 
> Add Glymur-specific CSIPHY resources for the three available PHYs while
> continuing to reuse the common X1E80100 CAMSS resources.
> 
> Fixes: 09d6c30d3fae ("media: qcom: camss: Add Glymur compatible")
> Tested-by: Jesse Casco <jesse.casco@gmail.com> # Asus Zenbook A16
> Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
