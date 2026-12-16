Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454552;
	b=lY6D5zYya4O+vKePRZtMejDITMr+OrYtwrA+Pwx2ymLSvG+HA1z067kmmUBtUmWW7njp
	 8W6k6ir33uVhJNcHhSHhzPW6r4JhNk6QvnXyG0xGtn0qDcLbLpqfQ2EvChuuROeCArBTT
	 qkGTD9HMgmNMbdxEZ/cXa4Eo8W6+Qwc3ZqUMewTsP/q8UcFIbhEZHYB8Vd9tTNKp7ELwq
	 WaOaVE7yRxBg0CXQJNooqGEIv/bqro3LrVGZMKOsiScew9Xbe10E4WyfrwINQwMGzhhFp
	 bkXl2ZfRni6tA9dO+g5jwF8XopH09r3qp7mE6kBUGxlkX//Mu6uVhKhMam30QJoOPDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ibk8qELkhqsiKNwqJyeeuIZsKVeEJhL5wnrKmL178oQ=;
	b=qSQeOsQnJarMnCYOz49+3vvTLjJfjSokx5q4houCd7/4f8kPpJifnRENmzShl7vTvnkq
	 nOr21YYBis23jBxcVIJvtClY4cCxzkr1eUCOBMreLAWR4+DSuX/lp/XJq1eJwXldpW9Uu
	 kLffrXzD3jHqyzrpg00gJUQuRB5KYELzezw/grQuzbJk+tt0jOxkHJ8pU3TZWexA85Sn3
	 vFWcP6N8kMvHFC4k8l7N22kGuHIVkEqgHbM2AT8phLH/wazW2vByMt2IaYGcEwQbSshpa
	 u7LD+0buLf8I7Lv627yIA9P/GrWPPqMB5SyhZhRtFv2Cb8Gm6SBJs3XcrutTxmjznjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="uLQ/YiSD";
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C1B606A692
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C1B606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=uLQ/YiSD
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-847ac7ccd85so2187020a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797454550; x=1798059350; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ibk8qELkhqsiKNwqJyeeuIZsKVeEJhL5wnrKmL178oQ=;
        b=uLQ/YiSDi6itRkYxCcf28kF4RHgYKCeroJNUqOtvD55JtRVdZNV3lD9K+Gfizd7owY
         QIwohHpA1CzVzpGyGkFl+bVfRl00sRkAcRtLH/jjlByD41y0fehlF06DGEDhMWKYI7D5
         P1bfK8Nf0FxX62zqhVRp4Lw1kqHvwaqg6TMgeltkEBHxGtC9HoqTr2bmPe2NjQTv9qFJ
         CVrfsFHBWjPYaS0XP/fDoUyIqiOgB6gpacJi4B58G30CRHeAatJD1h78vECy3S6uzM2n
         rCdVQPYYQLsI6ZvtboIOlGGjGc2f+MWqCilvZ+SEb2zXL7poYIbt0EFADtvlvRtUmwQT
         2Q5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454550; x=1798059350;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ibk8qELkhqsiKNwqJyeeuIZsKVeEJhL5wnrKmL178oQ=;
        b=V4XeFZHMSM2rx8EWPAx9674Mz64xO28Y827Xfdm2TCDMmHAYi/5WWXnQku0BrJs9TN
         vRJ8wB37/iWIwJXF12yhNi5oePRBUoHsIU0AOiMUNNNc2fep0xzeYru/ZAfHhl4t2IwZ
         Q3yrq63nDZ1+z4F5t+rT1Y9gBXkYPAoZ4JOErSM60XQSqgySaVuvRSqKVMBB84stuMnX
         CXqfxeoBxkGkgxv+0oPL1SSjpQzS8fzXY4c2SN4SkAVJuXLpfD5mT2xhtbr87ICLXuYf
         WuNqjK7VRorloEviJxQhHIeZVfrocizQaZRx2poEWnhq2VlXRKbJLRz07ORamNr5DE9T
         YJog==
X-Forwarded-Encrypted: i=1; AL+hErGizH5OJqPHGBMRHNch8qBcZMoHYcYs6Mhr7N1Smu+73WGpKmAVNyKAmm9ow8ntMVFHdy0sp0EH/HSEmsY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5ajdpmY15or7WbywD1ZHlyJAi1oKYyT8Glvp+NgkrQPo3b9Ow
	MXRL6DLwIJEcTWwLDSOor+dxwjCXBh6iqUf6tp2pAnGGccatkDyNOJFx75r7oLjSLE8=
X-Gm-Gg: AZFdTZcK3VYlbN8X5e6rFo/gIE7XhdJgLmEN8t7WnQC2sAS5Ob4O27BSnNnL922Bk3i
	vxFcIucFipFYgKHQUAV4HBYraM0TTbYIF/H52IJXezI/BnzPvNbHrvwZSqx2PKwsH91xG7Pkm+z
	WAyityx1Pfkm5v3Nf1fRt6I2TgIETzg3TvTKbvD71bPMnA2qjeaYngT6hMidVFls3uM6xJNuOaP
	iW9OhDnkCYUwg1BkSwY16XcOpMUczCXcPflIpJosc5Mge1Upfy5Uapn1rRDaWRarlr7gBHpgcnL
	GzdoRYC7/HMiZi6EbKTy9fFYqSuZ1pAbxt1De4aW9y+JetDAF4NfDMxX4v0/PKE0pi5Iein5ps7
	aZs3QhxeEYFbEN/ISBYmMsyxTCtULaHaC9OfccJvg0rHQ8qerNNz29/hTMfFJ3uM3kI2uJC9HJ8
	bx9udy6GmphxRt7+X0hExrE3eKaDuRI+TiMeF75mgrltiWuOSpYr4+1ZFOgycQLHVYaU540NJk9
	wyLhMwbTFnB+5GFquQ1/7cMCcKzqidrhZoW+Mzyz0bz/B3v1dN/QovIDhO+5kGQWB5j27hU8Cxd
	OQObgkuME3va5Tqai/kPBWF1/OhorKKeOl/uBZtPqOctgdhaL3XGTwShOg==
X-Received: by 2002:a05:6830:82ee:b0:862:a0ce:f554 with SMTP id 46e09a7af769-866196bcf88mr3366506a34.9.1797454550246;
        Wed, 16 Dec 2026 12:55:50 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm6724332a34.2.2026.12.16.12.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:55:50 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: bhelgaas@google.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	andrea.porta@suse.com,
	alexander.stein@ew.tq-group.com,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Subject: [PATCH v6 2/2] PCI: of: update PCI function ranges dynamically
Date: Wed, 16 Dec 2026 14:55:43 -0600
Message-ID: <20261216205544.2437831-3-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216205544.2437831-1-elder@riscstar.com>
References: <20261216205544.2437831-1-elder@riscstar.com>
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

If a PCI function with a devicetree node has a pci-ep-bus subnode,
it must define a ranges property to specify how the endpoint's
BAR addresses map to addresses on the endpoint bus. This mapping
cannot be done statically, because BAR addresses are assigned at
enumeration time.

The PCI_DYNAMIC_OF_NODES Kconfig option enables a devicetree node
for a PCI *bridge* to be created by of_pci_make_dev_node(). It is
also possible to create a devicetree node for a PCI *function*
using a final fixup PCI quirk.

Currently, if of_pci_make_dev_node() finds the device already has
a devicetree node, it leaves it alone. Certain platforms (like
the Toshiba TC9564) have a devicetree node defined for its PCI
functions in advance, and as a result even if the PCI quirk
described above is used, of_pci_make_dev_node() will leave the
devicetree node untouched.

For platforms like this, we want of_pci_make_dev_node() to
generate and apply a devicetree ranges property that incorporates
the dynamically assigned BAR addresses.

This patch modifies of_pci_make_dev_node() so that a PCI device
with a pre-existing devicetree node is not simply ignored. Instead,
if the device is a PCI function (not a bridge), *and* it has a
"pci-ep-bus" child, a new ranges property is generated using the
function's assigned addresses, and the devicetree is updated.

The exception is that if a PCI function's ranges property already
specifies a value (i.e., it's not just "ranges;"), that value
is preserved rather than being updated.

As a result, addresses within a pci-ep-bus are mapped correctly
even when the endpoint's devicetree node is created statically.
This has been verified by Andrea della Porta (with both static
and dynamic ranges properties) on the Raspberry Pi 5 RP1. It has
also been verified by Alexander Stein on an FPGA attached to an
NXP i.MX 8M Plus.

Tested-by: Andrea della Porta <andrea.porta@suse.com>
Tested-by: Alexander Stein <alexander.stein@ew.tq-group.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v6: - of_pci_make_dev_node() now unconditionally updates the ranges property
      for a pre-existing PCI function node with a "pci-ep-bus" sub-node
    - of_pci_update_endpoint_node_ranges() now properly frees the value
      and property structure on error.

 drivers/pci/of.c          | 99 +++++++++++++++++++++++++++++++++++----
 drivers/pci/of_property.c |  2 +-
 drivers/pci/pci.h         |  1 +
 3 files changed, 93 insertions(+), 9 deletions(-)

diff --git a/drivers/pci/of.c b/drivers/pci/of.c
index 03181e472f77b..48d2d249af8c9 100644
--- a/drivers/pci/of.c
+++ b/drivers/pci/of.c
@@ -17,6 +17,9 @@
 #include <linux/of_pci.h>
 #include <linux/platform_device.h>
 #include <linux/pm_wakeirq.h>
+
+#include <asm/byteorder.h>
+
 #include "pci.h"
 
 #ifdef CONFIG_PCI
@@ -742,20 +745,100 @@ void of_pci_remove_node(struct pci_dev *pdev)
 	of_node_put(np);
 }
 
+/* Returns true if the ranges property was added or updated successfully */
+static bool of_pci_update_endpoint_node_ranges(struct pci_dev *pdev)
+{
+	struct device_node *np = pci_device_to_OF_node(pdev);
+	struct property *prop;
+	u32 *value;
+	u32 size;
+
+	prop = kzalloc_obj(*prop);
+	if (!prop)
+		return false;
+
+	value = of_pci_build_prop_ranges(pdev, &size);
+	if (!value)
+		goto err_free_prop;
+
+	prop->name = kstrdup("ranges", GFP_KERNEL);
+	if (!prop->name)
+		goto err_free_value;
+	prop->length = size * sizeof(u32);
+	prop->value = value;
+
+	/* The property value needs to be in big-endian byte order */
+	while (size--)
+		cpu_to_be32s(value++);
+
+	/* of_update_property() consumes the allocated property */
+	of_update_property(np, prop);
+
+	return true;
+
+err_free_value:
+	kfree(value);
+err_free_prop:
+	kfree(prop);
+
+	return false;
+}
+
+/*
+ * Create a devicetree node for a PCI device. If the device is a bridge
+ * and it already has a devicetree node, there's nothing further to do.
+ * If it is a bridge without an existing devicetree node, one is created
+ * dynamically.
+ *
+ * This function can also be called (via PCI quirk) for a PCI endpoint
+ * (function) that implements a PCI endpoint bus. As with a PCI bridge,
+ * if the endpoint has no existing devicetree node, one is created
+ * dynamically. The node will include a ranges property that maps
+ * BAR-relative addresses in the child to the PCI address ranges
+ * assigned to the PCI endpoint BARs.
+ *
+ * If an endpoint already has a devicetree node, and it includes a
+ * "pci-ep-bus" sub-node, its ranges property must still be dynamically
+ * populated so that it can take into account the BAR ranges assigned
+ * during PCI enumeration.
+ */
 void of_pci_make_dev_node(struct pci_dev *pdev)
 {
-	struct device_node *ppnode, *np = NULL;
+	struct device_node *np = pci_device_to_OF_node(pdev);
+	struct device *dev = &pdev->dev;
+	struct device_node *ppnode;
+	struct of_changeset *cset;
 	const char *pci_type;
-	struct of_changeset *cset;
 	const char *name;
 	int ret;
 
-	/*
-	 * If there is already a device tree node linked to this device,
-	 * return immediately.
-	 */
-	if (pci_device_to_OF_node(pdev))
+	/* See if the PCI device already has a devicetree node */
+	if (np) {
+		struct device_node *child;
+
+		/* Nothing further needed for a bridge */
+		if (pci_is_bridge(pdev))
+			return;
+
+		/*
+		 * A ranges property is only needed if the endpoint's
+		 * devicetree node includes a "pci-ep-bus" sub-node.
+		 */
+		child = of_get_child_by_name(np, "pci-ep-bus");
+		if (!child)
+			return;
+		of_node_put(child);
+
+		/*
+		 * Otherwise create a ranges property, defining an entry for
+		 * each BAR, and map BAR offsets to the PCI bus address based
+		 * on the BAR's assigned range.
+		 */
+		if (!of_pci_update_endpoint_node_ranges(pdev))
+			dev_err(dev, "failed to update ranges property\n");
+
 		return;
+	}
 
 	/* Check if there is device tree node for parent device */
 	if (!pdev->bus->self)
@@ -794,7 +877,7 @@ void of_pci_make_dev_node(struct pci_dev *pdev)
 
 	np->data = cset;
 
-	ret = device_add_of_node(&pdev->dev, np);
+	ret = device_add_of_node(dev, np);
 	if (ret)
 		goto out_revert_cset;
 
diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
index e79965ca77948..f37b91130c587 100644
--- a/drivers/pci/of_property.c
+++ b/drivers/pci/of_property.c
@@ -122,7 +122,7 @@ static int of_pci_prop_bus_range(struct pci_dev *pdev,
  *
  * Caller is responsible for ensuring the returned pointer gets freed.
  */
-static u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
+u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
 {
 	bool bridge_device = pci_is_bridge(pdev);
 	struct of_pci_range_entry *entries;
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 339ecad8c1914..ff568037beff9 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -1418,6 +1418,7 @@ struct of_changeset;
 #ifdef CONFIG_PCI_DYNAMIC_OF_NODES
 void of_pci_make_dev_node(struct pci_dev *pdev);
 void of_pci_remove_node(struct pci_dev *pdev);
+u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count);
 int of_pci_add_properties(struct pci_dev *pdev, struct of_changeset *ocs,
 			  struct device_node *np);
 void of_pci_make_host_bridge_node(struct pci_host_bridge *bridge);
-- 
2.53.0

