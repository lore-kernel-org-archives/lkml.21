Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072923;
	b=Utt+r6njQCxxSCfNDYgyrCrNbZxbkng3HM67TEAmVsoNYn/6+dIS8jWRvEWyIhdCb3uo
	 ul7EQhNUMDMp1c12t+oKn1Yhn14q5rC3JD87w7B3LOml/rhtp0Ok8pcRV4anfbK4QrgJP
	 fdPZ6S/NlqtICFLes6GX9V6JIWc9cjcn+Q0GZ0YrFuu8SesSCe6QNo5v0/Wcqip7K7j4T
	 TeTzEBp0cPUENGDNcvnOsg//blClmfX62J0YEE90E3EkjuklIwa0giOOSAOtccMzgPydM
	 XWPGD+S4d8pQEe5cGR7XWPVRUnVM2EC0zuUvnSscbxeaA8t2eK+UcbrJKcCj+DrSB9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072923;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=VrfY5kcy824P+TueuJ/BSkWm9ShNHISgfZuYcwvsIqI=;
	b=CiEZ9JCW/BXrkQRRD3ykb+rJCFciUNa3FwZJhii1Vjk85uHqz9toeuF6uNlQ/6fkReUO
	 eyg6U1Zw1Ty323Zp0OsUfz3QpQ725CeiE/U+Ho2TwBf+0EEzV/M77Oylu4zLvXKYdfkqc
	 GVSnsXuC7lVAg4SEQPE2gCyZqlbM/e09b0vEJ2NInZsUecAzelsquVhTyAj2WftnAykxP
	 BbqoKO0x0DxAuehtOsIVWJQAfYukcHkEpZeC07XGbxgfcNx3gym0jQFBCFDtdHaauHBJD
	 elFE3YpKRTpiXSFxAfEcKBCuIrSjveJCUS4N7O0FfUlYMg5V77nGMe1k4FSzo7NtfJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PE1GzehY;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357F8606A334;
	Sat, 12 Dec 2026 10:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357F8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PE1GzehY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Vr
	fY5kcy824P+TueuJ/BSkWm9ShNHISgfZuYcwvsIqI=; b=PE1GzehYWra3EOQixy
	dH895ujYjpOl/UnNwvmoMmsK86THMQYtTcY6x63nkRzvY3zuMD0lpG+sCfOTx/tu
	NFfKewkMqC3g6Bu3qY3Cx+hT3KW/+83ZDo/msq5Z37GkEfEZIDfHfUP6/q+PbD64
	o0BXOu/Fu+w0NIL4hio+mBrus=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDXPyPrJx1rYtHBNw--.61394S2;
	Sat, 12 Dec 2026 18:54:36 +0800 (CST)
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
Subject: [PATCH net] net: phy: microchip_rds_ptp: remove matched rx_ts entry under rx_ts_lock
Date: Sat, 12 Dec 2026 18:54:33 +0800
Message-ID: <20261212105433.82915-1-junlin_0118@163.com>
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
X-CM-TRANSID:_____wDXPyPrJx1rYtHBNw--.61394S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww1ktr1rKrW8AF4kKF4xXrb_yoW8AFyDpF
	W5Ary2yr1kXr1kZan7C3W0gwn8Zw12qF1agFWjk3sIkr15JF1DX3Wvyay0v398GrZ5J3Zr
	Xr4qvFn3Zan5uF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jJqXdUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC3AwnumsdJ+wY6QAA3B

mchp_rds_ptp_match_rx_skb() finds a matching entry in clock->rx_ts_list
under clock->rx_ts_lock, releases the lock, and only then calls
list_del() and kfree() on rx_ts_var. Concurrent callers of
mchp_rds_ptp_match_rx_skb(), mchp_rds_ptp_match_rx_ts(), or
mchp_rds_ptp_hwtstamp_set() can corrupt rx_ts_list or double-free the
same entry.

Call list_del() while still holding clock->rx_ts_lock and move
netif_rx() outside the spinlock, matching lan8814_match_rx_skb() in
micrel.c.

LLM assistance was used for code review.
Runtime testing was not performed due to lack of the required hardware.

Fixes: fa51199c5f34 ("net: phy: microchip_rds_ptp : Add rds ptp library for Microchip phys")
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/net/phy/microchip_rds_ptp.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/net/phy/microchip_rds_ptp.c b/drivers/net/phy/microchip_rds_ptp.c
index e1bd879c4..44c742f9a 100644
--- a/drivers/net/phy/microchip_rds_ptp.c
+++ b/drivers/net/phy/microchip_rds_ptp.c
@@ -435,8 +435,7 @@ static void mchp_rds_ptp_match_rx_skb(struct mchp_rds_ptp_clock *clock,
 
 		shhwtstamps = skb_hwtstamps(skb);
 		shhwtstamps->hwtstamp = ktime_set(rx_ts->seconds, rx_ts->nsec);
-		netif_rx(skb);
-
+		list_del(&rx_ts->list);
 		rx_ts_var = rx_ts;
 
 		break;
@@ -444,7 +443,7 @@ static void mchp_rds_ptp_match_rx_skb(struct mchp_rds_ptp_clock *clock,
 	spin_unlock_irqrestore(&clock->rx_ts_lock, flags);
 
 	if (rx_ts_var) {
-		list_del(&rx_ts_var->list);
+		netif_rx(skb);
 		kfree(rx_ts_var);
 	} else {
 		skb_queue_tail(&clock->rx_queue, skb);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

