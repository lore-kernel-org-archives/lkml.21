Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007757;
	b=EBcWSWo+dVLDqVEocyZWWtGtm0wtGoL9Ghs/6E3A3QnrKEPsT8cEl4jqcGPunnqviltO
	 DUfrowuWbmn5vAKdb7Sk3SP2UxcDPA4jIb3e+693+PC4mk/Q5RtV2x8RssUw4+h9pH5cQ
	 tud3rGokhiOCNgpRma6QYD7Nl2rSTsBNnJqbUXwScATGS30VYyJANpXo6nQJYFOlZJCUM
	 fnk+vbh41qfX0Wuibz/AG/Wzv+hzFB9MMMsq1WGDvWeN+OSYxGABZqYMaSE2dmop3bfHl
	 QqQ5wwKKVz+brp8aknnMVmagmjjOXQdubs4/TIc0aYNihz790wJAogM+ClYlUAc1hhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Z1T9rHVfS5D3FC+BJOtynV5uEujPCuJ4oTq6T5KpuEM=;
	b=4VEsGfcqzi2WKnNipXLOSt896OpOEBwNpb4RwXEiJ5K/K+B5Ewro6uMiRpJPxZ+FVrCK
	 XdmA2gK8ZDuCJh5s/ykz5SOrFRpmQXoXk/FQ7i7g6TSzGZ9/48f34sj+1/yhb+uNqZwzW
	 K4hGBXQRBkz8QZMFTWpNbtLpOZTOuBQ2rav3hu2jUiHMEinsm/FWHKBSMjiEIpVyzzmHG
	 iyOD7uCQSxYAgYu/06Mpkmm2gb695EUf4qgJ4FE8hr4KPVYgVAo2BpP9lCPiXXi/wscas
	 tBEPlpTQB9rBV3qKzGtS6/waTs4AXM6aDkmEwiZjDJ3zH32sEGbUr6BMsgGKJIWwrpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHoGsRuH;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3CB606A687
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3CB606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHoGsRuH
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71b45386310so619051eaf.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007756; x=1797612556; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z1T9rHVfS5D3FC+BJOtynV5uEujPCuJ4oTq6T5KpuEM=;
        b=pHoGsRuHd+un3cHVTLczmic9IZKqDemLpSHygVYxnrRzW33mJUa9RsIGm7X4DtkgXd
         hYPVPxAAz4Mj6X6OVmWdt01Ryx6ondoNfL2n6p+nywg9jMu5sVH+inlQ7bjklmJ9eg9L
         r1wwR4MtC+yCBY/Ewjr0622yOBDqVN8XrpLlFwVdMekmzlDapsx153FotFA8R7ynnQ6Q
         YuV6PJkgO73kDHXDWsZd9uH4BZpd5ysI+mTryzufTGFyiqakDduHgeh0GSFJCHHUp8YS
         EjnAlu9R2w65lGf0rWByuIG1Ec8Fw729S5mZ5blWWfao8Ojjv3lKDVhIly3KtkBEUaCB
         RlAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007756; x=1797612556;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1T9rHVfS5D3FC+BJOtynV5uEujPCuJ4oTq6T5KpuEM=;
        b=jErJOa8H1lOUuDxyp//lezSRdKiW3xDiRFnEWtidEPajM5uT0N0V4BS2/CVA1NdLs2
         nb28ntXQHgzYlrWleib7DzXMx6JHeyngAEZKDn6sTx8DCU0dcsf10LxldXbdHtdetzpK
         M4kVHlfDaDk7ZZLxTJK58aEl49q0M8zRewB+4z8Jy4O089AWtNoFHKT/T47uCKE6OfgQ
         I/jPIeCHHkzNK8ygXJDPrjeWZ1wsXgJ/0IUoCM3wnuBddk+pJW1tQrhpbtmkawKeiSW5
         OjAW39EGXGO5ld3fKAUE7Wt6JvmsjBA0tmZEQGNa97TCF5HDiW0TKuWgx08eakuktykZ
         P0dA==
X-Forwarded-Encrypted: i=1; AL+hErEbQqLO3ei5Oely79mRzSB216KD6PP2Wm6SIMaVrcTaLJSphtW+SJMoHPnoF95Vbhchp+5LCVEdKZ8BkWA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Rgg6TEt+HfjNSV7tDjt8PKZH60X+8HpjfmQoO+8YIfMZ3ixXe
	pZxDJvwYGXv0pHEafuGWdMBnVYKPYvCsh98VS6sPMALaOyaKCqjEMhxQ
X-Gm-Gg: AZFdTZdsnGDO9J44+hKMttohstOGoyJ45qJmxIXrExVTz9buYKUU75cb0mOgTltWs1S
	Iku8fOUWtEyv9Ke2PEbFlF2ek3P2InBbbAF46hzCwTHVuBTndc5GexNEwpE8h7hZDaw2j4wM9ve
	edJptGua/ZDrrBX9IeBxjiOtCz1b9yVl9Y8rHidmFkpp2IVrRYEKdsEddWG9ID8LF7bEbmKguPF
	SXVEIVU7ZcPMr3qAEIC2vPnW2CK28G9BTPlDWwwxvyVsxyusuR0WlV7xxYMZcSNTulV37SMcvI4
	yjCMNiY5DE3V9qyKPRn319xlacZWj+qm1O9/kYkC+3T+D6V2qFjXH7iPpZvRSGQj+5rY5OtQZv9
	Cl4A9QmU9m4KvJQ/5A/scWVvdh3XvDw5IRwFO6cVpKyMXMwJiDmrT496EwDnVRR6BVxYMQArce8
	DKWtJGWzOMgr1LaKk/6LZe/eJeFhQ+7rA9eLh3PrJvwKQgeK8R7fxqMdeGQ3ovpuvZ+x/vD8Nvx
	2CQBmpRKXK0TJqS4gmgiAWwf9bcSYHIKnlacVT19SmGc4cNb07ngBQ3+j6NK4ieXgxxLEf4XoV5
	6h3urxJu5haz8wDttO753G3sOlAQPlkX8wV4r1yd6nkKXsJQd/WWWxVbyqwMuw4le0bWo6k15PS
	uuKGkz+Hx+dOjxmH2/ECkTUdLKRd6AowNroLLVqXO3D2Pj7wQsTxYsmRnTH4bVUePcvvRBPeBs/
	qqlwkq5MUEJPm4ApCf6tw8ur4zem/+AfGohjAtO6uKWcVYDHBHYBquUJjOYzecjjmygcyfYD0jL
	X0=
X-Received: by 2002:a05:6820:99a:b0:71b:d6c4:ac9b with SMTP id 006d021491bc7-71c4cf2a9f1mr2478129eaf.40.1797007756256;
        Fri, 11 Dec 2026 08:49:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507906eesm2331352eaf.7.2026.12.11.08.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:49:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 17:17:55 -0700
Subject: [PATCH net-next v7 1/3] docs: networking: correct the PHY
 statistics group name
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-acx00-phy-stats-v1-v7-1-d32bb6de5669@gmail.com>
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
In-Reply-To: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The ETHTOOL_STATS_PHY group is exported as phydev by stats_std_names[],
but the ethtool netlink documentation lists it as phy. Use the exported
name so the documented group matches the statistics string set returned
to userspace.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 Documentation/networking/ethtool-netlink.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/networking/ethtool-netlink.rst b/Documentation/networking/ethtool-netlink.rst
index eba226c79ec3..8659761ebc69 100644
--- a/Documentation/networking/ethtool-netlink.rst
+++ b/Documentation/networking/ethtool-netlink.rst
@@ -1665,7 +1665,7 @@ the ``ETHTOOL_A_STATS_GROUPS`` bitset. Currently defined values are:
  ETHTOOL_STATS_ETH_PHY  eth-phy  Basic IEEE 802.3 PHY statistics (30.3.2.1.*)
  ETHTOOL_STATS_ETH_CTRL eth-ctrl Basic IEEE 802.3 MAC Ctrl statistics (30.3.3.*)
  ETHTOOL_STATS_RMON     rmon     RMON (RFC 2819) statistics
- ETHTOOL_STATS_PHY      phy      Additional PHY statistics, not defined by IEEE
+ ETHTOOL_STATS_PHY      phydev   Additional PHY statistics, not defined by IEEE
  ====================== ======== ===============================================
 
 Each group should have a corresponding ``ETHTOOL_A_STATS_GRP`` in the reply.

-- 
2.53.0

