Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914749;
	b=q44+5u3CE8iSUIM/BHnu8d6ViWve8+3gwASiAEr0bfsHBkaHWF3oF+T808lOHzlHx34o
	 7vowCXgDprxDs7WIDgm/1ClOh5DT3x1jT0FEhbs2fTXcZ/92cbB/g6V7UH+ruJYMf45ub
	 F+OG2tIw5BNkZeitMgpyj92sUimgfTr8lVqYoDwkFB6Y2SgnYTUonrXSMsFhHpkuZVPai
	 g6WFe0f8MlqeFWigEQ9Uc+WLmjL688z7g7gavma6tXL6lUrSSxhkHEUMIMIdTZ+FX6hPi
	 71P6/ZoWbUhU72cRRpv9cYqkU83ZBSFkKKYZzdx4WhM2calQoyayxNzcdBAgCV5RUvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=2RL9Hf1tWsoEB+GzwDmdBJsgMHzSW5riUBw2Iw7VDRM=;
	b=kxZ5fCws9IJW87VGJZ5JuDq+EJaOHqoQh9uO0FHrENqKSF65oKDBHW1dm+Ky/c03EVCE
	 J2/SwCdrl56Gy28Ipnvl9hrjcCTBIZkUwx3poFNqpWyARBQp4BTfQVNpE1IAX3lA05hB6
	 1nJmm8VacCyIrSZsN5QBcGdJFrlxU3LVQnZXtzw+TLULqQTa6y8ybrIAeTvCh67u3BDYo
	 tQAAobk5Ju26nhcyZ1oVKoU0eBQ6w84L1qcP8A1zjq3V2KIrH08xeF9KFXYWqCZHjNZpV
	 DRMqe7vrEiQbvxfwIPk53CDMLDDGq76tzSyueNY9n+pRzAp9+CaYJK8tw+eqJjPH8IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fcwciMav;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B646C606A681
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B646C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fcwciMav
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso6764055ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797914747; x=1798519547; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2RL9Hf1tWsoEB+GzwDmdBJsgMHzSW5riUBw2Iw7VDRM=;
        b=fcwciMavv5yRhnMHPPN2tKU+2wFjmRqBGAOCJk6E8I7eIJwUEXjYSIcmQkbADl9ekf
         74I7iUl6qMEbyge4jKnozeSKMxemE2By4x96EmqIGEke0w0qiY2lhgUP97QWs5cHJ8SL
         DZUFtCkFX9S3PJRk7n0ZVj7ZytFvcGgmJqEm7UVoHabo6BHZxrfYYb9iLVSOH4Gelwxp
         8bxPxMVtn/ZB7TbjeXVH3xBlWDzZpnmYb70b0DTM0lFsgvUz1JBNKGP+WJgI2vqdlZ0r
         Mbye9UZIvgJedrA7ZG1P/8GVdZRXwlnQtGe3cMn1j9jPMCOP20SCJThrgVnCS/hFZN6h
         HsLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914747; x=1798519547;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2RL9Hf1tWsoEB+GzwDmdBJsgMHzSW5riUBw2Iw7VDRM=;
        b=0JUJwnTROnS8XRz+g7+Y/+sP35Tl7CPyIy+Hwrm53JXSwQ3UAGYJe6KfdU9qYGLd/O
         yjZnMwiavJUXoTlyxpHvg0+obmFPpNLS2MxuqXbd4zD8oe+UZ+8MEoI8TFSP0UNvnNPC
         GiarS52lQCrX+oqHYt5VDvV9+U4blI4GdqVbPfAQJmrpEqfMg7/F94oAz6s17NqfBA2+
         JpemfoHocigHqCvWMGsofZa5rE4MDdT8bhhDEP0yJO95DXHObxDm1Xt+buROJJ7pLpya
         LQhq/r++WyfLaOWrVIOPQpsqK3o1V4lMH3T7qbolnb9umoqDJEcFqQKyW3JozUiRirJf
         GDNA==
X-Forwarded-Encrypted: i=1; AL+hErG3n8kVIOnO9XW5C3BKQ2CvtIlzgMl5g5UvZdosJU2b1Y3TFxpZCM8EWVgGiyGSej8rpDft3WsjR2UsjAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZqo0p5OugxqOF0RmkTWa6Wy/w2ojxxOwJssvc6Tby64ean2S6
	2MLCQPX6A38EOfJlCRQ45RnB8xJdoNiYPpcXyOsCyS8LSMGVMwzaxXTaXLkgZ3/ietuOsdbuI34
	AhtSAJCUGP1P60Ib5kCc0giHZ6d3ucyfuLA==
X-Received: from plru4.prod.google.com ([2002:a17:902:b284:b0:2f5:361f:990d])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:4405:b0:2f5:595d:d3fa with SMTP id d9443c01a7336-2f77232129bmr5457735ad.33.1797914746613;
 Mon, 21 Dec 2026 20:45:46 -0800 (PST)
Date: Tue, 22 Dec 2026 04:45:43 +0000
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
Message-ID: <520b9ad219e1a4faf853258cae1a0ede1e1983ad.1797914709.git.rathodpriyank@google.com>
Subject: [PATCH 2/6] PCI/ASPM: Check for saved LTR state before searching capability
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pci_restore_ltr_state() walks extended configuration space before
checking whether LTR state was saved. On functions without saved LTR
state (non-zero functions, Root Ports, Switch Downstream Ports, VFs),
this wastes config reads and stalls if the device is unresponsive.

Return early when pci_find_saved_ext_cap() returns NULL, matching
pci_restore_pcie_state(), pci_restore_ptm_state(), and
pci_restore_aspm_l1ss_state().

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pcie/aspm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index b039b57f8466..60bed5248a59 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -58,8 +58,11 @@ void pci_restore_ltr_state(struct pci_dev *dev)
 	u32 *cap;
 
 	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
+	if (!save_state)
+		return;
+
 	ltr = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
-	if (!save_state || !ltr)
+	if (!ltr)
 		return;
 
 	/* Some broken devices only support dword access to LTR */
-- 
2.98.0.rc2.307.g244b56dba8-goog

