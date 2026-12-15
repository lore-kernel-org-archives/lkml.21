Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346323;
	b=0hZAGXTH70FoI42I7Nxb1okv9CzCkw0yFCmz/SlECk74A4wHx4w4HKTJIYkmIz9GBpPt
	 lXyUT86G2NKb8NJTvqHC0kEjjN51x7bgTzcgtv1Y4R1mo76DWt107++GoVWIFPH9gSEF6
	 RL0BvzMPcY0SmZhbJgx+GE2HpYKc6sdHaKba6CV2H1bKv6i83laA1ZfjPJHNgS2En6SqD
	 hlZQJbAMapyeewzAcxZIr+Vx61FxJ6WtyPppcFmvcbd338UN2d+XHRboYEZKqwBtQsNP7
	 XRIPzWstUWy8fJfPvI7X6xSwde7CelD3kscOrOWJ4BaY9i8CiRhEmfuVYQJtQYsJnag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:Message-ID:To:CC:Subject:In-Reply-To:References:
	 X-Bat-Referred-Message:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cuvOo88Mbf+0qs8SkcebNxVspSWWbzC+RzS3nTQO+Po=;
	b=aAKhfCpKPh56yNXBb3T6WtengSsGzZwK18WlMIUjgVypxLgzkFp75LKjwoawQUJYJT51
	 /e89a4tL4JQ6UFk1xhoRWT2m4ojY3768w1Dhytx1v1j+c5k3/Y/482h0Gw+viVPm915ii
	 aIdSoj1v4YXROuasoWoeB7H49Dyqxdn60I2OWgSAqxbVj0hZHJqfEJISxd6As4KII0yJH
	 8NbkoaNXrQHw0lVj8iIBfF7kzRkmQaYz3NyBQOMtJts3dGXyx2zEHXKjjUeqUu0NRwC+0
	 7V3Eex6ZhImJu84Nw8Gmh+RA1N5iP+kVG6xckb4Y3rXRlNG8U89YP49SHUZwZyqZ/4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQ7g595s;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C67606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C67606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQ7g595s
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso803040e87.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797346321; x=1797951121; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cuvOo88Mbf+0qs8SkcebNxVspSWWbzC+RzS3nTQO+Po=;
        b=IQ7g595swNeeOgJm0k71FAB7neNGw/N73q3Tx6fege1O1tNJacn5gilzYqXQgAhRlS
         6n1zwmRmF2jL7PUlBPBVBoXVhTr47VbiBMgUEMYhunLKexwKT/MZpvq3/FkXERDVJfSr
         PZkHmZme4y6Iwv5ZCGU0ERHcAKN8TObTQbpMR6OgdvB0hGmESTHkWH656AuYA0bsYbJw
         lIbSUe/5M4hXFj7tr95icZ8zHUAKsoPSi+hFoW14ASmweg4w1mW43XAsgGj2MDRDC3R+
         A8hMnoIC54CVSwtKfHZcLmk1V2VW30zxwY966hTrJl8RK2KeKbcFX5fckotCr3xJ5Fs7
         dbAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346321; x=1797951121;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cuvOo88Mbf+0qs8SkcebNxVspSWWbzC+RzS3nTQO+Po=;
        b=VysGDbqyk6IhSQf3n9zfnz9saJxCKOu1xzuzcKCjvJdyeL6RhlpSyGae0Pkmy3vZ7f
         m425o8TqNcP5frBP2yEVcNhj+vb5FRmLtTCgYIOMHWfwR4RnPewZmrhWk1Az28JZsiuv
         LNqcSYCHAVM/NdAtTBgZxZo9XJqPpiWQNRir74bjvciXk8GJAzhdh3l9+zyxTbrqoGIK
         TmUuTR/rkSqCXB4nuFKvgjdYQXTXBcksW++j9y51ERwZSRjegOglL8UB8mR5SZCjJW3/
         gU0CGkNeKZ0wWbINzAyd/c5ZZGK0bu0DUouy0UFqb9xKfKc41/eyQhYH7IIfBFcjvJHU
         EeSg==
X-Forwarded-Encrypted: i=1; AL+hErGV4n3rSgq8+CJ6BPhK/9p0DEh0sfIQcrh8W441E1RobgyBV9hXSdaxSJChwkUC5Zk1xUwD8Kz9Zb3W3Vo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+3dAKlPgjOIxdRXb6imQTL7pBZGLDcXKl76DF5RiqCKEtxMZE
	qAxdxwhlcxEsO/27b723aQTePkC3kLEip5lvU4KnQKF3zJ9u2Qqez0VT
X-Gm-Gg: AZFdTZc4BkUFy7ZdKvAuGU5TRyq7wcWWwTJSRMAbxJRGp/9KASRbD4hDkoXKhT8hT7X
	reLZr1cjMNcEUav7HU1gaTOmECrGstEg9SGk3qRmZJZ6aukyFPdpOPAKImH523eoleM+DR75l9j
	MO15Hw/vcZ3/rDJNBXqj4NfdChP6KcGTEXCNQs1pzKzLNF6ozboRrDUTfUyPuIYe1xQQ38QJUm3
	wCDy94IpwTexkADd3sXnmuwBtM7cq+AvVmMTHU852CCYCfuMEZ2LvKSBnMs46ZQSjU3kNHRSBrd
	8TatTjYnPh7qoL3tCydUPzDQbXRAr6UiH5XjhI+raJQlrQPkrYRZxpwa/y17vtS0al7DUo5W38c
	C4ehdSB5N3SqN6ZQQl8ZyFUl8eNsJdZuEKfmbQA4z8dNDy36r5tsT0ELEOAoLneL4Qj5CxrCoC9
	Jo5OOCzLmETEpD3/0V2kfQfKLwMSXiJ6Jm93xrey4llHgvjnmW3+s0Ea7JHJjRNzVsda/tq9lxy
	CmZgHF51jFqvw8v2bni4ZUZG5+c7u0UEudTboa0etaEnl2puZiCYfC2zT80GubbqgZ0Tm76M8vJ
	TI0sS+o0V+IrQRvLOloe3e6/4JI2dWZQrnBDhw==
X-Received: by 2002:a05:6512:308c:b0:5c3:98ac:32a9 with SMTP id 2adb3069b0e04-5c518175b7emr2941941e87.0.1797346320591;
        Tue, 15 Dec 2026 06:52:00 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db66sm4615801fa.7.2026.12.15.06.51.58
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:52:00 -0800 (PST)
Date: Tue, 15 Dec 2026 22:49:19 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <2810628439.20261215224919@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Ulf Hansson <ulfh@kernel.org>, 
 Finley Xiao <finley.xiao@rock-chips.com>
CC: Jonas Karlman <jonas@kwiboo.se>, linux-pm@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Shawn Lin <shawn.lin@rock-chips.com>
Subject: Re: [RFC PATCH] pmdomain: rockchip: Keep the RK3528 VO bus active
In-Reply-To: <rLlFCASIQq-NxJPUcGQkCg@sntech.de>
References: <6b204afc.9fa2c45b.2241e9.e8ef@mx.google.com> <rLlFCASIQq-NxJPUcGQkCg@sntech.de>
X-Bat-Referred-Message: msgid:rLlFCASIQq-NxJPUcGQkCg@sntech.de?to=Ulf%20Hansson%20<ulfh@kernel.org>,%20Nikolay%20Vostrikov%20<anergo@gmail.com>,%20Finley%20Xiao%20<finley.xiao@rock-chips.com>&from=Heiko%20Stuebner%20<heiko@sntech.de>&folder=\\anergo@gmail.com\Inbox&subject=Re:%20[RFC%20PATCH]%20pmdomain:%20rockchip:%20Keep%20the%20RK3528%20VO%20bus%20active&date=20261215061826&size=0&uid=1601&baseindex=1582&action=reply
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hi Heiko, Finley and Shawn,

> Instead of changing the driver, could you first check what happens
> when you drop the pm_qos from the node entry in rk3528.dtsi and if
> that brings back the domain into a working state, can you check if
> anything changes when you add back individual qos blocks one by one?

Thanks for the suggestions. Removing pm_qos from the VO node in
rk3528.dtsi didn't help. All three cold boots on the NanoPi NEO3
Plus (RK3528A) still hit a synchronous external abort on v7.4-rc7.

> Also we might just miss enabling clocks for the domain, when accessing
> the qos blocks, I guess. I.e. right now the idle-only blocks do not
> declare clocks that would get enabled on power-domain operations.

I also added 18 clocks to the VO node, including HCLK_SDMMC0,
HCLK_USBHOST and PCLK_USBPHY. The abort persisted with and without
pm_qos (three cold boots each).

I then instrumented the driver using the original DT. When the
USB2 PHY probe deferred, genpd queued VO power-off. I read CRU
CLKSEL_CON0 (0xff4a0300) before requesting VO idle and again 1 ms
after writing 0x00800080 to 0xff601110, before polling ACK.

The first read returned 0x4cc. The second faulted at the load
instruction, about 1.4 ms before the first Combo PHY reset call
(delayed by 2 ms for this test). With the same delays but no idle
request, both reads returned 0x4cc and the board booted. I saw the
same pattern with the PMU power status register (0xff601230) in
a separate pair of boots.

Rockchip's clock driver [1] notes that CRU access depends on VO.
Does CPU access to the PMU also go through VO on RK3528A? Is bit 7
the correct VO idle request bit, and if so, how should software
read the ACK at 0xff601120 once the request is asserted?

Thanks,
Nikolay

[1] https://github.com/rockchip-linux/kernel/blob/16f512f1e10375dc48aa6c26cedeb7079aba01de/drivers/clk/rockchip/clk-rk3528.c#L38-L43

