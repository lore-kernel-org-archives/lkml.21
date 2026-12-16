Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432986;
	b=ftPSKHvZ3FkQQ6HpgK3QON3BqtKloFDBM3/x1fqXVDuxj1KC/ypUQtNcXsh6yADUuvDE
	 3qjqKd60B2WDHUf5bYB8de0QkPNXv8+pyh+KTIaTwF0gIY5ZYOd64xUARNYpDOrSSFWbv
	 mVmCMcNFSjmrl4DmxqScY3a2g9cweTOcs3oa8JmXUCp/wbaD7xIpYGbgbcjZDo6EUe7c2
	 JHlrSPe56MD06A7wJea3F8oYGCa+vz8A/msT2xUICEg58aJKOMmYJ3xhRIyGL62U9pwrf
	 XGIryfiqHky+3ncXJIVqBQlgpQa3QQqxVdqet5NU95LgJQBWsz/RJLFUH+Wr6BaDxCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432986;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CsZ4T/dBmufHUOclzYZ329T0pgJpfiJjRFKZ1brfHXM=;
	b=nXzWzbTneXncTLC4Qz4TS2AiCvgqGNUH85Rb3jPzUlhjXlHijvjqXDEd3fjuCN6fxIdJ
	 oYj/dFBalZzU2kPgHp1POQ/lSbE1/h+/qd6ILyLF1vrLZEBwg2hC3DiXGAh88fmkRsX3e
	 e6YFRQUEboQINRTJGJ5u9JBkQa+apFi3M3S3LPtcCBJRD/+r4NcNXwORc2grpZC+LkYuu
	 9K8aMxQBLgdGHIJZxHhe91gIeYpIc0kiBila/mo0qamIRu2GoxM+XCMnThNA10n2a2vv1
	 1CONQ9q+7bYiqj3KoCRCLo7V+pWf0cH6Vipggo6tgWVYNR8NavmeooK/vre33x+M71g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=T8Xo8oGB;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43869606A31D;
	Wed, 16 Dec 2026 14:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43869606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=T8Xo8oGB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=T8Xo8oGB9selZOS2eA8zY458bfTZg1inzlfQhHoG+5OXId/4evBE9AfPHnhESzPvxx8T+HCIMBCIc
	 cv8nYquEQ0I3z60hmWzNsisczcWjgSs9xG7I+opyDzqz4ZIB1UxBovYrUcMhNixY8Ls8yo77e0e8Zm
	 unwO2n4sPIjhpPbM=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b22a68a77a-ef528;
	Wed, 16 Dec 2026 22:56:22 +0800 (CST)
X-RM-TRANSID:2ee16b22a68a77a-ef528
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b22a68fc1f-3f1fc;
	Wed, 16 Dec 2026 22:56:22 +0800 (CST)
X-RM-TRANSID:2ee46b22a68fc1f-3f1fc
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Jon Maloy <jmaloy@redhat.com>,
	Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: Ying Xue <ying.xue@windriver.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] tipc: validate header and payload length in tipc_disc_rcv()
Date: Wed, 16 Dec 2026 06:56:15 -0800
Message-ID: <20261216145615.10485-1-yanhaishuang@cmss.chinamobile.com>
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

tipc_msg_validate() only guarantees a minimum header size of MIN_H_SIZE
(24 bytes), while tipc_disc_rcv() reads discovery header fields up to
word 14 (MAX_H_SIZE, 60 bytes) before calling skb_linearize() and copies
NODE_ID_LEN (16 bytes) from msg_node_id(hdr) without checking
msg_data_sz(hdr).

A LINK_CONFIG message with a 60-byte header and no payload makes it copy
16 bytes past the end of the message into peer_id. These are
uninitialized skb bytes, which any local user can then read with the
SIOCGETNODEID ioctl (e.g. "tipc node list"). Any host that can reach an
enabled TIPC bearer can send such a message.

Linearize the skb first and reject discovery messages with header size
smaller than MAX_H_SIZE or missing the 16-byte node ID when
TIPC_NODE_ID128 is set.

Found by code inspection. Verified in a QEMU KASAN/SLUB_DEBUG VM where a
60-byte TIPC_NODE_ID128 discovery frame with 0-byte payload leaked 16
uninitialized (SLUB poison) bytes via tipc node list before the fix and
is dropped after.

Fixes: 25b0b9c4e835 ("tipc: handle collisions of 32-bit node address hash values")
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 net/tipc/discover.c | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/net/tipc/discover.c b/net/tipc/discover.c
index b9d06595b067..f4c1058f9573 100644
--- a/net/tipc/discover.c
+++ b/net/tipc/discover.c
@@ -196,20 +196,15 @@ void tipc_disc_rcv(struct net *net, struct sk_buff *skb,
 		   struct tipc_bearer *b)
 {
 	struct tipc_net *tn = tipc_net(net);
-	struct tipc_msg *hdr = buf_msg(skb);
-	u32 pnet_hash = msg_peer_net_hash(hdr);
-	u16 caps = msg_node_capabilities(hdr);
 	bool legacy = tn->legacy_addr_format;
-	u32 sugg = msg_sugg_node_addr(hdr);
-	u32 signature = msg_node_sig(hdr);
 	u8 peer_id[NODE_ID_LEN] = {0,};
-	u32 dst = msg_dest_domain(hdr);
-	u32 net_id = msg_bc_netid(hdr);
+	u32 pnet_hash, sugg, signature;
 	struct tipc_media_addr maddr;
-	u32 src = msg_prevnode(hdr);
-	u32 mtyp = msg_type(hdr);
+	u32 dst, net_id, src, mtyp;
+	struct tipc_msg *hdr;
 	bool dupl_addr = false;
 	bool respond = false;
+	u16 caps;
 	u32 self;
 	int err;
 
@@ -218,6 +213,24 @@ void tipc_disc_rcv(struct net *net, struct sk_buff *skb,
 		return;
 	}
 	hdr = buf_msg(skb);
+	if (msg_hdr_sz(hdr) < MAX_H_SIZE) {
+		kfree_skb(skb);
+		return;
+	}
+
+	caps = msg_node_capabilities(hdr);
+	if ((caps & TIPC_NODE_ID128) && msg_data_sz(hdr) < NODE_ID_LEN) {
+		kfree_skb(skb);
+		return;
+	}
+
+	pnet_hash = msg_peer_net_hash(hdr);
+	sugg = msg_sugg_node_addr(hdr);
+	signature = msg_node_sig(hdr);
+	dst = msg_dest_domain(hdr);
+	net_id = msg_bc_netid(hdr);
+	src = msg_prevnode(hdr);
+	mtyp = msg_type(hdr);
 
 	if (caps & TIPC_NODE_ID128)
 		memcpy(peer_id, msg_node_id(hdr), NODE_ID_LEN);
-- 
2.43.0


