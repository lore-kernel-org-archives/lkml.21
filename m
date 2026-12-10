Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941569;
	b=xfG52vifvJymVAhcAbWRTubDMrsIF6/EaNsWn5OhfLsxAPHEewUo+1RX4BL89PRTKydA
	 kSxbIjxRkm0px8VTNoBIEqmYhZNh6T3PtjKTXy+SHxZqI8vJ9NAcsd6cZ6gYQM/eGfHvO
	 i47whHiKLAk6MU+Tw7SdF5gQvcn77YOAtGnFa8FJGGFmSdBPGYxintyMVdMGPhSE47wX5
	 LyqDsbHPrrgIrRU0naKSc4BQZGWC4C1M/a/2eoECa6mHPSHeHYFUyIyT/5hXjjWkow+n+
	 DxaZz6tpz+TO7GLR5oR2l1tyU+TtsBiWtB+QOdViYW7py8FL7PuDzQfV5CeC5fwN68w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=p0KnHfj4itoccLfxdTyIVILaW1VKK+vUNK6eeyeM5wQ=;
	b=kWk8s8jsi1JdSmusntbHllJNdeRJeeBL1lGAlhPI5QzkFpxJuZ65pY5F3tagJDnbyKFd
	 Pn5ZOlo6O0DeOgzDrBHiyo+ik83aMBFBt+z9ymbW01yGeZG6Sp3SmZ2yijzgfYPk1MC3n
	 Floh97pXg12FIgM1d4S6wK6mzP1ruIzLiyHN1lgxRUFouJQm8e2df60zGEwPK89ZeDtFN
	 tVg6N06p0A7n9F06/qxoTl4A1kHrlNpqXxoIjAOX2C78WfdZVyuF9Dr1b9MHscPlKoKtH
	 29gslh7Lfg4hFVjiSrjfXondwNRH499RGlRRE6Ov9pkXQ1/Wb2CQi4iilRBP0rYOu8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B8wN1Skp;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C93A4606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C93A4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B8wN1Skp
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso215451f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796941567; x=1797546367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0KnHfj4itoccLfxdTyIVILaW1VKK+vUNK6eeyeM5wQ=;
        b=B8wN1SkpaC8TD5mRbc4/Pku1kxCiNQVZgUGDTdTaEeJpIupIqAPgWOhFU+6WD1iRUb
         64V8YTyAcSBm51aXwagl4RrDdypXHXnbn5M6UZoV+vwejsc9DXIuC6PlISo8KMtnJm+g
         o8BbPiX5S+VLf0UiHyUt4qcvLhpMV2ZAn+Fv0x9VWPdWRSC4yf1BaaQ8bbsAh/Lg0172
         fUqMsc5MfpgLsrQaL0aCu3pmlBymmOp33fTVcS6/8rytrIwXnZ9xj2Cpbq6/oJm/axGp
         MWc0qXNkS7qTjwmbch38nYwpSLfoBIBajTtZV8EZj3pCU0FTqP+eL9/Noz2bwGWKiTna
         jaKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941567; x=1797546367;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0KnHfj4itoccLfxdTyIVILaW1VKK+vUNK6eeyeM5wQ=;
        b=YOFu/x3gNdwBMzNzu53TJh4PIFGcwbuKxEOQeFayMcvaCXwuW+z0L//o1OM+v4agMU
         FLkQczAk/vpcUyXoVix24vfxHga9CFOX8CVh8ffXD/bpLwnV0qMxBuAwFZg5cWjzU7Dd
         xNEQXCKRDItYWT4AFcUVJ9BGayWOBlC0+lAOalo2eqNIODzklTbUg+/N75CWsKCloI7j
         9+uSJDGEUKwwQVVJFS3gZAbeHAwBLYN0YkzAoSfgh/V8NJlowJomV9kRfbaFlQw2J0Fa
         2OfwTIDDh3vimjuBvArsN2GtyluFM/rmUx3+BuDIv7iS/fJuhndF0WmHDLly8MV/m7sV
         PelQ==
X-Forwarded-Encrypted: i=1; AL+hErFn1ZM0xhNrVzN4re2k9Y5BnuQ1DzJJ9onTErP8ttwovPBwS6lekZQBKWnjsrY0e/o8DUcy8FQGNhhTfYA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8Sy7QMWmsjTGPlQK7esbj/5uOZ/qRV629kkKMrQSenUuU8UcD
	h9ak5XzVJPD4xgUuZImdxwEbBRp2LxHjUAqUnLTQCkbDV1kt19/tdWqVXt7GbhWD5SRG+VF+YFc
	I02O+l8o=
X-Gm-Gg: AZFdTZfzP24CLV0c4Dabn4VGZfr57hysk5ip0RYHO8Vc8pB6WMjpxVvSTuVHz4jxSiq
	d8oYgpq9atc9XRjxCcEOzPY2leOJ4eOR7BmA4O/gAe9eEcoQBDYim714BYMEJ/8Q4b3KQSwnaNo
	Q2KYCn39NpK58RpToHCt4GuHLufRTm+snwj7T5XjUFdHGH0k6HfhI7UAsGEjUeRy0w6KyyCZyGA
	4WYZAXgMCwEfQKBxv1zCUFEN4Mf/iAWyIh1X+RbpG7InfEB80kSOfMdVaySKURos2dH6TjEgLVq
	OnYA1wtkr3uNtn/H5TBJm/fsXv+eRVU5mZtqpfxwtCEL6T0Ri2/+M6Sn5VOogcLMOdVBIMGeObP
	eU0eRcsC78F/0mX89ATLA1AlA9V4MiO67mOb73G1cAQxN9VcPEBuX16gkUoAxHmMEH31qWbnwWu
	cF/Sew12AuNWXwbcQdfqnRk16enafL6WuhNa2lO5Ji67SxMKJ8yhq8QDOreL4bPsd4oEjBkACba
	0kBTnJF6EGaTgc1zXpBI4LyeCk07wzPC8x9Z5SGEG+D2EvWDCsgyXijvOhPtaJF6QzlZ3xtaxeL
	Al6hsoBvNXZ6W+qCxwujNdX7ebM6EgH6OljTNZsT
X-Received: by 2002:a05:6000:2c0c:b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4e33ed50aa8mr994564f8f.30.1796941566733;
        Thu, 10 Dec 2026 14:26:06 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b730asm1119660f8f.57.2026.12.10.14.26.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:26:06 -0800 (PST)
Message-ID: <c03b125c-c8e6-443c-9c1a-361bf420e939@linaro.org>
Date: Thu, 10 Dec 2026 22:26:05 +0000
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
Subject: Re: [PATCH v4 08/14] media: qcom: camss: Timestamp buffers at start
 of frame
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-8-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-8-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> Buffers are stamped from the write master done interrupt, once the frame
> has been written out to memory, while V4L2 defines vb2_buf.timestamp as
> the time the first data byte was captured. Use the SOF time the CSID
> already computes instead, handed to the VFE the same way as the SOF
> sequence number. Hardware without SOF tracking keeps using the buf done
> time.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
