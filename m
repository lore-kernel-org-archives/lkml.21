Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403743;
	b=PY3IIBN0zq1wHw1CFK3n0XasTPpI5/yG09faMns/yfPL4Tlu38zWeaaPTaLxfWUMnTAM
	 YttfQs/OzKsFDoXmAPS9WZyh2AL36+xZOjC2ebOaUQditmIpz1rW4QfzchGfyKR4R0oUc
	 zmFiC0uA3wRJpUHcq1PEeA5GiEA12QNxtZclo9dYgiWed4llz4lUeJEr6whdGwYtoGfW1
	 UZKZ5l6MbNerJo4ukE5e6VvOoNeNMXEFqkllOptCRHgS4wXep9BAaYBvQhcnTiKa1gOMH
	 kQAbgFAlA8Yj9bWxEkPtzVvdb9WkkPVAMWKyDM+60zjTD5V4gVMIE8oSBPXMz5TDWcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iCF1ws+ybXWIMRHI+2QxzrU17OLuNfphogzN+kCQvdw=;
	b=NzA3x7qD06bLQU81ZLaXqXa8LT7nSL5XxK3hkVl4sn3aEKuczoZsvla+0xaTBnBIU/ro
	 6EIqyd5jpldhDQnC4Mz7G+kXdi4E5FcLxYTefGZAlnPrGAQz7fTw+LOT3VWCzzGI/pCEq
	 l8f9fH4ZYYTDPjRGY+UqJtUW1IVTjV4At32zwQTJ23woF5WdUz88QYAQG6w5lt6k97pHa
	 1kf45aCc/q7TjjFGGRm/EDuRK+VDpJoa1duXqYS7YNOrR/zE/2IIOJw04kFt6wA29ZRaV
	 SHM1K8Gt+NqxeKVleVgkrJsos2XwhqR1r/nYYD1kBZMfhueHnUYlTncCgIJLd95bQMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1t+iJCI;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE130606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE130606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1t+iJCI
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so1387106eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403741; x=1798008541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iCF1ws+ybXWIMRHI+2QxzrU17OLuNfphogzN+kCQvdw=;
        b=m1t+iJCIFn7lMRtkofB1WsUM1o5j7+FZCxfuTwt5EkU9IfLoHO5R2vCYgofSX/p6RZ
         F1CTRJGedSMChR5mPrP9PL4aFnc87xTwcsodbHb6uzub6hTXg6PbN/ADT7aTcDKaMJXf
         yegpQWO8G3bm/jvdLdDvHHFr7SpCO3uPrU5U4NyNdyFluGxGhTmwr7vb7ueWBhunMlHn
         7IRBcv1OYCgwWr7azop85P9SKzx/DEK1poePk23UbCfaHnof4aydE+s/BTweCyrLOIML
         W5tsU1PojWvdV9eqsAqyT1t4WW+2fZiZ7PrOkGsT0NzhBPxll3rdO6+67Ytj6/kHNga3
         KP7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403741; x=1798008541;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iCF1ws+ybXWIMRHI+2QxzrU17OLuNfphogzN+kCQvdw=;
        b=yGBRtHxJquDy3KdJiCvqqWnDkO4vh114Y9M5e/GN9uI//44wNeTWhDCVjKyOD0hAvT
         K092DWBZxzLWkmszO0khHiZcmwVJwHbGvAhYLvFhNtmZLOYyj/iwH5sDZMb0YoEG2zZq
         4h1xB7dMA8048u2j03O3m+iKwElMR9TI3By9qOUzGwEHnHT+sKO7IOCMKhiJcjxyscea
         R8KYmuRUQy8efZQBTdX7IZieZStnE5yhNMJ1KVEUIvwu39TAjMFKqXeBTxSbE1GVzDp8
         MRmAxcN/9meibH7PLsrEJK5WycRCevpcxZNW70iBdrI5+NwUN5PSJTk6WPBIiINzwJd9
         cK0A==
X-Forwarded-Encrypted: i=1; AL+hErHVnS761aC6RUwwNxjywH1ffs8We7X7mKm60I11Nvh5IU7bx5xdTFDqfn7G3JNZVzvXUixCgIgN2UaVFYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbbOBopdq70AcAkw5xGZuhYDcScPKgYh5gy3MYF29dZf+3N733
	fQvkDnUudzhpKdzkoTqVMxprsOubPmBFGTx62gh9QbPiwIfw0p/lJ0k6
X-Gm-Gg: AZFdTZe+IL2P9w4YcRx/9Vh59V61gf6/ED/F7jXoQ9BN0UB9nytYOJ37DtTR9ok5xFM
	Q6rsfDBKCDueHz518AcZk9YFQG38+wKnmw0XXl97wHfIfpmYn8AakwGXO+dT4fbF+OOcOxnlyUD
	iwJ2GrirVBNcv/IUIorXNa9ALBvt0AL34z0W+yzbKMWXj2PG19ZBZ9AOyq7FZu2J+X2Yi6t4nUx
	1TMmWJ4cVjLuiThm0j5/r7q1198GTIHdrFDH9g54C3D8E372BkQk/JcfPzOTIE4y76axM+Bkr72
	Sia77yH07OUvj53KRi64O2HQ+VdHeXYIlCr9qvYBZFOF0wEZAVzHvY+mjuXvZWPXfR77L55I9QN
	6jN7RcKlWibeZ/lOj0dLIhTC79CnkwqJPfy+G4TD9XBCZ4CfQV9j69ZqlomAtmF8AAAbh+Jngr6
	RKOitepFKd9bwyKG+QL+X8XB0NEXt+DT6ek6zGV8mr5zl8xyp62YQ6RGRWFiG54doRt7Hcar6dG
	fuz/JQCLTWpWGv8cm1D5j5689li4+69q92cky9DzXSSo4wFvO96EAHkdYcf/Q3VhBUD8U18ArmC
	iaTVLJEFhsKO1fZw1cXNgUDw8eVlygjdVg0axSanQQ62985e0SNgUMExTlTnsvaxD7NR1nG/ec4
	i5A==
X-Received: by 2002:a05:7300:e42f:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38a5769b4aamr1652602eec.19.1797403740834;
        Tue, 15 Dec 2026 22:49:00 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm4918874eec.19.2026.12.15.22.48.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:49:00 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Alexander Aring <alex.aring@gmail.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+ea5147c96f50d27d3f96@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH net] ieee802154: read the socket state under the socket lock in dgram_sendmsg()
Date: Wed, 16 Dec 2026 06:48:49 +0000
Message-ID: <20261216064849.1146964-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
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

dgram_bind(), dgram_connect(), dgram_disconnect() and
dgram_setsockopt() change the state of a datagram socket under
lock_sock(), but dgram_sendmsg() reads it without the lock. KCSAN
reports the race with dgram_bind():

  BUG: KCSAN: data-race in dgram_bind / dgram_sendmsg

  read-write to 0xffff888100371bd8 of 2 bytes by task 18081 on cpu 1:
   dgram_bind+0x50/0x2d0 net/ieee802154/socket.c:503
  ...
  read to 0xffff888100371bd8 of 2 bytes by task 18073 on cpu 0:
   dgram_sendmsg+0x3ae/0x780 net/ieee802154/socket.c:678
  ...
  value changed: 0x0007 -> 0x0006

dgram_bind() clears bound, changes src_addr and then sets bound again.
This affects a dgram_sendmsg() running at the same time in two ways:

 - If it reads bound while bound is cleared, it sends the frame through
   the first IEEE 802.15.4 device instead of the bound one.
 - It reads bound and src_addr twice, once to look up the device and
   once to build the frame header. A bind between the two reads sends
   the frame on the old device with the new source address.

READ_ONCE() is not enough here: bound and the flags are bitfields, and
src_addr is a structure that has to match bound. Take the socket lock
in dgram_sendmsg() while it copies the socket state into local
variables, and release it before the device lookup and the skb
allocation.

Fixes: 9ec767160357 ("net: add IEEE 802.15.4 socket family implementation")
Reported-by: syzbot+ea5147c96f50d27d3f96@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ea5147c96f50d27d3f96
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
The syzbot report is still in moderation and has no reproducer. Tested
in QEMU with the KCSAN config from the report and a small program: one
datagram socket is bound in turn to the extended addresses of the two
mac802154_hwsim radios, while two other threads send on it. Only races
between dgram_bind() and dgram_sendmsg() were reported.
  without this patch: 1360 reports of this race in 300 s
  with this patch:    none in 300 s (39 million binds, 8 million sends)

The receive path, ieee802154_match_sock(), also reads bound and
src_addr without the socket lock. This patch does not change it.

AI tools assisted with the analysis, the code and the changelog.

 net/ieee802154/socket.c |   37 +++++++++++++++++++++++++------------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/net/ieee802154/socket.c b/net/ieee802154/socket.c
index 362457d..c5c1c7a 100644
--- a/net/ieee802154/socket.c
+++ b/net/ieee802154/socket.c
@@ -615,8 +615,10 @@ static int dgram_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 	struct sk_buff *skb;
 	struct ieee802154_mac_cb *cb;
 	struct dgram_sock *ro = dgram_sk(sk);
-	struct ieee802154_addr dst_addr;
+	struct ieee802154_addr dst_addr, src_addr;
 	DECLARE_SOCKADDR(struct sockaddr_ieee802154*, daddr, msg->msg_name);
+	bool connected, bound, want_ack, secen, secen_override, seclevel_override;
+	u8 seclevel;
 	int hlen, tlen;
 	int err;
 
@@ -625,8 +627,20 @@ static int dgram_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 		return -EOPNOTSUPP;
 	}
 
+	lock_sock(sk);
+	connected = ro->connected;
+	dst_addr = ro->dst_addr;
+	bound = ro->bound;
+	src_addr = ro->src_addr;
+	want_ack = ro->want_ack;
+	secen = ro->secen;
+	secen_override = ro->secen_override;
+	seclevel = ro->seclevel;
+	seclevel_override = ro->seclevel_override;
+	release_sock(sk);
+
 	if (msg->msg_name) {
-		if (ro->connected)
+		if (connected)
 			return -EISCONN;
 		if (msg->msg_namelen < IEEE802154_MIN_NAMELEN)
 			return -EINVAL;
@@ -635,15 +649,14 @@ static int dgram_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 			return err;
 		ieee802154_addr_from_sa(&dst_addr, &daddr->addr);
 	} else {
-		if (!ro->connected)
+		if (!connected)
 			return -EDESTADDRREQ;
-		dst_addr = ro->dst_addr;
 	}
 
-	if (!ro->bound)
+	if (!bound)
 		dev = dev_getfirstbyhwtype(sock_net(sk), ARPHRD_IEEE802154);
 	else
-		dev = ieee802154_get_dev(sock_net(sk), &ro->src_addr);
+		dev = ieee802154_get_dev(sock_net(sk), &src_addr);
 
 	if (!dev) {
 		pr_debug("no dev\n");
@@ -673,14 +686,14 @@ static int dgram_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 
 	cb = mac_cb_init(skb);
 	cb->type = IEEE802154_FC_TYPE_DATA;
-	cb->ackreq = ro->want_ack;
-	cb->secen = ro->secen;
-	cb->secen_override = ro->secen_override;
-	cb->seclevel = ro->seclevel;
-	cb->seclevel_override = ro->seclevel_override;
+	cb->ackreq = want_ack;
+	cb->secen = secen;
+	cb->secen_override = secen_override;
+	cb->seclevel = seclevel;
+	cb->seclevel_override = seclevel_override;
 
 	err = wpan_dev_hard_header(skb, dev, &dst_addr,
-				   ro->bound ? &ro->src_addr : NULL, size);
+				   bound ? &src_addr : NULL, size);
 	if (err < 0)
 		goto out_skb;
 
-- 
2.53.0

