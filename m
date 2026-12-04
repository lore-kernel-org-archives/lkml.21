Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389364;
	b=RrS/mcSv8Qz/vF8rHJltt2Wz8LQzZr+kozMx8ZWcZ+R3IWjJNoZf81xjGQ2KljhtFcFG
	 ANQf55QZUpDZlrJyIqVfSmC3XXJgYizz5vS56wD9/mTi/F/pOAgysPbaUdrETWXS12q0h
	 AHmmb1U5b9X5k65aKPSVw1ZurhVwEpurFKxLVfBDMo6ItdXQurPgzQKeQ9PXdF373i5UU
	 pyfV/lWUVZoyRrDntBNWY0e6ygzXeatm7zBiG7CtCCZ850WIpCTSXW1z+2JOkQ+MOSQuz
	 gCFqGY9i1juYBerSs8ovyPz6gt4zJAuWUQSvhZ++zDG/upa4p9GoBSgZZpfDbQAANQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389364;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=97seJom/mFfLfy1jMrMEF7vUIDAoti0QLJ3ffeRFAQg=;
	b=vWCesAr3SdmJhGTvRuIAzxzP6B2MnCH8AMZ9MFfvAsMkDaSqxe7NDvygcCpL008BX4GW
	 G7ssgtc/rvHqm1DgxpcicHmpBTvvUwJF7kRckGD+9Hyhv3E4v9FhIShX3kV8+kV9YWpVg
	 ASGaXA+diq8uhz1r4f3rG0+u1RhnRJ/8gbjtuoCzbmL07Epo60HMSYCGHVnVTXkK24rzw
	 wGJ3ZSB7QE0wRM9Y0PWtzlfFAxVHRGys5hSfQkCq2TfnAK64DxIP+VzawXHnn/cqj6alA
	 y40VDFNhdsb7V2RSnw2DoD7R3GAtHyF/r9iQF1BV5CmXXcLIJh/ka3LEtN03ab4Cmhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=VQHHDzh+;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03B5606A322;
	Fri,  4 Dec 2026 13:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B03B5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=VQHHDzh+
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fc24d822;
	Fri, 4 Dec 2026 21:02:36 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: sgoutham@marvell.com
Cc: gakula@marvell.com,
	rkannoth@marvell.com,
	sbhatta@marvell.com,
	bbhushan2@marvell.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] octeontx2-pf: Fix potential SQ buffer leaks on allocation failure
Date: Fri,  4 Dec 2026 21:02:35 +0800
Message-ID: <20261204130235.2418526-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa24126438703a1kunmf731e0ed4d539
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGhoaVh0YGUxMSxkYT08aQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=VQHHDzh+4UdDin7ZPhDd00KygRJjNFhzAC+vabPvJBUpfOrks/+hmYijVcOAnubwszLAuNrkLGafVCSQnj0k4ppR6eQOapsVdHPmNF9rq9Ajr5VjlAVCnCB7/VRqkyEDfSD449fk+zxQRXjxWR7/fe79J/kMPfuvVbfwtssu6YI=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=97seJom/mFfLfy1jMrMEF7vUIDAoti0QLJ3ffeRFAQg=;
	h=date:mime-version:subject:message-id:from;

SQ aura setup can fail after allocating buffer pointer arrays and
buffers for earlier queues. Its caller takes the RQ cleanup path and
does not release these SQ allocations.

Free the recorded SQ buffers and their arrays before returning the
allocation error. Leave aura and pool teardown to the existing caller.

This issue was found by our static analysis tool under development.

Fixes: caa2da34fd25 ("octeontx2-pf: Initialize and config queues")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
index b11389a841d1..caccc3b2878f 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
@@ -1610,6 +1610,14 @@ int otx2_sq_aura_pool_init(struct otx2_nic *pfvf)
 	}
 
 err_mem:
+	if (err) {
+		otx2_sq_free_sqbs(pfvf);
+		for (qidx = 0; qidx < hw->non_qos_queues; qidx++) {
+			sq = &qset->sq[qidx];
+			kfree(sq->sqb_ptrs);
+			sq->sqb_ptrs = NULL;
+		}
+	}
 	return err ? -ENOMEM : 0;
 
 fail:

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
