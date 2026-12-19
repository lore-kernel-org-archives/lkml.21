Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720798;
	b=gnc6n6G4ZEdM5ZjFmB0r1XTAEbEjAVoy1phrtsP2YYpqjNIt0X/Wt8nhV+IQzaN2rGWQ
	 LuJtMHEmfSjA4J9ulbWmC8ZuWr2Pf+knGIEaw/nwkXHfdQVpWWsk7ZhsRIeKx0apTeZY+
	 jJBeP4NxmdJ7X36l41D/kAofupT7Oj3RHV/xnAWtdFweVCb8ynSwW3O73JXipJ5Ya58Gu
	 CNcqIZwYuGebg3uQ1yFye3dumkZ7tggRYAYI1fOZCfRqYXWiQWwdXs+EALWJhiyFlRkB+
	 p5Zg2pmq9K0neUXA2ProOYxN+23nxq23JP46GqOrAtBxKU57V1ptCrpcwTQWfY+QeTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yDfdn6gdTNlrZ2E9EGZDdu/TKU+lSBxPYeg3iaBpVOA=;
	b=CnDiA1iUTIrHnecJPRNBXox01KFshIlq/BpcI6rjd/mJSvEkja+X+s/zuwcbbqT871R3
	 7Z2sAv/y3LmYkGHx8m0XEJVya3w0pC5NK73MJqGlLBadghEddirfuIllSQWLKYK8JTjlm
	 fzgibd4Fa49p7vat5H+xTbb5wyCzGEJz/HFMUnVSliEXK25lhpFDKik9uu/zsG4ycWvwi
	 3epKnb+dF6F9PHqzaaiZmJFB+xbD2U50fqV/At4Ehqa6m5DTZVRrxFT0G3TR9ds5+2YiF
	 oXM4BRJnoXSuWWROyheA1wYI/nWG8GmPlzPK3ORbgE2xW7DOcHKvflbgJ6nmkv6WoFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wHkX3g1L;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08550606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08550606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wHkX3g1L
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso3904535e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720796; x=1798325596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yDfdn6gdTNlrZ2E9EGZDdu/TKU+lSBxPYeg3iaBpVOA=;
        b=wHkX3g1LIY8awbr/kx8r1VzZxc1JLLFMMlIsBW5fC31p1LFdc1DC7rUekTb3Vc4jaQ
         dmR8/Zdfpk/5dS3/iw5p0U7p4NHI79RDTJQCGiHBJyAJ1dCU65Y2o6gJkNTxkga3fzSt
         K9wGDXS1kcT0BMJfWxS8l407bo2H4T6AEeANcwURAUnw5nfBWbmwu2ffDysnF3BY2oaz
         cP57IR56tXNLtU5BAqrCsC1lM8ijyOQDtebsxOsL8p4vuNFmwOiG2O/OrH9lEo/65giV
         2rVDZNwsFclZzA2W/EZijYEsrVpVkD7s42y1YGmEtP6T6fo1dcwUHZK6UHcFHcyalvX0
         MeLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720796; x=1798325596;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDfdn6gdTNlrZ2E9EGZDdu/TKU+lSBxPYeg3iaBpVOA=;
        b=jg5d/+DlV1vXkC5qmGLJlV2IMPQgFn4EGLZj+lM+rUEaCE+QD/Xqle3RIsq8mYjqbK
         StTTDPsCzkH1Tyj7F/Up9sNnl1lhnNs4YmBT5CYBzE3FYLGF9N8jOdvYdmkkeiJI5ZO5
         DN27dWTAH9GHZJ64aYxKYCHXQ2FBdBRq8P/IEB+kDN/lpkJmgWlspiHIs4vzWm7X9xy9
         p9f+YxPxZkpolvk3fEUgI8jsWDr+g3qqY9iXve2CBWspsz39LCel0g65ocBuGMAtB6C6
         WKqUK0VcpIKwMJd+C/A2wnf+rssg+v5Bpmb8o134PUI2m2SAJ/2HR1XTVJ/megU4WH6O
         ufmQ==
X-Forwarded-Encrypted: i=1; AL+hErG1arXy7FGNJX8vg2GfB1/8ovgogmj8fuMSO0HFaRO85oQ42tDL13xFfMoy8a9E6sjqnWvSxqOcVm6ALEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSKO2z7omOWpOz8jOCwmbgSiQpTEdkp8vhK+xiQoqnZ7jaV4Gj
	yFWOG3yFQcVJlqRA2mbq/2/wUD94L18qZWkbkcoKqg8m2TMPRouKaxbO
X-Gm-Gg: AZFdTZcPosKEiOMpS+ndaTJsmVe/nxmmqVnS2us6OynBlFcxUsaCL6ISsPlwjNJmN+y
	74GmC9pAGKsJ+3IymRnhpvafLE0GIMcrYyP57qzYvy0uiOJJKzszutDr7t5Woqr+606jyc56qzS
	qJg89YDvpjGqdrbTHh3+l0VrIfJxPz9Y9mKJk/3iN7yX88Eq7SGR6GwgLThKynhsuu2GuvZp0p1
	l/+Y8nLZeKBEKqttyVzCew2IOQR4t27aXMBGFkWmkTcwMEHPDB0yyNh70JS5DyXpGAdPqxzztJR
	h96waX4Yh0jspQ0v+vviRilq44O3RrJ0qmvOjCPmbLKFgbh390JTEkcLjRqlFmgW3Uho7xQF5pb
	Y5Q6eX9YFT6Ni9ebS5sSI1uxvaAUms5uWnDCJd07uBBzzHbfczEEaIfpIgHCjxBuso2CFXX3fmf
	Ay5wbUGNqCbXnXyUoTF+AY4ugjwEZkMZgas3EM3AGfubr2KPt0WILzsfVNJA51ijzzOqx8uSRjX
	iSxMvKZ+JRwpVS8R6SRak62knS/zSnC3mG6oDOlYfT9YQs38pMxwYietD+tqGEs2ZyhzKHc95bs
	Ylw3/U/Hslx1cnxkzdPL81LaajbNwwOa4BFcRtpdNasuEKKDJZ5H6BozJy69y2SCWLr4
X-Received: by 2002:a05:600c:8519:b0:4bd:b0d0:3926 with SMTP id 5b1f17b1804b1-4bdb24f8046mr47434555e9.4.1797720796247;
        Sat, 19 Dec 2026 14:53:16 -0800 (PST)
Received: from [10.31.103.171] ([37.167.135.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3704aaasm174692085e9.1.2026.12.19.14.53.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 14:53:15 -0800 (PST)
Message-ID: <7f201fb2-a4c1-4043-ae4e-0088a75ec0c8@gmail.com>
Date: Sat, 19 Dec 2026 23:53:14 +0100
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
Subject: Re: [PATCH] i2c: i801: Add Dell Latitude E5510 to accelerometer
 allowlist
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: jdelvare@suse.com, andi.shyti@kernel.org, linux-i2c@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261107222911.36830-1-luc.bertho.kernel@gmail.com>
 <axswrTeuVHPLjFzF@shikoro> <ayUdM1lltr8CJVOQ@shikoro>
Content-Language: fr
From: Luc Bertho <luc.bertho.kernel@gmail.com>
In-Reply-To: <ayUdM1lltr8CJVOQ@shikoro>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Wolfram,

Please disregard my previous email — I misread the kernel version
history and got confused about when the file was moved. You are
of course completely right!

Thank you again for pointing me to dell-lis3lv02d.c. I will send
the updated patch to the platform-driver-x86 maintainers right away.

Best regards,
Luc

Le 18/12/2026 à 12:46, Wolfram Sang a écrit :
> On Fri, Dec 11, 2026 at 12:07:25AM +0100, Wolfram Sang wrote:
>> On Sat, Nov 07, 2026 at 11:29:11PM +0100, Luc Bertho wrote:
>>> Add the Dell Latitude E5510 to the i2c-i801 driver's allowlist for the
>>> LIS3LV02D accelerometer. This model features the same accelerometer setup
>>> as neighboring Latitude models, enabling proper sensor initialization and
>>> functionality on kernels ranging from 5.15, 6.1 up to 6.12+.
>> Useful, but with 6.13 this code has moved to
>> drivers/platform/x86/dell/dell-lis3lv02d.c. E5510 is still missing, so
>> adding it there is still a valuable contribution. Do you want to send an
>> updated patch?
> But if you prefer, I can also create such a patch adding contribution to
> you.
>
