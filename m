Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371652;
	b=AfDlx5iHGcsoHkSstG8TiAcjFCjQ0AeQ/jVH/BCT6m957KNsakqBf2h9WVXLi9bG5pim
	 noddfP1dGeMpTPTHS+LSMqmOA4gGK/d+5KqK/GtSc45jsRGmo0UKVf42aoSD/wsEhvfIN
	 gRfCyObYLRoV06PxgaGO37ap3s0Qfljv+iw9hvetq3hOPhM9hG74VrdNlM4MCLyCyFtfT
	 yd6zSJu9VAPlRhZxQQqOm8NQvbo0Ey87vAo5X/B649v96HKYOI5ahcpPhJMV/0k6hiMJm
	 5HNb8cJWbBlRydCwyZf9o2BGFm05Y3SxjJSqM6HP9XWeVOlsD2QIddrWi2I1wG8A6xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
	b=359pCVQAdy2fdfUw4uV9bLW7BVJobH0M1pCvbjQz9l4T1/h0WEdv8O/IHyXuKA3pev1G
	 MC8+GinCoKRandW7Bigg1m8ID9yghbGxPfkqbfnSt7A3ljxAOZPXYuix5Fy9UwOoKHaOi
	 x4fgdu+mIDajq/UlCdluUuKvZzPNIfTDMOfWETAfz9Ij0auoXlcsFhup8C3HvjQprW9AZ
	 2q8igh50R1DMvMSykdR2YDoUhjvoBmTDEGKkNaRMcQHzbU9ket37KYni/7kCjumo6Lwpv
	 XTjPNRtB2LbQ37lznHX6BUbnTsgSgmmA1+k3J2Rl3CHZjaQ0jkjSLFUFL8CEQ5jBl8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UIKS+5ze;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB2E606A331
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB2E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UIKS+5ze
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71dfd94c032so903854eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371650; x=1797976450; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
        b=UIKS+5zed2CMqhKxdKAP+LZBM8LnrWjzgms3e1JtY4jkojSAFzfQpxLUetrQXN6A6S
         nii3/qu33rR9cEakCN41X+khPCijVXgw1N/rUt7QZynqblneuP+p9Xudj+/tZOKNWQQ5
         ll0WrbPRzBk2TQKPtQftfsywklc084EWmAZHlvmZSf9o8IMq0ZwfzIa8yf2FHwk3xRsA
         TR/gFtgWC6srg6LIVQ6hl9JFdUtBspwOprlraMncBITKNJNJu6DWCW22PRoVhJ/abFUq
         cSgcCMAeVJhKloVYg7PvH3WmbkhKTpQOD/qdEiiVvTGmV635JK5pdmbgz4XKm6wDUYia
         H47w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371650; x=1797976450;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
        b=Y8HtSEx9dr9DxzLuFGsRPnKFaNAUeoYOWkRp7IIvSGAhXRQ7lGWfBebj3BJewfSR6H
         4vDfI7DxJFnWcVcgUHwHD5ZmUms2sB2HQmKwKO/f1HfySuFCmQvANWMcJgyeVa9QSSBv
         c3d/yTanUL3TgTUD/Ak4lU2OevfvkId/TLKly/SOg6T5z7LYNWffGbrffv/tiek16xYX
         8pN2r9sd9a7QMNjksR7Da4OlMFl+PQUFApkWovmARh54Cm27MeBkfERG4OT8o6KMY7p8
         kywvqH2YBO1hs2U2DalsWhdv2JN/PF3f4HVwQY9h/+j/4vLOF0xwLO14Uo8rRD+fSzIN
         g9qg==
X-Forwarded-Encrypted: i=1; AL+hErHmnzgH9424gg/aBXHf1SusdJxbTPNmwpaHaQKeMpfF9UsEzbSjutE78DJdPVdmqU7yl5B1B6cU0nVNIvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ0vhdqhbE1buNkCyI5FdJ7oj/6+S/Dp53Xhzf8tLtqj1DdFV+
	fUV/i2TXeZO5xNF3CYZZCLhzmPfwVfRYP6Fx9SY40mHvpt1DdaLLKPGXd+w1s4NwK/gd7HAQ3ZV
	LfpSKqZDJtmKW+Q==
X-Received: from ilei19-n2.prod.google.com ([2002:a05:6e02:61d3:20b0:54f:e2c8:e431])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c753:b0:71a:fb34:af74 with SMTP id 006d021491bc7-71ff1f25680mr75221eaf.27.1797371650438;
 Tue, 15 Dec 2026 13:54:10 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:47 +0000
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
Message-ID: <20261215215406.985352-2-dmatlack@google.com>
Subject: [PATCH v3 01/20] scsi: stex: Don't use pci_dev.saved_config_space as
 a scratch buffer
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

Save the configuration space header in a local buffer around the
secondary bus reset in stex_hard_reset(), instead of in
pci_dev.saved_config_space.

saved_config_space holds the header that the PCI core saved with
pci_save_state() and restores with pci_restore_state().
stex_hard_reset() only needs somewhere to keep the header while the bus
is reset, but borrowing saved_config_space overwrites the PCI core's
saved copy and ties the driver to a field that the PCI core is about to
replace.

The device sees the same configuration accesses as before.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/scsi/stex.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/stex.c b/drivers/scsi/stex.c
index d4899816f7dc..7f14eeab6d18 100644
--- a/drivers/scsi/stex.c
+++ b/drivers/scsi/stex.c
@@ -1306,14 +1306,14 @@ static int stex_abort(struct scsi_cmnd *cmd)
 
 static void stex_hard_reset(struct st_hba *hba)
 {
+	u32 config[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
 	struct pci_bus *bus;
 	int i;
 	u16 pci_cmd;
 	u8 pci_bctl;
 
-	for (i = 0; i < 16; i++)
-		pci_read_config_dword(hba->pdev, i * 4,
-			&hba->pdev->saved_config_space[i]);
+	for (i = 0; i < ARRAY_SIZE(config); i++)
+		pci_read_config_dword(hba->pdev, i * 4, &config[i]);
 
 	/* Reset secondary bus. Our controller(MU/ATU) is the only device on
 	   secondary bus. Consult Intel 80331/3 developer's manual for detail */
@@ -1338,9 +1338,8 @@ static void stex_hard_reset(struct st_hba *hba)
 	}
 
 	ssleep(5);
-	for (i = 0; i < 16; i++)
-		pci_write_config_dword(hba->pdev, i * 4,
-			hba->pdev->saved_config_space[i]);
+	for (i = 0; i < ARRAY_SIZE(config); i++)
+		pci_write_config_dword(hba->pdev, i * 4, config[i]);
 }
 
 static int stex_yos_reset(struct st_hba *hba)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

