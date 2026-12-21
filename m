Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822498;
	b=B8bJ10hsBxWucTDX4TXrgMqwQBX1Xs/BzdwhI2wVI7cxKFHc/pmhYcS4LoyUARIahLhR
	 XNKRKxcupASM14SXnrVTRcYEbYBHTr5H9CY5FeuHXf5l4YO9Dc0dvfUcMYHYw1M7LjMw0
	 7+N4rhgqtZLWTKFuw9b9urmdmZbZOvpU9Qb/7EFVDs3UKOccGjPk32qvseoOp9ja3kCH7
	 rjrzXmFKVokKFCMalKK/MwHQxkLBFPoKsGB8X+8kbd4m7prcjSDASB8FA+cZ2M7rMqNTi
	 D8zqyAwYtOSfUu4IkuKSgwjehNOeaxrBFru4KtwIkJQO+OKE4xMYW5Yv7LmaoK7Kf8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+8p3DaE3Daf/16qIUmGpZz82ctW+FYfxEKI/XLfHXX4=;
	b=vSUgMCN00GBV3AXjLgvcHT7hx6kVMZ+bkp1t0k/3kzNToifESPzis49uS0M3ibMCvEbt
	 asP7CtPycwrQpLt1ymUQ0H1N7HBJ5kYYIjc65AM4S5+7QO3QIfmKlPGR580ucMR7lpV/W
	 xy93KJ+eovSRxKxrpDGTT4FJxCvzTkmJ4RI+OOofz3s4nWkzzRSRACT4Mq+P8GZnSance
	 Uybjk12WNwQ7xKmuStW465uLqKROmc6g8YVpvXxDllHYJYd0gUxV+nzpDsMoKA8U8GQSc
	 DyNYs3g00PNaJsLg9Q0zL/jS3HvLTGvq6Iuxt5c4+3ntja81rkNhR0rAgrMrDmIv2jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSyjr0d+;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98AA606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C98AA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSyjr0d+
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b903d98bf6so3068287b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822497; x=1798427297; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+8p3DaE3Daf/16qIUmGpZz82ctW+FYfxEKI/XLfHXX4=;
        b=aSyjr0d+9G0aYcooaxgLcl8deEKpm44jK9YNI0OM19E4l98AXp1pHkxvN0WneQXyi7
         Tq/209iZfPlFVnOBmFjVofrV0LvuY1M3la/Fdbtb2fXZ2YkdWLpxG+XSR5LMeGNfjuHA
         /mbl6EJd9r3gEO5dc7Ihiv6pa+gXa2k4PvPwzG9kZxGOjYiGptzOYTiVxyHVpeJHtta7
         6RLoc+HqOHisdTM7d+2xiGrfKjRrRA7RJVUFDDxfQcMuuqeBrePB3OV/S0vqAvRRrfTT
         lOG31JRebs+3JkH5A0cX1kx6jX+5p3fSZqcfbcy2XcJEwUS74ekqQQU1dwXommkjhObs
         0ZWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822497; x=1798427297;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8p3DaE3Daf/16qIUmGpZz82ctW+FYfxEKI/XLfHXX4=;
        b=FV//15W5DoHfBgu//DQQgh48SmM9RS/IM7I9Z6fCZ1A1qeZg9Apv+ysoTQra2oom1v
         CcGNaR7HiBGSPw1HLOwHs5Z8VoKpfoZy3Li6zlPTSF2OkcciX3uHrF2/Ve+nrJhlw/iG
         J9C6+GPNggEgLx5pa5mv15Y0x8Br3km5jt1lpSxfI1sMiykfir+kV3jb0eCyv8jakB0m
         f5XhhRarCgorlThUSNcGDy4gq2BqIIyUf2aHeEvvIIW5x1w18jaK1HA00+ZKS9XGKY7D
         TAlEOGVXphwyHNAqRr9fSmg+jRXwT/SON/cVgp9r559InsvvW8b7qvtzy0s9q0YRTHAp
         EmWA==
X-Forwarded-Encrypted: i=1; AL+hErHIN+3+Dm3PFnLWaUCP18f7PwaT+Qz4szqT14qa6AaO4dkdF1dOjYfBm/Ejx/mTGo73/QIT+IWpci1FIvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3VJlsgFAgOIR0+VpX54dpsqU+D+61C4KPtKAM5vyqN3YQxVom
	nuV2Hy/e9fNqK93lOs4ChubG8L/eXYqaavb4ipFLrjUSxE25C4GB5NFa
X-Gm-Gg: AZFdTZcx8dFSMgWrByH7RhZl5zCJD8d7bgXUr9JgoJTU4NTUOZDd+7xwIKQZzku2tCK
	4CeMtg+l09u/XqSZO/iMawKzNQuD5V1lV+Q3lCe/yTxcVh9YaNU4pTo2wwM4UeHn/w3lTBmsj0x
	t0dVCdLJD0EdBe07IL+CU7J+V05G1dWbAQLDv3AnaCzV5AHKQ1UeBK30qaMajjcBLsdrLaVpifm
	ECBvPEFzQ05OuuOs1+D9W1227sRsDXqOJZzK9h1Fv5trAnBbNovwiTyK8g7+g8LDadEqV+YIE6x
	/FlXivqOKzTLvpdjo1B6e6F2u+Az80LbQOPxfxPrR3UQ+nwA4IhrN/YUSSPJLiiuXrGQ0m1VH7g
	4lu7/PJ9gTAk4bibjlBHIvwrphNZtLhYwFS9YSlKxeTyfLScuzZx3ChfvWCk963qQX7CsHwdliJ
	b66qCtSrhaM9p+EKFrBkLaKB0wwJjMU38ZN0npk9UzsmXbqAYjtyYrIGAS9EupyiqmP0DvNYqwG
	zcumpBy/5Ah6KBGqBvXa+MkXlhv/hMzrVs+vQvUTCycHOB5wqy84kqjyVhORljtCbrO4HDmISR4
	UYRiRhI0yw43YkNx/2eHJ0ToyGzPPpS+43UE+MxWtMrVcbHx6aAQIz18l0U0mSbEn5k06Zw+WQu
	Y7K9M6A==
X-Received: by 2002:a05:690c:8003:10b0:8b0:f1c0:60b1 with SMTP id 00721157ae682-8b8e33f2f5bmr10397997b3.60.1797822496948;
        Sun, 20 Dec 2026 19:08:16 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ed28cesm28085067b3.30.2026.12.20.19.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:15 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Brett Creeley <brett.creeley@amd.com>,
	Alex Williamson <alex@shazbot.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Yishai Hadas <yishaih@nvidia.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vfio/pds: Fix SG element array overflow on oversized device state
Date: Mon, 21 Dec 2026 03:08:15 +0000
Message-ID: <20261221030815.2623867-1-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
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

pds_vfio_dma_map_lm_file() stores sg_table.nents in lm_file->num_sge,
which is a u16, allocates the pds_lm_sg_elem array from that truncated
count, and then fills one element for every mapped entry. The size of
the save buffer comes from the STATE_SIZE completion written by the
device, and pds_vfio_get_save_file() rejects only zero.

A device that reports a state far above the driver's 64 KiB limit,
PDS_LM_DEVICE_STATE_LENGTH, can then make the driver write past the
array. That also needs the buffer to map to more than 65535 DMA
segments: the PF's DMA mapped directly (no IOMMU, or passthrough) and
host memory fragmented enough.

Reject a state size above sizeof(union pds_lm_dev_state) before anything
is allocated, as is already done for zero; a larger state could not be
restored by this driver anyway. Also make num_sge as wide as
sg_table.nents and size the array with array_size().

The driver's cmds.c, dirty.c, lm.c and vfio_dev.c, built unchanged
against a mock of pds_core on a KASAN kernel from vfio next, were run
before and after this change with free memory broken into single pages
by the test. Before, at a reported size of 512 MiB, KASAN reported a
write past the array; at 256 MiB + 4 KiB there was none, the buffer
staying below 65536 pieces. After, both sizes get -EIO and a 64 KiB
state is saved as before. Not run on PDS hardware or firmware.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: bb500dbe2ac6 ("vfio/pds: Add VFIO live migration support")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
I do not know what STATE_SIZE values real firmware returns. If any
firmware reports more than PDS_LM_DEVICE_STATE_LENGTH, STOP_COPY now
fails with -EIO where it went ahead before. Please check the limit
against the firmware.

The test code and the logs are available on request.

Base: vfio next f920bde87fe6 ("vfio/pci: pass FAULT_FLAG_WRITE to
vmf_insert_pfn_pmd/pud()").

 drivers/vfio/pci/pds/cmds.c | 3 ++-
 drivers/vfio/pci/pds/lm.c   | 4 ++--
 drivers/vfio/pci/pds/lm.h   | 2 +-
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/vfio/pci/pds/cmds.c b/drivers/vfio/pci/pds/cmds.c
index 36463ccc3..2074e93aa 100644
--- a/drivers/vfio/pci/pds/cmds.c
+++ b/drivers/vfio/pci/pds/cmds.c
@@ -4,6 +4,7 @@
 #include <linux/io.h>
 #include <linux/types.h>
 #include <linux/delay.h>
+#include <linux/overflow.h>
 
 #include <linux/pds/pds_common.h>
 #include <linux/pds/pds_core_if.h>
@@ -221,7 +222,7 @@ static int pds_vfio_dma_map_lm_file(struct device *dev,
 	lm_file->num_sge = lm_file->sg_table.nents;
 
 	/* alloc sgl */
-	sgl_size = lm_file->num_sge * sizeof(struct pds_lm_sg_elem);
+	sgl_size = array_size(lm_file->num_sge, sizeof(*sgl));
 	sgl = kzalloc(sgl_size, GFP_KERNEL);
 	if (!sgl) {
 		err = -ENOMEM;
diff --git a/drivers/vfio/pci/pds/lm.c b/drivers/vfio/pci/pds/lm.c
index 08487eab1..d0074c425 100644
--- a/drivers/vfio/pci/pds/lm.c
+++ b/drivers/vfio/pci/pds/lm.c
@@ -252,8 +252,8 @@ static int pds_vfio_get_save_file(struct pds_vfio_pci_device *pds_vfio)
 
 	dev_dbg(dev, "save status, size = %lld\n", size);
 
-	if (!size) {
-		dev_err(dev, "invalid state size\n");
+	if (!size || size > sizeof(union pds_lm_dev_state)) {
+		dev_err(dev, "invalid state size %llu\n", size);
 		return -EIO;
 	}
 
diff --git a/drivers/vfio/pci/pds/lm.h b/drivers/vfio/pci/pds/lm.h
index 9511b1afc..a64f905bf 100644
--- a/drivers/vfio/pci/pds/lm.h
+++ b/drivers/vfio/pci/pds/lm.h
@@ -23,7 +23,7 @@ struct pds_vfio_lm_file {
 	struct sg_table sg_table;	/* SG table for backing pages */
 	struct pds_lm_sg_elem *sgl;	/* DMA mapping */
 	dma_addr_t sgl_addr;
-	u16 num_sge;
+	u32 num_sge;		/* Same width as sg_table.nents */
 	struct scatterlist *last_offset_sg;	/* Iterator */
 	unsigned int sg_last_entry;
 	unsigned long last_offset;

base-commit: f920bde87fe6c62b993e72e9a1eeb4cff7cf4268
-- 
2.43.0

