Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255011;
	b=dJCIQNOx4ljglfqQmEnxheYr6Lh4H+PBw8lK63XzPRO2hk5DSaP3kqqlr1kouaZCCVxM
	 mwV9+8JbtJXuOzRPL8Ab2ny3zgyKNbl5Dkl4Q6QKfXIqBwk3TQOTdufUOaNQSlJUt3XYZ
	 gDhrgxHocp1H193BlwLzBp9azk44oD3hXvN7a3xPIAs/cRSSzMBRSj4HEEDm8SEYzegBC
	 Xk8a601O5ZyLjYHHmhI5gJw9PsS2DRihg9NTZJ1vm7wjjARL9FRABkaFAA3WAinqbylyi
	 tLYfHmvBax24l1HpPbIvfLnTjaeXeMcal+Tg7CD/PhqFFoziExH1u2YEwvzeDlL2+zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255011;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=urXJZ1Murglo4WyLs/0zPcMdgKl4Ku889QRmmArWG5s=;
	b=U4l89A9w2bcbvgZN6PUHnI1PMPsSdh8GBosQUu2ZV1Nq+9b118nVATKtiwMu/MYxYFeG
	 /HZpcy3h4cerVpLMYNFnPRewcIUT/xhp4WP/64Ne6HMbj30pw48/+ivF/gpYocNFm+fOm
	 t0TJ8+7fuaHB6c+2mIRX1Mbrg76DesE9LfNiMnX+l8LnbN+ozKxxxeSZlWRjTbyGHxJoj
	 2DvaJ6g3ITJvdxUXqqgLWT2Bd/Lp7bBlr6XZov2vTOslcQD0r7q9Cg/jitAnDWnO2tCJH
	 K34lYzTyJ1rpCOyHyj/D9DWkcGlzjAX/qqRYW0e8Y1U1XcTw++y1N86Aqi1GtKsNw9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=D8+z1sBk;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3422D606A32E;
	Mon, 14 Dec 2026 13:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3422D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=D8+z1sBk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ur
	XJZ1Murglo4WyLs/0zPcMdgKl4Ku889QRmmArWG5s=; b=D8+z1sBk0gGQEl169f
	kF0SYyC2fPQ3H3YjnxIlf++jQ1foJEEWmaN8xmWIEdmu6GV0ej4/0Gcybasnya7H
	y+LPBbgcrlPcr7cqUXciEkkjUSBeFo8fQFQWJk/Kw370M4ad5sdAmD2zQuJ4JOYG
	gTaPbgwIXmzkhyK8kIafCiiU4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDn77Y27x9rTlD8Lg--.37116S2;
	Mon, 14 Dec 2026 21:29:27 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Raju Rangoju <Raju.Rangoju@amd.com>,
	Prashanth Kumar K R <PrashanthKumar.K.R@amd.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] net: amd-xgbe: clear skb after freeing on RX error path
Date: Mon, 14 Dec 2026 21:29:26 +0800
Message-ID: <20261214132926.228160-1-zihengw03@163.com>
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
X-CM-TRANSID:QCgvCgDn77Y27x9rTlD8Lg--.37116S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFW5Xr15JryxJFyDCF48Zwb_yoW8Zry3p3
	98W397Cr98Jr48Za4DX3W8WF98ta1rt3yYgFyUu3Z5XF1Y9F1Y9rZrKFyY9FW2kr4kG3W7
	tr45Zws3XwsxZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jA9N-UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Ris-Gsf7zgqbAAA3A

In xgbe_rx_poll(), when error or packet->errors is set, the driver
frees skb with dev_kfree_skb(skb) and jumps to next_packet without
clearing skb.

If the same descriptor also has CONTEXT_NEXT set (CDA=1) and the NAPI
budget is exhausted on that iteration, the post-loop check
"if (received && (!last || context_next))" saves the freed skb pointer
into rdata->state.skb of the next ring slot.  On the next
xgbe_rx_poll() call, that dangling skb pointer is restored and freed a
second time.

Clear skb to NULL after dev_kfree_skb(skb) on the error path so any
saved state across poll boundaries holds NULL while still preserving
state.error and state.len for draining multi-descriptor frames.

Found by LLM-assisted static analysis. v1 was reproduced with KASAN in
QEMU; v2 drops the extra state-save guard (pending x86_64 compile and
runtime verification).

Fixes: 23e4eef7cf56 ("amd-xgbe: Add hardware timestamp support")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- Drop the extra "skb &&" check in the post-loop state-save condition so
  error-draining and context-descriptor state remain preserved across
  poll boundaries (caught by Sashiko AI review).
- Update Fixes tag to 23e4eef7cf56 ("amd-xgbe: Add hardware timestamp
  support"), which introduced rdata->state_saved and context_next.

v1: https://lore.kernel.org/r/20261212040149.44311-1-zihengw03@163.com
 drivers/net/ethernet/amd/xgbe/xgbe-drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/amd/xgbe/xgbe-drv.c b/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
index 2d6d00e3689b..edfc8944f013 100644
--- a/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
+++ b/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
@@ -2333,6 +2333,7 @@ read_again:
 
 		if (error || packet->errors) {
 			dev_kfree_skb(skb);
+			skb = NULL;
 			goto next_packet;
 		}
 

base-commit: 45bacdddb52a72fa32f4e46eb00b5f4219c46d97

