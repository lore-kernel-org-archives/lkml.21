Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949163;
	b=LOFMDK4ONlJPEkhFYU8RgfhTeBCyWDalWZUm32disiudnoyx72LkoMSsYi4+17sA/TbU
	 oO7uWU7s21H8UVCH8beA+IukmoJ71RVwJ1yu5ua/D9GtYSAy4laQTWGB3ZXfm3+KL/cmG
	 rPOXizs8rOWKWBqnhojc8NnQSVn0KVE7l+FMnkNovu/S4aj7uyRU9h25ixHCXtD32CnP4
	 I+yIRRMmHV1M/wE2xvkhZN0UTr8PHvp3AZ8CkNV5IEZlkjqpyVRkgZW0KG6SlWoXZW5eM
	 awe3UTUZI5qMLQIm31bSCQKk8yPugz9Xdtsut29NSfQ1aDljIYT72eDo9hNM3+lHX1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KwH/tpvDViKMG8FgMo8Z9Q/n0xcZVdVyTpOP57vAfsA=;
	b=lQ9DmVH8OEzNioS6AjRc0J0p/PVy/04kmIi1leyehLCiRFf64L/hvy2GrGtGPYrzKO5m
	 3enrurreX0n7xdPYYWxsI+aMD5ZT0CBasunt4gc9cfCXGB5qB/uyEr5f2xAokQXtxdHKI
	 vab01yfGa+RzBTW6m83ry+8sn64i2+wKl38r4vBe4mNu77X26yGeOkoj3nJAb4ZEFGhOH
	 J9cqMfQVxM862CaamK6MhlEo/NBJ7IJlcpoURRRv9vGp+hnKQ7N+jMgPKJ2+ivuC7snKy
	 dfLDZ9jgzmQQFn1v4BWYvheVvl7lLdRj5UZIY/jmK8AEI8YT74PjWnkUWdj+3lL8AJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PpD9FoGx;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C293E606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C293E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PpD9FoGx
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so964055e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796949161; x=1797553961; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KwH/tpvDViKMG8FgMo8Z9Q/n0xcZVdVyTpOP57vAfsA=;
        b=PpD9FoGxKCHZq4z29BL40a6UBBwQCEfl6iZZA3reGN1qUe0IV8OUq+eAOOV9qZpkq4
         fWapW2f8zcaxXapWi3wP2797iQKyYMQ4NoLFvZMTLZmfGgDH7oWCjS3ABldZQbs4TdVh
         jLb/NQGmaHGLrFEnpWmRC2zK9YHoXv5d2sgZwFVU0Us8iQ20qay5Um8OIG9yHX/nyNXD
         sgsJW9i7PC3nAN8alG1nckzrbKoj46t3wUB/eSrKcfzeXzw5/pegwR+APzJ+h3qXUe44
         /mR7mOzBm13V/Rw2inmAwsdU1BjQ/TlEF8nk+DCPgBKdydcNUPL0DIFRahowTNHJcaTL
         Ki3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949161; x=1797553961;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KwH/tpvDViKMG8FgMo8Z9Q/n0xcZVdVyTpOP57vAfsA=;
        b=py2+qDRoVlDrZQPNMtrYB9coknnZEgjCuiTKm4ViwNgyifDP5fFX8tpzB174DSct0P
         mnn031NnP2FX7g4WF0DOdigqKRcCep+XRobdQ5QPLo4gLcbXgbCX1azz3SS051Vl3chr
         BASE2TX7LhsUMWFAHKGoOKMWEV3LIlUBmDxNWHbcpDIg2msvD2aNoWRSKX9z31KxwDTn
         Ab2m7EU4uJ6iyRSlJ8LpgwvRiBlfz9GolX+pHcY5U8I7qM8e2MNGAKsDs26lYoFdvTCv
         NcS22xHSSnC8pOPBNK7l8/RUDF/EQzLm2VNllSU4dY/4J7DluC8Wj0Yz1mGBbo9uzvGl
         PJ1Q==
X-Forwarded-Encrypted: i=1; AL+hErGiHcVVdT4yCUTRLRKUxnL/n4mRipTr6hEtaN+jxm6Rf276IhnIrcULbO/GWb0T/kDd/J5p6VoPU899pXA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LkpXgrMKJ/C9a+0phF5aOMCIl2xkK5iqzEe8T/vj7Dre8QTLr
	QAdOCymaZEWzfF+tr8tHisJ7qdU5AItnJHEYmqBdJ9hiojylopdChQvbfusQfML0BDI=
X-Gm-Gg: AZFdTZd6OeaI3TODCcdxqdFB+ynq8q5yYSGWSZo2/LCUrnPFYLawwBE9Jw5AaR1sgv9
	ydTB9LXVTKpMtBC0NwfANJC4Qa932zMht26yffJvwCxlM2UU2tJ/LP4x6CFkDiET64+r7Rw1sSC
	U03rMPlaWVPYhTcIgoJqR1DwtTNEu12ety0vb7Oox5l7prPrA/RWVTy2vXaNM7YKH6gDuPYyCMc
	+RYn2NDezV2bA4Yh4zHP+Y1FP9pjdaK+ZLipkKjP5kO4RQz4N0NHFPfdi3z4xu1Dd3/WVMU1Hkp
	uIr3LClJJMzmyVPp3WSPnCppivL9o6gr+shF55TqMtlcTAsUBe3/8o+TRWRiTYze4mICqCqc9Ui
	ERWmfcgKbEMTuGJ+yWhjThJerAKaOlI1AET+0iFnEgrVt8DFzeelvahs5jOYBxTq2IN70xE49uX
	eeu4Gfo6jxKIi5wbbiFHQscs4hIGa1/WVijbs9j5nfITpwTT+fy8qUf8AeRFABV062TSffzphlh
	94vmP7jRbQKdqGuNwQeuE/TfC/ZCPQvLFUn/OQMLEbW6rjwWBxnvLrKNRTPqVBlMTrcIWoWPvWr
	1nvGxuG5WXBLtViKrdcqLz0VbzOnQPDUqDmle68h
X-Received: by 2002:a05:600d:11a:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bc279fd684mr12080785e9.11.1796949160838;
        Thu, 10 Dec 2026 16:32:40 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0e290sm13771185e9.0.2026.12.10.16.32.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:32:40 -0800 (PST)
Message-ID: <3f01185e-90d2-4dc7-8cd3-4db849a12a89@linaro.org>
Date: Fri, 11 Dec 2026 00:32:38 +0000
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
Subject: Re: [PATCH 3/4] media: iris: Return the real error when the m2m setup
 in iris_open fails
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Stefan Schmidt <stefan.schmidt@linaro.org>,
 Hans Verkuil <hverkuil@kernel.org>, Vedang Nagar <quic_vnagar@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-3-c932ddcee73a@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-3-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 10:22, Gourav Kumar wrote:
> Creating the m2m device and context returns an ERR_PTR() carrying the
> reason for the failure, but open replaces it with -EINVAL. User space
> therefore cannot tell an out-of-memory condition from an invalid
> request, and may treat a transient failure as a programming error.
> 
> Neither function returns NULL, so use IS_ERR() instead of
> IS_ERR_OR_NULL() and return the error from the pointer.
> 
> Cc: stable@vger.kernel.org
> Fixes: fa186c97e3d2 ("media: iris: implement iris v4l2 file ops")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
