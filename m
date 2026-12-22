Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976322;
	b=mZO0UGWxqPiM8nI7DVEvc+vyvPs2SNHb1qAh8b6KIbfbxTA53vAZVsGEgfR6kqvcQHcL
	 qAX5ui1PNWFQdjTSXwTCU0iHVpX0ZZ+S1xQa0sutgbPuCzw1g2iWyzj3ZJay4LfK8RVC2
	 AWsGNs7WA5Fm1nfMDnaeMdnWi8C+AegDOlimM9qlIddm7TftFxkI13r/nsqDMNyK6nL4U
	 MCPXo6PhbmLWkOxKFe8FkRNtXcfKWwsSqS2AW1HWuSLYGVkznGhQKm62+a31+o0XJN6ga
	 EmW4I7fg1/teUS2oeYoelCpBF2Ah3PHxcY+rereelAJZUeTNfvsHow3unW7xMsCGMSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KllvYQhdpEtF1T7bZHbTYUUuk+DCow0Xa6pPe54FLC4=;
	b=f+01Wi6YXqPKjzy+hf4LFl6+xj9hkWUhmJALni0P624l8MzCN2Ngc7gBSMK4lOIxPSec
	 NSidXWiGRRQEyJTxZxdNrov12MSh8v5sPd3BmZ6SkJvlTEAPJtOwGyBLb+2r2Y2ZMnxUm
	 s4t0kIJX5r5cRwDPi2E2wz1k0MZX3pt2ZrenkBvRZKfqT0Ly5ceWFgqMMxk+/t9YxHyjn
	 EfQAkyCBPNFJb1aJXkJUgNPJeTUW1IqpioK3xqAHe4DW0w5RxKO2+bWiHkKBxm5kuvG9A
	 SVZrRCRJgRqqST+xCNii2S8jaM5Wy34caZDAvI1fz3ekh3IS95o6igCDSiqKzmymlGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AL9C7RRl;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7C5606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D7C5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AL9C7RRl
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-7324cbf4783so821306eaf.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976320; x=1798581120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KllvYQhdpEtF1T7bZHbTYUUuk+DCow0Xa6pPe54FLC4=;
        b=AL9C7RRlIzaHpiQG3L7K4Aj8eFbfo6HMNotX0FEgNsN7EQJ1z2vMM2hCyjSa+Ttu2T
         TzP3H2IIfUdBfoSIRfeLinH/ptnkwwgbuXNw+SdKjfWlGjYk3fJY6Rlv4Ez7gZ4cJnvE
         TdP+TnczA4Qt81HgkvafwtGD/uzrXr+pqP4k45ZILCxpAkKcY6K4eUI552fOhurjpcPY
         p9ovexAn/RH4VIVrHAGiBKNF1CtIjP3T1NMFOnolku27B8rDk75m7n9l8PgCTeuSYh1D
         iFYOcFdWsJcPLLhmszcKTG4mphaKZA76IR9IHXmwYrbxnznmqfYhW8BxIUgyWZJGvvq1
         CeKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976320; x=1798581120;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KllvYQhdpEtF1T7bZHbTYUUuk+DCow0Xa6pPe54FLC4=;
        b=YATqcbBw0DHZJADTBAz4lY2FKPjQnovtjxRPBGycpjzod8GjH0XMehah8CGweWwhSa
         5QKm4CRuZBfOw+7irKWebs8aBrpH6H4wtQ4jr8ZLXiClaGEtKmShuAoNTGzrS7NFnDkS
         5VTFsUYKIznOtVtWYYLsHwQHn9dtHmMWgVB7l1t5YQgx4BpHhR5whm7wHyGyA/W6Cydy
         P9dtKIYBK9kgNQ/ebhZBGms4jKyffHik6a8a7v2uFG4xN8JE8U0+dRCk0f4MgtMHHjge
         DC/ca+gNjDsy4BxMksGfKpQu52eTlyTcIyN+SOLK3sCOFZDW6qZHgLa1lQElnl68cg2c
         +FRw==
X-Forwarded-Encrypted: i=1; AL+hErGsR46ojVu6CxxW+Vk06k3Pf/QXL/TOMlX480vjyHk2c9bJMKYClLSxr2eCDz9b7uZEfL9yxjvef1dhT+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnCh3AvguSnLh8z8gE7MPC4sG4Fia/ng4BJLYTDO7VicejQ8FP
	Do4Zd5of9p9J24vtdU7mIVBJ26RA0tRxb1/As2ZZjV3f4lb7HUfTI3wxl2ko3f5G
X-Gm-Gg: AZFdTZdKTgCvGcqNvBdQLHR42eg1igM8DkIhdvaiB99OWiqsfBjQ/U4Pt0ridtmLSYa
	bTdtajm7afGvrvtgdUueitdXZHhvZRFWd2aIKmQVHGVDPmIOnpu/6ekSMFi9euJhh3hcbSAK4Xy
	SBZwemPNyi+tzZTulTPBPygnY80ucjmKARZYn2dq6W0sae/waRHTHnJaUXga1vPzl2rniPosi8g
	mnIb3yBqdvd1cwrRixlPRxO6GtR2yWAx6In+IzH9ld+0//YohLDgVHSR9evgQn1q8q7PSE5E0hf
	rfhmar7bXHcjNgNptAJH8oAqcrXxhzrh2+87TAsGE5/EjBD1dIEsPp4cqLj5XUWJsKe08CKx3p1
	AerY5AAPZ8RSXiznJVPlJFh1q/5e97J8SlHyM3zen/MDz+bATHDVVx6RKwmz56S1LJvXwDZMPVB
	igoXFja13Gw39QEeqUzvW4q7wyedNyWrb6VmQmbYZ/U44IyV4eYqKFuehPeUD4a4HgsvqKOJGJL
	mt2V78/CDd4C2ScByH6j6MOy2tRPgwlmmtwLbRzhy/ATfpDltzf1IcD7rIQvBCkDgPPIfvL01wC
	qDvagYJXzfeDofZMXjBW/Pv4FVy6LuKkJMdumnE9lSoOj00K+uLOhBodGXfesOSyXjeTrUNULyc
	MY/Tt1/MMCWou/yTcUS7wTv482dLJ+24XdzUrqMU=
X-Received: by 2002:a05:6820:1786:b0:71a:ce08:baeb with SMTP id 006d021491bc7-73ac61acc6fmr2499413eaf.49.1797976320149;
        Tue, 22 Dec 2026 13:52:00 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512097ae65asm10638914fac.6.2026.12.22.13.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:51:59 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Ben Greear <greearb@candelatech.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Luca Coelho <luciano.coelho@intel.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless] wifi: iwlwifi: pcie: unmap TX buffer on bounce workaround errors
Date: Tue, 22 Dec 2026 21:51:56 +0000
Message-ID: <20261222215156.2691527-1-bailuyao1997@gmail.com>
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

When a TX buffer crosses or ends at a 4 GB boundary,
iwl_txq_gen2_set_tb_with_wa() copies it into a workaround page and, if
the caller asked for the TB to be unmapped later, maps that page with
dma_map_single(). The caller's own mapping of the buffer (oldphys) is
not added to the TFD, so the callers' error paths, which only unmap the
TBs already in the TFD, never release it; this function has to.

Two error paths in the workaround do not:

- If mapping the workaround page fails, the function returns -ENOMEM
  directly and skips the unmap label.

- If iwl_txq_gen2_set_tb() fails after the copy, oldphys is overwritten
  with the new mapping and meta is cleared, so the unmap label unmaps
  only the new mapping.

In both cases the caller's mapping is leaked when unmap is true.

Jump to the unmap label on a mapping failure. On a set_tb failure,
unmap the new mapping directly and leave oldphys and meta alone, so the
unmap label releases the original mapping as it does on success.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with an emulated IOMMU and a test module that sends
frames through iwl_trans_tx() with the frame data mapped so that it ends
at the 4 GB boundary, once with more fragments than the TFD can hold and
once with the mapping of the copy made to fail. Without this patch
DMA-API debugging shows the original mapping still present after the
frame is freed in both cases. With it the mapping is gone.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: c4a786b32621 ("iwlwifi: pcie: work around DMA hardware bug")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant and checked by a separate AI review pass; I reviewed the
analysis and the change before sending. The test code is not part of
this patch; I can send it if that is useful.

In the test the page allocated for the workaround copy stays allocated
and mapped after either failure, with and without this patch. This
looks like a separate leak on the same paths (the error path of
iwl_txq_gen2_build_tx() does not call iwl_pcie_free_tso_pages() as the
A-MSDU path does). It is not changed here.

diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c b/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c
index b235a4539d7c..fdd440c3321f 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c
@@ -118,8 +118,10 @@ static int iwl_txq_gen2_set_tb_with_wa(struct iwl_trans *trans,
 	if (unmap) {
 		phys = dma_map_single(trans->dev, page_address(page), len,
 				      DMA_TO_DEVICE);
-		if (unlikely(dma_mapping_error(trans->dev, phys)))
-			return -ENOMEM;
+		if (unlikely(dma_mapping_error(trans->dev, phys))) {
+			ret = -ENOMEM;
+			goto unmap;
+		}
 	} else {
 		phys = iwl_pcie_get_tso_page_phys(page_address(page));
 		dma_sync_single_for_device(trans->dev, phys, len,
@@ -128,9 +130,9 @@ static int iwl_txq_gen2_set_tb_with_wa(struct iwl_trans *trans,
 
 	ret = iwl_txq_gen2_set_tb(trans, tfd, phys, len);
 	if (ret < 0) {
-		/* unmap the new allocation as single */
-		oldphys = phys;
-		meta = NULL;
+		/* unmap the new allocation, the original one is unmapped below */
+		if (unmap)
+			dma_unmap_single(trans->dev, phys, len, DMA_TO_DEVICE);
 		goto unmap;
 	}
 

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

