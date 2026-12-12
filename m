Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069849;
	b=XF1vhSkWw/PQXQPQBiWvkfBoNIzmemzVCPL9dptRCk2X92mky0IAOkJyVG4z3uCQRVxB
	 zuY/g/Czm7Dpv7m9vWHdzVRXJLf2+QQAU5GFlEsWx4xI2czAKEoN6pguQpq0musNy9EOu
	 az+TOld94u0wZ+Ppev6cm/1LO0ZJAj+c8hY9yQ6+NjtM/1Cj7q9cxEeEXcZbivpm0kJmf
	 9n1HsriMmihwVC6+CbVcqucHP7yQZtxaKafDraVBjbokm+XnNrOYcblK9gU3yQ/CUrYqy
	 H6q5a1BXkxbw99pgBD393fCpbKLKhHguhcxjK0WFM4nfPrqLlh+gWshpUkplYwb5Y6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZQjZlZMHkJ/iFeewCtUvr5pRJfb5ILPjN3RPqskAbp0=;
	b=SB3FMgNDRUtylFTelpS6DxbQ4KRwLHIhci5J0rfqv+6QbCsKf6skx/pNlhRsRi7rJSS6
	 WslVLcBYid57KGbUCg+nSzyFr8lmB2esSgI64K8006A0aCcyQjzLsNqaYfMS9/izICJ0A
	 5D9FkR6+Mkgdro8hhNWLmhyVhK+06Y7mAA/J8KVxP/nDLzmkt5RLflIh9iTmWD4MWMVvy
	 9G1iHevMppB9xt0xBU4RoIC1DAnBg+OXbzvedYdYi6VbNhd8054b50qQy6V14R9N8m2oc
	 kdz4xhjQBqpj1BPE9+NQLMBEI8U3UxV5I9tlYW/s+q7HpeLo9bF0mTHwC/fsD8QkEqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEr+Nu6g;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD613606A330
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD613606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEr+Nu6g
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-89d6bd67045so807037b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069848; x=1797674648; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZQjZlZMHkJ/iFeewCtUvr5pRJfb5ILPjN3RPqskAbp0=;
        b=NEr+Nu6g8DwcQzpuMo3MEJnEP98ORhPDZaRvfVaK66fuZbaGKtUH16A5HaeVzTB/OR
         2FqIuMDAG0ss2EFYjUvhtVFfB0+iGbSF1YoCs2HKVXACOwzdmaWvOzRbJ+pnsx08IGrA
         Sz0aJJIHiWnu/4Wxb4V38oyARXOH0YUkpnfLa3ED8zVEQEgoAUDv5fHt/GuQf8wvfbii
         jMkGtLvpoWDZpaGtI/cCzdXzLBNG7B3+sbmF0zS7Zjl8lIEyNWtJA60/O5qhI3snvW28
         b5ys87wufWvFZj4D7TzgSqJS3Q3vD4Hc4yiD47o71UTlF0oXwYMKq+0GWOzdDDJLp66M
         M7/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069848; x=1797674648;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQjZlZMHkJ/iFeewCtUvr5pRJfb5ILPjN3RPqskAbp0=;
        b=z9MkZ6g062f7iZtv0DysqhTCg0wYNS8qygMkRJe8kDCWBgxe7kKjG4G0vyTU5ecxLl
         +oNuV7Svgy+A/3XoDhKnTqdcOL6GBIxiAxs3cVymlshRcgzkJaUa25T9OCFViZVh/JcD
         FR0yG0jGIztKtcDY+fu89bV2EYLy0jSys2EPiLvEAYailE1BXYI1f3RGAO5qUQIAIava
         dFkB89nS1/91PCx9neQKgCa8YyPWdmcYGd2il2KzLT4q7/f4yJ9eC5PjlZLZCGDP+93X
         6dY+Xj6KS2pd12AwS8y2mzaVajTVanDY30fCxdCJ0a5ph9OJwVJ1q16ntgtHUMjmX8iv
         wVvQ==
X-Forwarded-Encrypted: i=1; AL+hErGKc9oWPZVWcJCVrrOQtgMbHnHvpRqqaHZMcjvtkshTU1l2MUZsANJAMrwo8pQ3W2jh8S21HMWa12vNwog=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgwaoC0IM1PAzGchpmzWLB1MFh/0eG5MdvUOzvHPMuhx68sRUp
	gB87clEsPW2fIXQJhbI0MxxNIDrzp1VB508mtW+s4vCc81oPYUULSGc=
X-Gm-Gg: AZFdTZcOyrIZ6qxHKyI4dX2tRgAV1A2TJEHRy+tGbQbLFdGIbj7WxI9rrTtVHZwOKMo
	24wJ3//A1lI7Ru+ggsIe1/SOMkQwpkL+/pcRMccKR3iL3ukHhIKI+rc4gsQOX1BLNpFcjuS80Ga
	p8HaL84KYcKZfr1+1xT5p7APtKnOCUVZmVanNAn+D1vUViukaWM5axcvIp3jdf5IvWZbUnUOhNK
	ANmTVxMriu/J9CiQR4QjUFZHXxq5OU68OcgCqx1bzm71oCZNObo1e0Yxjhk+I7kXfUJ8G98Xo17
	t+73f7mPNjfi64t6bCwzlMn55mXMvpK81jZKuPWbWF4od/kdjsVvJVgLcI4OZiumGmVHbEyP5MR
	Qi8Q1tU7i+k00EMOzF+70rcGM3JIZjnALZiBvOG7Tl153Gdpth3NNL30f8oaXyr1THv1JY2QxV6
	WuHtDMPJ6ljNRxLAR3YIx38/bpnOLKsl88fKmEJMJwp3yFcBQLLk4kpjXGVi58ih/u3yrAnC8l+
	3Crl7DWKMPPhFdAYsZNPGS+B6pHZPmwDZfgqRNMbuzZJf6WF7SeEkDBV9bteXWbJCFK84yPsFI6
	hQAvtSzN9rWjC9k6iearwQvfLkP4OpwR9nkiqF7RHRbgxcsTgNgBGqw96pB58yE=
X-Received: by 2002:a05:6a00:1d0f:b0:89f:3447:2ddd with SMTP id d2e1a72fcca58-8e93e02af69mr1279032b3a.30.1797069848154;
        Sat, 12 Dec 2026 02:04:08 -0800 (PST)
Received: from [10.1.1.198] ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea06664e78sm357366b3a.5.2026.12.12.02.04.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:04:07 -0800 (PST)
Message-ID: <170f5197-775b-421c-99ec-a14a483c56de@gmail.com>
Date: Sat, 12 Dec 2026 02:04:06 -0800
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
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: robin.clark@oss.qualcomm.com, Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Xilin Wu <sophon@radxa.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, regressions@lists.linux.dev,
 Thorsten Leemhuis <regressions@leemhuis.info>
References: <20261104072048.3486286-1-burke.cates@gmail.com>
 <5q53k4tfz6c3mk5sn3yx4euv6eprp42olmv4cnwgw3n4v2dnke@toqmayttlpke>
Content-Language: en-US
From: Burke Cates <burke.cates@gmail.com>
In-Reply-To: <5q53k4tfz6c3mk5sn3yx4euv6eprp42olmv4cnwgw3n4v2dnke@toqmayttlpke>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 06/12/2026 03:20, Dmitry Baryshkov wrote:
> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Hi Dmitry,

Thanks for the review. I see it landed in msm-next. Any chance it could go into msm-fixes for 7.4 as well, since it fixes a regression from 7.4-rc1?

Thanks,
Burke
