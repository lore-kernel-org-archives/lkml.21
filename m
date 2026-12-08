Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697806;
	b=15U3cv4u5DWfNORAGzEG4NqsPTl1iJuPKM6MGluKut8K1pGyWaZ9e7pkflVq1SU6BaXh
	 +5W+eTBLMKrgIHmOj63gcr1RG8G8CFf1qzfN6T3Ji4gBVN6YFQ4pyPXj+GBPUc02pqojV
	 /Bmu5axas/f4uoHnMXdsehdZWSZfNlIK+q5i2SW7rCQKMa4jxSGNRRaWTj7qwYSkrJSxZ
	 OoyM3EHDq+Iae/JlNcfTD9QGoPCURMWGwii0ywQjnYv1laESozU9waRYQV9DVb2odz170
	 X+TYCYJ7A1TksPjgYC8RucfkAFupsNd9IwHxpi7B5m4+n8fn0B48KEcZQrPif8e+rCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ziF46zQYiBj2opNui5A7/4qyvEHOKljDXBcM3W6DYcw=;
	b=2ob2ccx/o+GWeEBTL1sxqR1J3JADJtRuZCHww4rbUNOYsGjVqpq50QBvO/f82R2kOoty
	 JKKz7T5MFckfRqt2tSZPiRfsHb3By6g7GblBrEGB9ZAiANHO3gK9CCUmg+QAf7Dzq0S49
	 3xGJhzZIKq76uHKOxTrga9uAfrLngBvh57+hwFe02KEkb7hKiAVnrb31iUtALbb5cJpRn
	 GcTUCowUKyDs56dRIFaPbVSFPmp8qRhkYFhQtn1+XvM1VVmGb8II3hrCdVCOGIRgOrLUE
	 jlO5mayUf6qaFlZ8QVirCe8E2B28WRvRCbNeU5cMUIOFH/Ia4b1jNaDXzi2tOHcYGEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aq4+guDL;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B8F2606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B8F2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aq4+guDL
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5e3f5d4b7so345566c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796697805; x=1797302605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ziF46zQYiBj2opNui5A7/4qyvEHOKljDXBcM3W6DYcw=;
        b=aq4+guDLJcbLTd9oM0LCbthega3fdU12PckRmcaP5nTNcX1RWDil9rKdJRcz4LMJvL
         I9kJG/7AJjzOTvBeUVBo9L7eCIuRhzWjTWTKYHQuPFddRdLwVY+yjp6w1t9AdUU6wL2y
         WhRh1bNKQqVh1Pj/tc75LPyZFfsqDv3Ef6jHhdhJBCT6NYdqV8h9i9rerScN3gvLTRta
         pDMTwNSI9be84wWftfkwO7am5oFnxYbampIybsoEWWLMxNg9Yx7y37hdB5y4b+2lva6p
         BfH1aB5WrYLo2IRRoTzuPI5LVbcImjTp9dS7b+O9Tid/WrBZST8YoW48b3viG4btib6c
         BEWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697805; x=1797302605;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ziF46zQYiBj2opNui5A7/4qyvEHOKljDXBcM3W6DYcw=;
        b=MFZjRqCCO9yYzGzsdXx5WpsFo0rFgxPhmaE/t7vxupbueMN2bfOY5Bfk1vByWwu1ZW
         BXLP8qryDgSsKlscH0ivFLOXyl/oxxalK4pdbjaH3KEXwg/NmcSnvrtlVKJiBKy2mYdc
         AaL/RxJ/Efs3q6h/n+Zt8VfQXRwu4mKlsXH140gd90Ec76nE5fPQHjEQeOgdA28ilsMv
         pYbp/sZfZa1+l65w/0tn4JTrNh2sMNu8Q/MTfet/SADfFU6O2R0f5WMizyZYXxwKVGRN
         0YJmXu0RDDcVyvNlplyapES15GRWpsVNxBzjZNKS8XgiWrJZKBLHaJSQ5MZgLI/avVoe
         MBBA==
X-Forwarded-Encrypted: i=1; AL+hErEEUkWbCfoAOctglxDMJMuIo6NtzYlQxyFXFFLxFZn9DT4k/bvkMsZoU+z1ZW3CzBZXbw7A96rPSNvo87s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yTWspn2DjBvtWhKRTb7kMx9fwKVoZ4tlC9yWKoUpwgIeGpDOg
	1qhu34RzrVJrJbQ5I3ofcL1f7p2k1tagQDx+MEsP4f1ek/pjhxG96FwR
X-Gm-Gg: AZFdTZeZqV/++25gLiWStJ7MIq3bMbn7JhhxMcC8/Qqo+7uKjek1cNhOGBU3KTtQ4Ct
	18B+PCP038Rg2eRjPL0XUphpXzGDqTntw4aORVKxT78y3rOmUuM6hanPfUoV2/pb1PNcn0J2zi8
	jhFtsr2udAerWhPxrUfZaNADnR0T0U72UvWfT+9AGynkG65Kj8QoDasHgfyK2m+KZdmCtakWZwe
	XLMSnpjgWrIiWRQf8WZj0/8xpQYYhL4FMIvKSsfjWliUoSfEic1fiT9s3jsZSQuJy7afVwuglRK
	mG3CL4Vkjk/j4RwrgINZYe8zpV4Yujn8vVZiTaYMdnvYJ4KhEPxuqh5MJhIVJTNwuCz6Umb6BK5
	kw/FbFlu11ULoTodPWHgcGsIpyfYNRG3lWRsLH1jyzH+ni4rEl53uyev9s0QiSAHRqOw86+fI+t
	V9Uq47aI/p2ZugiaHY4+S0rZx3zedEW2Q2X5cEg8VmgGgxt9Cw58iNXC88rM8Kp2GnXsL12qw19
	u2j4ezES61I7Kqiq5JHxjtbQ3qOxUqUFcIlXmi++A+QsCdIMEWMFAeLoRJGXN37ga++6zl7+H/X
	ZZzTVbTLrvZ/n1UrIx057cSJemb3KO2c0qpX6yEgBuam1vmJEthLSZxoOJJ6Mtw=
X-Received: by 2002:a05:7023:e62:10b0:1ab:90a8:87a2 with SMTP id a92af1059eb24-1b5f3822d89mr1195122c88.11.1796697805213;
        Mon, 07 Dec 2026 18:43:25 -0800 (PST)
Received: from jmaxwell-thinkpadp1gen4i.redhat.corp ([210.185.90.163])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm46712033c88.0.2026.12.07.18.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:43:24 -0800 (PST)
From: Jon Maxwell <jmaxwell37@gmail.com>
To: haiyangz@microsoft.com
Cc: wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	dipayanroy@linux.microsoft.com,
	ernis@linux.microsoft.com,
	longli@microsoft.com,
	gargaditya@linux.microsoft.com,
	hamzamahfooz@linux.microsoft.com,
	linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stephen@networkplumber.org,
	jmaxwell37@gmail.com
Subject: [PATCH net-next v2] net: mana: Clamp the recorded RX queue in mana_select_queue()
Date: Tue,  8 Dec 2026 13:42:38 +1100
Message-ID: <20261208024238.1413089-1-jmaxwell37@gmail.com>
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

mana_select_queue() falls back to the RX queue recorded in the skb when
the socket-cached TX queue is unusable:

	txq = sk_tx_queue_get(skb->sk);

	if (txq < 0 || skb->ooo_okay || txq >= ndev->real_num_tx_queues) {
		if (skb_rx_queue_recorded(skb))
			txq = skb_get_rx_queue(skb);
		else
			txq = mana_get_tx_queue(ndev, skb, txq);
	}

	return txq;

The bounds check only decides whether the socket-cached value has to be
recomputed; it does not validate the value that is returned.  The
recorded RX queue belongs to whichever device the skb was received on,
so when a packet is forwarded from an interface with more queues than
the MANA port has, an out of range index is returned and
netdev_core_pick_tx() complains:

  enPX selects TX queue 43, but real number of TX queues is 32
  enPX selects TX queue 42, but real number of TX queues is 32
  enPX selects TX queue 33, but real number of TX queues is 32

netdev_cap_txqueue() then forces every one of those packets onto TX
queue 0, so besides the log spam all affected flows collapse onto a
single queue.

This is easy to hit when traffic is forwarded out of a MANA port.
Other devices may size their queues differently and end up with more
TX queues than the MANA port has, so the index recorded on receive is
out of range by the time it reaches the MANA transmit path.

Wrap the queue into range, the same thing the generic path does in
skb_tx_hash() and that mlx5e_txq_to_ch_ix() does for mlx5e.

Clamp after the whole block rather than only in the recorded-queue arm,
in case mana_get_tx_queue() returns a txq greater than num_txq.

Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network Adapter (MANA)")
Signed-off-by: Jon Maxwell <jmaxwell37@gmail.com>
---
v2:
- Make comment accurate for current kernel revision
- Snapshot real_num_tx_queues into a local, so the bounds check
  and the wrap can't see different values if ethtool changes the
  queue count underneath us
- Wrap after the whole block rather than in the recorded-queue
  arm, so the mana_get_tx_queue() path is covered too
---
 drivers/net/ethernet/microsoft/mana/mana_en.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
index 95bf153c3e1a..937a2d356a66 100644
--- a/drivers/net/ethernet/microsoft/mana/mana_en.c
+++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
@@ -684,20 +684,29 @@ static int mana_get_tx_queue(struct net_device *ndev, struct sk_buff *skb,
 static u16 mana_select_queue(struct net_device *ndev, struct sk_buff *skb,
 			     struct net_device *sb_dev)
 {
+	int num_txq = READ_ONCE(ndev->real_num_tx_queues);
 	int txq;
 
-	if (ndev->real_num_tx_queues == 1)
+	if (num_txq == 1)
 		return 0;
 
 	txq = sk_tx_queue_get(skb->sk);
 
-	if (txq < 0 || skb->ooo_okay || txq >= ndev->real_num_tx_queues) {
+	if (txq < 0 || skb->ooo_okay || txq >= num_txq) {
 		if (skb_rx_queue_recorded(skb))
 			txq = skb_get_rx_queue(skb);
 		else
 			txq = mana_get_tx_queue(ndev, skb, txq);
 	}
 
+	/* The queue was recorded by another device, which may
+	 * have many more queues than this port, so wrap it
+	 * into range like skb_tx_hash() does. Also take ethtool
+	 * txq changes into account.
+	 */
+	if (unlikely(txq >= num_txq))
+		txq %= num_txq;
+
 	return txq;
 }
 
-- 
2.56.1

