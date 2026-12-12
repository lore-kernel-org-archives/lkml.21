Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072923;
	b=nUhtSJQdzc27fmjn7i33Og23D9py38jX3sibuBgx9v6hBvF+Uxa3XRoR9DA+C49rFQDA
	 fIRcw09jXdA4eIkT79ubNZZJ8AzkCU0IP59NihrJBtdH9IoiGlYnYzEFVe52ShbU7ciCK
	 uBNipHiRNdrBwS1rdDQJzSuLMOg5VF7OmQDl4a0+UZZK0so5rYwR3R14DWcnlbjbXpT5x
	 Ad74WocTi/SPdl0pnOaF0e2a7ut0YI68Nz1bFzA/n9UwpP892Aezzq35iOcFlXb6/X4Pa
	 1Y5dlRBhd2iRhMLsHZPdnuZK5fPIg2CP9E8cg3odHhkYIkGZEy37TVeZ4CsJ8Y2qMNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072923;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bB5V3ByBeUozH3bwc+fFJOgOhLHLX3sX5d7o2iap6jY=;
	b=auTBpv47GaKmCUBboNKz6QTZ/M3g3cXF/4tsnn9muR0mh87Jp07XeQ3a46vZejlPsI0L
	 CVNvpfxf/jnvDUzKjFgSAEirc81nVt7KAFttDCY481aJ/s6F2UtGYG22G0ofEYgHnbZ1U
	 f0rbyslJuWMbC6K+GBRMSMDl4DSZ1CNvM3t4ymxwsrk/HviDco1yhJRO+sVu6RphvjyVM
	 9yZS+nl0+qaXLPrACC+XMIuwlVYDkeuA1EMxdV8TpzX/6LT0mJsOze1Ko/amzbv0Bu3fI
	 0q89BNW9Din79ttjWKviEnuiuJs/xzU2tnfZJtul7zRlzUPxmRlddea3Ar4G3HZGXTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="AP/4yTkz";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B49606A327;
	Sat, 12 Dec 2026 10:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9B49606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AP/4yTkz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=bB
	5V3ByBeUozH3bwc+fFJOgOhLHLX3sX5d7o2iap6jY=; b=AP/4yTkzbPtbeWzZdc
	IWHTxC+IE0KGWzxvSCoJKInIcGemlZ25MzaCif/Bo9VGmsnjWpsYU5IsNvC1Z0jb
	4FW8j9dlQYyUstTW3OhSzNzDA6JKzABIiW9d3PASeyeBeuxogUkMpwVDeDXMMpdt
	MdoqA1iNQm11XI82o6padowEg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDXdiXwJx1rj9QWLg--.15065S2;
	Sat, 12 Dec 2026 18:54:41 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: phy: micrel: protect rx_ts_list cleanup with rx_ts_lock
Date: Sat, 12 Dec 2026 18:54:40 +0800
Message-ID: <20261212105440.82930-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PigvCgDXdiXwJx1rj9QWLg--.15065S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7try3GFW3XF1UZr4xZF13urg_yoW8Cr1fpF
	WrAry2yr1vvrs2vw4DCF18GFyYvw1fWrykuasF9w4fZry3GFy7Wr1fAry2vr98WFWkXFsx
	WayqqF18JFs5uwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jJ5rxUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC2xEou2sdJ-HfpwAA3B

lan8814_hwtstamp_set() traverses and frees entries from
ptp_priv->rx_ts_list without holding ptp_priv->rx_ts_lock, whereas
lan8814_match_rx_skb() and lan8814_match_rx_ts() access the list under
that lock. Concurrent RX timestamp matching or insertion can corrupt the
list or cause a double-free.

Hold ptp_priv->rx_ts_lock across the list cleanup loop in
lan8814_hwtstamp_set().

LLM assistance was used for code review.
Runtime testing was not performed due to lack of the required hardware.

Fixes: ece19502834d ("net: phy: micrel: 1588 support for LAN8814 phy")
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/net/phy/micrel.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/phy/micrel.c b/drivers/net/phy/micrel.c
index ac3a12d0e..466006d81 100644
--- a/drivers/net/phy/micrel.c
+++ b/drivers/net/phy/micrel.c
@@ -3305,6 +3305,7 @@ static int lan8814_hwtstamp_set(struct mii_timestamper *mii_ts,
 	struct kszphy_ptp_priv *ptp_priv =
 			  container_of(mii_ts, struct kszphy_ptp_priv, mii_ts);
 	struct lan8814_ptp_rx_ts *rx_ts, *tmp;
+	unsigned long flags;
 	int txcfg = 0, rxcfg = 0;
 	int pkt_ts_enable;
 
@@ -3384,10 +3385,12 @@ static int lan8814_hwtstamp_set(struct mii_timestamper *mii_ts,
 		lan8814_config_ts_intr(ptp_priv->phydev, false);
 
 	/* In case of multiple starts and stops, these needs to be cleared */
+	spin_lock_irqsave(&ptp_priv->rx_ts_lock, flags);
 	list_for_each_entry_safe(rx_ts, tmp, &ptp_priv->rx_ts_list, list) {
 		list_del(&rx_ts->list);
 		kfree(rx_ts);
 	}
+	spin_unlock_irqrestore(&ptp_priv->rx_ts_lock, flags);
 	skb_queue_purge(&ptp_priv->rx_queue);
 	skb_queue_purge(&ptp_priv->tx_queue);
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

