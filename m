Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003597;
	b=qc7+zuMPIQ7VKOmjPkF/6dCLcV3SkNz05ZySRseA44+ewZ63ylzxjTw/xBOsLWDdEy19
	 BK0ASXaXxCOYvV2hto3SknxF7GhK4jAY+uugxz3ldryPnl4UZTAdLzcFw31qUcKztmX5q
	 LAWWclrgu9h7oHNzuofcItwRrFzH4TeF+0wHdgnUtrheoBxHyzfokoB6jWCHtUwhGvEsG
	 V3IxSyUDGZv15YJ0T8s/qXnxXUaJJZdtXELEVhDyZdSH0S5GkVMyZFJkZh0P/6TvjWKuV
	 yzHgufYGw7+bXEJHUh7ItFG4hN4bPB6ZGbB0l6B0dvEpsW2iaOHR0ojcHwYB+VW0R4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jp4rdSJtIJ9chu5xHR+HukoxyCwObmC896E1bAL2MNY=;
	b=VLC87lRpG5mapHlenKw8/g6pBrHS9lWmqWuPmX8HEH1+sHEQIGbz6Rx1P69bGX2ljPH+
	 0Wb5+0wkM7D7osJ3lo6z7M2Du4R6Z3mWbBeII9IMyHnaN+QyQ5AMTA7DFoM6YMOr+6L6x
	 0NHQMLSBBQmUA6b2nZ12LPWEHcFloonlYWBuQIS5Trx4XxmoTUSMV6qsbfwcLw58YRbp0
	 c+GBkw3BmXnIsaEbjEeB/3zfVBj/cRdxpoZSDckOCOjDP8OUWL6mbWEVBJOURf9wNoCzR
	 L777Ym1PaGXup7CGsg6y65FzvRiLAXER5yI36mt6NMQrGtKkubV22+YpJP/i26G7K1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lGF4ysi4;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E135606A6AD
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E135606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lGF4ysi4
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso1218046a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798003597; x=1798608397; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jp4rdSJtIJ9chu5xHR+HukoxyCwObmC896E1bAL2MNY=;
        b=lGF4ysi4eNprLerGLBDSFM1yVxwtzbgHGp+QZ62zZTgjwOV4At0aCrOrhxUMDetGKY
         w82hij8OYqFcVo2wOtcRKALnfYvIGSBN4MyQ3G5Q/qogfcIzGozkn4pS7xV517UCP1t/
         1muwNoZ6BNeDt5r/e42dPqtE17yPift8HTFzUwIZqzGz2eoHUBGOUTuh0BC5uZ0AwdfF
         4bozAvXqwRDXiArjeP1olGPVSVJMOCMGvejesIvOxsN7Oa9G1lj92FB8oINvAWWoNk4/
         LcO6ejWAbKy132h/8Dv1X6ZzLxGgpMoBEhkdIp2uLQCWyG0ossRVG2adzfQClPjem0os
         BfAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003597; x=1798608397;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jp4rdSJtIJ9chu5xHR+HukoxyCwObmC896E1bAL2MNY=;
        b=nu3Lblzc+b1UXv1P34Oyi57xawMeiu6dt2IjMBmfHA0dXqwiuIMS9MFNG0/LOHtc16
         N0Hcys1Lm9ZP0pxtvG9d0wNiVH5V8EBn+1e0CkABQF1O7IlbEnwVhskAu046NOKAMkhn
         GxrQsDIOAIgQZJEqWzeTmR4dlUVesJzzzC10GLxNYCJ+tkXXu2t2acAXT3h5466tZIV9
         LUzfiS8Q+FaMwcXLi8f2HC2C3eObVsFywIPfFm9/ZnpUQSzo7VUT+KyuSGTMGgmNem51
         eCBKOgwH3Ct79hWcb/UXr8q6CXvRE9op6a62FP1nDP36wIE3JIALNWdAf+wg5ul/Cv0W
         5Tig==
X-Forwarded-Encrypted: i=1; AL+hErHQvi34+dBpcBDCerLcypiDgZbOPwK3xmjoAKkoTzJF9LqzuV2KUUb7/uox9szTjfjT6int4bliEPExD5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIylzZucMgjrzqmxANp2hBgEpGIURV3HXB+G2v3RbAsKQKP11Y
	sNkSYvFOuplfXHTXqMr+2IEc9hIpvd5GIg4RKGUVf9LLddbk+/S8PD9mlqpZJU14wmlTKgB6+96
	fa3SAmke+A5hHyhyMM7u2PNdQgreH6OQqxA==
X-Received: from pjtl20.prod.google.com ([2002:a17:90a:c594:b0:3b4:f08d:1db6])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2644:b0:3bb:72f7:ed4a with SMTP id 98e67ed59e1d1-3bbbaed24e9mr2974523a91.6.1798003596444;
 Tue, 22 Dec 2026 21:26:36 -0800 (PST)
Date: Wed, 23 Dec 2026 05:26:33 +0000
In-Reply-To: <cover.1798003391.git.rathodpriyank@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1798003391.git.rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <f28bcf92fd334a3d4709ee84d4e0b9465081803e.1798003391.git.rathodpriyank@google.com>
Subject: [PATCH v2 5/7] PCI: Stop waiting for link status on inaccessible ports
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When a PCIe Downstream or Root Port is inaccessible (for example after
failing to power up from D3cold), reading PCI_EXP_LNKSTA returns 0xffff
with PCIBIOS_SUCCESSFUL (or a PCIBIOS error with *val reset to 0).
pcie_wait_for_link_status() and pci_bridge_wait_for_secondary_bus() do
not check bridge accessibility, config read errors, or
PCI_POSSIBLE_ERROR(). As a result, 0xffff falsely matches
PCI_EXP_LNKSTA_DLLLA and stalls up to 60s in pci_dev_wait(), <= 5.0 GT/s
ports stall ~1s before reading LNKSTA, ports without link active
reporting stall ~60s unconditionally, bridges with d3cold_delay == 0
return 0 without noticing the dead bridge, and link-down/retrain waits
spin for 1s.

Check pci_device_is_present() up front in
pci_bridge_wait_for_secondary_bus() (before the !delay early return),
return -ENODEV from pcie_wait_for_link_status() on config error or
PCI_POSSIBLE_ERROR(), skip pcie_failed_link_retrain() and post-retrain
updates on -ENODEV, and check PCI_POSSIBLE_ERROR() on the <= 5.0 GT/s
LNKSTA read so pci_pm_bridge_power_up_actions() fails immediately and
disconnects subordinate devices via its existing path.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci.c | 33 +++++++++++++++++++++------------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7eaced9d2fd9..88245cb6ae8b 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -4596,7 +4596,8 @@ static int pci_pm_reset(struct pci_dev *dev, bool probe)
  * @use_lt: Use the LT bit if TRUE, or the DLLLA bit if FALSE.
  * @active: Waiting for active or inactive?
  *
- * Return 0 if successful, or -ETIMEDOUT if status has not changed within
+ * Return 0 if successful, -ENODEV if the device is inaccessible, or
+ * -ETIMEDOUT if status has not changed within
  * PCIE_LINK_RETRAIN_TIMEOUT_MS milliseconds.
  */
 static int pcie_wait_for_link_status(struct pci_dev *pdev,
@@ -4605,13 +4606,16 @@ static int pcie_wait_for_link_status(struct pci_dev *pdev,
 	u16 lnksta_mask, lnksta_match;
 	unsigned long end_jiffies;
 	u16 lnksta;
+	int ret;
 
 	lnksta_mask = use_lt ? PCI_EXP_LNKSTA_LT : PCI_EXP_LNKSTA_DLLLA;
 	lnksta_match = active ? lnksta_mask : 0;
 
 	end_jiffies = jiffies + msecs_to_jiffies(PCIE_LINK_RETRAIN_TIMEOUT_MS);
 	do {
-		pcie_capability_read_word(pdev, PCI_EXP_LNKSTA, &lnksta);
+		ret = pcie_capability_read_word(pdev, PCI_EXP_LNKSTA, &lnksta);
+		if (ret != PCIBIOS_SUCCESSFUL || PCI_POSSIBLE_ERROR(lnksta))
+			return -ENODEV;
 		if ((lnksta & lnksta_mask) == lnksta_match)
 			return 0;
 		msleep(1);
@@ -4634,8 +4638,9 @@ static int pcie_wait_for_link_status(struct pci_dev *pdev,
  * according to @use_lt.  It is not verified whether the use of the DLLLA
  * bit is valid.
  *
- * Return 0 if successful, or -ETIMEDOUT if training has not completed
- * within PCIE_LINK_RETRAIN_TIMEOUT_MS milliseconds.
+ * Return 0 if successful, -ENODEV if the device is inaccessible, or
+ * -ETIMEDOUT if training has not completed within
+ * PCIE_LINK_RETRAIN_TIMEOUT_MS milliseconds.
  */
 int pcie_retrain_link(struct pci_dev *pdev, bool use_lt)
 {
@@ -4663,6 +4668,8 @@ int pcie_retrain_link(struct pci_dev *pdev, bool use_lt)
 	}
 
 	rc = pcie_wait_for_link_status(pdev, use_lt, !use_lt);
+	if (rc == -ENODEV)
+		return rc;
 
 	/*
 	 * Clear LBMS after a manual retrain so that the bit can be used
@@ -4720,7 +4727,7 @@ static bool pcie_wait_for_link_delay(struct pci_dev *pdev, bool active,
 		msleep(20);
 	rc = pcie_wait_for_link_status(pdev, false, active);
 	if (active) {
-		if (rc)
+		if (rc == -ETIMEDOUT)
 			rc = pcie_failed_link_retrain(pdev);
 		if (rc)
 			return false;
@@ -4814,15 +4821,16 @@ int pci_bridge_wait_for_secondary_bus(struct pci_dev *dev, char *reset_type)
 
 	/* Take d3cold_delay requirements into account */
 	delay = pci_bus_max_d3cold_delay(dev->subordinate);
-	if (!delay) {
-		up_read(&pci_bus_sem);
-		return 0;
-	}
-
 	child = pci_dev_get(list_first_entry(&dev->subordinate->devices,
 					     struct pci_dev, bus_list));
 	up_read(&pci_bus_sem);
 
+	if (!pci_device_is_present(dev))
+		return -ENOTTY;
+
+	if (!delay)
+		return 0;
+
 	/*
 	 * Conventional PCI and PCI-X we need to wait Tpvrh + Trhfa before
 	 * accessing the device after reset (that is 1000 ms + 100 ms).
@@ -4868,8 +4876,9 @@ int pci_bridge_wait_for_secondary_bus(struct pci_dev *dev, char *reset_type)
 		if (!dev->link_active_reporting)
 			return -ENOTTY;
 
-		pcie_capability_read_word(dev, PCI_EXP_LNKSTA, &status);
-		if (!(status & PCI_EXP_LNKSTA_DLLLA))
+		if (pcie_capability_read_word(dev, PCI_EXP_LNKSTA, &status) ||
+		    PCI_POSSIBLE_ERROR(status) ||
+		    !(status & PCI_EXP_LNKSTA_DLLLA))
 			return -ENOTTY;
 
 		return pci_dev_wait(child, reset_type,
-- 
2.98.0.rc2.307.g244b56dba8-goog

