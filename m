Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684262;
	b=hqJa8ICPY6s4cbD4tYpwEERhHD8HIgaQdbJObMyBaUkZ+8Iv2CEIEZ9C97f/uL/EmYC7
	 avPGrFOfn7Cfbx9Nh5cPDM2h7LtKeEvIX7sspqupFyySnvO3PymnQ7m2Q6MpRsIy+Xrld
	 YRmpbK8AaxcGNOZ6yDZjCQGvpKvYaTFhrB0nvBVepa4YA7GgcBOzTpHC9zjvam1uBkBMf
	 JBQkx0t4p+5AlyRHZIfPWm/FoZH4BmWLm9CW3GYW7namIYolM9Spo0sbISx20w4WqlrVL
	 eLt6+u6TsEFvFFKGzoTtrn9MBkMwcaJYB+GVsdMOwCya/BZB8ZLxkw+Us/YGs5j8wwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684262;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aI9WBDtaLoYh9YtzX2kp8O0yBl8ginLsj2fLJHBr8/4=;
	b=JgNNRQUq1zxe2h/ZoGpYqqlKQfqG26KEfLT60lVqDLulfVvvc6V6gviw+VeDPbacKgQU
	 OkPlkhRm+4rPD2AsX/Ku7a/wOQTUdhNP+7uk5qC3tKnbUitTSaKqyeo9rLz4q2D/eiyXH
	 I72Fq72yFHZTd3go+/U4/oHXEtpVveCRsYvAlcgH9dV+OCBC8T5tqZaNlpdZdbHWD0DjU
	 SvfEVYv/LXLhRFwPCaql8P5BB3Q7jkIebo2Qk88su0sKEEa3ml3U4e/viNM8fH7VIJLlb
	 bynzSBvKsLUjiDT0lH57rgoVfoajsXe1XLkVb7uS/45ATjW02rtvpKuCpIRa0zulufw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA8C606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA8C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 3553f6ac04c211f29a56ed5b684f684d-20261231
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:4f620630-d4fe-4410-903b-f00dd4ded4f9,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:a3d5d06fdd8c8e010ecedc95994b1e71,BulkI
	D:nil,BulkQuantity:0,SF:102|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:ni
	l,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES
	:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3553f6ac04c211f29a56ed5b684f684d-20261231
X-User: xiongweimin@kylinos.cn
Received: from xwm-tianyi510pro-14imb.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <xiongweimin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 678926365; Thu, 31 Dec 2026 10:30:56 +0800
From: Xiong Weimin <xiongweimin@kylinos.cn>
To: David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iommu/vt-d: keep the full sample count in latency averages
Date: Thu, 31 Dec 2026 10:30:56 +0800
Message-ID: <20261231023056.1446089-1-xiongweimin@kylinos.cn>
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

The latency snapshot computes the average from a nanosecond sum and the
number of samples. lstat[i].samples is u64, but div_u64() accepts a
32-bit divisor. Multiplying the sample count by 1000 before the call
therefore truncates large divisors and reports an inflated average.

Divide by the full sample count first, then convert the result to
microseconds.

Tested by building drivers/iommu/intel/perf.o with Intel IOMMU debug
support enabled.

Fixes: 55ee5e67a59a ("iommu/vt-d: Add common code for dmar latency performance monitors")

Signed-off-by: Xiong Weimin <xiongweimin@kylinos.cn>
---
 drivers/iommu/intel/perf.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/intel/perf.c b/drivers/iommu/intel/perf.c
index bec98dcbb9ec..be3a0821425b 100644
--- a/drivers/iommu/intel/perf.c
+++ b/drivers/iommu/intel/perf.c
@@ -147,10 +147,12 @@ void dmar_latency_snapshot(struct intel_iommu *iommu, char *str, size_t size)
 				val = div_u64(val, 1000);
 				break;
 			case COUNTS_SUM:
-				if (lstat[i].samples)
-					val = div_u64(val, (lstat[i].samples * 1000));
-				else
+				if (lstat[i].samples) {
+					val = div64_u64(val, lstat[i].samples);
+					val = div_u64(val, 1000);
+				} else {
 					val = 0;
+				}
 				break;
 			default:
 				break;
