Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292222;
	b=3CTozNolWRaPORx+qd2IvCTwU2A7nKRY6QASF02yezC3rl+mnOUozArDGatvca6il+FL
	 GVR5Vnsv4pXaprgKKptSPLv6pSqlNVYecAZjO41rUnJObjdiSB7BxtOQrjdiBlyUA9DDJ
	 EVqtYRR9fOF7SOmiFR9VITeC7/c2QiBdE0y2vGJp/Ts4d7CMKSKuWnj833iAsHBrP9QC7
	 o9GstAmnseeqL9SjgCYwWEX5yNYTiOoAIlKbQYQUu9OdzWWbFkaI8Qrmmls80fl6DGIsC
	 Dl4uoa3S8bUZ/62oCzZ2/vDD2YJLReiupgoAYWhcmuW/uzGp5bA2dxl1HtPYM8jQ/Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292222;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=soWB+TVsRUbyAQiUfBcxHKcvnwwhO/UGyzSjGEdux+Y=;
	b=nYiti65O7eHQUYywr0xunV7/Lc8OHl+qa6AO8n2FIjzGsmhm2GFkeAIk0OdlX8OJp3Vz
	 EIDdwAoXh4IWgteLAjOk3MyDFBvKy9+5G6N2vXoBxyW1lSrEReDFZh+O12z/D4StsWGil
	 mVlipiGUaOy7WK3t8gxpB3d2VkYvv9j8xEeJ1ag8P/GbJtSAkOz88WeXwUzqPtDfeYXZA
	 uzEbjPa8MsSx0UEO8XC+6tO/zpewnguPS4tKilRquJn+sezMy0YdaBMwlswwNJikX4Yx7
	 Hq3QoeXZyHgE4T/2PX6///jtFLoKKnU23W3515SXRuWSHpEe6xf4QqfCMpOzFfGFZUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=YxcX3A0a;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44AE6606A322;
	Thu,  3 Dec 2026 10:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44AE6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=YxcX3A0a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=YxcX3A0aDIt4dHJ8Xf/rfWmrLrHcEMvhnQW6Zo3KzVYBEfFsGz6W9m31+LBZf/3O2GfNQWFmAYPhT
	 fixGF5/gxHr5BuRWuC7Lcm20wvf0f5ejUzaDnMDX1+btEmmfxCqsPSbSOaJ3NxcaKSLP+jfp23UxaK
	 HRiEFQrstLwgG7lY=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b113e72b3f-76ff1;
	Thu, 03 Dec 2026 18:03:32 +0800 (CST)
X-RM-TRANSID:2ee16b113e72b3f-76ff1
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b113e616b9-677be;
	Thu, 03 Dec 2026 18:03:32 +0800 (CST)
X-RM-TRANSID:2ee56b113e616b9-677be
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] fou: unclone skb before changing the outer header on receive
Date: Thu,  3 Dec 2026 02:03:11 -0800
Message-ID: <20261203100311.50445-1-yanhaishuang@cmss.chinamobile.com>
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

fou_recv_pull() and gue_udp_recv() shrink the outer IPv4 tot_len or IPv6
payload_len in place. If the skb is a clone (e.g. AF_PACKET or tc mirred
holds a copy), that copy sees a wrong outer length.

Call skb_unclone() first, as xfrm{4,6}_udp_encap_rcv() do, and reload
guehdr afterwards in gue_udp_recv().

Found by code review. Tested in a KVM guest with FOU and GUE over IPv4
and IPv6 while an AF_PACKET socket holds the received frames: the outer
length it reads is no longer modified.

Fixes: 23461551c006 ("fou: Support for foo-over-udp RX path")
Fixes: 37dd0247797b ("gue: Receive side for Generic UDP Encapsulation")
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
The issue was found with the help of an AI coding assistant.

Zero length fields (BIG TCP, jumbograms) still wrap in the subtraction.
Nothing reads the outer length afterwards, so I left that for a separate
change.

 net/ipv4/fou_core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/ipv4/fou_core.c b/net/ipv4/fou_core.c
index bff4dc488de..19d8714aac3 100644
--- a/net/ipv4/fou_core.c
+++ b/net/ipv4/fou_core.c
@@ -55,6 +55,9 @@ static inline struct fou *fou_from_sock(struct sock *sk)
 
 static int fou_recv_pull(struct sk_buff *skb, struct fou *fou, size_t len)
 {
+	if (skb_unclone(skb, GFP_ATOMIC))
+		return -ENOMEM;
+
 	/* Remove 'len' bytes from the packet (UDP header and
 	 * FOU header if present).
 	 */
@@ -177,6 +180,12 @@ static int gue_udp_recv(struct sock *sk, struct sk_buff *skb)
 	if (validate_gue_flags(guehdr, optlen))
 		goto drop;
 
+	if (skb_unclone(skb, GFP_ATOMIC))
+		goto drop;
+
+	/* guehdr may change after unclone */
+	guehdr = (struct guehdr *)&udp_hdr(skb)[1];
+
 	hdrlen = sizeof(struct guehdr) + optlen;
 
 	if (fou->family == AF_INET)

base-commit: 28a371228d4eb4857cc31eeb1a0d7d01e9c3ea2f
-- 
2.43.0



