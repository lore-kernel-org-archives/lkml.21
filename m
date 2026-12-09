Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855017;
	b=Fb5SmmKEwpnIYGY9du3AwCEd55LRxd/CqhdUmHvCniK78uk2lZgtAntVJMddQFMiW++K
	 uwu8ySwioeRkSPmSwjncTDOg69hcpRWJ9ewVvyo5UKcK13wFHeJjcbnI6xg8Ke5WxKrXk
	 U4U2WOjh7R3l+heQBSLGHMyc0SJAbmWzjoPLZOLYpG61Q2TwIZUWTdyskocxvGajVrgXw
	 0TdalAuSAO30DFPk7falygefwUlf9nqE6Xcw2K75vPvQ0YxVrqdgaRYdEy5UAt/yB2hmU
	 v3utLI7y/cWvCkBumT5c5DPFALwDg/iJZA+/Mbc44q6ihDzBzs2M+MamUyi2JI26+hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZoaNIffZ2nAcgslwchlR0E2LvcRmGFIXNccZ3/IUV5c=;
	b=LJ2TCcCRnnkGOzeTer0iZlkIkAfmRRwgnSxwsT7qu4+BEUUeH/5haRImV+9DspjbDemb
	 53zogeCs17SmVryH3kS0DkQUU/6yJUgDNTd4+Z8uONbUOHFoRQiNc48HMrOhuc6GMqoY6
	 gSYILHfYQtUuC0W715U7KOrArnsWe4tHJPqxuoL6LsdpH5xVN92W95vIl6U7Bi9ZdUeDM
	 8jGGmzLBaWE84RavyKLQOTfsvQFmBOmzll1+MO7iOWKKw6ticKd7MxTt2isZ69mfOw/Dr
	 beYzQcAZCGljAtZ+wiL0yA3AmeU3XfGBJRNmaR96xf/ljjfZ8oHdYGg1CLZs673UaYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wNV+ChAt;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFE4606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAFE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wNV+ChAt
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so13942855e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796855015; x=1797459815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZoaNIffZ2nAcgslwchlR0E2LvcRmGFIXNccZ3/IUV5c=;
        b=wNV+ChAt/NZGvbyAoQZJiGPll0lZrljUp0k76Bh1KgE/mLzbyIwSfJWnzPlkuhgpzl
         ZTVZisPXFPbeB+TBGWvZFm0DaogyYeYFigTExDjfcc0Oiz4q0ESimxySM06r8TQFr8HS
         iGnJLDzIj/OujAv8Sm4t3a2N+kdpabRV41MVF34xfQlmEyseSFvvhefHmbVtY1FOL49+
         Oz0yZqOqw70YCoe5IOkp7740A/gQibiJ1A8LX8A8rIITZ33eKrSjHAxkr7ROISSnzdlv
         MnvIeNH8I5B4A9d0WDmovNpU2H0pXXylSD52WLgymeD71W7mPny7jV2k0m37IrPk5NYF
         8jIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855015; x=1797459815;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZoaNIffZ2nAcgslwchlR0E2LvcRmGFIXNccZ3/IUV5c=;
        b=2pJm5ClOe6+7ASauy6iUJ2rUpBCVnEqjSOJMv5w6Rt2cPVy0fGN42NxsO5CFZjI7az
         D4BIS4qZ48ra+5ZLB2SmgcAUJddS46YA8NiS43NkDJqC6ZJPTHZL3OcA4ERdUy4QF8eK
         hKDJL5r0fDsyKM/soYvoLF7OydUebSFDosmjqQrFP4H0ZFftO7ygexCcQa4Maf2f5zTk
         7/4Qiq8mP0XBKOQyiBuMf6v+TM4Z6zVjyaEf4WDayRuYP0aHJzy9Wuw2poxteDysruQr
         yYpNRj/IG6cJpsfukUjyc4VF28xAAgu8RPror5ceqWQXTqmDgA7IiaUPCzyATMRYRUfB
         kDbA==
X-Forwarded-Encrypted: i=1; AL+hErEKcwOvHU7IKjLb77NrXbKxp417j5m288CkiCwnDQHIlOy+M5PmbY1wU8mvtXdAXTE9bRAnm9TEcZBbIaw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nGf/+31vDbsr1gw3mBwTi9M2HpUUwMxmb83yy05cTa0VS6Lkh
	9yQPJrUuh7GsyhcHuUxHMBiwuMrmlJe088EnAJAc1Ll5INvj8ILT11sdKBU2i+IxfRE=
X-Gm-Gg: AZFdTZdn9BatVhfyZB1GQ/oqkn1dr4SZ1gguggqCBccgJhiW78yieD6LvUT+t4ZaAig
	X/KgYXtZCSieP0ebzWsGTEXDSLTxu5bXzEbSD9qJxBZUe90NC78C/Qx650BSlCALd41IbvXGUcT
	qWAu1C5JVXxwTOwDMv0ChmlTXcdMgw4kO9j+HP8LHbiOKzBv6dyVjvnzhRCCUV0RaA5q9oBIMS8
	n3pXLAjJhzmossYoAXOX+wUju8bixhbOSu4fgi8/1e2p8yQg1msjqE/0rkkFP+eTLFwoCzmkyZe
	P4VWSDha7lGCIXvfSt/Xyc9BE8naH1Rg3JR91Pcwa25cLtPmnl2I0ecb+kAKkwDrIWh/N7aI1Jd
	SMczWmBQbG81iGy/iuc+MjBF5A+FTSfJG4mfJ8imX6tH54fwqpSPi1lvkpVnOyjggBfMj1I8M+0
	MlF6CI4oEAeAog1boQcyyoBNEkQ/+JoqTz7igWq0gMjAhcfKQRulj5GdzZzuNc+ExOnGJyjQXXk
	+z+5G1AsHD4j+BXI+GFqTYr2ikR5aV3uYcOhdIv0h2UHzojdXhBZdzC7KBPOirrRNQ53quI+Aqa
	8luXsZbokJXRv5T35Y4gB23xK0t32aldPh0/yL6njw==
X-Received: by 2002:a05:600c:1e22:b0:4bb:e7b4:31e5 with SMTP id 5b1f17b1804b1-4bc0ed3bbfdmr73783975e9.9.1796855014806;
        Wed, 09 Dec 2026 14:23:34 -0800 (PST)
Received: from [192.168.0.167] ([109.77.105.118])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadaca9sm5716735e9.2.2026.12.09.14.23.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 14:23:34 -0800 (PST)
Message-ID: <cd7d1ec2-79bb-4f1b-bfa7-3490b4f3756d@linaro.org>
Date: Wed, 9 Dec 2026 22:23:32 +0000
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
Subject: Re: [PATCH 1/5] media: iris: give the gen1 encoder the visible frame
 size
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
 <-_DfkPJ5NFejYj3Qot4m1VZI8zhsas87Z9dTRc6kkHojOZZZ9cQBsVNeviTnZ5D31cBaxN-zWmGDnS9lx6vDzA==@protonmail.internalid>
 <20261206-b4-iris-gen1-10bit-v1-1-a01a8b901ce1@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261206-b4-iris-gen1-10bit-v1-1-a01a8b901ce1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 05/12/2026 23:09, Dmitry Baryshkov wrote:
> On HFI gen1 the encoder input and output resolutions are set to the
> aligned format sizes, so a 1280x720 stream comes out as 1280x736 even
> after userspace crops it to 720 lines with S_SELECTION: the firmware
> encodes the whole aligned buffer, padding included. Formats whose
> aligned height differs from the output alignment break completely: the
> firmware does not scale up, and with a 720-line QC10C input against a
> 736-line output it returns empty bitstream buffers.
> 
> Pass the cropped frame size, limited to the raw size, as the input
> resolution, and the same size as the output resolution unless scaling
> was requested, as the venus driver does for the same firmware
> interface. The padded layout is already described to the firmware by
> the plane stride and scanlines.
> 
> Fixes: 92e007ca5ab6 ("media: iris: Add V4L2 streaming support for encoder video device")
> Signed-off-by: Dmitry Baryshkov<dmitry.baryshkov@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
