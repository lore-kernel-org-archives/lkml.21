Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307519;
	b=0sWvvASnW4vzuM9nifBmH+b8/9QD2SZ4AdNaNRO2+/e8Jvjo0Q1eb/Fb0aJedPJBdPpb
	 JA8UXOuNl/YMUgT85BqRpCJDeNt+mLRd6QGutP5rVFLO9uytGGPVttudo+r6bLRHxsIiU
	 Ryg+dMlQbGLxRPenDYKFAbvXXO7+iQU8TAaxGDrGeXItYQJIOHWoyNw1JoWOLydGFes0K
	 AuCxwbicPnBkr4HF9tBUnVP6olCsGkq+asLPmftRRNSaNaEHvt5xgBiVmOEgL0ONW5IZw
	 gN5jCSfgb7JuB1NcZSCf5oKR47Z5/n0QvAKirgTle9KbXiZSwYYVBDCZ3AiBldKzk2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fKk9YqM4COexNOJQfPa3vdzCEwZDojRo97Oyl/RVr8I=;
	b=dHKglMt8iL09pd0029u28oziI/kOMbEvsnAMXCOaxB6Z8OXjfNSYwxKJq37amrRdlWzO
	 cZV3tnNBpev/fGTYhejJTCpcoYa5uUFHnz3QNg15nPbnWmste7MaL35T5BR8mvpePJjOs
	 t/0Ues8l7XFFdhlwVu1FYmHI79nVSqX/YAodh8rJIODVtJqKpCCgupSiyRFz35AEIY65B
	 XpZ3yk1It6MIVg2l/wkcFBE3w2gcUyihq81Lt1TNUiPstmJVkXHl9Mbbn/56u91qa26sy
	 l/VTNZzwF/8gWn2NTJe4Vo+5y0T21/v/pYIRyPLVVLF6mTrkIfnD5l7gn3NiQtwtfGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1Z60ZQC;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D680660A382E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D680660A382E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1Z60ZQC
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38692f62b22so548709eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307518; x=1797912318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fKk9YqM4COexNOJQfPa3vdzCEwZDojRo97Oyl/RVr8I=;
        b=t1Z60ZQCIqCLXDa7e0bU6hEpxhDOyUm3Mac3Bsv1VqjdOduBK6kxTDakvG5T2rSH4P
         c26YPv6VufjsH3J5K30wng00nClb2o0EoOca/e9opxGmHlxKh5i9BZr0wT4jr+DHnfZo
         /FXmiNlv7rj874FOIUT6r2sT+QDM38Nu8Cz4yz/V0zEoQdvJJg0Aa01jVAGOwumbLUvD
         ASopP80jqK5KSlsBv0AyXgCKzUcXxzq8CFrw+Y3fupAulin//XOSvOITDJJ5WkWZgICR
         6i9kmQLtfq/oblGvzYo7o4DDayDLMK+/A+KRA41denVt9R0zD7zFRz88RYTtTG8wxjlK
         56og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307518; x=1797912318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fKk9YqM4COexNOJQfPa3vdzCEwZDojRo97Oyl/RVr8I=;
        b=XAOwGkYHZV8ondNB2NmqbHv8sgtlNuS9aesTnk2ggF4fea6170VNV86PDEbZRf3YiT
         KG3ABRPC0kOGRZoEpjKzxmIsl8yLYeNAZFhI7Q6sEn7AYUmR/aF7c5mc2TigHdm9fuLt
         kvec8qlXL0JyQYVvHCDabhcNpC4PbDXMmJ8fnhJP1tQD6OVJFhqtVKxxptDvENlZUiN7
         6Fp4KdBVJFtD7wYUYf6YwMuB1j/jfZcHjcOmmuWZMooAcavd76lRuc9+hdbOffn6sX79
         41gQzYWO3nhGyobgrA7ETQmkzlN8K4t80CebR7mYr/iDwQogJHjKrxckoiz1q0US6ydK
         4sGg==
X-Forwarded-Encrypted: i=1; AL+hErEZ3moLbj1Nosq5AGdJLO39ZVF0WH027jVji0IkVdJqO+khjeJC8lGh6GfgfAB67U7Kpk23CWGVorpzn1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpA4coxUpxkHnl4O9OM3pTy+Utifn879he6LbDAPQKvNkVxr5Q
	jzGsGbzzWQq5lwMMmxUuYCPei8+rfeNwrm1XcJ2a6qeCQOAw6ESKdMwj
X-Gm-Gg: AZFdTZdNrqvwybyvdP2FCoiMRvE9jGcTwqBYC/Zgv7YZ/56FzuXGWFQV+G+H2lF/cL1
	PLa1iEGKPz9GWIzGEcZD/5NEJvG/U3py7m8eXc1zDIUy+Q7JrrAtP9dlagfziXGpsv4o3arbR9v
	lt3ZtmGGVVScKRbNbnj+zby5puux1zVoFaG+kXkwJFoBZtfC7yMG2qkolxLu/d64fXRuEHJ+i11
	OrXnk02eQRVM3rKJCqwckcYnTRUjwbFb3vO7ewPhx6/WCaT7o6xgbNrI6WjxkgeVt+6XCh2KHAn
	fOOfIUmwKvQfhy5g3rfJnUA01cT4dcFzeqM7o74fI9ks564ZLZdPIAMPAg/UQFvp+TQ23m31wJc
	McQALxDWefG+drI7dFIsTae1gF1jX+yQWB2z7Cz1JoCPv25SsoOxyWjtoZGTGsV06/+FidrlSli
	p+kiZEwpCU6BaVN+72sh/zzECWHFifv4aUpIM+28OlRok2wveWb4hWfbMUo91fzETIcSsgqfkCB
	70x2DsUFTUxdMKoPPn0br0cSFunfF8dkAHhp0zi7TYXyAyhrugfALwQ+abzNhOw2pD80ePIGh4N
	5tbgy3Fpg4T/zp1MjIUbk67s7ZDE0w==
X-Received: by 2002:a05:7300:f68d:b0:386:b089:3520 with SMTP id 5a478bee46e88-38a40ac2db5mr1149680eec.19.1797307517993;
        Mon, 14 Dec 2026 20:05:17 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm1823932eec.1.2026.12.14.20.05.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:16 -0800 (PST)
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
Subject: [PATCH net v7 10/10] net: au1000: reject frames larger than the TX bounce buffer
Date: Mon, 14 Dec 2026 20:04:55 -0800
Message-ID: <20261215040455.33732-11-f.fainelli@gmail.com>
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

au1000_tx() copies skb->len bytes into a MAX_BUF_SIZE coherent buffer
without checking the length. The copy can corrupt neighboring DMA
buffers or run beyond the coherent allocation.

AF_PACKET with PACKET_VNET_HDR can deliver oversized frames through
both plain sendmsg() and PACKET_TX_RING. In packet_snd(), a nonzero
virtio GSO type bypasses the MTU checks, even when the supplied gso_size
is large enough that virtio_net_hdr_to_skb() leaves the skb non-GSO.
Genuine GSO packets can also reach the driver as oversized frames:
au1000 has no TSO, and software segmentation using a user-supplied
gso_size can produce segments larger than MAX_BUF_SIZE.

Drop oversized packets before touching the ring or copying any data,
and account them in tx_dropped. Use an IRQ-safe skb free for netpoll.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 7aaf2b7f6189..9862d5b085dd 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -1100,6 +1100,12 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
 	int i;
 	unsigned long flags;
 
+	if (unlikely(skb->len > MAX_BUF_SIZE)) {
+		dev->stats.tx_dropped++;
+		dev_kfree_skb_any(skb);
+		return NETDEV_TX_OK;
+	}
+
 	netif_dbg(aup, tx_queued, dev, "tx: aup %x len=%d, data=%p, head %d\n",
 				(unsigned)aup, skb->len,
 				skb->data, aup->tx_head);
-- 
2.53.0

