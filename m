Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371660;
	b=NpQNgF9s4b3RBmB84GGEBjCdJa6laxJ3lbbw2OisK3GaNcYF3jzIBUT+qUYQcmLUUzqc
	 mQ2K7xiGTztTp2PDxmhoBCw4l11nEWWNl4+nMDD7kBNzHrUcyYcOxB/B2nXNkaKbYIAcG
	 sAtl/zu1io8uQYRkNWD3Y6CDj7UTdD28EOM/tuIXxCYFsCOtx8qBzinplegqLSXapTRPI
	 arAfUSry4g+645WBDfqLSPKTq8O9bPPZx0Djv26MuNzf4plQAFFWL4wymdA5opG/yT4Hf
	 /I9Zd49qwQ6VG6mlmyTifZimbwsuFNcCYjZ3ij6LR4onAbfSk7FfROcRLP0R3s4wqAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=JSZJwTre9zhvr+H3v3DfAH1jc3Bte1uHm+4l5qZyB5s=;
	b=s+P6KKkY7ur5h/VkheG34fnaOcPw9StXKWqLDrqXqcty5U4g24TOZYXphIMycJ9nknje
	 tbbIjA3W1HqfjnIC05OXIEGAmzr68jxg8h/IrGUWeIDJbEfYeiwGDxnvYKRJtkJ7I/bnG
	 RyIPVjEs8rIdmuSgG287+ghEr+TYKu2IyHE0tg+Y8IWrq+DW7UEbcsNCflGjadAixAK+t
	 0uxlL/tFM6EeRlMDyLyEwUZcyC6l9Whai3dEwVg2pdIwwXLslqlPkxnawNZuBQvEIbtIp
	 jA4mWOzpdfXzc1ZX6BJowK8lrGiRdhsXofwXa7uON48v09SLdjCnon7IS+yjQsZ1h3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="H6ntvJP/";
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7627560A2606
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7627560A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H6ntvJP/
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-851f720d7afso895527a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371658; x=1797976458; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JSZJwTre9zhvr+H3v3DfAH1jc3Bte1uHm+4l5qZyB5s=;
        b=H6ntvJP/3aocHNqG3runuMyDCryuxH9SbGVK34vO/fYils/+7JyHCSQZJu5UYrZw26
         TA1+9nSYGVtfP/28y65rUQqvWK8C9oGkAlIEeMb4rtzicuDOVwJtUNk9K99Mi5N3MW2s
         EHgLzbc8nH0Vtkdy9/3kObS0YDkWJiin0rXoji4yxf9OryFOotaEUUcqt+Al3Wg4t5jn
         seAfKJEJeJTR6MEo859EZk9ibRVC4FjCQAW2wBmCvJgL7tdvnZBQ/cTPzN6AF/QnQUUR
         88A/e902eHvS1vjT3UO6UutmhNCtLsHpAVWwd9v8pX3maYgzHyGDifqr5ClKd5ITbEpA
         WwhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371658; x=1797976458;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JSZJwTre9zhvr+H3v3DfAH1jc3Bte1uHm+4l5qZyB5s=;
        b=NJLT9qHsCYdt91P2K0SH15TGhfBJu8NEu2Oxx30uNFd1t8+HxbA5BnF6/P+g0OBzlP
         XFGb0sXP62FvBTO8KvjE1+K16QsIVjfuoS9WRdzmLPHrkGs3oTghblO2hgefHEvunca2
         nX1eZAMqt2yOHPlemFquvz1WiA2mt/tK18RHf6NmwSgNsW6UDfY0SnQUMGjBHtu+1a3B
         ETie/gI+1Raund6khJ53FRVw6YP6PcnMVKK4UNsaRqaPEhd+z6LyFPbdS/AcKSPNB/MM
         G84DwSvlZV1S+Z+p9BvkJ0ZwUAprGG6AvrV3ZuwMxrP2WNiQt0h+m/B7f6iWuN60v64Q
         V77w==
X-Forwarded-Encrypted: i=1; AL+hErH2ygnJ1QHaC6sTlCFdDBQQIrZlU7QxAFdLvLBgloPbncPyzm3QZce3odTxR/DCyRPEusVPT+iWiCqahB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQHgUJnATSrE14RIKWefCHzjGadzh0/L8zRhlBrPUCcWk6Q97/
	Pzc6XQLvOi0x2120P6n7lkePrnCaiVEdhRGfnl6gw0twi/dB+fxJta3Yjrm2YOlWEpi/6bKa8oz
	noK7RhbPLqS1v2A==
X-Received: from ioty15.prod.google.com ([2002:a05:6602:172f:b0:9c7:7dbd:f35a])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:616:b0:71f:b7e2:526c with SMTP id 006d021491bc7-71ff347801dmr84612eaf.35.1797371658184;
 Tue, 15 Dec 2026 13:54:18 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:54 +0000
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
Message-ID: <20261215215406.985352-9-dmatlack@google.com>
Subject: [PATCH v3 08/20] PCI: Save PCI-X state in the saved config store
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

Save and restore the PCI-X Command register through the per-device saved
config store instead of a private pci_cap_saved_state buffer.

Reserve the register by its configuration space offset during device
setup, in pci_reserve_pcix_state(), so that the save and restore paths
no longer have to locate a buffer.

Make pci_save_pcix_state() void, so pci_save_state() no longer fails with
-ENOMEM when the PCI-X save buffer is missing. A failure to allocate the
store is reported once during device setup instead.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c | 44 +++++++++++++++++---------------------------
 1 file changed, 17 insertions(+), 27 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 1b4028de81c1..c8884ce2d2f6 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1945,40 +1945,37 @@ static void pcie_update_saved_devctl(struct pci_dev *dev, u16 clear, u16 set)
 	pci_saved_config_set_word(dev, pos, (devctl & ~clear) | set);
 }
 
-static int pci_save_pcix_state(struct pci_dev *dev)
+static void pci_save_pcix_state(struct pci_dev *dev)
 {
 	int pos;
-	struct pci_cap_saved_state *save_state;
 
 	pos = pci_find_capability(dev, PCI_CAP_ID_PCIX);
 	if (!pos)
-		return 0;
+		return;
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_PCIX);
-	if (!save_state) {
-		pci_err(dev, "buffer not found in %s\n", __func__);
-		return -ENOMEM;
-	}
+	pci_saved_config_save_word(dev, pos + PCI_X_CMD);
+}
 
-	pci_read_config_word(dev, pos + PCI_X_CMD,
-			     (u16 *)save_state->cap.data);
+static void pci_reserve_pcix_state(struct pci_dev *dev)
+{
+	int pos;
 
-	return 0;
+	pos = pci_find_capability(dev, PCI_CAP_ID_PCIX);
+	if (!pos)
+		return;
+
+	pci_saved_config_reserve(dev, pos + PCI_X_CMD, sizeof(u16));
 }
 
 static void pci_restore_pcix_state(struct pci_dev *dev)
 {
-	int i = 0, pos;
-	struct pci_cap_saved_state *save_state;
-	u16 *cap;
+	int pos;
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_PCIX);
 	pos = pci_find_capability(dev, PCI_CAP_ID_PCIX);
-	if (!save_state || !pos)
+	if (!pos)
 		return;
-	cap = (u16 *)&save_state->cap.data[0];
 
-	pci_write_config_word(dev, pos + PCI_X_CMD, cap[i++]);
+	pci_saved_config_restore_word(dev, pos + PCI_X_CMD);
 }
 
 /**
@@ -1998,11 +1995,7 @@ int pci_save_state(struct pci_dev *dev)
 	dev->state_saved = true;
 
 	pci_save_pcie_state(dev);
-
-	i = pci_save_pcix_state(dev);
-	if (i != 0)
-		return i;
-
+	pci_save_pcix_state(dev);
 	pci_save_dpc_state(dev);
 	pci_save_aer_state(dev);
 	pci_save_ptm_state(dev);
@@ -3789,10 +3782,7 @@ void pci_allocate_cap_save_buffers(struct pci_dev *dev)
 	int error;
 
 	pci_reserve_pcie_state(dev);
-
-	error = pci_add_cap_save_buffer(dev, PCI_CAP_ID_PCIX, sizeof(u16));
-	if (error)
-		pci_err(dev, "unable to preallocate PCI-X save buffer\n");
+	pci_reserve_pcix_state(dev);
 
 	error = pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_LTR,
 					    2 * sizeof(u16));
-- 
2.98.0.rc1.299.g237ac43ce3-goog

