Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003596;
	b=rKNQkVHcRz8SWzptWTzxYCUbyi5KwrqK5qMxaPIz1QMUEWdlu+GqM20l3V75inZOmwuL
	 OSLdfi9Zxxx8IGeM3ild646qwW0bVBzGD3MJo9ONxE7ceTsKCyM9X1gjAdVDY0Rr59SPp
	 ollY5wOBbaanO+MB3eUPEbaqQA/yP9716GiRNl0flk802FVbhypxL5/wfTBPsCEmurur8
	 qXhM23MWDBntTMxFL2PSwYJjCJvuB6+Y2AmfoyBSHjrAjgwKpe1c/uxTEyQeT6nX9tsxp
	 VZpxBXUFZj+jZHv3PuaowseknyKbAReixqDO0Ug4ZJMLQYauIejXvDD9V2+3CVXlxQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=F/gseAWXN9IGKUjV7/rb2UMxzWveMzmLWaQEN14gEKI=;
	b=h6V+MNGTToz2jcBGHlY2VdLgLKvs8FYfCK7Kf0FDo4hc7DgxRvmL8wC1P06+w8T/fZWj
	 ICAa1JVcTAYG2n89y6RQgSODYwn4G5OAIuMVCfEEOV2I5l+Wt6Y5Nk4zM0SFC7dsrsefP
	 3QpoQOV1FQlC+gDWQDNg2iPMhDq7cyzGTvHrGFDB755zA+uC6p2xnxavSfYfsnmbPdCbw
	 Qhi8tpEOp4Dn+TBtyd652WlS2a4AiHMjuukgoX3GlBHZfC6jvFVj0BmvOqn77c9tViwQ2
	 rm4sd+iILO1pdSiMqTz/NbevcFM5XNjW2dSQZ7gc/NDN/Xu8W2Yo0CH/XcfKoSxCEtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eKPgeziB;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F6DB606A698
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F6DB606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eKPgeziB
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so1274238a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798003596; x=1798608396; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/gseAWXN9IGKUjV7/rb2UMxzWveMzmLWaQEN14gEKI=;
        b=eKPgeziBpTR+fUMzzwHzHBxVzM+qNlbQC8dEmwXhlXu3AHyAXqB9bTkHj5ajcV6FL7
         efD63XAUeUPywkoy8yqbtt/QEkVLV3f0v/3hCFGpRzPY6d2D0gKtvHeQxUPlwWGiAjRI
         T8540KWWHpd+VBKD5/94ZxT+BQZJKizowS4XmHJ8FbOScBdBraIoAZMogNLiIxBNRKxK
         NsX1nm0hbvu9FZ02hKF4z7LKa4EiLNxmiu9I7ELkt6vpyEm4o74/sxPdT8WO230U9Sg3
         mTOIKTVJaoeWR332oIQmdqXQx4JigsdBNa0ZLpatCVx2O2JoPnoRIFDQq/xwlq7UpOx+
         GLSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003596; x=1798608396;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/gseAWXN9IGKUjV7/rb2UMxzWveMzmLWaQEN14gEKI=;
        b=ZOrPPI0WTRFkWEJ2k4ycziPnfMtPi//59SsJffIjJTq7aSx+UFr3zv8Qms0rUPS/Bw
         xfC4/pyL8oKps0cJJwYLevd8DuQcFPXLkYpOiAip9TSf16P0oCu5ePa6wTmXZ+zWOauA
         hzZU4wgUWgX0Lx9JTs2Tcp3jWOHtu122khia7my1LxLrB6y7q5HXLX6oCIwVam6M9Om3
         W+xJq3l22k6K1qq/AkJWKBMB1POG9yePFGj8gyat1ejUOPAhOnfpgvK3UTvoARCA6l5P
         1qdGOEA/APAuSjHejM0GP+isuATr2ZPb5lWNAMSgIF9s+I/PxxdUD7zRFu3JqJm8Oz+5
         iBTg==
X-Forwarded-Encrypted: i=1; AL+hErGFXAr+jvSoO6cVuP0B2WXtfR+pCmTVgnQngjkixzJyWBJ8rdnujg7qbH2M0GksjZe3qvXuwFW8Lt0Mqfc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE62gqygGgbi/U5XNxPj07/Progan9RzFbrXYupQBkgLDyEdhh
	kODfUPaZiLkUXKog3Cek/Hi7OnYmU977vdnMHNRhVI+FAfeSKYK783aL+qRnvP9QbzGTzlmwqCx
	684fF8Pite6hSFN5uuSnO1HaxsXOV62IDrg==
X-Received: from pjqg21.prod.google.com ([2002:a17:90a:a815:b0:3b9:5b4c:51ea])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4b8b:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3bbbb0e7e96mr3639709a91.11.1798003595626;
 Tue, 22 Dec 2026 21:26:35 -0800 (PST)
Date: Wed, 23 Dec 2026 05:26:32 +0000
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
Message-ID: <c975b020b049afda72022fb42945234a9edbea92.1798003391.git.rathodpriyank@google.com>
Subject: [PATCH v2 4/7] PCI/PM: Check for disconnect before !pm_cap fallback
 in pci_power_up()
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In pci_power_up(), pci_dev_is_disconnected() is checked after the
!dev->pm_cap early return, so disconnected devices without a PCI PM
capability leave current_state from the platform (or PCI_D0 when
platform state is unknown) instead of PCI_D3cold.

Move the pci_dev_is_disconnected() check above the !dev->pm_cap check
while keeping platform_pci_set_power_state(dev, PCI_D0) first, so
persistent ACPI companions of surprise-removed devices are still
returned to D0 for subsequent hot-add.

Fixes: 299fad413367 ("PCI/PM: Skip resuming to D0 if device is disconnected")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 0960ae1a7e47..7eaced9d2fd9 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1323,6 +1323,11 @@ int pci_power_up(struct pci_dev *dev)
 	 */
 	platform_pci_set_power_state(dev, PCI_D0);
 
+	if (pci_dev_is_disconnected(dev)) {
+		dev->current_state = PCI_D3cold;
+		return -EIO;
+	}
+
 	if (!dev->pm_cap) {
 		state = platform_pci_get_power_state(dev);
 		if (state == PCI_UNKNOWN)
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

