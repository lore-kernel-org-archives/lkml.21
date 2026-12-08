Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753637;
	b=mhhnwct7BEIqSUAHrxPWXv91odK6N5cNyZn3Mlj9xBmv0N/mYUBuYKxnaVJPbEPB/p/l
	 6NMXyhxkwMBEH9KUSa84zwiYPkYrxyqo7g2zGW1Qcx6veYLrirH0elpG1LJ5+URfjJuvp
	 3WyGAdhAEU4jIPt/RaJJQYee6S4Z8Pw7vXfDhY9/i/NdS96uzM8WCP9QJj8LIhd5u7piK
	 81AgIN+np447T1N1UV9xJUeljVfPW6Bm9m7dvhhByjRiK4v7BXXPkIB3ENgXIr7REN/1r
	 8QEbWUAfhHxsavx94uTBDGFsaFpbB6M+8LlMBKfHTsVmYaKHoTCV8JBcz3gCXkrJ6Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cT24OJ0PNKPg+iUVQ3kwHD/8g8t8W7AXpRK3GyOjiEY=;
	b=ERy8gdda/oK9h1Pb9IG1h5Adrqp9kz/s19PfJKmRGFrkeYjqJctysi05dgM0jQUKG3hJ
	 j2gIjo13QpTcLIV+2SlrsaeP0u69muWyYT1vPBehqH17Ub5lTa909DOThxk7XqvXvQTsS
	 fi+h/mRODfnjswn0+4q1Fd5LjPjKkFYRx45vDoZzqC5urxIJRJzG/XgT7IJxe9aEXAzcb
	 2OKLlwIQjY5pRam9uPyjqurC6Ggq7U0X363DetqclVeE7wuzyCRiqzL0K/sNNyLQCfmCd
	 X8KDONSVH0RcCbx4f8vM9sm+WaNkMXm2xXmUBNt8obvXjM45OJmnOI0uj7a4hwYDQbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KbmwH7cl;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B0E606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B0E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KbmwH7cl
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so119715e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753635; x=1797358435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cT24OJ0PNKPg+iUVQ3kwHD/8g8t8W7AXpRK3GyOjiEY=;
        b=KbmwH7cletV6qGWHdgjmU8bzJYzgegsLcx2pJAqzT8ImUPIK1Qh5nTVfAT2QeIVUdB
         p9WeLUa8OZpaBNqEXDaLThNnCQdo2+sTGt57/fpH0atmv7o4J+/19ocXJIF5NIsyUTxz
         tXePZ/M2mVqY+X4m8pVbtSVNPu+ZDdk3rNJBY+pSpZToYgmTOdDtmNbSwNxmN08K+P/A
         CyRIJ+RrGmp1jmBngvgZeJghiMC0ZCIhKKtsyNFk+aI7Z7kW75zEouyuOn8thLntgt9L
         KP77PKInCd0vlS19FaQsl4iAZlkoIeh65FYG+t6+GYnqlWxW7CBc49DfxsrfaRlpm6Zb
         SwRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753635; x=1797358435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cT24OJ0PNKPg+iUVQ3kwHD/8g8t8W7AXpRK3GyOjiEY=;
        b=2U6zLtPjUS5zSvOXUIBdohieE2kfdn1bHu2OjJEz1BSppDx20QN3qfbcgR9LHfko4I
         oTiDscMB6I3Iss/ssgdqGNSECjx/z/wV+qphzewiNXFW/FMHACkbHv94Ko3fRad4zaLu
         WcO8Ph36GU4o1ylANF4IQJcO+h6ItpexqFNRG1QaNjfGoUPumCrQ8UQQrPBCgMoWzGP+
         hOQKfB4NTaH09INlsahF8+ncoqEtCkAx2YacXGuMurbv7GRGl9DkrxD6PQ3QEaTWLaf0
         r1eCyzHVavH+QQlwt389htKH3q46RohSjqpK1qzSdPHoRupU/Bx/XOkopuZQbekmdmEN
         GeJQ==
X-Forwarded-Encrypted: i=1; AL+hErFUzV/4/+yT9L2o8Ro+lDf2PGoSyXhlMltxzB0wyAX0SnH/sfdaIfvDvbning0W/v9khYB5C2BsX7ZMOUk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nVuQgLBRUhhbHhjuGUU5G1bjUaOHIeJ3+9+OSjqGwGKBekAD+
	xukdakmF6mOvFkyQfdM55Ft1xQvDZySlV1Fpz7leyOdyFQs6M0eDKOJQS3b3lB+mpEc=
X-Gm-Gg: AZFdTZd+Zy7X1lbGQ1QoTiheU5lBkBczWFlP41sY9Xx7AWPIL/mPcsd4QTBbwg9LrH7
	KoMWSwi1gAfKc9fup9YjE2qbKvw+wl32B8RJzjvppBzrNoiLU/sf2YJhTee0g4kJtgfOTYnpbDM
	p6T+fB7QAHOCppXln4Ziglu+UkLiF8f4GwEQuKhs+0TlIPmKSx/I0hZ8WAk43pSNoPcnFYFG00E
	ZM4wNTku5J60G1QqAmZ/43Erb/crHLEsZnleiEdgDv96C/s/2wQbtlgJW1IqXtduM2oZa93bxdT
	ZQDWzmd+QlMsEmS4ktJ4hhTPPqDDvUS8LpYdYLkvdeHTdCw4hwJxbSkD3ejzgnx/8Jjj8NOfmXD
	+Y9j7119ZAhTXFa3ekipAF2SyLTCUhNVxMUU5X4JI/7V8L8XleJ0NaMzF2RUkrp9oTMgxMPYoAo
	ieRjRbFn6yauqLbNuDbCTiscixJsPRv/sSvK9HB//RZOtu4273aLyglGwmifjZYWlrgt+M3eWH2
	mnxEDisHB9JUS9xyyoxCLyeYbchG7H3y+BW8MqTL5Auned2QxNe15VFp8/G9D3WiKJrsopvq6TJ
	Ce6gw61Z/6TY/rfNb0DcKBlFKz5Oiti7JI8A/2twFjzghi2OrPLVKJBELXVXs5HEXVHVLOJwSnQ
	djqLNg5KGt165MmHz7B5idoUMNzI28pG0hKcaeCI=
X-Received: by 2002:a05:600c:e546:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bc0ed408d3mr2750115e9.7.1796753635141;
        Tue, 08 Dec 2026 10:13:55 -0800 (PST)
Received: from beelink0 (host86-181-68-246.range86-181.btcentralplus.com. [86.181.68.246])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5b17sm431117f8f.15.2026.12.08.10.13.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:13:54 -0800 (PST)
From: Graeme Harker <graeme.harker@gmail.com>
To: geert@linux-m68k.org
Cc: David Laight <david.laight.linux@gmail.com>,
	Finn Thain <fthain@linux-m68k.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	linux-i2c@vger.kernel.org
Subject: Re: [PATCH] m68k: delay: Fix rounding of short udelay() and ndelay()
Date: Tue,  8 Dec 2026 18:13:54 +0000
Message-ID: <20261208181354.9290-1-graeme.harker@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208110510.5f99370c@pumpkin>
References: <20261208110510.5f99370c@pumpkin>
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

Hi Geert, David,

Thanks for going through the callers. On the machines where the old
ndelay() loses loops, the call itself takes longer than the loops it
loses, so the short callers you found still get at least what they
ask for:

- On my 68030 (loops_per_jiffy 17792, a loop is 562 ns), the old
  ndelay(400) measured 1.8 us per call. ndelay(250) and ndelay(400)
  both become __delay(1), two loops or 1.1 us, before the call
  overhead.

- On Finn's LC 630, his table for the old code has ndelay(20) at
  0.40 us, ndelay(200) at 2.55 us and ndelay(400) at 2.75 us. There
  ndelay(250) becomes __delay(3), four loops or about 370 ns, again
  before the overhead.

So libata-sff's 400 ns, mdio-bitbang's 250 ns and isp116x's 150/300 ns
are not short on either machine. The loss only matters for delays of
several microseconds on a slow CPU: on the 68030 the I2C recovery
ndelay(5000) becomes __delay(5), six loops or 3.4 us, which with about
0.7 us of overhead (going by the ndelay(400) figure) is around 4 us,
so it is short.

David's suggestion covers exactly that case:

> #define ndelay(ns) \
> 	(statically_true(!((ns) % 1000) || (ns) >= 2500) ? udelay(DIV_ROUNDUP(ns, 1000)) : ndelay(ns))

With v2's udelay() fix underneath, the long constant ndelay()s would
round up to whole microseconds and stop being short, and the short
ones keep the 32-bit multiply. Would you like that as a separate patch
on top of v2? I can measure it on the 68030 before sending.

Graeme
