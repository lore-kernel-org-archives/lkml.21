Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424169;
	b=k9UQfQllK7FU7iDpUbK/bm8hveBt5rIXgkaxDZkJVs2aqBpDiSB+UAvAE7x/tR8AbuxA
	 uwb6GBP+CyUgdbtWvPosWSi5DywFy+HGkD6jPkcHQmPZjzDY7cK6C4frvK4BoZ4avPu0/
	 l2aCSppVdO2x0fIuYLROren1cmJ0CfetQaXkD2W7Fgs4Y3WRVEjqOmeqCvhf9K+T5g5tY
	 j5M1eu/feL/meza05PGkPKm2x7+ry193Ah5kt5n2kNZPjLCXGz7hP2aHxjJnfB/TmdPqZ
	 1LWLk6lH4JDi263nAeBf8cfC5doUUqN7SAUfRQqkVQOZCoany+v52jo4GNEjCgQXUCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=48GkOHqexmMHYRBFQDSPm111I1QJcIH96x2+dGq/G0c=;
	b=FXcW8HUPJRYwtBuxlrfQfxQkbKs24SjaOmW5akHTReOu19Ozqizo8WM+mHiD7oqTJNrO
	 pDD4t8EyeT9/uI2gjlHAdauz8mrNi2nNnQ9RT0KgpCqtDvl8a7PsnyUGvnpBMANvR5zVK
	 RQ5dFTvm64d+3XWTGFPXKvNREH4EpR9870Rec1pJL5fA0NuoLU+40CqZwU6fc3qomi06O
	 CMtXy6klhjxe3SShREVOaViLeCWxQ5YAAH2fqz/iyW+M83l9cMRiOFynpav7j/ziZUFFT
	 tT37Q2CxxzEuf1VYIvf09Z67autcynYLrEVunAvZWnE+TfRQFiwF0eatDCJugUJRrBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u+Oag4YA;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1111C606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1111C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u+Oag4YA
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so10273725e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796424167; x=1797028967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=48GkOHqexmMHYRBFQDSPm111I1QJcIH96x2+dGq/G0c=;
        b=u+Oag4YAkcr18XF0BaFWeYTpY/3IWAq4DmjRvjuREEvCAoqiu3adyYmK0pDvgc80EX
         WMsYOWdC6Bk5F7fZ3FSaCt0VIOQUg5CkSLg82Rnnn1j2WlWnV67vaGlUHhh0uUEpYKwd
         lq0IcZ8eXtkQmz6mxHIrOP8J2lzXupv1NtfqoCMNdKdS9HvFtohJsCg33c7/Z7GP9/8l
         UPE7ZEXMcUK3zstKh0SD7BJN1r2kV+FRhmdOaCvOxwONqpioaSVXZEuo95n8htKPC9Ox
         rj1hZDS58Z3q+QRGrEiBIssRDB75k+4kxgGJD8HA+cwUzRyGulzbUoWPsPtc9osnVK2X
         nfSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424167; x=1797028967;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48GkOHqexmMHYRBFQDSPm111I1QJcIH96x2+dGq/G0c=;
        b=c5Pj/IRKzshcQH3mzs8p5GYEqEz1jiB4nqFU85zpbmQsGS0iiog9fPlxe6U/UOcAG2
         q5qCkrcSIqSlSFid06rBgANDsUjFwGWBBisfILUzlWsva6O7bBApPZFLD9m/d8eMSOR+
         Y0TPrTVjr24iETlXBJDhoSNy4PNCRRxNuj5Mq4d6rQ2M5dmh8LQY4vQbJxNDdwoQNEXL
         SE8OzBE851AOkTd65mywB6LJ+P8bUIHmx+Juwp8bdOicI1DqCb+hLgrMJCpOZS268LMN
         RAgiapea1RRDwhS6C+lT/R6+xZ72mXSEDjWmKPfSFcRIHWUMovF225e7nC2dM7FJzc6W
         yI1g==
X-Forwarded-Encrypted: i=1; AL+hErHRejWdNvBqXvrwwAkmrzCnuBJllR44yFr7TocyPpdH9mS0UqDAffb9xW15PNuXmFW1t7mpziBPgh8uUOw=@vger.kernel.org
X-Gm-Message-State: APuU4Z//GD0iy0481Z10TpgB7+EcKw0hwvjmw1yty8dwGnEZCajt9jow
	8c9aQDJBeWCO2oxZ0hJaXWLnc47RXoV2iX9jFDq5f/EUQSDYvYD9NQCAKazHZmWSZQM=
X-Gm-Gg: AZFdTZcQD8JIJN+LTadDFpuYjzfsYENIrma3dwPzDGHxUmbESoTzVV5jgV9mL+h1d/L
	qlfZ8g8gKmYVR+H0M8P9iHKK7RMaQP+aqAGsaSbCh+Y4qe342PtfiyFH/mAc7QCkClvhf+htXj4
	OSBJeIefcxNkkNchOeeoCLuQDflLNCwuM9JA0UD6rKrFDOZdabSsrnje4dkrK//6DQkDuUIrqsX
	T6OkwiK7Yy53c5hhRLydmqOUXZCKkbbIImPR6qO0ApEScPJAex/3E5TtBfVJS7SrhwZi+7/4H1o
	AY6YWygr3T5LrY66n098YI0k4DOiE9d0XjObYC9olAHYM2O9TIYfgN0+4pCsmxcOtrtuJrUU738
	BwNU2Jvo41Kz13R5iz5JujwamrKIwvhmUD6swjlA/D9qxb5tPJEOUhU9fo1iUbDldm8vyMBPItc
	3ES0YjYfXBk5uWy9nRC37lgq8Q+s0KjicPLFt7la+Ul9PhkB8x8OmGcUzZuV6gTo0fc0Sm6RgSK
	PIENg2Ej4YOOWvkjuP3vUAfvLVq5c4gajaYH5GaRMz+0yX1moR2gLlIB3pJ56fn8NaBPZxa7UBJ
	0f+2fBjnveetYtIq11hUqjeBrKxO10RmZdNQS4Y9
X-Received: by 2002:a05:600c:a0c:b0:4a5:1cf1:b7bd with SMTP id 5b1f17b1804b1-4bbeb8c97camr67023875e9.16.1796424167408;
        Fri, 04 Dec 2026 14:42:47 -0800 (PST)
Received: from [192.168.0.167] ([51.37.247.239])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm180852025e9.15.2026.12.04.14.42.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 14:42:46 -0800 (PST)
Message-ID: <ab5b9790-26f7-4cb5-a278-5f54657e36b9@linaro.org>
Date: Fri, 4 Dec 2026 22:42:44 +0000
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
Subject: Re: [PATCH v6 1/3] clk: qcom: gcc-msm8953: fix csi_phytimer_clk_src
 100MHz parent
To: Hikmah Gumelar <hikmahgumelar@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
 <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 04/12/2026 13:49, Hikmah Gumelar wrote:
> The 100 MHz entry in ftbl_csi_phytimer_clk_src selects P_GPLL0_DIV2
> with a divider of 4, leaving gcc_camss_csi0phytimer_clk stuck off on
> MSM8953 platforms.
> 
> Switch the 100 MHz parent to P_GPLL0 with a divider of 8 (800 MHz / 8 =
> 100 MHz), matching the downstream MSM8953 GCC clock table and verified
> on MSM8953 hardware with CAMSS CSIPHY enabled.
> 
> Fixes: 9bb6cfc3c77e ("clk: qcom: Add Global Clock Controller driver for MSM8953")
> Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
> ---
>   drivers/clk/qcom/gcc-msm8953.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/qcom/gcc-msm8953.c b/drivers/clk/qcom/gcc-msm8953.c
> index 8fe1d3e421440c42e50fdee1ccfc8cc91794707e..8aec5600e8375752a7882f15fb978bad5309da28 100644
> --- a/drivers/clk/qcom/gcc-msm8953.c
> +++ b/drivers/clk/qcom/gcc-msm8953.c
> @@ -964,7 +964,7 @@ static struct clk_rcg2 csi2p_clk_src = {
>   };
>   
>   static const struct freq_tbl ftbl_csi_phytimer_clk_src[] = {
> -	F(100000000, P_GPLL0_DIV2, 4, 0, 0),
> +	F(100000000, P_GPLL0, 8, 0, 0),
>   	F(200000000, P_GPLL0, 4, 0, 0),
>   	F(266670000, P_GPLL0, 3, 0, 0),
>   	{ }
> 
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
