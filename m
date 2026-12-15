Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307505;
	b=UhlNVrM33s7ohCQpElQwKhj38O+brtpriMWYtpWlaB5QFZdJSipYWniUpEb2A8e7GLiz
	 Udc1a3z8bhpcF3maZrv+RYsHHtLb+gemNzu74UcuyLPzhPxBZBkPzi3nCFzvM8nVzbuGU
	 f3jsLIQskkYWB5f2ivlakNup/oqPvDt2YAe2H/CmoArzZOwSBPhET76Nk//9zGKrxXyXG
	 xRM+iiv1CqKH/co8FNegPMt6OI3oTsambDi4TGoqYeVZUmKrW9IS0G8AzUGw+EUwlVvLP
	 CTor+4AG0I9znsmHTU5IlPp0dqKPjvi8Y78A+8Emh+pHIe3v1juqmvSsI3Ic6gyF15w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
	b=bZXrWIdaRAeKO8v9bszDA6GLaZqUmEKsr3b5D2NHPjB3ws/0YUu0p0Jcw+ioE3blYmbc
	 I/bNnF/M88uwKnx7hnyFxvmqp7cjXM+DCobSL3UlFu+iptgTlS2xEpKaTb+Mh4Zz7NRZ4
	 wojSHYPZzfqWxdnSwf+91ERol66caiglGgAMeAREXNJofUNqjKbWhfpX8vDl0fyazSu/2
	 3FAn9VcA185L6AhDOL7hcHfQuogpmsAKJEtBYCygqWT36P6KonCVGu6wbeIR0y5OBCK9Q
	 TDeu2bZkjfQgSj47OUCRu+VsoF7KFgWcDR6hJ57239zaFYMaaKL4njRnMIQyNKkmJtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aExvSUOq;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6103606A691
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6103606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aExvSUOq
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a18d15c4cso383263eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307504; x=1797912304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=aExvSUOqYlKTa3CdL0+y0pRb6HNicM0622ry5du1Qpfj3q67aaIRxI9PzUkwjH5ExH
         2sMGsA5Eyz4GbwDZHzbYUQOJJqd6S/FQQG0hxm69CIIOSxkwqpnRt5QJ/XYq4NZoiXlq
         ZQ1Cu9NyNCmAel1aIiEcx7HQvAjQDTLvd1RVSdqNoZThTZ5oL/caJBDOdX5HTFDKH8qW
         AWZMqJI44wOxDbwVbv1MOXerzGK9oF7yY8g8SUu17mHbH48C3pqwFdOAiCzKZnstwu0i
         PY59K2OZi0ZOUnvbrpXwK06PXqJLU3cKHhLK9ew/bImlIkv7uPtq+UXZKkiOOMv9BSkv
         AogQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307504; x=1797912304;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=Bq7/FYpOLRp0zLHsYVPtaWmkyogKwD3w91uZal4Hi1AvOHJB11kUuo4WQjZiGK2PPk
         eNvQa5ZLPJ7iwKUIWFbgvstUqaDJ4z5l2OKRFmhyZVbVgdhwWmycHL3LRNPwWZXdTE05
         HHrl7l4Z1CXhzQZ/byKRTHCFEklVq9GHUpeWUq0aUZ6cXGFcxErS/kFAH0CN+ymVO/gS
         wmd/TcJ2qm2JdDRwe/eOISnP2JNgsSSKi3c8zR56X3HyDdooiQNgGPleP+kIhJnaE5D4
         K6pOgg/1JjvVJiHXupWb+YFvQOfGiMWboseeaWPnhrMGcne2xoq/NPPo4e7q5W88PwTW
         1GkA==
X-Forwarded-Encrypted: i=1; AL+hErGtzU0BXp2c/L2brZBi1D8AJ+Gc7u5ekE9BDXkmeQf0nHShU1V5dvZH8dijiYMiO+zX37N5M7C/nJo7u98=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjdj6WK7vVg8scAy/qNjz01YhBg3t8pRl3TKGV9C8dHIW5mWUE
	BCGbiDCkN1ZFMjh2LoSFWev2QOyzl14pywPbEnYWpWEWgNpgbi+CNO8s
X-Gm-Gg: AZFdTZfmue7K/xt7CSLwprF4WPsDhzTN3+JYkuPO87VKJvwzGJ/eAxUs4lksHbVGp9o
	8GT+jN9+5zv5FNmfx/vKq/RhKsBb64cHjT6ti+H4bkbqmkhIB/Q/UYrkoqqPjSz0yxmQpIc0GVy
	TRqw92L14+6d3acO9murFr+Iw9v87kW6plmF3zXKbvX8SHUqi0EKEFGXhioYgEG6s7rAqr+JJ0i
	kxDEqt3vRS4fp3MkJhy+aDSuMnM6varNPOz3LA0GVyArxLZ7zpaNV9xE3AasOCE2Vr6ESd4NCnj
	73QM2Ifjj8TFGKUlO5hh0gD1ZH5xQfmagLBEpzUJF2GVKkoJjDIzmTj+Ztd2qc/X9n4z44NarvV
	Y5ZxV3QOWxGRQ/vGeb+3Dyx5UTUFZa1mxJUJ9mWWx73L+dtRHizAx6GIEtVLo3DIejw/1DJPp74
	f0uWjc9W24R+ir9X9jnjtVAcHvTOMxBZfmxkFCUovuxWzrqyc8LDedimOmFzfjwRXljA3n8rzW/
	c3taayOX9m8FIVuCSpbXBsa6FBT4GzwI+Q1NLMb/PmmVWjLqwga0rRx9CNb3FncE0hcYRc5vlRY
	aaAUVCvD
X-Received: by 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-38a40ba9b08mr1117073eec.30.1797307503984;
        Mon, 14 Dec 2026 20:05:03 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm1823932eec.1.2026.12.14.20.05.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:02 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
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
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v7 02/10] net: au1000: clear all-multicast mode when restoring hash filtering
Date: Mon, 14 Dec 2026 20:04:47 -0800
Message-ID: <20261215040455.33732-3-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215040455.33732-1-f.fainelli@gmail.com>
References: <20261215040455.33732-1-f.fainelli@gmail.com>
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

