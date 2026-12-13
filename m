Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168398;
	b=hRxpXqpluZExAQy49Z9KoSpT+npC5GGBtVWZoLbVMKDhULbWi2A3dLxfVj0EywLFAgEz
	 TdKN+0/nA5osfVjov72nmgLtz7lvqgvJ2mxp4qcZvvHSjdJr/BGltpEpUiS3lNWTRszmJ
	 RvLOjFw5d31wlh3ZfC2VHiM/RnNNm4fV5hb24kahR74gqcrFCkLnS5mzoqWwvTthRLy9D
	 BSNL0GvO48cvPiUVdlrWrlxMGlptuQUqcovZjPHPUUti/zjOM2NwR9d8CfoqTdAcwrhID
	 gMncK2TVmh0HAbEzHEhMwGVCWMmzfpoK1KZwmwl+0ivQ6lhXr401/X3owVvsKlYr+tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sh23AfV+j5pNS56wX226GuZVPE+UO5l7rDT4SVss7Uo=;
	b=PkKinekjZ5HGYGh7nyehcYiTXJ7UpxMJtJKl0QXR8oQgO+B9GoBSvMfnEuY1TAxJIYrv
	 VWg3/lPklHhl0nWcquU4YFAEinEbu2JJoyiSX081+A+Xw70tlYXyIMrnk4zOdtB9njZSB
	 TsDN4+w2NRlBJT3lplyjVwwx1MuJys/eoGuKurhhAs8Zcu3nX32TlPnKaAScLSjSFVNje
	 PQppB13X4k9eovm6B+OMdrzzmIsa9OFcUfIoVYeh9NXSS3NB3BT8N01xptkafdh/7pbUR
	 qgmP1h2KOVjxKidtLCw31xYgONJwzg3heorzkpdMglLSnog5zf2hAIr/aB6CWJ89nVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wEsEjEwT;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223EF606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 223EF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wEsEjEwT
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b5850629so391567a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168397; x=1797773197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sh23AfV+j5pNS56wX226GuZVPE+UO5l7rDT4SVss7Uo=;
        b=wEsEjEwTd2aO+DwAwqnbNdPdcyHwTdKfqZmyjkOwAO7H9/mJ+kXsWw1wcBxia8fll6
         /5nQHxObjLhOPzq/scw+i6mP4gRSs0Vy4Ni5MeVSyCoamEO2p3CeNNGqNxPKfSfpZuLZ
         VRwSHWzKDWiT7FLIjZpvKXxvpERpE9T74IQdtKrgAAMFha7EkrjtFe8M679moJP77p7f
         fGMH6YgGdKTYcc2u1SSwXmks6bpkXigv5llfg2wXema8uAmWLjlQ0sa7GEDbkb0g3hl0
         C74DMzum2eJvfvT4ZxY3w9QvENNYCHg9nco6lwiUVWj2CjcpOw/On2+s/KrgPquta3T/
         e26w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168397; x=1797773197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sh23AfV+j5pNS56wX226GuZVPE+UO5l7rDT4SVss7Uo=;
        b=yTEQVwxJDlMDkHJOE2RAE33t9YOQZSiJHMgchyjPbfJrUk7xlaFL9+zB0MOS2P+Sdg
         wJkrmxJEckHg7XtR0a/zc+RR9WKdkcagUYgZxNWmTyyP60P9BxG//4iOjrJ46PeBPYaE
         9ozlMrQlMzYZWUMwNHGklLnxTkQPknHYNCkxuKuvglFysaJtCK4ZdiQf2wlLQGfYyA8W
         fh32gpwissIIsGTy0qh7mQp0gj1jiwNHfwbMHJsDVZt9EimncxblC3UC9SwFt5rEmbS4
         f/15kP6p7ckNK54B0CN59aIdeA2gkCjq37AiU42SRcWExblCP1btQ4oY+xd++Ke6JndO
         7jWg==
X-Forwarded-Encrypted: i=1; AL+hErEO9lkAG/aCTWpEVuxUDQrLWXibphfudXJ8hcGFj6EttgvcJIGkE74Dg+suRqBPwj6W5UsMVP4UelDmIzU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JFSHax04IwODmAWRXnW7YAtXunlFv6Eh8hGJ8rSnYHKrgd6JR
	DanyuGgXd3R97Yam98IpV2PX/0SRi0qR2dqLwDkirkg2r0OPnbmF6oqb
X-Gm-Gg: AZFdTZfMxwYRfGr4UkJG7y6kKSrKFj/HCXrVVcETqmzGLZluLxZ2PFBo0NL8cKccaYt
	XCsGbmT4MVQ2+gy34ftkgfdETTA+G2lZzVxbz/+Fs4mcEpbBMivVSe47iwuQhtl9UxZoqvcjWPS
	Ry8AUx9Y3jaQ+/rigfDYCMK9AyzUpTiDFD6fuL1CG9TIIXREGuLytHmt4Xwgpu2OQBRU9N2oOMB
	D7X/IOH+6MJ8grbXUEQ6lfKrW/LORYPdu3PLIcqxx4ABJlvt/Tr0aJ+B52rbGqxpdkCdgoKaFGm
	IRU7vLhTcA4HC0+91HynGRw+3FeYX9vWEcroiDKDpW0trRTj6EqWY+h0oKE5Eb5EuWyxDgFppaQ
	rYASAcssVzlpon5h2tlgaNUIXf3aQm1UKBVzhCedaHxoFwFk/5fXSkm0kSnB8xiN4i7E7CKdyUM
	1sWkYx32XFsTmwzu2q3+NW+KieMJHRkSPEEdcLevOgeJu2Q2r00E+GSkd6UO8HkA6OX7jpTcpxk
	3UMCBjh7RcqfwOE6GrExkNn1iB51PmpxrNcVNy0yJdkcD7Tfy8wpspfjr414BU+IjdDW41ubk+j
	ttEhNbM5vnnxezkWh6jhQaQ1ExIwkzuAK9tX/bfDQT005zUA7dQvze60vO5uI7YRUDzdvaiHA0+
	BIxnINWsn4s90XRrwFVs=
X-Received: by 2002:a05:6a21:2c04:b0:40b:68e:ea21 with SMTP id adf61e73a8af0-42341f1ac34mr3142645637.19.1797168397495;
        Sun, 13 Dec 2026 05:26:37 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bb6f98edsm1006532a12.0.2026.12.13.05.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:26:37 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Cristian Birsan <cristian.birsan@microchip.com>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2 1/3] irqchip/irq-pic32-evic: Set IRQCHIP_EOI_THREADED for level IRQs
Date: Sun, 13 Dec 2026 21:26:03 +0800
Message-ID: <0a79dd708e4e86c789f5bbabf88d5819c46f9df7.1797168239.git.shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797168239.git.shanshanzhang711@gmail.com>
References: <sashiko-outbox-266387@kernel.org> <cover.1797168239.git.shanshanzhang711@gmail.com>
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

PIC32 EVIC level/persistent interrupts require the peripheral condition
to be cleared before the IFS bit can be acked.  The ->irq_eoi callback
writes IFSCLR for that purpose.

When such an interrupt is handled by a threaded handler,
handle_fasteoi_irq() masks the interrupt and wakes the thread.  Without
IRQCHIP_EOI_THREADED, cond_unmask_eoi_irq() calls ->irq_eoi before the
threaded handler has cleared the peripheral condition.  Unmasking the
interrupt after the thread completes can therefore retrigger the same
level interrupt.

Set IRQCHIP_EOI_THREADED so ->irq_eoi is deferred to
unmask_threaded_irq() and is issued after the threaded handler has
completed.  Non-threaded handlers still get the same immediate EOI via
handle_fasteoi_irq().

This is a prerequisite for threading the persistent RX/TX interrupts of
the PIC32 UART driver.

Fixes: aaa8666ada78 ("IRQCHIP: irq-pic32-evic: Add support for PIC32 interrupt controller")
Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/irqchip/irq-pic32-evic.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-pic32-evic.c b/drivers/irqchip/irq-pic32-evic.c
index 3c48288c9e6c..01a18e57d555 100644
--- a/drivers/irqchip/irq-pic32-evic.c
+++ b/drivers/irqchip/irq-pic32-evic.c
@@ -280,7 +280,8 @@ static int __init pic32_of_init(struct device_node *node,
 		gc->chip_types[0].chip.irq_eoi		= irq_gc_ack_set_bit;
 		gc->chip_types[0].chip.irq_mask		= irq_gc_mask_clr_bit;
 		gc->chip_types[0].chip.irq_unmask	= irq_gc_mask_set_bit;
-		gc->chip_types[0].chip.flags		= IRQCHIP_SKIP_SET_WAKE;
+		gc->chip_types[0].chip.flags		= IRQCHIP_EOI_THREADED |
+							  IRQCHIP_SKIP_SET_WAKE;
 
 		/* Edge interrupts */
 		gc->chip_types[1].type			= IRQ_TYPE_EDGE_BOTH;
-- 
2.43.0

