Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762659;
	b=OHN1WA6fh9hB/cMaQZaEJvrUp2Y+rxcEJaifqHTeY63CSIWa0DPnBRopRiiRtlmFjVii
	 lJjXtX8mdWA+X5WUGPst1pFTrFf2rVQKgeaY6pTMPrhrrLIZ/23IB+S8Ht3+CAaQKOC0x
	 GlErYljjrF6XeB8ffsMRkPUoelrSrycSOmy6vHhjGs9hme7ccEgTbGnPjFM1BxT7ztLx2
	 8UfNIjAKu4aQITy/FN5ezk3HOGKts7cQ0H7T78TFLHTH+v5HyVWs9VMJQ1yTlccLdw1oJ
	 A7Q77pE3NDDaMwjwbTNWkkgWBm5db3w/IVJ8ldGWYa/qeR3yr8gPfT5vg4IXDsAim2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wrP2E3z0hTAU7vswF7rFe1t0eTB3PNos8mTyb5Haiig=;
	b=v1FhEKC6L5p8zdH8ezX6kKQCJgmgBfx7xZbmg1kFLoWuolteYtpOa8HGU1os68WHpC+j
	 Hrm11BYSe+PcQqLqoNajVpNakJeU+CYJrpPUZTXrZbzf7+Cp2cmUYss8ZfgiCiZG/U++E
	 faxOBLcCo5eOYktSsgCq5GKNGXkQF43HAejEC6ByzCEwgIvXnE0+9I6YR1F46DHAGOD5K
	 3Wa5dSnZljsY3y1WH9ZfvqKxHlDf+KZWpZkOH73w9iYeJSZCoKXzTPLkJW1/kalVN8rFw
	 fA6tP84is2nR0M/uzTI07iG4L2p58iEnnDmnPJhihek3BVBHyIWeYcswRQJMSyOX9CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7dlv9i7;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C68B606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C68B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7dlv9i7
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so54465985e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762657; x=1799367457; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wrP2E3z0hTAU7vswF7rFe1t0eTB3PNos8mTyb5Haiig=;
        b=j7dlv9i7JdVXZUhZTk37UfZUWRTtp1uheeEa8OwQaHlDbMWviqpLX2cBJ7ayzVV7mj
         iq9EqrjTqOFWzUT4HN2roO1sluqjQeqJpNcwQ/vI0eo9Nz7/DOmh10j0Dyh2XdnBU3Cj
         VjhNoHzbbklJ3aYgh/S8W3EvcInWnfHTIiDqPk+tbKsEAP5vy0QEEGC/Fph2/StJBcHF
         FLVdF37EBVVGO58wZLuMoTPSKdxInLzDE8YXbS83s+MicfmHOtwoM1sGuomLzN0FdsCZ
         2GaL2y+JWboyS4Y7nwF0cgjdVlPQx9AlH9uqZ0MF6/K/HSnzu4gqVdJ35dUUQgquxu7I
         Kupw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762657; x=1799367457;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wrP2E3z0hTAU7vswF7rFe1t0eTB3PNos8mTyb5Haiig=;
        b=JEmkimQ72piQ6scvA+J+G5dUit8sjIUZpX4k1UuV/RTjYm9yR2YtLeGW/TtHgaRDLE
         VlnIPafYZkyxREgGAeGA7UkP1l8S2AV9d9Z0GnIC/IKnfuGhcjaHqMOMRAx2da7uJ0Zz
         wBFDBdB+r+pvSBxbWg1WYKq/mjBVKYDZpVncloXzc80wJJFzlcEuXOVglDzbidHwEP2U
         CXbsZXVOEUUwlJwRrT0tbt1Odx/1iOKQ6AkryqIVAynm0zqED9Si19axBNFQhwPpOL4q
         MhMOPn34VJymjVIYGpNMtLqt3PSDEgl6hALwpF8dNZsSkDwt0LbUq8KnD63B4AM1SowA
         sCLw==
X-Forwarded-Encrypted: i=1; AL+hErGliJHQBw66QR7H5Dwuic9Y+BGP9mugaSrC+OUl3JWHmJcGyALI9aBRCW/2VOHX/wBOW9DSp2PdP5PKT54=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBFRkcTrbW6/25DezyljSOJNXubB0w7yvZMO/1yg5Fsy+WH/5u
	URwZxoYMSCcx/E8zPb79tpiqWr28Fhd9kQyQq4FzM02tsch9YsvzUI/S
X-Gm-Gg: AZFdTZfLtAefTUOlTdjWHaIkFq/vssr/j5H9DuO8DNlzAtJyL/wb30RwH6OF0nnJ39q
	TDcj+sYZI5oinv6glkarat4Y6XC+lC1L1I8XCD4bcVceqJUCg9BB/LNExan+fEUxEMWRVYgidem
	9yiTeUCi0pJ+iDUXpoVSiV5nOOg4qv1o3DuvQRk7Y5o14N5IDacK8p6F9wHd6+84HTqfhJhfAzP
	OtiDEOSpyXi3D5YnoJPvOxcvM1iU2OTgMZBHR/4oeT1tJ1NdTvpf+o4RkIDSg0qcVDJ0Yc6h3J8
	2nZ2DyLwVXf0QHe1ph9BWwjKoBeut/mP31eQyqIKgrxoaJagxATwWCm5vZmVNVJACtICRMR2PTX
	fJS/b1saGAfmZ2nuHlxVP01b+I85jZNHgo6F4PXR9s40Wx+hP/0r9Wa12857mdkhliCPu4L1y9R
	fiX0I+OruNLhdOWAWd2Om774EaHXzIl6RK5k99srCvMPvMk7F0nQvXnZuTkRTbwHczfGg7q4+/q
	mWc/rAN3IooIesl8hb4yrVm2Pgm7f9MCq9g0yL9pS/pfveMdE5wt67XVuWjOIlk1CTor4jNwwhn
	OEoCWFCPwf0QzD2ZzBS7mwwb+jhdEQBaZTpHFm1v9fBf2cTfW3vQ7emgdw==
X-Received: by 2002:a05:600d:f:b0:4bd:d5cd:bebc with SMTP id 5b1f17b1804b1-4bdd5cdbed0mr344256825e9.14.1798762657484;
        Thu, 31 Dec 2026 16:17:37 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm615434995e9.0.2026.12.31.16.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:37 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:31 +0300
Subject: [PATCH] misc: vmw_vmci: check the queue index used for the copy
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-vmci-qp-reread-index-v1-1-96500ff40545@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwrCQBBF0a2EGluQrkCIbkUc9OdFS7CN1RoCI
 XtPq8MzuHelAlMUOjUrGWYt+swV7tBQvPl8BWuqJmmld9K1PD+i8mtig8En1pywsKQ+DF0Qd/Q
 D1XQyjLr8tufL3+UT7ojv74u2bQdkQt0oeAAAAA==
X-Change-ID: 20261230-vmci-qp-reread-index-2d6b83b219a8
To: Bryan Tan <bryan-bt.tan@broadcom.com>, 
 Vishnu Dasa <vishnu.dasa@broadcom.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Arnd Bergmann <arnd@arndb.de>, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762656; l=2594;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=cwvUQ2ORV7M5RwaMN9REysEYjAZpZJUX/v7i4El7QdQ=;
 b=5C9m7CubnmmGN8upc1OH0YwG4OBt1cASXGgO2PbkmY/KuNE4uRu8XuQX4bV7CdOSTQ3Newuca
 rEOoj6TWGA3COw2mGWGZtNWHjNdLczTF45XLrptUIWqblCjHM/5EkY0
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

qp_enqueue_locked() and qp_dequeue_locked() check the producer tail and
consumer head through vmci_q_header_free_space(), which only returns a
byte count, and then read the same fields from the queue header again
to locate the copy. The header pages are shared with the other end of
the queue pair; on a host they are guest memory mapped by
qp_host_map_queues(). A guest that changes the index between the two
reads makes qp_memcpy_to_queue_iter() or qp_memcpy_from_queue_iter()
compute a page index past the end of the queue's page array and kmap
whatever pointer is found there.

Check the index that is actually used.

Fixes: 06164d2b72aa ("VMCI: queue pairs implementation.")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Only the host side is exposed, where the queue headers live in guest
memory; on the guest side the hypervisor owns them. Based on current
mainline (f69035c81d). No reproducer was run. Build-tested with
LLVM=1 W=1 and VMWARE_VMCI=m.
---
 drivers/misc/vmw_vmci/vmci_queue_pair.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/misc/vmw_vmci/vmci_queue_pair.c b/drivers/misc/vmw_vmci/vmci_queue_pair.c
index f90d99b141..91296c1319 100644
--- a/drivers/misc/vmw_vmci/vmci_queue_pair.c
+++ b/drivers/misc/vmw_vmci/vmci_queue_pair.c
@@ -2575,7 +2575,10 @@ static ssize_t qp_enqueue_locked(struct vmci_queue *produce_q,
 		return (ssize_t) free_space;
 
 	written = (size_t) (free_space > buf_size ? buf_size : free_space);
+	/* The header is shared with the peer, so check what we use. */
 	tail = vmci_q_header_producer_tail(produce_q->q_header);
+	if (unlikely(tail >= produce_q_size))
+		return VMCI_ERROR_INVALID_SIZE;
 	if (likely(tail + written < produce_q_size)) {
 		result = qp_memcpy_to_queue_iter(produce_q, tail, from, written);
 	} else {
@@ -2648,7 +2651,10 @@ static ssize_t qp_dequeue_locked(struct vmci_queue *produce_q,
 	virt_rmb();
 
 	read = (size_t) (buf_ready > buf_size ? buf_size : buf_ready);
+	/* The header is shared with the peer, so check what we use. */
 	head = vmci_q_header_consumer_head(produce_q->q_header);
+	if (unlikely(head >= consume_q_size))
+		return VMCI_ERROR_INVALID_SIZE;
 	if (likely(head + read < consume_q_size)) {
 		result = qp_memcpy_from_queue_iter(to, consume_q, head, read);
 	} else {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-vmci-qp-reread-index-2d6b83b219a8

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

