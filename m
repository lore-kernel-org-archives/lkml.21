Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955705;
	b=egBzefbvoLIVMaaESO+forxhfSi0fsJAU4F1PJ6Bt0ChI318GayQWl48qmKunsknwbA1
	 byVjQhbj6H362Mq9T33Q2mk/xnfHv6pDmIhGMds/xQfacxZsp2seSEUcQIsbdu5u+L9MI
	 3pIUYIaOFrUgmXjEsROXtdsBFNRVevwbcYRAhonNMhdozOB58qJfxTje0AtsYADkbDF8U
	 fyg+JgJ323ifTO/0LD5wpuqFVMTGOITC4+T/vTKeM9kMElJdAPXb/Tcq+fBBg4vsCFZrb
	 LzS7ZSoOqcqy8ztiXlgHXCCxM/w1Ye4LsP0El2j3oIKoVEu3X+sU9cQvrVtjKZiF39g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gGbko+x5VPhcdhQETrHO/Ni5t2YddDIICMQ0k0jD9Sk=;
	b=VM0Dp2N8GN5Lfyt/JF5qQhNZW8VrJxdeIk+3UjPTHIPpSts9lrXr5aN5iB8btGO/XahU
	 8Cr8Qei4IhkPuhCagsPTutmftycySu8xn+VGVffQCxMileAV2zqkVLRBQbhI+tfJYQ507
	 FzYVjtv/3P1nf/XvkpH+8l1fklOhxIaVlM7Lx+cuJJinLJiZyxHt9R3S4B3h+dXISvDjx
	 J+QNnXQsM1gsGB8I4ivkeDIaWIDDo0MBycMNVKp+R+o4uNnJmPTRzG0aLwBhV+SeNNWS+
	 o9eIEWU4kywH0qtf2s522JgqlR6WEp6LtC0K830eyqEE5q3yhwz0mncI5J3R/vXUIyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/9VWjB1";
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10E7606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C10E7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/9VWjB1
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so1020880a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955703; x=1798560503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gGbko+x5VPhcdhQETrHO/Ni5t2YddDIICMQ0k0jD9Sk=;
        b=p/9VWjB1KnAB4M2FW2rbDiI4QfC5VKGzudJOYxL6Aw1PmITiH+Kq9o12XfueH1R1qM
         8P5JbzArpyzwdpkRnUSIYlxTB6/TVsMRT18ERUtUNxVbbbrhViQIyTVjwUlwiTJEnNEM
         lw0sPxmPH5pOvtNR4psIqT0Awo4pmDAYUFDlfPIEF++cDcu6ge6iU37t70GYryBduhn0
         RUqwC1raKbW/zv4QkS9qAZ2LWY8a4IpbqqgVaSCILTWJm3D/XxJsmvlV2IEvSZmYQss7
         4WJ8c2YgapegRiegLFNNS2RgvWUSaNaK9bQdhXVzASFFKqVX2TR3RvqJftgFNG6GRWop
         QKzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955703; x=1798560503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gGbko+x5VPhcdhQETrHO/Ni5t2YddDIICMQ0k0jD9Sk=;
        b=UknfwSAfUhTYxIrI2mUhDODXhTxuHaGwYIUWKHaxH2jtVRIb+ZrA/DShaXceEPjSnR
         c/dzkN0Dh68ftLL7/G2CLg2ygGbNMkHFJ9tZ+fO39HAR5g8igLXRHRY+GQkRN9wfNaly
         RKLbWkllOoH8bFJSsXG2n+Z5catOsrGmk0wPDzg2KxPAJhAb5ifJKV9jZ4Yh2nWyNbOb
         0EnXZu2k+Q3Vc+sCHdPP40oBfUP63+aEGIqRM1easpvjzF9Twody+Uu06rSliBsCAK3d
         yxrVKNhRFfrVkms1kt7xxfYeTCMKtKp2QTkFU9YVO0/z8qhyDKbEzi/+egZZozBqDc4s
         hGBw==
X-Forwarded-Encrypted: i=1; AL+hErHZIrJf1MgRRlpHZ3VT1muk1gsslAR8hDVIrcjpDGT83wKg1EI4dfJRWc4R8yxb71pcO50lCwhOCqRTPOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgt0aMrYAXGJp2vZIesrJPlKWA/3thO2xw9Gc3jfumee1kFTTd
	DW7KyxsMgR5A/2rwFY/NTPFYNye93D6LOJqh1rA8/VgblPV2gFsWRNIE
X-Gm-Gg: AZFdTZekYIxCUm7fxnWF4o+1EHnchbAm8x5a++I0+qJuvdUsaDENSRoo7Ip/3pqbICU
	s3sY8uwOoGjaRQmVZA5lik5nvZz8Og6k1/fd90m8pX5KmToU1DQM5a8OVUUwaVYmtICz5TqMXS2
	IyEABlZ9n/HeTNVZGD791v18x+gMhgXk5HpvIVdqQe7NCRo/g0rNbV0sn0aqfQckf9BMQtjOknp
	NlH3Y/a9InRICvapKjRTX9I2hoDX3XoDf/aUvaYdakzVIDsnIdx4+mh/ZxTYW29sdjJIqKjVq7F
	dNuXG3qv0i4Nah9P5A+S9gOwtWkoBv+cssAQS2rWcrh0v1TEo9k8DlkBZUWEzH3BAag+081JSVT
	zLApxHmYXOWgEwneDB5YU/KDLzxrZY9vgaBhmfQcjmV4NiLWWaumB+Z9Q+YnkdFyzbqHmo7zkTy
	z+gteH64hbn8E4oYbvNY/83ADnDDl4iLlhXpQb8n+uv4CS7xbA0c9KRZfmZ6zAdWskl08UPRQWY
	wsELTq9NNcwEWLDcfnpAkSj+e0d6hjJgUpJGYPK4+hieean/lQTMwESmrLDHMzk1XUIYcN6/UF0
	S8MA5iQd8IEnM+f81NsU7ECmyJS+HodYPJGjvSJ2lVFQuDnmzth/TYI6cD8K71SIFpzZHyd2ZqL
	+8Hj7L0rOfzNaTiymkyJQPQ==
X-Received: by 2002:a05:6402:4512:b0:6c8:5196:27fa with SMTP id 4fb4d7f45d1cf-6d2ffabbd7dmr1671546a12.31.1797955702746;
        Tue, 22 Dec 2026 08:08:22 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:22 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 01/13] wifi: brcmfmac: msgbuf: forget the memory of a deleted flowring
Date: Tue, 22 Dec 2026 17:08:04 +0100
Message-ID: <20261222160816.946121-2-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222160816.946121-1-kudzo51@gmail.com>
References: <20261222160816.946121-1-kudzo51@gmail.com>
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

The driver frees the memory of a flowring when it deletes the ring, but it
keeps the address. If the flowid is given to a new flowring and the driver
is detached before the worker has allocated memory for that one, the old
memory is freed a second time.

There is also a leak: when the firmware refuses to delete a flowring, the
driver drops the ring without freeing its memory.

Clear the address when the memory is freed, and only free it when the
firmware has confirmed the delete or the bus is down. Otherwise it may
still use the memory, so leave it to the next flowring with this flowid,
also when that one cannot be created, and free what is left when the
driver is detached.

Both were found by reading the code and have not been seen to happen.

Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
Fixes: 3ba066109974 ("brcmfmac: Avoid usage of GFP_ATOMIC.")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/msgbuf.c      | 58 ++++++++++++++-----
 1 file changed, 42 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index 79c1891db597..cc4268965e26 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -578,19 +578,38 @@ static void brcmf_msgbuf_flowring_next_gen(struct brcmf_msgbuf *msgbuf,
 }
 
 static void
-brcmf_msgbuf_remove_flowring(struct brcmf_msgbuf *msgbuf, u16 flowid)
+brcmf_msgbuf_free_flowring_buf(struct brcmf_msgbuf *msgbuf, u16 flowid)
 {
+	struct brcmf_commonring *commonring = msgbuf->flowrings[flowid];
 	u32 dma_sz;
-	void *dma_buf;
 
+	dma_sz = BRCMF_H2D_TXFLOWRING_MAX_ITEM * BRCMF_H2D_TXFLOWRING_ITEMSIZE;
+	dma_free_coherent(msgbuf->drvr->bus_if->dev, dma_sz,
+			  commonring->buf_addr,
+			  msgbuf->flowring_dma_handle[flowid]);
+	commonring->buf_addr = NULL;
+}
+
+static void
+brcmf_msgbuf_remove_flowring(struct brcmf_msgbuf *msgbuf, u16 flowid)
+{
 	brcmf_dbg(MSGBUF, "Removing flowring %d\n", flowid);
 	brcmf_msgbuf_flowring_next_gen(msgbuf, flowid);
 
-	dma_sz = BRCMF_H2D_TXFLOWRING_MAX_ITEM * BRCMF_H2D_TXFLOWRING_ITEMSIZE;
-	dma_buf = msgbuf->flowrings[flowid]->buf_addr;
-	dma_free_coherent(msgbuf->drvr->bus_if->dev, dma_sz, dma_buf,
-			  msgbuf->flowring_dma_handle[flowid]);
+	brcmf_msgbuf_free_flowring_buf(msgbuf, flowid);
+
+	brcmf_flowring_delete(msgbuf->flow, flowid);
+}
 
+/*
+ * Drop a flowring although the firmware has not confirmed that it is deleted.
+ * It may still use the memory, so leave that to the next flowring with this
+ * flowid.
+ */
+static void
+brcmf_msgbuf_drop_flowring(struct brcmf_msgbuf *msgbuf, u16 flowid)
+{
+	brcmf_msgbuf_flowring_next_gen(msgbuf, flowid);
 	brcmf_flowring_delete(msgbuf->flow, flowid);
 }
 
@@ -644,6 +663,7 @@ brcmf_msgbuf_flowring_create_worker(struct brcmf_msgbuf *msgbuf,
 	struct brcmf_commonring *commonring;
 	void *ret_ptr;
 	u32 flowid;
+	dma_addr_t *dma_handle;
 	void *dma_buf;
 	u32 dma_sz;
 	u64 address;
@@ -651,9 +671,12 @@ brcmf_msgbuf_flowring_create_worker(struct brcmf_msgbuf *msgbuf,
 
 	flowid = work->flowid;
 	dma_sz = BRCMF_H2D_TXFLOWRING_MAX_ITEM * BRCMF_H2D_TXFLOWRING_ITEMSIZE;
-	dma_buf = dma_alloc_coherent(msgbuf->drvr->bus_if->dev, dma_sz,
-				     &msgbuf->flowring_dma_handle[flowid],
-				     GFP_KERNEL);
+	dma_buf = msgbuf->flowrings[flowid]->buf_addr;
+	if (!dma_buf) {
+		dma_handle = &msgbuf->flowring_dma_handle[flowid];
+		dma_buf = dma_alloc_coherent(msgbuf->drvr->bus_if->dev, dma_sz,
+					     dma_handle, GFP_KERNEL);
+	}
 	if (!dma_buf) {
 		bphy_err(drvr, "dma_alloc_coherent failed\n");
 		brcmf_flowring_delete(msgbuf->flow, flowid);
@@ -671,7 +694,7 @@ brcmf_msgbuf_flowring_create_worker(struct brcmf_msgbuf *msgbuf,
 	if (!ret_ptr) {
 		bphy_err(drvr, "Failed to reserve space in commonring\n");
 		brcmf_commonring_unlock(commonring);
-		brcmf_msgbuf_remove_flowring(msgbuf, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 		return BRCMF_FLOWRING_INVALID_ID;
 	}
 
@@ -697,7 +720,7 @@ brcmf_msgbuf_flowring_create_worker(struct brcmf_msgbuf *msgbuf,
 	brcmf_commonring_unlock(commonring);
 	if (err) {
 		bphy_err(drvr, "Failed to write commonring\n");
-		brcmf_msgbuf_remove_flowring(msgbuf, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 		return BRCMF_FLOWRING_INVALID_ID;
 	}
 
@@ -1319,7 +1342,7 @@ brcmf_msgbuf_process_flow_ring_create_response(struct brcmf_msgbuf *msgbuf,
 
 	if (status) {
 		bphy_err(drvr, "Flowring creation failed, code %d\n", status);
-		brcmf_msgbuf_remove_flowring(msgbuf, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 		return;
 	}
 	brcmf_dbg(MSGBUF, "Flowring %d Create response status %d\n", flowid,
@@ -1351,8 +1374,7 @@ brcmf_msgbuf_process_flow_ring_delete_response(struct brcmf_msgbuf *msgbuf,
 
 	if (status) {
 		bphy_err(drvr, "Flowring deletion failed, code %d\n", status);
-		brcmf_msgbuf_flowring_next_gen(msgbuf, flowid);
-		brcmf_flowring_delete(msgbuf->flow, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 		return;
 	}
 	brcmf_dbg(MSGBUF, "Flowring %d Delete response status %d\n", flowid,
@@ -1528,7 +1550,7 @@ void brcmf_msgbuf_delete_flowring(struct brcmf_pub *drvr, u16 flowid)
 	if (!ret_ptr) {
 		bphy_err(drvr, "FW unaware, flowring will be removed !!\n");
 		brcmf_commonring_unlock(commonring);
-		brcmf_msgbuf_remove_flowring(msgbuf, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 		return;
 	}
 
@@ -1551,7 +1573,7 @@ void brcmf_msgbuf_delete_flowring(struct brcmf_pub *drvr, u16 flowid)
 	brcmf_commonring_unlock(commonring);
 	if (err) {
 		bphy_err(drvr, "Failed to submit RING_DELETE, flowring will be removed\n");
-		brcmf_msgbuf_remove_flowring(msgbuf, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 	}
 }
 
@@ -1782,6 +1804,7 @@ void brcmf_proto_msgbuf_detach(struct brcmf_pub *drvr)
 {
 	struct brcmf_msgbuf *msgbuf;
 	struct brcmf_msgbuf_work_item *work;
+	u32 i;
 
 	brcmf_dbg(TRACE, "Enter\n");
 	if (drvr->proto->pd) {
@@ -1800,6 +1823,9 @@ void brcmf_proto_msgbuf_detach(struct brcmf_pub *drvr)
 			destroy_workqueue(msgbuf->txflow_wq);
 
 		brcmf_flowring_detach(msgbuf->flow);
+		for (i = 0; i < msgbuf->max_flowrings; i++)
+			if (msgbuf->flowrings[i]->buf_addr)
+				brcmf_msgbuf_free_flowring_buf(msgbuf, i);
 		dma_free_coherent(drvr->bus_if->dev,
 				  BRCMF_TX_IOCTL_MAX_MSG_SIZE,
 				  msgbuf->ioctbuf, msgbuf->ioctbuf_handle);
-- 
2.56.1

