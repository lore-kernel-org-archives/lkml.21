Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706509;
	b=1se9B/4+d62vS7iNYOsHwHJ1/J9OY0ABFMofQ6UbHSbZc9wCukoQWKZlVU+JctwQwJAj
	 50U3qm+mX8hNK5a+Y34gJrnLeKR9pEfx8FzZ8SWn6JlM/WNi43a5XUa97YbaM9srlDjKp
	 Lbj7X9OQZKhWmKFqvbdwT27i6+/SkfiLwPZxq5wki8Xw1YFZibLPzTg928hoHYFd7t9mq
	 sYoN8mY9hlcYiLzuBkgrtvLuCLJ2o8F5PRHqqn3izbO+UMtsHlTil9XG/uZ0O8GNvrKhY
	 VDRKaUh6JViHI4eyTddq1ldCmU2usam7FyFetOPqjB+krNtaGRtiRwi6N3Wb2cnCPWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9sw8wS1nwWpxOn9UJfYzse/KgxY5Cq1Hj2egNPumOTc=;
	b=o4u6UANbVXo2FrxXktLJGIUPQ57C1l9agEHGQ5d2uaaxbELrM/4FqlEO7MfflArMQge6
	 EY7enq46AV61NiCX0sYlI6DiqFXTwuEnZVWxvA46nOHSed4TGj/Rpx0YaH+l6dUT0AkaM
	 iWjLL90czTB/H5VIkDmWeR8o3FHiJhz8B9ubdjJB94sxtWDMwBJIYnJ4B9slE2KmjJ2V0
	 nnAn6kU1yhCtOvh3aNZlb+A19qQfSuClT93iZYY2SeFgl/2hMuytVeTOD5ddQVsiemrlC
	 iIXyeZCzsX/lqn2GZrsl7GRn75AG/G3+xxCubqpJQwzOHyJSg0K312lpaDnV86TngpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z9NM9QGF;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70359606A68D
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70359606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z9NM9QGF
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso15069776eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706508; x=1799311308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9sw8wS1nwWpxOn9UJfYzse/KgxY5Cq1Hj2egNPumOTc=;
        b=Z9NM9QGFCyhOkjNZ+t94jbuEsdNdHuoIfC6/HxAF+ps3e1zT8z/j1iYDQHZh7eSWjb
         DIXEoG9OX3qmmA1au3YX+zTePzi8IlECVkIim8f5xFdYilmg0T8DaIQ8KrAbiR2Ja2LP
         FgSn3BRWfCsxphKMWxoZRL4UiCtw2Bmel7z4iyDfzE0YytmWKchY1IZ/wjS3e1R7nSPh
         oCPXVGdL4WcMYs7wxGt2BPgQAqtJFPtoRCzBkqnX9KwDi4mH0ZOfhjk1e+5dhO8J8zN8
         pgAVRVPUwB9nT8Q2Du3jlhImoiMfjV65L+V7vl7mw/U1DR/itz4hOf+Awl/PLKBMfpFR
         /A0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706508; x=1799311308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9sw8wS1nwWpxOn9UJfYzse/KgxY5Cq1Hj2egNPumOTc=;
        b=2y6NCtXQX4p94D22GNTZEVdBEdkpkA/BlAl7ybebSmS5XnRW6eXjIff62cuJB+CXQ1
         B8tP82IX980G/aoMwoqBvE9BY0WJNOiCjn2/JJXFqtksgncUYLvtg480skwZZNjveLCW
         PScTzJHueC2naLEBGX0xPKe7tAXLtdnoNU/guyWgEbvsC8gBlas9UGNepwsQUXpXYlsn
         EattANLrhDMWyli7FsJKQEqnxvJdfyNdz/15oDbi43JOeiLjrKN2u1zTkXRKU7xlIcmx
         S/aOXnmi1HyFBuPRCZWOUpYs4Wl3rxUy2XXxBcLyq7z8UJwrTEDvQWRRkDGhoUaH+6WE
         GJhw==
X-Forwarded-Encrypted: i=1; AL+hErH5XBbJAIghssEwEAK+7+379o4BNQAfkMKTrAp6GNA+IVLjP6g+NSHh/UNGaKkR/PGvyW2108k1crGAbDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxCnrc/qH0bS+x+xN436C3/7+njyKs++s8NPS9IBGgGyoZ/1bx
	ztUQK9iqAmJxn3xaiI4d/EJq0MuPr35DpfCUYJ2wsGBR4A/E4jrdfjlv
X-Gm-Gg: AZFdTZda+xGe0ITkPI6gobJ3f/TDr9kDZZRPHUzB+i0auHHdCJxPR4KGAE6Qb2GEYGP
	XNQWiymovZPMKr14rJ6fx57R7mq9vA/Xx4jXiGAOCiJdNGdqzTKwNkHNCK4Bi8H48BncqPVTJe0
	E3eJ7GRoPtAwD5Cquw4NMOqyywndnqMBcRFUbCa0VZbUGhzj7Lj3qaOSaoTXFAfslaCOQ3Dezob
	RHIxQQaCguW5LYK2oIsMCr4ZFdpg/2gQrmYI6sjXbvqKotP97vrw0qyEw2ByuQ9oZpJozTN8LeK
	6jGcSnwwxNiBdK+ItKJe1wOrJCpb5KhtwquIjO0jhkoaFCtysTfxiwm8rCu16ENnd+jWmaPFBwS
	02RBGOBkBzO9SeVyMolK0ksWYS+lS5Ir/Qp561Pqr1FSk/exSA6fjGPh8/fB5G/yP5U3MNR/NBL
	bggvRxXkuZ8x2qtbzI5WVPmNuHM0YE26YpcwnoBlcXwc3vRJwQxlhgqDt++9oObomInGRSghjLf
	EbhvnK/dYAagaiguJmq1zuyvJ8jLN0+FtU8daeHAO3Jk/jqVdQ5CGDEcAn5E7ZEjNRH7WcqEX1a
	0BIzPWCS1FQBx3TbrzbBlz/M0OyqVWVBYRbsjOUjCb2kDQ==
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38b277e6468mr46357545eec.14.1798706508355;
        Thu, 31 Dec 2026 00:41:48 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm76270874eec.29.2026.12.31.00.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:41:48 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] scsi: mvumi: Drain event works before freeing HBA on detach
Date: Thu, 31 Dec 2026 15:41:38 +0700
Message-Id: <20261231084138.633091-3-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261231084138.633091-1-congnt264@gmail.com>
References: <20261231084138.633091-1-congnt264@gmail.com>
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

mvumi_launch_events() schedules dynamically allocated mvumi_scan_events
work items on system_wq, which access mhba and submit internal commands
via mvumi_get_event(). Neither mvumi_detach_one() nor the probe error
path after request_irq() drains these works before calling
mvumi_release_fw() and scsi_host_put(), allowing a use-after-free if an
event work runs after the HBA is torn down.

Allocate a per-HBA workqueue for event works in mvumi_probe_one() and
drain/destroy it after disabling interrupts and freeing the IRQ in
mvumi_detach_one() and on probe error unwind.

Fixes: f0c568a478f0 ("[SCSI] mvumi: Add Marvell UMI driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/scsi/mvumi.c | 14 ++++++++++++--
 drivers/scsi/mvumi.h |  1 +
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/mvumi.c b/drivers/scsi/mvumi.c
index 13edd3dfed32..feadc1cc27b3 100644
--- a/drivers/scsi/mvumi.c
+++ b/drivers/scsi/mvumi.c
@@ -1755,7 +1755,7 @@ static void mvumi_launch_events(struct mvumi_hba *mhba, u32 isr_status)
 			mu_ev->mhba = mhba;
 			mu_ev->event = APICDB1_EVENT_GETEVENT;
 			mu_ev->param = NULL;
-			schedule_work(&mu_ev->work_q);
+			queue_work(mhba->event_wq, &mu_ev->work_q);
 		}
 	}
 }
@@ -2492,9 +2492,15 @@ static int mvumi_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 	mhba->shost = host;
 	mhba->unique_id = pci_dev_id(pdev);
 
+	mhba->event_wq = alloc_workqueue("mvumi_event", 0, 0);
+	if (!mhba->event_wq) {
+		ret = -ENOMEM;
+		goto fail_init_fw;
+	}
+
 	ret = mvumi_init_fw(mhba);
 	if (ret)
-		goto fail_init_fw;
+		goto fail_destroy_wq;
 
 	ret = request_irq(mhba->pdev->irq, mvumi_isr_handler, IRQF_SHARED,
 				"mvumi", mhba);
@@ -2518,8 +2524,11 @@ static int mvumi_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 fail_io_attach:
 	mhba->instancet->disable_intr(mhba);
 	free_irq(mhba->pdev->irq, mhba);
+	flush_workqueue(mhba->event_wq);
 fail_init_irq:
 	mvumi_release_fw(mhba);
+fail_destroy_wq:
+	destroy_workqueue(mhba->event_wq);
 fail_init_fw:
 	scsi_host_put(host);
 
@@ -2548,6 +2557,7 @@ static void mvumi_detach_one(struct pci_dev *pdev)
 
 	mhba->instancet->disable_intr(mhba);
 	free_irq(mhba->pdev->irq, mhba);
+	destroy_workqueue(mhba->event_wq);
 	mvumi_release_fw(mhba);
 	scsi_host_put(host);
 	pci_disable_device(pdev);
diff --git a/drivers/scsi/mvumi.h b/drivers/scsi/mvumi.h
index 1306a4abf19a..c40d9a63ff2e 100644
--- a/drivers/scsi/mvumi.h
+++ b/drivers/scsi/mvumi.h
@@ -547,6 +547,7 @@ struct mvumi_hba {
 	struct list_head mhba_dev_list;
 	struct list_head shost_dev_list;
 	struct task_struct *dm_thread;
+	struct workqueue_struct *event_wq;
 	atomic_t pnp_count;
 };
 
-- 
2.25.1

