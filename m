Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900080;
	b=e84vItcizAgh8NcIo0RvslxfjFlsVs0KiC2Arj2sU+8neOD5xEwP+D8u2ghquagNoATy
	 v2Sf6k5iSJbn/TIK/lCyqgD1wpwMi5sS4oMVfN+P0kGs5l1/2jipBN35gh9SztRHtoR/W
	 YWCFrCTgU2d5W3VdTRsxMfW/4JtquZIqD5ySBLzYJsUP+hNQpgezBoCceGVK5B07KC23V
	 LPgLq4rK1lMZK4tDseccdWW3HHBu9mNChfKWUeoM3mhd/idWtDCyzBNhgVML+wbYEqAyn
	 47MzN3dJ9syZUxJNrKvExrVArWIRbVvn9Caa3WTMuVrRqPlg2xWmWOhI6+oFL43tZJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4FTKOjpjqxbPIrAzsyoMQ1WkgT7f7jUK/8giPjjChIU=;
	b=AubLDmOMzfRBTls6KV/hPJwxibKGZ6ROS1HfMezFBcFF95dFr4JxRh59llAurasBaT2u
	 HSq05HZsQV2w/c2EeVinU2E87ITq99/+C2tLEdmf88R5BiXxs1DtqIkPbDhTFwG9PWIHK
	 aigusq7Ayriq6AKo9t3WScCCk6lzsdYGLvnJXjjkeUtUHR+9fiBKRRKl6Ov89lvnx6kU2
	 sKlWcBfstqfBRMfUmg0UbOM20RZ7BC+FQzfyxus46keDBqeyv94ixXqm8hpffxBFkbY2K
	 gCWNrWZgGJrwa05NIeYN+XXABZHE0XubybyxuZq9pnx9iz2p9optvfTQG+iu0v3vedg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCFOWo0+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TTUslYN+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A73606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86A73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCFOWo0+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TTUslYN+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J9X63178419
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:54:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=4FTKOjpjqxbPIrAzsyoMQ1WkgT7f7jUK/8g
	iPjjChIU=; b=bCFOWo0+cjx6PL9d76lgO2jhT3TgTtNUpgsx9BNbe2R7J65MJ39
	e0lFX/ax+GPFiWedgLG1DucVDoTJ39xjQx1vaCvzbmQMGRs99NxMAB+eq67IzGOk
	Xs6Xt/Qvp5FCLE+FhUyBaLxaCf6gaS+9NKPf2Lt6vZp8l7GaR4CDUNBz9+PMsS2x
	WXOh7hgYAxS3lYKq3dKcfBl5VjMK0rWOyxrq8w13181RarcVrJSFBaDy0yIrDCat
	6+TZIiohu66vKLhIHDOeaGJb1Lb9JQpw6kTCWlnmjhdqamLXftfyMNMTh2GisWaI
	LM7L2TiJajdjdYmFoJ5y96v1Ga6UAvzoWRw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8gsa8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:54:39 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1655b89d2so1321786a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900079; x=1797504879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4FTKOjpjqxbPIrAzsyoMQ1WkgT7f7jUK/8giPjjChIU=;
        b=TTUslYN+/oLLlOWjbaR9H0EsSNb26OauttIEARCaJoG/jtH7PDt9hnCsQ7YnLSAt2G
         pmmzWdknGVDaDKzVLNHlslvuei1OlWBlCoCDfr53ySdbWOq6c6/ejJtLH51VzJ8ssvbW
         K7kO0t0lGwkbHPmJ4leV8JXaVuL0SkgiQx498pR/ITaZAsOXXUd7K5PC3/6QNExtCt9A
         Qem90JW9ASJX/eDf5j0iarHEtyFSTpgxUluFo8P4nxsN3WVUC3jnoZPv+veiLDNX+OhN
         VxGAT91rolJU7qXFXIwd2AzgfIr0D9jU7Ph81/2bnSIO+CSK8TvNDaw5G0Vm5o89gihL
         rYVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900079; x=1797504879;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4FTKOjpjqxbPIrAzsyoMQ1WkgT7f7jUK/8giPjjChIU=;
        b=BU8ogjUUubHSF7gg94hJVn1Dy1muxsNP+Pw8NXLqk2BMX/YRvmFXUzVFQMou57Zkv6
         PQNt1rB/20wra0Gu1ddei1L+bxW3s5XL48oesljTZqYTQBp+V8xK3OgSLbBgmkGSOWfw
         LzmXpXMlyGUQBtnM7qGF676cLCrcGnkpjIBA5li5ZE86zcXfOVDg7iFWCIdDQI2czVTi
         5czCoZzXVpdctIGn0DF3+lCO/mYSfgf2vq7aJf3qDU1PWp42vSAqOSNKWweoQIS17gE6
         QMPmaFaoG0neSVY9/qKj0xSWrHAboo5w2GJ1cKuf8Mo2i7jXmv/MKKSft20hyDna6LD4
         ON7A==
X-Forwarded-Encrypted: i=1; AL+hErExouNqzwEM53V/qgy5FL24CMlz9vBPzgfod5TOrp/hev1HYxWaVZh0Nr6S/0Bfhauig0yVSjcerOEJQv0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WY5Asv2d2wYH/35tOemqirojycdZTwwlxsuc4Mgdwm0yXZ5uC
	T/jki2NHwGgI8w6x+DCXtar83hgW6j5w3KenR4PO1MgIFXUdg9dUS0obyYA/82tEsXYRqdUuxCL
	tV/R2u7yZ1D2Z+hJxFwRT/OJ6R5zufuiw20tiaPtZ/XeArGEkH2XguCNx57QiXpAlsyWBfDxuOH
	M=
X-Gm-Gg: AZFdTZc0G0mvF6KbmR1CGKibrqunD3eF8Z4zg7hyiyhpUaSH9b5aKbC/5WzbeblWQVA
	M/wo/vrjAq72lRNVIVMYQhOczJKfN3AmJLMteqLBfXj78v+Mq4jfLzSSCXJbDl0n7idQJa3yn0x
	BZHMU+bmlLoTnD2XH5wMFvfQbFkjgi0IaRLnnXLYcYrvCu3Im4hLqN3R/eQXgLU3FIaT8RGyKpA
	NgHmKRvguPrJOp7b0PQGS7/XrMcpbt8YWGosUoMNqjFtVpGb8ZAuYBbBQKcrV0mN7J+mSDBFwkC
	m2FoWKO4F1ZjsRRH/dBzOC79E0YZ5Y2GVWjqpesRprQnGYpfFVHbdiaaWdj8A8o1ECnlM7UsI+R
	nZXW7wHfOwAL1kxOBsPENjebRLiE3Arwg1A6R1YeoPrHTrb51HwhhAJaNiAlAhZao4G3mBCWT9V
	0e7hor5wUc
X-Received: by 2002:a05:6a21:8cc4:b0:3f9:357c:bb82 with SMTP id adf61e73a8af0-41c5b5d76abmr5434760637.52.1796900078976;
        Thu, 10 Dec 2026 02:54:38 -0800 (PST)
X-Received: by 2002:a05:6a21:8cc4:b0:3f9:357c:bb82 with SMTP id adf61e73a8af0-41c5b5d76abmr5434736637.52.1796900078542;
        Thu, 10 Dec 2026 02:54:38 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm3334365a12.24.2026.12.10.02.54.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:54:38 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
To: andersson@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, mani@kernel.org, tingwei@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com, monish.chunara@oss.qualcomm.com,
        ppareek@qti.qualcomm.com
Subject: [PATCH V3 0/3] arm64: dts: qcom: lemans-evk: Update SDHC storage support via overlays
Date: Thu, 10 Dec 2026 16:24:25 +0530
Message-Id: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a84ef cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RDglhcVZbWLw3zPQptwA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: aHCeTky-gA6ungue7ZTJk_mMbme4Ticd
X-Proofpoint-ORIG-GUID: aHCeTky-gA6ungue7ZTJk_mMbme4Ticd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXzJCnPwnV6rMy
 4T4XEy8t97nmvmFljREskJEPeLFnw5AODxIQ1KGJxfVa0z5B17xOZdNBli9UH8v+dOA6OrVubz8
 5fPRdIKQpr740OE4K0HyManpE5vWwA5Zyp/mwYdImD0XPpafoCETPUtrFxXrsqjhqgs58ooKl9J
 PYRdkH52IG1zwQC2coBYOPGN0BnJgTqssMx5FnjmczZCFBoXZ9ccMSEP5Y+w+yQ9IQASPKVV9cg
 UyRKE2jQK8OhnHs2UL4Znb/U2PfO5PY8cuiX77yacj0XxItVyEZ6FvzohxwRLukpzefSKKn76tQ
 TJHVh+OewGt03xpBKNlj6kDaCGVFCULcJG0mAdrl/YUEdW8AYi6fE1o4q0Zs2DkBZTIl+6SIH86
 Z/SVJx4MPizB1LzLVz0INPPu35TUHPbwV+XfMaIGh5q59UaJZI2yqX34bp5ZlBWQoWlq3+zs9GQ
 bcjkmkmDHcnaqIPwXYw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX9nrZfytfjiaw
 a02SHPytEaeyzsLOl8d/V+FYCgroSo+CrQdRH/dHaQsE/9rcTX6IlelLVkyJXLtVJjIRWuDvnT7
 bhDZRmmIEvR4Op9aJEpLpBDYQyF7orI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

This is the v3 of the series that updates the device tree configuration
for the LeMans EVK board to support dynamic selection between SD card
and eMMC storage.

The LeMans EVK hardware supports either an SD card or eMMC, but the
interfaces are mutually exclusive as they share the same controller and
resources. Previously, SD card support was hardcoded in the main device
tree, preventing easy switching to eMMC.

This series refactors the SDHC configuration by:

1. Moving the existing SD card configuration into a dedicated overlay.
2. Adding the resources missing from the common SDHC node in the SoC
   dtsi (CQE register region and XO clock) required by the eMMC
   configuration.
3. Adding a new overlay to support eMMC.

This allows the bootloader to apply the appropriate overlay based on the
desired storage medium.

Changes in v3:
- Rebase on next-20261209
- Add the SD card and eMMC overlays to dtb-y so that the standalone
  .dtbo files are installed via dtbs_install and can be selected and
  applied by the bootloader at runtime, in line with [1]. Retained
  Konrad's Reviewed-by on patch 1 since the only change is the
  additional Makefile entry
- Reword patch 2 subject to "Add missing SDHC resources" as it adds two
  disjoint resources (CQE register region and XO clock) (Konrad)
- Add Fixes tag to patch 2 (Konrad)
- Use the existing vreg_l8c and vreg_s4a RPMh regulators from the base
  board DT for vmmc/vqmmc, instead of fixed regulators defined under the
  overlay root which are not merged by fdtoverlay (sashiko-bot)
- Use lowercase hex for qcom,dll-config (Konrad, sashiko-bot)
- Drop drive-strength from the input-only sdc1_rclk sleep state
  (sashiko-bot)
- Drop unused header includes and fix indentation in the eMMC overlay
  (sashiko-bot)
- Rework patch 3 commit message, also fixing the typo (Konrad)
- Link to v2: https://lore.kernel.org/all/20261125082055.488583-1-monish.chunara@oss.qualcomm.com/

[1] https://lore.kernel.org/all/20260428123725.3457865-1-vudupa@qti.qualcomm.com/

Changes in v2:
- Propagate Reviewed-by tags (Konrad)
- Segregate the SoC file changes for eMMC command queue feature as a
  separate patch (Konrad)
- Also update the corresponding resources in LeMans Embedded specific
  DT
- Rectify the register address format (Konrad, sashiko-bot)
- Link to v1: https://lore.kernel.org/all/20260826113206.488991-1-monish.chunara@oss.qualcomm.com/

Monish Chunara (3):
  arm64: dts: qcom: lemans-evk: Move SD card support to overlay
  arm64: dts: qcom: lemans: Add missing SDHC resources
  arm64: dts: qcom: lemans-evk: Add SDHCI support for eMMC via overlay

 arch/arm64/boot/dts/qcom/Makefile             |  8 ++++
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi |  6 ++-
 arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso | 39 +++++++++++++++++++
 .../boot/dts/qcom/lemans-evk-sd-card.dtso     | 25 ++++++++++++
 arch/arm64/boot/dts/qcom/lemans-evk.dts       | 16 --------
 arch/arm64/boot/dts/qcom/lemans.dtsi          |  4 +-
 6 files changed, 79 insertions(+), 19 deletions(-)
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-evk-sd-card.dtso

-- 
2.34.1

