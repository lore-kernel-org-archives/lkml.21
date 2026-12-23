Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003598;
	b=Surw+g0HECJVfn5Fz876tkzZVl1RpGbecBJGSj/IYhBq9yv5XLme1nRH2HSttT7aVGUu
	 APndGSltAN+NnCZPOGfw0priftKI2oQTd1JoyQ8Vzoo1LqLGqnCKwDzN+63xuH1lssa7F
	 noxFz1MtNfhMefyTbz8FJQVx1Jge0IT2sZLJ1zWyxIFWpu5devarvE+3Zh2jtDoKSxyIO
	 QcjDY1sx3UMJSe+Fs3iYRAvc0XYCvksrZzgJBO+Nwywn6jLPYg45AF2ntKH+5nN5kzFdX
	 dhtNf1SqBhYXm4/htqFVd3frIRDRJSMNj6ui6QIROapMAN/0Sr0G8u9xovqJz1XiKrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6bN3u4JlItKz9HvmkC6pVbPOCfS4vYUjILR3SgjavTo=;
	b=3D/hanPg/NL2Xt4+uBYKh+K1GGGRcHnJvG6Ar5JXj7UUiaiZiJ5Rl872Frh2easSFI2C
	 X41gvm5VJydwLots0nfCEhKObLOmZD5Zh+RcxjmQAm5rgj8yHIZMKWrIDy0NSBVnFZUIE
	 ZHkjay/G3/xZczx/NF3pSpvEE1+4XFukcfKchJKs1I5kWeYps9YDFIacsjbAo+I7i/Njv
	 kQHGueNtMN1qlWv4A5L4Z4p9uBKmTWK/g42mjD85/h4ER47YaWUNP/LCGD+tJ8c50WDRP
	 bnhsiTPaEmO+AsOGr9EMKmhDdqwdq1WSyZs2ierJmCFlNVDIKr2CCiaqGgIiW1ZOKcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QssJPAp9;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139D8606A6BE
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 139D8606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QssJPAp9
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb8eb1aac5so1051487a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798003597; x=1798608397; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6bN3u4JlItKz9HvmkC6pVbPOCfS4vYUjILR3SgjavTo=;
        b=QssJPAp9TQIw2629Hev+/UZIXK7xrlcbCS7sl7x0r9kp5Ut/n2l28FpHHIt5xB0kPj
         4YqHP42aCB105LaUl7jPAOVgyH6fZKGJLkTjFCpoWmfc5L3dPwxJJIrZig8j9VTtFIDO
         YSExTwX8fZDMUzgLBNyegeyILXiNIU6KJNSorRuNQH6LWjCWFsCtYrmdMhzgU5LLqqeu
         V2ljtNQpo28T+IPjvsK1EYjRAdreYY83eJlq7iLzA7pKBPJQWbc2Ga67ot/nLu9u1OCX
         rVNw1cR5CfWMKlgv67MBFYA0JuaWH57XWNL7XUPGZDXoidZndpd6L9HMWwS1C5Qr1Tos
         4BcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003597; x=1798608397;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6bN3u4JlItKz9HvmkC6pVbPOCfS4vYUjILR3SgjavTo=;
        b=c5fYUZx+tbqrrHUDZ9nJnLdwusTnFd/J8gAJsW8zbUgBO9vXZ/kjugWiQ7rHM7I+OO
         dVYYCzqiBvy2+e6qAPGqkO8vxOdqJ9QxVNG5yH358ixhy4swS/Lw1pmd3rbTKHjsXS0O
         LPpUFFtqs4CczWGECRDgza5ggrtSc0wTfYRY9rFpNdLeCrDeE/BLZ0ayZJ9SUqf4Oz0o
         I5yhF9OvvKwwhEEHqfDRVU6i5PDw2ZZp8/miMQJTWJXTjZmmNCbfjkT5uuoaMxVL/mHW
         wSbsu2fu8peTA2W2xoNvuC93E3zkUPhK6D4FCcuGTAzQKwhfuQV/D23wQa8OKs56xnR9
         +Ijw==
X-Forwarded-Encrypted: i=1; AL+hErER+DQHv4vJJJO+gw1MXJV9b8yrKJ4G7euCcXJs8fXaup7ZPPmMd8HPdE1uI0nZXGZ5FbZjQvFoFfo2hOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEISa0qo1QUbxyHh7kYeFh6IjD4AStu1F1ciGna2pxe8nhCMmSF
	6DpdU1DeKVyKlSrCEQVmD6XV1GDMQjnLIMKeR8PBwgcN/7YlTDaa0W1l+bIhPwF3suK5ijvzUKO
	2QMTZTc3611FOv0vSp2kLE+5ERW6Kf6pZAg==
X-Received: from pgac13.prod.google.com ([2002:a05:6a02:294d:b0:ce1:69c6:1bbb])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1847:b0:3bb:6693:8b6d with SMTP id 98e67ed59e1d1-3bbbbbca703mr3539818a91.61.1798003597260;
 Tue, 22 Dec 2026 21:26:37 -0800 (PST)
Date: Wed, 23 Dec 2026 05:26:34 +0000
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
Message-ID: <8511677714e8351152f01cdd469b4edd95bfc2f4.1798003391.git.rathodpriyank@google.com>
Subject: [PATCH v2 6/7] PCI/PM: Skip restoring config state after failed power-up
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pci_pm_power_up_and_verify_state() ignores pci_power_up() failures, so
pci_pm_default_resume_early() and pci_pm_thaw_noirq() still call
pci_restore_state() on devices that failed to reach D0 (PMCSR 0xffff,
D3hot->D0 timeout, or stuck in D1/D2/D3hot). Because the device is not
in D0, those config and MSI-X MMIO accesses hit unresponsive hardware or
disabled MMIO decoding.

Have pci_pm_power_up_and_verify_state() return whether the device
reached PCI_D0 (logging a ratelimited message on non-D0 readback, as in
pci_set_full_power_state()). When power-up fails, clear state_saved and
skip pci_restore_state() and pci_pme_restore().

Keep pci_pm_default_resume_early() void and do not fail
pci_pm_runtime_resume() or the noirq callbacks here: returning an error
from pci_pm_runtime_resume() leaves the device RPM_SUSPENDED across
pci_device_remove() (allowing concurrent runtime resume to race driver
unbind and bus removal), breaks wakeup symmetry, and causes callers that
ignore pm_runtime_resume() errors to overwrite saved config space;
returning an error from noirq callbacks still leaves the PM core running
later resume phases unpaired. Inaccessible D3cold bridges are handled
immediately by pci_pm_bridge_power_up_actions() via the preceding
pci_bridge_wait_for_secondary_bus() check.

Fixes: db288c9c5f9d ("PCI / PM: restore the original behavior of pci_set_power_state()")
Fixes: 5839ee7389e8 ("PCI / PM: Force devices to D0 in pci_pm_thaw_noirq()")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci-driver.c | 12 +++++++++---
 drivers/pci/pci.c        | 17 +++++++++++++++--
 drivers/pci/pci.h        |  2 +-
 3 files changed, 25 insertions(+), 6 deletions(-)

diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
index 7efe808cdf0c..e637924f4d17 100644
--- a/drivers/pci/pci-driver.c
+++ b/drivers/pci/pci-driver.c
@@ -611,7 +611,11 @@ static void pci_pm_default_resume(struct pci_dev *pci_dev)
 
 static void pci_pm_default_resume_early(struct pci_dev *pci_dev)
 {
-	pci_pm_power_up_and_verify_state(pci_dev);
+	if (!pci_pm_power_up_and_verify_state(pci_dev)) {
+		pci_dev->state_saved = false;
+		return;
+	}
+
 	pci_restore_state(pci_dev);
 	pci_pme_restore(pci_dev);
 }
@@ -1181,8 +1185,10 @@ static int pci_pm_thaw_noirq(struct device *dev)
 	 * in case the driver's "freeze" callbacks put it into a low-power
 	 * state.
 	 */
-	pci_pm_power_up_and_verify_state(pci_dev);
-	pci_restore_state(pci_dev);
+	if (pci_pm_power_up_and_verify_state(pci_dev))
+		pci_restore_state(pci_dev);
+	else
+		pci_dev->state_saved = false;
 
 	if (pci_has_legacy_pm_support(pci_dev))
 		return 0;
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 88245cb6ae8b..73cd1e03ed04 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3187,10 +3187,23 @@ void pci_d3cold_disable(struct pci_dev *dev)
 }
 EXPORT_SYMBOL_GPL(pci_d3cold_disable);
 
-void pci_pm_power_up_and_verify_state(struct pci_dev *pci_dev)
+bool pci_pm_power_up_and_verify_state(struct pci_dev *pci_dev)
 {
-	pci_power_up(pci_dev);
+	int ret;
+
+	ret = pci_power_up(pci_dev);
+	if (ret < 0)
+		return pci_dev->current_state == PCI_D0;
+
 	pci_update_current_state(pci_dev, PCI_D0);
+	if (pci_dev->current_state != PCI_D0) {
+		pci_info_ratelimited(pci_dev,
+				     "Refused to change power state from %s to D0\n",
+				     pci_power_name(pci_dev->current_state));
+		return false;
+	}
+
+	return true;
 }
 
 /**
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 9336730dee91..e5ca92fd7f67 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -290,7 +290,7 @@ void pci_dev_adjust_pme(struct pci_dev *dev);
 void pci_dev_complete_resume(struct pci_dev *pci_dev);
 void pci_config_pm_runtime_get(struct pci_dev *dev);
 void pci_config_pm_runtime_put(struct pci_dev *dev);
-void pci_pm_power_up_and_verify_state(struct pci_dev *pci_dev);
+bool pci_pm_power_up_and_verify_state(struct pci_dev *pci_dev);
 void pci_pm_init(struct pci_dev *dev);
 void pci_ea_init(struct pci_dev *dev);
 bool pci_ea_fixed_busnrs(struct pci_dev *dev, u8 *sec, u8 *sub);
-- 
2.98.0.rc2.307.g244b56dba8-goog

