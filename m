Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639098;
	b=qmX1d7/ZNt8ofO8m06FNh5BiRZ/gHhRaHeMydIfZRoYOV1yV9vjXcEbjdBsOty0/NzNX
	 B1EzGhtfWBkkGJmBSAweeDifH3hWoVMN3cH4r6lFZ/rV9W0Z3SIT/1tW9tKD72ozVQ5v4
	 6VnPTj0DSSXDjQOdDKGsFilg5q0sb9DChxVW2tsUbxU2exEdI0l0EU/0aInXLz6/B62zr
	 RbrhvA1IB6Q6fz5hCQ07+CaWb5Clr1DNSIoQ8tzADhnIkJ+6Xc+cLHSeFtj+IQVRVFMx6
	 PIh9z+4+Qwbf1Ja12B9NO4sCa+gtcD0RAC4RSd4e80Q9dXWTkXEQJ7jyc6ScJePc2eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639098;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/YXVgkoHMmDfcmVYnd3cBEmLukh2pF4ldWRmOnB5Wcg=;
	b=rTwH3rwsvOyOLoFKlhSCv2QnoBsDw3+8KIaRhLyNEJXfqQGKZp7E2p00t9juUv3/7mIS
	 bIoyKr/6RkXGOKbbX1zfv31WBZkg7upjD3tLtGOo5jsZDq7to5KApEqm6aMheH0pXEYGT
	 tjGA4h61H4i+AS19DHL29nXE82/giIbTk1zopTWixyhtS33LUMQeFPHlHqNHX8IO1u58T
	 QHDHj/Kf+B3EExQ12zXTXaYCicrY3nV194umL0Z3fgtOgvtC++dMbnk14FSD2R+Z6z9rX
	 0VUvKl5yF4oxoi3jgem9YlYaYH2WIkYGg80aJyUMmipcN7S07lsgSKrTzfYOD0wYMnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GVN2n7Zt;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD89606A682;
	Wed, 30 Dec 2026 13:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD89606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GVN2n7Zt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/Y
	XVgkoHMmDfcmVYnd3cBEmLukh2pF4ldWRmOnB5Wcg=; b=GVN2n7ZtojVmjm0+LB
	sCaAkDyoimobkFc7H4liDg8J5GcVYPzLkmQXA8uljqHDDLnG42Cnw4uCLOS8YEQB
	Y46OuBIrRQ9folB8evkkaIWhMAjQYc2ftD1KA7Vb2UCO2KuwnW65o6Ft9uGPT0EM
	mKbbPvMRf1z4BQpS61qyO7db8=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wA3P5jYDTVrRYrGRQ--.49276S2;
	Wed, 30 Dec 2026 21:57:44 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Samuel Mendoza-Jonas <sam@mendozajonas.com>,
	Paul Fertser <fercerpav@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net/ncsi: fix channel_queue double-add race in CR AEN handler
Date: Wed, 30 Dec 2026 21:57:43 +0800
Message-ID: <20261230135743.2651487-1-junlin_0118@163.com>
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
X-CM-TRANSID:_____wA3P5jYDTVrRYrGRQ--.49276S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFyDZF1ftF4xGFy5Wr18AFb_yoW5Gw4fpr
	WkJay5Kw48Zas8WFZ7tw4rWr4fZ3Z5Xw42krZ3tw48A3W8Jw13CFyrKayj9FW5AFZ7CFsY
	gr4UXFZ2kr4DJaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j6Ap8UUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC3BmhNWs1DdkFzgAA3Q

ncsi_aen_handler_cr() drops nc->lock after checking list_empty(&nc->link)
and nc->state, then stops the channel monitor. Later it takes only
ndp->lock and calls list_add_tail_rcu(&nc->link, &ndp->channel_queue)
unconditionally. Another CR AEN or state transition in that gap can
double-queue nc or call ncsi_process_next_channel() mid-transition,
corrupting channel_queue or active_channel state.

Keep nc->state as NCSI_CHANNEL_ACTIVE while stopping the monitor (no
spurious monitor-state warnings) and drop the redundant
NCSI_CHANNEL_INVISIBLE store. Take nc->lock and ndp->lock in the same
order as ncsi_choose_active_channel(). Recheck list_empty(&nc->link),
nc->state == NCSI_CHANNEL_ACTIVE, and !nc->monitor.enabled before
queuing the channel and clearing NCSI_MODE_TX_ENABLE.

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 7a82ecf4cfb8 ("net/ncsi: NCSI AEN packet handler")
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 net/ncsi/ncsi-aen.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/net/ncsi/ncsi-aen.c b/net/ncsi/ncsi-aen.c
index 040a31557201..a83faddd6a79 100644
--- a/net/ncsi/ncsi-aen.c
+++ b/net/ncsi/ncsi-aen.c
@@ -140,8 +140,8 @@ static int ncsi_aen_handler_lsc(struct ncsi_dev_priv *ndp,
 static int ncsi_aen_handler_cr(struct ncsi_dev_priv *ndp,
 			       struct ncsi_aen_pkt_hdr *h)
 {
+	unsigned long flags, cflags;
 	struct ncsi_channel *nc;
-	unsigned long flags;
 
 	/* Find the NCSI channel */
 	ncsi_find_package_and_channel(ndp, h->common.channel, NULL, &nc);
@@ -157,15 +157,21 @@ static int ncsi_aen_handler_cr(struct ncsi_dev_priv *ndp,
 	spin_unlock_irqrestore(&nc->lock, flags);
 
 	ncsi_stop_channel_monitor(nc);
-	spin_lock_irqsave(&nc->lock, flags);
-	nc->state = NCSI_CHANNEL_INVISIBLE;
-	spin_unlock_irqrestore(&nc->lock, flags);
 
+	spin_lock_irqsave(&nc->lock, cflags);
 	spin_lock_irqsave(&ndp->lock, flags);
+	if (!list_empty(&nc->link) ||
+	    nc->state != NCSI_CHANNEL_ACTIVE ||
+	    nc->monitor.enabled) {
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		spin_unlock_irqrestore(&nc->lock, cflags);
+		return 0;
+	}
 	nc->state = NCSI_CHANNEL_INACTIVE;
 	list_add_tail_rcu(&nc->link, &ndp->channel_queue);
 	spin_unlock_irqrestore(&ndp->lock, flags);
 	nc->modes[NCSI_MODE_TX_ENABLE].enable = 0;
+	spin_unlock_irqrestore(&nc->lock, cflags);
 
 	return ncsi_process_next_channel(ndp);
 }

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

