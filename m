Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371654;
	b=f+IPd1c0RxQUkV5JI8u1jHG9ISM7kzgr0fcnTJFZ04kZ1r9vO8J8yPIMCYOaE3o5fYDI
	 j3U+rLOTAF0d6aihgNyGUAs/4zM38B/1BTyKaw234ks47ZDR144lHrQM68K+anGzzmJbB
	 lNmK8UU8wyF0N0PAro5fjfOBj555CpnC7r/kFJL2/YaTLAN/jUAZ3NZZ7liEvIqlAswuu
	 d9P7qEZl0XZBQlXo24A9MD8uhk98J3W0kn+Pnokj+IXMGJYBBhksIrSFhSopJP5PaCGHI
	 Sl8XN+dQqek83UReBNhuQPw8r584PP5Jtj45j+xVUr7iJVD4SmgLSLoGcnbF1BjGFRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3YBgAP+ZRAu+6ihCPkk9KpDiY5NgcqvUZlpXHYuwyj8=;
	b=Mg7jE3ume4BzMSFEsvMEy/lZZTE5Re58b6iKYq9pTPYxgoZ+cGuCT/MKbqbIH2zBGJSa
	 U5OdRmwZejke5LPfwQfy1RFSpMgtdgLpXwfo3FPPpnNO5JQ1e8BJqTh/V134VNDXu3eWd
	 xr8UNd0olUiweZ1VN/CAOA//6rIOg7bqkPWJkM56fmcKHvXKOdczoQFooXZmLLvIGcIpa
	 9mrtQeBTlhudPgdIL2ofl5ES6jEVwoiyQA9ZAUq0xMH7LbihrfChNbQADura+7/v74dSG
	 3Qrl1Y2lj33Nr70UH6LlNGGW3gSoOgdYLqPubL2IJp7N9kUectUv5V4Jk9fnBqkQS8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ogqubgtY;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0928606A698
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0928606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ogqubgtY
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4a72bcd6599so1090065fac.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371653; x=1797976453; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3YBgAP+ZRAu+6ihCPkk9KpDiY5NgcqvUZlpXHYuwyj8=;
        b=ogqubgtYadb4lkWA1enm7PNfV84gYXcpMYnFYTofTd4LekaW/pruFTDjG84A4UPk0X
         Bo3iUCWisKLGu6NrcW4DAupHgi6VvQ2nSqyoKdRiLnyLlDekDQucoVxaD/61q0/JOJQb
         MYLrMjyqv87RGIT6LFQkePa2lUUlc15GUhk3DZl0Hrwtccqx6T4/d1UiiDUa7T/yAuWF
         zJIYKw0iUMJT0ye9SfCBR3ovuF6unNMUU8fWeUv1csLMFCX+aJYIQb9A3l9swBSfHmBr
         1fdx7nBY6KlxMBS7SPadVkQmIguEBTwVltZNqMoI8nm3/nfFmzJ4J2+qaIvsuXR2PJby
         bV9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371653; x=1797976453;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3YBgAP+ZRAu+6ihCPkk9KpDiY5NgcqvUZlpXHYuwyj8=;
        b=o+gKOrSw+Rk39/j1wy5c2BylFmYKJEK1YM5TYeaIB1GHo46VfJD5N5AG7kjqlJyTxm
         UU0Ov8ioXJzTBrzcBUdPQulrwUZWjukG/tKmVuygLoShP0pYB78z2alu5pehXSM67tAv
         MQ0OSD5PRC49wyKVOUEsJoisu9+iz9XqvlZTl3mZ5lzSI5dklkOZrtYgrCdC4qro1QRN
         01LBHlD6iRFqYhvBjxz+a5XtRxGS5FAIv+ev1oWUu0jQF4PiGWUWsTTL9hX2FJkDMPoC
         siVhUOa8NKSXFpWJ+s5W9qyqGXzT7vpF3/3Xav9vIWyAbo3DUxixg4bmi5qVr/Hr5poH
         oBKA==
X-Forwarded-Encrypted: i=1; AL+hErEcmRVyVR1Ti2UcE4PY/rhY3h/GQw88rfK5GI4FTwspsOg1xbrr4kkk0gwRcGoxDpJvybvBahd2tFIM8e4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/rFsmECWeC62mN2dplWwyIMDxs8eFdzMWwDMyolRTXQh96qqQ
	bA4pGLaFOopsNDJqoOh2uOp8YBEdufCyYRB36csN3MqSkHVCB3WlDnB+DL+rliOsjpD81MdjLO1
	lP7oCWxldQPgDJg==
X-Received: from ilax3.prod.google.com ([2002:a92:d303:0:b0:552:f0ad:7d64])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:81c9:b0:71a:fb4b:a99b with SMTP id 006d021491bc7-71ff0434898mr86984eaf.45.1797371652564;
 Tue, 15 Dec 2026 13:54:12 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:49 +0000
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
Message-ID: <20261215215406.985352-4-dmatlack@google.com>
Subject: [PATCH v3 03/20] drm/amd/pm: Use pci_saved_config_get_dword() to
 restore config space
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

Read the configuration space header saved by the PCI core with
pci_saved_config_get_dword() in smu_v13_0_6_restore_pci_config(),
instead of reading pci_dev.saved_config_space[] directly.

The PCI core is changing how it stores a device's saved configuration
space, and saved_config_space[] is going away.

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c
index 95e288327e45..db133cbde761 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c
@@ -2947,13 +2947,13 @@ static ssize_t smu_v13_0_6_get_gpu_metrics(struct smu_context *smu, void **table
 
 static void smu_v13_0_6_restore_pci_config(struct smu_context *smu)
 {
-	struct amdgpu_device *adev = smu->adev;
+	struct pci_dev *pdev = smu->adev->pdev;
 	int i;
 
 	for (i = 0; i < 16; i++)
-		pci_write_config_dword(adev->pdev, i * 4,
-				       adev->pdev->saved_config_space[i]);
-	pci_restore_msi_state(adev->pdev);
+		pci_write_config_dword(pdev, i * 4,
+				       pci_saved_config_get_dword(pdev, i * 4));
+	pci_restore_msi_state(pdev);
 }
 
 static int smu_v13_0_6_mode2_reset(struct smu_context *smu)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

