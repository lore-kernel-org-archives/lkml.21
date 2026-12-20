Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755886;
	b=iDBDzyhOXQp/fPrp2/6xgYdTZp8fnqB7ipdP13L8a3Z+O16C2aoWeYc16OS/FbijAhr5
	 2IfUiJhtJO7nsmcR69TftiFBLWfR3eB6uaj6tOwmquZ+O/Px2ChaYFTefgjqJYPL8f8Vo
	 /6Fb76Q3IYeobxED0eIQjkiXNqmhkEvSormYKk+ZBBN8BQcIg1C73LJ2hszv8pvSOSqwI
	 wd0YmFFNREubF3dohEQZcc9B4Athz4PtlsXJAwOE+mAhPeDnHMVVsWX2+/DENpgrdg2+k
	 g7fIycuhbKyz/AL0kQBk91cy6ehFuJfeJN/4czqf9GgA1xrm7/02Bbjge/7d2RHLuXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
	b=5NKxMxtVDomWf/eyEJsOzzxwOZFrBhtussqCGbI41qT+c7Gkper7fAhYYT8QyOjKt99a
	 RvFHiXUvMlkU85GuK7J1RqOPfaWnUMjpI6qOnkWKT5L94NfA2ObT+16U/yp6QnmNSLY+R
	 0BQafJoUz5dNpaltfVyKKADeXx8uCNSguLr/1+bJKwjmlM7tpFrp8AcDeeoZQmGaq1goN
	 qG4hESaWjEB/eeKajEalx8kaGph1ZoPLj/01LcIjln+XjHENUhUgSmRLk/HCWCJLTIc+f
	 I46RR9c4k/7bfIGhhE9S5J+zyolTlL2Q+KMmuTG+5EOWCV3cqRQy/e8OAbjU+VyZMfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=gHUZM6ms;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A19606A6A0
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18A19606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=gHUZM6ms
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f53ee71e36so19902705ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755885; x=1798360685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
        b=gHUZM6msdnUjcB+Oy85IM/70grCObBrmCG8ecoyNMbAlQuSX9lIf6w+Yi9zUH3IFGz
         OqLYbOGYSiAf8UfM1L6N/I/VjYWj+pRMQJ/Jw6d/LiDIBO+VUtRt/0ASc+YwvmcYQO6C
         YUbqyqen/bL/9aq+1qpkpnW4ySU/SMIMOB0yhurybKCH2ikx8q8FgDzenSwBK/9uE8zg
         8aY0V5uN3KPhGzsAfDCF9RhLnSG83d5hY0StCDjm8Qv4K/xiiMOTE77d0SoI6bkmx3OM
         ieWBF/uxDAkIP3pN3KsPX35Bn99ccMd2BxnlEBLGWNHtdtG3QaO2YtEsFRJngSlIBKEI
         RuCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755885; x=1798360685;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
        b=xG8dhzgG3N1rEo0Bq5OD2jfqnwAI0X9SnM4N04gqKyCetYXWyJZTjaiQMvt1Kie9dC
         FPq5xCEIUayIzavmHPv7jSpWt1MV4vU7VcRvrBvHsHon1DRgj7iYGzpjm8haZWlGAUTj
         KThDWGOtPa7KhT3hsvAo3xjdS+fTxRoAzuBwiBE15eVShJUm/cdJIMvHpuzCIpKzgb3U
         CrhSk05hCaJNducvWZ/U5bgXRsq59DEjlQH46Ft9bJ2QtiDT16kNsHSLPA1kUC3pIiy/
         oORJ0oOa7yFLDd3Gd66yZAbuxB4Zqyz3886skElX7M8ELle3oMgekn2W9eQnbAIe3Ofp
         Bg0w==
X-Forwarded-Encrypted: i=1; AL+hErEvQiEr8IG8FtCsgOvpFO63Yo1yA9KP5FFXW323FNRoMVmTgEAUYEHjF7GZ8IQzbjO6dusyoG7aa/6mNl0=@vger.kernel.org
X-Gm-Message-State: AB4q+uELZSowq4upqk0/e/ChAifCQIsMy2ogqVJZTuVGAkdGOsO6yYGe
	Ih4ZyWpXa6M2DIry/BXdp9Prm0zo5h6sy+xbtFkT+rDwmrwmkz/Ky5yIQz29jSSGTr4=
X-Gm-Gg: AZFdTZdOV+t9EHE2SntWEYTJc++IyyMmRM+rW1ADcxFsjNm/UFB3voNQiJzZZlCdVf2
	SnjzIo1dNgvPjQFv8lxKTCYy+3N5Ax+WE/xsk+kf8RChKxR0+UOl249sWuaaPxMI+xdIHqZRH0c
	GSn2tQCLxYxiyb2S38upJnAZVAF66eGVNGSBecm5Jv1S2P4tryXGIt8a0sriAcHN/1SVp+yyWp5
	GJKNGtM3R6HWa7jPcnOnPE+4CwCcdNLya50aGtsWgYpjyUvpabsEvKJEaLsngXeHW1vgYAHYgAm
	+HE0VPxXdfzCnDgQSM6jTpjoMsQMobCyyesIZAR8X3G82ksgJ50yPrfNxKAqxJzko+DbDPDQXyr
	3owoRwYOAJ/EUmkPx9Bj3jKDz0HuxLYrcb749SJXQz4DnOiNwQHKv+hGzqtWew/1jiAdAUtkKu+
	n2qnXjBE11JutQkLKCeshNkO7nwBbb7pXrREaw2r7prSPfJUDTOD0IXuK1Zjwg2eXHbZbWdnKR5
	8x4tD5O6G8EqGZtJhULKB1lM565cdTfmX+1ETKdi6txBwyevhNVTKWIP6y7Q4I+xGddCzN2i/4i
	1SxL/m6PsdKslOpD8pJEUQ6Il9MWcsSImsYS5jsHKAP8XBfZPbylqSNH0mWJkcmto0UMwOA77Xf
	KA8SAQt60Bqke+eNV87X04MnX1nzekyG80XI=
X-Received: by 2002:a17:903:2986:b0:2f7:1764:8889 with SMTP id d9443c01a7336-2f7176489bamr10219565ad.37.1797755885511;
        Sun, 20 Dec 2026 00:38:05 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:05 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 04/11] net: ftgmac100: Reload nr_frags after TX checksum preparation
Date: Sun, 20 Dec 2026 08:37:55 +0000
Message-ID: <20261220083800.1-5-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ftgmac100_hard_start_xmit() cached skb_shinfo(skb)->nr_frags before
calling ftgmac100_prep_tx_csum(). When TX checksum preparation falls
back to skb_checksum_help() (which linearizes the skb, for example on
IPv6 checksums or non-TCP/UDP IPv4) or pulls header bytes, nr_frags
shrinks or becomes 0.

Using the stale nfrags count then iterates past the valid entries in
skb_shinfo(skb)->frags[], mapping garbage or freed pages and corrupting
TX descriptors or hanging TX DMA.

Read skb_shinfo(skb)->nr_frags after ftgmac100_prep_tx_csum().

Fixes: 05690d633f30 ("ftgmac100: Upgrade to NETIF_F_HW_CSUM")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 8994c06cd8d2e..86aaeb0b46a1e 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -775,17 +775,17 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 		goto drop;
 	}
 
-	/* Do we have a limit on #fragments ? I yet have to get a reply
-	 * from Aspeed. If there's one I haven't hit it.
-	 */
-	nfrags = skb_shinfo(skb)->nr_frags;
-
 	/* Setup HW checksumming */
 	csum_vlan = 0;
 	if (skb->ip_summed == CHECKSUM_PARTIAL &&
 	    !ftgmac100_prep_tx_csum(skb, &csum_vlan))
 		goto drop;
 
+	/* Read fragment count after csum prep, which may linearize
+	 * or pull fragments from the skb.
+	 */
+	nfrags = skb_shinfo(skb)->nr_frags;
+
 	/* Add VLAN tag */
 	if (skb_vlan_tag_present(skb)) {
 		csum_vlan |= FTGMAC100_TXDES1_INS_VLANTAG;
-- 
2.98.0.rc2.307.g244b56dba8-goog

