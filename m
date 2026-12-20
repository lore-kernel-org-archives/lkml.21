Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754416;
	b=umZxK7meBwaJFYaTYV/N3lWHZ0gQEgNt/NpByo3/4uIv7IybL2vUVspk7ZcNYyuOS+YG
	 /KfMJsYDffmoClTPScW+IJSFEJTp8YoymwieR5hEeOFDmLSq8KGHJI6kyA6nnRDqCMors
	 S7+gVF03OzGl5zj7pn2R1nb9YBtZOvmrzJjGCM93+JdZGqQIoMGhFR8JvWzXspHpRJkSh
	 kL1YSKBesvwqPpCtafRTCTtJrcC7uuwSKU53ZIYwTSNHHTBgHL/QaiyBXKnWOu0Jkhe5e
	 /lwho2Wc8zUvx+qJUioshD7+cZjDB3l8eZ30bdQ+kYRF2RubL6Q2hCsmUv9dflc3+HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754416;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=v7Yv7OWxE5FaAZdeiwWKqKEb4CjGr6up2/if+SFslgU=;
	b=SFgnwy5lemPhDWH+HoWkjrI+e3LKsbTjR96qlsi9T7vScPdgBBwbJcQcmgGLa/jARETb
	 kp+QYl956vrWYa/JcjksesvD0nP25apsIqK5xSPHC2vI3D5moOsHi2eI1lgXls3CV7O4h
	 JuaJEql4ufii3FzPSFM5fwqrKRt5tM4Oj7Z5nZ8mcmCag8xaqzIsYaFnhiIqe3FA+Da5k
	 OluUdJpbs0zVVWGL8lpLwG5IMKSL6mEBuhgF7j2iN7p5cnat0vtyP0pP+6119Y0d5b7WS
	 OFk1UUJGusDKA6si4qP2ADNO4qcLMRA5Ah02jk+1yEhn7FDhok+EQnzoY82fWmmadlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=l3LmyxiU;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8D5606A31A;
	Sun, 20 Dec 2026 08:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF8D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=l3LmyxiU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=v7
	Yv7OWxE5FaAZdeiwWKqKEb4CjGr6up2/if+SFslgU=; b=l3LmyxiUK9K1abCKCn
	ASvEWohw9PCJe+rYqdvLtj2tICifPMTv0whwXrOBX/pLYtcXyxbh7rxpYi8FVmnr
	Cynb1GVOmvjJR5s2xLnCzIAyi6TmgW+9/Jl8RRo6vpv6gkCrN6Na6cHjPkJAhKsy
	JGp6ZunGSIIjxHRfkqdfLgimA=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD318rojSdrC0YWQA--.23048S2;
	Sun, 20 Dec 2026 16:12:25 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] net: phy: micrel: protect rx_ts_list cleanup with rx_ts_lock
Date: Sun, 20 Dec 2026 16:12:21 +0800
Message-ID: <20261220081221.21385-1-junlin_0118@163.com>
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
X-CM-TRANSID:_____wD318rojSdrC0YWQA--.23048S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7try3GFW3XF1UZw13ZF1DWrg_yoW8uFyfpF
	WrZry2yr1vvrs2vw4DCF1xJFyYvw1rWr9rua4j9w4fAr45CFyUZr1SyrW2vFyDWFykWrsx
	W3yqqF48Jrs5Z3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jXBM_UUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC9wtC1Wsnjeu34gAA3U

lan8814_hwtstamp_set() traverses and frees entries from
ptp_priv->rx_ts_list without holding ptp_priv->rx_ts_lock, whereas
lan8814_match_rx_skb() and lan8814_match_rx_ts() access the list under
that lock. Concurrent RX timestamp matching or insertion can corrupt the
list or cause a double-free.

Hold ptp_priv->rx_ts_lock across the list cleanup loop in
lan8814_hwtstamp_set().

Fixes: ece19502834d ("net: phy: micrel: 1588 support for LAN8814 phy")
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
Found by LLM-assisted code review. Compile-tested on x86_64 (W=1);
runtime testing was not performed due to lack of the required hardware.

v1 -> v2:
- Reorder local variable declarations in lan8814_hwtstamp_set() into
  reverse Christmas tree order (reported by Jakub Kicinski).
- Move discovery and testing status notes below the --- line.

v1: https://lore.kernel.org/r/20261212105440.82930-1-junlin_0118@163.com
 drivers/net/phy/micrel.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/phy/micrel.c b/drivers/net/phy/micrel.c
index ac3a12d0e..26af2e72a 100644
--- a/drivers/net/phy/micrel.c
+++ b/drivers/net/phy/micrel.c
@@ -3306,6 +3306,7 @@ static int lan8814_hwtstamp_set(struct mii_timestamper *mii_ts,
 			  container_of(mii_ts, struct kszphy_ptp_priv, mii_ts);
 	struct lan8814_ptp_rx_ts *rx_ts, *tmp;
 	int txcfg = 0, rxcfg = 0;
+	unsigned long flags;
 	int pkt_ts_enable;
 
 	switch (config->rx_filter) {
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

