Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=12.32.117.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606668;
	b=UU7sqLvzRIscN6U/+IV47/HuS07MG7mtkTzfPiqr1XobTQxrWWb+qISiwAz5avMoWkLa
	 z4dH683yrQYasGJZSuYVot99yiOcjHYq0UIEAtsxZ15JdjYvVn5Ng1iPY1x4Q8inXDPFW
	 diGFArE2YEcgFD1jyOSYLQ2R6bsEMcarUjs22NlNJRqiR1YD7wgZizUIUqnJZFHhsyC+W
	 vSSdExueAI9RfjgcRSD0NuosfnJza3Dp9S3/32BhMVc6sk8pnqcJuZzEWv1Zhve50ak3e
	 lSX8bI5nBtV6Afay7yBNiUBoz4H+X/sZEObY8L9x8LA+y/FFpxnXJaQhn+gTiEJNdcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606668;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DZRkgcmvQdGwzAFSBHdapZjDjo70MCHyUNS0DhkyjPo=;
	b=zNoNUMtREcGzQpva4c4vsRr+2h7SFGTW0tBJQGrGh/azZi04bnD1dyuNrAkPbAXI+rTt
	 JoJerp+js5l8ZetNrku2ZR22uFrZN/tYtYVVCjQ2oBoU03YXdf14E6J5FV1O5DzRnzOs9
	 oh9dRTZhW+BXurMGQTFJ4hWqNDrhkXfyIXq41pKRfjr9Q7seqt64KfdDw+0ZO+NOpwjmu
	 QqiN+SZ6mAsDBH61aYNmwqXyQqbEyZ0N4a4N3YuAsL/CYoU40nA7QpOy5vbZwocbXMgmI
	 7gIeyMrPybXQ3Xqx0/OeBbnp/ZWkk3g/o/7MJmW/GTWMXxGinqN+QhAlwg+eJ59dfRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chelsio.com;
	spf=pass smtp.mailfrom=chelsio.com;
	arc=none smtp.remote-ip=12.32.117.8
Received: from stargate.chelsio.com (unknown [12.32.117.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F73606A686;
	Fri, 18 Dec 2026 15:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F73606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chelsio.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chelsio.com
Received: from mehrangarh-blr-asicdesigners-com.asicdesigners.com (mehrangarh.blr.asicdesigners.com [10.193.185.169])
	by stargate.chelsio.com (8.14.7/8.14.7) with ESMTP id 6BIF8OqJ010982;
	Fri, 18 Dec 2026 07:10:27 -0800
From: Potnuri Bharat Teja <bharat@chelsio.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, edumazet@kernel.org,
        pabeni@redhat.com, andrew+netdev@lunn.ch, richardcochran@gmail.com,
        ayush.sawal@chelsio.com, willemdebruijn.kernel@gmail.com,
        horms@kernel.org, linux-kernel@vger.kernel.org, bharat@chelsio.com,
        harshitha.vr@chelsio.com
Subject: [PATCH net-next v7 09/15] cxgb4: update PTP register access for T7
Date: Fri, 18 Dec 2026 19:40:36 -0500
Message-Id: <20261219004042.1464496-10-bharat@chelsio.com>
X-Mailer: git-send-email 2.39.1
In-Reply-To: <20261219004042.1464496-1-bharat@chelsio.com>
References: <20261219004042.1464496-1-bharat@chelsio.com>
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

The MAC_PORT_TX_TS_VAL_LO/HI registers moved within the port register
block on T7, and the PTP clock sum is now read from the chip global
MAC_PTP_SUM_LO/HI instead of a per port register.  Select the right
registers by chip version.  On T7 the clock sum is read with
t4_read_reg64(); the Tx timestamp is read as two 32-bit registers,
as T7 MAC_PORT_TX_TS_VAL_LO is not 8-byte aligned.

PTP port register accesses and the port ID of the PTP firmware
commands (Rx redirect, Rx timestamping mode and Tx type) now use the
physical port number (pi->lport) instead of the netdev index
(pi->port_id).  The txchan field of the Rx redirect command also
takes pi->lport: firmware uses it to index the MPS port registers
(MPS_PORT_RX_PTP_RSS_*), so it is a port number.  Up to T6 pi->tx_chan
equals pi->lport; on T7 it is the TP channel, which can differ.

Signed-off-by: Potnuri Bharat Teja <bharat@chelsio.com>
---
 .../net/ethernet/chelsio/cxgb4/cxgb4_main.c   |  6 ++--
 .../net/ethernet/chelsio/cxgb4/cxgb4_ptp.c    | 32 ++++++++++++++-----
 drivers/net/ethernet/chelsio/cxgb4/t4_regs.h  |  3 ++
 3 files changed, 30 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
index 626ca4681938..4aada6b3b4cb 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
@@ -3085,10 +3085,10 @@ static int cxgb_hwtstamp_set(struct net_device *dev,
 		break;
 	case HWTSTAMP_FILTER_PTP_V1_L4_EVENT:
 	case HWTSTAMP_FILTER_PTP_V2_L4_EVENT:
-		cxgb4_ptprx_timestamping(pi, pi->port_id, PTP_TS_L4);
+		cxgb4_ptprx_timestamping(pi, pi->lport, PTP_TS_L4);
 		break;
 	case HWTSTAMP_FILTER_PTP_V2_EVENT:
-		cxgb4_ptprx_timestamping(pi, pi->port_id, PTP_TS_L2_L4);
+		cxgb4_ptprx_timestamping(pi, pi->lport, PTP_TS_L2_L4);
 		break;
 	case HWTSTAMP_FILTER_ALL:
 	case HWTSTAMP_FILTER_PTP_V1_L4_SYNC:
@@ -3103,7 +3103,7 @@ static int cxgb_hwtstamp_set(struct net_device *dev,
 
 	if (config->tx_type == HWTSTAMP_TX_OFF &&
 	    config->rx_filter == HWTSTAMP_FILTER_NONE) {
-		if (cxgb4_ptp_txtype(adapter, pi->port_id) >= 0)
+		if (cxgb4_ptp_txtype(adapter, pi->lport) >= 0)
 			pi->ptp_enable = false;
 	}
 
diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ptp.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ptp.c
index cbd06d9b95d4..32687e79603a 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ptp.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ptp.c
@@ -90,6 +90,19 @@ bool cxgb4_ptp_is_ptp_rx(struct sk_buff *skb)
 		uh->source == htons(PTP_EVENT_PORT);
 }
 
+/* The Tx timestamp is read as two 32-bit halves: T7 MAC_PORT_TX_TS_VAL_LO
+ * is not 8-byte aligned.
+ */
+static u32 cxgb4_ptp_tx_ts_reg(struct adapter *adap, struct port_info *pi,
+			       bool hi)
+{
+	if (CHELSIO_CHIP_VERSION(adap->params.chip) >= CHELSIO_T7)
+		return T7_PORT_REG(pi->lport, hi ? T7_MAC_PORT_TX_TS_VAL_HI :
+						   T7_MAC_PORT_TX_TS_VAL_LO);
+	return T5_PORT_REG(pi->lport, hi ? MAC_PORT_TX_TS_VAL_HI :
+					   MAC_PORT_TX_TS_VAL_LO);
+}
+
 /**
  * cxgb4_ptp_read_hwstamp - read timestamp for TX event PTP message
  * @adapter: board private structure
@@ -104,11 +117,10 @@ void cxgb4_ptp_read_hwstamp(struct adapter *adapter, struct port_info *pi)
 	skb_ts = skb_hwtstamps(adapter->ptp_tx_skb);
 
 	tx_ts = t4_read_reg(adapter,
-			    T5_PORT_REG(pi->port_id, MAC_PORT_TX_TS_VAL_LO));
+			    cxgb4_ptp_tx_ts_reg(adapter, pi, false));
 
 	tx_ts |= (u64)t4_read_reg(adapter,
-				  T5_PORT_REG(pi->port_id,
-					      MAC_PORT_TX_TS_VAL_HI)) << 32;
+				  cxgb4_ptp_tx_ts_reg(adapter, pi, true)) << 32;
 	skb_ts->hwtstamp = ns_to_ktime(tx_ts);
 	skb_tstamp_tx(adapter->ptp_tx_skb, skb_ts);
 	dev_kfree_skb_any(adapter->ptp_tx_skb);
@@ -179,11 +191,11 @@ int cxgb4_ptp_redirect_rx_packet(struct adapter *adapter, struct port_info *pi)
 	c.op_to_portid = cpu_to_be32(FW_CMD_OP_V(FW_PTP_CMD) |
 				     FW_CMD_REQUEST_F |
 				     FW_CMD_WRITE_F |
-				     FW_PTP_CMD_PORTID_V(pi->port_id));
+				     FW_PTP_CMD_PORTID_V(pi->lport));
 
 	c.retval_len16 = cpu_to_be32(FW_CMD_LEN16_V(sizeof(c) / 16));
 	c.u.init.sc = FW_PTP_SC_RDRX_TYPE;
-	c.u.init.txchan = pi->tx_chan;
+	c.u.init.txchan = pi->lport;
 	c.u.init.absid = cpu_to_be16(receive_q->rspq.abs_id);
 
 	err = t4_wr_mbox(adapter, adapter->mbox, &c, sizeof(c), NULL);
@@ -319,9 +331,13 @@ static int cxgb4_ptp_gettime(struct ptp_clock_info *ptp, struct timespec64 *ts)
 					       ptp_clock_info);
 	u64 ns;
 
-	ns = t4_read_reg(adapter, T5_PORT_REG(0, MAC_PORT_PTP_SUM_LO_A));
-	ns |= (u64)t4_read_reg(adapter,
-			       T5_PORT_REG(0, MAC_PORT_PTP_SUM_HI_A)) << 32;
+	if (CHELSIO_CHIP_VERSION(adapter->params.chip) >= CHELSIO_T7) {
+		ns = t4_read_reg64(adapter, MAC_PTP_SUM_LO_A);
+	} else {
+		ns = t4_read_reg(adapter, T5_PORT_REG(0, MAC_PORT_PTP_SUM_LO_A));
+		ns |= (u64)t4_read_reg(adapter,
+				       T5_PORT_REG(0, MAC_PORT_PTP_SUM_HI_A)) << 32;
+	}
 
 	/* convert to timespec*/
 	*ts = ns_to_timespec64(ns);
diff --git a/drivers/net/ethernet/chelsio/cxgb4/t4_regs.h b/drivers/net/ethernet/chelsio/cxgb4/t4_regs.h
index e212b9744bd6..137d4e3c204e 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/t4_regs.h
+++ b/drivers/net/ethernet/chelsio/cxgb4/t4_regs.h
@@ -4551,6 +4551,8 @@
 #define MPS_PORT_STAT_RX_PORT_LESS_64B_H 0x614
 #define MAC_PORT_MAGIC_MACID_LO 0x824
 #define MAC_PORT_MAGIC_MACID_HI 0x828
+#define T7_MAC_PORT_TX_TS_VAL_LO 0x88c
+#define T7_MAC_PORT_TX_TS_VAL_HI 0x890
 #define MAC_PORT_TX_TS_VAL_LO   0x928
 #define MAC_PORT_TX_TS_VAL_HI   0x92c
 
@@ -4561,6 +4563,7 @@
 #define MAC_PORT_EPIO_OP_A 0x8d0
 
 #define MAC_PORT_CFG2_A 0x818
+#define MAC_PTP_SUM_LO_A 0x38108
 
 #define MAC_PORT_PTP_SUM_LO_A 0x990
 #define MAC_PORT_PTP_SUM_HI_A 0x994
-- 
2.39.1

