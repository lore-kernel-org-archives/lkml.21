Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234435;
	b=2eb9MXx6gg/btO8sq4VGmY9NyRpj5uKETH8bllSx5ZYMrRxviMspHvyme5F9B9c5a2fs
	 ZDNY7Uto34sVqOxGerG9N4/vAM9QrIJFl6IJ264r3lylbVXR+/WnOm+HoT48QtqPhrsN3
	 Tj1TE+QDgX4nzGqJ4T7mMs4LI7llcWvk0kkaGU9j5Iur34gUTRXBglRCud035pr59e1Gy
	 iYs1+Oek+c9PaWMCl/3ry4AxG1epC3dlAXDBduInjW8vVo4js9lu51uIqn7Yju7oKEWB/
	 V1ycLSsPGGi+xIUdByLVW2nXqUmfRVQxw9z9nUWgnaMFU5ZBiQLtwAoi/JWJiVSwuZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pfGEgRAXd8iZ9u7eAFDn4506lKNxvTfPPtVdXoanVA0=;
	b=V1hpZEcPAKlwSTUD5kw3uEhD6rXWHVD/z3pr06Fp1XG6wzPijG3J94W3FiEkFmB5VwV0
	 bix+r5ikHPCZBwvgoAkKvGwW1Uz5cWKVigHpY+zvKHX3ZXsPOqyFBm3tOp9CLUn91Cdu+
	 /zWsIMiUB6/+aGkp0fFlLB1VBERX8AQwBLZbqRTFqk0vjDrxwq6bKesfmHrOcuzCNICUr
	 k0Vi/Ben/tEb7E5zvyInv8u9a6j/Yo0wUDGTpE9k7+G6a6pvJ2XVU5ks/8F9IzZqczM/j
	 vVS4rLDCF+2mwoC4oeQa4k7s8hHGTTakgU7C3ILIOx71DztjfH9hjgt0pGby7jqX/jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNMP2jgC;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D3D2606A339
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D3D2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNMP2jgC
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so36742325e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234434; x=1797839234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pfGEgRAXd8iZ9u7eAFDn4506lKNxvTfPPtVdXoanVA0=;
        b=MNMP2jgCbq9f1xwcEw/Giij2TTe+gF9Rd0Yah2Ts77q3s364Re/ifndLCxrqGyEKrI
         OsOVgIH3B3xjUUivI0236gnfcUjFST66KVM5uwO89nDi4OgjELR6BTDJ4JrPoePnWg0b
         2O0BLEeMMRh5UkOOjNhJx0NkfDUTjqSA7j924Y8PoTIkdUrDXZzv9evj6C4zC9IRDoKd
         MUauNo+hQdE4y2tV4YUGfD8XACc/1IJQCm3zQxHv1ZFpErljspG2oyuewIE8u6/IkROF
         4g89qqCzrXaCIutwilQNT1zcbeI6K45VOOVM6IFR/Y/b2i4YS7u3bTEByIz77sB4lAR5
         Y6NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234434; x=1797839234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pfGEgRAXd8iZ9u7eAFDn4506lKNxvTfPPtVdXoanVA0=;
        b=U0I8J7ZkEcySspzZsjmwbINjUhG8QNnvbeY2kDS5WpZZeDm5T9ayQjigrJL6eWb+HD
         YzKuJ/av11m8i+wb/lpp0hv5TSo0p848ItGfM0vuMO0/5TvTINU+5gc177IX305naOFj
         oNYyPGTGSbzHEgRnUHA1QoVuXPtRYuGNGVnEKhJHFJkHc6kFD3NPQQOle4qGbRvIWEy5
         EZjcW40+FAjYVx7uGr+Z5VbeB1RyMFysLkUmNSBWHsEw6bgSiv1HnPJhVkNW2Cs/ZPPg
         szf8cVxPbqSsSrmcke3MxFz2ebAcGGuzfvTpqbu/jWY0czIWuh8Ho+1Y4Vm9Sb5PJL5T
         0+EQ==
X-Forwarded-Encrypted: i=1; AL+hErHEOVmcZHhKyleawhi8XfgYsmNMOYj8ifkSkPuUEAg3+ZpWpNfHOLwWQ0HquSS7VS/VIFylZ5uqXgHXwSY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ax4KHf8iK+o5EkdHqmV1FHBL+kqiLGGQiN/RmZClWTL/vYfig
	2a0G1/qz58E7g28VlApxcbg7vcJDfwSPaeVpZ7gfcWm4aKzLzMIzX/G5EC1lFFpmZms=
X-Gm-Gg: AZFdTZcqkURNpQd4h0CRy1fAZvFJQ8pH6mTEkiRpGIAPP0pBW6ond7bQ8fAgAqgxD8E
	nDdTsmam7sVgvg8xJw/hV6+HnOxWzahijtBvbDTqtyFYmFJz3rC7II/SpK0PiVB0mSirc6RbC6O
	Unqcr0OHr7nrMG7O+/DRwXOOXYYudJ0p0abRAgF+DOXsEjMFA8AirQYwOQKODDfenkDkbQnoiRC
	CYa8fgRJVOaCpnsShhytfIPLSdGd5d2YwuykKeKIFS09/SvSXHDSX17kGvHAgGCfvkJztJf6i3v
	Uv9X0+s9NmHBvJUMfF8FSzdq3ScI1ytB05FwVlLOh7OSkvXicOqX7SBYQmYfU07JoaXSM3n7ov0
	+WuJPwznAZWaEq6N5Ukc5eNklj5umEcW1014wgD3ed/QcCrnAN6nM/ug1eLAGc9I/wSxkpsVV57
	eJO3jIVzi0I5SgZMqinTSPL9bLqCAht+tWzfWshOHUZCFlTLuEoa4Bj9l8aIITruRT63QoyoTOu
	fDn/EGo7myqugPAnBiRLIjNYgRnzUdZQw5jtcnwyaE5S7N3ysvG1A0quzPER/tnydCDna5waNcz
	oMdLoI6HUh4GGVFJoxoCViMNgKovPZsta0YUWf+5L/B/FL8rWNy9zbxvLufMVVvHJKbWycyUbGC
	WJbByns006HBsxIWuHWpO0DRVF2PpFi5euedMlBjpwL44jJ0ZVtFc6sPdERZFObAlMa4/zcMNyQ
	ik3pTGxxStJH8Ouh0Y
X-Received: by 2002:a05:600c:4f83:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bc368b45f7mr82879145e9.20.1797234433644;
        Sun, 13 Dec 2026 23:47:13 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091ecsm8644186f8f.9.2026.12.13.23.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:47:13 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	stefandoesinger@gmail.com,
	krzk@kernel.org,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH v2 15/24] net: mdio: Add ZTE ZX279128S MDIO controller
Date: Mon, 14 Dec 2026 07:47:12 +0000
Message-ID: <20261214074712.1277898-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <595371a9-6b7b-4ad9-985e-66f0e659f4a1@lunn.ch>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <20261014072109.1759502-16-ghahramani.navid@gmail.com> <595371a9-6b7b-4ad9-985e-66f0e659f4a1@lunn.ch>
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

Hi Andrew,

A follow-up on the MDC clock. I measured what I could, but I have not
looked at MDC on the wire yet.

The 100 MHz work clock really is four times the 25 MHz one. With the
UART divisor left alone, switching the UART clock mux from 25 to
100 MHz moved the baud rate that decodes cleanly from 115200 to 460800.

For MDIO I held the bus lock and read register 2 of the PHY at address
8 in batches of 1000, polling the start and done bits directly. With
the LSP1 divider field at 39, the median read took 29.484 microseconds
with command bit 12 clear and 29.486 with it set. With the divider at
79 both took 58.722 microseconds. The PHY ID 0x84b9 read back the same
every time. The driver itself is a bit slower, because it polls every
10 microseconds. Afterwards I put the divider and command registers
back and unloaded the test module.

So doubling the divider doubles the read time, and bit 12 makes no
difference. The old comment that calls bit 12 an MDC divider looks
wrong. 100 MHz divided by 40 would give 2.5 MHz, but the read time
alone does not prove that, because I do not know how much of it is the
frame and how much is the controller. I will say that in the driver
and measure MDC on the wire before I send the networking series again.

Best regards,
Navid
