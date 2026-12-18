Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593564;
	b=IKwKA9bkv1xBvQtegDTcY41ZFF1mJz8egt8hviMSYE7GqN/WuH8VLwg8H2YNOCeuXPv7
	 DmldXVaDJy1vqunlal+HQjmJCl3KvRU+wN0/1ELwoATpkoFNzmjpgtl6/HVbvEn9rf4SW
	 KJx8sSualpvCNpN+7ue8MrCeFtbdLNcL+y+B6jBU9+NK6FRqNEPpoyoekkSoCbsMfHaqW
	 dQPdUxtGGQiFxYohLI1g3qjggFICFb9+96wOPPOj37M+mgPdU89nezYEW/Fu+qy14Knar
	 bbKgDjeJBqrOZ/Sj7LYYQmsN0fwmat+QrQNjJxU2LsMKBBNgQLraz3OcXLOmfqE8KBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oOzwsgE8RgYLWpT4jVeZ24Q+GYKsHNeYJOrHStfGvnk=;
	b=hX7D5NIfuMcVvPAWU/dFPL5sEM3+gAUfnKbwh1o5CbwoPgTBWbtG7a+Lgm54xn2bptgm
	 4Dxu1+qNcHv0zytsJVYsswddCiNi0E90y5ZAtvKDKnjFveP/ouEVhXPz/vjqzbx2Mx4Pv
	 Moks9ZDVoidV82teZw6zei/MZuPo2djVpWVqEBNLYsCmUiacygwtD3OcM2QTCc6TCtJG7
	 LiL+E3hJVHXjfCG1mGMWAQ9e8M3NedLdp5K8FiKWYqMJuW+D3hMVhH9s0Yhupn4rlPAby
	 ZB8n9zIeFNt2zJKeO4gG7J70J6aiQXZNw6EJ8+iw+gM6NUl779Qmre2DQ6bmX31TtLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXwFSCPI;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8AA606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C8AA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXwFSCPI
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso553418f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593562; x=1798198362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oOzwsgE8RgYLWpT4jVeZ24Q+GYKsHNeYJOrHStfGvnk=;
        b=TXwFSCPI9RgDBiLkaXEqQmSIV8mejeD1kn6IQfUYZb2mDTkQLQzhTIQvSI9tGIg7qd
         BNAVyQF4Jclu2b1RqyfnZXAr5lYby0Ja7FMFrzxa/tY88vA/2pAvnjZCJhpO/MawIv46
         MraKoDM+yczAcwMBFpaMy7aKR4qZ1ZUCo2ug6uIgx8nV6OZjCeH7P1NBk8IvX4kh/DBp
         WPWsBCNoYxz40TSVgEZXzkd/FQDSD4hq43nOvXS5Qj1hQJ9toH7vBesawpoQywXhc8xx
         DGaNwGO6NdGdNJ1DrojSXkcTkyE41weqTVH2ExKaBdQ6MBnjwtUCB8N5eaK6YPepvMXC
         iEzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593562; x=1798198362;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oOzwsgE8RgYLWpT4jVeZ24Q+GYKsHNeYJOrHStfGvnk=;
        b=KgmrQlYHot7hr2fK6mQsZbDdYNu2ReVE7PTs576oCBVI0co2tvy3Z2uqUcFXFCi2wb
         79j55qQ7hqxKat+3oTVHpTPoO295mQTIMlO/3Sib1Nmn9R1KRQXU+2iHvOzVFoXyrUWu
         Du9LWgsDufbbhhjnTLjBUFYsbyFV1TM5MRr09/+UzCnSJbO6g1xuXg19LA/AnibnK86g
         DGX/3iXDzlvcLccMLvU26RIIdy/5jIMgUsNjNsj6hmZFA8px2hRVV2AyY2OBkEb2KOk0
         Ik1dLUX3U1yfOCxb5YjGxF23wGwmLkCPaxGn4PaTCHSVHOT1ppzHJojDM9ZoROW+nb8V
         LYLA==
X-Forwarded-Encrypted: i=1; AL+hErG9K9XsOeVi0Ooj3qqIFq/LnfFfjzfdEJUYU+Ww6lFbRcnzZzJX612gCA4UYBVduzz93N8Xk1AGTcsDP8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUfdrftzPG5ToYvORfXFSW6goUuFzbELxupCZvwF92rZUUrOgN
	np4UwHWTIeewqETT6lBWNcPkIKaaIpWN4o48X2LwMKs6eWYqp8AxAJ5Y
X-Gm-Gg: AZFdTZeWnsjbKAgUtmfbIybXNQTroqm2Px2mf8xV8EjURJYvf+HsazGCY0vHE4JCLzr
	PE1eWw6r/Q0WmbAw5C877ubVT1PlckFdhxP+3DOmLfBgObmKU+F/VoA+dlSJzGDplglA6kcAsUn
	5BY+0vKkI5axwPWICcMtDqE0mQ/mL6dyyCPBbekIdeoIzO2L9IJlLT/lH2XgSMDimmW9eb1HT45
	xRRQ3fVQrifILhKegNWuWAXz+yxNOzrdRs7YQHxRSlg/03ozWm9hE9G0iBkh+TjR+4MQMrSScwa
	yytsojtINdsWDucKtNC9AxOhSisJeflMzaIlven6oqwuIWx0o6V/F4qcI8a5t9snYS/33nGNP0L
	6/u1MOg17+4or5rOTjeztSfRHDa/rJD39RLPke5UsdKWmTd4aImEl3/m0nvlzDvo5pvUTjCDFHY
	+azI2jv8DGCGo18LKbbuGROKx2ZLCAVE0YVOtvFQxkdNYlUdBWG6SnxpXLQX+Ya5TLfVEVsH3vY
	mvha91eJZ5kOmSn6Kx5iaKcLN56IES2yBx6FQ8hyXK+oDVMSDituLc4uB1j/54+69Pth9pulAdJ
	9Zo8X6nJkDOycRaNDAKIw2q5DDf8jaLF3iaD03Ge8hAM3A==
X-Received: by 2002:a05:6000:1845:b0:491:45bc:d69a with SMTP id ffacd0b85a97d-4ec202fcf00mr8594729f8f.44.1797593561368;
        Fri, 18 Dec 2026 03:32:41 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327cc2sm18245714f8f.37.2026.12.18.03.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:32:41 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: broonie@kernel.org,
	linux-spi@vger.kernel.org
Cc: Weibin Liu <liuwb@xiaopeng.com>,
	Thangaraj Samynathan <thangaraj.s@microchip.com>,
	Kumaravel Thiagarajan <kumaravel.thiagarajan@microchip.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] spi: spi-pci1xxxx: wait for the SPI interrupt before clearing transfer state
Date: Fri, 18 Dec 2026 12:32:29 +0100
Message-ID: <20261218113229.1266772-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

pci1xxxx_spi_transfer_with_dma() clears p->tx_sgl on exit, but does not
wait for the SPI interrupt handler on irq[0]. On the last segment that
handler starts the DMA write for the RX buffer and only then calls
sg_next(p->tx_sgl). The DMA write done handler on irq[1] can complete
the transfer in between. The waiter then clears p->tx_sgl and sg_next()
dereferences NULL:

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  CPU: 0 UID: 0 PID: 7665 Comm: pci1xxxx_irq0 Tainted: G OE 7.0.0-48-generic #48-Ubuntu
  RIP: 0010:pci1xxxx_spi_isr+0x17f/0x290 [spi_pci1xxxx]
  Call Trace:
   <IRQ>
   __handle_irq_event_percpu+0x59/0x230
   handle_irq_event+0x36/0x90
   handle_simple_irq+0xb1/0xd0
   irq_sim_handle_irq+0x6d/0xb0
   irq_work_run_list+0x60/0xb0
   irq_work_run+0x18/0x60
   __sysvec_irq_work+0x20/0x100
   sysvec_irq_work+0x9a/0xd0
   </IRQ>

The timeout path has the same gap: it synchronizes only irq[1] and
irq[2].

Wait for the irq[0] handler after clearing spi_xfer_in_progress and
before clearing the transfer state.

Fixes: 0b591332a2bd ("spi: spi-pci1xxxx: quiesce DMA engines on transfer timeout")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Found while reviewing a stable backport of 0b591332a2bd.

Tested without the hardware: a test module calls the driver's
transfer_one() and its interrupt handlers with fake register BARs in
RAM, and the three vectors on an irq_sim domain. A hardware watchpoint
on the SPI event register holds the irq[0] handler for 30 ms right
after its spi_xfer_in_progress check, while irq[1] fires on the other
CPU. On Ubuntu 7.0.0-48, which carries 0b591332a2bd, every run oopses
as above. With this patch 5/5 runs pass: the waiter returns only after
the irq[0] handler is done. Not tested on real PCI1xxxx hardware.

 drivers/spi/spi-pci1xxxx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/spi-pci1xxxx.c b/drivers/spi/spi-pci1xxxx.c
index e00b59ed82..994f7af5f6 100644
--- a/drivers/spi/spi-pci1xxxx.c
+++ b/drivers/spi/spi-pci1xxxx.c
@@ -683,6 +683,7 @@ static int pci1xxxx_spi_transfer_with_dma(struct spi_controller *spi_ctlr,
 
 error:
 	p->spi_xfer_in_progress = false;
+	synchronize_irq(p->irq[0]);
 	p->xfer = NULL;
 	p->tx_sgl = NULL;
 	p->rx_sgl = NULL;
-- 
2.43.7

