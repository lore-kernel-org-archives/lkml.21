Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679420;
	b=AdKnnW0i0AmjyI4LI+Yr2bKK25uBsI7tG/wRCZhYndVS9hB1256AJONhd8ecM3uXcL6G
	 IwRIJ9xzeDyEZjlzw5P+NGt7Ef+o+6b/cXh30/nYM5gYsLbHyI3qoM/kcOLPgdQjjgYDs
	 bSRIRBTRmmQEQogQgyBGPkVx/VCGz9dBEw9DEnucDLqzyf3vyLoft++s3cj4Uid6hfUyj
	 dI9RP0K1B1wAnaYdOzzK53sL/ggWdMOyFjy4liDbxiJfbnpttM7j91B0ZzafRxu7BIpJ0
	 oSnaV9rnbIHLobqzJNTfStY+KcHEKHRRWXX4hI5I44BEfGXwhswLzbHmG5AZXioN7xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KyVfqZbRjaGabBZ5h+OyhVKvoyIyNO8iL8U8VRPQSiQ=;
	b=IvJcezleMStMnOa5b3e+O2wcCtXVatb8XwqucUFw/apcAA4+uS3yJSgUcLy9ft06c2xd
	 j3plFIIh8K9Aufj1T//3LBfC109csN1xTmtGoYJzRJ3Q5uSulKAsJHiCxAOrwkemznh6X
	 LpNm7iHwYwC63Qy5W3k6JlhFrsJx66qk5xnMkoHKMO1ZyXzt+oTrEBZ7GO0AcdbOu7zu/
	 Q+X+OhA2LyppaHvUPgbsYp9mVqTsxw/07WQUDmwRxB1WBGjJmW9jDQkPAdq4ArEoSoFgL
	 HHXDmu1MhsenXKoJSy9D7AF3VZ04+ih3JWr1wmIexmoKE/ysu4nbj0wS6EB2PTVrtyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSoegtT1;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE7AE606A695
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE7AE606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSoegtT1
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4af52002471so2294445e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:36:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679418; x=1797284218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KyVfqZbRjaGabBZ5h+OyhVKvoyIyNO8iL8U8VRPQSiQ=;
        b=hSoegtT1UNRKyl6llGZB5p0ue/ecHPpZrDNnasTjFgTR9jyHwkNB6f+hu1CDHkrZ5t
         X7UB7L+iNMPPvECIZgf817DkxcYzxMdc1gZHJPsc4nh/sRH+6qnwjBVtXgwT1W/68zDv
         /a3Wz7nPC6LeO/XBcf/N//9fKRHZGTFjacCI7dY8RPqGxjey7W6RN2PvUHlk168OepDe
         5Rt5cREPkx/ip57DiH5hkKXd9VOErsWN4mVBrbP/mKiqDWkZq3gu3/IQlaB6ddDrKw8P
         10pTUda9XV08OV0s8x9/Yh+SyqZ73Ui92mHIhgH91GP9gIKpQ9eGxUr3JeycKymF9dYs
         R+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679418; x=1797284218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KyVfqZbRjaGabBZ5h+OyhVKvoyIyNO8iL8U8VRPQSiQ=;
        b=aQG8UvlzDi2AS4qXAvqGVfre0WGxS+VDG7K3HofvGNhFqnF4Htxj8W+cz9vWPhJ7fe
         hV7kDD4lKKls0ouQwPEBjg6pM7iUxLVaiDvQ3nxJixU/PgTk174YkuHh+QsamHv15nv/
         QZGxFKfjQdyAmyJVicCnGu2vUhndh2qg6x5fuKlywz8Ec6OeAt6h7A348LlscPcYCe84
         6FNRtLjLxSFSk6OXvstu249xJxLncEiJ1FliCaz6OndZjiYZv7uL/zAm92tOmqEEOqmJ
         2qvDUsR0R6sSvuVcq0G7JUeiKg3qmiVrr9Lq0XcTnwZhFsdzQZYmli7DKein4YuBtlbH
         YoNw==
X-Forwarded-Encrypted: i=1; AL+hErHUenKth7ZXw/fHadrmVbfZR55sqstE/mQkrPw5n1ZWigw8o7zLkkF8iKjkDcFuA0MzdtWBmz2uFdVJxpc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vuCnCnhGqNrhhL22iRPONqUi8sl4NI/zWBJ08FGDdjVBDhYoH
	/cRj3u7UCkn/El5Z6NIlr/qSAjCU+QSRLKHtMq224E8H/59tQqWuyvCK
X-Gm-Gg: AZFdTZeNCKNiAo2kKvyXasH9p15shLzXUMpI7J2K+YGhPq4UUR4hgWwt6KjAlIP5pH4
	qMNyVqnB16tU5LXgkGK+UcaBXLXG66eux4bYU9FPRRnBv9jzbkQi75PaQXc+jJewhWFuMQ2lVlu
	KqUg5a8mfkxMCl9IbRoTcZXBiMN+StazrTUV1+Q/C4LfwMUbIxVxxqG8TD47G0wGi95ohjPMZhy
	bDqYrK3rrNCU5zzhLq24O8tNu0EFs+TASs8dNadaVwD43unZpQ8dc1XB2rWpSmeRFxGk4s3lVQ5
	0zjhwZ1J4CIDw6Zif6tD2oSDrA8EFcKdsmJtgOfVZy/edjwO79rn/FjHdqG2vyDfyuRhIbkoTLf
	kiU23zL9pfDjy9hxhiaQvkZm1z8gUzNE/ONJzTPF6TsqpCN6K3BDoUQWKL7RvMOmOqAkrKsYiVm
	hi88Hfj/RorP08Ela4GaCItRH+pGisARzOzrKWOBInhejt9mhGMnefftQ1Pz+AoD3BzLxk75Sn7
	q1uhL6WKqZS4olFORC9jBP8vx9bvxBka2DHvxBPyViwq6yrt2xCJ6+SKMyWm7WoM79RlMn1pKlD
	Zckmbaq/q2uM/4O/DEOMVsZx7AURuNpwCFwOLyaK3EgvZHQCRTwBEL7Lhjglpbfl3dmLRZe+0Pp
	SCNHcrwcO3Gb0gH1okNB+rvFBzDsUB3WX4r7/KUi9djCzMWN7bdFYG3Z/DPMON30sVz+57cc13Y
	geoWu8xg==
X-Received: by 2002:a05:600c:5707:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bbf101f084mr121633065e9.0.1796679417946;
        Mon, 07 Dec 2026 13:36:57 -0800 (PST)
Received: from L-022584.energy.envision.com (dynamic-077-012-155-244.77.12.pool.telefonica.de. [77.12.155.244])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06b4de3asm17951305e9.0.2026.12.07.13.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:36:57 -0800 (PST)
From: Xin Xie <xiexinet@gmail.com>
To: netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	shuah@kernel.org,
	kees@kernel.org,
	petr.wozniak@gmail.com,
	qingfang.deng@linux.dev,
	fmaurer@redhat.com,
	luka.gejak@linux.dev,
	bigeasy@linutronix.de,
	xiaoliang.yang_1@nxp.com,
	skhawaja@google.com,
	liuhangbin@gmail.com,
	stable@vger.kernel.org,
	sdf.kernel@gmail.com,
	xiexinet@gmail.com,
	lukma@denx.de,
	fmancera@suse.de,
	danishanwar@ti.com,
	syzbot+fbf74291c3b7e753b481@syzkaller.appspotmail.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-rt-devel@lists.linux.dev,
	richardcochran@gmail.com
Subject: [PATCH net v11 2/3] net: hsr: detect transmit recursion
Date: Mon,  7 Dec 2026 22:36:50 +0100
Message-ID: <20261207213652.1989-3-xiexinet@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207213652.1989-1-xiexinet@gmail.com>
References: <20261207213652.1989-1-xiexinet@gmail.com>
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

Master TX, interlink input and both supervision senders hand each frame
to the ports with the device's seqnr_lock held, so that the frames leave
in the order of their sequence numbers. If a port's transmit path leads
back into an HSR/PRP device in the same call chain, that device takes a
seqnr_lock while this one is held. The core does not catch it: the HSR
master is lltx, and one level of nesting is within the transmit
recursion limit.

syzbot reported this with an HSR device whose slave is a bridge, and
that bridge has the master of a second HSR device as a port. The first
device sends its supervision frames with its seqnr_lock held; the
bridge floods them to the second master, whose hsr_dev_xmit() takes
the seqnr_lock of that device. Lockdep reports recursive locking of the
same lock class; the two devices do not deadlock:

  WARNING: possible recursive locking detected
  ...
   hsr_dev_xmit+0x18a/0x210 net/hsr/hsr_device.c:234
   ...
   br_dev_xmit+0x1202/0x1b40
   ...
   hsr_forward_skb+0x171c/0x2ac0 net/hsr/hsr_forward.c:728
   send_hsr_supervision_frame+0x63b/0xcc0 net/hsr/hsr_device.c:351
   hsr_announce+0x1f8/0x3a0 net/hsr/hsr_device.c:408

When the frame comes back into the same device, for example through a
tc redirect from a port's egress to the master, the same lock is taken
again and the CPU deadlocks.

Mark the locked section in the per-CPU struct netdev_xmit, per task on
PREEMPT_RT, as the core does for its transmit recursion counter, and
take seqnr_lock only while the mark is clear. The mark is read and set
with bottom halves disabled. A frame that arrives while it is set is
dropped, counted once on its entry device and reported with a
rate-limited message; userspace can set this up, so there is no WARN.
LAN A/B input takes no lock and is not affected.

The mark is shared by all HSR/PRP devices. While one device is in its
locked section, any frame arriving at the master TX or interlink input
of an HSR/PRP device in the same call chain is dropped, whatever
produced it, for example a frame queued earlier on a qdisc of a second
master and dequeued in that chain.

Reported-by: syzbot+fbf74291c3b7e753b481@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=fbf74291c3b7e753b481
Fixes: 06afd2c31d33 ("hsr: Synchronize sending frames to have always incremented outgoing seq nr.")
Fixes: 430d67bdcb04 ("net: hsr: Use the seqnr lock for frames received via interlink port.")
Suggested-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Xin Xie <xiexinet@gmail.com>
---
Integration with net-next: Sebastian's pending series "hsr: Allow to
send packets on specific port and pass the timestamp" (v14) keeps
seqnr_lock in hsr_dev_xmit() and in the interlink path of
hsr_handle_frame(); with the previous patch's resolution both call
hsr_forward_input() instead, so this patch has no lock to replace
there. With both series:
- in the two supervision senders, keep his four-argument
  hsr_forward_skb() calls between hsr_seqnr_lock() and
  hsr_seqnr_unlock();
- in hsr_forward_frame(), pass req_tx_port and has_hsr_header to
  hsr_forward_skb() on both paths.
Checked: on net-next a16891a6c2f7 with his v14 applied, this series with
the resolution builds without warnings, and on a lockdep kernel
hsr_ptp.sh, the two tests of patch 3 and the existing hsr selftests
pass.

 include/linux/netdevice_xmit.h |  3 ++
 net/hsr/hsr_device.c           | 18 ++++---
 net/hsr/hsr_forward.c          | 87 +++++++++++++++++++++++++++-------
 net/hsr/hsr_forward.h          |  3 ++
 4 files changed, 88 insertions(+), 23 deletions(-)

diff --git a/include/linux/netdevice_xmit.h b/include/linux/netdevice_xmit.h
index 286ae5a6101e..dbfbf5260e51 100644
--- a/include/linux/netdevice_xmit.h
+++ b/include/linux/netdevice_xmit.h
@@ -21,6 +21,9 @@ struct netdev_xmit {
 #if IS_ENABLED(CONFIG_NETFILTER)
 	u8 nf_xmit_skb_recursion;
 #endif
+#if IS_ENABLED(CONFIG_HSR)
+	u8 hsr_xmit_busy;
+#endif
 };
 
 #endif
diff --git a/net/hsr/hsr_device.c b/net/hsr/hsr_device.c
index 2521a72280ac..a3c53ef0fc7c 100644
--- a/net/hsr/hsr_device.c
+++ b/net/hsr/hsr_device.c
@@ -325,7 +325,10 @@ static void send_hsr_supervision_frame(struct hsr_port *port,
 	set_hsr_stag_HSR_ver(hsr_stag, hsr->prot_version);
 
 	/* From HSRv1 on we have separate supervision sequence numbers. */
-	spin_lock_bh(&hsr->seqnr_lock);
+	if (!hsr_seqnr_lock(hsr)) {
+		hsr_drop_nested(skb, port);
+		return;
+	}
 	if (hsr->prot_version > 0) {
 		hsr_stag->sequence_nr = htons(hsr->sup_sequence_nr);
 		hsr->sup_sequence_nr++;
@@ -355,12 +358,12 @@ static void send_hsr_supervision_frame(struct hsr_port *port,
 	}
 
 	if (skb_put_padto(skb, ETH_ZLEN)) {
-		spin_unlock_bh(&hsr->seqnr_lock);
+		hsr_seqnr_unlock(hsr);
 		return;
 	}
 
 	hsr_forward_skb(skb, port);
-	spin_unlock_bh(&hsr->seqnr_lock);
+	hsr_seqnr_unlock(hsr);
 	return;
 }
 
@@ -396,7 +399,10 @@ static void send_prp_supervision_frame(struct hsr_port *master,
 	set_hsr_stag_HSR_ver(hsr_stag, (hsr->prot_version ? 1 : 0));
 
 	/* From HSRv1 on we have separate supervision sequence numbers. */
-	spin_lock_bh(&hsr->seqnr_lock);
+	if (!hsr_seqnr_lock(hsr)) {
+		hsr_drop_nested(skb, master);
+		return;
+	}
 	hsr_stag->sequence_nr = htons(hsr->sup_sequence_nr);
 	hsr->sup_sequence_nr++;
 	hsr_stag->tlv.HSR_TLV_type = PRP_TLV_LIFE_CHECK_DD;
@@ -423,12 +429,12 @@ static void send_prp_supervision_frame(struct hsr_port *master,
 	}
 
 	if (skb_put_padto(skb, ETH_ZLEN)) {
-		spin_unlock_bh(&hsr->seqnr_lock);
+		hsr_seqnr_unlock(hsr);
 		return;
 	}
 
 	hsr_forward_skb(skb, master);
-	spin_unlock_bh(&hsr->seqnr_lock);
+	hsr_seqnr_unlock(hsr);
 }
 
 /* Announce (supervision frame) timer function
diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
index de820b8e2100..2860fb7fcc2e 100644
--- a/net/hsr/hsr_forward.c
+++ b/net/hsr/hsr_forward.c
@@ -798,6 +798,64 @@ void hsr_forward_skb(struct sk_buff *skb, struct hsr_port *port)
 	kfree_skb(skb);
 }
 
+/* One count per dropped input on its entry device. */
+static void hsr_entry_drop_stat(struct hsr_port *port)
+{
+	if (port->type == HSR_PT_MASTER)
+		dev_core_stats_tx_dropped_inc(port->dev);
+	else
+		dev_core_stats_rx_dropped_inc(port->dev);
+}
+
+/* seqnr_lock is held while a numbered frame is handed to the ports.
+ * A port's transmit path can lead back into an HSR/PRP device in the
+ * same call chain, for example through a tc redirect. That device
+ * would take a seqnr_lock under this one: its own again, or a second
+ * device's in an order another CPU may take the other way round. Mark
+ * the section per CPU, per task on PREEMPT_RT, and never enter it
+ * twice.
+ */
+static u8 *hsr_xmit_busy(void)
+{
+#ifdef CONFIG_PREEMPT_RT
+	return &current->net_xmit.hsr_xmit_busy;
+#else
+	return this_cpu_ptr(&softnet_data.xmit.hsr_xmit_busy);
+#endif
+}
+
+/* Returns false, without the lock, when called from inside the section. */
+bool hsr_seqnr_lock(struct hsr_priv *hsr)
+{
+	u8 *busy;
+
+	local_bh_disable();
+	busy = hsr_xmit_busy();
+	if (unlikely(*busy)) {
+		local_bh_enable();
+		return false;
+	}
+	*busy = 1;
+	spin_lock(&hsr->seqnr_lock);
+	return true;
+}
+
+void hsr_seqnr_unlock(struct hsr_priv *hsr)
+{
+	spin_unlock(&hsr->seqnr_lock);
+	*hsr_xmit_busy() = 0;
+	local_bh_enable();
+}
+
+/* Free a frame refused by hsr_seqnr_lock(); one count on its entry device. */
+void hsr_drop_nested(struct sk_buff *skb, struct hsr_port *port)
+{
+	net_warn_ratelimited("%s: frame re-entered HSR/PRP transmit, dropped\n",
+			     netdev_name(port->dev));
+	hsr_entry_drop_stat(port);
+	kfree_skb(skb);
+}
+
 /* Master TX and interlink RX are numbered locally: number and submit
  * one frame at a time under seqnr_lock, as before. LAN A/B input
  * is not numbered here and needs no lock.
@@ -805,23 +863,18 @@ void hsr_forward_skb(struct sk_buff *skb, struct hsr_port *port)
 static void hsr_forward_frame(struct sk_buff *skb, struct hsr_port *port)
 {
 	struct hsr_priv *hsr = port->hsr;
-	bool numbered = port->type == HSR_PT_MASTER ||
-			port->type == HSR_PT_INTERLINK;
 
-	if (numbered)
-		spin_lock_bh(&hsr->seqnr_lock);
-	hsr_forward_skb(skb, port);
-	if (numbered)
-		spin_unlock_bh(&hsr->seqnr_lock);
-}
+	if (port->type != HSR_PT_MASTER && port->type != HSR_PT_INTERLINK) {
+		hsr_forward_skb(skb, port);
+		return;
+	}
 
-/* One count per rejected GSO input on its entry device. */
-static void hsr_gso_drop_stat(struct hsr_port *port)
-{
-	if (port->type == HSR_PT_MASTER)
-		dev_core_stats_tx_dropped_inc(port->dev);
-	else
-		dev_core_stats_rx_dropped_inc(port->dev);
+	if (!hsr_seqnr_lock(hsr)) {
+		hsr_drop_nested(skb, port);
+		return;
+	}
+	hsr_forward_skb(skb, port);
+	hsr_seqnr_unlock(hsr);
 }
 
 /* Return the inner EtherType using the core's bounded 802.1Q/802.1AD
@@ -931,7 +984,7 @@ void hsr_forward_input(struct sk_buff *skb, struct hsr_port *port)
 	 */
 	skb = skb_share_check(skb, GFP_ATOMIC);
 	if (!skb) {
-		hsr_gso_drop_stat(port);
+		hsr_entry_drop_stat(port);
 		return;
 	}
 	if (skb_cow_head(skb, 0))
@@ -953,6 +1006,6 @@ void hsr_forward_input(struct sk_buff *skb, struct hsr_port *port)
 	return;
 
 drop:
-	hsr_gso_drop_stat(port);
+	hsr_entry_drop_stat(port);
 	kfree_skb(skb);
 }
diff --git a/net/hsr/hsr_forward.h b/net/hsr/hsr_forward.h
index ec08c4330259..a7f041eea60a 100644
--- a/net/hsr/hsr_forward.h
+++ b/net/hsr/hsr_forward.h
@@ -15,6 +15,9 @@
 
 void hsr_forward_skb(struct sk_buff *skb, struct hsr_port *port);
 void hsr_forward_input(struct sk_buff *skb, struct hsr_port *port);
+bool hsr_seqnr_lock(struct hsr_priv *hsr);
+void hsr_seqnr_unlock(struct hsr_priv *hsr);
+void hsr_drop_nested(struct sk_buff *skb, struct hsr_port *port);
 struct sk_buff *prp_create_tagged_frame(struct hsr_frame_info *frame,
 					struct hsr_port *port);
 struct sk_buff *hsr_create_tagged_frame(struct hsr_frame_info *frame,
-- 
2.53.0

