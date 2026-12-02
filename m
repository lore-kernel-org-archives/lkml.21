Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246349;
	b=jiJSQDYJEZIOgwCUv6Gsus/dOgul6tjjytljiRVmGPvpipZ0v/jbJb5BTkwK5CdfcfqR
	 bGUZGHTndwY8b2AjxJAE0fUbXuWMpbXMMyXsHoraggmnEjVp25UnUIL8GmDVo1WT+f3Rx
	 RbmYSA9lQ58uM5YBjYGRjzo38NBJS0QoJfD3mv0u3Bi5V9935ZEVevTJoNGD0ZF0G6Hz5
	 1gRiH4GRhIP1CznQPabvlaczICmZ67ebmTHDs2aJsyd0wki8yYqY6fYVXLiEYrZg8jLsG
	 7FUhRjkIVQJ3CVw/z+boho0wd7Pw1qyCfQywpV0HQgGXpLuL5/7AcBrMnSgXKf5n5Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246349;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-FB-Internal:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=/hzoj4LEBufoKIk0fu91GgIC2AGw4trs+6qcuFbjmK4=;
	b=jcXRBKecrOCt4fdjp4vFO2XsoyZzmcKBq4B2CM0FFNQD5FFG1rxoGNSnkQzLNo+DRU7A
	 NIRTh0BSM9lA9ekraqKXdi5ImMXPwg8I6c90Ug/CANurFMefYUzsFn2a4QsYdDeADoJaC
	 m5me1tJPFHT2BRAPIyrZCdCqk0nJaaaG7KigHoQ8Ckzj/EJTMrCwdWbdrUEDHC+yVrD41
	 ctA7/hYJW9VUbvtGE/dPq2ce2sI+UaJZG8XJ1k93577kYlXiepEG7wqcX58a6hC3Bzgy8
	 8ktBM7GDaoO4q0UQxEvzYG+ERb0M4hUxo0ixOgd98ua5Cjlf8qWrDL/IiGiZdC5QmDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VWr6J7LZ;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14177606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14177606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VWr6J7LZ
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LG3YY3243301
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 13:19:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=/hzoj4LEB
	ufoKIk0fu91GgIC2AGw4trs+6qcuFbjmK4=; b=VWr6J7LZpX0RBy6L1Yiw0VWwC
	eJqkQrd0tRUsiui3oIjgKrohR2tvjCrUQIX4kiklx91NZi10w1t2o5t9MJkDMS7Y
	K7E0FoSdF0UbPGC9RfEXTsfJOC7mGfdWSfeB13Zgy1M7AZZzmUXu0X3ASg0U/OEj
	mz61wgfyuniYQtwdT2JR3FH4TKqo9rJGgGre9fWIsAzeCJIXlagA2NgT69EW5ZAw
	vi9n7PlF4Ez6Ol03ZcV/pcWhd+xvHkIE3V1F8je3CK4oDSY78gk2WJJlJ318jc9K
	i758Xzx4FyrZAhPEyGty7PooxkRTmeZIcts/fD0Qa66bFMNVa8MgNDCEzQ2Jw==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja3802hyt-12
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:19:07 -0800 (PST)
Received: from twshared36151.31.frc3.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 2 Dec 2026 21:19:03 +0000
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id E9F7D2FEC66F9; Wed,  2 Dec 2026 13:16:14 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <tglx@kernel.org>, <bhelgaas@google.com>
CC: <maz@kernel.org>, <lrizzo@google.com>, <hch@lst.de>,
        <changfengnan@bytedance.com>, <namjain@linux.microsoft.com>,
        <linux-kernel@vger.kernel.org>, <linux-pci@vger.kernel.org>,
        <linux-nvme@lists.infradead.org>, Keith Busch <kbusch@kernel.org>
Subject: [PATCHv4 0/3] genirq, PCI/MSI: mask without flushing
Date: Wed, 2 Dec 2026 13:16:08 -0800
Message-ID: <20261202211611.1523977-1-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-FB-Internal: Safe
Content-Type: text/plain
X-Proofpoint-ORIG-GUID: M6aDx5uJIZIzfbiUYEb92pCyx1ue_Err
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfX6ijjfqYbn1uJ
 MIiyfb482W4GRFKhBBUATE+DJ+sYGe0Ogk3azcvSAynqrExk4KMino5qXxF3s/dPKzk7EjxVTlM
 AJ0AlQjUNqM4xyF49l91sCt5qVxgvjoOP5b4Xl0yLa/dKp1Zz6wKqW/jx7DLxcDM+GMfMwuZTTD
 PbnpA31jAeSGDziAI6Xmo70FYMRjG6fpGoYXvs4FqTY6qKA45pQ/HkpP9TBf+q+0q7TyCmS9p4n
 1Ytlq4GhwTD3p3SEde3QBveInwQYrFhlQiGLJa2V2pKVLIq9MI0+9Trv6tHrySlLwdPTAhzoXw2
 uQZanLu6Vb3jCCg+oU6NbP4t800GsX5Q6JEDTrCMx5PrNz8it52Jn0vpK+lZ8Zjm2HgY1coq4X7
 19ylFlVnrzLE4SRl+Yfo0kvIS4A5eY9DchA9Btkviz0HsL/1ZOB7gH3Z8bbbGcv5CpAsz/iSZGf
 BwLDjjgcTlhKdivY7gQ==
X-Proofpoint-GUID: M6aDx5uJIZIzfbiUYEb92pCyx1ue_Err
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfX9hAEHlp+alRC
 osKQhFjGiBZ2uSOUNVktOmLCkPp+6+EIfrWUF0Zvarpk8e8m27tWdQEivm0AhX9ZxyHujSQOh7g
 /zjDFFu2TnHJqQ9pKDBa2e2HNaRiC+E=
X-Authority-Analysis: v=2.4 cv=ELWTQFZC c=1 sm=1 tr=0 ts=6b108b4b cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=xtH7KyWI9dI7BmFOsl-x:22 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8
 a=TAX1gFrxjG5BdyIcG9sA:9 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

This adds a new irq api, disable_irq_noflush(), backed by an optional
irq_chip irq_mask_noflush() callback, and implemented for PCI MSI-X. It
writes the mask without reading back, and is for callers where an extra
interrupt after returning is harmless compared to the added latency of
flushing the masking write to the device.

There are no users in this series; the hybrid irq/polling work from nvme
is expected to use it when switching between MSI-X interrupts and
polling, so these are posted separately as prep patches that are
hopefully generally useful.

Previous version:

  https://lore.kernel.org/lkml/20261106173448.34794-1-kbusch@meta.com/

Changes since v3:

 - Split the MSI-X flush into pci_msix_write_vector_ctrl_and_flush()
   so pci_msix_mask() and pci_msix_mask_noflush() differ only in the
   write helper they use (Thomas)

Keith Busch (3):
  genirq: Add disable_irq_noflush()
  PCI/MSI: Add pci_msix_write_vector_ctrl_and_flush()
  PCI/MSI: Implement irq_mask_noflush() for MSI-X

 drivers/irqchip/irq-msi-lib.c |  1 +
 drivers/pci/msi/irqdomain.c   |  6 ++++++
 drivers/pci/msi/msi.h         | 21 ++++++++++++++++-----
 include/linux/interrupt.h     |  1 +
 include/linux/irq.h           |  3 +++
 kernel/irq/chip.c             | 31 +++++++++++++++++++++++++++++++
 kernel/irq/internals.h        |  1 +
 kernel/irq/manage.c           | 21 +++++++++++++++++++++
 8 files changed, 80 insertions(+), 5 deletions(-)

--=20
2.52.1

