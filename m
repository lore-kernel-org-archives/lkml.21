Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914749;
	b=Y0A6xg5wS/WGJlF1V4HbELuOZWiIfajneQb4ovWeHhyrzR5VjuWbR2kgCTQF8OEjBR9X
	 LjvghPYZkZteE78usUywiU35UTGbwMQb6iH02VOZyg5/OhFAX4yB35V6bWxqwRiHjSEko
	 OWOm6jpH8V+TcxF5svFfMZm21JE3BH5REGD3rLrhj0B3vOaDvQi0Wl4KnMvU70yHtLpAm
	 KILGkorWcLb6JpD530SJZi6cqv8pH9zxSJPWHsmPf1WBLUCYok4jYvXV4dn052gKdUNBj
	 FUbSF4NXCVRLt6lIesBQ7o01jv1DZ++pgTTPBJT1TMU0M4FST9wPD54qWGbqD7Qqp4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aogIq8d8AJkKPz0rN5u/R/FsyWRG3xqhI5vtI95N32I=;
	b=5eloPiJqML4IBLnlhT0OeIQ7TW7gjDO2btcIgJgL8irfOao6AZB5+Y/EUHbNZp3pkHl8
	 W2jmzeqx5D7qHRHDA8Q1J2vxFQyYEnltXgvSiDSjyo1No428OEkNIoFBkLUfpsmUlD+iA
	 rq8CwjmhL5HCSE/r1wVfJTFBaYyn88CNBW2u39Yh7RxDtfAe3luKJ/Xr9m2jFOSRUzh1y
	 7by249cEPyxvjR76gOWTbvFXCE0MO6cIYa6cFXbCisWs3yHPPxScOST8sUy0VC+GvYZKf
	 JOfGUmZhMGgtdZD/DX7jYq+VjWuSXMDxX9RkIaO0HGV3zFNKhu6Wh9jS2jBQ2HezDew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bNa0Mn+W;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06906606A695
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06906606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bNa0Mn+W
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso649601b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797914748; x=1798519548; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aogIq8d8AJkKPz0rN5u/R/FsyWRG3xqhI5vtI95N32I=;
        b=bNa0Mn+WUawdxN0+7vfcjFRGn0k3SN2m4lcIQ+fHS9M/1TS545UReqyvWe9qh8Y6sk
         ZwjYwKHT/RjIKcUG/h3XUb4GMyTd36zO447YBnPeAXZPWjbqo7z9MTQxeZcUQtcybaSh
         JXi46H+6t48W8nXZYsOFNLWB0gNRfsdgeIM1yMpbfjToJYqEA2lcoXgc/LWFYTz7h1zp
         pb+91bmQSq9Gxowk/ZkqZRzYP30YVesUN9w9GwkJO0f8cIXWq5CNMPR6BcArbRWymOu3
         JtnlB8EVyLI4u0OVR/YlBMBCmO3h+IcQfBSf7SAGx5Y1PZG0bbi5ivhuG7l5ruzvYlH+
         AveA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914748; x=1798519548;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aogIq8d8AJkKPz0rN5u/R/FsyWRG3xqhI5vtI95N32I=;
        b=JyJ2nGMNg7EstGEmC1DQZ6Fs3mP8thNzZ/b4LieR76dwec0LGluCvwJDmwUnFsIsTc
         QtK7PaFMNmwPeNbMpT/5pcofnCDZpQyC268Vx20xRQE0nKiGtc5bZLd03PBI4VLHzVrZ
         A7PbEXjTF1r069w3OepTED/R/T2CnswPPefgRuE518QX3/A6BGdTaQlZNQZtqZRI7FOb
         K9UlekUHorQxNI43pLu9bg+2ujDw0k4EdoFGrijyGS6d/Tioz8HG+zs2hqoT1SzQ7xY+
         Pa6AWCAy8T1E7tc30OgMZkFEmfhSZ+dh7EWJTposF5pDfclWTmh0cPrcvHwIALqphTpE
         1KqA==
X-Forwarded-Encrypted: i=1; AL+hErHDew1a7p1/QJV+ZcgBexIHwRkr4tnLVlEeBTY9vH+/ChiwgpiZjQ1M1d5s46CCp7qT3m0IR8ny5YpAryY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdih85gldh9Xv7qQmKOAi6mdVll75lJ3yQy1+KbxqFI3d8FiA3
	PMbUoWs7l/3wwhIwE1sderYQ8iD/5+4J8A15FAY0sL7TxoBxJyaQuIwnbAXp9473/vbSLNTFQCF
	ODPb4PsuAygm/NUeGATYunJ9KlbwiTHVeXA==
X-Received: from pfog24.prod.google.com ([2002:aa7:8758:0:b0:8f2:2bfb:dcc0])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:92a7:b0:8e9:cfd7:adb6 with SMTP id d2e1a72fcca58-8f274e39953mr758252b3a.54.1797914748231;
 Mon, 21 Dec 2026 20:45:48 -0800 (PST)
Date: Tue, 22 Dec 2026 04:45:45 +0000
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
Message-ID: <6acbbd42e2fcb4034ed57dd75bb0d889e465c360.1797914709.git.rathodpriyank@google.com>
Subject: [PATCH 4/6] PCI/PM: Check for disconnect before platform power-up
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In pci_power_up(), pci_dev_is_disconnected() is checked after
platform_pci_set_power_state() and after the !dev->pm_cap early return.
Disconnected devices therefore still trigger platform power-up, and
disconnected devices without PM capability leave current_state from the
platform instead of PCI_D3cold.

Move the pci_dev_is_disconnected() check to the top of pci_power_up().

Fixes: 299fad413367 ("PCI/PM: Skip resuming to D0 if device is disconnected")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 0960ae1a7e47..e063fc88872e 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1311,6 +1311,11 @@ int pci_power_up(struct pci_dev *dev)
 	u16 pmcsr;
 	int ret;
 
+	if (pci_dev_is_disconnected(dev)) {
+		dev->current_state = PCI_D3cold;
+		return -EIO;
+	}
+
 	/*
 	 * When setting power state to D0, platform_pci_set_power_state()
 	 * ensures main power is on.  If it puts the device in D0, it also
@@ -1333,11 +1338,6 @@ int pci_power_up(struct pci_dev *dev)
 		return -EIO;
 	}
 
-	if (pci_dev_is_disconnected(dev)) {
-		dev->current_state = PCI_D3cold;
-		return -EIO;
-	}
-
 	pci_read_config_word(dev, dev->pm_cap + PCI_PM_CTRL, &pmcsr);
 	if (PCI_POSSIBLE_ERROR(pmcsr)) {
 		pci_err(dev, "Unable to change power state from %s to D0, device inaccessible\n",
-- 
2.98.0.rc2.307.g244b56dba8-goog

