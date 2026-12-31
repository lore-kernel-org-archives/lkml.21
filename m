Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750537;
	b=5qOP37X0AOvCpwBlXJjjnVZHkuBH3+gm9Cj2rvJmRLVpMqy2UH5FVU51cWXKG1SBxeWh
	 rlp97GWHHKIdf7/XAZY4vZRjt7W0IC/lo3AvWLqQ3jWY8z/fRJJwRe7+Rut+qjkoWdnkD
	 RzYXLRnFxpnVeX/eitJSfHcZNT5UdoENxUp+Lq5V+sfT6/UW33nyXt7JDHryaE88Kz4mY
	 jPwj87SRPgumVTTlS8p8GHOA5P9PWovSh6up0vOYNWm3viBF5tN1RYWYkaYPiRffW9Y/w
	 42vsd0QGbtKNgzZKF8keoKhfgMJk3Y4hljP8j5fOlL/iuTi+w/XEPm9HNyptAurrnow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
	b=FpWjQPUolnFQx5kWQZI0gn7pQTyOl6qdQ+Oi0TLCdMG81yz/BaaiVujG98iXPqI+IzIl
	 MuB/lb6qIoZm+FCM0IuYh//HJ8cYi7Hi5DRFRdT/1DG9i8860X5CpMvfRVyhdetYsHkxi
	 r3ZPfEaY1OcTe0vY30SQUVyHV9Kmob77OixFbvy0norJS4EtWOhwwTMvzQi51fFo75Nxy
	 KiAbeH+8VKlNOI7TV8CQnSzN0ns4K1sBWHrFX8un6ptrNMwr+BfjvMOI27b+GbRsx68hf
	 s3EtpWZM8huiqLglWlNp73wOhxGuaF1TWEqOoFPbc7aW/TlJO0WXI7cra0+sob1ha3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Byo+edPx;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25935606A6B8
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25935606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Byo+edPx
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab58f2d41so19562013eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750536; x=1799355336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=Byo+edPx5s+sEXUWKv0Uc06BlA7bNtuDp3bthA8YBIkgclkO1eFCJKimpzx9Brwqvn
         qtD86b7G/p1F+hkf4UXpVCaCMgQbYwlrJbtyvxGycjRsU4VU2K+3XrXvuftNA8XlXAJq
         mZBl4Yz6mUhfg5Yzg+ZhIGtpe1y9saOgXyEG7QFT0S4aWWAkSsMFa2F/tBsTgDHhK8O+
         73B4rDANf7XfzVNJNfM6IyXEn8iWWnGMNUWOXdvvBILinG/mWpM2fjptbb/9NXoFMuSp
         IlQJ6Ex8Q0SB6dZlZtNwanpCU8zUlwK3nYUPwNUz0y51iTbag9AvyfD89kwMLdw82+PN
         cVyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750536; x=1799355336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=v8pfDqJbBjLcm4pcnnL5HuGCbpdqqWUqf5bvCwFAokKl+priauY9eMjuywaVp3pb7I
         2PxzhUS/EcCzyYRbtrxWYRJ+Vo0y7H7Jyrem7iRHFprT8EkpQsrozL3nSbjcyhAo04AC
         Ot6weFVzr5snOLRVPVWVsG6QejmSlJ65NslCd5fNI0Sofug9PBNbr7zklZOb7g0ssjx2
         8VBdhKmZueHd4K01T5oeE9RaBL34L1tV14adKSbK2qkrHLhSZatc6Zr4qK7cCmP/oqgH
         +BYYNN7fYO+0XDQI91mXCQ5hsgS23OhXBD/RzeizFAmRPM8BRk+keHPRszK0E9u4UMLV
         j1+Q==
X-Forwarded-Encrypted: i=1; AL+hErGal6bPrOhjsSEd7g+hu89LKwlclqoCna4MYwqeq+LuRULK42bnnQtS9/jkjy7atuK5CYFu//6p93EzxJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh6tvflpxo7rm+XJHxGGgUb3D6jDoQyNj4TQ8effnIZvD8YTOa
	g54fX5oc4RcEtOH9SMH8hksoUdU59w01tMtfKVTUBgHQkPSebwdGxBii
X-Gm-Gg: AZFdTZfxE+6ksY4blym32CUfYGUe3HNe0ME3WiYe+QiZks10clCxGQ8XF1672UDpUEw
	Kn7b/z5gGtW3FAvz5+i2UCl2VwmkqTfx27ad2V8nMr3e0qYknlOFFjpDGCzAXoSZQtcIxnpnRaB
	q2KjhobA7Yrm8ZQ7U6PkJaBrNlKGbtv7d7FfO/wn3dXcmMD085inAf4UuL96qmfsIsex5c/fiGQ
	j7tHRWoOz14bzqwpuTPN0Pjcve8F5VyGm0HaIXm0vsvadHIpf/urmQEgHWlAEaQBf7bKc+lkhqr
	53krc7inA5Nf7zX6DFL7g6wb2v0XQ0FrI9DluqLStksLsUWQuFbeYDCxCsfUawY/OmAaR/BIBS6
	KQyOmvqELPTNv8LlZeJ9GzKkBsW8rzIACvvfKbNMnWF4j/UWFvgWmVsEr5CwqG8J8pyTbe1khS2
	ES783+JS+1xDCCP57Udgwwi15XVtShXb+0IU28GQJfHvJ4N6NmSw/ATn+L3CqGccHzfF8O8Vd0d
	V+5KPuIWQ3yaI2TTRrd+Q5Pl/CT46taIGWB8tv8gYsMvcUP3Hx8Sjo7fNPQ3kfbObDAMtNAW/Ey
	mvYeo0QGx5WCkABC+qN+1Lwip6YKwA==
X-Received: by 2002:a05:7301:2f98:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-38b278cfbf5mr43557286eec.13.1798750536197;
        Thu, 31 Dec 2026 12:55:36 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:35 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 02/15] net: au1000: clear all-multicast mode when restoring hash filtering
Date: Thu, 31 Dec 2026 12:55:06 -0800
Message-ID: <20261231205519.1376908-3-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

MAC_PASS_ALL_MULTI remains set after IFF_ALLMULTI is cleared or the
multicast list shrinks below the filter limit. Clear it when programming
the selective multicast hash so unwanted multicast traffic is filtered
again.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index cd25248f4e3a..58bc8e1b539d 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -1042,7 +1042,7 @@ static void au1000_multicast_list(struct net_device *dev)
 					(long *)mc_filter);
 		writel(mc_filter[1], &aup->mac->multi_hash_high);
 		writel(mc_filter[0], &aup->mac->multi_hash_low);
-		reg &= ~MAC_PROMISCUOUS;
+		reg &= ~(MAC_PROMISCUOUS | MAC_PASS_ALL_MULTI);
 		reg |= MAC_HASH_MODE;
 	}
 	writel(reg, &aup->mac->control);
-- 
2.53.0

