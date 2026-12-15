Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346247;
	b=lMJb/bDZnzSz5tAjLO7RxRc8zUhIGODTcWU6m5ZlV6FjhcyLmNvVpgfCxBbe3LqLbDUC
	 3mXqHoXTAVvy0h4rXc5zhKSnF2p7f3DCbwHYIqQ8Qx2uTj1PKU/gvALcZamn669t2jqkA
	 ZwmYIGZfUlQkGf0N7RXvFDBcju/hx9ziw/7KDbUwzb8Zsekuwd/JAOiiOO2bRvsmMVkzB
	 hU9iJuHRd3cw3cmq4XutsG0s2lc1MPoHNAB4W/7ZlIVQmYc9+fqqDzFn9KzQR7WU51UN7
	 d7pelvE+BF1LlKqwamTyOEZ2zMV0ZygKGy6aJxbcV3BFW0eEzTqW4tz7lCa7XKkF12w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0v/8WdDJ3W9yJ7wV9G4Q9SXqFdKYrvEhx621R0T7J2s=;
	b=WwZdUgT/LMUp2DDI/oRgsfOsOOcPZMoME+Ir/89NmBjLlP0sBtvXva7KdTPSpolEVVnx
	 mw0F513LsTjK8oLiqZth1VvNYS51qn9xR7AUBvt3bC+3H8OBShwN7AIQd8AYNarr0ktKv
	 1rR0tAGMq4kZHRDJjOCURGKjdwzk8HVseKF9EI4qVfyb0jt04T2rmvUexkOYwW3MH90fG
	 4pXH8nSQdtMiJPzLyCuDi5KPglgdjZkVKjEh0t8o6+dhAMfxxL8/Pi5B+xODs+yNrmyRb
	 xLzphVxN0jAFOVT1mj+Q+21jrbhxBrLK/2TSl4pktTDtQtr6ZRyxQ3BwbxpLHja6JxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vj8VR+Dl;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1D4606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D1D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vj8VR+Dl
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so7931665e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797346246; x=1797951046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0v/8WdDJ3W9yJ7wV9G4Q9SXqFdKYrvEhx621R0T7J2s=;
        b=vj8VR+DlHLXfed8LFR035jDOQaW76O0wxg3yrRmyLEf2Hbvpl4sRj/uuYYg98LNcbT
         iu8IhYPwjFGkvnCE1elQjc+UkGrhzJo2JGMXT3c3Ndp+khO5l3ufq3QCqfUkmpBMwvAS
         E6Oy1ljHmFZqos70vHoqODh1to1r9dImUrp/4iYlDb8EYkqvtIv66Y4tupjV1QmKTcNk
         ytg0GGsAoiIMOywoerAKtRp9jact4qOhzWt+EB275RJRD86FD0JKbn2gBMLTb7Sfof0B
         FUKP97qa6/P4OE7YDKPl8uiGW31hT2nLxZ1Z9B7r79MXkMqKDLJ2OWknjzAcMUJGXNVW
         CttQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346246; x=1797951046;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0v/8WdDJ3W9yJ7wV9G4Q9SXqFdKYrvEhx621R0T7J2s=;
        b=Kys5AKe7o/bfJGgiJLUGUwHC/0sgBURUohsAYJujZbyXlvtjlZItNRsbVKDVK8sSBx
         +HYDvF8iyOF4pe/qEhJ/9avD9PPR4JuGtqlcIjuDt5vJ3Dpc3pi+EfpADpAaGYJ2JjNa
         lkr9VANnhsp05xSpQHbrI6DrzQ6XWD+mSvPAxYi0pV/qUzbVuRcaelEdC25jethpwrbQ
         qarmTB/Idr5gDgrZtXQyK9lyDUkZgtimGj15grAMB4HYtRUq/PjI/Pj000sQVXfDLy++
         e1NdETiOJtDIPxHdw3chKvOmu4vQIl04VFPnNItXUuHdRLSMJc7KeYDtQ5feiU+a02fc
         wm6g==
X-Forwarded-Encrypted: i=1; AL+hErEgg+x9aLde8es9QWCgHFCFV9AclkpOBleKGD3QBc9iOwcH6VffGIFKRQ6wkb9Ah8qRxqV/KZnPhh2EXDk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwHYoMI7rVlAjGcN8OqCWBehEjSS/ikst/s+2PI0nyEH5/GpQs
	p+P91nyXURKbdk/rTwnBH/bqkRkl6SLPWZPPAjO5R2aB9LgEal09dabDaiPWb8zBZk8=
X-Gm-Gg: AZFdTZd5DURsVKcUqLuEDc0cqLzUQNvdKl3zEMjlyNxJ3FB3TnTo8hbhAtdFn4PTH3Q
	eVtcVkbILKPKZF5JSamfRShGgxxjAh36ff1OnyP3QauWX8IhCYQP6j3i3KvxP+Y6s3AR8m5AEqz
	uM8w9bcubWT7dr0Kw2hgqe/ufjqN3h4wnpoZxoWAo+/BpyWZ9XaYjPDEH6yoGihsV97ZvcFb+EA
	aca2Sd4YTkuOk2IT8Yc6EFiQsKAzJ1cR6tA14Xa5vygwnuSUf0PGqNXgak6/trCBFU7GyQhdz59
	QXSfACx7iCtfj6RuRfWN2l5rkNhFWSBRzK/+Svoj1n4NvQ+GC3R9xhjf5m5Ua3RLaWA9XZrZWGz
	zNzSAyr6Y4Iksq7y2SrtU7w3kdDRn6m4vWTxfDr3qy5IQFIFZzDA4KtTJMfTga28zh2cCr/v8Gd
	KXubHt9/LjLYeP99dpNrKkii1XsNQegzwt0FjeOTdya3WOYSk1hERWjKEja0BZsi7dTp16hWMNb
	YAOu9joMaLh+jW356/ooUHUA6FN2Fyb/D66UGuOLpGolQGLQ+4wY984a7DOIfhTRSBLo/8wBuwF
	Ovi7x/2d1Ei403TvWUJE2ZXGxYxH2za0+1pJcEIdiWe6AKZd7THkfGSXp/hrpi5aniMdEkrrdNJ
	yT1lIlutes3o=
X-Received: by 2002:a05:600c:83c7:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bc368cadf5mr163445505e9.33.1797346245822;
        Tue, 15 Dec 2026 06:50:45 -0800 (PST)
Received: from [192.168.0.167] ([109.77.132.124])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm60265015e9.13.2026.12.15.06.50.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:50:45 -0800 (PST)
Message-ID: <741b68cb-2c25-41de-9b82-c7392f4dd350@linaro.org>
Date: Tue, 15 Dec 2026 14:50:44 +0000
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
Subject: Re: [PATCH 2/2] media: qcom: camss: Suspend PM clocks on runtime
 resume failure
To: gollusciolorenzo@gmail.com,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-2-5a262995f188@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261215-camss-runtime-resume-cleanup-v1-2-5a262995f188@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 13:12, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> camss_runtime_resume() enables the shared PM clocks with pm_clk_resume()
> before voting on interconnect bandwidth. When icc_set_bw() fails, it
> returns without calling pm_clk_suspend(), leaving those clocks enabled
> on a runtime-suspended device.
> 
> Call pm_clk_suspend() on the error path under CONFIG_PM_CLK.
> 
> Fixes: e4a73365ec8c ("media: qcom: camss: Add PM clock support and integrate with runtime PM")

Not the correct Fixes:

---
bod
