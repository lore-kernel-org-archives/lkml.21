Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028468;
	b=ezF/wqfG11jLrdRe0hDgj0biNOrB/0ufM4ec1DFQ20ugaeP/eL5YPZIfetkLvbZPy0rk
	 C3qRN1ha0IBJi3DBdMoGw3qTD0Vb35PR0BPKfEyq9pcmuYv3Sd5CCvzeNlsp9dLF6REOU
	 ObK1MjNPWDYOXZFmSBDGSy7r4jmIJm8I4w7P3Trz3RTnSqzXA4ZrQDl+O3ZiO6HEXSqHq
	 9cR6OAvDhZu7Gw5dVg9BDg984suJG5Yn1uXUT+FklLqNCRTts7PoNZJFZg7gZz6/J1KXa
	 GUqCkM6wzzViwaNfFLz7HKNR8S/5lD3dTo6HCW0E5dnxonPKoc4wTwou46wAyq2sZrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=ClHSe2RmoUm3a4tWOqnfUy/ELpkxDVQKbr97QTXTpko=;
	b=BjVCfiS7oyeYnRUWvfDBXX3U/GuVOF7Eoh+5aY5N6qHlebkc2uiCxmjeZ4NDMfrodUiK
	 oU4/+l33Ls2eL72YZ/7VoOyh+bBbwQVDbErTCk1Sf4mmIy3bTKYIVtJ8lqgvNVEqC7jlY
	 MpT0Jw9sJmOA8Y04lUmQ010Nfo//tEJVDUQr4tu79D0qnAMyT4CW+YZ/vetWodf37FwbS
	 sVEbQVEYwomxcWkRDSM4AXULo3kpZURspDwmwcemb8EebAlnEmjtyS4AsIJb9ZGK8+Ro4
	 0uIylF8WM5giHXa2U6VIi2AHxa1u9PgQ9Ykf15lGMDQZtEAkk0UoaPuKyrQqQmG8E6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gU3+28bR;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E14606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gU3+28bR
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38acbc73b74so2001689eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798028467; x=1798633267; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ClHSe2RmoUm3a4tWOqnfUy/ELpkxDVQKbr97QTXTpko=;
        b=gU3+28bRSBiXlUdofMkpJ1s+bjG3pQy/ZpHBj1uTA6utEnWeKmR78zEpJ8XmEOLnft
         RouafraxRlnPdewlzCWlsUQxEu3htX98r6Ze3uIS+k7zBgx/jex40qfgv1yTycJ67/So
         X02lbg6gHdKNvLOSLlhUZyNsM5hZr+Vh2mE7PFDcMzw0eeGnReoKXReEwrOI4ETWKJMy
         rbYT/ljvQTFhxAynEv2d5+hIC4UF7a79oH6yvi+03iVbTyMcx9g0V+gCYoX7vltyBiDD
         yVL+rHLnhyhK9lYw08mngyWZQPWtTnQnmp6PwM0plb4wbOcXvIJdygqaUgJnsYVuejp1
         cwOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028467; x=1798633267;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ClHSe2RmoUm3a4tWOqnfUy/ELpkxDVQKbr97QTXTpko=;
        b=OEc3+/rjbnItTq7iSLHRxgNx43HXQM6czRQtEnq9HTmPHVXpZ5061bExBa8LeWwmmQ
         uOBYZJCv9/b5Q3183fR/vbD3zkzukgTBuFJE1byT04hllfH71+1eDECyKurUeqooYDJx
         3Gau10tkIESxH0C0Jr46Knn1Tjl47vRl7cV+Lv//vzeWknSQfyL3fdsHLZWQ346seeCp
         mFkj4KMfsCSdzJxB46bzDucDfX9dlJYBs6O+iPu0zFFVVK3/1eeM5X5X6baGkipdXScX
         ZCFfUzO7P/Bh52Gdkbyz7h1KFdAcN1+VMsRAYIRFonMJJ70CISZJsixJGqlZi7mp+T11
         3dmg==
X-Forwarded-Encrypted: i=1; AL+hErEwBa47gXMLhdjCUjnYlXSF2eJoLeW7I98zxcusGo1zMy3210L5ABUReBV9MoJZef4bzDyWiw4pKLMs3GY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6feSGLNNVA/Y6VWw8jS6hj3gE78B6S2efYLA8F/3/bzLks3DB
	ivJzT+r+DWCi6eF/s0Z6b0IoJmo5IfJpJ6HuPo+mBv4ht0tSdhSJq6yk
X-Gm-Gg: AZFdTZfVHW7z78VnanKEwZY2uN4asucbYBUy4Ru6w3Qj7pljBHkDygx9qTAlXJ71rT8
	oxd4sOeDLNa2rBTQBYxBns284+79HwBIxopH86VFwrQoCL2hepO3V30jK73/f51NJmJ6IIUrCNl
	vU0s1NfDbc4wxGgSfx/nV6MPAKJ94ylpa4lijEkFDrHdpSDJU8sI3dXFPfri+u5VL+S9vQItxgk
	RuXCn1fYFFd3VYwTaUG4gkynYwkQyAtXQWiDPa+LVuY68ALsWl7JDpdeugpOBsAH7+5mZcrvi5W
	PtLihD4oqlJMppXyGeoTXYNa7Xf7JIXmZbA1GhoUXYhb6Pz1vxBFgQLeUUSX2C9YEgm1PwWPW85
	4+wy+Ie/0bauEU4QHjwolSZ7AADwl1gImrB7E1f2UL9FQqdwqWtpvklf6KGEBg3IjURTK9VP20z
	tbdLoYIXfqv63445HIsB2n7L0H5yZm8IfO/fc3p7Yu16+pB3tXKk8buxNxC+LgeMUWXSH4jsodd
	6Vw8RY2KUX3f9+GCzhel9czzX9zqBtLRCwUCEL6erq0exM1fEbos1u0ey/B4fSxoTS73aIDuHR6
	nIpgRC3VN54mDzQOnBjz5FdWCG9KmpBkqMGA1p48SLo1jXXoFXkakd0/uMVP4kKs4kroR7Fun+1
	XVM1gGYE=
X-Received: by 2002:a05:7301:2f85:b0:38a:9ce4:6c9 with SMTP id 5a478bee46e88-38b27905209mr8424379eec.8.1798028466629;
        Wed, 23 Dec 2026 04:21:06 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm52563992eec.24.2026.12.23.04.21.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:06 -0800 (PST)
Subject: [PATCH v2] scsi: qla2xxx: Fix exlogin and exchoffld buffer leak on
 probe failure
From: Alex Guo <alexguo1023@gmail.com>
To: Nilesh Javali <njavali@marvell.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 12:21:01 +0000
Message-ID: <179802846198.3382539.8475642148344961405@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

ha->exlogin_buf and ha->exchoffld_buf are DMA-coherent buffers that
qla2x00_setup_chip() allocates and hands to the firmware.
qla2x00_remove_one() frees them explicitly, but qla2x00_mem_free(), used
by the probe failure path and by qla2x00_disable_board_on_pci_error(),
does not.

If probe fails after the buffers were set up (for example
qla2x00_init_rings() fails, the DPC thread cannot be created or
scsi_add_host() fails), they are leaked when ha is freed. The same
happens after a PCI error disabled the board, because
qla2x00_remove_one() then returns before its own frees.

Free both buffers in qla2x00_mem_free(). Both helpers do nothing when the
buffer is not allocated, so the existing calls in qla2x00_remove_one()
stay valid.

On the probe failure path the firmware may still be running with these
buffers, so reset the chip before they are freed. Do not use
qla2x00_try_to_stop_firmware() for this: it does nothing while fw_started
is clear, and that flag is only set in qla2x00_init_rings(), after the
buffers were given to the firmware.

Fixes: b0d6cabd355a ("qla2xxx: Enable Extended Logins support")
Fixes: 2f56a7f1b5d8 ("qla2xxx: Enable Exchange offload support.")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Reset the chip on the probe failure path before the buffers are freed
      (Sashiko review).
    - Change the subject to match.
    - v1: https://lore.kernel.org/r/179801277967.3145053.8155719947455161012@gmail.com
    
    The reset is only done when one of the two buffers is allocated, so other
    probe failures behave as before. It comes before qla2x00_free_device(),
    which disables the interrupts again, as reset_chip() can enable them on
    ISP81xx. qla2x00_remove_one() resets or stops the chip before
    qla2x00_free_device() in the same way.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/qla2xxx/qla_os.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
index 3c412c7fb6fe..367ec25b4d3d 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -3755,6 +3755,15 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 		kthread_stop(t);
 	}
 
+	/*
+	 * The firmware may be running and using these buffers. Reset the
+	 * chip before qla2x00_mem_free() frees them.
+	 */
+	if (ha->exlogin_buf || ha->exchoffld_buf) {
+		ha->isp_ops->reset_chip(base_vha);
+		QLA_FW_STOPPED(ha);
+	}
+
 	qla2x00_free_device(base_vha);
 	scsi_host_put(base_vha->host);
 	/*
@@ -5038,6 +5047,8 @@ static void
 qla2x00_mem_free(struct qla_hw_data *ha)
 {
 	qla2x00_free_fw_dump(ha);
+	qla2x00_free_exlogin_buffer(ha);
+	qla2x00_free_exchoffld_buffer(ha);
 
 	if (ha->mctp_dump)
 		dma_free_coherent(&ha->pdev->dev, MCTP_DUMP_SIZE, ha->mctp_dump,
-- 
2.43.0

