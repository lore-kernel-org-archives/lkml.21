Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582353;
	b=j7A99O+n3GNxxVN0Y0pSicVNsZX87RVb1iil760VRv4rkQkYr4xghQ5uYqMp3FWAIrl9
	 t8Iz9yYXARZlszfeNOkKhUYDCRHzWu3uh0WqUsQdHoOrDaR1NccHThKEsQFvxUuZ16tnn
	 eQO7TydGi2BlC3diNnWdkGPUVvKltpiQeaTfGr60NmVw4EZvEPTAHelCVKqXG6FZQKoSZ
	 pe2BPwXCKaxmqDzOFB7Fe0uSdzf1AgIX/y9LEXMPRKl8bfrpuqQaHyalz6n/fwHyxjqnX
	 KHNQwr8Y3LhZBlJlSxWFbZlMX9w91s8vxGWJoCKCMCHAW8VwVc0qXmqxQCBp+6ZlOLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582353;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nuux/lYjdQzoqDlYiG+xVPUEfaMCkld+TKnngEl3Z4M=;
	b=UZ9OrL29Wit/UPjFXeZYuwpvCfEVdW2d8Bs1dXM7RmILyy20Ee/JxqppaWjL4ys0ggJ4
	 ewSP7tjSzUQ7wBg2Z0M31o28Qa4WNLsOErPCEaFJUdHX06uB6GY7Tn2JVX8VLc07YVTi3
	 C+2KzvNgCR3Udgdn/YRNtQg0C9Lsf8YHY+6LzxEwlqhPpCMu6Tii+sCB8tYQ1E8lnujQA
	 L+hu1ygh914Jn40X4wNtWi1fBylk8KhK32k5DgUidVsONaH9zHzh1O695PTRWRuAZN6yM
	 QxfXExE87VF0Z345EgP2H2fmrPQr0y8WzIuPIY+YwmTv5/+ImmKFZhCv3LA4MFUJ7oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eT4UDW5f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QuzhM9t4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E81606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E81606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eT4UDW5f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QuzhM9t4
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PtTU2852082
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:25:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=nuux/lYjdQzoqDlYiG+xVP
	UEfaMCkld+TKnngEl3Z4M=; b=eT4UDW5fvkN+lbm7vGUlR36EitnUAL6cuJNeEO
	+OGsA57bGcgGYUyPZrnjNtR7RKq1wRQ33NFkUHngCdhft/a+g5MDC1OQq1QPD2H0
	a14VjRPGDvD1C8k0772pag7xgkjSTFZcOqsxYso53hCHiBjHsYv3J1Uj786J4Qkf
	sHKyc0976cKMfPRhjVTP+nG7cd6KONA4eVhmRNkZPu/ErjtaDq0xCC58Jj2wklRg
	8KNqyzCNIIzLciokZMAvc/iDGtBwf2QtVxgFK954h1LYp53U5TjjZ/FctYb8IZA2
	gowIs9rBzU4TsXzuqOv6yGUtcJsLap7z+asHz6F+YzsUooXg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8fy1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:25:51 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso4028670eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582351; x=1798187151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nuux/lYjdQzoqDlYiG+xVPUEfaMCkld+TKnngEl3Z4M=;
        b=QuzhM9t4MzrUHXTAGP6Gqq5y1YqLK+MaBQAPyL1hTp7XxBhBrl+W/xQmxruVPgIu7X
         lG/MZud9ok/dH85BAnysp24BR21smeDiSBiIpQeb/6/KdIhfDT8qpnP9ImiBOypotql8
         0EutUihS5rXnIKDLiqMCZkU/WdLG7MHrXiJECKcZOgbFt2U40qWPII+YzvLVZn9MUPv7
         IXYjr44AGUZF0TG/52/ehowFdVP1kMR/CUzR8iuhEpXRChNeA0FHVJc5qThes8slaS1V
         kD6ckGIf1SWESqb38UJ3Or7BadqFa541MjVsWR91msF15Bx6jw0etjftMO/Wt1a7ezDm
         00Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582351; x=1798187151;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nuux/lYjdQzoqDlYiG+xVPUEfaMCkld+TKnngEl3Z4M=;
        b=jz3Ex7ZC2yrILxMregig1p2TappymPenRyJaDY14UQiifEWRG2r6JN0LwEGBzdfJH9
         xiHTJ+VYrdk+cCTao1QaOog50gZyxixkOxo5F6nHeufmmZYWMlrxVqZoU+HvWQuB4ck5
         yKz8sdi87Uj0glCCNMhmqb2io6Iu9b16RkgKLaN07tF9fELpmFcbBrRxRANPbTBfhap3
         b5jsL+cxyRM8FR9tQK5ebDSZR1oulRo96ynhzizAvq+RBTY4YIGm++2su20OXjAz94Hi
         3B5vPB3co5C0TSgLguSFa2TNrSFzxXIoG96AkxepnpyhmgITbL049FRiwrW1dN7I+Cgu
         uzKw==
X-Forwarded-Encrypted: i=1; AL+hErGzmJOtXDJ/aW58dzkVoBjo1R/flHRr7/AYiAzzd54jYZ2jpY74IHoE3phrDG3wjNJRFmCLKmO+G3s6U/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdr/sN9cJRG6GRZCBIEtGXkJzSVQYkcsmdPJxhg8Dbua8H+lbV
	3w5wzB5Yj/FE957clxLB751ri/GqTCBy0oaPgrJ4Onk3qnfxk/NK7SnJv9almWpSUXpqOHwxhca
	iInxkk2A/SxeCoEkx46WHPHDHxZc58ZSpPnWleyMQBsggHXqSWceFOrCRkaavsgm8QJw=
X-Gm-Gg: AZFdTZe3HfddjYfiWx0ftajM6x0gxwjlQ8tCLOZQvTI6u4tdwbUPDKhWt2L4UD7gdK5
	83fc7a0FoDC3H4PcwZbuaNqq898E62In7A47RSWph+1rrvpAZf5cZZeT6nUJl/e6etnvFWP/f2y
	jxFRstUN7jScoM4TBjj75QmKeJN5v7XyNUTydSUUV0NTQ9EwCb8g0HZiyKoFtbx9J4uGRT3TtnK
	sMu4T43T3mLmufAUHfM1VFPFIFcATzxuZ9PlmLQNgkKCIDRATbTRoLs+07yadI9ygrH5+cKaoyd
	MiLst+8H+vt8Dz3l0To+aEa+FdTmgRpiPy581Q4x7qh/fxSYODTLfyNaVuyl7+KO0rWVJD44Sbt
	ljMi26qSdoQpK9Vr96mCPMD78mVBm94p8E21TAgF04jABmDJUrYl/PszX9HlQTTAdO9BAe5DybR
	HBJQGBWtrpauq04I0MEgBEppsM7QcUfOi9wJJH+yID5Hc=
X-Received: by 2002:a05:7300:3251:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a725c77bemr5624260eec.12.1797582350715;
        Fri, 18 Dec 2026 00:25:50 -0800 (PST)
X-Received: by 2002:a05:7300:3251:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a725c77bemr5624237eec.12.1797582350204;
        Fri, 18 Dec 2026 00:25:50 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm29267944eec.22.2026.12.18.00.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:25:49 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v8 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Date: Fri, 18 Dec 2026 16:25:25 +0800
Message-ID: <20261218082531.536405-1-shengchao.guo@oss.qualcomm.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: b59Uzn5qRyN_ubtcByS-vg1irXa3kjK0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX8y3hDshbcMpb
 RUiz2yS0n4BkL7+1mQEAc0JdOnMMnXMw+Ys5apeNrUrXgiKtkN7w574ns03EBcrSlPgjgVnJm0p
 V83T5CD89nPCDzmUS7phua64uFKFOag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXx+CxHbqOijrb
 1QIdNSw8tUMegqyWiErCd4CX7n2YGmDdMeui9d3kDGuasdmE1/tk+dmywUotPc7qjokvOcDLpbi
 93knfwyXZhKgI4gwDZlh3lAK7IT+DosDjZr7bZeyF3XTBcsYqOiWGAtqLamE4AYQRkVpvUTQSrS
 7Zbgb2so5z4Oeh3YM+igp6g2wXbsF8KyqmopnNJhVERdIOQy6zn4mhk1zqFOkCRM2lHgmEoaO/c
 1vueqsUmtSwID2nu8atTkJ/tPHkMxe2CxQDJ13P3ttKcEhJhuX2B944gp2qR99r87jTfoQlrZdE
 8nLne1vJ6tiX/Qq0LyWTE3gDcNq21a/09iDWTGfJFDEHc2r70AFRYRwXqELgUDbTlu/NPk9nu6e
 Nv0YobHSYf+ZjNesoaG3yaYz3FJ8iClAe3rqDALtxYCQ/SGxydt9JWKJIMqZTdYiVeAWG/AQ6Ay
 inlkWteXgS0W/KjJTBw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b24ee0f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=dOfCPqv2FZZLksj_bNUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: b59Uzn5qRyN_ubtcByS-vg1irXa3kjK0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

This series adds the CoreSight trace topology for the Qualcomm Nord SoC.

Changes for v8:
- Add labels for NSP2/3 TPDM nodes
- Link to v7: https://lore.kernel.org/all/20261211041204.948381-1-shengchao.guo@oss.qualcomm.com/

Changes for v7:
- Add label tn_ag for TNOC node
- Link to v6: https://lore.kernel.org/all/20261210035442.762233-1-shengchao.guo@oss.qualcomm.com/

Changes for v6:
- Drop stray blank lines at the end of the DDR0-3 TN in-ports nodes.
- Add nsp2_tpda, nsp2_funnel, nsp3_tpda and nsp3_funnel labels, so that
  board DTS files can disable the NSP2/3 trace path on boards where
  NSP2/3 are not available.
- Link to v5: https://lore.kernel.org/all/20261209084023.534529-1-shengchao.guo@oss.qualcomm.com/

Changes for v5:
- Rebase on next-20261207
- Drop RFC tag as dependencies are cleared
- Link to v4: https://lore.kernel.org/all/20261130141919.105669-1-shengchao.guo@oss.qualcomm.com/

Changes for v4:
- Rebase on next-20261127
- Add arm,primecell-periphid property for tnoc and use arm,primecell
  as fallback (new dependency adaptation)
- Drop cti_aoss device due to it has issue to powerup on secure device
- Link to v3: https://lore.kernel.org/all/20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com/

Changes for v3:
- Rebase on next-20261110
- Drop RFC tag as dependencies are cleared
- Link to v2: https://lore.kernel.org/all/20261028075044.431228-1-shengchao.guo@oss.qualcomm.com/

Changes for v2:
- Tag the series with RFC due to dependencies
- Fixed the ddr2 TPDM labels: tpdm_ddr3_llcc_2/3 → tpdm_ddr2_llcc_2/3
- Renamed tpdm-nsp0-cdsp-llm-2 → tpdm-nsp0-cdsp-llm2 so it matches the nsp1–3 nodes
- Link to v1: https://lore.kernel.org/all/20260922100850.527109-1-shengchao.guo@oss.qualcomm.com/

Jie Gan (2):
  dt-bindings: arm: qcom,coresight-ctcu: add Nord
  arm64: dts: qcom: nord: add CoreSight debug nodes

 .../bindings/arm/qcom,coresight-ctcu.yaml     |    1 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 3077 +++++++++++++++++
 2 files changed, 3078 insertions(+)

-- 
2.43.0

