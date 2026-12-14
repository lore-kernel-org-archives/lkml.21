Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255030;
	b=xGV4JxTVACorJ7BGj78HhDx6vVSLnZxr4jyIpN8+JnbVHFpBFUr+kvviCakszIXVrbth
	 Ll3jjmKmOjNYIAVL3OnvIIExukN7OS8duY9MYff+NeyqJ/Su1Sapas0n5DXPnZdQpGK5H
	 K0BKnb4QwynNpX2EVTdeWovwTGaO9OhUZkGmxg7GmSbcLb9JGlnOUNxRzpehWU6upSD6+
	 WUNwyoZ9HBVdgMsBKdx662h0z8gwaoqc2TrSDmrBWX105BtmJ/XOea2jPISGqFGJdKyc7
	 /ox3F/FKt3b2GaQ2rTBmTCcyvW89I7CxNklpJW8pKtGvWaMi0vgW4O17nchBnZyxX8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255030;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=06jDqy8rxPXeMPl+LJ2Ky5ws5VDNPTpjSFJ7DsqJGfY=;
	b=UxYlVdqhhIyHLcjirVLDEW0NyM/mbIJtOaHpoB3MXga8g0jSGWOi5Glxcnip28pqDlig
	 HhTgQ0y0mlPG7y8bJGGamffK+PTLflZologxm2crpYfII29uKg0tUGmxaztN/CjIWj5Ut
	 O+H09Dg5ocN3KOpkbH9KviqjJGg2OQ3p16AN6cqfacMwVxTDXQX0nH7IZiIUg8Ru2O91+
	 lAh1I+x2chC5jByIn9IKyZ6OZe6JjSfShQw8IwX5htYch4yp1okK5qaSn74uUqHNriaXU
	 nQ6UlCqOCcrAo1rqaH2xy0GU7x6MGBbWC72SXEK3EzS2TKTqixUM4KtEa2H913u266A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pKq9RqBs;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6AF606A31D;
	Mon, 14 Dec 2026 13:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD6AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pKq9RqBs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=06
	jDqy8rxPXeMPl+LJ2Ky5ws5VDNPTpjSFJ7DsqJGfY=; b=pKq9RqBsCYqOzvdrgG
	wBuyyekrhcWlg+j+Y6EYQMBLNCj5uqpgDidYDvCdQzkMU1HLpy8wvWcytxw5AVPy
	8/6L5gjNISXpJZaoxzOJMKR6tSb/uBf820jxTXPxMMa0A2JCCg2LdVQJCtlU6bzY
	GgiQrndjLO5BJCk54uuSXhxCE=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgA3En9R7x9r1IlCLw--.58878S2;
	Mon, 14 Dec 2026 21:29:54 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Jose Abreu <Jose.Abreu@synopsys.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] net: dwc-xlgmac: clear skb after freeing on RX error path
Date: Mon, 14 Dec 2026 21:29:53 +0800
Message-ID: <20261214132953.228176-1-zihengw03@163.com>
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
X-CM-TRANSID:PygvCgA3En9R7x9r1IlCLw--.58878S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFW5Xr15JryxJFyDur1ftFb_yoW8ZrWkpF
	4DX3yDCrn3JrW8Zas7u3WrXFyUJan5JrW5Wry7Gw13XF15CFyjgrsFgFyY9F4jyrWru3W3
	tr45uwn5WFn0vFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jMXdbUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RKyA2sf71ItywAA3h

In xlgmac_rx_poll(), when error or pkt_info->errors is set, the driver
frees skb with dev_kfree_skb(skb) and jumps to next_packet without
clearing skb.

If the same descriptor also has CONTEXT_NEXT set (CDA=1) and the NAPI
budget is exhausted on that iteration, the post-loop check
"if (received && (incomplete || context_next))" saves the freed skb
pointer into desc_data->state.skb of the next ring slot.  On the next
xlgmac_rx_poll() call, that dangling skb pointer is restored and freed a
second time.

Clear skb to NULL after dev_kfree_skb(skb) on the error path so any
saved state across poll boundaries holds NULL while still preserving
state.error and state.len for draining multi-descriptor frames.

Found by LLM-assisted static analysis. v1 was reproduced with KASAN in
QEMU; v2 drops the extra state-save guard (v2 compile-tested with clang on
x86_64; runtime verification pending).

Fixes: 65e0ace2c5cd ("net: dwc-xlgmac: Initial driver for DesignWare Enterprise Ethernet")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- Drop the extra "skb &&" check in the post-loop state-save condition so
  multi-descriptor frames with skb == NULL and error == 1 still save
  their drain state across poll boundaries (caught by Sashiko AI review).

v1: https://lore.kernel.org/r/20261212040156.44321-1-zihengw03@163.com
 drivers/net/ethernet/synopsys/dwc-xlgmac-net.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/synopsys/dwc-xlgmac-net.c b/drivers/net/ethernet/synopsys/dwc-xlgmac-net.c
index 37101dc50d04..1ac66ae89e8b 100644
--- a/drivers/net/ethernet/synopsys/dwc-xlgmac-net.c
+++ b/drivers/net/ethernet/synopsys/dwc-xlgmac-net.c
@@ -1180,6 +1180,7 @@ read_again:
 				netif_err(pdata, rx_err, netdev,
 					  "error in received packet\n");
 			dev_kfree_skb(skb);
+			skb = NULL;
 			goto next_packet;
 		}
 

base-commit: 45bacdddb52a72fa32f4e46eb00b5f4219c46d97

