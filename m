Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203078;
	b=K+IdT2hBD5kP4gYbUcOKs8xLv7plY8pmSFFEHnBA+nT0nTRvuZNnYCxZTZED6sGEHvrR
	 t7sSfnjXr1xylzKbZypJ2FZlT1IRrvALrruvh/+pwQGyuFy5t3TGMUGfpf6aRK0iKR9au
	 St131G2ep4pLCcpj1wlz2u29uNOI4LVNDDcwgx9b0TpSLwXZd8tN+uVp/gJLQzCXQbudB
	 hlMXZIG2qZNp+Q9zUYsX03rJCrcc7VxGwKXJ4OaFzJq7qUuyJKYnFDSnRz71jkweCmnY5
	 txWB9UH1NnNJa7SpBoXixBmTn4TaV1DmBL9xmDTLeQL28M7p464nNIAAkXiTNRb1VrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=e21SmqOQ39yGvko4pc1wzPfjR1qlqptmoKhVRuHCfeo=;
	b=ts3Yu2MiMQ6w3MqniD4dkwioCREM9/s1E+MDaOiDT9Sf7zs2I2WKsmjFVFQhTM/AkhRf
	 vHnc7Clkl0m56+M4jiGeqWINNYFQOsoFz1fwtikR0QinEJwddWtdm7EUuXmq/6pJtqABI
	 5MMIwgi2dz37KFapJlThu3xktPB13Q4wviwqjhKQo6BPk5u9y1vGhG8nUxY+DYOs+WZYg
	 EzQYXGGrrECQQ9aJDh9SogCobg5/6ahiY1BalsgNEftzH6Cg32RUBqkFT7wDpfIRRCwoU
	 wUoqBk+E+dVZqPs9+zJJv+ePtEWYDimnU5SvBWGTyB0MyAaptMqwcUWgtKzMFpHBWSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cem9NVCG;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2437F606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2437F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cem9NVCG
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so4051105e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203075; x=1797807875; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e21SmqOQ39yGvko4pc1wzPfjR1qlqptmoKhVRuHCfeo=;
        b=Cem9NVCGLWX03L+JlmMI7yTxuYmMjW1IkQmxaBb0ay4cElGZ86f2g6FBVDEEZaF6TV
         cFtiec+EVnUAIL2KwXtKhaJoNQp0QxakqXtT4FVcGOnOLespljijMnBmoj4Cbj5sjH/L
         OP8Xl3NIDx5Bc90sD+ke6wyv6UXqyROODlnI/mrtHLaPGc11vt19gXJBZ+0zybBQbcDR
         7f8du1rV27hfN1/rZgzWXG5l/hq2UaXcRhYGtEcsRerviuH70bXnA1+k9SkChIBauKoQ
         1KyzxWCgBHsZOhFslo4oZSJ876DSmsyOXLje5Sb4EVFfbg9fJrFtKT3bWIBAVXUWACkw
         D+1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203075; x=1797807875;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e21SmqOQ39yGvko4pc1wzPfjR1qlqptmoKhVRuHCfeo=;
        b=T2wFXmXlzfqdFLoClkHGvBgj7f6bUHoQvNBI7QMI+okP4bmVc3G/buszpa7iRDe8AA
         KruMkCNiYJZDgMk5WPSi0USYeDHNEREg3ruXH1wVOECW7ElZUBTbQLUAhvKYZp/8u7MK
         IRWx8eZiYIePQiEZdhrP4H+66pDYFi6Akvb5bARuq/exWFeSpxJ43m02Walev4p8Ib6B
         IsEZ1cPywlP9p/Qh9XW+YwDpLWwgn0BXrQDWLkmMPtQ5gx6JM4EahfxB+l9D061RmFZ7
         CD7v4rLLel0lQA05yc7b0c05/eZUSKHblM7kB7C8R/XlQBgBQ8XYz0d59XQui2Aa9eaz
         KLww==
X-Forwarded-Encrypted: i=1; AL+hErF7g6XJJTmKn8TWF1vNGDPrB1EwdGUdtQdoY7dejcnltiFQlfgJWGlZIeSOg+3jaHRo0vCWe0hs7gVYh7Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PJTPchD+D6S+7wOBEYPuh4HqxfjUE9dUwvKGKXO4zzYgLkDNw
	+c4g8rRfJPbHhQolJ3B4J6TE8AqnOHvG8HxhsXrHXVcuGYB8BufJwY4p
X-Gm-Gg: AZFdTZcj7nz7pi1lyDsGlX2YKZG+CQJVJmdTlvpX4B3JZ9Y8BLfc7HVI2AJ2aDrZ5V/
	GpBO8pwys6p25Jwe/wHRvG3Jm5QMEc6xvQZSI2kZi2cgk/VAnYwaWrMbrMkqfMXpAPt32SA++Rm
	zxNLXTdx6x54OmPOyWo6+eebNhTvX4UsDmPSX5jSoBMAKX9tZ/YSiW2sBiGHWQb75qF3+2Z5qoU
	Ip1iUQHlvFNVcJemwXQ07zesZMJDadc0dWrxv5dWwMpFCuOsgV96BfAS+qf0IZbOXGbhV9KFFq9
	rcMa1HXNRuDUxtVX6YX1wdLF1K16TNmeNcrr4FQMxzs9dx9/w2wGFZHexUyTl/tX8luwb3nFaeY
	I+7TwtaQrA8w5TqAccV9k1aP3Tde1+Ucs4BH5e+CnIj0XXkjfOIRnL3/k9IZtWIselQ3XYZDQFg
	aTo735sYGv9Ni/3e2+n2yaeOj6v8LxywibcDyF7evKY40GrQYtv9GsRjICJnD1f3jWfV6VY/hZy
	+8uSKQ6f+QyjHtzB/MPcCd79Mhyan0zLG/vLAnMq71WhmRrgzjBw03eg8YDpLi9JnWw3vP9lV+a
	AbPDr/US95Fx3C0XKKEOsF9ixIx0C6F9Jk1DghnfsAoCZx/EQXHvQTo5Uc/fu9g3XZ3SMy8=
X-Received: by 2002:a05:600c:4e91:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc34d25218mr87882735e9.16.1797203075264;
        Sun, 13 Dec 2026 15:04:35 -0800 (PST)
Received: from ?IPv6:2001:8a0:c4c6:f00:de41:3df6:1bb3:e360? ([2001:8a0:c4c6:f00:de41:3df6:1bb3:e360])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm264575385e9.1.2026.12.13.15.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:04:34 -0800 (PST)
Message-ID: <72c5cb3c00c0970eb6c82f22dbaab540659bc1e8.camel@gmail.com>
Subject: Re: [PATCH v6 0/4] i3c: add i3cdev module to expose i3c dev in /dev
From: Vitor Soares <ivitro@gmail.com>
To: Sam Agazaryan <samagazaryan@google.com>, Alexandre Belloni
	 <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>,  Andy Shevchenko
 <andriy.shevchenko@intel.com>, Adrian Hunter <adrian.hunter@intel.com>,
 Wolfram Sang	 <wsa+renesas@sang-engineering.com>, Meagan Lloyd	
 <meaganlloyd@linux.microsoft.com>, Jonathan Cameron <jic23@kernel.org>, 
 Asutosh Pathak <asutosh.pathak@linux.intel.com>, Vitor Soares
 <vitor.soares@toradex.com>, Oleksandr Shulzhenko	
 <oleksandr.shulzhenko.viktorovych@intel.com>, Bart Van Assche	
 <bvanassche@acm.org>, Miquel Raynal <miquel.raynal@bootlin.com>, Jorge
 Marques	 <jorge.marques@analog.com>, =?UTF-8?Q?Przemys=C5=82aw?= Gaj
 <pgaj@cadence.com>,  Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston	
 <matt@codeconstruct.com.au>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>,  Paolo Abeni <pabeni@redhat.com>, Jonathan
 Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,  Randy
 Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, 	netdev@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org
Date: Sun, 13 Dec 2026 23:04:32 +0000
In-Reply-To: <20261208002704.2542659-1-samagazaryan@google.com>
References: <20261208002704.2542659-1-samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Sam,

Thanks for picking this up and carrying it this far.

On Tue, 2026-12-08 at 00:27 +0000, Sam Agazaryan wrote:
> Note to Vitor: the original i3ctransfer commit in i3c-tools has no
> Signed-off-by. If you're OK with it, could you reply with your
> Signed-off-by or Acked-by for patch 4?
>=20

Sure, for patch 4:

Signed-off-by: Vitor Soares <vitor.soares@toradex.com>

On patch 2: v6 is a rework of what I posted in 2020 (new binding model,
new UAPI, most of the code), and I have not reviewed this version. I
think it should go out under your authorship (From:). Keeping my
Co-developed-by and Signed-off-by is fine with me.

Best regards,
Vitor Soares
