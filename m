Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967977;
	b=5OHTXREozAm95i2i0NnxfSVui/CP2frJ2js3gc+E5Wd5YQSj86et2jxwzHsnwD3tiaL0
	 dNJyZ9qvz7yZxdbrcLuiR3fvVFj7b3Qlo2VrqQVOjxxTnmeY3AtJZJUHK8H0ADckyQ5Xb
	 pg1cqD3zsKoQRU8M0h1lba3bRQivktczZexMQ3yTRkUJZnyDcvkdLYIHFHaUnuNcYm9MM
	 tY6BA3nCbut2RrbzRr9EoyIet59dNaniaW1vVZCMC36MouSRzrPCuZQ9DDrS7P3bcbiBK
	 NY0vBRD0gkF7faY66FbVEVvJvFOWSGLiySYsPdYqbBcOM5XIsU9xCYV4e3k0XZDUY+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JUWOzepS19/AjdQABze7iuNUyWAEaa2Ai/3RqmWEEic=;
	b=iTFG9gr024AqGWYg+LjIQEG1E0KISZ9bDmSfEPgMa31hUm+ulIRRJlzdo10n3n383C/7
	 NI8iYpPIBqb/z8xS5bKWdl+6ZAYf2mjJXQZ1SSTb0s2txKn88nqzTzEfMyNVMrtW3HTn8
	 RnYQT7sbrSyXzV/bIettLYBu9CoFTx4bdXrLRuD0fHABtACJ/648wKvIiWrpk8/bnMzvh
	 DOuyN5uiFhtTNmgO2PMOP1QXmVStcJqhhHetu1sV1ET8/ppLlySNV9Ef5tTcS56xU6qsv
	 LqCiZ/Ua23v6FQd7DifaHl8rB3rPd1IDIdBjtF7LUgBSRcGfgk4il9eZFFHMzf5QhJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gQvD22Xv;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA3A606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA3A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gQvD22Xv
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso334827a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795967976; x=1796572776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JUWOzepS19/AjdQABze7iuNUyWAEaa2Ai/3RqmWEEic=;
        b=gQvD22XvMnl1AIesc/lgkFdBmOcTYJZni+hFU9dy6jNs4nLigfw2oKmX9lzECWa2wx
         4GmM0JneX5T2cEGZIIV2tMS5Jd8wdi5UHGOrg9Yx80HRLlSet4QxWqtnDyKd4CSkMjcj
         YK0gIyEn7rehHKBUlIRx46WnGfvlpNyVHO2DzbDlnUUun2RsKNufvbcVeXROh4vavkxL
         YoozSIKEAQtphyZ3qWYolO/2wtV5qgktLYNOvBI070OyMTXWnwbuiC7acOPdjUCOQzh7
         Q4HF20ewrj0ab2gzce0G7MjTm+J2AagEGAmGU1C5UPt96klY2x+AA8wyLIazvhiKGQ3/
         KHKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795967976; x=1796572776;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JUWOzepS19/AjdQABze7iuNUyWAEaa2Ai/3RqmWEEic=;
        b=v8XJdhg3DfA0FxRQUJ3+GAQki4adtF+HT66eit5y3yZrvK+v3Y2oEVEhWut+X3hD1i
         jJ1QRhW7zHeDuMBcuBshGQIUN4+qJZgGf3NPH+cHJqzIHdQ0qSgw3y22VVkIN3zNv/h6
         /0AZE6TBR7M7YSadWwAqm1hOxp3rS79ugyT9Fv5AF9OFFcdPf2h/9GKhXk1e72C/bcNc
         k6wYifraK/PqhOfd0OtF9y2FXQvC2W6aK0s5blix8zMxxb5qx4TgcXyb4wUkkS2sYYcf
         x5+XaOicxNXdGvH9+jMNR1Yf4c2G6dNRTwcmkTqM0s6/dyiFnnRyPROZ6EO5AUuzNS7z
         gHDA==
X-Forwarded-Encrypted: i=1; AL+hErEu+iourc4hq51i2oMOOM+Zh7/lnRVsG6WmDx2BYMAYTox4WGQS/nqBteJHjJ9YRQc7CI6BUHJl9Yq75/w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qt4l42Dtad/4sw3HGuoFrdYRx3uk2xFMRpoxmtRvf9mapfq64
	ISULQuyRWBNoMRuwE5siYAJORsKzJurOJ+qo2cehDyImOQP851zqEMlt
X-Gm-Gg: AZFdTZdponZSCIiPDWkZV+HFqVWikRYlhVKIwL8ilCFlmL1ltweTUwJImMFRWMZ8ibR
	NqMS6jGyMtXX0lWRv6RGDFFbxjvvrgI/2TnilOn0hF8Jx0ag7LmrT0M8/uIqLFf7G3H5qovbLP+
	6IDARsoabGjkWH7tqqf34dT3yW35rs7kqQKQhfXrr6lRK4KrCpB6nPcU6Qhgk05f+C9BM35yoSw
	ZNtormLDYoRro+PJKF4nCljoFL6XF3wP1aDO/q8GlvAmhM+5kbQ/GKdVClYo2MEwCmjNjOo0Ltf
	dA4YhyapKhBYF1mlXttHhIzJ4T7yp1IxbQP9Y0nllPH8j4ycJ2lptDQU8nmcfoAOO6U17vkAR9a
	kOe4murNmHdRX/dA1+cm7MYGaK8yDYfd6uh1dnOSmn/5/55hotKodgDDC55NhJc8yX2wvHOLwtA
	LXhV8+flB9WsyHSp2XeBl3mOA3A/N2X37JMfDV3BjNaRo8lq4V85k1hsPSjVNM9jOat8RHmD3ep
	4ejyt90s634nENKI3ecTKTVeh+8gQ17tGLRtnYInVQuYvcCiZUFp1rim5ET7Z/+/9SH6M+kBPFP
	TECSjKrSCa3BXIyxL9zGp9vT1ubDR2lY
X-Received: by 2002:a17:90b:3f0f:b0:3b3:ba43:54bf with SMTP id 98e67ed59e1d1-3b41c925a7amr38221080a91.27.1795967976216;
        Sun, 29 Nov 2026 07:59:36 -0800 (PST)
Received: from thangnn-ASUS.. ([2a09:bac5:d459:2e1e::498:15])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578d771sm49798860a91.1.2026.11.29.07.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:59:35 -0800 (PST)
From: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+fc3b1b923a16043b9d3c@syzkaller.appspotmail.com
Subject: [PATCH net] tap: don't take consumer_lock in tap_sock_destruct()
Date: Sun, 29 Nov 2026 22:59:30 +0700
Message-ID: <20261129155930.234768-1-ngocthang2710.1999@gmail.com>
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

tap_sock_destruct() runs when the last reference to the queue socket
is dropped. That is not necessarily tap_release(): skbs written to the
tap fd are charged to the socket, so the final sock_put() can come
from sock_wfree() anywhere in the transmit path, with BH disabled and
arbitrary locks held.

syzbot hit this with a macvtap -> veth -> mirred -> wireguard setup.
The wireguard tx worker sends the encrypted skb to a loopback endpoint
while holding peer->endpoint_lock (SOFTIRQ-safe). loopback_xmit()
orphans the skb, the tap socket goes away, and ptr_ring_cleanup()
takes q->ring.consumer_lock, which is SOFTIRQ-unsafe:

  WARNING: SOFTIRQ-safe -> SOFTIRQ-unsafe lock order detected
  ...
   tap_sock_destruct+0x40/0x3f8 drivers/net/tap.c:444
   __sk_free+0x264/0x328 net/core/sock.c:2459
   sock_wfree+0x234/0x6fc net/core/sock.c
   loopback_xmit+0x144/0x6cc drivers/net/loopback.c:81
   ...
   send4+0x8cc/0xcf4 drivers/net/wireguard/socket.c:85
   wg_socket_send_skb_to_peer+0xc0/0x19c drivers/net/wireguard/socket.c:174
   wg_packet_tx_worker+0x188/0x75c drivers/net/wireguard/send.c:276

The lock is not needed there. The refcount is zero and tap_put_queue()
has already unpublished the queue and waited for an RCU grace period,
so neither tap_handle_frame() nor a reader can touch the ring anymore.
Drain it with __ptr_ring_consume() and free it without locking.

Fixes: 362899b8725b ("macvtap: switch to use skb array")
Reported-by: syzbot+fc3b1b923a16043b9d3c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=fc3b1b923a16043b9d3c
Signed-off-by: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
---
Tested in QEMU (x86_64, PROVE_LOCKING) with the syzbot C reproducer:
without the patch the lockdep splat fires on the first run; with it,
3 boots x 3 reproducer runs are clean and debug_locks stays 1.

 drivers/net/tap.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/tap.c b/drivers/net/tap.c
index 2f19fb07bb2d4..bcb37679c5a1f 100644
--- a/drivers/net/tap.c
+++ b/drivers/net/tap.c
@@ -440,8 +440,14 @@ static void tap_sock_write_space(struct sock *sk)
 static void tap_sock_destruct(struct sock *sk)
 {
 	struct tap_queue *q = container_of(sk, struct tap_queue, sk);
+	struct sk_buff *skb;
 
-	ptr_ring_cleanup(&q->ring, __skb_array_destroy_skb);
+	/* Last reference is gone and the ring is private. This may run from
+	 * sock_wfree() in the xmit path, so don't take consumer_lock.
+	 */
+	while ((skb = __ptr_ring_consume(&q->ring)))
+		kfree_skb(skb);
+	ptr_ring_cleanup(&q->ring, NULL);
 }
 
 static int tap_open(struct inode *inode, struct file *file)
-- 
2.43.0

