Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914750;
	b=sLeaDE1B4NHic5NW+Xjau4z0lGvsNwcLpyoZgq3RLosvMb9sLkEAl/dyrPibsYcmX/zL
	 pIRCFc6Ux8icyN6K8fgw33TnncXdxBPtlGGbfHQzU5NUhR/NELHCqdB54Pe8w9g9dF3jK
	 Tv6XqO4fmT2YsumBYtMD+ADEuuG9soRw+9bzI8HgUpW4e6pHH4/ofYm7M5diF9OdPCWeA
	 lVy+57RcCDi/I9GwgqYm2CoYoidedlT5/5wVF7YRP/k+xqmCoHhDtafr88RwyLGaGpxPG
	 4AtYhgk0nAhAlqfcfTJMyHe5hPDMb2kIMZfhsG+ka6C3WI5v+HC16/M44thiHXm0EYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GBxZErY801asZNVm45qdV5Oe2br6xlDKskQpSaOV1no=;
	b=Px4hAxcyQwqVnG/Zm45bukHkAR0S2T7IJdcxgNQ53+2JdO7Xnk4NQTh2/JgSHSS/9pBN
	 0K9o6b6mHACmwvbzhfMeAjJFGqu09uTbbfHc9QLEcEmi6aJSPfWOBXYyO+ZC39CWDtZVW
	 IQnUi0rCPAJ/EIWdtZmY3EyxnQWlpPm/nCMUZUTLqGkmY4MH7wQOOpbXif3P+9yq0g+LV
	 UziZkpCgWAYXqtMNFf4MFkORDrkgMu+67PlzxMQmzx+ex6GKb1xQIP/UbxfG9joN5CohD
	 P1b6ikxswxqtRW/QdvvAsIZGXoFnapq7ynDrJRTtMAYf+5OscIfSB/jAglQ3Ygey2Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KqWbDprV;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF235606A6A3
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF235606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KqWbDprV
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f250cd2241so265248b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797914749; x=1798519549; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GBxZErY801asZNVm45qdV5Oe2br6xlDKskQpSaOV1no=;
        b=KqWbDprVZ9v/naO6TcEcebG65z1DH61SDmvE8k5Fwuc9NUiT4hfh6e8Tvbwz9ODpqn
         4FOfJvSjFa1kgIK13Glaz6tgDMzolBbOkO6bJuYwe2oKsfuDxF98BxFc2GoVfQ/Fui3f
         H+zXCr8HhfC6YddGnr/WqhdFEeypCSItuR3zNnm2SsRe8qfzevjAI+1waDZShg7D2Hnv
         84DQQTNqnmcnOVkoCJijYqF3Ip+569M98jdOrHUKwjhctlHdwwAdvUcFjV6JbDyK5p6K
         W6UnT/tUJh1/qeyofRlL9WBg2zkdReB3UPLy2fDFss7fGLMdoxLQfMxZsKRIy4fhTygv
         UYeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914749; x=1798519549;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GBxZErY801asZNVm45qdV5Oe2br6xlDKskQpSaOV1no=;
        b=P0LIG3dInYG+akYRVyTOqKvfUUjuAlPs1dwmr7RRLB35iKkgYxQMQjaqojfsPwc/f5
         MTeO6XgF8Mfz3X0y1qftjqYVQqUj4M4aZJDga5rgmquQSU6/SPP2kGQ6XCblezSgn6NK
         bBmqhmjAknGlisy5izN25s32GPr4NsDZfQzRvBbiKD4Bm6FgKdYgaE2VL35PIX3uUaKl
         qy1D02dyS36EnKVVcQPVM0NHT6SCf9sb4tGbIYZBmhzQ3ZQQBT4DZ9i+T7h3HkI+nJQZ
         N2cpO4SULrnzhSro+//cnBh83qP/shB8JEbg2JDFqWF1Iou3gzo0RlcFUZiLSo+4WctA
         4nJA==
X-Forwarded-Encrypted: i=1; AL+hErFNxSQSmBOC5V0DSrcwpmt1p2vxyUgO6FMKRg8UMy8hM9hS48XLPFDJnlKtbvr27o9vqT6uifavL56XTUk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrbsXBAGizWmwBeV95JM8ZOi6bhZNpxwHfHGShuTwXxAa/SVUh
	MWyD4Rxdusj7xuJwFewYr6ssr5srWXqgJDXbMXfvpR64Te4feHGN7ioNkTPEvhPavtjJFndcWeo
	M16Mmpupfq28nq1nb1oi/HFkeWtT0Im9fvg==
X-Received: from pfbgq48.prod.google.com ([2002:a05:6a00:3bf0:b0:8f2:36e2:f6d7])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:3d55:b0:8e0:467b:9b2c with SMTP id d2e1a72fcca58-8f274c64b72mr700689b3a.16.1797914748947;
 Mon, 21 Dec 2026 20:45:48 -0800 (PST)
Date: Tue, 22 Dec 2026 04:45:46 +0000
In-Reply-To: <cover.1797914708.git.rathodpriyank@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797914708.git.rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <bc7e631b38943f7f4f693c72fb82e74d146e1675.1797914709.git.rathodpriyank@google.com>
Subject: [PATCH 5/6] PCI/PM: Skip restoring config state after failed power-up
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pci_pm_power_up_and_verify_state() ignores pci_power_up() failures, so
pci_pm_default_resume_early() and pci_pm_thaw_noirq() still call
pci_restore_state() on devices that failed to reach D0 (PMCSR 0xffff or
D3hot->D0 timeout). Because the device is not marked disconnected, those
config and MSI-X MMIO accesses hit the unresponsive hardware.

Return an error from pci_pm_power_up_and_verify_state() when power-up
fails or current_state ends up in PCI_D3cold (including !pm_cap devices
left non-D0 by the platform). On failure, clear state_saved and skip
pci_restore_state() and pci_pme_restore().

Fixes: db288c9c5f9d ("PCI / PM: restore the original behavior of pci_set_power_state()")
Fixes: 5839ee7389e8 ("PCI / PM: Force devices to D0 in pci_pm_thaw_noirq()")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci-driver.c | 12 +++++++++---
 drivers/pci/pci.c        | 13 +++++++++++--
 drivers/pci/pci.h        |  2 +-
 3 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
index 7efe808cdf0c..5290ea09e365 100644
--- a/drivers/pci/pci-driver.c
+++ b/drivers/pci/pci-driver.c
@@ -611,7 +611,11 @@ static void pci_pm_default_resume(struct pci_dev *pci_dev)
 
 static void pci_pm_default_resume_early(struct pci_dev *pci_dev)
 {
-	pci_pm_power_up_and_verify_state(pci_dev);
+	if (pci_pm_power_up_and_verify_state(pci_dev)) {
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
+		pci_dev->state_saved = false;
+	else
+		pci_restore_state(pci_dev);
 
 	if (pci_has_legacy_pm_support(pci_dev))
 		return 0;
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index e063fc88872e..fbdab874a808 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3187,10 +3187,19 @@ void pci_d3cold_disable(struct pci_dev *dev)
 }
 EXPORT_SYMBOL_GPL(pci_d3cold_disable);
 
-void pci_pm_power_up_and_verify_state(struct pci_dev *pci_dev)
+int pci_pm_power_up_and_verify_state(struct pci_dev *pci_dev)
 {
-	pci_power_up(pci_dev);
+	int ret;
+
+	ret = pci_power_up(pci_dev);
+	if (ret < 0)
+		return pci_dev->current_state == PCI_D0 ? 0 : ret;
+
 	pci_update_current_state(pci_dev, PCI_D0);
+	if (pci_dev->current_state == PCI_D3cold)
+		return -EIO;
+
+	return 0;
 }
 
 /**
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 9336730dee91..adf23440d36a 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -290,7 +290,7 @@ void pci_dev_adjust_pme(struct pci_dev *dev);
 void pci_dev_complete_resume(struct pci_dev *pci_dev);
 void pci_config_pm_runtime_get(struct pci_dev *dev);
 void pci_config_pm_runtime_put(struct pci_dev *dev);
-void pci_pm_power_up_and_verify_state(struct pci_dev *pci_dev);
+int pci_pm_power_up_and_verify_state(struct pci_dev *pci_dev);
 void pci_pm_init(struct pci_dev *dev);
 void pci_ea_init(struct pci_dev *dev);
 bool pci_ea_fixed_busnrs(struct pci_dev *dev, u8 *sec, u8 *sub);
-- 
2.98.0.rc2.307.g244b56dba8-goog

