Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655844;
	b=fBwdf+O1jAimWPMg/TYzY/IrqzSpFe21cO2rl1w4n+Hn+31I0HJg5XefRB/27CkJ87z8
	 LEoh91kVmwdKRo1PjiQwORI611nyfh8O0Se+Dpwpg/HeINvCA/5plsoxOZRzep3mN5AQd
	 27cwtNErVncYbKQYlvvxqT1HgxfBNvhp5EzKXdAH1wdxpSWRxE62Ff2DYdEZxFWQmcTAG
	 BedyyaP1tLIFlxZzOONRM3wb4yEiMOfRJyc3q1YLdXltN+jQ1FO9uRxL2Vb5u9OdhCDhL
	 kbqVjUfdtVjJk3kx0lp/+oa+xgt+ULzZaV8X8Ey+9R8pLKRNHZ+JIIpKDeIGhgtqiPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mJNR+EBacuZAGlk9MngOsdhgPpv4EyaAmbvVrUtl5lM=;
	b=XrafUcolpQWiOdx0PnqoCB3uOy56XHlUyf/oaQRQ5hB3xf6Do+z1j+Q1mK2gXU4oSbM2
	 21UQmx2H1d1IGM5QUlrBddwFbO1zfKSvezluYZ4mxl8SgbFcOR3hV0qSeuvqhJSH5zFVh
	 hqzyVP39H5+7jSDQifu2hvbM8kvOxX8FUnhw8J32i/fI+1hfwjsbnXU23JsDfUWRVj6Fx
	 DPPV0kWd2D/crFW48XV2xKAUTd+JMH3nkSqwzCPBX3w3x/uaplyXCFJc+3umSy3/POump
	 cH+bxRXsd++Z8IebnyfKFASo70g6RAZHPvOZpvjyF9HF9cWxsl1LNsaxyNsYw8zeQkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvzz65c5;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903F8606A697
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 903F8606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvzz65c5
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so11371385e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655843; x=1799260643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJNR+EBacuZAGlk9MngOsdhgPpv4EyaAmbvVrUtl5lM=;
        b=tvzz65c5B7szPOzCjsrPc/XYfqHDMj1QYfnBezGuaexO+qOYmuHQIgJD3JCqSm1z/S
         HkepuAY823KiUwJOqfNGrpONLxuAETu3nn3T0Sl6ivzCjRRxM1Vi2zdAGYV9OV2b7zH4
         GFLPBAoH5q9tWavqDwJCTOrLrsAuSwJ39SI4fnmLf1PCIZbBt3oy7T0m9DspAOkXlhdl
         l+DZXQK9ITAsOww28IV2OZfiBUPvBKAr4tkoTQFhe1Wh4j1X4NI7E5kD7E2LXplCUnuI
         6kVaGvkrncR/N6G5xH0bpKpmB1iyfjSfTkWEhnCP7Y2o0k4+TaIQb0ucX4LSOy8drs7O
         4zdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655843; x=1799260643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mJNR+EBacuZAGlk9MngOsdhgPpv4EyaAmbvVrUtl5lM=;
        b=M1i5uBz/DRAv+ycUD4kVmAZ+iUQiK0iKEuOc5NZSSHOio22SCc3hjMcxF8nANPIQPl
         QMWl9PKAfVxbaJ++ljJ81Y08fXMYdc8okPyt/2R/B2A9+pWpU6PeUI+FprhOr+2/DucE
         wHvBReW+uqRJRPfHxOJfUAoRBcU5fN9rgd2ZrpHTfe8bpLPlnyTyc7FUNXyXk/gtq2JE
         GXEIoDebbq6S8Ws9FTVfFqhEmLQ31KPsaY8FNG9b0BY87Cv05Dy9kzZT2OhKN161v+Gz
         8X9z9hV0wmJU1Dk12Mn+x3ZAat7Pqi819duB9ObYVBLrOaEkiv4CDEIWm6svI8NrU8fP
         Kl9g==
X-Forwarded-Encrypted: i=1; AL+hErH7BOXEh6uZZ2SOIWWvK5Kcs6NSljKuh2yoFV/Z4WEtIPsvwzprB0M6ykRhuUXGWoxhnLENhghL6tByftw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWDnV9i5Mm2Fh6mkZicrDyPnEjRgCk6eetcGbbfTBNs7bo//K1
	JHAxBJraXKPnVBXdNrVl1YtNTbFiohN24GqtdaFydyrQLGHXZywIhNA/
X-Gm-Gg: AZFdTZfM9wngoYMQqcq5wdUsX07Cu5EpsH5YceuzhyQAf6CHzV7kzP6QNBSCpsPpfcl
	jkMx+N/XovAkOzQWXyJl+nDgyO89J0dUD2BHR6EtG0aweJy2CAe0UGb4FllJGv44IARuFBq2IeA
	N7SR/eDRAUdFrXunV89ytzhzm4NgrBG2LAL9oBHu7TZQDN6lKptxxI2a7qbtx3OKZVaaPFqL6q7
	zIWLJ1+956ltIde51c6PRWbNTmNFcTyXbDGl7ealqKb0Jwq529f0MPaePKyM0azkEF3M0odcuZ9
	uMoYRZZemyCJNa0gcqOjIN1kZeLPuWKZOXPI/SSToGvug7Bv3UCIZ0+ub5s3Fd1C5djmfZ809HE
	YqiXzN3ovOJD39UZ6MbaQCUkY5telahEtBOtKI8Nr/ZO2Iz0+uvEy437WTeEDDvP0ylSVzRTK1s
	dP9bOYdfkqWhbj72ZeQUlHnV6vfspzSP6Xa4RKLQWbSpsHh0aY+9AfCr6Y39NcOhXHF6vje6hVV
	VfVoE0BdKmsIDghWwwMpg4t5DPjzfuv4H7f2ki7V9fuviuq9abiYaS3JiyEW+cr1FyLAMH+yR3d
	INtdXo7rZ/J//KFkTlCRsKBo3hfJxp63Pf6LOSfY4D7gVvogEoQRegA92FXx1lVngsdjTOnsfn1
	bb8dWZtnBQfssNlDhP3s89sGyOEfYY7fP+KwsVDefU1djifkfxOsKvWBfEGq9coWDbiXhAJuQm2
	wbFmyKFpHluRi5CVpyOTm56eGSAhQ7gNxxpAo=
X-Received: by 2002:a05:600c:1d04:b0:4bf:41d3:7491 with SMTP id 5b1f17b1804b1-4bf41d37500mr75822635e9.11.1798655842997;
        Wed, 30 Dec 2026 10:37:22 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12739940006e5a3585e9de5de.dip0.t-ipconnect.de. [2003:e1:2739:9400:6e5:a358:5e9d:e5de])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm550995455e9.2.2026.12.30.10.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:37:22 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rathodpriyank@google.com,
	Christoph Loy <loy.christoph@gmail.com>
Subject: [PATCH 3/4] PCI: acpiphp: Only assign bridge resources when needed
Date: Wed, 30 Dec 2026 19:37:03 +0100
Message-ID: <20261230183704.20702-4-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230183704.20702-1-loy.christoph@gmail.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com>
 <20261230183704.20702-1-loy.christoph@gmail.com>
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

acpiphp_native_scan_bridge() called
pci_assign_unassigned_bridge_resources(dev) for every non-hotplug
bridge on every ACPI Notify rescan.  Unlike pciehp and shpchp, which
only assign resources when an empty slot gains a new device, this
also ran for bridges that were already active and unchanged.

__pci_bridge_assign_resources() unconditionally calls
pci_setup_bridge(), which briefly closes live prefetchable MMIO and
I/O windows in hardware while rewriting them, and overwrites
PCI_BRIDGE_CONTROL with the scan-time bus->bridge_ctl.  Worse, if a
round 1 allocation below an active bridge fails,
pci_prepare_next_assign_round() releases the bridge window with
whole_subtree, detaching live resources below it before round 2
reassigns them possibly at different addresses or not at all.

Only call pci_assign_unassigned_bridge_resources() when assignment
is actually needed: when the bridge's own windows are not assigned
yet (e.g. the bridge was empty during an earlier scan, as with the
Thunderbolt NHI appearing after the root port was hot-added), when a
device below the bridge was just discovered by the rescan and has
not been added yet, or when a device below the bridge still has a
required resource that is not assigned.  Already-active, unchanged
bridges are left alone.

Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
---
 drivers/pci/hotplug/acpiphp_glue.c | 73 ++++++++++++++++++++++++++----
 1 file changed, 65 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
index 3d9af2dc6a8..92da652add1 100644
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -441,6 +441,68 @@ static int acpiphp_rescan_slot(struct acpiphp_slot *slot)
 	return pci_scan_slot(slot->bus, PCI_DEVFN(slot->device, 0));
 }
 
+static bool acpiphp_bridge_window_unassigned(struct pci_dev *dev)
+{
+	int i;
+
+	for (i = PCI_BRIDGE_IO_WINDOW; i <= PCI_BRIDGE_PREF_MEM_WINDOW; i++) {
+		struct resource *res = &dev->resource[i];
+
+		if ((res->flags & (IORESOURCE_IO | IORESOURCE_MEM)) &&
+		    resource_size(res) && !resource_assigned(res))
+			return true;
+	}
+
+	return false;
+}
+
+static int acpiphp_check_child_needs_assignment(struct pci_dev *dev,
+						  void *data)
+{
+	struct resource *res;
+	bool *need_assignment = data;
+	int i;
+
+	/* Newly discovered (not yet added) or still-unassigned required BARs. */
+	if (!pci_dev_is_added(dev)) {
+		*need_assignment = true;
+		return 1;
+	}
+
+	pci_dev_for_each_resource(dev, res, i) {
+		if ((res->flags & (IORESOURCE_IO | IORESOURCE_MEM)) &&
+		    resource_size(res) && !resource_assigned(res) &&
+		    !pci_resource_is_optional(dev, i)) {
+			*need_assignment = true;
+			return 1;
+		}
+	}
+
+	return 0;
+}
+
+/*
+ * Assignment rewrites live bridge windows in hardware and may release
+ * and reassign the hierarchy below the bridge on a failed round, so
+ * only run it when the bridge window is unassigned or devices below
+ * the bridge still need resources.
+ */
+static bool acpiphp_bridge_needs_assignment(struct pci_dev *dev)
+{
+	bool need_assignment = false;
+
+	if (!dev->subordinate)
+		return false;
+
+	if (acpiphp_bridge_window_unassigned(dev))
+		return true;
+
+	pci_walk_bus(dev->subordinate, acpiphp_check_child_needs_assignment,
+		     &need_assignment);
+
+	return need_assignment;
+}
+
 static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
 {
 	struct pci_bus *bus = bridge->subordinate;
@@ -465,14 +527,9 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
 		max = pci_scan_bridge(bus, dev, max, 1);
 		if (dev->subordinate) {
 			pcibios_resource_survey_bus(dev->subordinate);
-			/*
-			 * The bridge may have been empty during an earlier
-			 * scan, leaving its windows unassigned (e.g. the
-			 * Thunderbolt NHI appearing after the root port was
-			 * hot-added).  Assign the bridge itself as well,
-			 * not just the devices below it.
-			 */
-			pci_assign_unassigned_bridge_resources(dev);
+			/* Assign the bridge itself, not just devices below it. */
+			if (acpiphp_bridge_needs_assignment(dev))
+				pci_assign_unassigned_bridge_resources(dev);
 		}
 	}
 }
-- 
2.56.1

