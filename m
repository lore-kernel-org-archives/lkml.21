Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492688;
	b=OKqN4eAkhp8XVBU9U2cjO1j3V/SzGFiDxrAeWcn1bR2/UkbV93aoiKdkBmqZ0ml92Ygu
	 jDnWU2Pfq51KhUkq6zsDcTqJIwEUJfv8ZmbAh9/81M8FttM03RkurotMDX7/LLpun0iTr
	 4n8d2+2JvaaTCc3eRhQ3n/3Zz2G6hIv3Udj1Ax9aDOdqzOxYc/HE5DGo0aM28WKIRto+S
	 zvL58CB0CkkZWTtyBKUL+QWgRDtKA3Oso78rsa5ksv3Uw9PWM3SLIL7ifEBbUXVSj+VKG
	 YWh8eG7xXfQkI9lcLvgBBXoFESml6D9X7Rd7yg/OmLxQwjAzvH5Muv68eke3JF7ah3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=;
	b=LuRDqzqZahH6vJsK31650BskI4jTlyfD1fbj/onk1pmoxX4uFfFpoBlC2BUEajKAgGAs
	 kl4GAXltgbBvfH+q7YIZ1AHIBtDvJ4u7EIHUqTKhonUs83xFtFovrFtz4TEozJup8G0u5
	 k4LipxyQGb7IgQkxA5Y7RlJCeXy/Yzc+I4xxAQldX5pH9bgARpERTc8WRyz+/Y8V4Ocj6
	 N+banbKq8VacLpPTlBLor9seXiDkaemLZ/8eUQjZlh6Z1tX7znDpSzPQHxNPsxmJT097k
	 FL+173GQoNa+3IY+qFv6sC2+R2Awa2mS5fSgrdt4tC0SPh1CWcB/EhHDjBLLJ6nBVEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zWIfEIY2;
	arc=none smtp.remote-ip=74.125.225.138
Received: from mail-wm2-f10.google.com (mail-wm2-f10.google.com [74.125.225.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97146606A698
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97146606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zWIfEIY2
Received: by mail-wm2-f10.google.com with SMTP id 5b1f17b1804b1-4bf3caf1d6bso766905e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492686; x=1799097486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=;
        b=zWIfEIY2M1YWVXtU9KbcNgaK9sVIFvdzplNslv5NEykmUNHRKb3oU2yDkFzTar6BX+
         DDADZiOtxkLDfORurHFsVNpXxsAA/a7sFue76F7ycbcrNcZPylLHwOx9wFt74KIdEXp6
         ioOXFsEa9dMjei+b+3A/Gh4YbIjKBAKtRT0HMNNkl4GmxIykVNOfektgvlmAWKrhuhpQ
         tBXSSdE9RFXyIiXme0IFkBtgGzSPL1Yfsfu2NykdLvlx9HEI7Dnmk9I6YnbZ7c6Gx6bQ
         FSCt/SHXcSawrd5kJ23+K0KOxqyKD5uco3WM2WSVpWcSDr9ic+z92R/OQhgpgdSxNVVQ
         DV1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492686; x=1799097486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=;
        b=ypu4WXSAl09IwOiij2kIVzmuPd0v/b3QPzHaSD5t/u66bYY2ShuhnqOJf8LQs1fJEu
         PRgvNZe2MpV4k08XX9gzC6eaiu6gXoT4OS93/grOXLccbdw0CqteVxlDGrAQh8+cIe21
         W+4GbsdCOrdbKdHgW8GOHy/TdyJv/rfvhQO7oMSXx6R6f6V0A7r0LvSogi4wFclEogvi
         ddHbycYKcQUVUjkr77KapU7nYPLSQ5R23cPR4Fg8fMUgsfwAqJasd4XfxHBu9jvpgI1R
         QV0Fpxc6uYRP8tfdlg5ArWeq6Ue7zEA9t8Qk5NeYPKyMaFeYjydprW6smFwtFoCliM4a
         Psiw==
X-Forwarded-Encrypted: i=1; AL+hErHCLMYDfvFzZdrvdIQzyPdw5tNxJCeRa3GY333zPq4eHVB5PDcF46wTXIeQCzG+sDUfN5RPDu2ydoYGdyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMswD36/MIVyuQH/y9XmNhNEaP0L5hUj5lUirUkJVzNn7M/+q4
	cqTYTnAxrNaOA6AaTYHj4zCaRIMFb8AqC6w8oCsHp+/1c3q9pNGhlkEy
X-Gm-Gg: AZFdTZdN2/VYzjtsunc45M2s4L2WWR9QXOcUshpDOJkLZBYzcEV29EpCPMk6+UdXeyo
	kPSqUmgsedaNg1mf5LcfZIDZbp1ZVbxlrviMyELFye4bs9UH9UtIN6pJeXkwH6Lpq+kPwQFMR+H
	Wt8bVhiCl/ogYxs2FEdI6Cfb7SpThIL/p8En3FgPl47FOFrkDnk9urFO1G0r7WPFblZV1HrJT+o
	tThKYtkQdyVBQuqC5pFpLezNvzRGHZk4+1v6q8W4dydqiSVs/qYSlXoBlXs5T6zg33uFYE8AX5K
	+ae2sHmyEEmVeV7mmFB+QEsyFNTxE4rtb0lOOqXpYI9Qdxmx9DQyeEo/SytJsbBMXwjpdEmaNjC
	3hTQQBn/OM0m6MzhCe0GmwFjJvqBIT8Bp/CTOebVCHa4Iku5HPy2gQKNUmsDHbu32Vju7F7p0qu
	yIzVQqvlanJ4iETpb6JkC3bTommA1nyf/93umgHVQcjxkSEgNKyx9sOCxr3dMzks2OMj4GpV1E5
	WZx5ZtAx1yUXYSdMpYrtEN+se69KTQfGp5IDDwyL1QvCkztrxTzpedzfG1HzFjfVOceqpCo0W4n
	jxjMgE6HZbbvmo0l4F8SkEQkvPiGjfX8m3iUxFi34CAmCeEL65BUu/oAUiRpMzoRObAvma0D/wp
	ul5IPmVWtjskyncSkC29kRQs0jCpBuJI74bJ+GbUt63KKFAPVIMNVIw==
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdcf8dc30bmr336332745e9.27.1798492685986;
        Mon, 28 Dec 2026 13:18:05 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm575783645e9.1.2026.12.28.13.18.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:18:05 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alastair@d-silva.org
Cc: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	sboyd@kernel.org,
	ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	jbrunet@baylibre.com,
	p.zabel@pengutronix.de,
	junhui.liu@pigmoral.tech,
	andre.przywara@arm.com,
	linux-sunxi@lists.linux.dev,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: allwinner: sun60i-a733: Add MSI-Lite power domain nodes
Date: Mon, 28 Dec 2026 23:18:03 +0200
Message-ID: <20261228211803.467648-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220222937.3460442-5-alastair@d-silva.org>
References: <20261220222937.3460442-5-alastair@d-silva.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Alastair,

I tried the series on an Orange Pi 4 Pro (8 GB, Rev B). The domains and
the clock tree work, but it's worth knowing that anything behind
MSI-Lite0 has to reference the domain, otherwise it stops working.
mbus-msi-lite0 is only turned on by the domain now, and it ends up gated
after boot.

With Jerome's DMA patch (dma0 node as posted, no power-domains) on top:

  0x020025e0 = 0x40000000
  dmatest: dma0chan0-copy0: summary 20 tests, 20 failures

Same kernel, with only bit 29 of that register set by hand first:

  dmatest: dma0chan0-copy0: summary 20 tests, 0 failures

And with this in the dma0 node instead:

  power-domains = <&msi_lite0>;

the domain comes up on its own and it's again 20 tests, 0 failures. So
the DMA node needs that line. I think the DMA binding also needs
power-domains added for it.

Ethernet is similar. With Jerome's v3 driver and a gmac0 node of my own,
opening the interface fails with "Failed to reset the dma". With
power-domains in that node it comes up and links at 1 Gbps. I don't get
any received packets on this linux-next build, also with
clk_ignore_unused, so that's something else that I haven't tracked down.

This is next-20261218 plus posted A733 patches. I haven't run it without
your series, but from the code mbus-msi-lite0 isn't critical there
either. I only tried memcpy on one DMA channel, nothing with SPI or the
crypto engine. SD card reads were fine.

For the series:

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander
