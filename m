Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370824;
	b=TTPMdqk0KvhIOtfkKZ+rbTpKX0mjhEH6fMAAjOmDGYFni3RpTIYg3rMbe2OIYes/jFLm
	 croGtmsZsBDcWXvaJLiKPZ1kmbGGH7OGWYDrLAMbNU1Iwxr1hkX1AQUTA/tHKrgPp9B5z
	 oNuk74/P3TuU+rcfYrrvIc5fQRa9NeZ8ghZjYSdAfj7ShJPBeccD3rA5oCi6s+a9oLE6e
	 qG7HgutnFJ1aqj6XDrzgj5WDiT017P3Spea63LvQnvNImzX1GFw3fOW6zeV8tjegZ6pLI
	 1jqd/AXVzG0KN2evY6FNlTc2u5rbyTsoRpG/V1hhE5DCSljPv2JvdTrZOe+xHzEaVfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Gw0xgbG2q7XQmiecOcsTn6fnVd0IjqGaGMvEECy9nBk=;
	b=yRjOTyQx+Lb+FLvyr77/nr8gJJ7ylMe+AHcq/UD68SzXOgRZP/m/dYyWc7Jq7x61CXSc
	 cJFN1b61lg0g0Wr41YQ1BrDc6LPeOQcPjp5T2C9cg6k7YtnADicalF907RPpue/Zt2mZF
	 mGIodTgjyfh5DFFP8AsigIinresDIiFmd7kg1kGF7XcOPJ6k19PmpZnFhv3+na1FRaSaj
	 nEczdMlaVDQPiQXJr0X0aVi/cLGcOF8JyCOzRfML1T+d8TGvp41fUioiauQY0DwckJEAy
	 Xewc463+Zas8mSRXkiBQU2E7XA7JGA10WCy/CojZ2tJcIyBwg4uwW1udFR7AGDJXjCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPGdYeh+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YOsrIfS2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2EC0606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2EC0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPGdYeh+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YOsrIfS2
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Hr3o2078313
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 07:53:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Gw0xgbG2q7XQmiecOcsTn6fnVd0IjqGaGMv
	EECy9nBk=; b=TPGdYeh+dtwIUp+ctG+ywe/VPLwQgug9asqKkDpO6KG2LEkuoCI
	+S/lvU+OxvvGIR/womS8z8inYzwhUC3qi38PXXIonzinF76zh3ODJk11/3po0ire
	r4bePCTzFyG2Veun/qmg3VQksin+4BFY9NuV0ucAMjvIqa4CUn2j0A5KtnKO2OjB
	9TSyLBV7DX8QqRjmnWuiz1paQTOS6ky6N/K5v0gA1j7YfXaSfepSprQ8EqOzuAZw
	4N0iiJzq5mrKlNs3LuTuoPQdG08/A0PLVqZWk3GIoEIRvOu38+QxKCtd2xG+0Jxd
	Lhza/r6K4Avn2eHX6o3mRvoPGed8D7iIS5g==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qgfax-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:53:42 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2c415bb8fso142160137.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370822; x=1796975622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gw0xgbG2q7XQmiecOcsTn6fnVd0IjqGaGMvEECy9nBk=;
        b=YOsrIfS25dw+E2YdXRZmio45JIgqTZrlK4zjMtTx7yXnSxIA8mkW3cDYsH3KZ9LW5J
         /jea1z3rJQ0DK1XMeRROF29fvzxFQDTJLLQdWU/AYRCTxvY7irskPYLjoi/UirOdUHHF
         tOIEi+HQxWAmTW4NKf6DKUV/RjCoIhjd5bSYLKYc9GUVV7de3exvNa3ABotwCRbC+yC8
         lERqOiqiSxhmC1Ivj7mS9tlIR/JyEutXT7cm3lS2/AW7b9LyNOsEVlhHlJPJb/p68sbZ
         mIL3QXt+UkOG0EhMnopXG/Uo/YlGpIeduqYxmxIuLDDMjW2akvZebxLg6YSKHz0M3eCv
         1dKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370822; x=1796975622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gw0xgbG2q7XQmiecOcsTn6fnVd0IjqGaGMvEECy9nBk=;
        b=slbE85vRsn/zpP+VSCNbcpu43wMPM2MLGuaQZ32fTH8ksynQQl2A+evpGmV6soJOVq
         cqnL+ZJFTPWpSlgP2HjooOXEicq0IXDQlouMQaoIxd+oWupFPJdzN6ed0jiPvfIYMyQz
         BDZR4KST+YPrsDJ0sMhPsIXVxEXGe6aJ5fwgmtxKYMKfFRFQKZwgMmD3YgnwxLNRv6Nz
         63iW6soBSA1R9FnkO14j2hcQb4A5IHJF8NOkaWk2JJTb2mvK3k2eAVLdsrGPiHojSCCJ
         TW67I/8XPIq/ecWnejpei75mgDkVPm3WYCl5ISBQgknf2bdBW10Xk2JtdEwF5QwiiNtO
         /VmQ==
X-Forwarded-Encrypted: i=1; AL+hErHSzORn+ntpKM2vbrnSWZP32t8/PcwNYCDDq50N53I0DQMXEMYpJl2iFk3C4U1LHPKckk0FoqUZU5oq1xA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3bOejIzZDQIEsloYPtJf02WPta2xy/0pEj1S5Okc/pRtlDyuW
	kKE/lOmbB3rUUiBTfMCVj4AwBijDS1YSPZZjK57e6m9p9gjXUstZEd50qcxcoqNVkcQoNWjXUMA
	eyMMpsobAuJSmaBWR+wUB4igGxpLNgHC/dtyC6N9/EyJvuZwYKBM6Mm1LkY5PXh/hTeA=
X-Gm-Gg: AZFdTZfUDpzBR24LcA16/lvizZYaxirX90O9HRLVj3ElW6mCJCdFwxLYDXmI6VCcMfN
	wf4N8hUCGfQWCf2oUSD6j550sThmroZuCmCKXUpOXN6bTGKG/dihiDb5DmQqd5w+BAmauSf3ZDo
	p7hAR/Ixl9q/QgXLMDXUkpw9vRGnI4jY0tZ7dfEd3k4pgYZmVZ3vCx31AzG24SqSwXMqZI77iIb
	IQ9h9w4lR00QoZh92FOMZFvxfgLWDszMynsiAl8RtHgTuZKKipCoMQj2axR3IbghzeBlF0FNuZS
	rHBRMmg/PveBB6zDcRQ6eNd5JIvD/2ywZjkajxn1HrJeUYFKLfdGVam7JAeqC0fAsvLuYZqxUBG
	dOSPSlrMJfyo9TOHPxrLQQ1aFY4l7r0aTAKUH/5dops06hLs7Fo/PtqL64CRhx/60yCTtXmkb
X-Received: by 2002:a05:6102:390c:b0:7d6:820a:42e9 with SMTP id ada2fe7eead31-7daec8bf21bmr778490137.31.1796370822056;
        Thu, 03 Dec 2026 23:53:42 -0800 (PST)
X-Received: by 2002:a05:6102:390c:b0:7d6:820a:42e9 with SMTP id ada2fe7eead31-7daec8bf21bmr778468137.31.1796370821468;
        Thu, 03 Dec 2026 23:53:41 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:40 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v2 00/10] Add the Qualcomm Titan camera NoC interconnect provider
Date: Fri,  4 Dec 2026 09:53:29 +0200
Message-Id: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b127186 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=L0aWzXBrikdnKLS3nboA:9
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfXziUynnts/W1u
 UywBR3jhiUcfBXwqZ0Mwb0GhTE58G7++Y5iyz8O1+ONHNrbf30DmSpDqfjQUUDlCkGIa8C4Hctx
 RDqUleNFxqsH13BVtqP2acuMsiI9xuU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX+w8zTDz8CRKL
 iC4n4jVh9nVPtfH7qdm1wrMtcH5jvAHnL+SKcHip2DKkyC6uHvro+pAZkEHMCpI7VygTia7Pbwk
 kiypK/4Pp3LA46UYgHYa7fh+l8uuG857KV/LTQ3i0kdIgp/yLVqIw15I9EKeC/AbdyCmP548afV
 2dCT3Jcw8mm8xZHNu6AcOqDu6eXf+R0DeMmhA3bU04/ad3J9WZQGGZmDgucTDl9bd2Cl5IfTJjY
 JKoFKawAkE8iwka3mKVKInERQ5NyK1SQFDCc/Svdrwi+R51PicJHbLbu9DPamyERi3N5rMAesDk
 jfwaebMuMrSkEHMbJ2Q52w/Q6cOa4KIuLkvxXfW/p4VvoLss/3ud6obkwej4+VQsE8oDxgiZsNH
 V7jTmSnNxK9/xWTQliSoua+SZ9YOScGXr77Xgqh7KA9DVWvxR2NSXUo57OnxyOYouPameMY/0qJ
 MpQx5HK27HeIaPv6toA==
X-Proofpoint-GUID: l7oYwqus_jyTTrQDyIJ1fdyzIJ1_8mY7
X-Proofpoint-ORIG-GUID: l7oYwqus_jyTTrQDyIJ1fdyzIJ1_8mY7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040031

Camera drivers can set a minimum rate on the shared camera NoC
clocks. The interconnect provider lets clients request bandwidth on
their camera NoC ports and on the camera AHB path. It uses those votes
to set the AXI and AHB clock rates and select a power rail level.

The series supports SM8250, SC7280 and SA8775P. The AXI rate follows
the largest bandwidth request across the rate nodes, with a margin and
a minimum rate. The AHB rate is one fixed rate. The provider uses OPPs
to vote for MMCX on SM8250, CX on SC7280, and MMCX and MXC on SA8775P.

The provider programs static QoS settings on runtime resume. It logs
and clears camera NoC errors. A client can use qcom_cam_icc_link() to
resume the provider before it resumes.

This series adds the provider. CAMSS and JPEG client conversion will
follow in separate series.

Please do not review v1. The Lemans device tree changed in linux-next
(the new lemans-embedded.dtsi file), so the SA8775P DTS patch in v1
does not apply any more. Please review this version only.

Validation:
- Ran hardware tests on RB5 and RB3 Gen2 with v7.4-rc4, this series
  and the separate CAMSS and JPEG client patches. The tests were
  concurrent capture on all RDI paths, JPEG encode, and both
  together, with repeated runs. The AXI rate followed the largest
  request of the active clients and went down to the lowest rate when
  no client was active. The kernel log had no warnings and no IOMMU
  faults. Unload and reload of the provider worked.
- RB8 was not tested with this version.

Changes since v1:
- Rebased on next-20261202.
- sa8775p: add the camera NoC node to lemans-embedded.dtsi, because
  the clocks and interconnect properties of the camera blocks moved
  there.

Atanas Filipov (10):
  dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC
  dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
  dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC
  media: qcom: cam-icc: add the Titan camera NoC driver
  media: qcom: cam-icc: add the SM8250 data
  media: qcom: cam-icc: add the SC7280 data
  media: qcom: cam-icc: add the SA8775P data
  arm64: dts: qcom: sm8250: add the Titan camera NoC node
  arm64: dts: qcom: sc7280: add the Titan camera NoC node
  arm64: dts: qcom: sa8775p: add the Titan camera NoC node

 .../interconnect/qcom,sa8775p-cam-icc.yaml    | 148 ++++
 .../interconnect/qcom,sc7280-cam-icc.yaml     | 156 ++++
 .../interconnect/qcom,sm8250-cam-icc.yaml     | 149 ++++
 arch/arm64/boot/dts/qcom/kodiak.dtsi          |  61 ++
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi |  47 ++
 arch/arm64/boot/dts/qcom/sm8250.dtsi          |  50 ++
 drivers/media/platform/qcom/Kconfig           |   1 +
 drivers/media/platform/qcom/Makefile          |   1 +
 drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
 drivers/media/platform/qcom/cam-icc/Makefile  |   5 +
 .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 673 ++++++++++++++++++
 .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 131 ++++
 .../qcom/cam-icc/qcom-cam-icc-sa8775p.c       | 107 +++
 .../qcom/cam-icc/qcom-cam-icc-sc7280.c        | 134 ++++
 .../qcom/cam-icc/qcom-cam-icc-sm8250.c        | 127 ++++
 .../interconnect/qcom,sa8775p-cam-icc.h       |  17 +
 .../interconnect/qcom,sc7280-cam-icc.h        |  21 +
 .../interconnect/qcom,sm8250-cam-icc.h        |  21 +
 include/media/qcom-cam-icc.h                  |  26 +
 19 files changed, 1889 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
 create mode 100644 drivers/media/platform/qcom/cam-icc/Kconfig
 create mode 100644 drivers/media/platform/qcom/cam-icc/Makefile
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
 create mode 100644 include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h
 create mode 100644 include/media/qcom-cam-icc.h


base-commit: 799dd936553182df5770dde7f38d94c8337df75a
-- 
2.34.1

