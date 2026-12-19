Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646622;
	b=UF4OUZ/pZr4Sb2v1wlKXmx1VVdDOTV/PPhm6+glEDTvYLlkwYCP/49MpuVAlhxbk1adW
	 tx9DcTYHa6Y36fRW8e751IKQVvEezWVHAr9tMrpr3aSrO1ajbyit3fbETkb8fvTQv9e0G
	 813Q3jwNesbAN5x0EyEhdllwvLOlzEi3anWXWbtR2gPTlWkNHNdvkYD7mWc6loltlOxYg
	 Nl1u+lKo8agKYRI4UyV4fLnvNofjoZ1NovhcJdQKiU71He6vwnZxkfHBB0SF0AfxmVk3a
	 Tw50buzPmqjMZPK7mdkLt9cS1llMtNRYRb92O2Tecs9iXwOmjtCOkWjINu0qE+Qou9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646622;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sYTjNuCInASEB6Lz8kHz2CJ01DpWO+fOmi6HLNNHX9g=;
	b=m5nEEr4pCUOlIIRCoRZbi1z0lM5++1MCLSoJzKLEVl40vpdZzEUwqNWkgljLYHuIUiUp
	 YA+hygCyavHmnO2yaKYRhlMtnuGQl96cAGLNT3XawxPKmFxDSczMdoUzO/kwxddHBSNDk
	 yIJw7+8kS8kAXKrJAkbap4Y2yLcmpowGdkLzlpo7/p79etVCO2vagOntl7QE/4MtQ8y5g
	 mGFupTdCoaVSUfw5B71P7LiRsoF4p9moaAmvFOT2LY5PYS9sB7beeeBbDhR+GzY5v4zAv
	 5nvj3EpvdckcvoaCT0zYx+cyzI0lJ6R/nOL3sHGTEtxIJIq++ZMyxIDp6ItMboMbG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anRF+0rU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A9ls8OiM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3599E606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3599E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anRF+0rU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A9ls8OiM
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQtKP862934
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:17:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sYTjNuCInASEB6Lz8kHz2CJ01DpWO+fOmi6HLNNHX9g=; b=anRF+0rUKGRzlUge
	gtKGoGecJe6CY7b5uN4OTiZ2NNVcvL5MB3/4evmh9nWtnG87F+9Iw/l97AtYekcs
	vJaZIFSBbRTsOJHEM/yJ+xR9hkbD1P7ZGYYlMFESxU0cLGBAyX5bLWjTjlkQm8xn
	JComuEXxriDsd57/HAY1lwWppylqc3k9mcO0eIbaLQaPPrDo19r6qfQ1Xigg54ls
	Bn3pSSvkE9hYe5+LBN+xMLYBk0ryCJU3c6Yl4cYUnER96gKQnfSFO3RVwPR9BaRo
	fcE0SL6HWEqgCluXisk4r/wZtAdfHMfAU6XO49/iU8HMq0GCe6Mv70EzmJetdayD
	IGMdTw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbc6ym-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:17:01 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0329e57eeso23578105ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646620; x=1798251420; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sYTjNuCInASEB6Lz8kHz2CJ01DpWO+fOmi6HLNNHX9g=;
        b=A9ls8OiMzL+65nDj7nNqJgoPkPzEEyVwI/2oHr3x3+q/eZwBJWpU+trlR/KFvHMbgZ
         cIKpBDD4k03S8eKRebhuEKVbZHimbPPWeun6m0mip3SWsscc0Bnp0CiE4jNIN/tZuzab
         GKdPg/A3psiY0DdKw3nxLY1VF7Ji+00Khw3gqUBnX9ZQ+OVPA27tia+hhtl8IyYyrz7z
         ZlHsf2Ra7e0frsnruBTCasrQQW5/1VqhN8DYpfRHN2srRPyJdpffOP14Z6PBlKQ7YEgT
         AahQEPjMBo5yhwf+Equ8vIaUwOpK4NgKeB9EEjeaNqbp7by7y0ClQOb88MB8Lh7KR8V7
         AR9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646620; x=1798251420;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYTjNuCInASEB6Lz8kHz2CJ01DpWO+fOmi6HLNNHX9g=;
        b=AammAi0REp8FT6/C+iw/HbrHxm8n2b0YlwwFbVnO45yYpaS3MHqagSsyEQIs/G35QS
         8NC18UPGa+1ZBCwR3N/w4xdiXLRWvLTDQQKf5/RboexdHpqpVK5jcR7nC3GIKvZTIZeR
         11fqJvOLbrQREw9dRq4vSBa9uKUo+E3OaVgrer5YPTBP3H343vGrxTWXsbRl/lynoIk5
         vYfxhq0GqNoDx9H2iQup2aSPxFFcBzvWAIZwpU3rrDBeTLBBExu3Wh9Wl+GyFdwyYzsP
         RejsvS7okNkQbZEv9RNLYLN3AIGrYfYYtUC/Xf1hmKUVxy8DevSw9Y2D5v9gpQ4FBtO+
         k7CQ==
X-Forwarded-Encrypted: i=1; AL+hErGVPAFlnhvaWF1HwPA4QGPdZh0HvDQSQLMp40tSrpNmk3m16JZvSdmY3W1L53dGjyqgZdQrCkflh2t24XI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvLZBQd6KwbZiERAe8W716NroOfCyHOiMQuMtUuQCTn2DCDYyV
	4MHP70NiZK29+Je7inKiFsxIu1dw+ExQTitRWXZZSJF1dXaRnQpJ3fPufyjwc1jonTeSQrfP2Nw
	1VW4A1RKHFS2nm7hCp4j9fxfbxox/NGgJBZ1EfT03WwsWNwBTab6QIlRKQuEn7/t5q3A=
X-Gm-Gg: AZFdTZdtKVusBnaqDC/XxEZAenBC2CCrJAGE2Jj1gnX2iTJGbwaG/NjrIg4YJgVp1UM
	nxc54QzHArDIl4RCE9zEvgXzAxFws83LEaRl0Ft1WA++FetgR+IZFXea2O9Cvw19sod7OVaXGjr
	vyP7GYh9l7esiitXqtbT3jfErRR6Pzkdo3UiiGnQliiTRtKsWMNtrEAQ/nWyghQdoOXB1nV9jAw
	2HPkh8Qm0QalwWbjQC2T+966wfznUhDTkAtZIH37z99dXOR2aYg3tbsZPetTDWL8EU+BLMupcAP
	Fadal5NWW2IuhsoXumOqAfHp3apxlHGCpU4Wq8rav2ZGt3LeDsgiPJ9bgDLVchoTehU017IaF1f
	ts3sm0NwlLJFN3vWxv8JkfbcEwKDARdniktww6X3VUQXes+qg7xZX/bloM1OCOE3hP8tfBrH+6s
	exroS93/I7LVfRLAVkLRQ=
X-Received: by 2002:a17:903:1a6f:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f590d90ea2mr2063495ad.11.1797646620311;
        Fri, 18 Dec 2026 18:17:00 -0800 (PST)
X-Received: by 2002:a17:903:1a6f:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f590d90ea2mr2063245ad.11.1797646619836;
        Fri, 18 Dec 2026 18:16:59 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:59 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:46:02 +0530
Subject: [PATCH v7 6/8] wifi: ath11k: Add support for MHI bandwidth scaling
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-bwscale-v7-6-060f9fa00d66@oss.qualcomm.com>
References: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
In-Reply-To: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=2825;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=00qFRlBmsgrZNkzmQzVjR73weDySzBF2Lznxsr3nfCw=;
 b=ajqTQWzDpvodKTdfXqy/ahgNbhYLVOjw4K5VNnflf+rbxD0bZZT+LeWvnwcGKdpzVB59HblNG
 SU6HJ5BK1RiCgHxScZx38hgmCYjDDxRHfu3eoLqHx/0UKvK5cP2n6RV
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: pRa_o-QHVkhGCqCPzNIWoFTuu_RJhg3S
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX3Ii0nk13Z9Ij
 tGSgOrJYqKR40CrYK+bezgz+PlZPiak6zFWeSUuk10nudxTsUBHPTNb3viU6Gcs0J9c4TvFWXTY
 hznI5JmZXJuggtbuTcNNVUW+kVzdDS4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX7kUOymR1yACv
 RVon/KthoVZt4mw8wn0/UEsyIawMErkXz4FMK63+orWqzM7PEmqoC4ts23HuOKTviILuxFkPP43
 0+wgjRl0hZpDJn/8+dFdQGKOF5Td3F2pyjhNPcGFmPdg4EV4T3qx8+V5vOZHBpSbXRXIac0n4T5
 tFSOylT8YTLUj7S1thv1LC5OM1WQ8T+Nr8q6yotwqJQ0XzfS5Xm7WkFhi2nbwkZVL+VCP7FJpm5
 k9fGdcE13iwPPQrvnaNI3IvwLlxI4ssrNP2pzV5jraSSb7mJlDpWjsl/Sz3s+0CT0CevPIXM6xy
 Rp2yQPzal2qDp1skOHrVrTm4XkQP68WIcNLGTUVN4BuaBCJy+b6xGP1TOt8xRmmink3d6IQnJTZ
 3H1vrOrO/jrJ7j5/p5qxQ2sYhSWwvqy9Zh85cdASHS6NTnN7xCIaXdH2E1fTtqHoLjWcYH1KSyJ
 RKOzYar4QLxGf9mpnOA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25e91d cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=7uZxxMFRC7_hs3sx8zEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: pRa_o-QHVkhGCqCPzNIWoFTuu_RJhg3S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190008

From: Miaoqing Pan <quic_miaoqing@quicinc.com>

Add support for MHI bandwidth scaling, which will reduce power consumption
if WLAN operates with lower bandwidth. This feature is only enabled for
QCA6390.

Bandwidth scaling is initiated by the endpoint firmware based upon the
bandwidth requirements, if there is high bandwidth data endpoint requests
for higher data rates or if there is less bandwidth they request for lower
data rates to reduce power. Endpoint initiates this through MHI protocol.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04546-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Miaoqing Pan <quic_miaoqing@quicinc.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/mhi.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mhi.c b/drivers/net/wireless/ath/ath11k/mhi.c
index a6c9ff112c68..65637fba92d1 100644
--- a/drivers/net/wireless/ath/ath11k/mhi.c
+++ b/drivers/net/wireless/ath/ath11k/mhi.c
@@ -20,6 +20,7 @@
 #define MHI_TIMEOUT_DEFAULT_MS	20000
 #define RDDM_DUMP_SIZE	0x420000
 #define MHI_CB_INVALID	0xff
+#define MHI_BW_SCALE_CHAN_DB 126
 
 static const struct mhi_channel_config ath11k_mhi_channels_qca6390[] = {
 	{
@@ -71,6 +72,18 @@ static struct mhi_event_config ath11k_mhi_events_qca6390[] = {
 		.client_managed = false,
 		.offload_channel = false,
 	},
+	{
+		.num_elements = 8,
+		.irq_moderation_ms = 0,
+		.irq = 1,
+		.mode = MHI_DB_BRST_DISABLE,
+		.data_type = MHI_ER_BW_SCALE,
+		.doorbell = MHI_BW_SCALE_CHAN_DB,
+		.priority = 2,
+		.hardware_event = false,
+		.client_managed = false,
+		.offload_channel = false,
+	},
 };
 
 static const struct mhi_controller_config ath11k_mhi_config_qca6390 = {
@@ -311,6 +324,21 @@ static void ath11k_mhi_op_write_reg(struct mhi_controller *mhi_cntrl,
 	writel(val, addr);
 }
 
+static int ath11k_mhi_op_bw_scale(struct mhi_controller *mhi_cntrl,
+				  struct mhi_link_info *link_info)
+{
+	enum pci_bus_speed speed = pci_lnkctl2_bus_speed(link_info->target_link_speed);
+	struct ath11k_base *ab = dev_get_drvdata(mhi_cntrl->cntrl_dev);
+	struct pci_dev *pci_dev = to_pci_dev(ab->dev);
+	struct pci_dev *pdev;
+
+	pdev = pci_upstream_bridge(pci_dev);
+	if (!pdev)
+		return -ENODEV;
+
+	return pcie_set_target_speed(pdev, speed, true);
+}
+
 static int ath11k_mhi_read_addr_from_dt(struct mhi_controller *mhi_ctrl)
 {
 	struct device_node *np;
@@ -387,6 +415,7 @@ int ath11k_mhi_register(struct ath11k_pci *ab_pci)
 	mhi_ctrl->status_cb = ath11k_mhi_op_status_cb;
 	mhi_ctrl->read_reg = ath11k_mhi_op_read_reg;
 	mhi_ctrl->write_reg = ath11k_mhi_op_write_reg;
+	mhi_ctrl->bw_scale = ath11k_mhi_op_bw_scale;
 
 	switch (ab->hw_rev) {
 	case ATH11K_HW_QCN9074_HW10:

-- 
2.34.1

