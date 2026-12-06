Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551512;
	b=AvZS8jKrx1xkkjLP94OJorKyoxfg7Ri1yRWhfBJRN2Ti9ykhxeIDkpCraOCB151brBpr
	 EgCoOan+zS1+oJ79VFR69SOK4FKeTDwlL/Z5anBWnwmIygmPBeN8u17A/YC80sXavV8Pe
	 /VsO+kgkP/jQF4hmKGj5ggxyBW5tYX1flMNcVEuBjoPeLNrwbcI/5ppp3UIeQBQEZsFS6
	 xzGPs5LqB8zJ3AmwxDPPQoi0xoLCooGXoPqLFESrK5rBbgfevbyK31QmUEq8T44/PeuyA
	 8fi7GrDzX+2oWz9hax0DX6278RS00Qj1wWVGUNTDp7kJjOTcNNYLzC+MyLOaQRAc3qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K22uRGT8ZOZScmBQXiXdwNwe0WYMUKvl8Vvd18ACa6U=;
	b=p92wH9j4l+HGkwKBW4cFlzeRu5zcvJHVXl5Q46F8lP5QsVihPZo5aqlxzlg/Y2QXHPHl
	 uKkUKENiSSy8BL4/FV8GwFBie6R/ZBbvTYHmSF+6dXxKXAaB7UeoYhrXHqJmHs67oElhq
	 II5f07hCP7HFBORBH969tecxn4gULEay5Sx3kg/UpbQC2gGACjB/OKJevw38VkfaiVUuo
	 gCn0AOc7UyubdjPsckJpFisTw8L3+665YLemUlp5K3cP5YtIHLskg4WAU5RoDYivOTBjG
	 wU8a7G/pIGcjKIPnnz1oFrO4BLkV1td+seoDSohnkBX4JH4kR7pTdnQ9GeljDz7yu5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fSpEiBzB;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF074606A68A
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF074606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fSpEiBzB
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55410acdb0so100922066b.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551510; x=1797156310; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K22uRGT8ZOZScmBQXiXdwNwe0WYMUKvl8Vvd18ACa6U=;
        b=fSpEiBzB+8txl3yOJ/fzNw4VFH8KZmhnp/o3JeEp3fHMajMnuBQLJPZzttPUG+9xDr
         hHaO0Zb8VcJVRCCCuzVGaUY0+vE9e7WnDaaG/fyBjHqNDjjRY6hbfBXgpWp5euT1n7BH
         74ABEwQeS/IwxBP1sGp/FlZ2EyGKvq7O/qECSRoZFsN0ZLEaxDLEL8nXiLlAJv5//gAq
         JI+1FYInAn9caYC5XWw2UynMP9cukopgnglSrW9MaJ+NPqPFUT9OcjoDXHJ1UosaXXwc
         dGgIHva4fU6qFy0dkfHELSMyIWuf3fLrxWWjUGv2mPGx2pIrfreKYqispZn46ktHiQBw
         jSmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551510; x=1797156310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K22uRGT8ZOZScmBQXiXdwNwe0WYMUKvl8Vvd18ACa6U=;
        b=zf8hGq1MDS3PzJlUwHmrwomvxvDyqEE+RKWGxBKgmCa6R+xSAPlyMn+PYzxUnqgD4v
         5DSlqDlAk+xoDZ/eBazt5nm+zB/du+Zd8heZ0vVSNAGrt2JDk0LcFThRJktaT+WaXqqY
         t1UWQRnseM9LeaIe2kCYlUDb6P2sCnwoluc9lKsyakYNl1DijdyllTS4KV0dzevRcJhl
         opVyZ6U+z4/VlTRfmL5NdaiSRV6Q4xUHdP0gkH8sJeHek5GCpfJiL8ZPe/xQzIAFS/g+
         Ejv1cURpzdLwCdzzMGF7/Lm62m/XZe8FNdb7uFPgNEJtRCOdNByxFmmb6igU2o1zmSmV
         gxfw==
X-Forwarded-Encrypted: i=1; AL+hErF+gqSQPKZ3CcU+k0aWo0Fzo2To73CrBjKP3XYm36stQtVpLOn5d5CWQzFwCpPkQKEoIeyMOJi/gBUFoJg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cC6BnE5M27kQicWo97UhIk1r1LhYWGML14kyKogCVBNr0kEgW
	0JkIctJkOzNHTpIX5F+LXTmNnuTAfI1Setk3vIwuAFJc2mI5o05G2vsQzerUIDTbNw==
X-Gm-Gg: AZFdTZeypjNDyD3bGQNAOYWOY5so+yQLtlV1biBsIdue8VKoMcA/XD3R+WiEC2ylSlh
	pFhu4duiX+cTE5tuXQ0+fPYkMqj04RTVn+4/sNsAkW+9U/m3DsHigKX8tIB2z3HYU5Uh20qUqBF
	kuBSgZY9G5VyWoxe0PlXjWVI+RHGD8ibyWtj72GqH1dQuCPjWELBxeLKO8526ZUSTms8+XNhJUf
	+sHNPm+8BNuPwl0ss89eCo8Bfh7UMrwtPIdsiFdiM1HyAnDzilXOuvpx5CE0LPFeHtYuu/93YBu
	tGjnXplflAM0AXaknG0z4jVclecHrX3AYWjt7H3qmPdlAt1txOdIl3LLXxrjKz6jdCP/kJldeMA
	wvum1nf8EcEhZf4rdntzYxImmwwCAUt5adb0UBerA7kWW5yTufJ358HMBprIyVvVizMvxhNPKzO
	4JItBvhfzjM+tjUFQnCrd3TxCAZzOZ329Pgk+ZRoQekNxktUHCpgaHqwWbke0anCyIFTXjgJqxh
	c5dWLViDsaMBufDi8PFqOC3cUK371cFMxA3ZX04OiGyfLEPJqkwlQAWL2kVngw72noF261/XooQ
	HLMbbgJJu+LsynTFA6lFkeOU+DST8VxtoE5epdaKpPayqGmFGVZeb7kWNDk5XO2D7UBY8JHMfS7
	xbP0quhBBwPuJZIxTMYtG9sQVgjm4F+n7JW+adY5wjf+d9BzSvs1ido2fC72BVVoy326gLy78WU
	MfqhOPWH8IgzO6V5M1ErwEqos813v2ifOP38ErqWtqFSZ6XafjHH4md2GybT8/y8ksvvJtwVufe
	zrBt+Pvkpxk55VPRZvHIaP3jd1iekv0/paZtx1/89MJHwGUX/wxF4VFWBqj59YtWETspvZEoXYT
	zaGhnDrLPjEvT4boVInGV87qfi69KPzTaC5bgJG3uvY=
X-Received: by 2002:a17:907:2da4:b0:c55:5609:405d with SMTP id a640c23a62f3a-c555609421fmr27000666b.40.1796551510191;
        Sun, 06 Dec 2026 02:05:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm329371166b.1.2026.12.06.02.05.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:05:09 -0800 (PST)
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
Subject: [PATCH net v2 3/7] net: dsa: do not take a bridge number past the end of the bitmap
Date: Sun,  6 Dec 2026 11:05:00 +0100
Message-ID: <20261206100504.1409651-4-julius@bairaktaris.de>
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

The bridge numbers in use are bits of dsa_fwd_offloading_bridges, one
unsigned long, and dsa_bridge_num_get() searches it with
find_next_zero_bit() over DSA_MAX_NUM_OFFLOADING_BRIDGES, which is
BITS_PER_LONG. When every bit is taken, find_next_zero_bit() returns
the size of the bitmap, and only "bridge_num > max" stands between that
and set_bit(). mxl862xx sets max_num_bridges to 48
(MXL862XX_MAX_BRIDGES), so on a 32-bit kernel the 32nd offloaded bridge
gets number 32 and set_bit() writes past dsa_fwd_offloading_bridges.

Refuse a number at or past the size of the bitmap; the port is then
bridged in software, as one beyond the switch's limit is.

Fixes: f5e165e72b29 ("net: dsa: track unique bridge numbers across all DSA switch trees")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2 (v1 5/6): unchanged.
 net/dsa/dsa.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/dsa/dsa.c b/net/dsa/dsa.c
index 9c2cb9ed2966..4e697b8926a7 100644
--- a/net/dsa/dsa.c
+++ b/net/dsa/dsa.c
@@ -159,7 +159,8 @@ unsigned int dsa_bridge_num_get(const struct net_device *bridge_dev, int max)
 		bridge_num = find_next_zero_bit(&dsa_fwd_offloading_bridges,
 						DSA_MAX_NUM_OFFLOADING_BRIDGES,
 						1);
-		if (bridge_num > max)
+		if (bridge_num >= DSA_MAX_NUM_OFFLOADING_BRIDGES ||
+		    bridge_num > max)
 			return 0;
 
 		set_bit(bridge_num, &dsa_fwd_offloading_bridges);
-- 
2.53.0

