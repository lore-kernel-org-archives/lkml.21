Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680374;
	b=wkN8h1nXmpSNhFiC46EeJ/e1+Cu74YAKOf/avfH+t5TGGcelIqrXFPC7hX0P+NxC1xoj
	 xqOD17IVIJhxJZBCrXqwEpgL5sSiG8yIdeZMQ5UrMS8OAwE4YR6yhM4xiitZLhfXuknNB
	 7s003s+nKDIOw9MLBlWSNyIrtG4n6zevYI0tdySDhDVrWOTam0gz2PsYRrAfMP+tWdcUS
	 S7eQ/KisQGanxVqzV2Nj8sFRUKj4QGf+48LL6hJ3u8wifgL3n+0a3B/6SGxOMgE0vFHjj
	 o4vSDlX5SiKay8chXkpQSqeH5NkJ6HxmfocpT89bwnowSpMFGPkLYbyZvn9+/zBchdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=jDQM3xpbZcrFPtSgtibMH0DAZqhLzBSLwJZ84+MsaWU=;
	b=diHbW/UIHtfc9JEpOMDsgzjxQXFCi0gBXPCEqG/SQCGgBvNQEBQJ8pFJoXDXRk+81DNT
	 nsGE4KiDaLp1XHfNre2ezUjh3xN9b0m1L2dm6LpaoIAzbB8/jowge7EzJ/wZQK73L4T4G
	 LOI9Gs6B7HfIJtEqMhRhffs/zCjSUM+QjQmgdfMQ1cUlnJPtPSNuASprKY8x8U3+5GYfv
	 PWufMDFP1/U9jhUZTZi7KyolXvpozBX1zBfLDrOf5uKerTIsOMMK+sBLaxCcKUXhkgXkc
	 In8HZSBS2LSk1cUBXaSd2Vqs+Ly9pxWGy/PiOqtP8XA3TA/HSLY6FqM4Cui6VJIRZBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=TiHWpNZS;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E196C606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E196C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=TiHWpNZS
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVhfV3980623
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 13:52:53 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=jDQM3xpbZcrFPtSgtibMH0DAZqhLzBSLwJZ84
	+MsaWU=; b=TiHWpNZSx3iMzcXoG5lTuap15GD3jO9f6EX0N1zXFmZEdhPuck2Ja
	LcNb565DqMpEdY2pZMuJ+rSA9D0p3Q0exztHxx+u7MCSS/+xHU18kTgHEwT3lOOa
	4ofnqkW23zMLawyFwU0bY+rK/+3/n7jQHIdjMgXmM9dipDd9SuwU1sKhU83qv/XY
	Ca9vSARRGe+tKv8NGoHdPDdUXQf0Wz4LsE+pJk9HqxPcYP1xf1+1HYFe1YDuKsVC
	OlqjaCCCKkp+XeuUzIeoLUer5DWRZ8Lc8Vw4lj+AydvYDjJyxpCPrpUzprIAXVT1
	6mG3MZG7/6B5fpocxgNMDpHMI5EELimpQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jcet2cs34-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:52:53 -0800 (PST)
Received: from twshared20028.01.snb2.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 21:52:52 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id B97B2304BC5E8; Mon,  7 Dec 2026 13:52:37 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>
CC: <linux-kernel@vger.kernel.org>, <hch@lst.de>, <tglx@kernel.org>,
        <changfengnan@bytedance.com>, Keith Busch <kbusch@kernel.org>
Subject: [PATCH 3/4] nvme-pci: return completion count from nvme_poll_cq
Date: Mon, 7 Dec 2026 13:52:19 -0800
Message-ID: <20261207215220.2842115-4-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261207215220.2842115-1-kbusch@meta.com>
References: <20261207215220.2842115-1-kbusch@meta.com>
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
Content-Type: text/plain
X-Proofpoint-ORIG-GUID: cmQ1d75lCvTzPd_WlQfZ3C-G7Kw4IdR0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX3e5M3UCCVhNj
 ToYW+CTgP4d2MSxOrouKpSp+2BRFAR4kG2xpXlttz5/NiWeAXeW9lUWiTHl7x9N3s20kjdT9j0O
 ASNsPNCCH/noERbKyMmwFVrO85osBMs=
X-Authority-Analysis: v=2.4 cv=SvAFe/O0 c=1 sm=1 tr=0 ts=6b172ab5 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=8elwO82fXORLTBIkMd32:22 a=968KyxNXAAAA:8 a=VwQbUJbxAAAA:8
 a=8kNU6Bw-xt04y0bp7GAA:9
X-Proofpoint-GUID: cmQ1d75lCvTzPd_WlQfZ3C-G7Kw4IdR0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX+mvg+YNtBYud
 1/SX6hsv5Ejj8DmTqzzUlUH1RMdAV4UUwv7L+i7pRrnUtIbiZtwIMQdJK03bNmjOvV+mq3EtcN/
 sARLDELSEVSqGnxKnjmaPk4mTB0ZyP+eoY2Ka2iCF4kZt8jbyV/GNLZiKyyl9bG/ENhJ2utNMnd
 kPrvZ5lROOcnMXmmvi/ZDt3tvMZAlc+1IOiGPK2ybLmMRF3DiaNtLYfVqp9CD3zU8DRe2ywJfpl
 3J9WdBN8/+tn/7tZ0gTTcwymsGaYUlzsyeFYq+ClwvfdywB0o5rriMUiWIF2C3ebmuKXqo2b3KF
 SWpJR6updllTccet8jobH40RdUrxgYp8BdzlywlVrah/HoDxqjzT4EHXUqDPYW3caRpPQvP+Xjz
 iO5mSYE/aL5DmzXD0WEsLU/pyKco4v3Q5psyUsdHtuBjA6aL0wzof+syZ+WLnPOFZWHoq4tQMLv
 9OUIcYvSqWxICbZ54/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

From: Fengnan Chang <changfengnan@bytedance.com>

Return the number of completions consumed by nvme_poll_cq() instead of
a boolean. Existing callers still treat zero vs non-zero as before;
nvme_poll() keeps returning 0/1 via a bool local.

Check for an empty batch in nvme_pci_complete_batch() so nvme_irq() and
the adaptive handler in the next patch can call it unconditionally.

Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
[kbusch: check the empty batch in the helper instead of a new irq helper]
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 drivers/nvme/host/pci.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 076603df01abb..61b8df8632514 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -1758,7 +1758,8 @@ static void nvme_pci_complete_rq(struct request *re=
q)
=20
 static void nvme_pci_complete_batch(struct io_comp_batch *iob)
 {
-	nvme_complete_batch(iob, nvme_pci_unmap_rq);
+	if (!rq_list_empty(&iob->req_list))
+		nvme_complete_batch(iob, nvme_pci_unmap_rq);
 }
=20
 /* We read the CQE phase first to check if the rest of the entry is vali=
d */
@@ -1837,13 +1838,12 @@ static inline void nvme_update_cq_head(struct nvm=
e_queue *nvmeq)
 	}
 }
=20
-static inline bool nvme_poll_cq(struct nvme_queue *nvmeq,
-			        struct io_comp_batch *iob)
+static inline unsigned int nvme_poll_cq(struct nvme_queue *nvmeq,
+					struct io_comp_batch *iob)
 {
-	bool found =3D false;
+	unsigned int found =3D 0;
=20
 	while (nvme_cqe_pending(nvmeq)) {
-		found =3D true;
 		/*
 		 * load-load control dependency between phase and the rest of
 		 * the cqe requires a full read memory barrier
@@ -1851,6 +1851,7 @@ static inline bool nvme_poll_cq(struct nvme_queue *=
nvmeq,
 		dma_rmb();
 		nvme_handle_cqe(nvmeq, iob, nvmeq->cq_head);
 		nvme_update_cq_head(nvmeq);
+		found++;
 	}
=20
 	if (found)
@@ -1864,8 +1865,7 @@ static irqreturn_t nvme_irq(int irq, void *data)
 	DEFINE_IO_COMP_BATCH(iob);
=20
 	if (nvme_poll_cq(nvmeq, &iob)) {
-		if (!rq_list_empty(&iob.req_list))
-			nvme_pci_complete_batch(&iob);
+		nvme_pci_complete_batch(&iob);
 		return IRQ_HANDLED;
 	}
 	return IRQ_NONE;
--=20
2.52.1


