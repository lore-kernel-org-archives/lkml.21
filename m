Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663713;
	b=waKJ2aq6eTpmlK1t8cUbLMdtF0f+Od/hteXFPX8HhmaidprXdNLXgKEOCUcPS8H6ryXC
	 /MB1mlMNiuDGjQXYq4duNab++LBwDprYkdCIadCk3A5S2lL0XaOGC6ehMaE6/KcFMTbYy
	 7rkv7Phgg1iLtbE3b4m47zXcpk1HdvLyxkkiRtFzXOiBt0ReQJUvzWxyMaBbkiyNynPGQ
	 vA949wR2HRXdd82MVEdE2dNWp3fRB17+zKXUryWaKZ/d+osFydkIHwi2t0PsMDB4cHnlC
	 Cmb5dJJ3tixhT/Ri1PPWbJ5dfFj6QKzoBaFenuUYwvaNa6duZGhT1StW69qrz578mtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
	b=qOUHv31KrAn7QayZWozsTw93HRMe1wPl1qk4vXMbmTdS2zRAYbMHgAFi7I16zgJF6WzP
	 eoUPlknLd9pVVT7/av/kcKmPSE3Fe87GQHKrVmv8w3e4gM73bj0cibxeuJZVBraimEYCo
	 UD+xsfXptYStBZfMgzU0Ji/c0439+eZLL2WGr6KUjHV0bk6m8Xt8GR7v6ubJcaRO+LYPW
	 mybFaF1YzMPXdy5TBNpG4VuixW+jIz3V59zHg3RISYFxSw4SjQNBlSWb01Dal+Sl0C4Ci
	 uyWSKcWy5oOaPgx9mxVaJxXRm/Cc+rcX8x4lFoT+xdv5x3dRALuKVMgIAMZEz+c0ypw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=jMVShZZa;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6EC606A692
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B6EC606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=jMVShZZa
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f52b18e6d0so13157175ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663713; x=1798268513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
        b=jMVShZZaicwhd2qFF8fC5DzF7vZ2/OQ6PDlie/cyEjUzuDwlkw83Ae0sN79hZVnPm3
         Bd4qjshjnR0XEgX+jcFQfEwI2kbJU432AJtOp85RJ+Fwb2WW+sj2wTlzu2BTm90koD6Y
         d3D3fqbrT/mAJVwpkNf6dF3Q0JGw1TVekFzAj8AyR9tXsiXkCgRqyOUYMru6apNAc95U
         bQOd6341/lef7WvvmfVh396++pTsXz2y8Mw4f+nX7B1t1OprXX8iGjlJXcHlfT9B53zs
         Sjk77LuguyZVVsGKhd+o1HiWpy+onojdh3kyJREDa4GITKq7TL7hko5t+JtsrXPsWy9F
         leJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663713; x=1798268513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
        b=exTYEU4j9IYbbF42RS/hhX99VVm7TSy3iUh01x/wsJlltNklJzNUt9HO2AJAIjKZUO
         hicqlg+IuzhWabP++YU2/CE7fZywxjYDVY0x4fz2eNap/rhoF4Welb7hbm3cA3haGbJc
         S4uaEMPruOHPGamZ6Jncmwz2aGxRfl5XwORYceN1nydQTQ9od79SLHv080ZnMZZfP+9C
         8nbXvjpv3UWAQkphz8vRRrIgCYV5PbwIso7imQKf8zpHTH/y81VNZ8B4KfPDq4aolRsH
         wywwGIlLt9yedVR3zv1Lo8BBPZdlWcEi49hHaaqr9HlpzIuCfmZt3wpbvpm3cgc6UCl8
         g7jg==
X-Forwarded-Encrypted: i=1; AL+hErEfCMmUwKdIT/sGhl99MWD6IL0iAl2YeJ6xSDPYB4CpxaR7hD9K/QTsE/qdYWBU9RgCiG5IkE3Wxqjwc5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGIF6tKV9dlMwTWmJthdyt+35C1rpm2C9E/vik5z/CG5cRGO+e
	VTyPO/+CI93/6URyerdwa0oBIFpEzjuwN1nBRjpKQ5HXcEy5pvHLcGog1FcKIhjnpd4=
X-Gm-Gg: AZFdTZck1ZqasueXIZSZ8gavZedlp/6HEJcLxMGbJf0eW07fv/fNrWzCz4D69dWoIpF
	voJ280onVufi9JX6BXHvjJgH13k/sk2LKS6vSees7jqHLYaTv3MHS9vWjnnN+UZdbeQd2QRhXYH
	iDlk/bfOt2bVmDOve319LZKgRoZyatsYyxVtOUQPIu45X4c9kQKzcIfoRNJkbnSarYOctFPvjEK
	KT/t8QlAe4GjVobnWcLzYju5YhUJ0qYo+6Pr4atOU1w9wd9iYKKKsYRf6jNsSzmfZ52co+EoR7t
	6araXcySQvXqEJ+ZYHPbOYDWwzzunMLseUJ1ScpDiKFII2tkxEPdDKDv7bk8FjoQ0fjQu9UI262
	dxZPhKVKe70dHb+QlkHYXlVjQRLG3RY8LaIsOK3/Vtk1FKNY+1+YFRhsFrdWy7u+U4D9B2wwyVf
	0m8TbMMoi3nFZU9jWaWqAa7yLUppYhdlFkmcVTvZgtBlj0MbfGL5iahRiQypuEPe3L0WtG45K5I
	k2CT1MaEoc6YH850D7MHdvYCGc8sSPupKDyds/29kUjqj6A7eiZWem7HW0k6ouLnAZh1hzNY5ua
	lo+VOAuQiBFRzXpMtdMv77uOE1jcVbYacpOSZ1czTMeFU/sjRxwS1dGyAvku3LnvZ2wnq3c5Mzz
	om7FWfBR8+3bn+MI+ZuNzg9KH35EeQ+IKHrzA
X-Received: by 2002:a17:903:26c5:b0:2f5:2d2f:dc06 with SMTP id d9443c01a7336-2f58cccd104mr7171855ad.42.1797663712508;
        Fri, 18 Dec 2026 23:01:52 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:51 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 04/13] net: ftgmac100: Reload nr_frags after TX checksum preparation
Date: Sat, 19 Dec 2026 07:01:38 +0000
Message-ID: <20261219070147.2228631-5-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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

