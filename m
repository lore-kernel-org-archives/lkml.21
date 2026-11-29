Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987399;
	b=FLJJ+AALHQGm2Psn4n3Xf2qeiNeqIGDAtoCisbZvp7K55Ug5m2PSXYeirsBreDrKsX/9
	 n2v1RKR+W6T4hs8Pq0jhZBDcbNFPNoXkOy5sapwfA0vkrOOxrFoIgGbf31SrSbNP8dZYd
	 PrTN8dn4Wn/axlKD2+FeG3fJkZ32gVcqiJcoRJQ4+g493QM8YPr+v17+AWrkDCzVRefLo
	 hfHMgV6sgZnxcQWJRJduiqI8r6Tj7GmE3R6Dhu7r9VoK4wNWn0PpsxObZTLS/iJEfqkHl
	 xHRgs6BDlAFSv3eeihJMsPVilEnO1xLpGpN2hoL//+Vbe5PRWLtTgxKz0SssXBhPkfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=36ckgAOxHhtIN4RdTTBLnmFcQ1nPO9ZJdEKoPg4v404=;
	b=4R30yi5uDvfrD6OZHVWJsCsmZ2ar7tq/9OssEWS3rgYqNJ6cNCjlw3kFTKEF2/9pD5gw
	 NtrUNK39w4oFH1ija+X38WC2rL0R2vaN6acz18Wqe3KKr/8vC6fZaR3ianxG4myMcnQv9
	 exoWjrBDcUZgRiZE1qeGveJppdnURTewR8C3/3u+ttrp2v3Zzj4EgviJu9W5QHPRkKBI9
	 QPS1A9Ibi520j9AtDej2G8dyWrJvqoc9c+RZYKW9WYGmokMO4ZrH2gJFKFpYXmbzhsRF0
	 8rFQG/sL8SG71GkPHL3e1VDsMIOHKAkl+sLHGjwF7mbA6MPK0NINAsAY/M6aOf3Ostg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NjkmAn8F;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B11606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B11606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NjkmAn8F
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso712093466b.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795987397; x=1796592197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=36ckgAOxHhtIN4RdTTBLnmFcQ1nPO9ZJdEKoPg4v404=;
        b=NjkmAn8FrAddeb6+XrX1Fzy9tTuL+YOqe73KrSoXifPE6+33Fp8R4HN1tOauwF4vUe
         ezA1HzTS2xhKMD/mmNTYAynihWtm+NDkzqG6fWE8izNL7c8hburAlhNe+orazVhVh/pb
         Xn2WGECWn8z0hTl+Cee0PE89MEtWOi70NiMDyMo8namwjBFIBKMCrNJ8Z/FioNdg/pdu
         y+9l1oBcdobtQx1O+rnpEJtLKb8mphGy2g0iVSxzQ+fY56yxgRw1TQ7AagtmbKfBRw61
         O7o+++6PDAESASle09hgIE0033EM+3+Y8KbfkqJ/pVrz9OqKXvamEGlrud1p34hbUNOq
         lo0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987397; x=1796592197;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=36ckgAOxHhtIN4RdTTBLnmFcQ1nPO9ZJdEKoPg4v404=;
        b=wuB8ddcWyAepdq8ZPxfoCqjI26ualCoaPuImG0ccq9UjWIbnxNp0hO/+K78Y0e8CeY
         bEin4ydq6T0gCfxxj6B4Z3wsrkjyCmzY+XP8G/zFSAd59rRSwfFHDr5ZV/4k6e3XPixb
         QSqTJyXvZlZVQFaUnobkxzuvxNfJxEJbZgfF38SB7dcSUp1ATdVh17F5Ru7csQu3I64C
         ZMAbbfK+E1CXn7xfTpjiUrLf+LTwYu/Ci14OSxVpTAh9yq1g6o0Ht9fi01v7iPGPhBLU
         1BItnWnm7nEj2ij2qcXCYtk4LERM6W4Sis71FNdUexM5hDF+GC0uqvZrMjgLFFCDx8tk
         ashg==
X-Forwarded-Encrypted: i=1; AL+hErFYok5bCtYc/SEoS1rhhU5yNjXV4W8LZwtZNotkeVK2oisv3pv00gQh6g9JNX0PwypHcJKeRdAQVhoZLLo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EYn5xtNVsnHPUSF+yoxCpKmgbTdvUnb6w5ushj4+biA2scUBi
	/XXQ86AmU1hrafNdn9m7bP3d4DSLKXPNNBHYXSvOQaZjuhRn92Nv33Q7s4zTyjBmzg==
X-Gm-Gg: AZFdTZc953MCsIgnSL3a/5IRZiiKYQiiBZllBRV69VWBXZhO4JlL/oaWDTl1DX/xgnz
	DaCcWN25zd1+RSf98yzpjwOlHljMOkY7d/mZR/sofGw73o8zB6YgNKGzUMKDvzq1jchGq0DgDYx
	DUOPUFRLioTAsCZ2cpvgOut35IGG4voaqY2yjjqEdfwYETWNuTU/obcBZfbx7NIE/CkSYCki09R
	ZkUxkUd0n96w3Tv71yRdhERZpJd55m9tcb9BuUJrPEChgFS9P2TrPPgHPSXrA/MdLdFV7GPW7BM
	EgN3sARWFctAryfjIMvjb5vhFbG8wQlNWqAqXh6ehESkcPUKk+S7wl2bwEYPJcU1NWkQa+DmiwL
	5KS0xfnyuwUpQpvlnVW+mPvwY7vJZXwUzPqpfB0u6K9Ik2VQ/NPt9ihqZqovJvX+jIhOz5+EKnq
	srAP1VBljPCfcIZbbvN/iLJ3OY5Pyj8d22UN17Etdhy3ZJI922Vj1zmzpzwixOkqltcRij5wWoF
	zbfQGzBNbdo/NxClkhmwC6PW23y5q8WnpFutNf6eapvgEl5QC5YdqV+iiv5a/9MbtdE+EKZsVtL
	hP53+qmKHZDi3sQKSEe/ceRh6UvFyUvjIfrVsUAbz8z2BfEMR5ovnk1+ztMDOaf+kC7KVoYTTaj
	PdxtgvfJ9Z5r538aajP5CaeC1GHQtOBbZopov0h7XKihvsbOg7UxG3XVdI2ZKK06JFPaJxCdfHz
	gDhr7cyaYggUF/YlTbwC2BMqyQHEpOoTgvfvZCcpPuLRfaY9nWX/FoPnJzB4XeGjnBev1XeYecr
	IkQszIJ0qguNwaNWiIVIi11X3VbLHrNy1Q+O7ZKbCUTUdZ6V//cqLqD2qTufVCIevvl3MgQovuB
	IkDOgMtScufx
X-Received: by 2002:a17:907:2d0e:b0:c51:e820:661b with SMTP id a640c23a62f3a-c51e8209357mr394582066b.27.1795987397299;
        Sun, 29 Nov 2026 13:23:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b022e84sm1096544366b.84.2026.11.29.13.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:23:16 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Yuqiang Sun <izaiahsun@gmail.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: virt_concat: join the parts in part-concat-next order
Date: Sun, 29 Nov 2026 22:23:16 +0100
Message-ID: <20261129212316.3517322-1-julius@bairaktaris.de>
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

The partition that carries part-concat-next is the first part of the
concatenated device, and the partitions it lists follow in list order.
mtd_virt_concat_add() however appends each part to concat->subdev[]
when its partition is added, so the parts end up in partition table
order, and mtd_virt_concat_create_join() concatenates them as they
are. When the partition carrying the property is not the first of its
chain in the table, the device is assembled in the wrong order. With

	part1: partition@0 {
		reg = <0x0 0x10000>;
	};
	part0: partition@10000 {
		reg = <0x10000 0x10000>;
		part-concat-next = <&part1>;
	};

the first 64 KiB of "part1-part0-concat" are part1, so every access to
the concatenated device lands at the wrong flash offset.

Sort the parts into the order of item->nodes[], which holds them in
part-concat-next order, once all of them have been added and before the
device is created.

Fixes: 43db6366fc2d ("mtd: Add driver for concatenating devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---

Notes:
    Found while checking whether OpenWrt's concatenated flash layouts can
    move to part-concat-next. Reproduced on mtd/next in UML booted with a device tree: a test
    driver registers a RAM-backed MTD device whose 64 KiB blocks hold 'a',
    'b', 'c' and so on, and whose partitions p0 to p7 form three chains:
    p0 -> p1, p3 -> p2 and p6 -> p4, p5. Before the patch /proc/mtd lists
    "p2-p3-concat" and "p4-p5-p6-concat", whose blocks read "cd" and "efg";
    with it, "p3-p2-concat" and "p6-p4-p5-concat" read "dc" and "gef". The
    chain p0 -> p1 reads "ab" in both. mtd_virt_concat.o builds without
    warnings at W=1 for arm64 and for UML x86_64.
    
    Yuqiang Sun's teardown rework [1] and James Hilliard's retained
    concatenation patch [2] also keep each part in the slot of its node, as
    part of larger changes. This patch only orders the parts, once all of
    them are present, so subdev[] stays dense for the put and teardown
    paths and the fix can be backported on its own.
    
    [1] https://lore.kernel.org/all/20261103143953.69642-1-izaiahsun@gmail.com/
    [2] https://lore.kernel.org/all/20261115-submit-rawnand-retained-handle-lifetime-v1-v5-4-cbc49c5c5e74@gmail.com/
    
    I used Claude (Anthropic) to help write these patches.

 drivers/mtd/mtd_virt_concat.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/mtd/mtd_virt_concat.c b/drivers/mtd/mtd_virt_concat.c
index 6abc88251..37cac1ba4 100644
--- a/drivers/mtd/mtd_virt_concat.c
+++ b/drivers/mtd/mtd_virt_concat.c
@@ -284,6 +284,30 @@ int mtd_virt_concat_node_create(void)
 	return ret;
 }
 
+/**
+ * mtd_virt_concat_order - Put the parts of a concatenation in DT order
+ * @item:        concat item whose parts have all been added
+ *
+ * mtd_virt_concat_add() appends each part when its partition is added,
+ * which follows the order of the partitions in the partition table. Sort
+ * the parts into the order of @item->nodes[], which is the partition that
+ * carries "part-concat-next" followed by the partitions it lists.
+ */
+static void mtd_virt_concat_order(struct mtd_virt_concat_node *item)
+{
+	struct mtd_concat *concat = item->concat;
+	int i, j;
+
+	for (i = 0; i < concat->num_subdev; i++) {
+		for (j = i; j < concat->num_subdev; j++) {
+			if (concat->subdev[j]->dev.of_node == item->nodes[i]) {
+				swap(concat->subdev[i], concat->subdev[j]);
+				break;
+			}
+		}
+	}
+}
+
 /**
  * mtd_virt_concat_create_join - Create and register the concatenated
  *                                 MTD device.
@@ -310,6 +334,8 @@ int mtd_virt_concat_create_join(void)
 		if (item->count != concat->num_subdev) {
 			continue;
 		} else {
+			mtd_virt_concat_order(item);
+
 			/* Calculate the legth of the name of the virtual device */
 			for (idx = 0, name_sz = 0; idx < concat->num_subdev; idx++)
 				name_sz += (strlen(concat->subdev[idx]->name) + 1);

base-commit: b3b86fbd14b98c6a1786308ba0ecd666827dcb0e
-- 
2.53.0

