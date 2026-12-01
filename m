Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158201;
	b=CM7rnWrcYtZW12LGsJg/tkxDu7Rwd097D4HJ2w5HOEJ7Z8mHI0OqlxIdPdGSdASv3onx
	 upAFjxY7MGiSQuDWE+S3ZiY3SXMQUF/7GGoqG8Nzlq9TAP0DSNhEifbbT752P6MpPZooV
	 Ndu2I8pYkMgc+/xz3/UPeUc0eKtufEyu2R5BWVjo5TbuAcSv2WfIJKo+vdcebtCD70BrZ
	 tfhiumKSHqNvyLdMF3Yoz1TrYH31GmbCLz5A9VwtDY4C66b5jQpAJ6dwbPONM6GePf5Sb
	 9JJPVb9ABStppIp6xFZhj3hKyJAdt8N+ADAlc38fMEze/Tyl7wcFWnD+3OSldPrpsrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158201;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=GOQxjAiKaAXnRTqI8tlVm1deGlLqUsatfpGuwlFgmxo=;
	b=1pB+S+IbUPgz/Nr5m1OFdof06zfg5xY8s5oV0E21s8ZJwm5+iqJCN26h0fYvRLKL3bQ7
	 YHMt00Ro4sdV2Plg/CGZpsI9PhPtqt1/8G93It8oLQWxOlDd/Nksok+5CtUzOjHh36xi8
	 kph0/yNL63MuVuMwBwdJpm3iZ8brXTh3aOPV9rzDHOfmC20DVf+3hCpQtBRoUKT2+16v0
	 c31XJ6vBtvQrx5ezeJt8r97H16fdCMN9T3/nx1/bfFM/xKyCW6+DTdaNNLVetquNndLkS
	 L44C4uoGplO1NowDNSuNcC2i7nG7KS1FtIF2/s7DFi0MutuIet/0AxGtd9+cJHh7XvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KvtvcXp8;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD367606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD367606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KvtvcXp8
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b40d23e1adso7983817a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:50:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158200; x=1796763000;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GOQxjAiKaAXnRTqI8tlVm1deGlLqUsatfpGuwlFgmxo=;
        b=a8Q7TpygWJXKGgTFfNprAZr9UeYZYIC8LwpNpeAJHDZaWPVTMBupxQuah7AjdeGT9S
         maiRV7lzqj92aaxxesztc7oFIA+OQiD0aG+ApeTcbIVKe3XK09LVpdgkSzwI5t++EETS
         +cSHoO9DAsSWA9U1hmTjAzg4IAde1Ym+9Phy6Rlrcy8QXR+BCA7xUWVyFGKdEhxCNB41
         UmrHbUplPpIgb4XVIXu52We8S9tSyy7JtZqk+9MOX7e6ct0a9x24Mt+Slak2yFz//FwV
         2m6eqY3HX0dVH2L0S0FTjMAcp/RXNz4e9A13U4+koa5KrEsFp7/y5Xd/rBKJJmoXwgi9
         3vig==
X-Forwarded-Encrypted: i=1; AL+hErEznlJS3wfai9wxFd/d80wCoWbd19VjlkvPZ/lBWAtisFCoQUTqifpYDbLRiK20II7onygbkGqw7V4c8h4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8G52GGFezb5wOVzgKcxY/wW44X/hkwRxj2UPNd1EwtLRRu5+R
	glsyAmWKM22cCbKsKYO/ihftt9KvDfjzCNKBIC0L9hnaaCz87jXTOmOA/V6XYanPqnydtvGdWo5
	kxZLXwLSHwNZ4Y/MB+We5nvGmGXFMtCbPBeQr9gAGClNKGMv1ae9O/8c5CjTdaSuD28wAdbuO9t
	V3tke7OnljBG2EusOef+XQN984YygDys+fbZwzebmSAA93IMNAfuYxl2nD/VS3eBs1zwZFMda2v
	FA70rZyeK9mDZAsvxpi0MVm
X-Gm-Gg: AZFdTZf7Q+bzu8lhvZQ8amhzRV/2ZrSgdCOqJRXgvZuDmd6AaF7d7CNjUFWVlIk969v
	I5AHNAjW+syMXuO8EGCyUeOI4BaXuVnC/S3S/AyQrIxiY540bNu3eEtzJKsUNByXOSRNwRfvsak
	DtMl+Eq3lYQkv+MGpAhJyoXpFIzaW+s/TZE3Qc9PTG9mdrIfhyBvbit4ItrpARGdHvXU+fe2iCl
	vO4iytOu8DmoVZIa3NYGwGIhhteM3AXn9UNorBjKS/Ehy5Zkvo+L/zqZllVLnvxmQnQD4i7vdtX
	zdzv7oJ+vC0egWyyS0Y81UX0imZ5AJTPecs0YPQyHf4UliEEXuciln3BtDfYK+8GHblsxzUfmgB
	1Is5p70CoaXx3xLIzwXkPcKa9iugGiEpFFUIjwbJohap8fqML0bD23i0Jzb1sWkUxoJNcNUJqXB
	Q7SazaPt4bVzNXRNGpYcsdGkxW2b4y1heHOWMhEenlaMA=
X-Received: by 2002:a17:90b:3e81:b0:3ad:6090:a190 with SMTP id 98e67ed59e1d1-3b41c9559f5mr36230157a91.41.1796158199990;
        Tue, 01 Dec 2026 12:49:59 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b420058a4csm12129257a91.4.2026.12.01.12.49.59
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 12:49:59 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so4879116a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796158198; x=1796762998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GOQxjAiKaAXnRTqI8tlVm1deGlLqUsatfpGuwlFgmxo=;
        b=KvtvcXp8i5FaA2jZ/b9w1z9aJ89wTdGVRbCfm4wzx4PNgm+/BOGYQlaPi82X/SHmdY
         ASIzipfiEs66fOPlmFYv39tgKv7FPCwJvuLiGwZvuXNhuz1kF9ySiExIct1emKc9gweg
         l1zxM6YPehMFK6mnmWmvUPvQRhs/DDcY7Ghh4=
X-Forwarded-Encrypted: i=1; AL+hErFhN6eiS1dR9Tjvhaf5hkOZR0U06wGcRkgg8+3G0aWdB2I1woWCTWTiYTvhTwyNS1Ut1xAXy1g8ohqkQGg=@vger.kernel.org
X-Received: by 2002:a17:90b:35c3:b0:3a8:c0cd:57fb with SMTP id 98e67ed59e1d1-3b41c959689mr38536587a91.42.1796158198245;
        Tue, 01 Dec 2026 12:49:58 -0800 (PST)
X-Received: by 2002:a17:90b:35c3:b0:3a8:c0cd:57fb with SMTP id 98e67ed59e1d1-3b41c959689mr38536573a91.42.1796158197747;
        Tue, 01 Dec 2026 12:49:57 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b776a14sm27738721a91.2.2026.12.01.12.49.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:49:57 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-pci@vger.kernel.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	Samyon Furman <samyon.furman@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] PCI: Add hotplug bridge quirk for PLX PEX 8616/8617
Date: Tue,  1 Dec 2026 12:48:44 -0800
Message-Id: <20261201204844.477863-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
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

From: Samyon Furman <samyon.furman@broadcom.com>

Treat the downstream ports of the PLX PEX 8616 and PEX 8617 switches as
hotplug bridges so that the PCI core reserves resources for devices
hot-added behind them, the same way quirk_hotplug_bridge() does for the
HINT HB6 bridge.

Only downstream ports are flagged. The size of the reservation is left to
the existing pci=hpmemsize=, pci=hpmmiosize= and pci=hpiosize= command
line options rather than being hard-coded in the quirk.

Signed-off-by: Samyon Furman <samyon.furman@broadcom.com>
[florian: Commit message, avoid hard coding hpmmiosize]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/pci/quirks.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 3d568e217c15..e4b04299b01a 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -3285,6 +3285,19 @@ static void quirk_hotplug_bridge(struct pci_dev *dev)
 }
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_HINT, 0x0020, quirk_hotplug_bridge);
 
+/*
+ * Treat the PLX PEX 8616/8617 downstream ports as hotplug bridges so that
+ * resources are reserved for devices hot-added behind them. The size of the
+ * reservation can be set with pci=hpmemsize=nnM and pci=hpiosize=nn.
+ */
+static void quirk_plx_hotplug_downstream(struct pci_dev *dev)
+{
+	if (pci_pcie_type(dev) == PCI_EXP_TYPE_DOWNSTREAM)
+		quirk_hotplug_bridge(dev);
+}
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_PLX, 0x8616, quirk_plx_hotplug_downstream);
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_PLX, 0x8617, quirk_plx_hotplug_downstream);
+
 /*
  * This is a quirk for the Ricoh MMC controller found as a part of some
  * multifunction chips.
-- 
2.34.1

