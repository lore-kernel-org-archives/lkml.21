Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940204;
	b=PuTGmSeKS/fP/QFBGzOBnt2/sy7wEAq54XHod9FPvUI37eJGAt528TNCM4G8rnHixYNS
	 Bf9b+xuB3v+s+1q8aJ/cJDcUsclSq6M0kCf5m2zlzL+b106ex4M37o14nrhfjcIHLf2CQ
	 O94aksXoMnVwLbX/yr4kMnWGWGzDpi77qven0FgDCN1x2ANwRaM6H8zpBY+YljjacvCB9
	 cJpiOXthjT1MwpnFa3C+y9iiQefyPNlV/HzJVblQnuFc9/DkBfpmckNrXnX6F7j+2iwUO
	 8RxWvSHQMcZNtcNfFWDzrB9L111RzqrBB1mIFb8pcJOXCJCt2LigFz+9MfQcAyey2KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=spFDBQPS64f6TH8sg1D+heOmmSPjaDqEd7fXZnE++mY=;
	b=XP/9yAKAU0zJPTGK8JpCVOM6+muk47A5yQVbS7yJoGmJC+Xl1SUKDeAZSWME2dNdV61e
	 5GlABS1kdUoYbt0Y+s+KAkw7z0YJKvkhxXUtBvEu3zAssOTbp9mr0QyjI7b2YiHVpkLGd
	 EGPUFkRaFoshjaNVSb9xDHQYwfm7BN77ktkqG+PK2Sb3A6YWTj+4v3b3XlOo+3NPAnq36
	 wAhQAeIPVpQ5eKgg2YShqybhmLc0dV5i8Vh35yYcHeRhD/BKXe5j8+wZDrarhXbFtqDJT
	 1fEaIMIbIhTd8VPC092ZAWkgJVV9DvciD1JJsnlkEStv+S54Ajx7GOOyssjn4WAZRGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KpfRHxOK;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C8A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KpfRHxOK
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc28257948so1905215e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796940202; x=1797545002; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=spFDBQPS64f6TH8sg1D+heOmmSPjaDqEd7fXZnE++mY=;
        b=KpfRHxOKHpX/SYoAv4f9nEX4CclN1ecfL28oGGseSSw2dUGC6zXvCJuZR4/Ov2Vun2
         CMQj/ZslRA7KasjPEiJ2pk0DiUWITtUqAlYs7lCD5xsW2Mk6wOQKBidjOXPBFzwESFgX
         H/eJuX4qui0s3AKg66Fkd2a/SXUTtZ2LW7dTgBmoWM8q/Jj3yFnLkBPf7TJ6u5H/eepI
         TIdk94Tt7A2eczSTkk/C82bMbALGykwxKWQ2zMWXU4jXH3C2VafWa/l1z/AbwFvEvupt
         YD2t8Nive4L8qwWERKSBUemqxXCeax7gBEPXTNCNuAr2oS32iTmPTEdozYEhG12ZFNFf
         +Dbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796940202; x=1797545002;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=spFDBQPS64f6TH8sg1D+heOmmSPjaDqEd7fXZnE++mY=;
        b=DA/+pZgAjZxpXVo3bk6UWiSXCrU6bTQCToN64R8/e0U9lg55KFsGMT3cRqOepv+DNU
         f9bg2YIX1t93tLDuZ8ZSxzeGh0VxDbKfb7TCVqG9PRXVu0tmqVOrqTSbZaYHMsoHtnFB
         r+AVzAdVlUtTZBFdwsankTQc68chlOWwZp4ubhNj/Y/mIO76aFSprsSMvA6TSMqlOFdg
         kxsmnqr63W6tSyqiEb3kFoVTZDg9kUOUxk5Ir1xDdNyrXFxedirEH9avBNWksGWyvKjr
         A7cceUkxwwLTBAXeHBCrqPrfwTh8tXZnYC9Ytz1faXp3Wr2KP0i6rlAtbcl7RAMCzapC
         rtvw==
X-Forwarded-Encrypted: i=1; AL+hErGrlr0Pd2xXnylvYG5XnerJl+C9M4SjK5ua3J/OhbIlviADCOAR97QHrTFp7+4BUgmogUvwqfVBdUO7I3c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ej79zae96z4W9Wgp60Yci1QVl9T9+FK6PmVVxqKGdrDhNJRTz
	b3VxOR3vGZrpOWIAfVjX6tq/1RnypLQhWkNrwHuA2AWqpUivfMEpyJt9jXsV+c8YGSmPciCcBrO
	mR4s444s=
X-Gm-Gg: AZFdTZcdj1A2HPAdKeYpwZbq0Fq4kZhTpcr0+n7ZhiVgNYTCe6v0f5DQbbmkSx6bdVh
	2CdKyyV/tCygs5qbPQWX/mKAGXB6mFZVXgURLXb1mzpOmI3zzJMjdqDiN44SD1IrQyfqSG/D1WQ
	QZ5+9g9SU4FZsesbxObfjm0ERFFsR4C6mRXunH+KJcPdWEulJYfymUnvnZqTIZv8p7CLYqSedga
	595L1a/omzNejRXL7P//ueJN9jHn5g7p6tCLCha9Tadb43NF279zSUhiMYWDQYnwbSAKb3HutOw
	6UyCvttus1798z58ocpmOdgez0EjXs0McoLxRX9l5ztrSFgtfWGKdv7q5ov4UJe2V1YWcy/23/s
	SEOQ+lyOlS9aEOLgJwuJ6cTJWkzYSi2xF32SKbyGp7/LzjyU+l6xAabZDtv9qVxyxuAiaOnHPcb
	p8jZc/YYH3LJA/PXWY4RoV6nmwcYoMBG/FsCQ4GOz62jIKf8gUZEQNEqi1nrRQDELX9G7vC7daB
	PRYMtHOyW7EqbbS6KqEkIcY4InSr3hIUWzCkk8N0+ESxRMvz3BAn2667re7Ftt6Z04LS1bd7uFs
	kUSGEmU4mlhPNsnrbefpMWq3iDt0OHr7IASA7RxH
X-Received: by 2002:a05:600d:112:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bc27a40fb3mr7227565e9.33.1796940201823;
        Thu, 10 Dec 2026 14:03:21 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1d99sm967876f8f.11.2026.12.10.14.03.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:03:21 -0800 (PST)
Message-ID: <517c9739-832f-4fdd-95d6-b3255a5c33f5@linaro.org>
Date: Thu, 10 Dec 2026 22:03:20 +0000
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
Subject: Re: [PATCH v4 01/14] media: qcom: camss: Add csid pad to port helper
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org,
 Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-1-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-1-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> From: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
> 
> The function to convert a source pad number to its port
> index, and use it in csid_get_sof_seq instead of the inline
> subtraction.
> 
> Signed-off-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
