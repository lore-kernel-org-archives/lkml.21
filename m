Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454550;
	b=wiLZpY8TI/RNxq0qhi2/tBv4aw+cPKnqWHC6H1OdkwzqKhYXLkdWrbzXOCxT0IbU9XHx
	 QPaaMm1Dxzx/mZc/G8QTYAa6kLqgPpqe+5/izp1hjafmvLy6kyV6zB9rlwHtSFwmG+7HH
	 Wl1HiyWjVRzK0gTIetJpdnGlXmOzbVEODw8hb8nm4uj6rcuxDIvDS04bY8ivvVaNLLOLO
	 c0oDvtXbA9aCLw3CwChn1TxhkZT1PmPkmyaYSQBq01Xm616I6HRQxN3aZz/I5sNFA0GWA
	 MorDhiR0AQWF/M59REvvVqr/I94bel+uuj7OAXfHqXrP8Kp6phIheRbTN8RKEpUMmtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=st8R5lN0Vx8um3xBIutYfANR34lLEPt9k1b/VaMqDGk=;
	b=UoyOefglC7IMk7A3hE/x81r8Es8H9SnmclWMll+hq+1l6hK7+WhRVQ5j85jpARiT+x2Z
	 CAFjlSA+LiXzuQzKi28s6PapaSx/TUdjMOZ3Fis4frlZz1oLXE+vaRjG57IoA5KU58AuR
	 9w0bGQUfm7kmGP5Ja6MQQR91PARAjrOMWeohTShfJ69pFsuZHINvizdtWDUFF+OBD904x
	 mFCneBS1u6ccIPyEC2oP69l43EadVD4jXNp9MH/VxBWaQba1RWVrhObLbq8/4D/kDLDV8
	 MZK1VvPGirI+bILqJUa26bmd0Zfg0TZn2x5kAW6JnR8+GhG3u9HF3n5ov4SwSaxLD6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=t1A+x4k5;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE33606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE33606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=t1A+x4k5
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86621a2b50bso667662a34.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797454549; x=1798059349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=st8R5lN0Vx8um3xBIutYfANR34lLEPt9k1b/VaMqDGk=;
        b=t1A+x4k5lrpCwtQxrnbqEM6qFpH9ouyAlsgKC5EACEXX0KCviK1e0CZWyu9VO5CGqu
         fgzuKV2rhE+53mfhPWx8AvxoK1/sBWPAbWwrOaBDvDJVdvAt308Ihk4HF6lMaVEFO87v
         ksVN+jX82oNSlH9UoCXxu82KQd4Zpfpze1MSA27bAwwJZKYfTHkbqPVYhd6adp3261FO
         qnj4tr/UjFb5a4dwTBn2hM1+AVUm2ZcF947sUzVErnVBYMV8XL6Z5P10I08nBAoq0z8c
         hF5Y5q5eGoeSZmXoo6qbPU0PYq6zoduUrOchOEJKCu25sON3BpRaf+ceBiIjZoH6JYle
         YYuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454549; x=1798059349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=st8R5lN0Vx8um3xBIutYfANR34lLEPt9k1b/VaMqDGk=;
        b=hD6xcIIJLuOEp+FD02jbATFw3r+LtkLJcAJtW/gtqr+AqzJz/HaX2y/xu/E2tzNH8Q
         QlehBIIjQWqAAIj1xZDyB9adPEumE8COkwqK2DXMOYRBycWIYNb2WJYUA2n++CQN3flE
         gnMeGSpsonLQIxx7/YlNWRQGETKWfPCqEXXjLLCkKrNzWoyrWYj/hBd9tcNUvKkb93hg
         271RE7uByJvq/7oLj1VSdxNBA33wmGdO7wfJnqW8E+Wqzgu9jk5UPlIM8AJWri4L7E5B
         g1zlv6X27NiM1u+TzvazyYfbIGqBCw0x54V9oAVvusnV90rVmVQc2LMhC12kn9i6PKEt
         XeQQ==
X-Forwarded-Encrypted: i=1; AL+hErEClxnWBmsePjj5qI+3kJRrBQYc/z2igaQd5r1DE+xi9ZpgNraU0+VUNqRFmwxuN0gHEzFPA/q/cIIdqVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEphYAWLn75x8WfJHW/pErh17d64w+vVHd6ZUc0aBQ+1CTEoXta
	nqk0eErCV7bH188hPNV9QOePGWaF5FUrJ6PZiuBdOJTVGmkp9PmPRM4xzJoeo0+AqJo=
X-Gm-Gg: AZFdTZf3Pxg00kcFfTTdjt6g3Hv/rkH8J6Lia0TN3cVPLJCUjLcUdE8/S6R9keqyivl
	6SLkbUkrpjWbg1xtEmSIZ6D9/Qj9RcbSUNl+dJHBtZTvW4KwIsOVWBl91787MTrzq4/x46e2iy4
	v3AMLV14WuYsifUGA3kA3GiqOiHNJXU3GFz85Ot4JTBz7L9J24DkgRJrXPvdhqyjXfACLb7LJ16
	AM52K85STwl4s3ezoCWfy1doMtES3oRSi+nJGM6bZAMquSrz31UHGC3Zw3L/OrsOBWKj2AYgUHK
	5mhYBw5+6S6H9guIG7w1zamw/rmx6mpz4CkOGPbeP0qLMUFjoQH29ottBTw5dlh7etivGtviGYg
	xIBk4wmfEXNAk9Lvr5DZ8+9znKV/gerkRXEWxnUC1hpuzDNIoFvkRBfOQIBJZmaFIE5nJ5BxCwd
	Qixi8PqUf1/SazbAHGSbD9op/T3Bg8AmUZqr8+UkqZXMsCgIEFAtDutKDsUG9N0rpRDRbA00rEr
	vLc9rFI0PVayu1cvlG3hzS940jK1HilwOvOr9iY38/UgGQ3wWyGBAUARY47FmT0qhKc1IDJP8XJ
	pKoAaxAn5FI9c0PfdpKjzovwY7ShTvnt724NW7ZPxYFe7YQSQIW8WsVBYGAxb8COvCEdsPeILyY
	P/X8=
X-Received: by 2002:a05:6830:2b13:b0:863:f069:4b91 with SMTP id 46e09a7af769-8661ce0b9e0mr2855328a34.11.1797454549234;
        Wed, 16 Dec 2026 12:55:49 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm6724332a34.2.2026.12.16.12.55.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:55:48 -0800 (PST)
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
Subject: [PATCH v6 1/2] PCI: of: create a helper for building a ranges property
Date: Wed, 16 Dec 2026 14:55:42 -0600
Message-ID: <20261216205544.2437831-2-elder@riscstar.com>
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

Move the bulk of what happens inside of_pci_prop_ranges() into
a helper function that builds up the value to be passed to
of_changeset_add_prop_u32_array().

This helper, of_pci_build_prop_ranges(), will be used in the next
commit to build the ranges property for a statically-defined PCI
endpoint devicetree node when it has a "pci-ep-bus" sub-node.

Tested-by: Andrea della Porta <andrea.porta@suse.com>
Tested-by: Alexander Stein <alexander.stein@ew.tq-group.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v6: - of_pci_build_prop_ranges() no longer counts resources, it uses
      an array of the maximum number supported.
    - A comment that referred to the wrong data type was corrected
    - A loop points a local variable at an array entry, rather than
      advancing a pre-initialized pointer (with ++)
    - The value allocated in of_pci_prop_ranges() is now freed after
      it has been passed to of_changeset_add_prop_u32_array()

 drivers/pci/of_property.c | 119 +++++++++++++++++++++++++-------------
 1 file changed, 78 insertions(+), 41 deletions(-)

diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
index bc0827e73871f..e79965ca77948 100644
--- a/drivers/pci/of_property.c
+++ b/drivers/pci/of_property.c
@@ -8,6 +8,10 @@
 #include <linux/of_irq.h>
 #include <linux/bitfield.h>
 #include <linux/bits.h>
+#include <linux/ioport.h>
+#include <linux/slab.h>
+#include <linux/wordpart.h>
+
 #include "pci.h"
 
 #define OF_PCI_ADDRESS_CELLS		3
@@ -104,58 +108,91 @@ static int of_pci_prop_bus_range(struct pci_dev *pdev,
 					       ARRAY_SIZE(bus_range));
 }
 
-static int of_pci_prop_ranges(struct pci_dev *pdev, struct of_changeset *ocs,
-			      struct device_node *np)
+/*
+ * Build a "ranges" property value that defines the mapping between
+ * child and parent PCI address space for each of the given PCI
+ * device's resources.
+ *
+ * Returns a dynamically allocated array of u32 devicetree cells, or
+ * a null pointer if allocation fails. The cell array is built as an
+ * of_pci_range_entry structure consisting of 8 32-bit cells in host
+ * byte order. It is suitable for use as the value of a PCI device
+ * node "ranges" property passed to of_changeset_add_prop_u32_array().
+ * The total number of cells in the array is returned in *count.
+ *
+ * Caller is responsible for ensuring the returned pointer gets freed.
+ */
+static u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
 {
-	struct of_pci_range_entry *rp;
-	struct resource *res;
-	int i, j, ret;
+	bool bridge_device = pci_is_bridge(pdev);
+	struct of_pci_range_entry *entries;
+	struct of_pci_range_entry *ep;
 	u32 flags, num;
-	u64 val64;
+	u32 first;
+	u32 i;
 
-	if (pci_is_bridge(pdev)) {
+	if (bridge_device) {
+		first = PCI_BRIDGE_RESOURCES;
 		num = PCI_BRIDGE_RESOURCE_NUM;
-		res = &pdev->resource[PCI_BRIDGE_RESOURCES];
 	} else {
+		first = PCI_STD_RESOURCES;
 		num = PCI_STD_NUM_BARS;
-		res = &pdev->resource[PCI_STD_RESOURCES];
 	}
 
-	rp = kzalloc_objs(*rp, num);
-	if (!rp)
+	entries = kzalloc_objs(*entries, num);
+	if (!entries)
+		return NULL;
+
+	ep = entries;
+	for (i = 0; i < num; i++) {
+		struct resource *res = pci_resource_n(pdev, first + i);
+		u64 size = resource_size(res);
+
+		if (!size || of_pci_get_addr_flags(res, &flags))
+			continue;
+
+		/* Record the size in the range entry */
+		ep->size[0] = upper_32_bits(size);
+		ep->size[1] = lower_32_bits(size);
+
+		/* Record the parent bus address from the resource */
+		of_pci_set_address(pdev, ep->parent_addr,
+				   pci_bus_address(pdev, first + i),
+				   flags, false);
+
+		/*
+		 * For a bridge device, the child address matches the
+		 * parent address (including its flags cell). For an
+		 * endpoint device, the (flags) cell contains the BAR
+		 * number, and the two address cells are zero.
+		 */
+		if (bridge_device)
+			memcpy(ep->child_addr, ep->parent_addr,
+			       sizeof(ep->child_addr));
+		else
+			ep->child_addr[0] = i;
+
+		ep++;
+	}
+	*count = (ep - entries) * sizeof(*ep) / sizeof(u32);
+
+	return (u32 *)entries;
+}
+
+static int of_pci_prop_ranges(struct pci_dev *pdev, struct of_changeset *ocs,
+			      struct device_node *np)
+{
+	u32 *value;
+	u32 count;
+	int ret;
+
+	value = of_pci_build_prop_ranges(pdev, &count);
+	if (!value)
 		return -ENOMEM;
 
-	for (i = 0, j = 0; j < num; j++) {
-		if (!resource_size(&res[j]))
-			continue;
+	ret = of_changeset_add_prop_u32_array(ocs, np, "ranges", value, count);
 
-		if (of_pci_get_addr_flags(&res[j], &flags))
-			continue;
-
-		val64 = pci_bus_address(pdev, &res[j] - pdev->resource);
-		of_pci_set_address(pdev, rp[i].parent_addr, val64, flags,
-				   false);
-		if (pci_is_bridge(pdev)) {
-			memcpy(rp[i].child_addr, rp[i].parent_addr,
-			       sizeof(rp[i].child_addr));
-		} else {
-			/*
-			 * For endpoint device, the lower 64-bits of child
-			 * address is always zero.
-			 */
-			rp[i].child_addr[0] = j;
-		}
-
-		val64 = resource_size(&res[j]);
-		rp[i].size[0] = upper_32_bits(val64);
-		rp[i].size[1] = lower_32_bits(val64);
-
-		i++;
-	}
-
-	ret = of_changeset_add_prop_u32_array(ocs, np, "ranges", (u32 *)rp,
-					      i * sizeof(*rp) / sizeof(u32));
-	kfree(rp);
+	kfree(value);
 
 	return ret;
 }
-- 
2.53.0

