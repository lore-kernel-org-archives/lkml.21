Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508978;
	b=U/+ja0cB+YmVPYqlK/fN8NoQxSvy7kpP1oVES2bTXRG/OhoO2LwWEgzlTaIuuMjtbJkk
	 NQM06owqXqo7P9MKJd/XQ5ZLP73O/7T4hFVrAViMhr8N6z6Vg9MrUCYfpevPSfbriIZST
	 YHkg3cMK39w4UGLIT893kQZQcC17AIJtczfgAg4uXE+zZhR5qMzm1vNXmmjg3K89QVwS8
	 6b2kLjy9ipE1aYAVl2F26hzBVaas9SA2rCdvOt4+SVNfpPKGNGfZ8afTb3pHO3AQ44Mk4
	 /MtW6LcScczAHy6iClMIiZahQ840g3mEOWlWOgjJNhtWd8fyJ+bqp9Bf0u9fEiJXgcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VaDLtIZKfxKpbIrJOy8ogFVoLLRM95YKbDAJunUJnt8=;
	b=vIu8+hWaZ9UqMtXbW0tMXyWtvRdaKdcJRM4KoaA7aEheBl4Vl8ZnzB/d/To33FqsWUxg
	 MUSGmRqWEPdh0SUbiIST2yr5IeoPofeO/sbCHHhzdtpXqK5EVkYRPHgNT/YW/kQHRmNmb
	 /cxW7e25x8mCc0BznP3+ot9N0Fwu3FqeUrovNZe8TrtaWudGBTBrPzSm9BYvn+xV+0Ka4
	 xOk8KRrTPyeSHv/JmzpPdbSKI1Qj/wr8tF/C0uirooPKOSXm72//nSDF8u6n1+8xUYIN6
	 btTrTQhsGSC09vsJeuq5Y77e29V5Go6/AlpMAAh3eYgyCBtk5iH2+pZ4U/FltIhGZjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eHduz1aa;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7723F606A698
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7723F606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eHduz1aa
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e119cacab1so4828991b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798508978; x=1799113778; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VaDLtIZKfxKpbIrJOy8ogFVoLLRM95YKbDAJunUJnt8=;
        b=eHduz1aa402ymb/Z03N5XH27H2xl3BNKk55Imskw2lM6DNhU/ABphs/CSaDZikX76Q
         n3+wsdNPEdNBtPey5aMdBYOSX7ad7CAsiP8dmoy08wPDEtYNIoOtO03p9z9qbbYo0uId
         w2u5cWEaoGCtlHwOkgtTAh8i7tXV++puKcAuEfCTY0LKq1UwMTQGamlS+gBacezKvdq3
         997BfihhTWFSdWix5MRclsSvw8b8Gaw9IyjpuN75ZZDb1/O4k0w0tbAlJ8qSSg09CcKp
         p/0hH1xBqo9NqyK6pIdg3VEkRBxT5pFY+sV++nefMAsE9Xa/7gYR7njbt7UlBHyEhRSk
         DTKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798508978; x=1799113778;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VaDLtIZKfxKpbIrJOy8ogFVoLLRM95YKbDAJunUJnt8=;
        b=sSS34zjdY80JJYMPDR6QTX9Wz8TkZ5+lwPcmV6gTKW67h4l/v0sC/jqZYdut9WtvVm
         Plk8TrGJhNSFELhDYjXBt/IwcdDOWsqC1nRpVr6F7sxh2X/TWhspHnpE8WQgQg6SJ0RY
         G+lStgq+61Y0JfwxibPaaoaFeqN2amQPNHIVXjZvvVnQ+JshiJkSoPOdhG8Sk3WHeLH5
         IKDvPw6xrrSa1eD7emAFEROT9pA9H5WTh4UMhgix7U6OlmI4QgKXGUpQvIWJkpHeZlVC
         TPmJwi6Vs9m4txfAQ/otGG4AMyWPx2IWAJnJxUXN84npg+4ygSREHhraNA0aBYoTh1ln
         iLFg==
X-Forwarded-Encrypted: i=1; AL+hErFKhn85LfQcnc0Q6gw0H6FLSBGURRa43AGIm66CCyMz3KGi5Tx9tAA8eAF/lfMC0RHnN5SYKWPC3+ZKmow=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFYtenU26/vxaFhF70gHaRLFbYzMeiVrGANIz9cRDanIjxT/tK
	9sbPjITxNg4G+kw1QmstKtDnm9TEWsulyAEe8M+ByspgVNLKYwGfI87HNkB5L+NSxUaHj1Kpl/q
	WO6LxDrp9Ui07rwvKNQxYEq5YkG7dJ5nSMA==
X-Received: from pfew11-n2.prod.google.com ([2002:a05:6a00:c1cb:20b0:89e:bd5e:725d])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:1395:b0:8e1:b8b7:1e1 with SMTP id d2e1a72fcca58-8f274dd60f0mr17209122b3a.24.1798508977420;
 Mon, 28 Dec 2026 17:49:37 -0800 (PST)
Date: Tue, 29 Dec 2026 01:49:35 +0000
In-Reply-To: <20261229014932.353734-5-rathodpriyank@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261229014932.353734-5-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229014932.353734-7-rathodpriyank@google.com>
Subject: [PATCH 2/3] PCI/ACPI: Set host bridge native flags before registration
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>, linux-pci@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

acpi_pci_root_create() creates the root bus with pci_create_root_bus()
and only then updates host_bridge->native_* from _OSC, while
acpi_pci_root_add() only acquires pci_lock_rescan_remove() later around
pci_bus_add_devices().  By then pci_register_host_bridge() has already
registered the host bridge and root bus and exposed the root bus sysfs
rescan attribute, so a concurrent sysfs rescan can race with the late
native_* writes (e.g. seeing native_dpc set under "pci=noaer"), with
mid-registration bitfield updates (ignore_reset_delay and
preserve_config sharing a word with native_* and no_ext_tags), and with
post-registration bus scanning and resource setup.  In addition, when
pci_create_root_bus() failed after taking ownership of info->resources,
pci_release_host_bridge_dev() freed window entries while their resources
were still linked in iomem_resource / ioport_resource.

Make pci_register_host_bridge() non-static for built-in callers, hold
pci_lock_rescan_remove() in acpi_pci_root_add() across
pci_acpi_scan_root() through pci_bus_add_devices() (symmetric with
acpi_pci_root_remove()), and update acpi_pci_root_create() to populate
the host bridge and its native_* flags before calling
pci_register_host_bridge().  On registration failure, splice any windows
still on host_bridge->windows back to info->resources before freeing the
bridge so __acpi_pci_root_release_info() unmaps I/O space and releases
them synchronously even if a transient reference delays host bridge
release.

pci_scan_root_bus_bridge() cannot be used directly because
acpi_dev_power_up_children_with_adr() runs between registration and
pci_scan_child_bus(), and on architectures where raw_pci_read() uses
pci_find_bus(), AML PCI_Config accesses during power up require the root
bus to be registered first.

Fixes: 02bfeb484230 ("PCI/portdrv: Simplify PCIe feature permission checking")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/acpi/pci_root.c | 23 ++++++++++++++++++-----
 drivers/pci/probe.c     | 26 +++++++++++++++++++++++++-
 include/linux/pci.h     |  1 +
 3 files changed, 44 insertions(+), 6 deletions(-)

diff --git a/drivers/acpi/pci_root.c b/drivers/acpi/pci_root.c
index b08261b6372f..95a4206a2553 100644
--- a/drivers/acpi/pci_root.c
+++ b/drivers/acpi/pci_root.c
@@ -722,8 +722,10 @@ static int acpi_pci_root_add(struct acpi_device *device,
 	 * PCI namespace does not get created until this call is made (and
 	 * thus the root bridge's pci_dev does not exist).
 	 */
+	pci_lock_rescan_remove();
 	root->bus = pci_acpi_scan_root(root);
 	if (!root->bus) {
+		pci_unlock_rescan_remove();
 		dev_err(&device->dev,
 			"Bus %04x:%02x not present in PCI namespace\n",
 			root->segment, (unsigned int)root->secondary.start);
@@ -753,7 +755,6 @@ static int acpi_pci_root_add(struct acpi_device *device,
 		acpi_ioapic_add(root->device->handle);
 	}
 
-	pci_lock_rescan_remove();
 	pci_bus_add_devices(root->bus);
 	pci_unlock_rescan_remove();
 
@@ -970,6 +971,8 @@ static void __acpi_pci_root_release_info(struct acpi_pci_root_info *info)
 
 	resource_list_for_each_entry_safe(entry, tmp, &info->resources) {
 		res = entry->res;
+		if (res->flags & IORESOURCE_IO)
+			pci_unmap_iospace(res);
 		if (res->parent &&
 		    (res->flags & (IORESOURCE_MEM | IORESOURCE_IO)))
 			release_resource(res);
@@ -1014,6 +1017,7 @@ static void acpi_pci_root_release_info(struct pci_host_bridge *bridge)
 					 OSC_PCI_EXPRESS_AER_CONTROL | \
 					 OSC_PCI_EXPRESS_DPC_CONTROL)
 
+/* Caller must hold pci_lock_rescan_remove(). */
 struct pci_bus *acpi_pci_root_create(struct acpi_pci_root *root,
 				     struct acpi_pci_root_ops *ops,
 				     struct acpi_pci_root_info *info,
@@ -1044,12 +1048,14 @@ struct pci_bus *acpi_pci_root_create(struct acpi_pci_root *root,
 
 	pci_acpi_root_add_resources(info);
 	pci_add_resource(&info->resources, &root->secondary);
-	bus = pci_create_root_bus(NULL, busnum, ops->pci_ops,
-				  sysdata, &info->resources);
-	if (!bus)
+	host_bridge = pci_alloc_host_bridge(0);
+	if (!host_bridge)
 		goto out_release_info;
 
-	host_bridge = to_pci_host_bridge(bus->bridge);
+	list_splice_init(&info->resources, &host_bridge->windows);
+	host_bridge->sysdata = sysdata;
+	host_bridge->busnr = busnum;
+	host_bridge->ops = ops->pci_ops;
 
 	ctrl = root->osc_control_set;
 	ext_ctrl = root->osc_ext_control_set;
@@ -1099,6 +1105,13 @@ struct pci_bus *acpi_pci_root_create(struct acpi_pci_root *root,
 	OSC_OWNER(ext_ctrl, OSC_CXL_ERROR_REPORTING_CONTROL,
 		  host_bridge->native_cxl_error);
 
+	if (pci_register_host_bridge(host_bridge) < 0) {
+		list_splice_init(&host_bridge->windows, &info->resources);
+		pci_free_host_bridge(host_bridge);
+		goto out_release_info;
+	}
+	bus = host_bridge->bus;
+
 	dev_info(&root->device->dev, "OS native features: SHPCHotplug%c PCIeHotplug%c PME%c AER%c DPC%c LTR%c\n",
 		 FLAG(host_bridge->native_shpc_hotplug),
 		 FLAG(host_bridge->native_pcie_hotplug),
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 234fc91716a6..8d1bfc835a8b 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -992,7 +992,31 @@ static bool pci_preserve_config(struct pci_host_bridge *host_bridge)
 	return false;
 }
 
-static int pci_register_host_bridge(struct pci_host_bridge *bridge)
+/**
+ * pci_register_host_bridge - Register a PCI host bridge and its root bus
+ * @bridge: host bridge from pci_alloc_host_bridge()
+ *
+ * Allocate the root bus, register @bridge and the root bus with the driver
+ * core, add the @bridge->windows resources to the root bus, and add it to
+ * the list of root buses.  Devices below the root bus are not scanned.
+ *
+ * The host bridge is visible to the rest of the system once it is
+ * registered, so set up all fields of @bridge, including the OS native
+ * feature flags such as @bridge->native_aer, before calling this.
+ * Built-in callers only (not exported to modules).
+ *
+ * Context: Process context; may sleep.  Takes pci_bus_sem.  Built-in
+ * callers must hold pci_lock_rescan_remove() to serialize host bridge
+ * registration against concurrent sysfs rescans and other serialized
+ * registrations (legacy pci_create_root_bus() and direct
+ * pci_scan_root_bus_bridge() callers predate this requirement).
+ *
+ * Return: 0 on success, with @bridge->bus pointing to the root bus.  On
+ * failure, a negative error code (e.g. -EEXIST if the bus number is already
+ * in use in the domain); @bridge is not registered and can be released as
+ * usual with pci_free_host_bridge().
+ */
+int pci_register_host_bridge(struct pci_host_bridge *bridge)
 {
 	struct device *parent = bridge->dev.parent;
 	struct resource_entry *window, *next, *n;
diff --git a/include/linux/pci.h b/include/linux/pci.h
index eb0e227ba1bb..9fd80faac82c 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -712,6 +712,7 @@ static inline struct pci_host_bridge *pci_host_bridge_from_priv(void *priv)
 struct pci_host_bridge *pci_alloc_host_bridge(size_t priv);
 struct pci_host_bridge *devm_pci_alloc_host_bridge(struct device *dev,
 						   size_t priv);
+int pci_register_host_bridge(struct pci_host_bridge *bridge);
 void pci_free_host_bridge(struct pci_host_bridge *bridge);
 struct device *pci_get_host_bridge_device(struct pci_dev *dev);
 struct pci_host_bridge *pci_find_host_bridge(const struct pci_bus *bus);
-- 
2.98.0.rc2.307.g244b56dba8-goog

