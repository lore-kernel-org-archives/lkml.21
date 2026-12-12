Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048150;
	b=H5aK5YmHBSPn37czII8ADRVYN6Ke4W2G2mhv1KMTy6tOge6mXKaU9+KU5LN8N+GLWN/s
	 nfiVa4fPSfJIY+hdp+OKrHyJzgqs9C/8t2PreajHb2LKHJ4Q3LZmV0yq4Tsto2zvSPY3Z
	 kcVVBtlRP1mh+RXaFg5gdYL8b1LKIK3i5+Yn6YRJQo4+/ZVAD6NjVHURifna1ZI+143/y
	 t+G6+qdgvmDxj0bsrhsCct7vAj4bB2KuDO2oFZi5K79/Oaxu5XPfl99yhaeVSCNjyh/mc
	 8B5rwx8yaNrhc4rCkv1kco2E+dVGnwqu6ufuROrkMcxThuCybnJcLAZOOtbrcHRMwOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048150;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=g/TmvvoTmTKsLALJ66wxMlC7+cPBiB5XFM0LtpbJuWI=;
	b=xNtg1OxW9u+0TXzOpPBpTpcYhzEN2vg89iTlcgFvQMJH1JYuwZDIckLcST/3nDSSo8Q7
	 tlp0u+bQi46wBHeP+KEHSEyL6uxalbPUOi4yF3QUPK2cHCIIY37Rzz3hAlTCDqKjAeEee
	 HWiWP/Mfa9YmvLqCg9ZY09Vv/rQeVabQFK/O7DpHrdtfNDz1MKT+kpJXf3JhnSH9dqTgp
	 kh1FoUKQfbAbAu8/HfeNuMPR82G22gk9ZtfzKYH6HUIyLbh3tD5gu+zuEwMLoI2/MAw16
	 tPBi+XtlHlnh11BCbdgQicSGNDRMsTlsBkWaP9UGAGDdYbmz/CAZd3UCLxkemsqGj2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=A+9fw7+7;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B700606A330;
	Sat, 12 Dec 2026 04:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B700606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=A+9fw7+7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=g/
	TmvvoTmTKsLALJ66wxMlC7+cPBiB5XFM0LtpbJuWI=; b=A+9fw7+7zU04++3ww1
	FqRC6eAfPlh/jez06tl0I5WWOzq9cSBU1aY4jDQuS4SDkJs0xzEVP+Mv7oJjZUcT
	xNmvP2i9YB6st/u1n9PgvE+CgTiwu4X0GHdAxuoSP1mzhk8uC+z1Ynp3HxkdRB6x
	OO0Fc8NvrTKBdGYHODUsVCxCQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgD3KHM0xxxrfaSjKA--.20236S2;
	Sat, 12 Dec 2026 12:01:56 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Jose Abreu <Jose.Abreu@synopsys.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: dwc-xlgmac: clear skb after freeing on RX error path
Date: Sat, 12 Dec 2026 12:01:56 +0800
Message-ID: <20261212040156.44321-1-zihengw03@163.com>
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
X-CM-TRANSID:PCgvCgD3KHM0xxxrfaSjKA--.20236S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFW5Xr15JryxJFyDur1ftFb_yoW8Zw1xpF
	WUG3yDurn5Jr4avFZ5ZF1ruFyUAan3JrWrCry7Gw43Z3W3Gw1jvFsIqa4YyFWUCFWruasx
	tr45Zw1kuF98ZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jKrW7UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RTgMWscxzTCmwAA31

In xlgmac_rx_poll(), when error or pkt_info->errors is set, the driver
frees skb with dev_kfree_skb(skb) and jumps to next_packet without
clearing skb.

If the same descriptor also has CONTEXT_NEXT set (CDA=1) and the NAPI
budget is exhausted on that iteration, the post-loop check
"if (received && (incomplete || context_next))" saves the freed skb
pointer into desc_data->state.skb of the next ring slot.  On the next
xlgmac_rx_poll() call, that dangling skb pointer is restored and freed a
second time (confirmed in QEMU with KASAN: slab-use-after-free in
consume_skb() called from xlgmac_rx_poll()).

Clear skb to NULL after dev_kfree_skb(skb) on the error path and check
skb before saving RX state across poll boundaries.

Found by LLM-assisted static analysis and verified in QEMU with KASAN.

Fixes: 65e0ace2c5cd ("net: dwc-xlgmac: Initial driver for DesignWare Enterprise Ethernet")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/net/ethernet/synopsys/dwc-xlgmac-net.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/synopsys/dwc-xlgmac-net.c b/drivers/net/ethernet/synopsys/dwc-xlgmac-net.c
index 37101dc50..68c1f4a7b 100644
--- a/drivers/net/ethernet/synopsys/dwc-xlgmac-net.c
+++ b/drivers/net/ethernet/synopsys/dwc-xlgmac-net.c
@@ -1180,6 +1180,7 @@ static int xlgmac_rx_poll(struct xlgmac_channel *channel, int budget)
 				netif_err(pdata, rx_err, netdev,
 					  "error in received packet\n");
 			dev_kfree_skb(skb);
+			skb = NULL;
 			goto next_packet;
 		}
 
@@ -1264,7 +1265,7 @@ static int xlgmac_rx_poll(struct xlgmac_channel *channel, int budget)
 	}
 
 	/* Check if we need to save state before leaving */
-	if (received && (incomplete || context_next)) {
+	if (received && skb && (incomplete || context_next)) {
 		desc_data = XLGMAC_GET_DESC_DATA(ring, ring->cur);
 		desc_data->state_saved = 1;
 		desc_data->state.skb = skb;

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

