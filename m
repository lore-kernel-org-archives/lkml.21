Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884516;
	b=uTwTnjRTmjrUd/oLHGoTtj2vf7o0SKsRrQRFmuGS0zv2M4o83GxTGLIUFbpzuSOBw/gQ
	 8sS50FvhVqjfCAVZJqcS6NeXT7w3wsB/uAAIP+33QL0v0yR5SQEGaw/97HIqSCtklXWrA
	 YoQ+bYWSMqcdfhLgklJvWAtDeV7pQIvAA9fv8ZtCjENct1hNl1U/wbD2PDJlj7JZRX3Ls
	 YLyqQaZMIM1ojqwtk+wW5YO1OCX+yBor4GtVqnaqvbWzau3H1bT18TEqP3KMIqgcX2eoa
	 l5PdzVHuyT9lo2wvT1mHOQdNCe3ex/RL5qKonlkeUby5bHJ7PGGXza7zl0tNrpfgk6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=q51yfgSMZOja+DGE8HU5ePnh7rcCRDeo0lpymY1kxxw=;
	b=yI9hIDupc5y5mvByVzHs8uxds030twmDDiyS7U6vn6R4DoIyKzSf29r8TSFJARtPtoYW
	 tZm7rbSWhfhAcoa3qBVvYjjdpuPhJESHDkuqXXFBJNMpZcZ503NhdYl1xJrUVyDVQ5KHk
	 wWDFPJMo8tBhBYdmSS+QYAUVVk/t4R+nfFPsf+1VN2hw9z3dKHe5xWQ69ezPztT/GSzy7
	 lB0KoInJEStldDhmFxs9Nl7D+Odou5+F8ThegL4fVXfey1SQa7A/CnIqKhlTcwGSn1F0F
	 wEjkmROEnbOXV9kIbcbNs6TyD1Z3oZelbvcwwmvdNMh1iDgtdCKCrYz4zcj6r1+CHYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCrRNA9Y;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB0E606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADB0E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCrRNA9Y
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso214233e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796884514; x=1797489314; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q51yfgSMZOja+DGE8HU5ePnh7rcCRDeo0lpymY1kxxw=;
        b=PCrRNA9YWN8MSEdYeJmQYfBMMvxMyVsZgyj9G7gaXFT6wlGE1maF0qzxhr0IQlfVwA
         pC4itPuuCe1CX9dlnegJKqM03X4FXxMaFAUyxYb3OFBJObeJxSA9U4JtF5dYA+JigVrL
         cfesgUwHFmMa7ciQ4ASNkmrrxjdjS3fYA1/3p7LEa5zqdoJ7FAvxuCCCZB/upP2a/L+c
         CNWrx+XMGLK5AQDpddrRJeY+Jdlslvm7pA+sVAMEKJHmOSqym4VSl/suW09ucRpwglzk
         HemmdzjWERJGf4KGoo34cO9HjfyYeXHFnHZxviBx0MFH8ZqIYKazmv8qqbMnCXbshg17
         /Fcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884514; x=1797489314;
        h=content-type:content-transfer-encoding:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q51yfgSMZOja+DGE8HU5ePnh7rcCRDeo0lpymY1kxxw=;
        b=A1guITh3S+KDVEPo+DRj5uF2pSzNvSm283R452GND0feku9bHbWTl/yh3UwtEiQ/Ov
         KXE8GkYUw2X5D1vvH1fBH7VO9m2kDYknDuvep1ciDXc5iRC59twT8f3W9glD6D/qsIZ6
         dsPTEtnRRFO7/JdzoQ3Zy8HvtnKgi6dYCBXundhjdBZud89YBMI4grb1wQIkZra3ZmY9
         B2eCnBriumnv/xOQ5RbUWio1UUUA/drhBr2ddbsFNVUljt+emOd6Tg6qmL7fCXizKq8y
         hAp3DHhwfwbUUSpIuGrAM/iAZt2exaoYhvywALJmCjZVhBPKDp1UDIPtf7c6hemr3puQ
         j+1A==
X-Forwarded-Encrypted: i=1; AL+hErEf3LXvPtgEQIO6XM/o8f4si/kHhi+VGYu7bV9Ps8lg+fQZmi1fHOx9ryCbrwUqQEfp6XNRSlDg1J/tGcE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwrS2zT1M8QgSKiJGiHv2TgUta+zBDCskAOKUGJoAL0DuAPciJ
	YzkXDEw0RTYdVuE3f12WXOuqpF6ZLYtcdRvYOknGzaFodobzYkBmT3B1
X-Gm-Gg: AZFdTZck9uI078ZggymlbAChYTgrbd1E+lveUzAHK5YNqayXB0dBBCtJP1WKAQ7dzHN
	AU8d0YPB+AyBhvH6GkDcr8YJTW5acwJeSl/aGJNsgZveoij3J/Z8u0W/2HEu5aPNIUbQUwcHfSq
	PiqzWthUzc5jOotINHSRvNaocXcyCu7g5ppjfBLTA/i9kTZvz9LL2rZff0X5XMeAFgH2vLHx5Np
	z5GK6hgLyuV8a+PDP6fWv5EcOFefZUrEgJC+IPQzjzXSSpeefG+l4FviNsF/6ePk6B5CGCmBG7K
	D9IsHDU8vJJzGcUApLeyn9WQWz6Eq7/5LnmW2bzIOXydUPq+bqZja/D1O0VuziChRHI/eJqFVYc
	VCsDWYqSyFEFNbM1eb77efua1HKjhmroglJdDk1KSNNvRH8SA18t5LkQH2scYVhWNKznmdYo7FN
	PoPYCo49N2M+t1sNTg+omohRhBl/ya3TWziobkOlVtyF+YzWkgQ/B69WpeGOJIufZIbn3rG6Z+Y
	ma+IlLZx7VKK9UpCyF3HtCzCql7MSZhO1+eYZN229um+CzCoEFQ4uY+dfd2EcsXc5QQPoGJ9CEX
	y0zcjDoOFeuSJip4UqR9+wLleRlM7rWsepP6oI4SrtUX9IvPg3tZH5mv
X-Received: by 2002:a05:6512:b94:b0:5c3:a00e:fa01 with SMTP id 2adb3069b0e04-5c3b4bbda55mr1218544e87.26.1796884513666;
        Wed, 09 Dec 2026 22:35:13 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45963a9sm1022084e87.18.2026.12.09.22.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:35:13 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Willem de Bruijn <willemb@google.com>,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net-next v8 2/3] net: mdio: Add Cortina CS7542 bus controller
In-Reply-To: <09627779-b27f-40e1-b93a-6092d267e3ab@lunn.ch>
References: <20261209-b4-cs7542-mdio-v8-0-d94db449281a@gmail.com>
 <20261209-b4-cs7542-mdio-v8-2-d94db449281a@gmail.com>
 <09627779-b27f-40e1-b93a-6092d267e3ab@lunn.ch>
Date: Thu, 10 Dec 2026 09:34:42 +0300
Message-ID: <179688448284.4.1254801188100378527@gmail.com>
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
Content-Type: text/plain; charset="utf-8"; format="fixed"

Hi Andrew,

> Can there legitimately be a late completion?

I brought pending back after a test that deliberately slowed MDC. It
changed the divider from 75 to 65535 after the driver had calculated
its 10 ms timeout. The frame finished about 56 ms later.

I retested v8 on the Almond+ with the firmware divider of 32 and no
clock-frequency property. APB was 150 MHz, giving an MDC of 2.34375 MHz
and a driver timeout of 10 ms. With the LAN link up at 1 Gbit/s, I made
10,000 alternating Clause 22 reads of PHY 0 registers 2 and 3. All
returned the expected IDs (0x004d and 0xd036). I timed each read after
taking the MDIO bus lock. The minimum was 32.7 us, the average
35.9 us and the maximum 1.259 ms. None timed out.

I haven't seen a late completion with the divider and timeout matched.
I don't have a normal hardware case that justifies keeping pending.

Thanks,
Fil

