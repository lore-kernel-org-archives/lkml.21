Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029132;
	b=vYnxQpUWYCb3kk5LB1fgu9jxIRikxaN33/3AVFy+Rzg6pSO9jVe89vEY3vK6fm8Bejhh
	 pG64JFo4QL/BH6PGHPKbADrCEsc0IIXJfuxlJRPyrFrRHB/pHRsFdIdg77Vu3jJcPC5Tm
	 BHfc4G53g9SXmjdB9hgl7zI2n//qYRaqjxxBk31eA2ft6eSfyZWZK78Ls/VT1TFvw5RS0
	 loSxjGsk6jVcYM51JfTxYfEWx4ws9g8UgFEFpDB8EFBUFLjj6lim1krnx8oOHDwCSpRSh
	 Mjzz1U1sW6gelRVimLapbTHzUbBxuu5H87v1wJS/jID8BT8qMxMm3Z9gRRBiUEcw5yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029132;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Ad7JIBMHz80xKgCn4uz0RqCm+HV3PZ/4Kdm6JLG4lqU=;
	b=pi/+1N7EQIEpiaIEyEE31NpOuY/r14EhYCeUVuqU9lY9cR9pkPELX68aJt56PZYLdMC2
	 Q16xyZt/d2mjkMHqpm6h39Ron56uX0z+1sQKTgBgyp/34ssX9nsiUbexatRsbgGoSyD9d
	 zELkpNWO15idAz57TeZZX6/lKoLcPz6A4o38ngtoBTAp8KMZEvQBLGmeG/OjmQS7X7j3F
	 ecuXPSQHYFpK8yy+e86uvFjkzJsFQH9pHVifHxu3qlf1/dGKmD0psbZoIMwpHx23q+xdi
	 XWFijjtUdVvR/jG3DpLW10DO0pEB48A+8TP4PbzRBYIA/bPS+nPL/yXzZOP4Knlo3Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PRYbDq7C;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2295F606A31C;
	Mon, 30 Nov 2026 08:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2295F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PRYbDq7C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ad
	7JIBMHz80xKgCn4uz0RqCm+HV3PZ/4Kdm6JLG4lqU=; b=PRYbDq7CsDF+r1bUjz
	dOgtPkY9jtMh1yDIYA+uxbcLBM0DB60Ut5vojfoua8Gk5bzwu7qULDbodsw6C5lK
	1+XE0DRv3+2oHzsEkTHQrOGDjWSflzjSZRbgVkxde9zAMCv62xST7SXhwQvJXblV
	ODhm6zT7EVn+g21LGlSb2kZzw=
Received: from colol4bi5.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3n4OnOg1rwYv1LQ--.23636S2;
	Mon, 30 Nov 2026 16:58:16 +0800 (CST)
From: Binbin Deng <18983559317@163.com>
To: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Binbin Deng <18983559317@163.com>
Subject: [PATCH v1] net: amt: store tunnel->key before adding tunnel to tunnel_list
Date: Mon, 30 Nov 2026 16:58:14 +0800
Message-ID: <20261130085814.152931-1-18983559317@163.com>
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
X-CM-TRANSID:_____wD3n4OnOg1rwYv1LQ--.23636S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF1rAr1xJFy3XryfWw18uFg_yoW5JFy8pF
	WkGrZ0yr4ktFs8Xw4xZFyUGa40934ftasrCF93CrWxZa90va92vayUtFy8WF4DCrWkAw1S
	yF1UJr47Grn8ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piLF4tUUUUU=
X-CM-SenderInfo: jprymmytvvmjmrxbiqqrwthudrp/xtbC3wjWumsNOqgdwwAA3R

amt_request_handler() publishes a newly created tunnel with
list_add_tail_rcu(&tunnel->list, &amt->tunnel_list) and only afterwards
stores tunnel->key = amt->key.

The lockless lookup at the top of the same function walks
amt->tunnel_list without holding amt->lock, so a concurrent Request
from the same source address can find the just-published tunnel, jump
to the send label and read tunnel->key through siphash_3u32() while the
creating CPU is still storing it. The Membership Query response is then
MACed with a partially stored (e.g. all zero) key, and the plain
16-byte store races the lockless 8-byte load.

BUG: KCSAN: data-race in amt_rcv / siphash_3u32
write to 0xffff888102618098 of 16 bytes by interrupt on cpu 0:
 amt_rcv+0x2218/0x3ca0
 udp_queue_rcv_one_skb+0x48c/0x640
 udp_queue_rcv_skb+0x112/0x4e0
 udp_rcv+0x900/0x1020
 ip_protocol_deliver_rcu+0x104/0x220
 ip_local_deliver+0xad/0x1c0
 ip_rcv+0x1aa/0x1d0
 __netif_receive_skb+0x19/0xa0
read to 0xffff8881026270a0 of 8 bytes by interrupt on cpu 1:
 siphash_3u32+0x24/0x220
 amt_rcv+0x1812/0x3c90
 udp_queue_rcv_one_skb+0x48c/0x640
 udp_rcv+0x900/0x1020 ...

Trigger environment: x86_64 QEMU/KVM guest, -smp 4, kernel built with
CONFIG_KCSAN=y. An AMT relay (amt0, mode relay, local 10.1.0.1, UDP
port 2268) with a veth uplink, and two sender threads on different CPUs
emitting 8-byte AMT Request datagrams (type 3) to UDP port 2268 while
rotating through the same set of source addresses, so that the request
creating a new tunnel always races concurrent requests matching it.

Fix by storing tunnel->key before the RCU publication.

Fixes: cbc21dc1cfe9 ("amt: add data plane of amt interface")
Signed-off-by: Binbin Deng <18983559317@163.com>
---
 drivers/net/amt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index bddc24e1856d..51125c85d135 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -2752,8 +2752,8 @@ static bool amt_request_handler(struct amt_dev *amt, struct sk_buff *skb)
 
 	INIT_DELAYED_WORK(&tunnel->gc_wq, amt_tunnel_expire);
 
-	list_add_tail_rcu(&tunnel->list, &amt->tunnel_list);
 	tunnel->key = amt->key;
+	list_add_tail_rcu(&tunnel->list, &amt->tunnel_list);
 	__amt_update_relay_status(tunnel, AMT_STATUS_RECEIVED_REQUEST, true);
 	amt->nr_tunnels++;
 	mod_delayed_work(amt_wq, &tunnel->gc_wq,
-- 
2.43.0

