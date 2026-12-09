Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829622;
	b=pfeUk9A9fWp+//reGMRkXtmiCPFoU4pa27LYaosq1h9UfPWvSvKa7g9Bhw8pfoZo+3sv
	 TFnRbelIWXihFjnGBiWxW7DfMYHoCmtOAwi6qZxei7/iYjSFmm4/HenhayCvmpoBreVwl
	 sFtcnfxr1D6HrbkMN7dp4smdRNdFvyxkPOBEFg83XHmfU8VJRxbMHM7l+I4g7lnGwiXGS
	 cg3eoUTsYpkvRwJGvTEfNHQRKTTiFYraFj2qOC28C9T5uY28A6BFmSuXjrtEEnSZ79YLY
	 KalobGKxjAKcKy3Q/Qy07K9BfRS9JLIX1RrplkJyJe99FxAKLqmiICJeBxhgknKFiQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QsrKNWapEEsF9/WZfZ1chkgAKBuTdbnzMzJcSypwigo=;
	b=QwkV/yXTgvBkZE60sgbcrVnJGTuKlxz3YsREXaLEe8bxF2uiuHTQ8lipW0suChfQZsxI
	 kzk01yFwYS6Wced5n7VndHMKms/NRQyQRC0sePAcI3Zcp39MLfWNQHxceZRyU3TADEfCc
	 vCTywkGbWyRAi1cQZepjt+Gu1jSxtZNDjE716z0IUGicmQPJl19vpLsjhdq6hWXuSi87E
	 d68btAy4MwYuU//rbwqW5et5nk8J/CZvPOZRuh/V2yIyYTUEKK6Gt0nrgLUOoLiXy80Ak
	 hwNmSh3IGruRnk/bMJPY6asH1yjGDiYOTaZEfsAd3FVlX+BBZdrQfW7zXb9fl15/hnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mjDenuvH;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A62F606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A62F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mjDenuvH
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5588e01920so252422966b.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796829621; x=1797434421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QsrKNWapEEsF9/WZfZ1chkgAKBuTdbnzMzJcSypwigo=;
        b=mjDenuvHbv/CUN0JEkIDsYFiqKlnOKODmKDmRrp87DQ6Xicm1SbttWvRXLfKzFf+dM
         VX3VZe1adn9fc47v2jpLFTTzOXYhR2lFIoe9Lufq66pk1rhljy9aHblqfph3O5gyKlyE
         N36zoNHhFZeyl5yzJ0/EvGHV2nbNBIYtdf81qGC4CiILjtZC0YUc/gR2fa6xcADFQpUo
         UI7gv0DVSN+V/qSRqExDGyIxHSkLUPi+4ct6OmAKwLq62Aw/4pzaikZL8Ea21QJauxT8
         4GppNzkY/nDIErWb/2gTBFsuThC/k3NZwdpnie58pTwMBITiDxfr4jaThOXlIV7iOyni
         Au+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829621; x=1797434421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QsrKNWapEEsF9/WZfZ1chkgAKBuTdbnzMzJcSypwigo=;
        b=YA5MHWv8j8zMj35PvJZGjYbGz27LNsdk5reFTPs+NCC/FryAmassJ3jEHNvwpXaHzs
         6JuWhOuiee6K7Cuu0yzzZJ5Saw4Sob4TP86uiRzOFVYwoZXYG4Q5RqbnFjRWHkqLRf3U
         Xo/W5ysUNwaJyDpVdPMOYRbiU2sijsBNsW7Yns/WZWAfNzlPje5uQgEt2LF3uz7EhH7d
         zquzWZ494Ub4XSYpSHeNUXJh9NbvuoIA9IrPcDktZN7ARQKMDo/QbX5aejglTSOj8LRP
         GKhEWb4bCpL9DlNr9cE4Vz9lTZ/69rutKbqiDr1+2Rbf67v5vNeBBd5h3Jvhm6CRcEec
         0RIw==
X-Forwarded-Encrypted: i=1; AL+hErEK/JDM89gsnZcv3pPXRK/Pex1JP8i2XsePKiApQ/0KZ3YRlCOb8TIq7Wfsxbr+zi6yqwb3wokNpbmth0c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8E2zP1rY6FsRE9Nap6PvM46PJjPS6ne8g18v9RkqrQugtbf5nd
	nN5lq1P75mDK2fLg1Ly5C+5yr0qvx9+DDQlcLVMdkgnoaDJqlu0elDzY
X-Gm-Gg: AZFdTZcbpQB4sJ4XigzMc3GANjjLvDDES5+jxQM7ssXrvVagDfVHM7h1NFIVBV1Pfiy
	teJJPC+4SvUFneOD1i6qjxFMh3XUECmx5nbR3n/4H5pjda5qaR73FyHgoSISHJ9cwA2yKGC6HWv
	ntQIkuSr5s2QS8Dr8k4u/Y0Bz3mbGh6jvLoYLc4NoxUDQzOw27ycXHX/DkHZHrzU5j0JjxS8im9
	KauQzHZ8rlmjHzu6w/n0xwbYrI1zOCzxpp6UAIOYybwijzZttfR5zPQqfR51k8UPbWEVHLtuZ4c
	PFpxydnk0gnt95EeI4341M74YjJ7BwVtOJ70qWh7fla4Y0bqr4W0+sIRGxuyPDsYKlek5s9RESF
	EXpQ2RDyedj/YI9A6DMhBdy8C42Iy1I1W/SZTZQYCgoM5Wx9Sb31Vh6Df4N7E6eIXvHVfFuFE21
	WWx0R573CDr7A6tnzFn7dK1I2deZhnvAGbZQhrWCOLlY6wgKQdz2bZkncBX7TERikK/ahuuAP8a
	f7UOtjAhxViDamx5UIJ8ms7XwwzgC9dkbwlTJuV4k8sGAxjFueK8vQr36oZUaODO/b4XnmKWmGo
	+rBFarSbk3hQC6vwLQgsGRd+x7FKvLHkYsxRWj9q
X-Received: by 2002:a17:907:72c1:b0:c55:45b4:e7b1 with SMTP id a640c23a62f3a-c557677e00amr474993166b.1.1796829620774;
        Wed, 09 Dec 2026 07:20:20 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm91119366b.87.2026.12.09.07.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:20:20 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next 2/2] net: bcm4908_enet: disable BH while open() fills the RX ring
Date: Wed,  9 Dec 2026 16:20:16 +0100
Message-ID: <20261209152016.3293927-3-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209152016.3293927-1-kudzo51@gmail.com>
References: <20261209152016.3293927-1-kudzo51@gmail.com>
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

bcm4908_enet_dma_alloc_rx_buf() allocates the RX buffers with
napi_alloc_frag(), which takes them from a per-CPU cache meant for
softirq context. NAPI calls it that way, but open() fills the whole ring
through bcm4908_enet_dma_init() in process context with BH enabled, so
a softirq that allocates from the same cache on the same CPU can
interrupt an allocation. With lockdep, the lockdep_assert_in_softirq()
of local_lock_nested_bh() in __napi_alloc_frag_align() also warns about
such a call.

Disable BH around the loop that fills the ring, as
__netdev_alloc_frag_align() does when it calls the same allocator from
process context.

Fixes: 3a1cc23a75ab ("net: broadcom: bcm4908_enet: use build_skb()")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/ethernet/broadcom/bcm4908_enet.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
index 21b228c197b1..10f0893fb1da 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -376,14 +376,18 @@ static int bcm4908_enet_dma_init(struct bcm4908_enet *enet)
 	int err;
 	int i;
 
+	/* napi_alloc_frag() must not be interrupted by a softirq */
+	local_bh_disable();
 	for (i = 0; i < rx_ring->length; i++) {
 		err = bcm4908_enet_dma_alloc_rx_buf(enet, i);
 		if (err) {
+			local_bh_enable();
 			dev_err(dev, "Failed to alloc RX buffer: %d\n", err);
 			bcm4908_enet_dma_uninit(enet);
 			return err;
 		}
 	}
+	local_bh_enable();
 
 	bcm4908_enet_dma_ring_init(enet, &enet->tx_ring);
 	bcm4908_enet_dma_ring_init(enet, &enet->rx_ring);
-- 
2.56.1

