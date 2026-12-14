Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246624;
	b=fE/+ok2aNAkYEs2QWV/BotuXJBhKMaFcHEVXaU17rM6aAurqy1zcL+PjXu1atuj3pj3n
	 DsJDU08UtuNl5723B5TLSZyG2GVqXDDngBBS4cDgAXZOgu9VFVIyWyjeKOLE9Zgj1/LiE
	 zU38T3s7mDnWqYsZ/3/aOlR4ajtUnVwWpGNcfnhY35e6zNbCnQ6DKKgrAiaEiz3//OZbD
	 VXgmlZNSQ/e9Bg0dK1fYwCG/RxPonecwIwsSIaj5DQtfoIqKQzkv2xNGmMxB5grlz0g+F
	 5xRK4tswGaL0qK+7r6TTdQfc+2rroxuImhEa6U1U0fh+SJgmLsovA3GkxOKXtxXlwAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6ovzM1qcm39XgtBR+mgdUjA33XP7Odc/M3ZMv0vem3k=;
	b=kvBGmTo33a0tWt1SFmPgwO37EshY0Lqo4XFWqlKzzvKnZtkheJsVI7DLHyHi7SmV0RfW
	 gSJ4beqMACSYnu6cL8On/HZvQ0/JxvgwgLBKejIpWIwYYn2Oa3zQX/FUlIhufrGauSUg1
	 lWkaA4oykycG71c9w5UWaxkpe7/6+PY6j24Azz+bmjakLzvXysftGWbwsUDrCgvaex3xj
	 3iA0rLfZtafp8ken9t3lpblzKtq/3NxpZDzOO1C992Nq9iSW7/+znat9uGaTct9m4Ms9M
	 gPVZnFNuD2yP2xmXb3cu5UsrWXhY+kbSdq0W7E7FHfO5BSrzDxr/lZMBQjjYJgoyLgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YWx6lvAP;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4F7606B0DA
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C4F7606B0DA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YWx6lvAP
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so3305098a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797246621; x=1797851421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ovzM1qcm39XgtBR+mgdUjA33XP7Odc/M3ZMv0vem3k=;
        b=YWx6lvAPPwauTv9A8CNfuvSMVyHLYkcFlKSYmwg26cWOOTkomBQd7CrsIT7G2xo+gN
         8cqdWjKqa/BzZpMt6JBOq/BI7OdQc8q+WtyJjMDhzbhmSW5acJkTs0FQdQ2slz8Onv8e
         XJ99bgWLeekozru4YGpxJWEGALPCW+SWOl9oZKLYrEENgWHnrBzzfaCT1yv4QKEvtU/7
         vVBI2cWj/PIM2ejqKWr5xkpugEJBewJAi7f1ER3jt6u4IeZcftnITZX7iRNxoisG69aF
         NKu8uTAUmsjFMWQZ0B0/lwRZJSbWdicLl9hL9Pf/gL/xWlxGMdgbyhm90esDikvZRpml
         v2OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246621; x=1797851421;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ovzM1qcm39XgtBR+mgdUjA33XP7Odc/M3ZMv0vem3k=;
        b=IScT66yIbGMYeQmTO+Fm/N7+E5As88WoZTx8/XAXuXvK1uJXOy69S3jMkCyK9ID5A+
         VDzmYh/PjoGG4AttsIqHI97+KY41fIgQgy7IlRMbHEFwjxbu2HWtRZLEEzvL0xkKQuuc
         EQ4oYJdy7L3QnnT5xvmPlQjyeedZ30IkamZXsYdWhFDbePqYRZ+y4M407xSLfO7WmrCO
         w5V2DmXq5dwJDwkvPwlP89ifTqZE0fhsSFhsJSL4YTQrPcTVuTZ1SbP8KoxF2Tzu28nq
         AzCUP8cZ8Y8mnuuojmn8p9fqLgpi90qeEYUsMkHQvs2M721YlBRxQfRSFk0KeTv1HeV1
         mX6Q==
X-Forwarded-Encrypted: i=1; AL+hErFVy/Q9ekxeJTZp5NJS+0E+/fBUVcmMY0/LtKZUmooT8tRha5eEFDf0dCrzKtnis4vqrWHoe3DoQ63c7zY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFyVU8+PCOsEOeLn31sTXXEAtGlvKubhB7Fnr+vZhQjbeDnxmg
	uAMOdIRm5xRn7phFFz1BWmbKcU+lteo2ki0Ro9dwY9d2DCSYNFM1+7GbZW3+v85rX8I=
X-Gm-Gg: AZFdTZeJOske2Xlc8zR2PUgnk6WJhg5VAoFZg72FoK4mqWDHuPXp72X9VsynMNtha4x
	ar6MFcR2LOI4499LZ3shc4Ka371AvJTBOv+Is7Kl9d/LipbZf7FLi14M4OHvLDFROoV416z4zvn
	Lm5gQ/W7yoVMLWkR05wGNw7KRkJLTtaxCC4TCbhy2yMLBYXErUr3nrl7WQnEobCKy1AdLMDw0u4
	ZWo2JgMonkRKLFveW8GAiFPZHsZmFiHxNdek3x0rRDhLaspj1Hb8TCja4LUic2LA8Neli+Gcfo1
	hRs5o6VUb5lzVCq9qxjFpsf+j2w9c4LwbRycWCKRHa8h4kB9QFPd46iWExrH2BDjGH5cUXqGRTj
	INHOAMbfahUYZC8oC6itiTVxHATsZUchjl6oX8ZTCVdEguEW9NhlbW07NyAUyY8L0MC+YWxdBxk
	vVkPnA0f9oS6QyXMLfw7h0PAFiZWZED1MHLmruc0lR7l2B/s/GS1bN0yLlj27p4vTDH2zepg+OQ
	R7su3uZ2BtxyVk1gEWMKXxY0ZxKsUQr+DVJg6mDLiS3ECT4A1POhA1SxoL/h17BciZ2Vi+hFUxs
	bKuga09nQMCbCv9RAEtpqUJvSHIFoAIaPJHhwoQb+w==
X-Received: by 2002:a05:6402:1592:b0:6c6:e89e:ad1a with SMTP id 4fb4d7f45d1cf-6c6e89eaf9fmr547346a12.23.1797246621417;
        Mon, 14 Dec 2026 03:10:21 -0800 (PST)
Received: from [192.168.0.167] ([93.107.68.199])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0f4fdsm1900157a12.22.2026.12.14.03.10.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:10:20 -0800 (PST)
Message-ID: <7f2b2857-66bd-465f-930c-89b16ca17c9d@linaro.org>
Date: Mon, 14 Dec 2026 11:10:16 +0000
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
Subject: Re: [PATCH 2/4] media: qcom: iris: Drop PD_FLAG_DEV_LINK_ON from OPP
 power domains
To: gollusciolorenzo@gmail.com,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Hungyu Lin <dennylin0707@gmail.com>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
 <3kohBtzXggM9M9VMu1xoctc9V_FNvTZR20WLRI0lc9zrD2GxvXBrO7x8wa6qePWFl9XDuwnFQRtL4AQVJLKjwg==@protonmail.internalid>
 <20261213-iris-pm-irq-fixes-v1-2-f056af12509f@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261213-iris-pm-irq-fixes-v1-2-f056af12509f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 22:59, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> iris_init_power_domains() attaches the OPP power domains with
> PD_FLAG_DEV_LINK_ON, which passes DL_FLAG_RPM_ACTIVE to device_link_add()
> and immediately powers on the supplier domains (such as MMCX/MX) during
> probe.
> 
> iris_probe() never accesses VPU hardware and enables runtime PM with the
> device in RPM_SUSPENDED state. Because the device never transitions from
> active to suspended until a video device is opened and later closed, the
> OPP power domains remain active from boot and across s2idle.
> 
> Drop PD_FLAG_DEV_LINK_ON so the DL_FLAG_PM_RUNTIME device links keep the
> OPP power domains suspended until runtime PM resumes the Iris device.
> 
> Fixes: 38506cb7e8d2 ("media: iris: add platform driver for iris video device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

