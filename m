Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914747;
	b=Hp4iXx5RJ6V/3QMAwFk6hn0PKSW5EeF0cE60Kihjm0htOQwyP0bcZiAWpOl4sTjZBwql
	 suLiX5cFimURVrKTzFh8irtmViYfMuKTxhQff+R7BVU14aFohUx2zPpEt+mPMlh7ouyS1
	 XFVjMc254MV6gQ0zsl9dKPGW2ux/MGQnjq2IM+bbeS16ZZEjJbSbtHeKY2Y371v9u3ypt
	 rWPoG6s5Qs281DfaegRF9xzrQgx1ZpBxB5UET+IG92DrtemCgvi9a4Dum4LUIz7V4ueRr
	 HW5k8GmHAdbieXfDaysmMCMoSvs2SQ5tzd1Qd7uLKxerJjB4weDBlqhWgclO/eGmuuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Kjiv5Tsne4K5HouEGWLBjkw20ErRpC3aNG2IMgBPY9g=;
	b=Cwpxr4xKdwW/Fn7aVgw25UEjor7pOVj/tKuV6LZ8Gn0Fh10ojZQSWVU11Fd0qz7Lvx2V
	 0bKyc22Z5/9XPab2fnypcIH/Dsbnz6frdSUQKAIbhKlZl9yxpN+Q/yOx8+L6066FCTtCq
	 vUd5XpndMzGW6LG/aQFNxjFeffNKBw7AN2mzThUkahXNE7qFpWiFnR26q6K/+7Ls2jdp8
	 BCGfnQm/FsYooyUXDSiIBe4iMoPUt7CVM35+7/fTCx0j4AktQYq/ZQzzZmu7W/bBcSVXQ
	 F/OZ1wyihYQa1IjgwqnuPqallaBA9SlidLlTlFXKr4/LSW3Ghi3elNZmgk+HSLPR5+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HWbpNg1k;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE319606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE319606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HWbpNg1k
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f4d184de76so4203095ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797914746; x=1798519546; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kjiv5Tsne4K5HouEGWLBjkw20ErRpC3aNG2IMgBPY9g=;
        b=HWbpNg1kQjShXYDY74VBgUUvNMfQ3Icm5B2gFHmrvMLSd0ounxarsZQwZCM6xzeI3I
         mqBLD13oc39Li2LCY9e9Kb2b/zjvT70mx1nxxCNYUsDqphlUJ+I+RmL4Ec9j4+uLMdMy
         53fjXwnS3d4HrhRpTaX94536xlZ8345W5c0JctjEFuiOjLjPAtcARkjyEdZdLYpaX9kB
         74lsKpjGiaPvfR1ZHm5YFw35+UoEwsf1ROSp5fE7uLZnOEvsw0RnOqxWnGIYKG9OX037
         DXsgOifQgnhgeokAErNuAd4WUq5Wt0MCk0tZLyF6USrMLqCehnGoxN0sPQCrt95inBvg
         M5Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914746; x=1798519546;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kjiv5Tsne4K5HouEGWLBjkw20ErRpC3aNG2IMgBPY9g=;
        b=UQEgJFBvARtNAIvr/p5qayreNqG+XckWQbN/JXnDsAoDZQuuJsKQmpIvc5A8kD6SdE
         mYZGxMnmY3n/QUTWqYEUBbQ1wigwWjTndqJiK8AAKy4LUF22y/iPbSMJhp/h2PYMmB0p
         YvmhlB73JeseBmt9cz/Nj+kst4x+bbsXFIvPb9F7LBlkbw3PDd7a+GPCU4hxY2g7QMo9
         Ia+TX0IG9fKN8sBS8f562R5JaVTINb6MYkpbMwHz0G0QNFzkKXZpB/F/GH+ObUvhYe8w
         2q1Z8Og5eEqYP0DFv692JBi5oRqw0DdeXaOaFXZQuLVozxbmPqEjbAn5gMOvdobjm2+l
         oRyw==
X-Forwarded-Encrypted: i=1; AL+hErHAMORFwfeAv+pxa90XoSUFnF8QxxfRymXQ6T43BEyfhc/JeGAwQgxWDFCa7Se1dEmItWWBmLsFEFd8AbU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQZJ/3TrWYqnvwCGZ5aBkG7VaxwElm+0TiaWk6GlH11/8Eu3Qh
	GHA0YkeDg7cJEUOSePojZASFey06SCfx91YXtperrJzeZ308K6zAXVMyHzLVbf+OkaTfIFvasK+
	sWaeGzSx9b4jGchnHwuxp9nZReBklmOl9fQ==
X-Received: from pgaa6-n1.prod.google.com ([2002:a05:6a02:6486:10b0:ce1:7176:7623])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:8201:b0:426:78c4:ca61 with SMTP id adf61e73a8af0-430de2ef0e0mr919392637.83.1797914745875;
 Mon, 21 Dec 2026 20:45:45 -0800 (PST)
Date: Tue, 22 Dec 2026 04:45:42 +0000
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
Message-ID: <c752ab402ae59a0e5c6016a0d2981a1b726baad0.1797914709.git.rathodpriyank@google.com>
Subject: [PATCH 1/6] PCI: Stop extended capability scan on error response
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When a PCIe device is inaccessible and returns 0xffffffff with
PCIBIOS_SUCCESSFUL, PCI_FIND_NEXT_EXT_CAP() extracts next-offset 0xffc
and re-reads it for all 480 iterations of __ttl. If each read stalls
until Completion Timeout, this causes soft lockups and RCU stalls
(holding pci_lock with interrupts disabled per access when
!CONFIG_PCI_LOCKLESS_CONFIG).

Break out of PCI_FIND_NEXT_EXT_CAP() on PCI_POSSIBLE_ERROR(__header),
matching PCI_FIND_NEXT_CAP() and pci_cfg_space_size_ext().

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 063fd30c93f4..9336730dee91 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -215,7 +215,7 @@ int pcie_capability_user_read_dword(struct pci_dev *dev, int pos, u32 *val);
 		if (__ret != PCIBIOS_SUCCESSFUL)			\
 			break;						\
 									\
-		if (__header == 0)					\
+		if (__header == 0 || PCI_POSSIBLE_ERROR(__header))	\
 			break;						\
 									\
 		if (PCI_EXT_CAP_ID(__header) == (cap) && __pos != start) {\
-- 
2.98.0.rc2.307.g244b56dba8-goog

