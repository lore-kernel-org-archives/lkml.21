Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626643;
	b=ycpt9MmvjHHP4wMrDZsUhHmdTlHQmJeYfPdUJXnzgW+fyoGy2bbxiZnalw926n9wLpdN
	 ngCkbuTvyCpLTYVlXfYAcF/FEqHVo6PyVG9TwOlBOC4rj8VRHimpqi3uyWSnifPrC2Qye
	 G8Bz4PpqqEzobBy0RifbQGK9dRQjhrLHzvVGm6HRZ1n0OKd9bemkgmWOlI/KKzYU54nZF
	 WsohVAMFDjq1cjLem8Ha6H9lHVsrX38iy7Hx+R9JaRWMIxdfyLGm1tDJYNws3iGa2eqiB
	 qbtLRjOgwHRNnhOZl+sgUHIisOwJH7EqiHv82oWkLaREqL2dvTjerdbkEpttfxST4UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626643;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=KBS628HYivJEL92JC1RoMJriptuE5ohchXoLHuzRRQA=;
	b=T/IRrjnpjcNZ+EA+O1pgi+zJWgXMxa2/4MqiHuiNOaNRwfpp8n3USQ40Y3o6mhuDTJOK
	 kNsB4saXcd0OxVxlLiav31X3DNuQxjXP/2BIs2hmLTq+6Zlr3zZVW+Z8R2Lj+gOQ9ZBMh
	 tVpcdQD3UvTEg4UVUhTgFtOY34MnpLAPeX1RWZpKcPtZ7xKzu/sjoeczZCIhs+dkgGYNZ
	 Rd2qzQxXPSthzbcot7UHlw4h9Pk2RCnQ3Yi/R9jpL95kxYB8HLll2fEfjWGvOaP4WKdAB
	 E4GIao2VEWa9VbuYg4mmCmXiwF9OiAjXjDFABm7m7xiNBRAa9Uqx3CeiZNZGqv+8fKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=U72Zu1aQ;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068A0606A33D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 068A0606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=U72Zu1aQ
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1616478a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:44:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626642; x=1798231442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KBS628HYivJEL92JC1RoMJriptuE5ohchXoLHuzRRQA=;
        b=XhllseuAe+MPr1uEv58oo99wKtCf1GHoeTTwIMlIjVZQ2YUxzmEippHr1ccD++/6Rn
         UlJOuAWHShejpgP8D5d76xnddQbAELtR0gEohU9daIUOhCrIMiHbq80aY4W2NMOspyjN
         pA6sk2eEyL7rfEj/H1dGO7tC34JIlvwR4Vwv2zmQQVc0f14La/hzwH0SXsXdWmDNvitK
         eG69u4GwCcJnqTxDquLRLT5Id1Xs1wjJF9N5GFupPIXaZmtHXL2SzNYXqh6fTn9L0KIb
         wZzu9aeYnSD3awHEaxuKz7/vworTWOk/hIPZjHlACiqBMhku0zERziUF35nE8KoVj6aJ
         Pptw==
X-Forwarded-Encrypted: i=1; AL+hErHnyHOwNxi8b2th29Sd4nOo31OqcD21qJ48NIKmk3pTvoMMXp7JPp892Q4js+wRl3DbSb7XD4pbYZqUAyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHntZB6v/cE5Ur4WIBsJCpX7EXwTcClUTzM1HldB29+hZTsDxiC
	nOvAbLgz488Hggv89AT7tWEsMou+1u5GgZwlp92aWl0uLlDnaahUrELyeWj6pACb0VFUceT71cm
	CTz+UbBx4vy3ui2gyf3D0kQwN1PyH8hKSNmMNIoEFjuqDScvVR0CohGFkZN0gR1aTEpVzkD2xCJ
	i6eE2DTUMDRFWI4JXSWtxFIV4I8Tb5v/lGCR8aRj2ICiwz75Kn6iUh2cJU1qyRmZJh6rgVl2bP2
	skhF5Y2ATjAzeBe
X-Gm-Gg: AZFdTZeUxNSNIQP7u3RbxKGHuoDbB9G1Xwt+YPbMVAUROyTWHTeqBkRHOcZNR3eWD2d
	0p2cHVdlG+HCryH1SQ9hbQhPUFOXTbZq0aNCrm+vv9f7i9Gwf8CNNOIX8AoZgXq8E/dQjmNM6nl
	DKIeHWo5Pvy15Lv7xRBZIhfSOL0EVneBvP3ScbPG7AkFElx/CQCqMRKFkz4qiS8QsQ2UNHXnyCG
	vy8c6Xc/nN5EBtbYpu5afDqHwTXEoRlU8oXcPoLFe2YKOfI0OqWTDKMJoEKdp+2jGCPZb9hEioJ
	IWTt3li5yNoaYl/E3I7noFojBppDdgtgFArwGZbMmXenmnYcftGrMlH2ikq3AXgjqwW1NJPah8n
	GrZqI+cbg3ByeJM8sFtiuRbxmbGUCfMPr4UkqXlXfCk0dGge+aeZdG2xO3NcYErL3nP+HbfVWJw
	CYdC0JT1AlhAVZ0an6zsoK6qN7502oiTM44reRG2dP
X-Received: by 2002:a17:90b:52cf:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b9701fa1cemr4575166a91.26.1797626642326;
        Fri, 18 Dec 2026 12:44:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9a6b31081sm356999a91.8.2026.12.18.12.44.01
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:44:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d6036854so6224002c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:44:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797626640; x=1798231440; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KBS628HYivJEL92JC1RoMJriptuE5ohchXoLHuzRRQA=;
        b=U72Zu1aQPAVtM1Q2lAmpVx8lVhiWVBgns9s6fFx7xWCunGcy4gdtc9Nxh7d/aS90AX
         Axeq0OHPkFduo8DEL3CZ+XGhPywk+3eOouzuETv7zdSv1DTTtZgZfnQVWovx/9uoYWXm
         5e9HRD2IsFD9gCXNn/Oej6AAKKM0ykAP/HlSM=
X-Forwarded-Encrypted: i=1; AL+hErFXvdyC2HmTYQWjcNKY+Un7070ZoaOCTHbSttUsnefwok+AA4IjUclJU02PF4ZpKYRDgdJD9GWs0mXYjq8=@vger.kernel.org
X-Received: by 2002:a05:7022:b191:20b0:1b6:2f95:597c with SMTP id a92af1059eb24-1bc0b8637b3mr7209906c88.21.1797626640245;
        Fri, 18 Dec 2026 12:44:00 -0800 (PST)
X-Received: by 2002:a05:7022:b191:20b0:1b6:2f95:597c with SMTP id a92af1059eb24-1bc0b8637b3mr7209866c88.21.1797626639522;
        Fri, 18 Dec 2026 12:43:59 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bf3f4d4bf2sm6803093c88.13.2026.12.18.12.43.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:43:59 -0800 (PST)
From: Kamal Dasu <kamal.dasu@broadcom.com>
To: linux-mmc@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>
Cc: Kamal Dasu <kamal.dasu@broadcom.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-kernel@vger.kernel.org,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Subject: [PATCH v8 5/6] mmc: block: Add a card event notifier
Date: Fri, 18 Dec 2026 15:43:39 -0500
Message-Id: <20261218204340.226441-6-kamal.dasu@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218204340.226441-1-kamal.dasu@broadcom.com>
References: <20261218204340.226441-1-kamal.dasu@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Add an interface for code that has to follow the card behind an MMC
block device, such as a pstore backend.

mmc_blk_register_notifier() reports MMC_BLK_CARD_ADDED, with the card
and its gendisk, once mmc_blk_probe() has succeeded, and
MMC_BLK_CARD_REMOVED at the start of mmc_blk_remove(). Registering also
reports every card that is already probed, under the same lock as the
events, so a user that loads late cannot miss a removal or see a card
whose probe failed. A card reported as added is reported as removed
before its disk goes away.

mmc_blk_select_user_area() switches the card to the user area through
mmc_blk_part_switch(), so that code issuing its own requests leaves the
block driver's record of the current partition correct.

Signed-off-by: Kamal Dasu <kamal.dasu@broadcom.com>
---
 drivers/mmc/core/block.c | 108 +++++++++++++++++++++++++++++++++++++++
 drivers/mmc/core/block.h |  29 +++++++++++
 2 files changed, 137 insertions(+)

diff --git a/drivers/mmc/core/block.c b/drivers/mmc/core/block.c
index c03eb77f0348..75c77c17455a 100644
--- a/drivers/mmc/core/block.c
+++ b/drivers/mmc/core/block.c
@@ -117,6 +117,7 @@ struct mmc_blk_data {
 	struct mmc_queue queue;
 	struct list_head part;
 	struct list_head rpmbs;
+	struct list_head event_node;
 
 	unsigned int	flags;
 #define MMC_BLK_CMD23	(1 << 0)	/* Can do SET_BLOCK_COUNT for multiblock */
@@ -2538,6 +2539,7 @@ static struct mmc_blk_data *mmc_blk_alloc_req(struct mmc_card *card,
 	}
 
 	INIT_LIST_HEAD(&md->part);
+	INIT_LIST_HEAD(&md->event_node);
 	INIT_LIST_HEAD(&md->rpmbs);
 	kref_init(&md->kref);
 
@@ -3200,6 +3202,110 @@ static void mmc_blk_rpmb_add(struct mmc_card *card)
 	}
 }
 
+static RAW_NOTIFIER_HEAD(mmc_blk_notifier);
+static LIST_HEAD(mmc_blk_cards);
+static DEFINE_MUTEX(mmc_blk_events_lock);
+
+/**
+ * mmc_blk_register_notifier - get told about cards gaining or losing a disk
+ * @nb: notifier block, called with MMC_BLK_CARD_ADDED or MMC_BLK_CARD_REMOVED
+ *	and a struct mmc_blk_event_data
+ *
+ * MMC_BLK_CARD_ADDED is also sent for every card that is already probed,
+ * before this returns. Events are serialized, so a card seen as added is
+ * reported as removed before its disk goes away.
+ *
+ * Callbacks run in process context with the events lock held, so they may
+ * sleep, but must not register or unregister a notifier. The pointers in
+ * struct mmc_blk_event_data are only valid until the callback returns, take
+ * a reference to keep the card.
+ *
+ * Return: 0 on success, or a negative errno.
+ */
+int mmc_blk_register_notifier(struct notifier_block *nb)
+{
+	struct mmc_blk_data *md;
+	int ret;
+
+	mutex_lock(&mmc_blk_events_lock);
+	ret = raw_notifier_chain_register(&mmc_blk_notifier, nb);
+	if (!ret) {
+		list_for_each_entry(md, &mmc_blk_cards, event_node) {
+			struct mmc_blk_event_data data = {
+				.card = md->queue.card,
+				.disk = md->disk,
+			};
+
+			nb->notifier_call(nb, MMC_BLK_CARD_ADDED, &data);
+		}
+	}
+	mutex_unlock(&mmc_blk_events_lock);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(mmc_blk_register_notifier);
+
+/**
+ * mmc_blk_unregister_notifier - stop being told about cards
+ * @nb: notifier block that was passed to mmc_blk_register_notifier()
+ *
+ * No callback is running or starts once this returns. No event is sent for
+ * the cards that are still probed, so a caller that holds a card has to drop
+ * it itself.
+ */
+void mmc_blk_unregister_notifier(struct notifier_block *nb)
+{
+	mutex_lock(&mmc_blk_events_lock);
+	raw_notifier_chain_unregister(&mmc_blk_notifier, nb);
+	mutex_unlock(&mmc_blk_events_lock);
+}
+EXPORT_SYMBOL_GPL(mmc_blk_unregister_notifier);
+
+static void mmc_blk_card_added(struct mmc_blk_data *md)
+{
+	struct mmc_blk_event_data data = { .card = md->queue.card, .disk = md->disk };
+
+	mutex_lock(&mmc_blk_events_lock);
+	list_add_tail(&md->event_node, &mmc_blk_cards);
+	raw_notifier_call_chain(&mmc_blk_notifier, MMC_BLK_CARD_ADDED, &data);
+	mutex_unlock(&mmc_blk_events_lock);
+}
+
+static void mmc_blk_card_removed(struct mmc_blk_data *md)
+{
+	struct mmc_blk_event_data data = { .card = md->queue.card, .disk = md->disk };
+
+	mutex_lock(&mmc_blk_events_lock);
+	list_del_init(&md->event_node);
+	raw_notifier_call_chain(&mmc_blk_notifier, MMC_BLK_CARD_REMOVED, &data);
+	mutex_unlock(&mmc_blk_events_lock);
+}
+
+/**
+ * mmc_blk_select_user_area - switch the card to the user area
+ * @card: the card, with its host claimed
+ *
+ * Unlike a plain CMD6, this keeps the block driver's record of the current
+ * partition in step with the card, and leaving the RPMB partition enables the
+ * command queue again if it was on before.
+ *
+ * The caller has to keep the card from being removed meanwhile: it is told
+ * with MMC_BLK_CARD_REMOVED, which is sent before the block device data is
+ * freed, and must stop calling this and wait for its users before it returns.
+ *
+ * Return: 0 on success, -ENODEV if the block driver is not bound to the
+ * card, or another negative errno.
+ */
+int mmc_blk_select_user_area(struct mmc_card *card)
+{
+	/* The block driver may have been unbound from the card already */
+	if (!dev_get_drvdata(&card->dev))
+		return -ENODEV;
+
+	return mmc_blk_part_switch(card, 0);
+}
+EXPORT_SYMBOL_GPL(mmc_blk_select_user_area);
+
 static int mmc_blk_probe(struct mmc_card *card)
 {
 	struct mmc_blk_data *md;
@@ -3247,6 +3353,7 @@ static int mmc_blk_probe(struct mmc_card *card)
 	}
 
 	mmc_blk_rpmb_add(card);
+	mmc_blk_card_added(md);
 
 	return 0;
 
@@ -3262,6 +3369,7 @@ static void mmc_blk_remove(struct mmc_card *card)
 {
 	struct mmc_blk_data *md = dev_get_drvdata(&card->dev);
 
+	mmc_blk_card_removed(md);
 	mmc_blk_remove_debugfs(card, md);
 	mmc_blk_remove_parts(card, md);
 	pm_runtime_get_sync(&card->dev);
diff --git a/drivers/mmc/core/block.h b/drivers/mmc/core/block.h
index 31153f656f41..df1038f6dc49 100644
--- a/drivers/mmc/core/block.h
+++ b/drivers/mmc/core/block.h
@@ -17,4 +17,33 @@ struct work_struct;
 
 void mmc_blk_mq_complete_work(struct work_struct *work);
 
+struct mmc_card;
+struct gendisk;
+struct notifier_block;
+
+enum mmc_blk_event {
+	MMC_BLK_CARD_ADDED,
+	MMC_BLK_CARD_REMOVED,
+};
+
+/**
+ * struct mmc_blk_event_data - payload of the MMC block notifier events
+ * @card: card behind the disk
+ * @disk: disk of the card's main block device
+ *
+ * Both pointers are valid only until the notifier callback returns, for
+ * MMC_BLK_CARD_REMOVED only until the notifier chain returns. Take a
+ * reference, for example with get_device(&card->dev), to keep the card. That
+ * does not keep card->host: finish all accesses to it before returning from
+ * MMC_BLK_CARD_REMOVED and before mmc_blk_unregister_notifier().
+ */
+struct mmc_blk_event_data {
+	struct mmc_card *card;
+	struct gendisk *disk;
+};
+
+int mmc_blk_register_notifier(struct notifier_block *nb);
+void mmc_blk_unregister_notifier(struct notifier_block *nb);
+int mmc_blk_select_user_area(struct mmc_card *card);
+
 #endif
-- 
2.34.1

