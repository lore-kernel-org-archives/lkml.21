Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048143;
	b=m9VRxY1k/S0vT9HAf32qeRgc+qNfkTudl9ueU5lC5o+XqvCtMRej6vMFQmawbC7PjWJi
	 XMAvXoUdnLqDGOUbMOrHjlqcIx+ADngTDGRG88cyApUbaHYNRVZkdj+6nwIzkhYQTw4nw
	 XEH/8fyPkxB4CG/vNp/Dq4FVpVkeVq2RmFwB4DfPL5fDA98Ghhm2gj4Mf+j2BSqFatKNT
	 nvfZ/OYOlKHMVnNMVpajUYAeUsM+HF3V0wWeRtmhlHY9/TFUoHMB75ueYmkE7KJEV2LBb
	 2T/3RZA6spdRzSclTzuLUnVapUAkriZTsmaGn+cmST38+xYsKAptrrr5hc3IhFeTtKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048143;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=beyPAln6XCRAeWGGY/tI44vuD3YMGLDm8qLbRySPVSM=;
	b=uf47bU6ciwmxwSslHNkfDyjMflB5hZfb3yZ8k0R1TWbe46zxO89MCTR2fwFO+bnAHFVc
	 jztufnkfvlGCf03I/HhdXFGpZ4NoVDlnaETVlhu4YnuncezlrL25V9NCuaYlR0K1vnEFp
	 X0upSIBJXoPBNnp1mMwGsv8kvdJADSogDiVmiPl9d8CIg3kZNwaInwIGt8GHZ/irh7MNh
	 X+jbXQjJibW2W8Veu+c5YQD0yabANnH3D+1vj2gdr4gqEjf8RYUhFTEfIK0sar+W3oThr
	 I3U9YDFeVx89R6nzYXVDM54UhoiJA/mYsCEx0KMwFGEsHIguFBb71wZcJWa09cT6KEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="FH/pSFg7";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3DF606A329;
	Sat, 12 Dec 2026 04:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B3DF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FH/pSFg7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=be
	yPAln6XCRAeWGGY/tI44vuD3YMGLDm8qLbRySPVSM=; b=FH/pSFg75FTtDitFpW
	+50pq7IDvfoR24Owxoy6JtkAgb6Aea0MpfDhufoUCr5h2PzxL5TVxCJuaUbtmCas
	laFF2D9new7zaYy/JJjBXnHq82Bfl8K6olGX5p9JgQbzQ0XsQmDDTSOSgW9zTyuM
	KpgIn5581VZTqrqqwn4rF3ob4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgBHtKMvxxxr1NM2LQ--.42171S2;
	Sat, 12 Dec 2026 12:01:51 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Raju Rangoju <Raju.Rangoju@amd.com>,
	Prashanth Kumar K R <PrashanthKumar.K.R@amd.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: amd-xgbe: clear skb after freeing on RX error path
Date: Sat, 12 Dec 2026 12:01:49 +0800
Message-ID: <20261212040149.44311-1-zihengw03@163.com>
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
X-CM-TRANSID:QCgvCgBHtKMvxxxr1NM2LQ--.42171S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFW5Xr15JryxJFyDCF48Zwb_yoW8CF4rpr
	WUWr93Cr90yF4xZa4UX3WFgFyjya18trWF9Fy8ua1rZ3W5KF1Y9F9xKry5KFW5CFWxGF12
	qr45ZrZ3X3Z8XFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jXvttUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hDfMGscxzDBuQAA3p

In xgbe_rx_poll(), when error or packet->errors is set, the driver frees
skb with dev_kfree_skb(skb) and jumps to next_packet without clearing skb.

If the same descriptor also has CONTEXT_NEXT set (CDA=1) and the NAPI
budget is exhausted on that iteration, the post-loop check
"if (received && (!last || context_next))" saves the freed skb pointer
into rdata->state.skb of the next ring slot.  On the next xgbe_rx_poll()
call, that dangling skb pointer is restored and freed a second time
(confirmed in QEMU with KASAN: slab-use-after-free in consume_skb()
called from xgbe_rx_poll()).

Clear skb to NULL after dev_kfree_skb(skb) on the error path and check
skb before saving RX state across poll boundaries.

Found by LLM-assisted static analysis and verified in QEMU with KASAN.

Fixes: 7d9ca345b508 ("amd-xgbe: Rework the Rx path SKB allocation")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/net/ethernet/amd/xgbe/xgbe-drv.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/xgbe/xgbe-drv.c b/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
index 2d6d00e36..8be58cff7 100644
--- a/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
+++ b/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
@@ -2333,6 +2333,7 @@ static int xgbe_rx_poll(struct xgbe_channel *channel, int budget)
 
 		if (error || packet->errors) {
 			dev_kfree_skb(skb);
+			skb = NULL;
 			goto next_packet;
 		}
 
@@ -2442,7 +2443,7 @@ static int xgbe_rx_poll(struct xgbe_channel *channel, int budget)
 	}
 
 	/* Check if we need to save state before leaving */
-	if (received && (!last || context_next)) {
+	if (received && skb && (!last || context_next)) {
 		rdata = XGBE_GET_DESC_DATA(ring, ring->cur);
 		rdata->state_saved = 1;
 		rdata->state.skb = skb;

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

