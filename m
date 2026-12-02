Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206137;
	b=3Q82MDj5z6C/h8XsZVRQqImFMboR81cCLTBnQKCqVlnJC8KqEUPXmteTwmm2QkxLuK+H
	 GDy/EA3cTRWQFtZ1nYojHde6erAgQ8x2j1m1cbYKpsrZz+i4wbK0EPx3sQ7DTRK7LP2CG
	 eseBNPKrj3dM366yxGvddMHu7kaS6oLmjxmA4WbXS/zhcf9SSpj8i/O/fjwqHlmEv0sKr
	 jLaDz/Zm6XhL+8kiaRZSjRIc/rqltmSZa1AJdzu6o99RRWdpgihfniCusYmuRaieU6gDT
	 XbDAfweow2qJrCtcJJPmTWsLPn2VNI5sFE+s9VFP1pbi2lbBRQORY09ycUWVkiQpeVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206137;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gBqHGtrG7Y6A662EzfbTcxcCZjXDExxirgzyZVy/QuQ=;
	b=IIfkpXsv3D699vWgCUf6jdB8gd6vWsKYwuk+0gOH9xoTnKxfVZNdEWrBGPBI9YYkZXyc
	 YNb3mYvltDFy1f5L9ANX599urfmc+FPp6jA6NrqFV3q7gO2kJrDYa41Ivk80RQ5dLEkln
	 p7S1Aco52K0o7hQqWyjXirPKAgTVBCyCy1z4H3OABOXs8ELZTM2zy8nLtiG92oojGDmmU
	 4W4lkMZgwrgNQ4XEbc6ekfpzWhtTe7Cm4c073dbN8/n5OJeo946kVU6SZNCD3SfDq02mq
	 fr2VDe2Wb2ifF1j6ZVH8nt7nJLOfrdsI92mnNromMJg4uCLJb838Srd2FSZx6tt581Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HnxHTh1a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmAfle+3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E23BB606A6B8
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E23BB606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HnxHTh1a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmAfle+3
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pWau4111449
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:08:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gBqHGtrG7Y6
	A662EzfbTcxcCZjXDExxirgzyZVy/QuQ=; b=HnxHTh1amRQ2st29Mn6LwisbXuv
	Jfjr4rFSIJu46MUGlqzJ6ilGEXsvbGmRK4DvqUhclAHql9Gd6XyK8VN7tnoBLYpd
	CVQ1kGMjfhD3BhY2O7i7nMAQSfsxj7y8JUokW1zy6BFDmrmq6EhlXaaO2zvIq92M
	wU4OH2qLFmg1036Ffzs8Mm9OemiOsWFiwXP+THmpGO0rQKPsplO8TQYAD19NCyKu
	GtyC0m7LhYDq2nVrJV2OE/bEgt8ydyQ30dXzCLOOJfOY9lpE1vxOx0nPGAZeWVwg
	BYKlOPJhbBl9L0kxzz4yYoeiOSgFSAkEjH1O+cvx/zbFHJQ5mtv/sc3dc+Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vkrke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:08:56 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17b9759d2so6853375ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206135; x=1796810935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gBqHGtrG7Y6A662EzfbTcxcCZjXDExxirgzyZVy/QuQ=;
        b=hmAfle+3+rhngPMzvHquxYokEjGaRkEJ5yZWfFIqw4uByPtYNFjEVr0PD3V7auX9u/
         yWUViNBU9dcCdKCQ0s/Ho6Jzql42hIJQOJNYmbzXFHrU7NWJaQUdTH35RIBWf9uG0X+3
         h+NhXi7auBHXi6G5fjcKwADHuW0fFrYmUy9qPTYifD6VnlSNswpN2pA3dVTLIOtzDjew
         PeahCOqBRusHCGl3lz8/gijWTBHDFu6/2h5gpFAZFSlzAskY8WQTeRrD0FFTAyo/rau+
         r7l0+bGHRcQQKUkiZatwWg2bpbOJOzFE5LmI2E9RF+TvuLW8rlijcNaeMJWw3LqUMAlg
         mCZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206135; x=1796810935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gBqHGtrG7Y6A662EzfbTcxcCZjXDExxirgzyZVy/QuQ=;
        b=IAobZzGx2qnCu4eGoQ16wBTBqrWHRseZgQeXucHeUKoPd4Ng2kCNgoQjhRTgJms5K4
         GH/PiJ8W0GWNnZ9DhWThdV/CrPtGkmE1UDtJbGTDKwwTfpdnVx9jDrtCc4Z57EMpcm9m
         Abde1FRnIf0SCiIqnAxolNfDJ3VgLKBMh/rhNFUaUtDlxlLYrrc1orQzlwgdt7YoUdXG
         DpRhR+/EHShx2M19pKzPAyyaYlsSnehCgqC3tAs01ZZX4sR9tDtLixfhAHxfgJwycAa2
         vksbA7rI7TCvrRccVBAMr1MSQZnnHKXFFDdzGK4Z+P2g0oM3B3vYainkHuGSuRaXjM9M
         ad/Q==
X-Forwarded-Encrypted: i=1; AL+hErEGkb460Qw7S++ASiJTJxf4SLAQuIAdPpf8CAals1B1aV01lCbkHmvzMM9RnLxC6w4OwWPCdi+I/sq2cyk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OdN0QrUc6osYvscAi7SHsLoi3nxlOpz0s9R+7BSzo7jMNtgtQ
	/+RGMvK+EbBT7atTvBj0qX3i2EPqlOjIKTIA66IXCzRnT0czCVGULvaLSRwMecJcYbu3vL/jAQs
	bh6j5A8c8y+ESDhy9+7/upWlJc0v63dwXPueK2qa+ri4EPyGwvI32HPBmhLGx3KYWDCw=
X-Gm-Gg: AZFdTZc8XZc8sE/7eeguPu9zJWCHEy5Vu7PpkByC9KVAiWCwChA4U0oxv94YjXLhjl2
	rfOcCARb2kEiMXjTOmv9QY1whUt2tGrwiPSqWVcSx1BjJigdEV5vq8VY5aSYyaQYv+WJ9su3QQV
	uzlAm2ykVrSeCAtogUiE2APtYdI9/tYxQTrbEGXibwGcFoF1D9O3eT6UoK8wzbAR1T02rZfYGlv
	Us0hZraFiNx/daQNgtssbJzmRRYn99JpeMwS1mHNatMFdQEVuAFtprJQB1g109YB2ugCECJTvI+
	MJMcSaErr42e4II/Oyv1gt/5Z+xSwnIvicZV0JJSg0faoqQUiwCksmEXPcXR8oxpbCiheDA5YIf
	FLWKXtVEF9oySYuPLzEBRJcLI9Z2mh5pP8IeuhLm65fEpcYZYYpByfpRBVwW5FgcojZ2pHvDfUA
	U52A==
X-Received: by 2002:a17:902:ef4c:b0:2d9:4358:73ab with SMTP id d9443c01a7336-2f03f1cfb63mr409418635ad.19.1796206135469;
        Wed, 02 Dec 2026 02:08:55 -0800 (PST)
X-Received: by 2002:a17:902:ef4c:b0:2d9:4358:73ab with SMTP id d9443c01a7336-2f03f1cfb63mr409418345ad.19.1796206135015;
        Wed, 02 Dec 2026 02:08:55 -0800 (PST)
Received: from hu-prashk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee844acsm204391955ad.2.2026.12.02.02.08.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:08:54 -0800 (PST)
From: Prashanth K <prashanth.k@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
        Prashanth K <prashanth.k@oss.qualcomm.com>
Subject: [PATCH v3 2/2] phy: qcom: qmp-combo: Add PM suspend/resume callbacks
Date: Wed,  2 Dec 2026 15:38:15 +0530
Message-Id: <20261202100815.3144017-3-prashanth.k@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
References: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX0tEEKhgy8Ny/
 +gsDxHRf7zeMk7N2h1XuMIr6h9rm2KMPfwtwiBMDR7Km/uD1ypm5lGWx8XI6wRquJ9WZ8PtaabG
 sPiBsqVXJXQ5o+i1Mt4QCkHMtYTmOEFc1CQtXesHqY2ff9xwKJ6W21qDOgc/5BlQ2hzzzowiqZw
 t38BOBnIq4W6R9h0U6Z6ZwKAsoP3ER/aGZEvs32Uv/ahIWY/INjwvOC68Y84IgeVQqszVDziAuQ
 ahBS3mKaSNaf5mL96G54ZODlt5i1QxvD+/6TvW5iXDUyXWrpr+WHAQt6OPBqKiQtlfWws6EgEu5
 9z8Ur7Wwz/HArruvU/TvU3wMQF4jz+esaGRKG/GaWVkplLj6ANBVhWg0/m9S6ERLD7HoJ0yQYrn
 yh9elPO5VyXenFSKH5Yzl/L+G/ckEWwfBANOGu3aGKLQyIODST0NmZK0O94nIgzp1Eke0zl3Hvc
 EuSeLNYh7TUtA0Lw38g==
X-Proofpoint-ORIG-GUID: zCqY8Mfekj9H1BG-5CUikgo2WWap6QHj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX9ss4wipF07jv
 ZOJHjGBjZ2j7APTblj+W6VYuuLB1e05z8vSgnZSgJ9pWbbp4eGH2ggFS8i+uJ16r5tsx8LQXmjs
 EZNtJsbvFqYWcvjrKZHxod5EfKvzWnY=
X-Proofpoint-GUID: zCqY8Mfekj9H1BG-5CUikgo2WWap6QHj
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fee38 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=OhzqtntE-aYjV8cgDogA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040

Currently when we perform system suspend, the phy clocks aren't
turned off leading to power leakage. Prevent this by adding PM
suspend/resume callbacks for the qmp-combo-phy which toggles
clocks on/off correspondingly.

While at it, add mutex guard in runtime_suspend/resume in order
to prevent any race between RT operations and phy_init/exit(),
as it can lead to unclocked register access crash, underflowing
the clock enable counts.

Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 61d8b7a5ce8f..8e5dfdd55c3c 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -4717,6 +4717,8 @@ static int __maybe_unused qmp_combo_runtime_suspend(struct device *dev)
 
 	dev_vdbg(dev, "Suspending QMP phy, mode:%d\n", qmp->phy_mode);
 
+	guard(mutex)(&qmp->phy_mutex);
+
 	if (!qmp->init_count) {
 		dev_vdbg(dev, "PHY not initialized, bailing out\n");
 		return 0;
@@ -4737,6 +4739,8 @@ static int __maybe_unused qmp_combo_runtime_resume(struct device *dev)
 
 	dev_vdbg(dev, "Resuming QMP phy, mode:%d\n", qmp->phy_mode);
 
+	guard(mutex)(&qmp->phy_mutex);
+
 	if (!qmp->init_count) {
 		dev_vdbg(dev, "PHY not initialized, bailing out\n");
 		return 0;
@@ -4758,10 +4762,9 @@ static int __maybe_unused qmp_combo_runtime_resume(struct device *dev)
 	return 0;
 }
 
-static const struct dev_pm_ops qmp_combo_pm_ops = {
-	SET_RUNTIME_PM_OPS(qmp_combo_runtime_suspend,
-			   qmp_combo_runtime_resume, NULL)
-};
+static DEFINE_RUNTIME_DEV_PM_OPS(qmp_combo_pm_ops,
+				 qmp_combo_runtime_suspend,
+				 qmp_combo_runtime_resume, NULL);
 
 static int qmp_combo_reset_init(struct qmp_combo *qmp)
 {
@@ -5748,7 +5751,7 @@ static struct platform_driver qmp_combo_driver = {
 	.probe		= qmp_combo_probe,
 	.driver = {
 		.name	= "qcom-qmp-combo-phy",
-		.pm	= &qmp_combo_pm_ops,
+		.pm	= pm_ptr(&qmp_combo_pm_ops),
 		.of_match_table = qmp_combo_of_match_table,
 	},
 };
-- 
2.34.1

