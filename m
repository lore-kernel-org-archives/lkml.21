Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844758;
	b=J49yr4DH4Ty70gxAW27Fr26OGnlAsGgwB47CcVw8Ggf/KwnhtIH46GJH3ZrJtKndFpBe
	 9xw7ax4f0R2wdna1JEkIAjevCb/Dy4pyrMR0a2z5IuoksD8eWqEuXqYhgPjpKcK9IHJRd
	 VVGg/MSv47SHB+OujFu1rJ1Rq3ybjRKoXIGD0q+SGJE1JBMiNor2szr5Bo8wn1TpZV2Ee
	 T5TtWn9p4eOK6BMyNSBHIdLrrFTEAkP0MsPl5cbjY41H6gsHKZ3EpB4hEadFdsCWJTPio
	 OrHf1UGihn88KC0kLQ40RnPMyKJZDDci6wDItAbEJQuta4I+V/pHBiuDwxz5IOhBeSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bRGeB8RttodrmpY7WcRIRir7R+x7L4FC4HgyInHjjvY=;
	b=VXgS1eqSV02lXytiDBVVQNCOtSvEnuXpRa5CaMM57ss6x1Rp47FLdH5fDOZIb+sMV+kt
	 Cs3XX+WRpsIdi2iQT7UxUoSCm4Qe6YEAVEtRH4pX6HBSn7nHPB8jB/KkL29fh26x6iBJF
	 kklU4L/kFhmNH0hTm2QVK8yJ2STc/SYX3R57ecZgDMcqjKdSMhgp6ci0rRTAF/tWH4f/I
	 qud4nANT/CQsqgQeUxmcb30PLaMVw8NVJoybtXMcKRI7f1b6WL8gj2AEQ8L5l5rqPtkfu
	 I/K1tWgYxDBHMss9rULakcJwxcA688b5IWJ6OgbWXrofK5nh5Ke7ClpalOV2cJoFYtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T7atUdkg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IETquMCD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72385606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72385606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T7atUdkg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IETquMCD
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fs6Tt3041205
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 19:32:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=bRGeB8RttodrmpY7WcRIRir7R+x7L4FC4Hg
	yInHjjvY=; b=T7atUdkgMfdUKxpS/q0+n274kMP6BmrFb5hMe9MoVKImlwRNgGU
	Xv9ZERaUfnwNY6voHC/qLrs7R1pO53CEYAe1eUGFGE/vKVyx9zfFBTQBuHUNpnlM
	Cfn1QgkHmbTA7U9DLrfXq9BCz2yfZPG0jYGgkM58nFCmW0yu0k+7Cvi48VCemVHa
	FGdZpGxe5R5QeNF1OCUUd+S+j0Kz0l2HSwNei+f+vJKmC3CqLYAD7By28aJmZ46U
	5pBwzPiI4nQkeScGLEUH5jRiOhhYeAwHxrdLxZ4O6sKZsE56pgf0D2pyvMzO/1ms
	rSQV/u0uCX53itynDlAp/VqxBAmwDeqeqDA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amk6v2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:32:36 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e1b177df04so977809b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844756; x=1797449556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bRGeB8RttodrmpY7WcRIRir7R+x7L4FC4HgyInHjjvY=;
        b=IETquMCDE4GfAEeo/fFfnsZL6aYuqMxx65YScr4zhdf8CDgl5N3P9J/g04gRb1yIXQ
         Dzyexv7PWfXnAZRHl7CMVediS3rb9HtMVzZxgCQhxGUSe8+GTt+jrSTNRwX96125cXCU
         pvNI937rx1melJUdBpbBWNwFkcW7VnWTqGnt6VvLODHtuqh7Zsjk74i4eTdXpFzRNuml
         1ZMteD4J1hf3vOdET2DtXyKZ1tDxaGYgeyXFrebZww3g69bct7crNURsadrMaKg9Ubya
         XzR7gI4KjlUQSMHbb60ZpL9PW7/DN4BHBqn8Ra9Ll3jmu8rse3aZ+ZlG1p6YqZ6tR+RW
         rvlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844756; x=1797449556;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRGeB8RttodrmpY7WcRIRir7R+x7L4FC4HgyInHjjvY=;
        b=fOaBiSYS4g1gKnWa2fsFEUzQANIFBmZ+e+E37AXc/2hAtop+7mJiHpsALIcjcXYZXI
         YkVPXnBNLuuZM6Y0ae3SzocNmlCglAOigQvhd6gTw90t+N2vzrc6VEE/NpkxmsHz9mz6
         87/7dYLYQIZ45S7/yS96B0bTCB3b8yvYvkc/HyVRqYR/FaHOp5+VKzswbeyTHRI+xPhj
         P+V8JyyK22HcIXK0cedXUmzliRM4IvD4BmJq15oBEhIqJOsLTXSKIP4XcZMzFFy1YCZy
         yj+rkdjyLNj7qjhhajyzmj1cCEjY4qyCn6JuFEt9dxgjHqvOtxfPo41h5OaMgGiDQnzd
         q50g==
X-Forwarded-Encrypted: i=1; AL+hErEoWXjpMb39GSHkUMr3fONZrP+v9+ydINBCJ9f+JKYJaBTdA1Cq3rWWf6LRr2p+Hm0+ocJ8s/qJWS5QRwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCDosoKxInBoUn09NpXBpj24m9x9JXpNzzu6Tu+QLLvEOZNG5n
	2DBWPde8Ts/qF8W94D9J0WxqgxO6ZtFfECHpROsxIGIWBTaJaAfG94s3FEbp+SSmbLLgK+5MO2Y
	OK2Gqkkh3Qf1t7jE6ywaOVILC46zNmLODT3bPXYZnA7j/sT30kvgMsvmzRWfQ0WtxDPM=
X-Gm-Gg: AZFdTZcO5+otxFPN+OvxXb5oDo2xMoJNRfU13XA4P6Or/v2I56FxMYGZvUO2TnZE30M
	Clx3XzHXcjcTloa397KMUNSQ8UnaZN9pAGDcf+hobX4CXI/sCIwfQuxaPlyRyXkKjrI3SbR1Ktq
	6F4PicCgV7DN95P9/qVBcwSFtyhkwVHI4TsPaFY/QjEuRYELdnfZts1pwsB7r83gnyiFYTAv9K7
	7yikNQhnPmcMXotc92purP57fUjP1pXSH6O5BB/+foAb9Zs/7bThlm/pq1uXE78tK06buN46Fii
	XRDW1uaJJI7yy1hBuYQj4TJWETJX45hEE8OdNnPLDCRoW6sT0coVZM5jprwYrTi/r7iB9tF8yFM
	EOkHCmnDM8EMHJ/KJwmqPM/pL5s789pyXiriVb7Pcz1JfpGBB7bghCD3N4OEzgM/Q7mj2ioAlfB
	zDBzY6CTwKVWLmYb/2HcbBC2Z6VVSGeycPW7tmtYMJtplNb8R+cni/C/I=
X-Received: by 2002:a05:6a00:179f:b0:873:e3b4:5d4 with SMTP id d2e1a72fcca58-8e4f88fe73amr3946807b3a.2.1796844755902;
        Wed, 09 Dec 2026 11:32:35 -0800 (PST)
X-Received: by 2002:a05:6a00:179f:b0:873:e3b4:5d4 with SMTP id d2e1a72fcca58-8e4f88fe73amr3946781b3a.2.1796844755422;
        Wed, 09 Dec 2026 11:32:35 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d50d8sm2365059b3a.9.2026.12.09.11.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:32:35 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3] dt-bindings: serial: Add compatible for Qualcomm Seca SA8787P SoC
Date: Thu, 10 Dec 2026 01:02:30 +0530
Message-ID: <0ad61e54ae14ecf042b85bf073f28f22dc9730ce.1796844750.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: ITEVjrGrYCzoM9RkaO1vhUKGZm5xVMbe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX6W8ePd4WQ/5R
 pl9aRYeJJ/CTNyMIz0g89zhPmplFv6OkyaNaqT6mbhnjV9S9qtOgbplUMrwswxDND0v9q0G2NvU
 79a2tViqZitw0R5NChpDRlPrFHtSQutCFjGcH0qgqv8EnHPKzd7tN+Q9WK17vCRcxknQ+3pqELw
 FuRRTovMyN94hzxWUAS6Fh1Vsed62i4ccFaBygRdueCvf5H4gzE4EPr6AWAj9xqbcUOwmq8laHc
 jD16N00Z+YQKeUvSRuToI4r40VckNFtQhEEpGDdsSu/iKv6yC8owjXQjuLPuqVmC5e31ok5Ey5H
 tOaifMI+o/C/VgxhRVvhJlPD1f9vXxuxm96xVGJfwvNJ0pMwJAy/CN/FBPItp8/we+WOBlaWUJI
 CTCFjvfRd7+cKm91uQjJSsuwhuk1j+fNwRzUJ/EGVIB7m7YjQLuC0bsBZhblCvb4v09z968IPUv
 VmVzkPeiDgzNXvOkxYw==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b19acd4 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: ITEVjrGrYCzoM9RkaO1vhUKGZm5xVMbe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXzWiRoI1hB9zQ
 qTMuxrgyM4GXgzCm2LEsLyN1yaYefkB1VQuokRKn3/T23Nexkh4wcYVJo9p6wBz6ztuSbSNEzuz
 ORdgTChVaAu41mhLOWj7v723lhYpMyU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090073

Document the QUP GENI UART and debug UART controllers on the Qualcomm
Seca SA8787P SoC, where they are managed by firmware over SCMI and are
compatible with the SA8255P controllers.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using these compatibles are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-* names; its v3,
which uses these compatibles as documented here, follows from Bartosz.

Changes in v3:
- Use qcom,sa8787p-* instead of qcom,secaau-*: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P,
  and drop the secaau paragraph from the commit message (Krzysztof,
  Bartosz)

Changes in v2:
- Fold the new compatibles into enums with the SA8797P entries
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v2: https://lore.kernel.org/r/d41a6a0104cc10d450c23ab5790c009b940044fb.1796218513.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/9ec98ffd6cec85ad77738128329ec77777a1f69d.1795517676.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../bindings/serial/qcom,sa8255p-geni-uart.yaml           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
index 8496f822dfa5..cbad726163e3 100644
--- a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
@@ -19,10 +19,14 @@ properties:
           - qcom,sa8255p-geni-uart
           - qcom,sa8255p-geni-debug-uart
       - items:
-          - const: qcom,sa8797p-geni-uart
+          - enum:
+              - qcom,sa8787p-geni-uart
+              - qcom,sa8797p-geni-uart
           - const: qcom,sa8255p-geni-uart
       - items:
-          - const: qcom,sa8797p-geni-debug-uart
+          - enum:
+              - qcom,sa8787p-geni-debug-uart
+              - qcom,sa8797p-geni-debug-uart
           - const: qcom,sa8255p-geni-debug-uart
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

