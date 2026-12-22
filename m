Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914750;
	b=qtwwLdOYiX2OkrqaMaujS07Me5aMwxV6T4etdlzl0pXT4GMTQAgn6FiFY1aviDUeR0Pj
	 8FBHDk46I0MGnDnnsPULHI/YJcMOZtaYqUzJO+RFuPopL9Zph657Dq9P/M2+5n8yLVX7E
	 mj0/dNu3hnn5YYGIAakRbW/RtHWGe18CdPoj7+PR1k9prt0YbFKyWdeTsmD6dEE2QZG8n
	 ZaLVD/N5rQJdH4bljE2hXScT33G0d3nC5ntZCYjFkymDS62Sz3TSUtOhOJhDazQjjqkgG
	 PsCHiMQwY8hjWHt6+mfN1s7JhhDn1oFFIDP4aChVZuKM78+ykiAry+mbKH3cLN8QUNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1reQBa5HENvXVdwZnLJKwOVUm2r7saUUeXQTFibEmyE=;
	b=idJv+V/0jmZDnMu/H/Hvkx+nZ7vt+gg+pTJC13BXekub3Bvm6nx5SokQGdM1DWAD+5U/
	 Awyz9PQSSP79PGU/ZwOCy4+2EL5rvxGAPXPmnKco2vJjAwmjow7+WAqe6kP2YOAc0rJSf
	 Aa+rrXJRx0PtsigPX5wL+pbWswkqqoqRXJliydA4zt46w0aFWujsRmovBxdNaznilWTFn
	 NofIJogPRkG4ckC0Qj6T6BTrT4sQIWGwsSSo50l8P6M/haaOihjSqmpd94h9XfdP3TFHa
	 62wWmEg3IQZqTABMInzuan1f8+WNF+ypucB+hOdz1mtzaSatncqhRrkbosCGDURmWMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BVxk+LeN;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856ED606A682
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 856ED606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BVxk+LeN
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd65070d3feso280851a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797914750; x=1798519550; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1reQBa5HENvXVdwZnLJKwOVUm2r7saUUeXQTFibEmyE=;
        b=BVxk+LeNpZrA2dtvYaG3+CQuVDnKz7+9CqHUxmgM95trY2F607yYwPc3PYY2wSM1Ko
         1TLYheGvNmpWYV/VUEtPNek5PfAz17BLVUzPLO7dH8VJIJoyFF3QpSJOkiGKENkM/xfC
         06q3GKbNkXEZ+DYekWnr61pygxMmXxsZz1GU3UQMQCQpfhR7Jd5P/9O0m3lNED+unJdi
         beJcId4Ezoen5CTOfzMzBZUZ06yL+wJeCpvxxomtCIGryHV7gqjtr/Y6Cktkl0eR7rqr
         13rxO1KqJIQP9MMNSePFXszRNCpxsGaIW6iwWd6G9i+ENf3/PNj4vwCZzg7lsQ/yoVj8
         rYFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914750; x=1798519550;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1reQBa5HENvXVdwZnLJKwOVUm2r7saUUeXQTFibEmyE=;
        b=0E6RhKhGGVufyR/Rf7WGDvZRBrDUwts7o4mk6YV+5/mYkd95s0yl846phtfgh/idXw
         8ETusDSHRCeSbm9ohQW+kZ80q14Fr4tRrKKBZ83wWcGPamI5p3rGpNDsIUR5KfNxOHjv
         3LBeH0P8U8sS1E4qEez9CSXqnnoq5IXutgHqZjTKk81PLFQyhX5d5+YxPsBIoHnHbI0U
         cIO1h55n5HGvIQpdSVcYxgvFmpB9ae2MRHpfV7olI9ajsPlif2NlTi4Pp1BEKI6tp6CJ
         Rq1Vc/pDWuacT/QbR2qcAPID4wy0r0IGdT6R8fGt9J1wtv58TDPJDU+VwQ5Kl3xCO7En
         iCRA==
X-Forwarded-Encrypted: i=1; AL+hErG3CPQM3Y8mviom6SvdWEqxny9Zy+WUuNRxkgkbQZLX0jLktNU/plRRg9ef3klOO2Nn6Cv+0qmYnTbNKzU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJfa8zMthpKF0C8cPsX0w/i0kkd8oT/bmbHrO76X01Q8rQOBiG
	Th7AWLA++oRjLtD50Bez6aZCN4N7b+byC3sGGr28TICkpb4shdI/fsdrcduf2iim1vZpBZnofwt
	GWoqHtI7eQ7o31AJz2mPTspLlxp8SMV7+yg==
X-Received: from pltm4.prod.google.com ([2002:a17:902:6bc4:b0:2f0:40fe:b59])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:41d2:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f77213c98dmr5406215ad.10.1797914749707;
 Mon, 21 Dec 2026 20:45:49 -0800 (PST)
Date: Tue, 22 Dec 2026 04:45:47 +0000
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
Message-ID: <dc4b6fe42398868a0a2a3bf710b6c91bfb9fac39.1797914709.git.rathodpriyank@google.com>
Subject: [PATCH 6/6] PCI: Skip restoring saved state of disconnected devices
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When pci_restore_state() is called on an already-disconnected device,
pci_restore_pcix_state() still issues config reads via
pci_find_capability() bus accessors, and pci_restore_pcie_state() still
rewrites the upstream bridge's L1SS and LTR settings.

Return early and clear state_saved when pci_dev_is_disconnected() is
true. Keep pci_channel_io_frozen intact for callers such as
eeh_dev_restore_state().

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index fbdab874a808..3c3c2cdd3d40 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1861,6 +1861,11 @@ static void pci_restore_config_space(struct pci_dev *pdev)
  */
 void pci_restore_state(struct pci_dev *dev)
 {
+	if (pci_dev_is_disconnected(dev)) {
+		dev->state_saved = false;
+		return;
+	}
+
 	pci_restore_pcie_state(dev);
 	pci_restore_pasid_state(dev);
 	pci_restore_pri_state(dev);
-- 
2.98.0.rc2.307.g244b56dba8-goog

