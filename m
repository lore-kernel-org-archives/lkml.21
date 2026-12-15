Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229092;
	b=oF1vKdbf4FAYzFylM5ToVFQXiHldLpGj+7zfbKrwqpoo1tayWQ8TV7J4mM3bJLOom+W0
	 tYF5IleRhv7UsjqKVQmLVqb9QEvthu5PbQMzK3kRZr96QgHXMch1GN+X05ABblRSy4vAN
	 nDiZv17uasXn82mb7lo4q2bBn5u5Au/mrMbYy8bIfjV1vf9bdKBjZxcG9oJY7kfFFB4rZ
	 VLTLuYk+P6K9IyqUgH8x0aRkVtbbm1jnfDczXFtJ0lrDuMkkDssiqp3/BtYfhHel+IxA+
	 N9qA3gDH9s22ROchtLK34e/i2K7VSd5WrYb+jBWjV9wT7too6PYphHxbYxbZdoNIMRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version;
	bh=XX3F/UWZl4FwW8RAS3GlH8Fb7dtv33CjKzPI2zWLJaE=;
	b=Qfe+UAEQ5Jo+QRD7wrpdLqBAe4g2103egkQGSZDQ5oWwQ/ootWv3zJZOZwbdDaDZrgLX
	 LAJ6rXIsgozTkBWzR3PHtJIgJqPfo2RtEG0aC0df9pHuwz2ZmrNKvcBnFnilbMMdDijZC
	 qa8hZpcYDCapshaYNgufOncBpI42Oq5jigzDpJoMXPk8ZUA8M3SNBcUIJwn85Yl0rSHea
	 vm8IWrwLfgC2bWshhBadLB4kQOp+zYXU8+bizt4/8mWXUUfCJE+NXEZKXjQbLW+l0zMCR
	 k/gBtiAjcyFFB205f31amTeBDRaMZY6nKkAaG0hM7I/ntfI++Xe/ddOKkq5FnParSGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=iPQj3LOg;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0b-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42107606A31D;
	Mon, 14 Dec 2026 06:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42107606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=iPQj3LOg
Received: from pps.filterd (m0045849.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3eB961626307;
	Sun, 13 Dec 2026 22:18:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pfpt0220; bh=XX3F/UWZl4FwW8RAS3GlH8F
	b7dtv33CjKzPI2zWLJaE=; b=iPQj3LOgdLmEPbdh2qlagv5h0JRNL4Y0GlceTvu
	+ADfpme+yB2BabG0pWNolSruIPcoxgTcNXSIqhxtuscOtdQWLrOkQIGmSYlfUVf9
	DKv491f64lZz0kF7OnIFLE8FOTNswy75Z23EMHpp8hF5zQHvPrPZk9iIsZEx5RGG
	3RO3l3tvjDHN/wlgbzpC7aTPfIuLZHeZc1NPJZNkTTcsEqeUIPpJQbcIV+38SK1B
	8YsrFDPW9REmtJCusWHEksHegRyhW9Md4QnFSs3KKAlTmy9Z0MMoJ8G+Cbg5RssN
	/Fwv6N2s4nx4XBitXahBMtpnNXxwYLnIgasPvvKVRsS73Tg==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jh4gqmhuv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 22:18:11 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Sun, 13 Dec 2026 22:18:10 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Sun, 13 Dec 2026 22:18:10 -0800
Received: from nitinsj-apex-workbox.marvell.com (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id CEA013F7055;
	Sun, 13 Dec 2026 22:18:08 -0800 (PST)
From: <nshettyj@marvell.com>
To: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: Nitin Shetty J <nshettyj@marvell.com>
Subject: [PATCH net-next 0/2] octeontx2-pf: allow XDP prog and XSK pool setup in any order
Date: Tue, 15 Dec 2026 05:46:47 +0530
Message-ID: <20261215001650.323570-1-nshettyj@marvell.com>
X-Mailer: git-send-email 2.53.0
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
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfXxeWRlHFGwe1F
 buA+arDOIiwTFbSRljqdVG91KYJa/GYgfRN2stnF3eFVOFpQS0zccmuZohzhx76TFGfDobY3z0e
 DK/ythvN5SzAZvGpVoDADh4la19UpbbVaBZkkIcG2iySSuiBfv5xKG3vSHW8q0AlyiQBQmIunPG
 bo2TxD6n4pH8xqFdLaqA3Bw2oK3Ymff0qAyaDqCFADpb59oH8AuStD/MM5Oq9FsAxngM5mS9OX6
 9Fv8drpmUbGuheVkmVNXoBTbmgH8dBAiKxTQPqvJWaU7C45HW+DmcmlKUc57B0g7TiG9rgs0fDU
 ED1XfEXbajn+xmsRANJ/SfsZuHN1uktme6LX//J+VXjvfpmJeus0J2+kVqtC++YMBD8ksrC9fKt
 lcElot4YZx5JWX4+VlxnG3f+sNtf615NypHAs8Lh/Dq1RtLyBoHsc6Xjmvu+k+MW3utHz3kifuO
 zb52m0OU86SDrEZDjNw==
X-Proofpoint-ORIG-GUID: lPwwkRtzXuxJuJJBHZ774SdjjhLLvcxY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX5xgLaYiGrfk9
 F09RLOHS+nKqtTYlKMO9nhfx5e3JYdCpAmAmhxwnYPguTgYju/7ozb/Jcf7PIdtsF1UHbRC9Pi+
 1/6ONsWAjYtRGKVcftu8xeMyMizZQgs=
X-Proofpoint-GUID: lPwwkRtzXuxJuJJBHZ774SdjjhLLvcxY
X-Authority-Analysis: v=2.4 cv=IcwSymqa c=1 sm=1 tr=0 ts=6b1f8a23 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=EAYMVhzMl8SCOHhVQcBL:22 a=M5GUcnROAAAA:8 a=7z2-xYao6A3uMRJFm8IA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01

From: Nitin Shetty J <nshettyj@marvell.com>

This series lets the octeontx2 PF driver attach an XDP program and
enable or disable an AF_XDP pool in any order. A queue runs in
zero-copy mode only when an AF_XDP pool is bound to it and an XDP
program is loaded.

Patch 1 adds a helper to check whether AF_XDP zero-copy is active on a
queue and uses it in place of the open-coded bitmap checks. No
functional change intended.

Patch 2 restarts the interface on pool enable and disable when it is up
and a program is loaded, so the pools, auras, RQs and XDP send queues
are set up again for the new pool type. It also lets NAPI refill RX
buffers when the fill ring is not full at open time, and makes
ndo_xsk_wakeup() return -EINVAL while a pool is bound but no program is
loaded. This replaces the per-queue RQ cleanup that was done on pool
enable and disable.

Nitin Shetty J (2):
  octeontx2-pf: add helper to check AF_XDP zero-copy on a queue
  octeontx2-pf: handle XDP prog attach and XSK pool enable/disable in
    any order

 .../marvell/octeontx2/nic/otx2_common.c       |  22 +--
 .../marvell/octeontx2/nic/otx2_common.h       |   6 +
 .../marvell/octeontx2/nic/otx2_ethtool.c      |   5 +-
 .../ethernet/marvell/octeontx2/nic/otx2_pf.c  |  14 +-
 .../ethernet/marvell/octeontx2/nic/otx2_xsk.c | 141 +++++-------------
 5 files changed, 73 insertions(+), 115 deletions(-)

-- 
2.53.0

