Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576620;
	b=ozU0GGFhpV/K20dz0alVFo+QdQEkcQzuZhH1H8LgBGXxwODY8SiS3v6Std52f3ew0NVw
	 pBRYeIA2C698r3RvXAU3qbsT9kElIlzYNAJqnpC4t7Ev968S6i1klwuDuJl6u2XAjFvKP
	 ytIo2+5O0u5ap2Wwu2U1ykB8glke8Ze5kQKM+8X1I/1F67VVziIZTWWf4EvlFoqB1kciq
	 9Pn3S2u+lCc33GEyywIKUej05ptmG9xa2TKOJOIazWYEhRJevn4+Z7kJqtna+HgKig9Vr
	 t33Fz0PrJz4CasdJjPNDg8HeqMIv8XCKUgX8SgauujkOL/ESmgpEWy8kBtHI6QJSzXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576620;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/tDXCQkhte909Nn8wxrUXtk5SR7npAj9XXqD71+BJ1s=;
	b=iPqjdvRR0swYoaLgHcMx6YRi2M6kfwPOhcexWFCgjNPyRYTXA1c1Fk4DLQBfHF/LkkI6
	 g9KNiObOPbxtv3xRc8cCxomoq1Wy+NRRow4r6RiRX6MC1+XNpBLiu73DEWCSY6jEZ9jbc
	 ELkDlhRiMvdKxemv4pdMc6HWq5su6RIS0GJK35naslVqQlE0b5QbwETLLsnRU+VkiEc/G
	 pKH/rRhK/cuH3jKRiZdPyu8SIytiSi9/o4I2+7a8DeVRBZvlh44oyVerDXlSt2/lRh2F4
	 66/LvgvpTbJh373jbrm6SwXaMVKlr957gelhwkucjRuorO7g5EqSChw7TyXZRe+W6dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=g+tKReTC;
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD68606A336
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FD68606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=g+tKReTC
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id 7C6D660000B5;
	Fri, 18 Dec 2026 07:50:13 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iI-NPRCQR003; Fri, 18 Dec 2026 07:50:12 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva130.nxp.com (Postfix) with ESMTP id B3DF760000B4;
	Fri, 18 Dec 2026 07:50:12 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com B3DF760000B4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797576612;
	bh=/tDXCQkhte909Nn8wxrUXtk5SR7npAj9XXqD71+BJ1s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=g+tKReTChylwbdTCB2I/7gQTxUzh/gdfFdfJooV3KO7rkgQVul+lCmArkTjy6TAQu
	 j54JLAwgrXXCftMX4YRWx4hc9ZyXwsz7gogqzgqJeKu4XYMomyA0jtXvZGO9BG5/3y
	 yziLmSvpaURB6za27Yn3q3I8a9yT2qmWFbL455Cxv7P9LkOU5VtNIMwLGiyRaeiPY5
	 D5PzMz4KrKHEJpfa2EbvIvnpSwPb6REr+hH6DMXTfBJU06nZespaovEuNPAz6T8V1j
	 VnI/HgH9trF6LiiN+iml10aK8sXq9klTrHrEo+14ybndkzMPaByEx3Wu9r+nrnyimQ
	 bSJEMpf1SlnMg==
Received: from lsv03900.swis.in-blr01.nxp.com (lsv03900.swis.in-blr01.nxp.com [10.12.177.15])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id C3FAB18000AE;
	Fri, 18 Dec 2026 14:50:11 +0800 (+08)
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: linux-kernel@vger.kernel.org,
	linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com,
	broonie@kernel.org,
	mfd@lists.linux.dev,
	lee@kernel.org,
	Frank.Li@nxp.com,
	lgirdwood@gmail.com
Cc: vikash.bansal@nxp.com,
	priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com,
	Lakshay Piplani <lakshay.piplani@nxp.com>
Subject: [PATCH v24 02/11] i3c: master: Fix firmware node reference ownership
Date: Fri, 18 Dec 2026 12:19:55 +0530
Message-Id: <20261218065004.3915317-3-lakshay.piplani@nxp.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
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

A boardinfo entry stores the firmware node of the device it describes and
hands that node on to the device in i3c_master_register_new_i3c_devs().
Two reference counting bugs follow from that.

device_set_node() does not take a reference, but i3c_device_release()
drops one. The device therefore releases a reference it never acquired,
so the node is put once per device registration.

The reference the entry itself takes in i3c_master_add_i3c_boardinfo() is
never released. A boardinfo entry is allocated with devm on the
controller and lives as long as the controller does, so nothing ever
drops that reference.

Take a reference when handing the node to the device, and register a
devres action that releases the entry's own reference. Register the
action after the entry is allocated so that devres, which unwinds in
reverse, runs it before that memory is freed.

Move the reference acquisition and list insertion into
i3c_master_publish_i3c_boardinfo() so that every publisher of a boardinfo
entry gets the same reference handling.

Free the entry when publication fails, so that a failed publication
leaves nothing allocated and nothing on the list.

Fixes: ee170021bee1 ("i3c: master: Use unified device property interface")
Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
---
 drivers/i3c/master.c | 61 +++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 58 insertions(+), 3 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 38cabd832783..1be196661b92 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -2243,8 +2243,13 @@ i3c_master_register_new_i3c_devs(struct i3c_master_controller *master)
 			dev_set_name(&desc->dev->dev, "%d-%02x", master->bus.id,
 				     desc->info.static_addr);
 
+		/*
+		 * device_set_node() does not take a reference while
+		 * i3c_device_release() drops one, so take it here.
+		 */
 		if (desc->boardinfo)
-			device_set_node(&desc->dev->dev, desc->boardinfo->fwnode);
+			device_set_node(&desc->dev->dev,
+					fwnode_handle_get(desc->boardinfo->fwnode));
 
 		/* If the device has IBI capability, set as wakeup capable */
 		if (master->ibi_wakeup && (desc->info.bcr & I3C_BCR_IBI_REQ_CAP))
@@ -3165,6 +3170,51 @@ i3c_master_add_i2c_boardinfo(struct i3c_master_controller *master,
 	return 0;
 }
 
+static void i3c_master_put_boardinfo_fwnode(void *data)
+{
+	struct i3c_dev_boardinfo *boardinfo = data;
+
+	fwnode_handle_put(boardinfo->fwnode);
+}
+
+/**
+ * i3c_master_publish_i3c_boardinfo() - Make a boardinfo entry visible
+ * @master: Controller the entry describes a device of.
+ * @boardinfo: Entry allocated with devm on @master, already filled in.
+ * @fwnode: Firmware node @boardinfo describes.
+ *
+ * Take the firmware node reference the entry keeps, arrange for it to be
+ * released, and add the entry to @master's list. An entry needs its own
+ * reference because it may outlive the device it describes and hands the node
+ * on to it in i3c_master_register_new_i3c_devs(). The release action is
+ * registered after @boardinfo is allocated so that devres, which unwinds in
+ * reverse, runs it before that memory is freed.
+ *
+ * Context: The caller must hold @master's bus maintenance lock, or be in a
+ *	    bus registration path where no concurrent access is possible.
+ *
+ * Return: 0 on success, or a negative error code, in which case nothing has
+ *	   been published and the reference has already been dropped.
+ */
+static int i3c_master_publish_i3c_boardinfo(struct i3c_master_controller *master,
+					    struct i3c_dev_boardinfo *boardinfo,
+					    struct fwnode_handle *fwnode)
+{
+	struct device *dev = &master->dev;
+	int ret;
+
+	boardinfo->fwnode = fwnode_handle_get(fwnode);
+
+	ret = devm_add_action_or_reset(dev, i3c_master_put_boardinfo_fwnode,
+				       boardinfo);
+	if (ret)
+		return ret;
+
+	list_add_tail(&boardinfo->node, &master->boardinfo.i3c);
+
+	return 0;
+}
+
 static int
 i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
 			     struct fwnode_handle *fwnode, u32 *reg)
@@ -3173,6 +3223,7 @@ i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
 	struct device *dev = &master->dev;
 	enum i3c_addr_slot_status addrstatus;
 	u32 init_dyn_addr = 0, static_addr_method = 0;
+	int ret;
 
 	boardinfo = devm_kzalloc_obj(dev, *boardinfo);
 	if (!boardinfo)
@@ -3234,8 +3285,12 @@ i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
 	}
 
 	boardinfo->init_dyn_addr = init_dyn_addr;
-	boardinfo->fwnode = fwnode_handle_get(fwnode);
-	list_add_tail(&boardinfo->node, &master->boardinfo.i3c);
+
+	ret = i3c_master_publish_i3c_boardinfo(master, boardinfo, fwnode);
+	if (ret) {
+		devm_kfree(dev, boardinfo);
+		return ret;
+	}
 
 	return 0;
 }
-- 
2.25.1

