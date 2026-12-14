Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247289;
	b=eVGMAWeOAwYpfoW1MumxsyOJZ0u0mwQ4Aoo1fsyzaPB4mHXJQH+HvaQUjpXmEDAdARK9
	 UtwRnoU2eTAMUVRqE2P4znz/UFHO1CSqkpc9lgaSA/9fXQR0eZc4xPoEiWpgW8Bax5gSu
	 kFTOO2/D+Agq7WE1y7HDEQdPhWexJ0RWVQZ2iZIg518TtZwXhwQZvASr/uOmOrDEeFFpv
	 g43IKM1V/pY4b3B+Rnhr0P3qaniNJW7flOzXz0KhgUMEgkYWSq3hxldDAJDh1wdFDqNw+
	 ySioEoC/7v5ByK3UqF/B83SRGG1Zh+jg6jG1WE65Q+EQ1TUy/35ujy7J+WauK9l9dAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247289;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6exTpLO0+dnLqf0Bx7hpg0H3wVMbMeTBlpoaZftNRAY=;
	b=xyI7qn8TDitvSTuH7GfJL/k2E6fDQK7fNOFWL7hADxZSsfebt6bIZWQ/WwzlgdQkyiJc
	 Cm+3dPehn8AU3sEpdNTIf+ayp1YOa5OzOydsHr2cOUayMB0whcQUD64Bz38cJQz8S9GPG
	 00TUypt90n6E/XAwtYEf+b2sHztnHGjuexheU92J56ZsiZtYfP5/q7G40BhxtA6X+POP5
	 eWxPvX6rwzrqsEp2do8QryBUbTmbZ3GFaJcg8HJUMFYzJ0LSL+PhvigfCXI8gjhqU6+Ua
	 B/HEU4kdAXYJuVPgXoF0UhFlcslFmNc9fEXxrIMZE78/OTLSQYUdDGjRPNIk5LqBcqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PRuRzHXX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TLI178++;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8B6606A6B0
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8B6606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PRuRzHXX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TLI178++
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHwUx040272
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:21:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=6exTpLO0+dnLqf0Bx7hpg0
	H3wVMbMeTBlpoaZftNRAY=; b=PRuRzHXXmvMJss9DZsqIDM9hOXyVSWjyhiL0ic
	UUtpqvxGCfnvIs6dTs2ULq5pDa33lBsQpaNf4wnaDWOgM8WE5AcSvrLWjOpXs7E/
	GyHi1d4U4LXU0bLzYB/EmnjQs/dtWRdq+HjmlLOgd8/ObNhOs1MMmjRcuQ120QQp
	pnYqNZpBKKaojl+7PE2OG9cV4p3gfymqRZtg29uqTbrPttG9U2BpG3Sb2r9AQUI6
	7o7w+Goxhy6WZkBKBjwGzuY+RDZz3bBtxt1TezNK/fokbHvP2DQ0zTpJQQZa+DHS
	7mtge75yyLfN+t5gG/raTvKkoFd4jUAaIvyMWMCeYqPQa3Nw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2gk7k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:21:21 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so1982455a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247280; x=1797852080; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6exTpLO0+dnLqf0Bx7hpg0H3wVMbMeTBlpoaZftNRAY=;
        b=TLI178++dMg4/LTYH8eq8JVM1PqCSu8FZK7dCu6PRCPJ5knbg1+anBVNed5fF3Mb3T
         LA476DgqrkpNN6mRFCSf40wJihcjUAhxMcKMDBwlj7tVm7IwhiMn3pKprvcGZNtX/kbO
         wHZEJbN+4h/KOKUH4goJWOAp3kpOvcIYcaU06hNyfl+djPFpo3l8W+3e4neuWRxnCWVj
         74wlEHT3mfFVgRZObIrLY9s74F9W1gcVACuJ2z+iV8H9wGnVUUhg2UsqoCAMZHacFryd
         Fo4fPpo8Sp9byorGuh08iQQEa2Ik9sr0xucaC5Is5MQQnI2bp77YeuhoLxDjVCWjyEMk
         B0CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247280; x=1797852080;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6exTpLO0+dnLqf0Bx7hpg0H3wVMbMeTBlpoaZftNRAY=;
        b=oEJnn9GKFIo46zDhobj+hvgl9mxV1hPoSve/6X3mJ3pr2CB6Wy9EqjzhLaMjqhn315
         ubu/WKdg150gsjKWnSP3HhNpPx5D/i3L7DtCCEi/v/AkW6qWt8hEjsY24holGmnmvjGd
         ABi+C0boAEsQ86zGGmQynPcu79poKgkEeFfVlGXVT3MVKNxTskGSwwVrwOglxUHPftiC
         A4ajQoU3FRst8v7YUopBPBNA/QJTZXnohACnf37mjMXgbypslBT4WW3LLrchq9OVJFOp
         4asvW9Jhh1fDAJz6jzuvh7Kh9P6ldgbHp3D64TOINAfceWfe7IfcoSseyjHL4EmG9O6H
         NoZQ==
X-Forwarded-Encrypted: i=1; AL+hErG87RNZd1Ts3rFy9OWF0MS2REFRcrSX+He7gOZBjjee5a+34CWu9F68+VlCF2zXJ4bYYfnlXzYaYHJpp+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/9OOzOs0IAmMDAFb2iLm+m2BN4zBIUS93+h1HI4N56GZPBbv4
	1niXgdtzqjPVTkK0gtf+7IeNTly5av7R1Obaj6dZ2ZoxTRMB96vtI6BzlxUd3YhNnEXyZeH8UVH
	C3ui0ZsaOlATyJzc4Gmh0Bs7YaoHombBcy7aMX0kV3CO9UMlToYt/eiryrc2o9pmtPew=
X-Gm-Gg: AZFdTZc0l9SW3rCR6SPgFObWPsvoLcHTmD43ybtCGxUWTFVEGiZI/2ZA78jG8mAgLMM
	SexT9I3dYIO4dH1nzjNoan6KQDjQA8f6YmVy+XfrwWBahMBysMiajTgEaQ7ETGJiqDp9lSuv4pX
	6VG7vog0jKenFvVAj/t0/F3pJcqwdEweI+TkOr+ORAFf/z0LMLjzOISdlaW3dPs7woqB0AR/FNZ
	3NK7YPVYZRX6Qu6yHLK31E81/814Rg2gFFOAyuKaKp3B+YbfJ365omQRoyfqD3FELfdcR57pyNb
	fmlo8W/rkhUtMUy9eWCqPEtE+anqekLweVfGKdAFwjh0ovRknNc9WdZEOIfarzxfx5uGOiwiATF
	q4EjLg8a6Ah0Rt+HABMx9iSCXSwna3SnT72vW1Sd5uuJsZVfVpsHSqLtZ657ahjfggq3+hwVr6/
	k9VgY0UikR
X-Received: by 2002:a17:90b:3c91:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b8ea036353mr4134981a91.56.1797247280551;
        Mon, 14 Dec 2026 03:21:20 -0800 (PST)
X-Received: by 2002:a17:90b:3c91:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b8ea036353mr4134954a91.56.1797247280046;
        Mon, 14 Dec 2026 03:21:20 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm18164202a91.11.2026.12.14.03.21.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:21:19 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Subject: [PATCH v7 0/3] arm64: dts: qcom: Monaco: Enable SDHCI storage
 support
Date: Mon, 14 Dec 2026 16:51:10 +0530
Message-Id: <20261214-monaco_v7-v7-0-75d69e816c73@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACbRH2sC/0WNywrCMBQFf6XctQl5WFO78j9E5DZNTcQkmrRFK
 P13U124OTAwzFkgm+RMhrZaIJnZZRdDAbWrQFsMN0NcXxgEEwcu+J74GFDH66yIbNjQN13TY6e
 h+M9kBvf+ts6XH+epuxs9boHNGFL0ZLTJ4L/JWc0ZP9Y1lUoKJSTh24fLlmo7BUx4ijnT14QPH
 b2nZWBdP0nA7qa4AAAA
X-Change-ID: 20261214-monaco_v7-380fd8b8dabc
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <quic_tingwei@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, ppareek@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797247275; l=3841;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=bexUd9MERBZQjXmk6gSmYvVVigAIIYYrYWXHWsyABPY=;
 b=aOI0TZJVVCFIQTSTPobqDUf97NO8fDStmFXiVkthDnNFTmyOpYvW+WRqD0IXB1omgI87rd/SV
 /OaV2xOynVnDs8rMbd0QeLfiEiecHcW6dY5WmXznCH1gx4+X8Bl49yh
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fd131 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DoTbGmFBaPhjVMBWijMA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: HZyJ965ZZaB6y4RVcQ49ZZpWqMKRlTOm
X-Proofpoint-GUID: HZyJ965ZZaB6y4RVcQ49ZZpWqMKRlTOm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX4QH8dEXe4EZO
 JkatsNjDjk2tWlEjmnqrry8zC2PLZJdZtyH7o6QbLPYCHV+vntH7gig/VpoJ65Dvvg5nLJ8pn2f
 RrTrhC3KC5AX8h2dEqRRquNNvsrDWGtDL2BnYb1BIMuzpCZPF4lyTtMsWD+DdKGxFGfGLVVdKe0
 19+UqEcEFR5RTiU6X48I7fNmLvQevnvFt7m4RwQXpMKmRGD89/iDn8lluQRrRyB5Vyttz+6Id1C
 x3zXPhh7MKCF08LPvyrH/8vyaapEQW7KGIZq8AMHoCgnJQd98IDbX6VyOpt5kpZNCntrAf+HJz1
 a9iZ+naoOQurFzHxCs/Vt4I+xXFj5rJenwuWWDTVe1mUfqm9XlMlLCB43HaLhKFVFXf+S5wNkXN
 srMPQCgnD9EBBAuGIcP7vJ+I1LRBljU/DOuv5Q27mMPh6j0qrv2LLDt+gVCmv7niplOCVaWk6Bz
 waXHKBh5jQcjAbSfeaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX8pEYB+6BH/3H
 LiMyYIknmovTlA2onoUrMEHmO0vvxJRdEdWq5oa5MPY+wq1rQmn2pDFMnBVpfkLVRaUzX++/2vW
 5Cz9qkixs/M1JeitV8ykOsFEz78IS6o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140045

Respected Maintainers,

This is v7 of the Monaco SDHCI storage support series.

Changes in v7:
- Add the SD card and eMMC overlays to dtb-y so that the standalone
  .dtbo files are installed via dtbs_install and can be selected and
  applied by the bootloader at runtime, in line with [1]. Retained
  Konrad's Reviewed-by on patch 3 since the code change is only the
  additional Makefile entry.
- Reword patches 2 and 3 commit messages to explain the DIP switch that
  routes the SDHC1 lines to either the eMMC or the SD card slot, why the
  soldered eMMC is described via an overlay, and that eMMC support is
  retained through the eMMC overlay (Bjorn, Krzysztof)
- Use &{/} instead of / for the root node in the SD card overlay, so the
  regulator nodes are merged by fdtoverlay instead of being dropped, and
  fix the indentation (sashiko-bot)
- Add supports-cqe to monaco-ac-evk, which also uses sdhc_1 in eMMC
  mode, so CQE/ICE are not lost after moving the property out of the SoC
  dtsi. Retained Konrad's Reviewed-by on patch 1 as this is a one-line
  addition of the same kind (sashiko-bot)
- Rebase on next-20261211.
- Link to v6: https://lore.kernel.org/all/20261105101955.3732723-1-monish.chunara@oss.qualcomm.com/

[1] https://lore.kernel.org/all/20260428123725.3457865-1-vudupa@qti.qualcomm.com/

Changes in v6:
- Propagate Reviewed-by tags (Konrad)
- Rebase the changes on latest tip.
- Link to v5: https://lore.kernel.org/all/20260826112456.482982-1-monish.chunara@oss.qualcomm.com/

Changes in v5:
- Rearrange the Makefile entries in alphabetical order. (sashiko-bot)
- Rebase the changes on latest tip.
- Link to v4: https://lore.kernel.org/all/20260716142445.2767955-1-monish.chunara@oss.qualcomm.com/

Changes in v4:
- Remove the redundant regulator node - vreg_s2s, which is already defined in
  base file via another merged patch. (sashiko-bot)
- Update the base monaco-evk.dts file to make it storage-agnostic by removing
  conflicting eMMC specific properties. (sashiko-bot)
- Link to v3: https://lore.kernel.org/all/20260701081715.2580329-1-monish.chunara@oss.qualcomm.com/

Changes in v3:
- Update the patch to handle the supports-cqe property for monaco-monza-som
  platform which also extends the monaco SoC DT.
- Link to v2: https://lore.kernel.org/all/20260616130347.3096034-1-monish.chunara@oss.qualcomm.com/

Changes in v2:
- Avoids using the reference to direct supplies as dummy
- Updates the eMMC overlay to remove the static UFS host disablement and
  vreg_l8a voltage override, allowing DT-fixup to manage the UFS-eMMC mutual
  exclusion dynamically for flexible UFS/eMMC configurations.
- Link to v1: https://lore.kernel.org/all/20260227105055.2364348-1-monish.chunara@oss.qualcomm.com/

Validated on Qualcomm Monaco EVK with both SD card and eMMC modules.

---
Monish Chunara (3):
      arm64: dts: qcom: monaco: Move eMMC CQE support from SoC to board DT
      arm64: dts: qcom: monaco-evk: Enable SDHCI for SD Card via overlay
      arm64: dts: qcom: monaco-evk: Add SDHCI support for eMMC via overlay

 arch/arm64/boot/dts/qcom/Makefile                | 10 ++++
 arch/arm64/boot/dts/qcom/monaco-ac-evk.dts       |  1 +
 arch/arm64/boot/dts/qcom/monaco-evk-emmc.dtso    | 27 +++++++++
 arch/arm64/boot/dts/qcom/monaco-evk-sd-card.dtso | 72 ++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco-evk.dts          | 11 ----
 arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi   |  1 +
 arch/arm64/boot/dts/qcom/monaco.dtsi             |  1 -
 arch/arm64/boot/dts/qcom/qcs8300-ride.dts        |  1 +
 8 files changed, 112 insertions(+), 12 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-monaco_v7-380fd8b8dabc

Best regards,
--  
Monish Chunara <monish.chunara@oss.qualcomm.com>

