Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798852857;
	b=tWYAcmatCWr3zW7TMwjgTy3Uhr4NFqxCQdX+IdFneSWqdr8sleNNznuEyMyg5FjhCaN0
	 CWaOgVjTy8P/YMOyC3K6PrRcpdtx/bLLD1hP4MMFQNmmNdMcstCztwW0CPMGsQ6O5ebHD
	 eLbqoSGt3uF+BPbEtBCY7JRrJv9z50g06O4Px2lcjJRtMAQEDebSXufod/wOy4C2Us2eN
	 OnRveqXCPJ0nnFgbNbvUxLRetV1n70S5mANTGYnJppQF7z8jWDlzMPHRB2lKM06pDYwjY
	 tkD2st2uxqQEQL8k3cWFwqCfrWgJSEnuj4CJqvV9bdDpmeILai3jGwtodL+PSJx1N4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798852857;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zrAuQGyAGwqREsT9cfzfiJ+gaomoD+GRKUPAR7gMqDI=;
	b=ZmwwTHhgrvs4M8OhtYqA6Drz9IA8AFyBk6dNeIAIA9zFSJ59to+q68vLOKm2Y7VtTXR4
	 z7696st3dYC+7YPgKknpCraZZHBL5MBw992nloTwtS7W9QqkeQrL2V/huLFhA5F8i23IL
	 haLXLdZQh6rpkY5t4Bj38LOp/8OpKM/L/SZgGxfK7B/F//z6yzm04bkTqBsn45muKMLwM
	 6kTiTPtVUmpydxBpFC60cA5Q+MSgI3GaO4pJA87M8QpHZxXTwHREUBaiRWO0ypbNQkEcI
	 fhjgLO8E7VNWLDEAHsAuawd8eVKpLuekOOqJRte/onZLAmxyI8ObYZgpcTrMlDZLOIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=mYGiieFI;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4CC59606A31F;
	Sat,  2 Jan 2027 01:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=mYGiieFI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=mYGiieFI26CjoZcc//u2UFzhYu+dxVRnmepnNuJm1DhfBDDpr9xTNbTMCGCD27M0kmF39fJUGs32i
	 xYKZDWMp1QkLBB4w9kd+/EY7NHhRuqvCgT70GmnaoDnb1lCREg63NxjrfvsDmcXgoGe1EqhhQJ8kd6
	 Zjb7Ph89jIWdZEhk=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b3850f49dd-69343;
	Sat, 02 Jan 2027 09:20:52 +0800 (CST)
X-RM-TRANSID:2ee36b3850f49dd-69343
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b3850f0b86-f2ce6;
	Sat, 02 Jan 2027 09:20:52 +0800 (CST)
X-RM-TRANSID:2ee86b3850f0b86-f2ce6
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: Andrea Mayer <andrea.mayer@uniroma2.it>,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	David Lebrun <dlebrun@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] seg6: segment GSO packets before L2 encapsulation
Date: Fri,  1 Jan 2027 17:20:51 -0800
Message-ID: <20270102012051.87244-1-yanhaishuang@cmss.chinamobile.com>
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

The L2ENCAP modes put the received Ethernet frame behind an IPv6 header,
but GSO has no support for Ethernet in IPv6. GSO packets, which GRO
creates by default, are dropped on transmit, and TCP through an SRv6
L2VPN stalls.

Segment the frame before it is encapsulated, and give each segment the
MAC header.

Found by code review. In a VM, 1.5 s of TCP transfers less than 5 MB
before and about 2 GB after, the same as with GRO off.

Fixes: 38ee7f2d4756 ("ipv6: sr: add support for encapsulation of L2 frames")
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
Also tested on x86 and arm64 with KASAN and lockdep, emulated e1000e and igb
NICs, frag list GRO and UDP GRO forwarding. srv6_hl2encap_red_l2vpn_test.sh
and srv6_hencap_red_l3vpn_test.sh pass.

The issue was found with the help of an AI coding assistant.

 net/ipv6/seg6_iptunnel.c | 62 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/seg6_iptunnel.c b/net/ipv6/seg6_iptunnel.c
index f5002a26495f..11cc8757b3e1 100644
--- a/net/ipv6/seg6_iptunnel.c
+++ b/net/ipv6/seg6_iptunnel.c
@@ -10,6 +10,7 @@
 #include <linux/skbuff.h>
 #include <linux/net.h>
 #include <linux/module.h>
+#include <net/gso.h>
 #include <net/ip.h>
 #include <net/ip_tunnels.h>
 #include <net/lwtunnel.h>
@@ -589,8 +590,8 @@ static int seg6_input_finish(struct net *net, struct sock *sk,
 	return dst_input(skb);
 }
 
-static int seg6_input_core(struct net *net, struct sock *sk,
-			   struct sk_buff *skb)
+static int __seg6_input_core(struct net *net, struct sock *sk,
+			     struct sk_buff *skb)
 {
 	struct dst_entry *orig_dst = skb_dst(skb);
 	struct dst_entry *dst = NULL;
@@ -651,6 +652,63 @@ static int seg6_input_core(struct net *net, struct sock *sk,
 	return err;
 }
 
+/* There is no GSO for an Ethernet frame in IPv6, so segment the frame before
+ * it is encapsulated.
+ */
+static int seg6_input_l2_gso(struct net *net, struct sock *sk,
+			     struct sk_buff *skb)
+{
+	unsigned int mac_len = skb->mac_len;
+	struct sk_buff *segs, *next;
+	int err, ret = 0;
+
+	err = -EINVAL;
+	if (!skb_mac_header_was_set(skb))
+		goto drop;
+
+	err = skb_cow_head(skb, mac_len);
+	if (err)
+		goto drop;
+
+	/* each segment needs the MAC header */
+	skb_mac_header_rebuild(skb);
+	skb_push(skb, mac_len);
+
+	segs = __skb_gso_segment(skb, NETIF_F_SG, false, 0);
+	if (IS_ERR_OR_NULL(segs)) {
+		kfree_skb_reason(skb, SKB_DROP_REASON_SKB_GSO_SEG);
+		return segs ? PTR_ERR(segs) : -EINVAL;
+	}
+	consume_skb(skb);
+
+	skb_list_walk_safe(segs, skb, next) {
+		skb_mark_not_on_list(skb);
+		skb_pull(skb, mac_len);
+		err = __seg6_input_core(net, sk, skb);
+		if (err && !ret)
+			ret = err;
+	}
+
+	return ret;
+
+drop:
+	kfree_skb(skb);
+	return err;
+}
+
+static int seg6_input_core(struct net *net, struct sock *sk,
+			   struct sk_buff *skb)
+{
+	struct seg6_iptunnel_encap *tinfo;
+
+	tinfo = seg6_encap_lwtunnel(skb_dst(skb)->lwtstate);
+	if (skb_is_gso(skb) && (tinfo->mode == SEG6_IPTUN_MODE_L2ENCAP ||
+				tinfo->mode == SEG6_IPTUN_MODE_L2ENCAP_RED))
+		return seg6_input_l2_gso(net, sk, skb);
+
+	return __seg6_input_core(net, sk, skb);
+}
+
 static int seg6_input_core_nf(struct net *net, struct sock *sk,
 			      struct sk_buff *skb)
 {

base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
-- 
2.43.0



