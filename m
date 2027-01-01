Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821361;
	b=K4UN/DEeY87Knolsl6yvkrFZO7mHdc65YrIJHJErdfMne9avVz5WDWzSe42onvYVHQts
	 YHFZrMgJLzqfSn9LLIpUE1/+sCBzB0w1sVk49D7kMOnsSiqhJ9ZFOfNSCkRTKFhK3DNPj
	 Xfmme4Fz5Hsq4lQ8OHCdKS8x3ung7Ps/mbV7gzlNJInpYoka0OA1iUCDC6A02uJAe2sCp
	 aOAE6Ctz+x36fiRCtAuIFPaIVDX6RF/9d1U4rs0gHt8hYLP4KYBmSQQZmGB44xTEJyRUy
	 rXtqzkq82zm0W64qOARXV4V6oCIUfWLHE3DSfna37C8QLugak7O87ZXMdMKaEuPgAZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EWwBsJm/jDmm3q5cStr9f7XB1YQIyVvJ2k+K+iGSA8M=;
	b=35AxdfxoDfhKCyp3U2CwGph3NiYuEIP0s0/RoFhO6fezjE60SbPcDQ78nOqQlYhu+caG
	 dfiES9vNMXM7LuIVj3E/6zYn8zz/xoYgktaUr0X3AXUDFR87jrftTRX9jC38ADcZzlLXQ
	 qboKtTyFm74eyJms0dSAbamMSf1LRZecq7r7N5nTWVjnT4zQm7eivz8KLAFTHELPGLP9F
	 ZLKU/9XQqdZ8T6ZL/hiQ1lGUI0eDz7NzZVQvi7f5WnbL/LNRM4C9bZQAl5l+9vQ0N8l+1
	 ebuSmecLyDTB++zit3DgREhs2wggSBiVSrWPQnkbs867FDm8/YiwurosNW+V5KS0lnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgeC2SOd;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54793606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 16:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54793606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgeC2SOd
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f21e863430so70681f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 08:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821359; x=1799426159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EWwBsJm/jDmm3q5cStr9f7XB1YQIyVvJ2k+K+iGSA8M=;
        b=GgeC2SOd+Hamm71OIZkRmyAzHyjyAaQC5jo6VEh8dP5BqmQRtbQ7xNeOh0qPZAip61
         zSUw9fNs/gJnj97/PqnwWkAu1xz7aSvYCmZc52GX9e9+zQ3qB5gxf1qa1Fu9FJD0A+bQ
         K0FRwqVW6fZUD9NWNwcvuKxJnbDKXBupnw4xYm6WYT/9XYU/LwZAucZm+zSuZcwaFr9t
         2FbotaBPzgSMmTLvolxwKFlcdLGQ+aLg9/j0UaHDl09jAhg9+jYrv0lkYK3veyGi8kyK
         RCK+KMH1PV5moMNFkAYZdusFan3CxmF1W+p0m0CU6z2Ogbg4M9JA05aDKLAdU3R7PMr9
         4WAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821359; x=1799426159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EWwBsJm/jDmm3q5cStr9f7XB1YQIyVvJ2k+K+iGSA8M=;
        b=jqMLXVbKsjvv6ArBSRtFGsBTFu2mBT5sp8Yav+n50FRCwuk1GTTsmWepqA861XYHDW
         RNoTDr9MtO3RJL83BLXSh3HrG5yne/UzyD7X5o1QmHbz3MzvHgwu0wdoJ/wBq/gAFOOD
         wpAurCvKY300gcUCiCPQJZEQFOCwiKd4cvj81XmrzvB/CD25lvJi3rezxMmV6/QdB1r3
         dSrjVOKGxIAzXZzgmlcpJBbSDlHpzQWcHEX2fx0up8M8X7J00CDZ8MeArWti2hxyuwDX
         BBWr/9ylT7wpB8fTR8bKJjFAmwzF2Zq+5nfl36S/F7pONS7KH9Pc05tP/Lcr0MMtWuQT
         89NA==
X-Forwarded-Encrypted: i=1; AL+hErE9Uxf5l4uXveYzq6Zp2FaxfPrZSVl1jtnq5hEzvVwRKUEK0X/7/w4aHRSZSjKCM+86fOv1XuswFf1Mt+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpPdKu550kgCPA8cG1l2hNVuMnZSc7zYVTy085/5/90vkWcw+L
	WsImoAetUq8/JZrTZrM1wwa6icAoY63O5iruJ2kWZdKbtBBsvw0veGwF
X-Gm-Gg: AZFdTZfhpg7K+bJ8XV7zUnCf5oWxDv+rGYCnZluieoZpEqjQ4TOIce4sH8oQAvNbgH1
	I3R+TtxhTPM9PU1qrgjdrBGx1NKiWCMRqm/kHsJ+ymS+tYnhvF7NbEx0FfwU967g/aR/9mKBCk4
	hPiQv9JNzR5M5Txi59wPm+9+UAC4Haulxqyts/dHvn8A49VeGV0bIjrWaeRAyrtO28XvG85Z3TJ
	0wcVqe8Qjf+fNLtxk6tYbrNbl0oKf/FgI85VsweJRYBj6Q6P0naVprnTIOleuQgG37Fp4Uj5JDb
	is8Qxrild916UdyGNSNBbXZ/HZ0g9Ur/R/i8WS/JR65xWz6iZgvIFNNnNspHpwV4iFiZgKD2J0X
	DBOa8Py+LdV9SnOwz4skNCIBt27nqe9zy0zlOZLUx0E4+a5dEoFklZx2TqXo8WlQqOQXHO3wZ0d
	rbbr9T0W92J9XfOmZMzFReaEiZdVCG75e/zwSBtf850NKxcAP16xW+zGsQATjazbA27PTzzZVN4
	TQgt5ED5dt9mWgLOo0SQlUBqhVge8A2HpAk5gFo2WP1diwYaIYult5+VgmyFYRomJzHElp56vml
	7UqoQgq1H+B2xd38JkT8Bm09FYyQgSaUfKVpSuTRz16BCICHItESNIGmFyiNNyOKFCluLLV58sk
	TxBO+wAFmLm0LeCs=
X-Received: by 2002:a05:6000:290a:b0:4e4:7bb0:8ffe with SMTP id ffacd0b85a97d-4effee7c909mr53492303f8f.12.1798821359334;
        Fri, 01 Jan 2027 08:35:59 -0800 (PST)
Received: from omen ([196.189.157.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm75413551f8f.25.2027.01.01.08.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:35:59 -0800 (PST)
From: Kirubel Yonas <picasothedealer.com@gmail.com>
To: Jon Maloy <jmaloy@redhat.com>,
	Tung Quang Nguyen <tung.quang.nguyen@est.tech>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	syzbot+297acaecb19717d7cc1b@syzkaller.appspotmail.com,
	Kirubel Yonas <picasothedealer.com@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] tipc: reject discovery messages that lack the node identity
Date: Fri,  1 Jan 2027 19:35:46 +0300
Message-ID: <20270101163546.145210-1-picasothedealer.com@gmail.com>
X-Mailer: git-send-email 2.56.1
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

tipc_disc_rcv() copies a 16-byte node identity out of an incoming
LINK_CONFIG discovery message when the TIPC_NODE_ID128 capability bit is
set:

	if (caps & TIPC_NODE_ID128)
		memcpy(peer_id, msg_node_id(hdr), NODE_ID_LEN);

tipc_msg_validate() only guarantees that the message header is present;
it does not guarantee that the NODE_ID_LEN (16) bytes of node identity
following the header are there. A peer on the bearer media can send a
discovery message that sets TIPC_NODE_ID128 but declares a total size
equal to the header size, so msg_data_sz(hdr) is 0. The memcpy() then
reads 16 bytes past the end of the message data. The uninitialised bytes
are stored into the new node's peer_id and later consumed by
tipc_nodeid2string(), which syzbot flagged with KMSAN.

A conforming peer advertising a 128-bit identity sets the size to
MAX_H_SIZE + NODE_ID_LEN, so msg_data_sz(hdr) is NODE_ID_LEN, and
tipc_msg_validate() has already dropped any message shorter than its
declared size. Drop a message that advertises the node identity but does
not carry it. Peers that do not use 128-bit identities leave the
capability bit clear and take the other branch, so they are unaffected.

Reported by syzbot. I prepared this fix with help from an AI assistant
(Claude) and reviewed it myself. I tested it on v7.4 with the syzbot
reproducer: without the patch the copy runs with msg_data_sz() == 0,
and with the patch the message is dropped before the copy. I could not
build a KMSAN kernel locally, so I did not reproduce the original KMSAN
splat.

Fixes: 25b0b9c4e835 ("tipc: handle collisions of 32-bit node address hash values")
Reported-by: syzbot+297acaecb19717d7cc1b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=297acaecb19717d7cc1b
Cc: stable@vger.kernel.org
Signed-off-by: Kirubel Yonas <picasothedealer.com@gmail.com>
---
 net/tipc/discover.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/net/tipc/discover.c b/net/tipc/discover.c
index b9d06595b067..693430c05d6e 100644
--- a/net/tipc/discover.c
+++ b/net/tipc/discover.c
@@ -219,10 +219,15 @@ void tipc_disc_rcv(struct net *net, struct sk_buff *skb,
 	}
 	hdr = buf_msg(skb);
 
-	if (caps & TIPC_NODE_ID128)
+	if (caps & TIPC_NODE_ID128) {
+		if (unlikely(msg_data_sz(hdr) < NODE_ID_LEN)) {
+			kfree_skb(skb);
+			return;
+		}
 		memcpy(peer_id, msg_node_id(hdr), NODE_ID_LEN);
-	else
+	} else {
 		sprintf(peer_id, "%x", src);
+	}
 
 	err = b->media->msg2addr(b, &maddr, msg_media_addr(hdr));
 	kfree_skb(skb);
-- 
2.56.1

