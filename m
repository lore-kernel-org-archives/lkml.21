Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258934;
	b=kFvc0LqSvy3rjQNcrbj1IsxprmhcXuFoT3QKEr8jkHWqIuvkPSxOSo/O/U69LJ83xleN
	 z67fr0sYhM69cpatLG70aO0by13wnDaLX74Kh6vcKKDUj6d9cq/hsZ9DqoB7ZNJhtoABi
	 ddQE+09laF1xSo9LvzlwpvO/ufAL5rBuA706SU+UGDC2NEakTukBeuUNgcJrUJ+sl4719
	 BSo2l70h+iQ1v9odr134SlsGAJzaxSikS248hTJSBLaaM27dgQ8W9EOaZAHiGoxBYI08j
	 CxGCqZw6lHpiZqSQCFXh2nHwj/mpKnjwgbJjKzTeKrZLI76iVPsIGp4nfOxecpvWJmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kMkkLi/jVHrtTw5cmGARtAJtOds4vIyD/XY2GkrYQpU=;
	b=GaEA1Kb5REsibchCVAuzCF9QQ3FUtGrx9l8eUYPRYUXfh1YIsaXOHWKlXqHJTduA1OVH
	 svBrHvfrou1QVwZhzctYtwPztBoZ32Ys6XtGPH8jSzAaAEjnY1WwiVYPFrWMzIGvfpPit
	 QI+AtYhbjDJK/bNXEZP6Wb3r0VjkUdMTD8nhlm25Wzj7fRwGwxNJ7Vca+9egfliN54p4e
	 nZqUKUNq3sCzwER/4ghQSDQcPFfUV2DPFcKHlvwsMYlbvAtRxndbixmc9ppaUKK2BBvvT
	 /oFDHxRP2KDodQ6CsUR51O3gps6CaXJGxVivkNlWfZreJAvuzDF25ZMNvfNBEFOlgIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZctO9qj+;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C306606A68B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C306606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZctO9qj+
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso2940882a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796258934; x=1796863734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kMkkLi/jVHrtTw5cmGARtAJtOds4vIyD/XY2GkrYQpU=;
        b=ZctO9qj+34pVHoDXMUV60TJ6hkHgldx6HZ3gdyQNPN+qAZWOwRLeEFVFvR65dFu7fa
         ON636qn9IupKcjHmc/yyzCtHnTykcKJsq9ZvmaVh9LLKKLvWEfsbDtZ3xVd3hdqdCfdn
         oK886CWkeUEnnKiJwEyqbaDWHxFYJiCHZVKZL3fzaM+LLGG50aPhW6T3qsDpjz3qPBvN
         vW7TY9fGyAEqcws47nncRv4QLYIBqWMMeZr90BXc8QDWv+7Xt9yRjGzoZJN2ycll6eEg
         T4GhL/ewOX/C8QGAQgxXbc1PwPMEOWjFx4FZ6dZQ7zLGwAheqleGACsC111BbNGbCIS0
         r38A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796258934; x=1796863734;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kMkkLi/jVHrtTw5cmGARtAJtOds4vIyD/XY2GkrYQpU=;
        b=XSudTCW4+vXAATzXhTQUsy41oXYd84rFrVVVrEWodP3kZOV00VDY+RiHOxS83kN+gS
         HEU5rG4Qwpm0ub3zMHj1jEduuQu8Ar4Z6uBRQIzXXztcaaOebU6ux5seyVwr1ItSKRe1
         tQEHP4FDlGC/m/v412m4lB0FDtH07d6H98Dc9wt+bevBt1B01MfsA9L9ReyP6m7O/iLQ
         dt7wTP6XGoimyEG/IDELy6naXmkH4kDzxn2XBVNm4pvnNjMMuua+K9Vf+bCGWBMwKqKu
         8GzR6WuatTuB0+zce4FOAeOb/94Lf4AhIJiOuvbPlRpasp7zyFqfImqjR6F/07u7aiAI
         R+jA==
X-Forwarded-Encrypted: i=1; AL+hErE1qGNB2J2LuIEp5D5X4+DpczP2GEMJTALYsfcqWKL4lI3JWQe6dBWZPtUqTrPg6i3xvdERBIi+a1FwIBU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bprJjyqR5NzkC9SMam9W+Yn+Gzj1SyyS/bd4n/OdjysD10RQO
	vONi6TGCdkc64qesM482ikIrzUXIREVj/p7IiZJ/nQYbGpiru61NANBH
X-Gm-Gg: AZFdTZeRCkPtHpHwZ2KTXLkuQXnrelGFylMW97F8VfnJWXD7QXnFu3bLmiVoWpvd9pq
	xHxNUtmxImHep4fn2QYM0Y4jQJadm3met1jhNlo/j3w6wgWMV1FQnljIv2qRXPNMpXwmq3BQ/Yx
	E0G6DLasMlrOkcVyGiDmdP22XC/ehaojYcvKjVpHSoJEwWN8efyGUhPQ3PbCx0wi5rOQUyuz5Ag
	kW0m2J8UgHo5KiJB5Bs0Ufw+hY0dhd7aN+xYqNNHPSZG5eb6CqeM2uTDncpgi7GPTVtidZlPWK8
	GX41kyx32145A2El9KIJdmIb+UwyeqEA5Pd4lfrLFjncPp003roa/bdQqFXBBBPpxgjeF4/tLXN
	vOHWLP+3uEW7VKXARZdx0FOzUl406Z1jGhrJ3+2yRG2QwncOfR2354n+/sDAiJz09eEDfxXF8/v
	bRyA3HSaGy/j83V7cQYB6hh6q4B4tXsizEq5SK8gM2zvN31x0ULdYooE5pytFIBbh5xVQeY3YFX
	l/MeJai1p+9biWljQzlWEqwsXRwvqhs3v77NtblM2DwX/KDdUwHx1ByeDjJLAmj50gx/wSFk53V
	qCZOaqkxPhaZiyj6PHbyQWeU6+v9uG1hCLmWvezpxXXegTuFvOV3fLrfnMRVdo4+XITlcxdhDyZ
	m
X-Received: by 2002:a17:90b:4cd0:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b41c925a85mr43768792a91.24.1796258933559;
        Wed, 02 Dec 2026 16:48:53 -0800 (PST)
Received: from [172.19.1.48] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784e6d1sm1482778a91.5.2026.12.02.16.48.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 16:48:53 -0800 (PST)
Message-ID: <ac11805c-241a-4740-abcd-86423573e518@gmail.com>
Date: Thu, 3 Dec 2026 08:48:48 +0800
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
Subject: Re: [PATCH RESEND v12 2/3] i2c: ma35d1: Add Nuvoton MA35D1 I2C driver
 support
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Andrew Jeffery <andrew@codeconstruct.com.au>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
 <20261130032346.1720769-3-zychennvt@gmail.com>
 <axAxYeQGI5HEZ-yi@zenone.zhora.eu>
Content-Language: en-US
From: zychen <zychennvt@gmail.com>
In-Reply-To: <axAxYeQGI5HEZ-yi@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



Andi Shyti 於 2026/12/2 下午 11:09 寫道:
> Hi Zi-Yu,
> 
> ...
> 
>> +	if (!device_property_read_u32(dev, "clock-frequency", &val)) {
>> +		if (val != 0 && val <= MEGA)
>> +			busfreq = val;
>> +	}
>> +	/* Calculate divider based on the current peripheral clock rate */
>> +	clkdiv = DIV_ROUND_CLOSEST(clk_get_rate(i2c->clk), busfreq * 4) - 1;
> 
> I would use DIV_ROUND_UP() here: rounding the divisor to the
> nearest integer can make SCL exceed the requested bus frequency.
> 
> Andi
> 
Agreed. DIV_ROUND_UP() is more appropriate here.

Thanks,
Zi-Yu

>> +	if (clkdiv < 0 || clkdiv > 0x3ff)
>> +		return dev_err_probe(dev, -EINVAL, "invalid clkdiv value: %d\n",
>> +				     clkdiv);

