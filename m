Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232287;
	b=d3eZgrIFi+BtfsXqO9icswi0X3VAJtN2Rg+R0pkRb68oT0S8BonmJwueEakZoedg6KZH
	 SjWfCV7m74XBibTDbOSWk1hG6ojL/XcF+h4P+jJ4SEDDE5Nj+iXkCGqIX4dLKSMnvRYTO
	 vDCHlCEhPYMAhkAjSE1nSTekQ09Fu24zkuIDCc0RjcNHAz9c0myNXX5J2bvkUORZsQ0YW
	 4AnpMftqk4WM5JDouSIbmlfE9T5EO9pAw0iUIXKvLj6l7jk+Xu1bZCRzsIRWZ/KvJU4iJ
	 c10HS33srenYvVIQYUyzRT3llPKjIUBciZ13R6OHDtWjxSMq4sR/EHhYHFdPxyGdGlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YkaInh53hULRj5E819F8vqupIOAnZSqShqrHwn+pFIg=;
	b=P2QEhROuV4EOLuMyUnVIfQhOygTqSU6+wS4AzUxhJw9N8THYfRotqCY9eF4mYg+2G00o
	 YMGAuLQFb4a5pbqokFKbDelMd+xwDBG8z9UxTPP+VRyfK3eyVLyfMvDNksGbuEbXKp8Du
	 ty3zTEQU5W6b/2S8yz953Vaq75m15KjuAfYN7vBIrPqYDulRD5YsDtgx641n5QnRM8gBO
	 p/d48gqjrVaWzcHh6ODh3DVXzRH/KkVHxGZ4j1A7ymZKSud5/0LP3P0WWUvGqT76HTj1J
	 3esihmO3CiTNyxxcM+bnhbD02saTLmQX1TAgHfJaNpuacvcg12yoX6M9yPlXY7i5WCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaDpOJgf;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B17606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03B17606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaDpOJgf
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so1545073a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232286; x=1797837086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YkaInh53hULRj5E819F8vqupIOAnZSqShqrHwn+pFIg=;
        b=OaDpOJgfk+TaIsNSWmc+rJR3+bXbtg3ko8usRw9gyc5daLUvkifDoz2eDtOWHZoRyS
         w83WJkYiNicXNeAzgpZxeWHxE/OYDvXBLRUvzVRrlQ32i/A3i5c3QhtjSWx2E9nYduGH
         eDm6qQZKHCgzExo/22wU7zKs5e1WAx/VF69trmpbzGC8Cv/zoBvripszUZs9/uv/J+XI
         kWjJStwd41b0VlMGlyjdcOM1Ns5hudVExCqYMuJ5xXHLcgKlu6DXmnO5Q9nCWBuJ3JCv
         gxZ02MpEvgZ8MuJQoiqOz2OqWoNrbP+huuV9s4sro556VGsqrY+MTimKGNa+YmQ1YyBm
         byrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232286; x=1797837086;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YkaInh53hULRj5E819F8vqupIOAnZSqShqrHwn+pFIg=;
        b=KvY1VANhxByjr0Yajtb0aoQ1rR1WSIukaeBXlLMR485WxQKIebiqjp5s5u9uetROVR
         Z1gST0Om8VULDO4r7awdkX3Mbev3G1oTbvtET4L9odKHc5kGz4LJKY05YyzThiqI7nN5
         eiQnXrcJ6UM1lsNgyc+WpVe9BSkZ8sWtrzJvlXRQq90sALhii3OemQRioRbKvkWrtuCZ
         F0u40vcoor7itCkHtWNtVXMSOtJDwn7CaX6hpr+C6OTbDsCQ1SUCRQ0WXcKIrwfF9Edl
         rbuD4A2jIwz2ZUv9s6Y4F7zmBLmfZR+RFuRmDiiNqpROoZlXnv3CZ0QoZXTmRNQH8ZY4
         /eUg==
X-Forwarded-Encrypted: i=1; AL+hErGcUwx/3N0L3qZuejK9w/wDhiI9ys1+ceK0h5ZbCCR7Yt7iRjfGXw+B4/C2zJL0mJAWk8u2HEox9yl3PXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJMQbcUCZZIWehHxZpDLXPfGDmukrVanU3I4nzX7NU2iCT9PMD
	JJF3dp8y6+agZGcYlbn+lctwJNoNdlIEJZ/mzopw6n379WJlrrQrGL9S
X-Gm-Gg: AZFdTZf3zWGMX5hzcl2g5k/AEU9omKAWefNyHd6rQ4f+6pp0MSjC5YanIWPAX+A6cgP
	poVJy3G6l8DHg9V1g7YrUNv22ejCediOc/wGvm4OiQCCpOiEhVsF/dkqCsfgTdUMRqRIortK3/1
	l7py1yZwworK3RpaSY0MxDypyqD5RgzhG6zqWohONmHbza5tP9ls054MzoCO/T+CTdtOKeADLqZ
	z35348NFxMvPMRe6UaB8loGHp82j09cdAnAFamlCaOy0YpGf5fwlDfdYIp8mOrRk8tWNO8Kkj+4
	ZBe9nRJuhdpghroJWudM+A2SKhos5Ir+2Q2f9RPvBbZiqdWfZoAnbKn4MZZftCggfJb1vGgRF/H
	oXQyaczueN1E0l7HQZtbhnumHBPULnZae8TS89NAvLEXTyu9itrlOuY+sAdEztjAm/JwicxRatu
	v5JV411iLcpxGe0Px2GWMuU7UCUI1XeZtpNzlL2Y1VnRk8/uybYfSKVu24VYiQLOdO/JjB6TqLm
	ZD9JfUcpm+hf5lz+kV2XDcJdwk4pLLVLoit5B9c2fb/5aRXW2VqqexkdV7VOB4uR4NB9blls0RT
	22RMPphONL7vKi5dGd4INY9V2w==
X-Received: by 2002:a17:90b:5583:b0:3a4:f8da:2478 with SMTP id 98e67ed59e1d1-3b8ea002959mr3892757a91.29.1797232285620;
        Sun, 13 Dec 2026 23:11:25 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bededf1fsm15653582a91.1.2026.12.13.23.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:11:25 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Nicholas Bellinger <nab@linux-iscsi.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: reject data lengths exceeding U32_MAX
Date: Mon, 14 Dec 2026 07:10:40 +0000
Message-ID: <20261214071041.14946-1-physicalmtea@gmail.com>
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

vhost_scsi_get_desc() sums buffer lengths with iov_length() into size_t
fields. vhost_scsi_handle_vq() subtracts the header size and stores the
payload length in u32 exp_data_len.

On a 64-bit host, a 4G DMA_FROM_DEVICE payload makes exp_data_len wrap
to zero. iov_iter_init() then limits in_iter to vc.rsp_size, and
advancing past the response header leaves an empty data iterator.
This reaches sg_alloc_table_chained() with nents == 0 and triggers
BUG_ON(!nents) while vq->mutex is held.

Compute payload lengths in size_t and reject values above U32_MAX in
both DMA_TO_DEVICE and DMA_FROM_DEVICE before assigning exp_data_len.

At the BUG_ON site, nents was 0. The observed stack was:

  sg_alloc_table_chained+0xae/0xe7
  vhost_scsi_handle_vq+0xf97/0x1857 [vhost_scsi]

Fixes: 09b13fa8c1a1 ("vhost/scsi: Add ANY_LAYOUT support in vhost_scsi_handle_vq")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..99246a4d1239 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -1372,6 +1372,7 @@ vhost_scsi_handle_vq(struct vhost_scsi *vs, struct vhost_virtqueue *vq)
 	struct iov_iter in_iter, prot_iter, data_iter;
 	u64 tag;
 	u32 exp_data_len, data_direction;
+	size_t data_len;
 	int ret, prot_bytes, c = 0;
 	u16 lun;
 	u8 task_attr;
@@ -1451,12 +1452,24 @@ vhost_scsi_handle_vq(struct vhost_scsi *vs, struct vhost_virtqueue *vq)
 		prot_bytes = 0;
 
 		if (vc.out_size > vc.req_size) {
+			data_len = vc.out_size - vc.req_size;
+			if (unlikely(data_len > U32_MAX)) {
+				vq_err(vq, "Data length %zu exceeds U32_MAX\n",
+				       data_len);
+				goto err;
+			}
 			data_direction = DMA_TO_DEVICE;
-			exp_data_len = vc.out_size - vc.req_size;
+			exp_data_len = data_len;
 			data_iter = vc.out_iter;
 		} else if (vc.in_size > vc.rsp_size) {
+			data_len = vc.in_size - vc.rsp_size;
+			if (unlikely(data_len > U32_MAX)) {
+				vq_err(vq, "Data length %zu exceeds U32_MAX\n",
+				       data_len);
+				goto err;
+			}
 			data_direction = DMA_FROM_DEVICE;
-			exp_data_len = vc.in_size - vc.rsp_size;
+			exp_data_len = data_len;
 
 			iov_iter_init(&in_iter, ITER_DEST, &vq->iov[vc.out], vc.in,
 				      vc.rsp_size + exp_data_len);
-- 
2.34.1
