Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843718;
	b=FTO0rMHilOqQhK/ukw9Zk6CEPrITxDbE8Ww6NSBtXexwmYaDyI3ZPOH15F1qq1RNqEZW
	 /reDIvBXTJ/SDfI23xg+FyqtFc957HiVUc+H6sB6DfVoXockIyMPzrvDxhLPRJDjeCLDZ
	 oGE7tCGi48X/Y6nO4swDAdZpRK5GfRlIXKXWp7M5+NX2r/CfNtdAJwTQZGgZNtj0JQM00
	 dK69sV0tdFs9XGbCMWGik7NSY2XWlOhee0FP0zJOFKFYXfu2b362yw5zNqRasTZ6R6Xk5
	 9rxi+cKa63PRQOVnjEmSfj1lPMfpnvRkGIl18ZLACpJy9Kunxmb+Xi/XlKccbYHN5Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/UMUa9D8Ag8SabncFccb4JJeH2sjxAW9s1h3W8lB3cM=;
	b=uHszDKp41DylMc+3M/ZDh4PwNW2DzxlQAgbNAsMgZnTbMTjjJ1P6ovo+Prjey10OqeM/
	 MYTSdC3q+kL0z0EuUqxpr/0SccgkMrSDpHkI/4Y5UneCbXNlCm7DX+AlHy4xunJ45DOB5
	 xycPEVOAgO8yBVTvuASAY4GhDwQRiGtmpJBZmG5AIu4FSwGwXGj0Bp9V8CiEPUh9/5aG1
	 etJ8Ip/jY4IS/hrWrPFntNCjX2kTSi776iGHLg/UvcUB6TC6gCjIKGiuS3Yh4uuI0t7CS
	 7PcQroQSKMa9Akl6gEYjMPGj3EprQhzL89aAgldkXMh2UXlOBlq7aORinQ3iVoqXg5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=TPHFyBIL;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15E1606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F15E1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=TPHFyBIL
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-70059e4dab6so696584eaf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796843717; x=1797448517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/UMUa9D8Ag8SabncFccb4JJeH2sjxAW9s1h3W8lB3cM=;
        b=TPHFyBILfKuB8F355poFNiGWPhrmnxfHL513tl//M7g1gm9IIu3iyzO64kRzNaWv8b
         a3UuhbPIeOUE2nwqcCXqxCfs8ySFqg5UW+Ia/sGYfrg1Ha9kmNJhVvooJJ4GvPldzccZ
         XumPoERbS8G03JOk1K9jEPTveQFQU0Ajt2q2+e/xzFJgvYAf1CNpXa6DXOKDviGS32oe
         ICu+rVq2NgtkWEYNA19wPudtV19lGJnUggduupX7gFVW87+nEQ6boQg7+LYfPmPujGxm
         VAVSq6S20QPtZJmkURFwLCkMyjKnm+EEawa2BBWntVlsR5RCFFdW/vuqnJa0u+au0cKd
         uWHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843717; x=1797448517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/UMUa9D8Ag8SabncFccb4JJeH2sjxAW9s1h3W8lB3cM=;
        b=kb1vocJkA1lfPSFudanQa3u7mDDLpY9SJeSEWV0BCO7Ck6uS40SjclbEHjMSiq+VF8
         1E5PY5ZvJ3Lk6eNQKDzq0qXwcfCTSduc/p+1ISdMkEuM2YIXdGEE/8+qOetviTIZJw68
         dFi7OEPpbyGLBWkBMi1/6Eq6/Nv0wfLEgOujLyrtzJURTFGiOnORxv8nyB5/TL4aKGch
         3mnt4XACgwiddFj1sD4sQUbTi2puyWk2GH7O9VlprjqbzXnr5TDSMnnLCEw+Q+fZaSTd
         kpE4pYjnRzf+axsQ1EbYsxklY7R0uCPMRT3CLtLJOMdvjuNdXZL+Wauqb6po57XOI1CK
         kXJA==
X-Forwarded-Encrypted: i=1; AL+hErE30Rowm2LWRa2vY2O6sRH/9RE40PuKSoyE+jmNLq8luRklx5Jwt77d6282n6vcbOwx1O96Y9wgP1B5Emg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gmkfNaIyrP1219jShrdNPiiCKSwZllM8NAk4/pBo+i2pJAYBy
	YBqnc+NiIHew4/8/N7Au1vxdHd8yghrqGclPJEzFc/5NB0rKAJBPAjl7I6gdKbyxg1c=
X-Gm-Gg: AZFdTZfapFs6lTPq5gzxa8aWx7PxDU7ORbHR4Ou/hXjrqUfVI89DlhkuewpPnke/R7c
	2ugXs6wOMTmCeG+BTRYRU1TLnxDWWOGReKv8uhp4GjAgpfzkHLJZbLZRA4us03zraPrhNL6qtp1
	grXJrKPBlP0gFWDZGmUXG1k0/g8z2ZHFmm2Vz0SBD8sJphsYJ/LX6/5SXUtpxjH/SUQcIbqUfwL
	Lt6+gXHrE956Rh2lnVZ38dyb+6591OA5KGtgHxb4hcBJ+Na8s81uv0LmXxmM2x4siywMPxjRQcv
	fINjna5V28oXCfSUhmfvDEtgAu+U1xKnc1WyIM/ZfwaJHJsI55eaQW5lFLpxLTIiyhx8lK3h66d
	EDbkpugvHQfxIKOq/e2NccBeFGrrm0ZGXJzdUMB+Nq4rN2+eNXCS1mVFkragQjENCo/jExbzUCE
	bASHpTwAPCt/sMz0P5gp5GxrTkFPWEWP8pSDEzRjx3P9koRCmsYlyS1BK4BFVn5UCjxG5z6i1+q
	BIdcY0GbynGmZjLwwWQhSTrGbnL/C77xso/DyK+B4fRD0rRgnPzNBKeiB6jG8oAqDV4gXV+k6mC
	+qfoZCFQeKhubFGXgyNX3IwgSGhyMKj41wFg
X-Received: by 2002:a05:6820:a78d:20b0:71a:cdb1:2f9 with SMTP id 006d021491bc7-71c29b8b57fmr2306293eaf.67.1796843716729;
        Wed, 09 Dec 2026 11:15:16 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d997c2dsm2838692a34.24.2026.12.09.11.15.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:15:16 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: bhelgaas@google.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrea della Porta <andrea.porta@suse.com>,
	Alexander Stein <alexander.stein@ew.tq-group.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Subject: [PATCH v5 2/2] PCI: of: update PCI function ranges dynamically
Date: Wed,  9 Dec 2026 13:15:05 -0600
Message-ID: <20261209191511.2042230-3-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209191511.2042230-1-elder@riscstar.com>
References: <20261209191511.2042230-1-elder@riscstar.com>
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
 drivers/pci/of.c          | 97 +++++++++++++++++++++++++++++++++++----
 drivers/pci/of_property.c |  2 +-
 drivers/pci/pci.h         |  1 +
 3 files changed, 91 insertions(+), 9 deletions(-)

diff --git a/drivers/pci/of.c b/drivers/pci/of.c
index 03181e472f77b..a21a41877f3b3 100644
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
@@ -742,20 +745,98 @@ void of_pci_remove_node(struct pci_dev *pdev)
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
+	if (!value) {
+		kfree(prop);
+		return false;
+	}
+
+	prop->name = "ranges";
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
+		unsigned int rlen = 0;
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
+		/* If the ranges property is non-empty, just keep it.*/
+		if (of_get_property(np, "ranges", &rlen) && rlen)
+			return;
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
@@ -794,7 +875,7 @@ void of_pci_make_dev_node(struct pci_dev *pdev)
 
 	np->data = cset;
 
-	ret = device_add_of_node(&pdev->dev, np);
+	ret = device_add_of_node(dev, np);
 	if (ret)
 		goto out_revert_cset;
 
diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
index b6495e41d6684..56ed4daf97bb0 100644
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
index 75e88e8be9b6e..8865ba80685cb 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -1416,6 +1416,7 @@ struct of_changeset;
 #ifdef CONFIG_PCI_DYNAMIC_OF_NODES
 void of_pci_make_dev_node(struct pci_dev *pdev);
 void of_pci_remove_node(struct pci_dev *pdev);
+u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count);
 int of_pci_add_properties(struct pci_dev *pdev, struct of_changeset *ocs,
 			  struct device_node *np);
 void of_pci_make_host_bridge_node(struct pci_host_bridge *bridge);
-- 
2.53.0

