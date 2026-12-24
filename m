Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115669;
	b=r+YV2HemPyB6bvR5G9gGP+SmL4+iAExGOjCUqCnpVD3UGtqmdsIovujHKcYEAs+mIiN6
	 iPWTDpzPyKghN/VU5XNI0GnFXWO6NvdE/C8Y2e60LOTD+BqiSWPv1nro5sVVPqayZ64gS
	 bCekjQJU98OUg07QOrKymR4ZGbk+TnJUDto8sN7WsaWF+ZRKPmYlEAswbSJZmzxGVNUi3
	 aRAX0xODGYON0Mh6hdC3uKFMzg9pJpITORasQSlXPf771JhZOMTFjHCTMdPsnchdhZo2S
	 CMFsok1KYTxcvkHevd1OG6NjloujsvMugUIZINgXgwkBjk4P0WnxKD4ho1+ZXN5k1xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115669;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Xp493pbbUOxFjNn+Twu6G4P3WA+tHAt5JJFb37GZnL0=;
	b=fHYU7tO4qVIAfQUsKlSG4RujaBtWwc/HH9j4QoknDR1kNGliEZ8iaiMtans/zv0Psyfw
	 Q+9+P2DwyI6emHkAHG3krZ2xGcq2fOX+lHzBG8jxf17C6PNd9GfMBp/miREjvipkTcFEX
	 hAI/AwmhYMLflyM9zt/q1CduytAXOZ1VsvyzTFkR4vRckZT9iVSLl2RVgAGhH2EOTlXIA
	 4HQJjXVEGxt/reExkQ8I+IaoxhKLIEKB1ap5yFDFMBObnGzco9x+eUiPgmy8i8TqmbIhq
	 2/cSV3mDEVjXx0i/Zh8trSCX5pjN2ityAO6QP4fZ4+khCsgjEFn3qjKyGiwFZSadvFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=dSMR4s7t;
	arc=none smtp.remote-ip=117.135.210.7
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD37606A31A;
	Thu, 24 Dec 2026 12:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=dSMR4s7t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Xp
	493pbbUOxFjNn+Twu6G4P3WA+tHAt5JJFb37GZnL0=; b=dSMR4s7t1KyFcetGcR
	8y+1ffk72GsB2cA9GJ4U0ig08eYnx72XQ9HzHPhJHjy8L5OgGQer0rlywvkGWab3
	oYRIZjfem8C6kA/Xbznt8csqcLnwER4JelXyLoNz1BL3uagldcF9z9a6OI8ieM6B
	9PuUgk9Aykxg2r9IW51xtsTTc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDnb6sUES1rthODCg--.49092S2;
	Thu, 24 Dec 2026 20:33:25 +0800 (CST)
From: wangsinggg@126.com
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowang@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	wangsong <wangsong01@kylinos.cn>
Subject: [PATCH] virtio-net: remove redundant ctx array in virtnet_find_vqs()
Date: Thu, 24 Dec 2026 20:33:06 +0800
Message-Id: <20261224123306.848057-1-wangsinggg@126.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wDnb6sUES1rthODCg--.49092S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr1DXFyDZw15Cw15tr47urg_yoW8CFWrpa
	1S934xKrWDJwnrXayDGF4agF1avanFyw17GrW2vwn5Ars8JryYvFy8Kw1jvFnFyFZ3Ar1I
	gr18t345JanF9rJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jGksgUUUUU=
X-CM-SenderInfo: 5zdqw25lqjwwa6rslhhfrp/xtbBoxVvjWstERUlvAAA3P

From: wangsong <wangsong01@kylinos.cn>

The ctx array is never populated or read element-wise; it is only
used as a non-NULL flag to decide whether to set vqs_info[].ctx for
the RX queues. This is a leftover from the old find_vqs API which
took a per-queue ctx array.

Replace it with a stack bool to remove the pointless allocation, its
-ENOMEM failure path and the err_ctx label.

No functional change intended.

Signed-off-by: wangsong <wangsong01@kylinos.cn>
---
 drivers/net/virtio_net.c | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index f4adcfee7..2b79dc06b 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -6409,7 +6409,7 @@ static int virtnet_find_vqs(struct virtnet_info *vi)
 	struct virtqueue **vqs;
 	int ret = -ENOMEM;
 	int total_vqs;
-	bool *ctx;
+	bool use_ctx = vi->mergeable_rx_bufs || !vi->big_packets;
 	u16 i;
 
 	/* We expect 1 RX virtqueue followed by 1 TX virtqueue, followed by
@@ -6426,13 +6426,6 @@ static int virtnet_find_vqs(struct virtnet_info *vi)
 	vqs_info = kzalloc_objs(*vqs_info, total_vqs);
 	if (!vqs_info)
 		goto err_vqs_info;
-	if (vi->mergeable_rx_bufs || !vi->big_packets) {
-		ctx = kzalloc_objs(*ctx, total_vqs);
-		if (!ctx)
-			goto err_ctx;
-	} else {
-		ctx = NULL;
-	}
 
 	/* Parameters for control virtqueue, if any */
 	if (vi->has_cvq) {
@@ -6447,7 +6440,7 @@ static int virtnet_find_vqs(struct virtnet_info *vi)
 		sprintf(vi->sq[i].name, "output.%u", i);
 		vqs_info[rxq2vq(i)].name = vi->rq[i].name;
 		vqs_info[txq2vq(i)].name = vi->sq[i].name;
-		if (ctx)
+		if (use_ctx)
 			vqs_info[rxq2vq(i)].ctx = true;
 	}
 
@@ -6469,8 +6462,6 @@ static int virtnet_find_vqs(struct virtnet_info *vi)
 	/* run here: ret == 0. */
 
 err_find:
-	kfree(ctx);
-err_ctx:
 	kfree(vqs_info);
 err_vqs_info:
 	kfree(vqs);
-- 
2.25.1

