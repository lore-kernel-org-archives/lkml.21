Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371665;
	b=FWNkkr8Bzi3l+fW7Jd55xWM0cPfyahN7FAWIzHA5vXhjrTQkwtcuvp+VVpo93H/ZtshU
	 zToenpXIg5GXfgoH2AxmYCz1gGtVyWvtB6tU2aYHMYOjvW8OlywRSy8yK56QtAYG0I47d
	 1U9K0Hzf2kkMoZXz0RUsPEPw7I3/pBIPVOVGjckDw6+jaR4yafgN79SdVJpvBY4wtvSw+
	 jNAwuNAelyMlFg04yZ2EmycViapboUh9DgbPiPZ2Y16jaEoZTgqAHlLU3afNLGLAvsquU
	 IRA3t9yffZn8NvsKQRgZeIhkHdZr+sGH/PtzzQbpXnuh+xTjiMf8B3HSBM6MJ2olKxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Y0lc08/JHNPhTK+RcQ+puT+91T41Npxmc6M+vn0zNmg=;
	b=nS+IbLypUqYrb0G/PJWEm9iBRcT5IHh/EMwgOYvrj4vrIn7O3z/NsLC5CWyMErgt/Oyj
	 7gmswOFLNUqqPkMrQzEyVxjcpZtUz5gaAbnXncbddqKKh1+RVuRG3LaZfudy9nkySnEbJ
	 A70dT/op/1qVgwgl5SaVwKLH9klnqXW43la8GVfls/cMDmLKGdvPh5u3LGkZplFFpVVWp
	 1cTw0Vcyf9skQWmdHIN89VihOcXAi/nSJSxeuUFMiuhVauLuN5+N2G/dkUEYzcl1FF1pc
	 4PbUx5bZ0TQ5vyL/ZbQd4oI/0rpjdG3bE4+Ak5a5iabe9DXQHQvY6+j4isn5a9455TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hf6FzIfV;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009AA60A5BCF
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 009AA60A5BCF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hf6FzIfV
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71e0362f735so864372eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371664; x=1797976464; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0lc08/JHNPhTK+RcQ+puT+91T41Npxmc6M+vn0zNmg=;
        b=hf6FzIfVocifjot6ETbQh3f3v2ibgn9jfonLavM/rZJHDdSiZm1oCWLJ4UPtaahGKP
         7DwFgXC+Wxp2Cmob+4NkonRJopr7jOWEIukuV4M/0DHmnYt3kSIOF6NuIaMTQKUR3H4E
         mewqZ4P2rpXRaQdj5XLkVOgAdPOFQHHiURvet/PlA2TmNnsgfCXeP7BjYF2gFSfVBs5q
         NTikSiauE9sZaxufS+JCc507TMsA4ESe8hQpwMHLY+gzZa+j2eqBbqYicB+e+534sXZh
         5GVrfxhu1CPCq5KA6LNvQK9igjY5ztYtSRqEXsWcARDkUtkSNRXsHQtNph74p5CYQXOA
         zcnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371664; x=1797976464;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0lc08/JHNPhTK+RcQ+puT+91T41Npxmc6M+vn0zNmg=;
        b=fsqjrg4/KeTK9iI30Xt+OexrIKaeeFQac4d6j2s828/OGzVAn1zmO91C8OxrV6+HHf
         5p6NMhNHUsbgvvtOrzFMMFzLzRt5sqr2oAhBdo+V9/BjaNZdnvI0oX/IzS7+7RNjJ//R
         Chl0JRw2ZOfqmdZ5vHistKC+tsyV4lGFgTbJ+M1huWrjpMaKqTLWB4+5+b7BzPoV1STS
         jt8duigQF4MOHtndeK9GGlMnQNuzuozHbpSIpPJMczStJl2DuqsNhPqBlnSJrKRRgip6
         aYkhAqAnnESBr3yIbkD+Jde8EWxaDy1XbR12krGQe7s4PJn2Uuwo0ViW/WPVqdc6xVj/
         vU/w==
X-Forwarded-Encrypted: i=1; AL+hErE8HNQ9PMAD3KUXSWs0Z3SShAlbZhsQm2WDMYtQkwRoB/kuwY6xs3SHGsyN29oyWPsF9062A5nW3KlH4mU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwc9tcjab+1r2fS38PMZyPxqMZ2psOQNZiwXPFvrQIjgGSqrHo
	/Pl2C4O2o5eOaxBtqX5DLqeGY1wOoFZj3moHkWs1FhPriRR1R+V8GZV7k43uWfvLwZ/dz5lbtLt
	yzygve8xvWeBlVA==
X-Received: from jagi4-n1.prod.google.com ([2002:a05:6639:44:10b0:61a:c6d0:40f4])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a299:20b0:71a:fb0f:810c with SMTP id 006d021491bc7-71ff543cfa8mr53038eaf.63.1797371663799;
 Tue, 15 Dec 2026 13:54:23 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:59 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-14-dmatlack@google.com>
Subject: [PATCH v3 13/20] PCI/TPH: Save TPH state in the saved config store
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	David Matlack <dmatlack@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Save and restore the TPH Control register and Steering Tag table through
the per-device saved config store instead of a private
pci_cap_saved_state buffer.

The Steering Tag table is variable length, so pci_tph_init() had to compute
a buffer size and both the save and restore loops had to walk that buffer
in step with configuration space. Reserve the table by offset instead so
that the loops can address the entries directly.

Reserve the registers in pci_reserve_tph_state(), called from
pci_tph_init(). pci_tph_init() ignored allocation failure of the old
buffer; a failure to allocate the store is now reported once during
device setup.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/tph.c | 47 ++++++++++++++++++-----------------------------
 1 file changed, 18 insertions(+), 29 deletions(-)

diff --git a/drivers/pci/tph.c b/drivers/pci/tph.c
index 4d064b86befc..12b513b3a353 100644
--- a/drivers/pci/tph.c
+++ b/drivers/pci/tph.c
@@ -441,10 +441,7 @@ EXPORT_SYMBOL(pcie_enable_tph);
 
 void pci_restore_tph_state(struct pci_dev *pdev)
 {
-	struct pci_cap_saved_state *save_state;
 	int num_entries, i, offset;
-	u16 *st_entry;
-	u32 *cap;
 
 	if (!pdev->tph_cap)
 		return;
@@ -452,29 +449,19 @@ void pci_restore_tph_state(struct pci_dev *pdev)
 	if (!pdev->tph_enabled)
 		return;
 
-	save_state = pci_find_saved_ext_cap(pdev, PCI_EXT_CAP_ID_TPH);
-	if (!save_state)
-		return;
-
 	/* Restore control register and all ST entries */
-	cap = &save_state->cap.data[0];
-	pci_write_config_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL, *cap++);
-	st_entry = (u16 *)cap;
+	pci_saved_config_restore_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL);
 	offset = PCI_TPH_BASE_SIZEOF;
 	num_entries = pcie_tph_get_st_table_size(pdev);
 	for (i = 0; i < num_entries; i++) {
-		pci_write_config_word(pdev, pdev->tph_cap + offset,
-				      *st_entry++);
+		pci_saved_config_restore_word(pdev, pdev->tph_cap + offset);
 		offset += sizeof(u16);
 	}
 }
 
 void pci_save_tph_state(struct pci_dev *pdev)
 {
-	struct pci_cap_saved_state *save_state;
 	int num_entries, i, offset;
-	u16 *st_entry;
-	u32 *cap;
 
 	if (!pdev->tph_cap)
 		return;
@@ -482,21 +469,14 @@ void pci_save_tph_state(struct pci_dev *pdev)
 	if (!pdev->tph_enabled)
 		return;
 
-	save_state = pci_find_saved_ext_cap(pdev, PCI_EXT_CAP_ID_TPH);
-	if (!save_state)
-		return;
-
 	/* Save control register */
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL, cap++);
+	pci_saved_config_save_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL);
 
 	/* Save all ST entries in extended capability structure */
-	st_entry = (u16 *)cap;
 	offset = PCI_TPH_BASE_SIZEOF;
 	num_entries = pcie_tph_get_st_table_size(pdev);
 	for (i = 0; i < num_entries; i++) {
-		pci_read_config_word(pdev, pdev->tph_cap + offset,
-				     st_entry++);
+		pci_saved_config_save_word(pdev, pdev->tph_cap + offset);
 		offset += sizeof(u16);
 	}
 }
@@ -508,16 +488,25 @@ void pci_no_tph(void)
 	pr_info("PCIe TPH is disabled\n");
 }
 
-void pci_tph_init(struct pci_dev *pdev)
+static void pci_reserve_tph_state(struct pci_dev *pdev)
 {
 	int num_entries;
-	u32 save_size;
 
+	pci_saved_config_reserve(pdev, pdev->tph_cap + PCI_TPH_CTRL,
+				 sizeof(u32));
+
+	num_entries = pcie_tph_get_st_table_size(pdev);
+	if (num_entries)
+		pci_saved_config_reserve(pdev,
+					 pdev->tph_cap + PCI_TPH_BASE_SIZEOF,
+					 num_entries * sizeof(u16));
+}
+
+void pci_tph_init(struct pci_dev *pdev)
+{
 	pdev->tph_cap = pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_TPH);
 	if (!pdev->tph_cap)
 		return;
 
-	num_entries = pcie_tph_get_st_table_size(pdev);
-	save_size = sizeof(u32) + num_entries * sizeof(u16);
-	pci_add_ext_cap_save_buffer(pdev, PCI_EXT_CAP_ID_TPH, save_size);
+	pci_reserve_tph_state(pdev);
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog

