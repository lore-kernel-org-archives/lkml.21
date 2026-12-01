Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135370;
	b=MEfghpuILkASoMRKHoYwg15h8CqIbffuPAX1jInSe6Npea6UaXsBG6SNTwWoLe7XHh/8
	 uK8ipBAUS77XM4zDC1ZJtIcPNhe8o56Fjw0FpqCBxdCbbcLt4B5z43TMj4op2Rs8t1bXP
	 i1VDYFIMUu26L3/taQ6W69ZJQCoOm5DU1D+Ueyqdcau1kNE9kjJgrHWrBBVNcMcyqFW/X
	 ePtDoYyblNn3kaa95mLfDwITbLXyk2Fm2EJZ6X/ubtSZQyULADffrm0a6+0ciuXo7Fk/F
	 UmASkdcrO48bC4hU+E91FNElAoj0+Ia+ypdW5RkE11GwPiLTugAvWudwAgCcnJ2xlfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7beQ7YrM0zBbNBHxKiQJDh3uEUxe4xAS+n88t6Uq4ao=;
	b=huDVMM6v+oxg/0jNDV13gJ1UqfNJQuDuM7oKg7MgjRnHqUR+uIgoQqy6Bq9lGunovPI+
	 TLZ9GXnHq30JdbwCwOlv0gKHDzcSkchbnYub+MaIiir8JdhZCthzFATQh+OIaHV8Xvu27
	 51At6UdavtL5cNAAradPI9zALs3Nn4oJOuXemsmgYnGlTKd9ybcUK7PYGiYm4ZwOtP4Ov
	 EQYaNiO1GSEXluMtjsTDTEP47oq5V5Qxdad+GCGbMeKsTYPltQ4LktaJm2zr8ZZw3oZ3z
	 CHK/HtFjUFtoMXiA8ZuIBvA4Qf4RnT0L/BbijWEHW50X4ZBh6fapc58qdDbCqf1X2gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=BWY87kKF;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24A7606A690
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D24A7606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=BWY87kKF
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so92374415e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1796135368; x=1796740168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7beQ7YrM0zBbNBHxKiQJDh3uEUxe4xAS+n88t6Uq4ao=;
        b=BWY87kKFtkZg78i8B7HOZUo92gkcX+1R5r94sHZsAs2p4vivFRJXVrjdeDs2+iuMiP
         yJ8ZnnLiyeM7by8/fR5ZDTVJVP0j3Wzu4Td+VEpWhX3TZ0hkn+Uv1l9zJ29p/JzZO9UY
         jJNEUCr7R/+ojHgGDkpldTaIH6jpJH6Wjg4GM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135368; x=1796740168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7beQ7YrM0zBbNBHxKiQJDh3uEUxe4xAS+n88t6Uq4ao=;
        b=X3qpSFAhcq+5HO+k0YYerMYlnGxhSM4FEdOsOZddqls3wzHbBR9EQBgTcxViaEbAod
         7EYqSJHL9H9eaxIua1Wc++cQMNO82p6RiciNhBA1prKWVtXx1ZPJtyR4H6EsCLOqJuGT
         XhXiNN0dCUj5RXVUjq8/ZQAKFxaFZmK+b6ZyUOd2zvMkv9DxxCAF5m9/jTFeLmWYppbA
         XruSnyFfDzTTByXEHm2PGGhHdgBPf1j/K7m3tuydH12AEQiMqPiVbEuVDxS7+RG5sDBG
         HC4y9v9zpYVL9GZ4EhlXiQjn2PSIQOlDA3TqdVqG3bn/CFpS9LgQ/UzUHHz0uPgA0aUU
         VIvw==
X-Forwarded-Encrypted: i=1; AL+hErFKqXj3dQBs2UT1ojEyn2/GLxRUKgf4Up/LY7FbnZ+0Yg4YLXdK7UX5eArSU4VQBTPxiZRaBSxMLJP0GuI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uKeCJ2QCcLO9Q73RgsEe0KKoPq4IKY6cu3gKQPajypKiJMQ48
	IGc/HhqHcuwt6aDRX2OiOyzhTJs6JyVmfg6P2XizcU60wdafQP1D6A9TWs9iIH1iR0I=
X-Gm-Gg: AZFdTZdnIAvLX9UywXMbfZ4QDTfo/oV8awt3YP4RKMJszRIPVuRr7CoRFFfFpSbnQOb
	A3i0QTcqovjNxpRDVqETn9Uxc9sgmRNvm3T68qw/DyP6MBL5cwX5VnYJsCjipiBWeVKGuSZCsXw
	34g4z58IwJ468lOY9pWT6Dhe1pWhWOu5nq4Fxiu4hLVaMvmxOMjSfcooPCDIMETe7EYl7wnrnT5
	iT4tBSC3qTwe0wlYE90p00j1LL/EkAtKZaznpD6p98WQlVJ8ILZfp1rrjC/ChO/tfapnILhbnZh
	PdWFc109lAseLaMR9cdAUn/TVY81uS4QCXzeL5k7B00nzMmJdlH15ga7OTu0NPS9XGMQfSTjbkK
	BspXtHNQ0gOzuALgCShR2Wp1VaDZ77sQTUDBf7Pt5+RRE/tyjsYe7h3QNZc1vyouF3Y7yfsp8Vn
	DLo+2y5a+2NOL5MIyQMUak5izZKqIm18WFck9FMCKeIuSzeIn27bVYww/3WDfMx5BzD0W4J6YNj
	AoRpDIHiWMvC0ko9qdFCU4JkSIdc7hjbkJv0yTertYviZmGFSIpQNMq91Nk3fDLj/t7aolh5Wz8
	96wh0XRM97UbFpTmaOsCW7xdDTp9/7a7Op0Yow7mQ8/C3fJGa4vSqvk0MAyJPagNGix6lGqRh3b
	r665mlHDd/6Yv4ZuZoLozZ8itZ7PTSlUw9JzloK66gyG9nuSnui5avQMTMAFROE9HPtKYyrjNcO
	PAaUysvE6CM5kGSTtd5OzAGQ==
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr691404375e9.26.1796135368074;
        Tue, 01 Dec 2026 06:29:28 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm1011034555e9.10.2026.12.01.06.29.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:29:27 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v3 3/3] usb: dwc2: gadget: make descriptors visible before the endpoint is enabled
Date: Tue,  1 Dec 2026 16:29:19 +0200
Message-ID: <20261201142920.49830-4-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261201142920.49830-1-vadim@yuzi.co>
References: <20261201142920.49830-1-vadim@yuzi.co>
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

In descriptor DMA mode the core fetches the first descriptor of a chain
as soon as the endpoint is enabled. dwc2 fills the chain in coherent
memory and then writes DxEPDMA and DxEPCTL.EPENA with writel(), whose
barrier orders the earlier stores before the MMIO write. On a Sophgo
SG2002 (T-Head C906, DWC_otg 4.20a) that is not enough: the core still
finds a descriptor that is not host ready, raises BNA and disables the
endpoint, although the descriptor reads host ready, last, short, IOC
when the interrupt is handled.

With a host sending TEST UNIT READY to a CD-ROM LUN as fast as it can
(about 2600 a second, each followed by REQUEST SENSE) and a 1080p60
H.264 encode loading the DRAM, about 0.8% of transfer starts raised BNA,
99.5% of them within 20 us of the enable (the latency of the interrupt
itself), with DxEPDMA still at the head of the chain. Without the
encode there was none in 254000 commands. BNAs per variant, measured in
turn on one boot with a diagnostic build, at about 780000 transfer
starts a minute each:

  unchanged                                   6215, 6510
  mb(), read the last descriptor, mb()           0
  th.sync.s                                      0
  udelay(2)                                      2
  descriptor written as two word stores,
    status last, dma_wmb() between            3728

Mapping coherent memory non-bufferable on the C906 did not change the
rate either. So the stores are still on their way to DRAM when the core
reads, and a load from the descriptor waits for them.

Read the last descriptor of a chain back between two full barriers
before the endpoint is enabled, for non-isochronous transfers and for
the start of an isochronous chain. An isochronous chain marks its first
descriptor host ready last, so that one is read back as well. It costs
one uncached load per transfer. With it there was no BNA in 6.2 million
transfer starts under the same load, and none in a 60 minute run at
1080p60.

A descriptor that dwc2_hsotg_ep_queue() appends to a running
isochronous chain is not read back: no enable follows it to order
against. If the core finds it late, that is a BNA, which
dwc2_gadget_handle_isoc_bna() recovers for OUT and the NAK restart
for IN.

Tested-by: Chen-Yu Yeh <chenyou910331@gmail.com> # Milk-V Duo 256M
Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/gadget.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 3f3de2fd4590..848a57e9bc02 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -879,6 +879,27 @@ static void dwc2_gadget_fill_nonisoc_xfer_ddma_one(struct dwc2_hsotg_ep *hs_ep,
 	}
 }
 
+/*
+ * dwc2_gadget_desc_visible - make descriptors the CPU has just written
+ * visible to the core before it is told to fetch them.
+ * @desc: The descriptor written last.
+ *
+ * The core fetches the first descriptor of a chain as soon as the endpoint is
+ * enabled. writel() orders the CPU's earlier stores before that MMIO write,
+ * but on the Sophgo SG2002 (T-Head C906) the stores to coherent memory can
+ * still be on their way to DRAM when the core reads it. The core then finds a
+ * descriptor that is not host ready and raises BNA. Reading the last
+ * descriptor back between two full barriers waits for the stores to land.
+ */
+static void dwc2_gadget_desc_visible(struct dwc2_dma_desc *desc)
+{
+	/* Order the stores to the chain before the load below. */
+	mb();
+	(void)READ_ONCE(desc->status);
+	/* Finish the load before the MMIO write that enables the endpoint. */
+	mb();
+}
+
 /*
  * dwc2_gadget_config_nonisoc_xfer_ddma - prepare non ISOC DMA desc chain.
  * @hs_ep: The endpoint
@@ -906,6 +927,7 @@ static void dwc2_gadget_config_nonisoc_xfer_ddma(struct dwc2_hsotg_ep *hs_ep,
 	if (!ureq || !ureq->num_sgs) {
 		dwc2_gadget_fill_nonisoc_xfer_ddma_one(hs_ep, &desc,
 			dma_buff, len, true);
+		dwc2_gadget_desc_visible(desc - 1);
 		return;
 	}
 
@@ -918,6 +940,7 @@ static void dwc2_gadget_config_nonisoc_xfer_ddma(struct dwc2_hsotg_ep *hs_ep,
 	}
 
 	hs_ep->desc_count = desc_count;
+	dwc2_gadget_desc_visible(desc - 1);
 }
 
 /*
@@ -1135,12 +1158,23 @@ static void dwc2_gadget_start_isoc_ddma(struct dwc2_hsotg_ep *hs_ep)
 	depctl = hs_ep->dir_in ? DIEPCTL(index) : DOEPCTL(index);
 	dma_reg = hs_ep->dir_in ? DIEPDMA(index) : DOEPDMA(index);
 
+	/*
+	 * The rest of the chain has to be visible before descriptor 0 is
+	 * host ready. The queue is not empty, so at least one descriptor was
+	 * filled: next_desc 0 means that the chain is full and the index
+	 * wrapped.
+	 */
+	i = hs_ep->next_desc ? hs_ep->next_desc - 1 :
+			       MAX_DMA_DESC_NUM_HS_ISOC - 1;
+	dwc2_gadget_desc_visible(&hs_ep->desc_list[i]);
+
 	/* write descriptor chain address to control register */
 	dwc2_writel(hsotg, hs_ep->desc_list_dma, dma_reg);
 
 	desc = &hs_ep->desc_list[0];
 	desc->status &= ~DEV_DMA_BUFF_STS_MASK;
 	desc->status |= DEV_DMA_BUFF_STS_HREADY << DEV_DMA_BUFF_STS_SHIFT;
+	dwc2_gadget_desc_visible(desc);
 
 	if (!hs_ep->dir_in && !again &&
 	    dwc2_gadget_isoc_out_held_packet(hs_ep)) {
-- 
2.56.1.windows.1

