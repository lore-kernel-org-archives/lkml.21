Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315351;
	b=2oA2qp+2Sxog95NSosd37ikJsELXkA2BdcBbCkhwUI24MDQ4ocxFSxtq0ky1W/CZ3HnU
	 b/o61dsgbkYbKOg/mNuZH2zCYcEA0Y9aRuEA93eROY61tg6r1JzCvTvzTKT8gidWVpo+a
	 8FihY3CaV85xvVgbRxQGFkul2hoAyUlTKuKM00GlHnSXk+0q6ySdS1wshhHtwSHE0TegG
	 cGL7SKUlADxKI/Qa81bn7P7widm/rn5m2KcOBrsn6sN2/JK5DLZsKXUNoisvG9vGjrzLC
	 Bny0/6cA5c+hOCeMPN2GTMa0M/MyRF8rk6SSb0GKJR7Ao7CUpXPoYhUteNIF2R5zr8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CEKwoUlDo74zvlWeyC+2Mn6N1lqv2MYXZUsUUsgJtuQ=;
	b=vyPUCbtCwNg1LkLVl8cZS+BerMiTmHBdUut+mT7SWkH5R75CljmNt/IzneXyisYIPQsD
	 zekFvaFLMxDQ31iXwdm95XRV2OBUoY+SyMYcjqbg2clR8J6mH0jQ4o9xClCyLfwN/3U+O
	 buzRh70nwE+KUxZOW9tRN51XNnQMptu1t84QHXODuKHsKoZ+BxpCGIDJLDEpRUrGBfAkh
	 BQXVvGfVFglHjs5jz5tlTLLceXJ/oli/PEFbrX+qn5cVHo6qcRV3kULrc8eIHGElCpo+8
	 ZZ7jkkKrCyfPJ5uRCaOw7w4cYoxjl19tpU066utkRAVJnOp8hJKl/PTlOEbr76ffn1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=pc7lL3Nk;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E891A606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E891A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=pc7lL3Nk
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-702fd86d674so9981125eaf.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796315350; x=1796920150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CEKwoUlDo74zvlWeyC+2Mn6N1lqv2MYXZUsUUsgJtuQ=;
        b=pc7lL3NkU5dRwlpdMfpjY6nGL/vfNbAAmP+WSHhQFozyjbCDPs3V4p4oeLnRticyS2
         o/QWwC03wj7+pef/cDJCZUqWmb6zAA3VKlz2vZTNpJgcz4E7h8ndvBGc09LTb9SL/svn
         z+Y5RtwRKugFgLtQdsMOoqdWi2gf7rai4EUSOKfGMWFFd8xDz7rj2GMglysO6o1os+mf
         uxXkrpTDdbCr1ODuRo0KA1+5upI/7Ra8qDrWTCmkTEATUCoFpUzm70IeN+nwnhqSSeNh
         iqThfGTixIdBcqeLdOmKw5H1LZLo7tRLQ3l3/2sc17lkFFNoxoUwNIHeOiOnMQg2OAvY
         rGXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315350; x=1796920150;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CEKwoUlDo74zvlWeyC+2Mn6N1lqv2MYXZUsUUsgJtuQ=;
        b=S5+yac7+ESOoB8T7zK/iiLoJ4sHjC3jgLt6rrSsh+h8bhtboK4F9HhPvZYteIn4cwH
         TKddIuOS+aAY6kocMLC4lgNeDqG6h7W2dOSyTgS3Kdr28pMxybR51q+UkjndZnwMVd7S
         D+uVSbJS34jvsN3/D4wgLwVKISnOAEFVaz9kAN7xsCpodNe6oYdBumzKWq9JG5M1Nt1x
         en1Do5VVSoCXOBcPfd0AufG/NOjBa27DiGgf43RWAExLs2EIZd1zhZ4g7G+HrO+nWrhe
         qp8C+N7LwolhIfL1jOM+gyYZqViuz9MYkTvQOLQzIX5NcZSBHnNT00Jas1POujSRlFqE
         kA6A==
X-Forwarded-Encrypted: i=1; AL+hErFKqQuOseZW7GkDoF1nhzqDQHod5SzC8/KSfAH3X4WgOv912hATlID78vB1HtN2nr6RgY8e0eXUkwuj49s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QgsYZo/QlD1DX/KkMoyqNLbcdVsTHQBvXIchSSK4kK0ICh7Bv
	Q61cD9CAfOYfO2mUQ4/mKkMgWIG70XaCPZlkvn45ozbnqMnxa8V0aA71q4U6E+p5hAY=
X-Gm-Gg: AZFdTZfCJZD3UmsIaOq6wbHeuCM7+9XcYCb1AnXGsVZXyqcs7PkTZ5ePSkTMxp6FVUN
	UcFgFmYliytiE9VEsMi2/sLg9TwURtNflZgNAtbkbZaUBdU4WAhBdcWqWZICjnMZ5kje1ta9Y9n
	EWJU44EE1d6t2QU7N9q+LuGqZdUHp1C+or5DlAUXBx2czpl+jgMI9xll/phDthWsIuwzwgiw6eM
	N1xsEhmedsq/7/nu39fh9iXiJmKzSqw1JPHGxvZLFoUTnWm85pyZwGBw9TEdze0Vd4C0f/y7NW/
	jEFy9Qti7HtbUZyRvkEisVM8DlMofNOwadBCwk/kHEBK0jXF6lzjKYSmJQqwN9G0rW/KyWI1269
	pBYVzk0CkpAGOQMvXgTSVB8c8lnpOE67/ffyzhtyrZSbsJ75pYBlimBu9QFymHm8VCwTGFUDo9m
	iEilCyJ7B08M0W2q+eC1b32E29aCmASCkuunGBmnFyGdK/R6LoHT/pkb5vyLFZR1NuHSo10DBPY
	NsdxCiMWiKOtL9YeIy7X4l+WLAXH1dllqtWtZ0vME6AWMQDHO+wreeyTlAqBual4JJURflJHjM5
	upQpVKyRI2TDjkz6q/IoEEWderO8/9k=
X-Received: by 2002:a05:6820:618:b0:71b:436b:6f91 with SMTP id 006d021491bc7-71b47fed4bfmr34076560eaf.40.1796315349927;
        Thu, 03 Dec 2026 08:29:09 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ce888sm37222eaf.4.2026.12.03.08.29.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:29:09 -0800 (PST)
Message-ID: <e224d6fb-2d42-48b4-9a89-6986bc20dd52@riscstar.com>
Date: Thu, 3 Dec 2026 10:29:08 -0600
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
Subject: Re: [PATCH v4 3/4] reset: toshiba: introduce a TC9564 reset driver
To: Jerome Brunet <jbrunet@baylibre.com>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
 marex@nabladev.com, changhuang.liang@starfivetech.com,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-4-elder@riscstar.com>
 <177dec54772e01a5ee48feaf27fc600f7fd4708d.camel@pengutronix.de>
 <179630588443.3767986.11954138491151588195.b4-reply@b4>
 <c81b6076e3c9db151c033850df90dbdace78507a.camel@pengutronix.de>
 <179631471105.3767986.8257648807787287380.b4-reply@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179631471105.3767986.8257648807787287380.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/3/26 10:18 AM, Jerome Brunet wrote:
>> If you're fine with this, I won't object. I just got triggered by the
>> optics of a "reset:" patch touching drivers/clk/Kconfig. Because of the
>> shared dependency on patch 1, I expect this patch to go through the
>> clock tree anyway.
> The reset patch shouldn't have touched the clock part, if the order
> had be been right, as I pointed on the cover 😉

I will send the reset driver before the clock driver.
The Kconfig for the reset (RESET_TC9564) will select
AUXILIARY_BUS but will say nothing about the clock
driver Kconfig symbol (COMMON_CLK_TC9564).

The clock driver will follow the reset driver, and its
Kconfig will also select AUXILIARY_BUS, and will
*imply* RESET_TC9564.

That's how I understand what you prefer; if I'm
misunderstanding, please correct me.

Thank you for your quick responses.

					-Alex
