Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551509;
	b=gsh6Y278V7aGt7Od5ti3Hr/x8Vf2zD4EbHD6NgWvTWUrepnPUh2c0jN3qCOSL4RExz9U
	 jdtuEbRvjTpDEh4sX4cD4CyxwsUtJK5RAKNBBQhnYxcgMwAqKwwIWhajFjZnQIQkpvTVC
	 hw1z4lx7xBAYcBx/KF60Nb8tYx/UZ6tdQsPGiJLVJcgEKjKzWLF4aBiUvHZbS1wlJuLOL
	 Ti3bFqdMCzs1is8vIpGNQXQDKC1TS8VEYjyGuVZzfXOgaWE/yzo4yMdzfyKUh70wzFCMD
	 rzy6RbrlT147vC1Ac8KOaTIhdYSlCFZF/CyK1i3Wx5/YGrt3SRj5qAWxSBjZeRBzXsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yT30josklelVv6ddA83AvRGrRpit1hF4OD+9FWImAeU=;
	b=K3BptAwbSWbjoU3t+uXHByzlzNxrr5exd6irEF2BWPLFyrc0O5H+oySznb+s+GjSc/uz
	 JtAKjpLX34/0WXCP8VOZ91JXg5Sz10+VCJJINYdaCS6O9Tb00fQMC1rcvGzVoXrEFSk+t
	 mkyubVVaqYQeF+iOVTsJfewmw5SnIzzJSvpnC+fjlY2mbNMncRe3jsaZhoKgFtXtEiNY2
	 XzZZBuXPEEE/miKdrWY4Jlfr/JJsWCEv+ie0ptDGq4Fi6F7rOEiACj9liHApNLeIuy1vF
	 tBuxsPHHlBCSY/aKTIDXtjgEJWe2UsG1krSc2v6p64Li8KaQxARnFJ4dRyYHRvNL7uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=acsr9Qrf;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3D7606A326
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C3D7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=acsr9Qrf
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5272b99fabso128353166b.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551507; x=1797156307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yT30josklelVv6ddA83AvRGrRpit1hF4OD+9FWImAeU=;
        b=acsr9Qrf/hWa/ErdqW9xXLdkkXI2ct0vyr72GZmgVRi1NKBpm0HVG955wFsIpXLOIh
         iYG74596uqzUen3EGKJzujjdS2wrEDXmqdJxfGqYWXsdoH/lpIuYd20dTI2JX+p6IikW
         aFLYHygarNZUdvv92QZL/lqoeKLGGxH7HGSPALo/YCnTpIZnLgH6whwmslm6hGtSb1yw
         pKCkqMyHtyKzVv4aJV0RtZLXMQ405TI1VzMuYDVL8nh2jyHe5RzvYMZ5LVCZfvAUd9Rj
         +pwmYm4EfG82Xt4JWAKiRSbOrpj+QgOID77W5eDKHZLxkPyryWA8khEhEq3B1Zv7qVhH
         +NBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551507; x=1797156307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yT30josklelVv6ddA83AvRGrRpit1hF4OD+9FWImAeU=;
        b=ZQdNxenc6JRjBNvsOZ8iWPO4OFBmE03NUer4r1SZVnrc++Ur98squ3sOWzTrmuv36n
         OwDYYmVASRPRa8G9tUlEFxqWU6WIpi8sC9qyiZd3n3rJqf3/gu8KciEDazPoI7VxU6js
         YzQAUTLsDkPG4aIf7MZR9amzuvbuynnR4Ntb6z903suyrDftPKVSqYXVQ7Yq34OU03fK
         Hr9+UdSuUOuFGNot20iG+1X3QPiReBWvPp8skL67AKK95nIgRe2XHbKuf9DvoEl+h6oI
         34cDnWboYuOhB8vlPUsQ52mXkRmfB47l8Gnx/+Thkc2KZ8RSrf8BpiDLtufw8xXcdkVm
         GAwA==
X-Forwarded-Encrypted: i=1; AL+hErGULq52DYusnZPUO3HYXXwJEdOTYPYLRtcp7hqKyi0rW/RykepeANBVj+qBbXq5m+ysv1IdWzP4DzoNEU0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wyEpNsEjWQXUvP8AzTLyIJbduSBX+xcJBqxOgeSxl0FxJFzh7
	0vcs937oaWEo0Zpa6g/hBMb3kSXj6twTxcZv2jkWKUjRGGchcJPll8hFeM15tY62Ow==
X-Gm-Gg: AZFdTZecpYexj+cyQmNfavrHMDG30fFsU3l/9ADJDvDSm6kOle3yfJpo07GN8UV7fxS
	8KEqEkUsK6MQBiNsybOnebxfsKspahZMQ+/zh1R7t4xU8qIQjD+tv1Jn6j8Cn/9loccE8oNb2Vw
	PYxcXUYDwt5olrqXEbzOKdb+61HV3tlCxtwYcAJU77EvOEebMebM4hBvackS73kH3E6BJ7tsAYS
	Y4nrjiuDyaEo5bwg9czOnVUlk3w4xA1cimF3yA286zaKzSqU9x1ycYXF85y3gqm21IdrnY/9WBA
	2wkwDjN1Tzv3+HaBizIzEF9OSvpz62elWL/Wco4xO9vZ6h+KyaJgr49mxFgDmvCUovwm8zUZ6KD
	Iqzo17mtfp0i/fdFVMn4djKE/KZQ8jArRqMeXjdcmuR3LRfOsQnceKCCiR813MmC303suCnJa7u
	V5rIMBHG1KkWzruIsNHamh+CqB6vHyzHjO2R6xAfx9cY4xzco5EYxJRJf42vJwkB/kI1AzI0iBo
	nTCCABihf5tvjmZKbr2t/vbDMw1CE1VFL/2Moc2V31HjZF5r4quI/C75NoJAwyPa+CtV0FNXVpW
	pzfw+8jQU+mCTFBfgIY/3iEpZVuz91aldvrQELEGYj0jZKQsUcCXgVGoS+MSMmlEI1C6I0vF4iL
	6s+BO2oQwD3w3Y/gMuB7GmW18JSFGRtgkPZIkW0/x6LQ7Ho1zvX7gygI1ua/a68cUYtXVKKjG8m
	aZziGiCODNriZ9y7E/I+aAP81s43MdHPIGPpF+Hcqp+VoNHjbPFw14T6sluuohr/dTS+7ckNQUT
	kAQroCZaDFaKnx6mMWN0eL1Unij8X7IVM5KusMG2G+pAtY5GsP0TXkiDnKVrhfhmDLVun6nUuHC
	UbDLSX+1DurTguVvWO77WXy6eGoZdHquZo1NXmWorG8=
X-Received: by 2002:a17:907:a88e:b0:c46:b9b0:8e8f with SMTP id a640c23a62f3a-c526250fe53mr433349866b.41.1796551507068;
        Sun, 06 Dec 2026 02:05:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm329371166b.1.2026.12.06.02.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:05:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/7] net: dsa: look up a bridge number only in trees that numbered it
Date: Sun,  6 Dec 2026 11:04:58 +0100
Message-ID: <20261206100504.1409651-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206100504.1409651-1-julius@bairaktaris.de>
References: <20261206100504.1409651-1-julius@bairaktaris.de>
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

Bridge numbers are unique across all DSA trees, and a bridge with
ports in several trees is meant to have one number, which the trees
share: a tag_8021q switch derives the VLAN of a VLAN-unaware bridge
from it. dsa_bridge_num_find() returns the number of the first tree
that has a port in the bridge, and that can be 0: a tree whose switch
does not number bridges (max_num_bridges 0, as an mv88e6xxx without a
PVT) keeps the bridge at number 0. When such a tree comes first,
dsa_bridge_num_get() for a switch of a later tree finds 0 and takes a
new number for a bridge that another tree already offloads under a
different one, and the two trees forward the bridge in different
VLANs.

The lookup skipped ports without a bridge number before
d3eed0e57d5d; skip trees that offload the bridge without one again.

Fixes: d3eed0e57d5d ("net: dsa: keep the bridge_dev and bridge_num as part of the same structure")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new. Sashiko and Willem de Bruijn found on v1 4/6 and 6/6 that the
lookup can return 0 from a tree that offloads the bridge without a
number; 4/7 relies on this patch.
 net/dsa/dsa.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/dsa/dsa.c b/net/dsa/dsa.c
index 2771c34e8400..3c11d22ca776 100644
--- a/net/dsa/dsa.c
+++ b/net/dsa/dsa.c
@@ -135,7 +135,7 @@ static int dsa_bridge_num_find(const struct net_device *bridge_dev)
 		struct dsa_bridge *bridge;
 
 		bridge = dsa_tree_bridge_find(dst, bridge_dev);
-		if (bridge)
+		if (bridge && bridge->num)
 			return bridge->num;
 	}
 
-- 
2.53.0

