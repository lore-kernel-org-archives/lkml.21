Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941400;
	b=2siwDHQa55/bc6NvqW2B6mKb0St+vQhVL4/zOETyjYnPiUaAM7T3C6sBb7kJi0xcW8sR
	 I1PRN8PLsOIdcRIdsuoa3AB64OvIHlDYBylqlYlQhdnFZ5b32riF4UXVAgr2Cvf+VbABe
	 953icRhmOFU0EtpyO8Pn2vgR9yQuUmQTn9OGI48FcTyQM7Bx7sh/ODdfqSkjLuWpVI+Qe
	 K4H5m2L4x1Gxnd56hqsAh+3phiT58IQrIUQmCGAZPOvUROWx5ir8ld/4O/V25QzJ0XdgR
	 RhEfQ31aLpcT6PhhwhTFV4oucHZgcoxq820Vvlu1w7utQbdJ1MXIaU8o69BqQWOaeUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=l1qAoauHQQiB1Wk0GPVbKyi8w0Fk4bcnBqB+XJzpUkw=;
	b=g5RkYynHolX8CeSBOdKWydblk+J50ACt4/S11nJ/I7Nu8TuAr+M5EztHmAg1KzagzHOL
	 iUYO7qDLX8T9TnM9yTigG379hWxSms5H67ajh5hmNHUr+at+pwWC7bAMbpIzhJwtqolrc
	 j6NRP0XWLyBUF/ZjAhzlV3nqMM4sxDBWavDXV4/KByUf89zPDRQXfxvlsnjPu8T/nbkXg
	 IYi+njPKFu8pChmCg6rQfpDTDaCzoN58jSmILN4MI7pIW/k5Uh6dYYQ3KUP+FmVba+GwJ
	 z82ajR1miDpK6MJhK9B9IQBIFe3jF68OBFsMPXH0bEnuYKWyAZHYx8+XA7nXaWZKsjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vSJiJhUl;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EA5606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45EA5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vSJiJhUl
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so599445e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796941397; x=1797546197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l1qAoauHQQiB1Wk0GPVbKyi8w0Fk4bcnBqB+XJzpUkw=;
        b=vSJiJhUlODeOGCQFPAO/xeHRj+nbOjdIc3GwptlfcG9gfB5b/+thSRF6G8mOPS0CcP
         zE/cc0oVgFIcC3kiukXBPu/8x/vP2cca/kPuMtSpCQ/10c8XMPVMU8GWywCPbLphBad2
         HWb+z6Bn7tXKBm/e3h/yVqg8Zyk4crn0VTRmaPeljdzvPFyT5yDnlJQf3kWl6AZ5OB3W
         L8V/2Z+jH4aa3f9ZcwlW68lySGgmX6dID/c3SLUYUEXkz8F67ihRyaO7L88QMAWXwT3k
         WXjXKylEtwvVedvn6gYX/wWLS2n/FYuCfRGHKeIWUIji2uVu3trXS1LYmagiTo45o5Bh
         cg5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941397; x=1797546197;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l1qAoauHQQiB1Wk0GPVbKyi8w0Fk4bcnBqB+XJzpUkw=;
        b=xYEfuaUmBAoUN2Z1r3A8XqNf7UXfRvd+DqkeZHiiDC2tA+qCDpXnWSqq6iflqM0xUV
         /+lWoqyLxyWKu6XAmrVdBXisLj1USBd8NbTIU+/wEMD31DUx3qNK6glO/DPzm8EC+y1e
         Q0nZfxIGyTV5vphLkao+lwMFwFyJfOC2E1hkBml7qlC3tHy2ApEg9+y1Tbk0qevhhKCU
         gMqJUOKK3HrATyc9gzQ0w/a9v3z61tczwmBkUjIjgbTyWZHFQrogIzip0VGpybyWDK/W
         OxPyDCyvoWW826VuJ+V67lkb3NT8zu0pjoYAebnsaqLAUZ8/8x5RVaWyQR9EfbWU01hz
         zKww==
X-Forwarded-Encrypted: i=1; AL+hErHDhDS4KaQ0bMOpa3wlz/p3M4d942xB9a+2nsUtURnhHvDjtoIf1wF8snODcKK9XXQGCRcUrvZWKe/N70I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HmBSV+/WBBLud6L3m0xkv4zIb6cbKnQaFxH15VtOCSToentbb
	qEksOw+uEdPW4PEA7xV2DRBiq1e9xEWZHg2C79++VAlXrYzANJpSWgGjToIqUK3S2is=
X-Gm-Gg: AZFdTZdQIfPK0kjSNawfiUhvoUFXtRT/f4XdCPY9AdydI6nY2l8Lgm/f32lFVll4Mql
	BBV5zMKUsaPTb+ZfzawpoUZ4vLvfMVjRqJBH2y1chxx7+jfb5Hq3tELifTOJELIb6b/D60k/J1l
	jVnajgUSxSWZquhicBf4zKWT3r3O1x1W0IMH4NpSkX0dtQCMplk7C8SfO7a47z9SBGeF/v73Tu8
	KRuiSQrjYdXkOhK8u1FHZoO9QjSKnuGn0IOMbu/KNp1E0EWLCFdd+Rr5E6FCZ9JP891FT3S4gov
	/xomoEbwSWbWhMkMGfYcpHqDuxghoai06dnhvwoDUKjrw139gmiKnwNnZ0+wHoJENTuP2XPDRav
	H1IWSHYdSbwcewtwdRk0X34iQiK67qt9sIbzVWnvtWSYABhCqkRlhVpwD5vfWbFcOfhPhDg+ML/
	jOM8fKbEaR8fAPW/bdA8f2Ca9EiCnnP/zQnfu7S1+rjIiDMJHhCvVxFrBLCSYFx78YDT+ZKwTs/
	p3ReBuRO8odbGcy29s+jmLzl0yGD8Mdtx0aPD3eFxLQ+a+b0j3u03+xhLb+o+a/73sXMXSdo5fc
	nps9h9LYZVLdL/mL8PDSILO0VnBrPSMMejC4k4bJ
X-Received: by 2002:a05:600c:3e0d:b0:4bc:2616:6f91 with SMTP id 5b1f17b1804b1-4bc27a34038mr14088455e9.25.1796941397594;
        Thu, 10 Dec 2026 14:23:17 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm588515e9.6.2026.12.10.14.23.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:23:15 -0800 (PST)
Message-ID: <0a838c76-80e4-4f90-a9a1-9b4eff5f5bd1@linaro.org>
Date: Thu, 10 Dec 2026 22:23:13 +0000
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
Subject: Re: [PATCH v4 03/14] media: qcom: camss: csid-340: Report the
 hardware SOF timestamp
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org,
 Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-3-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-3-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> The CSID latches the global timestamp counter at start-of-frame into a
> per-interface register pair. Implement the sof_ts operation to
> read it, so that the frame sync event carries the time the frame
> actually started rather than the time the interrupt handler ran.
> 
> Measured on QCM2290 that removes around 36 us of delay, with ~8 us of
> jitter, from the timestamp userspace sees on a 60 fps stream.
> 
> TIMESTAMP_EN is not at the same bit in the PIX and the RDI layouts of
> CSID_CFG0, so replace the single define with one for each.
> 
> Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
