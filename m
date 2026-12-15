Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370059;
	b=okfa30/3I7SytfwCwN3gWsr4WwVxkO6qvb/vhygDw9iZU56litiAHpbJJG91tqz1muLY
	 514GFRcbvwSX6Di85ZAI6+8xrxanVXOBEqo1jk5dWQaO/kqdj4/8l7AXH2kyhbDDwv43E
	 1rkwPrXqafpB7wRuKlpRpL5VXSXPBMegsOpZNhZacxDjKczChZcrRp+mfG1EbRgkZ4gtR
	 FFLjfycifXDk75yNshGvS6AljnE49r16f+tvgWTdW/xro1ue6Zi740JOLJTwVhn36PrNx
	 i3vQ833Xo3A3nzfDBykXrj8I95gS13OAY07IJj/E/4BsbkZUNVd0iUjPnaK+LIN8TGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370059;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=L1voTj+3/J+qTSib1AvAqRAbY4pwXE1ccCDlkXro9H0=;
	b=q/nUqYaG/ox3yz1Pa9Fs6EMxDTcqXpsphA8/BL5lZZQJx7ksbNtx/hT1G+N1FKFjhD98
	 bkyXRS4iuV3fy3ThmmkaWQOww/eroXWIhRyxdQWRSpdg5TlR7x9sIKf53kzltqFV/H3qe
	 WyKN9bpeXMlkEv6Mn9r1WJ8CtiCOvFs0K0nryRGeIvGG5T7p3ahfJ0NQbPzwKrTotPImH
	 vlOja4r29tpCfEtkem5tMhMemK3iVZmkGXiKZLZ/8fJ/ev4mhc6FUBopICLLc52I8nOhk
	 GszjFeD4ZwwArWw/ismEr5mQ9ci4N72wjYDza0KrsEjCbVXF+9HeMOEgp0+Pp4RZLXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bYP2HYRA;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A5B606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bYP2HYRA
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-386ab9ab619so1996938eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:27:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370058; x=1797974858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L1voTj+3/J+qTSib1AvAqRAbY4pwXE1ccCDlkXro9H0=;
        b=g9L7ZhU680l+TcRQmoC1QTdE/F0n9YtX6PMJaLby6997Ur5injCIVOLFVbB9Y+3j98
         ve5+myIbphqyUCJaw4Jlv+/qkRRouOjM0XJ48pJrw6YA4YZ/4P50yxjJZEo3g2vZ9ieQ
         IMCoAK9O74WtNlndRCc3T4fd4KjUpEu0QhR7LfVtnlS7U1xExiWZmomTVa9WPpmPix5Q
         6VvK7d9W1vEqGjvUv7H/ergjo0HbkRgv81QuWKU/wX2l3TRn83z1NEX2RLbAl7x0sydZ
         Xy7rIR4ubiX9K3VuXQiEAk7wzmSlvqIRi+y7jpACNv4xJFiyrXkpJ4OPAtRyBkALz9wz
         NY4A==
X-Forwarded-Encrypted: i=1; AL+hErEuE32UZTOzsTAQig0vN8Ao8jGFWngjujSeiUK6UtkXln50d/OElJlLq3/nqb3u3NU4Nskyq9E0lPejOSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOPrQMp/kNhnqIqJbF4NEv3A4MCOOc4rbsDNv9J90nkH1teEQF
	w2fnIR1rOqJAW6/2k3q0TrOagcPkHgAMVp53yAN0jvJ3M6YLar8qFDzcGcOVMQjxmyUx6fCtQ4M
	+pYb7qjvRU0vui9GP16YuGp6yvQnnYmvQ3RIE4bkHReFrzuR/BJL3e/5D+X5BBBjulRBMGs/7MH
	shVA4tobqBVmSbNgVy2JqWt6nBC8E3jlHGWKwnlXj9HnlsIdNcIvWrAw/Y8vbAvMG6azI76M8BQ
	CUAEFW7lc7/LZ7e
X-Gm-Gg: AZFdTZcMs+nnp9LhvC/HR8j2Y/SS1h2beYnHT+GgqAWq2i57n99PLV0kYOyk2Ejydpz
	lKEx9oWTVA+XIs4dkEX4oLSbhBSVfmGX5isc33GU0Bbhhp4IYBiZY1h7ZgXm9G3MavVa8ue0a1f
	cfOuKCkNmux2UfghfPG91HCqbI03qn7lFP6uir5WlU9rh5DGNLtfYUvFXntzMO3k6eZTLq/76lq
	VNFTgCal4A41QbdA5mzxT2JFX26B9gNuaczPhHqWH7P0x9d+JajMxerwg93jwYCWCoXHLowABEp
	mkwzbp9NGH8bL81UhSJBS7Lj//axv+C6cla2UokZjFy7iNIRqcLCC+t9oJvh82OEZNG+cm1DXsO
	9P0jP2O6CkC+Sw+CIy8HCzEEvSGLan/GjZJNJJ1D3ldl6Gq7iK3TF74la
X-Received: by 2002:a05:7300:ac81:b0:386:b894:f6dc with SMTP id 5a478bee46e88-38a53f2dc0cmr842899eec.2.1797370058210;
        Tue, 15 Dec 2026 13:27:38 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a418b5f0asm299885eec.6.2026.12.15.13.27.37
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:27:38 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso1693695eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797370056; x=1797974856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L1voTj+3/J+qTSib1AvAqRAbY4pwXE1ccCDlkXro9H0=;
        b=bYP2HYRAdUStbl/wRgVwMZAA7O3RZeO71+xqsOmVqf9JFYJcdZdNNvIszpRYtcEoLh
         ySNsMXX4XxzLa/5l8kYacIIDRe1g5aM4hYyQUhqVCpLvsbpuWDCUDAyIzosaLJvl9ITJ
         QhFzXBzfHQOeGDCWOX05pjLbwvflKe8fckT7w=
X-Forwarded-Encrypted: i=1; AL+hErExREhpz24e73W+M2FX/7oR3XT7BcTG6K30eCuFxjK4Uy60hoEyHnUs6l1DfGV+cJOePqQdP5Kw04RlWM0=@vger.kernel.org
X-Received: by 2002:a05:701a:6982:20b0:1b6:3987:ec5d with SMTP id a92af1059eb24-1b84ce12620mr854292c88.0.1797370056188;
        Tue, 15 Dec 2026 13:27:36 -0800 (PST)
X-Received: by 2002:a05:701a:6982:20b0:1b6:3987:ec5d with SMTP id a92af1059eb24-1b84ce12620mr854272c88.0.1797370055458;
        Tue, 15 Dec 2026 13:27:35 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm6121651c88.0.2026.12.15.13.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:27:35 -0800 (PST)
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
Subject: [PATCH v7 4/5] mmc: block: Add a card event notifier
Date: Tue, 15 Dec 2026 16:27:17 -0500
Message-Id: <20261215212718.4053829-5-kamal.dasu@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215212718.4053829-1-kamal.dasu@broadcom.com>
References: <20261215212718.4053829-1-kamal.dasu@broadcom.com>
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
 drivers/mmc/core/block.c | 103 +++++++++++++++++++++++++++++++++++++++
 drivers/mmc/core/block.h |  27 ++++++++++
 2 files changed, 130 insertions(+)

diff --git a/drivers/mmc/core/block.c b/drivers/mmc/core/block.c
index c03eb77f0348..25d2612f1d7d 100644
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
 
@@ -3200,6 +3202,105 @@ static void mmc_blk_rpmb_add(struct mmc_card *card)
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
+ * partition in step with the card.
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
@@ -3247,6 +3348,7 @@ static int mmc_blk_probe(struct mmc_card *card)
 	}
 
 	mmc_blk_rpmb_add(card);
+	mmc_blk_card_added(md);
 
 	return 0;
 
@@ -3262,6 +3364,7 @@ static void mmc_blk_remove(struct mmc_card *card)
 {
 	struct mmc_blk_data *md = dev_get_drvdata(&card->dev);
 
+	mmc_blk_card_removed(md);
 	mmc_blk_remove_debugfs(card, md);
 	mmc_blk_remove_parts(card, md);
 	pm_runtime_get_sync(&card->dev);
diff --git a/drivers/mmc/core/block.h b/drivers/mmc/core/block.h
index 31153f656f41..753fb65bd94f 100644
--- a/drivers/mmc/core/block.h
+++ b/drivers/mmc/core/block.h
@@ -17,4 +17,31 @@ struct work_struct;
 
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
+ * reference, for example with get_device(&card->dev), to keep the card.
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

