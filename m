Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065140;
	b=t+xENfPn0hvna2pXgWaCOh2xRbrt3Mpt366qe5bvexmWxUhft1/tAEGGzieRm+eve8s+
	 BmPuMilMt4wswRbpLXQJr084D3Tc8trQTYH8a+cD2Li4OgPTI8lQi6FiUdB6mxqkQySHt
	 ar6LkEujNU1RpuEzJoYu429beDe6+xDREolR03SYZegAbm1zyTTiUDzUGwXKX2SuCtn0z
	 We4BqVDPh6ofIeHjBW9CiVwud1FfXpn0xtONuGsxbZQz8r87N9uevBexr40UG99UF9hyp
	 YdWHzzwPd1Cw7ukTeBMx3medj9rn0dsW1GliQ+q2yzYG2gmoG0Hmdc0+cdjdyiss+MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID;
	bh=aIsZJXI5Lo8+PdPjRJD0pmSaBhJe4j7wUZ+UtDA9w08=;
	b=MW4fuOuaSmBN53OALpUKBT9Mg+r5A3yIX7IDdylzMl0reoHUYsuAzr0XcmK6YvqGx1+E
	 dPMV0pF5NonMluFs93ioKZY5+kzirGttwD6uRttSnaHtMP7h6JH2021uRPsZF9wOpJiZq
	 Bg61v2H3hyr7JbXvpljGfJSpT4AekyYblINuOok8p+AS2NLjr4A+aKHeKEM3TpR4hr2q6
	 g0alrWJYBclvTpeuvldnfXa3/zvLGMIUEi7RohqRB2B8tU9YdMY3mnNtr9L8q+W85Hd2a
	 qQdvcD6qyKYO2dnEK9/3t5F8ZfNEvouVmp4qstxjJD3/ZXbrom18DCmGHsNFd+jYktg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usGbu5Cc;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D04606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D04606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usGbu5Cc
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b01c2f2aa1so13962531fa.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065138; x=1797669938; darn=vger.kernel.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIsZJXI5Lo8+PdPjRJD0pmSaBhJe4j7wUZ+UtDA9w08=;
        b=usGbu5Ccj96xELMCElijd5J2hE9yiQvnqaPvB5WAC8SQwMJf/juNKjuBvCvcWHV2wO
         y7wnFeaOrOLrugbkX4YxazYlNK+2TB6kFTOaGh0bRB+JnRl/w+cIjYtM6Yx7vXLT2hcG
         U6hcQk94ViosvepfcMH7PNW4VTu0AEaMwaar4XbszA1H7CNZ3xt/zjDVdnrer2auMzKu
         6J0xWekT2/5pOkK2Y/4Z9CJSRBs9XT0wqyJ4CYMdbEftRzLhkSwVkd1CV5v/6Rnd5h29
         lC0PePQNCxz5uAnq4YWOihxGtBXAxNOmHemkXx/QSmtLnc7Sp6RGlXxceRvZoGaInfF5
         YNnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065138; x=1797669938;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aIsZJXI5Lo8+PdPjRJD0pmSaBhJe4j7wUZ+UtDA9w08=;
        b=AyYhY9bKLcY1zKZTHeZz00w4N7ke0K1kXvcyNlpm4xmzA/eHmMZh8RPkjKoS/aAwvH
         ond+4hjyZGMd9rhJH3/m7CshrtP7tt2vefVVfSPYtlXd/3LI+62FLIpFUPP/SloDKOg5
         tBFUaWf2vj14N6EoVcnI068u2NxJ+l4WfFso5vBYE3j4Tv/xO26PKg2nv2cBQbJK83d7
         CsO7FoQkCyen/Jgm70RKeoZKre2JJnLVIcOo51J6TP7Pr5ZzgUYuk5/rVYgNV8426lfj
         Lu8I4SxjXsKxMH8I6Em3wqQgtdprlFmj8d6/QimJxLaIyYjwrxLUaVBoPXihrtQnffea
         fkuw==
X-Forwarded-Encrypted: i=1; AL+hErH8EMTSNz0R/pFbDUJV9N1opspZsp0bFO5Jeqln2z7X6NiJzdOdpoNrEhwbA7ZhgOSFxZPZBJxafRupmWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0A6ZHOF6KtY5KYHM6Y4wj8Jxyy2skzSlG6qzdpSy3C4IXy70f
	nU6FFNiwuI/kGQjOxdvRHcO0F5Yix04f3HcI9t9k3fwZT8f8VGJPy39F
X-Gm-Gg: AZFdTZfmH44+lgOx+jUPU7ocKPhrUZqhVm/ZKlAlBPxFJTAKyHXOBxIJIO3F/ZSKLCV
	unb+we3h/WULByyoYbrpnGbyCIHnIZhyJxhsK7WBoxv+hAtq7WNajtyapsX70h3S5nALXa0cKjw
	mQX6vnSL1k7Iy/hjDTJgyBalBCb2jImjZSmeaqsOY+pJie3N+i2mwaljwu+y1ZuKJESoauNptsK
	LDRC3n4YAqcSsZgiVeShwkD5xkteetrJ79seVD4+lsnXlvqAWRZ6VEE7xDyc7HIQC4i1QhTbC+B
	dq05ToedeClvClC8WGnyhmCJCExBQ+f3Su9h9BpMMS6ppIDJE1SQtMMlMBLXF14jrUttxkgi1vz
	hFl2hMPpO9frZ8zNuWIoH9E1F7EroCDhpjCJNGMfHC0hIHgd4nwMACm6zFsF4oqofwYFTqfRIdm
	4bA0qP1JgUzj5rqAnePAssQfdulWq0YYHQEM63u0x8/nfw6//5fMeJryxacWiocfrGTMXDDn4Kh
	deEcEMsHRPc412wYQhHr10AIJ49nyIYiahldQp6yfuv7R1wgpav4nNXY/8GFSkATJEXk7iqpAgy
	MY6gCdHLZNYJCv9z3pMZd1m+kck0ZGnvKM+aNZXwQddwW7Lib/HzXOo=
X-Received: by 2002:a05:6512:b93:b0:5c1:ace3:1313 with SMTP id 2adb3069b0e04-5c5189507demr102465e87.29.1797065137838;
        Sat, 12 Dec 2026 00:45:37 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c518f36a01sm58709e87.11.2026.12.12.00.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:45:37 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-gpio@vger.kernel.org
Subject: Re: [PATCH v7 3/6] clk: Add Cortina Systems CS7542 clocks
In-Reply-To: <179685725722.364129.13176771017870447526.b4-review@b4>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-3-94bc3b586968@gmail.com>
 <179685725722.364129.13176771017870447526.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 11:45:22 +0300
Message-ID: <179706512247.4.6828433271457472473.cs7542-clock-dividers@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi Brian,

I made the provider selectable on ARM without ARCH_CORTINA_ACCESS
and kept COMPILE_TEST for other architectures.

I also checked all seven strap values in both GPL trees [1, 2].
The nominal APB rate matches CPU divided by 4, 6, 7, 8, 9, 5 and 5,
respectively. AXI matches CPU divided by 3, 4, 5, 5, 6, 5 and 6
when rounded to the nearest Hz. The standard fixed-factor helper
would report 141666666 Hz for strap 6 instead of 141666667 Hz.

I can account for the rates, but I have not found a description of
the physical parent. The code only reads one strap field. APB is
needed for the system timer before CPU and AXI are published.
Using CPU as the APB parent would require bringing up that parent
early as well.

Do you know of a reference that distinguishes a divider on the CPU
clock from separate outputs of a shared PLL? Would it be reasonable
to keep the nominal rates until we can verify that relationship?

[1] https://github.com/futuretekinc/cortina/blob/aafa3821f0934eebe8137726d4e6d5994c1ac3fa/linux-2.6.36/arch/arm/mach-goldengate/core.c#L272
[2] https://github.com/futuretekinc/cortina/blob/aafa3821f0934eebe8137726d4e6d5994c1ac3fa/linux-3.8.0/arch/arm/mach-goldengate/core.c#L272

Thanks,
Fil

