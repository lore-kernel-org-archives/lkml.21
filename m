Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124435;
	b=rWUbIyOhU6GOnnFJs11y66NP+Y5qM775YYnT6F2qMYz6HljBZE5ILeBSopdLOCCevkh7
	 fvelwiRkBZtR5XQ8WFiE/cIKOx2hdKuXVmx49ZdGTOzCQCvbiJ5XZkwBtQuhn2BZJWQZo
	 fy/7Lth5CSUk2f9hvJxlt4Cc/asPLXurkckyHEthecqmNjYFkH0b9qdBiZNp2o/FUw3L1
	 M96V3Rsqg5Gjyg8iW4tqEs0hahV2qhHQFj8JwwJzkXy/C+mb08c7JGlOfkEARFXjLwZ62
	 qGnJtUIoiTFHiDJ1qLmwJO0XVDEkql7rcf3+l4U5PAreIVeDPwChXIgwu62YPkcclUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124435;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=KKXeEDBYnz9aLyPZ8dMiYNLAuCykiX1SJKKQPqe53yw=;
	b=y7whW+fTy/KT+gMX2qAN7N4t49fvoCFPdgMfnjPGKLiPCZ+QMKTbxDhjO2suTKxaQ2V5
	 Ln+ds+BwgvwOOplviXbszP8PyhnprKh9oPgPPI1N/xArApizCL30FLdPu9DT97f2ck/zI
	 GtKpDyC8+GUTqjns6iHy/cBQPmebKxu6H7EoNY8hXqDoiaGo7QHRQWdQl+O+F0mT52/LB
	 w/swrzALiNxVZvBL3nmvgyu6q9OMXujY6u88x1MgMpK5svmwBZVWXMnQGs4fXlAozp84O
	 kI4yGAH8iZhwiRfH6DBsrJ6SpR0BevFIJAyRASTYvgnaELtmC4V6nmhYjjjo1vGVaMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Hjbg71xO;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140ED606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140ED606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Hjbg71xO
X-UUID: 25103a4eed7a11f1a7aecdb2598be72c-20261201
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=KKXeEDBYnz9aLyPZ8dMiYNLAuCykiX1SJKKQPqe53yw=;
	b=Hjbg71xOKakolnXLaffiKqZ2CG9Wb7b02e6hKGb4a2UXQu4gnawpoINgBbAT0Kh/pkwvxkfZGBqrPSfX1L+0Sic+YzLi59Emm3+GYlBQUWAMDJNVYIUYvYBKt5b41KB2KZiNFK1axqwrrFufiSMKhHniU1k1A8f+kH8wTI7NqJ8=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:abee9123-714d-4aa9-84d2-c28fd8c7e01f,IP:0,U
	RL:0,TC:0,Content:37,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:37
X-CID-META: VersionHash:b0318ac,CLOUDID:313e9831-f289-4656-bb36-27baf4489f11,B
	ulkID:nil,BulkQuantity:0,SF:102|136|836|865|888|898,TC:-5,Content:3|15|50|
	99,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OS
	I:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 25103a4eed7a11f1a7aecdb2598be72c-20261201
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <jason-jh.lin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 462616120; Tue, 01 Dec 2026 19:27:08 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 19:27:07 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 1 Dec 2026 19:27:07 +0800
From: Jason-JH Lin <jason-jh.lin@mediatek.com>
To: Jassi Brar <jassisinghbrar@gmail.com>, Chun-Kuang Hu
	<chunkuang.hu@kernel.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: Matthias Brugger <matthias.bgg@gmail.com>, Jason-JH Lin
	<jason-jh.lin@mediatek.com>, Paul-PL Chen <paul-pl.chen@mediatek.com>, Zi-Hao
 Huang <zi-hao.huang@mediatek.com>, Olivia Wen <olivia.wen@mediatek.com>, Fei
 Shao <fshao@chromium.org>, Chen-yu Tsai <wenst@chromium.org>,
	<Project_Global_Chrome_Upstream_Group@mediatek.com>,
	<linux-kernel@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [PATCH 0/2] mailbox: mtk-cmdq: Fix error resume address and early task completion
Date: Tue, 1 Dec 2026 19:26:09 +0800
Message-ID: <20261201112707.644513-1-jason-jh.lin@mediatek.com>
X-Mailer: git-send-email 2.45.2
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
X-MTK: N

From: Jason-jh Lin <jason-jh.lin@mediatek.com>

This series fixes two problems in the CMDQ mailbox driver's thread irq
handling.

Patch 1 makes the error path use cmdq_convert_gce_addr() when it
resumes the thread at the next task, so mminfra_offset is applied like
in every other write to CMDQ_THR_CURR_ADDR. Without it the thread
resumes from a wrong PC on SoCs with a non-zero mminfra_offset, such as
MT8196.

Patch 2 makes the irq handler wait until GCE has taken the trailing
jump of a finished task before completing it. A client that frees the
task buffer in its callback could otherwise cause an SMMU read fault
when GCE fetches the jump from the freed buffer.

The two patches touch adjacent code in cmdq_task_handle_error() and
need to be applied in this order.

Jason-jh Lin (1):
  mailbox: mtk-cmdq: Add mminfra_offset to the error resume address

Olivia Wen (1):
  mailbox: mtk-cmdq: Wait for GCE to take the chained jump

 drivers/mailbox/mtk-cmdq-mailbox.c | 50 +++++++++++++++++++++++++++++-
 1 file changed, 49 insertions(+), 1 deletion(-)

-- 
2.43.0

