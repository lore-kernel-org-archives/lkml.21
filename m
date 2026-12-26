Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273150;
	b=Pd79TSsfTQJNuu0k50QNDvVkFTLmETpFSp10rVmH1D6pB78kgCeLryaH+n0FYvtzoIBK
	 8pGHMyg9dN/2qlb9DIOI+AxRKARRc1xeWbz1fxcRc5hHKRz8buuBnwnKjs0BMroS+keKm
	 c3cgqfBY42JtDyQIjTNm8yObFbC8Visyww0lNGiil1roWpUCM/KWe5slu0j5nc/VpAQIc
	 z5oE05vYGTPc4QAAe/1iemIavtzWOGB/UwoD5ZPolofeMm/oRje11CA9dY1zcpAfy7xgL
	 bArL/bK+jueEpF9BUrslNfMjcTt7mYwx2KOe/QRoNTHyLzlXdI9NTYh6o/PROJt1GLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n+CWa1Re/Jmj2uL9JihSav7ZATevi9f/OWBFn/lG6UY=;
	b=eoyiBypqPy5KCBx+6Ymmuxo3mbelPMPRCsIzSUCgd7C6u2CMjVRCM88gxDwZZ6Ht0nEG
	 afKUDiSoSprmOF7R5zqTZJEQWY4dqLqAJFlbl9KRI77WJoOuu2is66eGZ03A+UF9ih9Y6
	 7RMQcaw50gftQr5RGmHZiWr97FVLVao57FrsyJwoqvpspw+QiXAwKmvtRURAHkBx2/2nL
	 Jo4Y04KQZTwdd3H75PoF2GML3G4337tY6Qb+snRMmrNkcO2Fa8IisVESllns4pCL1Vc1h
	 6HeGzffUyzqYbgBXCk2V8GkPB0F6GB/3MC9cN5pueY4RFqT57WvezeU+YLu0MOObT0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HatpsLFq;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F8E606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HatpsLFq
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce3f051738eso2349415a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798273150; x=1798877950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n+CWa1Re/Jmj2uL9JihSav7ZATevi9f/OWBFn/lG6UY=;
        b=HatpsLFqlG0fJEUe8SLbH+in+e7xEH7Ge4oA5rB5IwOHW/XvVqcyJZ3yOuxU+fGJUQ
         OQCT3dDg+3uCmTskIoCb2oLp96jFu6oE72e26A7cknn29kACHaxEXR5eGAq2f1nJCqTX
         6JjJufuGh+jzjyMnOTSs6T6B7RWm7mN0HCNyTfJrVxn+FytQMZ7r6tMARQJ5fog7xUSH
         tGKs/sekkKAxL2bgrOZU+fpGDbZ0RSF8TyEYqVG/jMIQoFVdSYW4tDDt/ftklYoO84j2
         jlbv2D/paoZhjQPmEfCDVbDcbXS1RobIrmdQZPKJv4oQRpEQHOJvUH1YS+4RNpqKyXhX
         54DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273150; x=1798877950;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n+CWa1Re/Jmj2uL9JihSav7ZATevi9f/OWBFn/lG6UY=;
        b=lhCJzLFAtfmuDKZnIPMIaRaVi79Jr2DoNXTg1Aq2/bXHCVPiC+AXi1GYGJTD48JrPF
         P5AyzIK4A+ihFV9ubLRobRONKkLwtRIIY5hcxletxreKbZEDJyrE0F9KYQXVEvX64jpF
         PsdD0yzB0bPuqCwDVYZaN1QvgRIJS8b0iAJ6Je5vZGOulsmaNJVpKa+rY1CtNvgCtHBQ
         kDDZXTTuI34ujiayDPjdcnuQOAAaryz+9qWTWe391yyRZ9LYSSKEyt4o6Qfv+0l31N47
         RwUrU8KExm/UVetIAn0LX6G4u2qunotVaI4U8OLVoW1ovgeX1X5Qoib4Q5udXrXr4ZQk
         4Zzw==
X-Forwarded-Encrypted: i=1; AL+hErFjedZFjR4851wCY6n0/DpqmMGnTme3DG1CKoIhvwCV7KjzyG0YAPiFR+Dxw3d5gtXGOnvuZYfQbAeLbCI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpZ5SQ9a5gSXPAoeI3yvvBn8m9mHPWZQySRsTYUIchrRSSNVZu
	7SZXjpP4lhCLFa3kLDU2EQQ8rtKpZTM5rUIQyEJLG+h2tExOyIohtr8p
X-Gm-Gg: AZFdTZf6Z7qkcs0kFn1OtKPjAOAYST5wFiPcG18W/eRxyvcW848JKLdfgIkAxyB46DC
	6iFoRLAoAKLi2aSVwBo3TzK06n+Kt6DiCvtGOUOHNiseDJgmzsmhwm5C5FroqlN1SK+rpqjWfg1
	3Vz9j+0HQqwdN117qwLWRtxgymwBCnk2LqJeNs9jbspP9BFIgYYuHXCP1P5swYdRWyL0M7jzb7k
	qGtNOBqTOX50Uj3RVupVp0A7oLDNzvtn3tUbXzn7fENr8kXnQWMVI8UWKKRRTQTfgczRHd7OQMM
	61VVRsFTmY1t8aJm0OBFfwEA6KVdhmcKTsPa/to2qADIDZm770oLpi5+SyoJJqVia20aGIzSLuo
	nfBYv+T5NsriSJUNLkjPcdvHHljX43vv3q3CRr7UXBdCrNogpZsgRNiwS2LNZVtk5d4rQeEChjo
	T0+R747tDk2nURpTCFrXn6Dpq2E3ED1Q/J4Gcy6Ag4bxB2IFiZMRxVM3MVWj+z4ukhA19PJfgYL
	3Bx7kzj/XxEt7iTUIIdIY0dX9BTiuxifI+eVeipZ/1vZUKparlpT/MIA//vdSm/ZLyPoPAqseUW
	xv1Ul7KRbru2Jgbay9R6DMWyW/5UsngJy6F8n5pNPNmHMw==
X-Received: by 2002:a05:6a20:734f:b0:40a:5bd0:458e with SMTP id adf61e73a8af0-430dabf12dfmr13218500637.2.1798273149803;
        Sat, 26 Dec 2026 00:19:09 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535a5sm16041386a12.18.2026.12.26.00.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:09 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] nvmet: pci-epf: fix buffer overflow in subsysnqn_store()
Date: Sat, 26 Dec 2026 15:19:02 +0700
Message-Id: <20261226081903.125079-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

nvmet_pci_epf_subsysnqn_store() passes the user-controlled configfs
write length len to strscpy() as the destination size instead of
sizeof(nvme_epf->subsysnqn) (NVMF_NQN_SIZE, 256 bytes). A write larger
than NVMF_NQN_SIZE overflows nvme_epf->subsysnqn, and a write without a
trailing newline truncates the last character.

Reproduced under QEMU with KASAN by writing 2048 bytes to the configfs
subsysnqn attribute, triggering a slab-out-of-bounds write past the
kmalloc-1k allocation from nvmet_pci_epf_probe().

Strip an optional trailing newline, reject empty or oversized strings,
and bound strscpy() to the validated length. Verified under QEMU with
KASAN that the same 2048-byte write now returns -EINVAL with no splat.

Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/nvme/target/pci-epf.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 8bc660937a92..fd5343caabd4 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -2531,15 +2531,19 @@ static ssize_t nvmet_pci_epf_subsysnqn_store(struct config_item *item,
 {
 	struct config_group *group = to_config_group(item);
 	struct nvmet_pci_epf *nvme_epf = to_nvme_epf(group);
+	size_t n = len;
 
 	/* Do not allow setting this when the function is already started. */
 	if (nvme_epf->ctrl.tctrl)
 		return -EBUSY;
 
-	if (!len)
+	if (n && page[n - 1] == '\n')
+		n--;
+
+	if (!n || n >= sizeof(nvme_epf->subsysnqn))
 		return -EINVAL;
 
-	strscpy(nvme_epf->subsysnqn, page, len);
+	strscpy(nvme_epf->subsysnqn, page, n + 1);
 
 	return len;
 }
-- 
2.25.1

