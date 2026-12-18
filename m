Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592933;
	b=V/f8HGC5/Z6Z9ozG5QD/o5ZESuZhzvPVaCb+198ztzLoq1RRkC2QKSYF301rHb+v926/
	 xnjfY3yl/f4l5E2fsnj6/Ha4rMGIoX2UVXrdCw8EJEXDM0jH7wrmALPCvvls76wWuDRDF
	 mz8UPdHsSq8ROZ10mB1g1aKvRyQhtmNPFgtYSLi3/+TTFdMxJVX6wjXE8k5SlBrbcZ6eo
	 uEeZmC1CZrnPrG03VZEb7AxAE4O4SydR5Rh8gXpRah4AtBotpweANPgheOwH6oiZNOAMo
	 zwS32F08L6Oi/i9v9fHJQHMQhkRWhnDM9qMkw0nS8gS3ATA5mYc8Ml6zdj7jTN5RrNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592933;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f6hz6kB5wCgEgCXhJnfDN4t+2Ouz3bE5JL1zLYwM7Bw=;
	b=P4waq4k8MGx7hX3O0p7BTd2JEvg62IfAXpxym6Ad8NeZxNQO49/+yDvS3bCuyiwUiZlf
	 TzGZrSzhzKmwpTBbjcZ/DXrbDgNg2gcEUL9bf55JsVLX/Of9Rhztw2H5Z/K5MzQJq9LCB
	 yJfA+GbnuL0Vf2OrjeXEXb8cXJbWKRF9kBeyvQFNFrboFPW3MnIn+1jcCkz+IVhLJ8Gwk
	 nrkZ6miVMET0DMJfA+tZwv3+2AEMLfRu5Ylpj8R8XkiYBl1Nn1z0uhV43wKOrZKrPHZLK
	 4+4Pi6id1oMXWyv6lgB0Lb7viAIf9jFVc0DerHhMLtDGzF27CLQkEXF4PETJmkBCBJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0qiVyMd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YrT5Tf6H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A75606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A75606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0qiVyMd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YrT5Tf6H
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QEf43126378
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:22:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=f6hz6kB5wCgEgCXhJnfDN4
	t+2Ouz3bE5JL1zLYwM7Bw=; b=f0qiVyMdirIYWWVu3m+Itt/0GEjexXU/odp0oI
	ZsbcbGKU+pFa4SQ5sC/SCvKi3aEhBQP+pKW7KC59ssPx9rL1a/7w2XO9V1QeIv1k
	/vHDQmX8uzRsZk3uxzuOswwfiVBf+xOa/1QDo39kLAZDLysNLNZ9T0QXxKQFJKV4
	o1kPBqXZ+pXanFNydrQTzBFg/bV5nqL+oF3WEtX3E+t2xeDXM18geOQxMIYF9laq
	vl68sxXqWTbX2lYLhDPySHkeZavt9zk7gvnecbVPtjGRfvG681v/9nZa4n4wocrk
	vFKATiQEwUAh2Izmx8bA7GPUx1D8+sKGTPJDmnLPjo4zc1sQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea94u9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:22:11 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1787472a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797592931; x=1798197731; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f6hz6kB5wCgEgCXhJnfDN4t+2Ouz3bE5JL1zLYwM7Bw=;
        b=YrT5Tf6H/ro2X7CbDCtoj3c9fPjsv3Ha/zQolPQKD+fpUFa5kuxa4gKuNqFmFRV/fd
         bJf8cPChf/WYqKTO2oTgNPeqtAo+pe7rvm0Hk7WShW5tQs2Tvgew3VXEhioKJ9Cnx4sY
         0B0W9jEZv0+QplwKB1eQJUuRtaal5csBxCA5aMy6FP49XySObIys6yS1apQ8F16YkvTS
         SyBTmuw1UX+Eobdx7kaEqdxLgm5x1v04ayeTSG0r29aWH72Za2YKd1uw3PH7hCzEhakR
         npYHheyHnXWVLrsAW69m6pksqQtVo3VrEOra7ymJvimsWCAOKYd0Me/ecAFOpAUIACKn
         B7KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592931; x=1798197731;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f6hz6kB5wCgEgCXhJnfDN4t+2Ouz3bE5JL1zLYwM7Bw=;
        b=14/AQ+pVBePeEVbWtVmFj5yRkLPFfzoDILWVV+IdnCq3zKxakyZYfXVkOG5LQedRAX
         SG5Zmvxm5T4uau6/Wa+QAByTT6MjoIJYt2fwZVECnvsS5kew+bRpXibo4VFiaf86rt1g
         6QlHJpdwlRFvyZzOqIR8GkZc/VpDZVe6O8UhX6UMPz+k7IovucL+aZZml2LKo7JPYqpI
         vbCNmA8hsHjI+/OIDoUbexXe9rvm9H7qUCIzcqEGNg/IONvBqWWAQ9p3dEHyLQ/gysU4
         b2GUsY+YdCQ7TH4T6NaWUu+K+JxurE2nwaL0Nkij2PnESgv9hqtx+DNT/OzY5oVg0IeC
         8DOA==
X-Forwarded-Encrypted: i=1; AL+hErF4cJ+XZgiuSC7IFsE4L4tLwn9R/eoLK3++y0Va38GP/Td2k4ZyJE5orvxcYvD+w4KJZ/yL/SUJa9uyEsY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcuV/Rmj5yXLp3M15Qi/dadDFbbOr1yHaSt9rx2tm9jFfxM4tC
	1AYXy+c2qZ2ICvKBwrK1o03804metj+mqBIZmuc6s5wXwMchlL1dFSSXuhZPBIl+64C/Mi5PI43
	YAAoV0bSefa2610c4kkyplh7fTpKnrkltz2wZ7QGliUc2mOgoTP9lPKO7sJ1sbmeWKkI=
X-Gm-Gg: AZFdTZcJtPSoKiDXL+s0DoX8o9qyfos+URB+Hm1ThHMIJ7Op4ZL5wFVTxnZ4WsGJgh0
	PMLtLnoZoZNDOign1Wy9Il0PEzvkY5CBJwDq3eAkQAD6eSU6ny0mpMQ/58NTYSnyuQgIF3KGtA/
	ykpzqpJYrm9AhkhQdMHgh2hP4FYzVC3Mkqu9lYMTt3fby9Z1QlHsZvtTFCu6bUcTf5cDuxDuApj
	XOX9EUTPrahLzA+1DpRBgSXVR++58hTtQ/ETTuqWV+PweRy1UNYoybcIiYel2ENa4U3hcNGFqKK
	YjcnXM9+rkRGe8O/TewMOfa2iEXBtHjGxKHaGRHogYc2QBkjKhEL9lqYKngBnM7astkKTkZjHaH
	iiDUdnMjMR/IHZn516GSw8PY1/6L2Ikq8/VC8H0Ps7/gc3O4OYa3ShmE3xd6Y/nfMpGvNnw6HcJ
	7mpd6aXZhueKz2AxC+Ii0=
X-Received: by 2002:a17:90b:2542:b0:3b3:ba43:54bf with SMTP id 98e67ed59e1d1-3b97023e3camr3736172a91.27.1797592930976;
        Fri, 18 Dec 2026 03:22:10 -0800 (PST)
X-Received: by 2002:a17:90b:2542:b0:3b3:ba43:54bf with SMTP id 98e67ed59e1d1-3b97023e3camr3736136a91.27.1797592930230;
        Fri, 18 Dec 2026 03:22:10 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm15513604a91.10.2026.12.18.03.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:22:09 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:52:03 +0530
Subject: [PATCH] arm64: dts: qcom: monaco-draco-evk: Add SDHCI support for
 SD card via overlay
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
Message-Id: <20261218-monaco_draco_sd-v1-1-64dc55764fea@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAFoXJWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3dz8vMTk/PiUIhBZnKJrapiYaGxgaJGalmqoBNRVUJSallkBNjE
 6FsIvLk3KSk0uARmjVFsLAJx16MhzAAAA
X-Change-ID: 20261218-monaco_draco_sd-51aa3018efe1
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, dmitry.baryshkov@oss.qualcomm.com,
        mani@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797592925; l=4397;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=MDUhHzNHrEordTyIjOIUGkztto8+LCs/HXT6I2Q2TSQ=;
 b=E09Yjv0auwLb1gYO02tqN+d9JY7b7KfrhKwYBXuPDFGKXJouw59FOLvSVLfChy6EWhCUMC50o
 A+TT6RE1497A8TjQELCuZrIb211xalrMd2NuUkTMIFr57pTxXKoLIAt
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX42M1zhq9o0aJ
 uEgefzz9zSnMrBWlMZJwbiR0sqRkStoFgkOChVhYZp3GVnPMQ4zgFpxb63GXtoZVIlmTvqHzeHw
 mYOXzQi3+HOXm3kVpnEn5lIWYqzBzg8uQdTJtxBI5NTeVq9QDwXAS171oOo9ZNZQgQsi2CyBkrC
 7ehpQ+2fZU00YOsyH3PxjUsuUPtbeBxIjpaP4WeOo74tk47Wk8oo5Jgvc3a4vdj8SX/rabWIz3F
 4eW1ylLUrXBLy9RS1DRB6u9iMsx3w5BGZS7OvAqIO8EETZw77nxjT9HOJzMEDtdaIrmo6d9Ictn
 OXEgjkccGqcBo/ADt4hZIktalL90CJxx9X6ehwuS/cOS3LVUa1lVk+fojhPfsWUpPWraLqA09bN
 RRvka210EGbIrIKli+fpdvJwClem/zMXjvJ6uLKPt+P/4yi6l7Q0WCt9M64m90f7G+jgGO0GWIP
 vpfvtj/WAesBXBTDKnA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251764 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=eQkAM9Q00kZnyJFyBkMA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: k-x2dU_8N4GPs4jekkT8GrTWqPrXgZBF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX4KgAgogijrV1
 PPPjF6Rs/3wb/GN9pK2ateiNie3MK0aePtuwqH31gh3zT78DneDjm2jxfh7NFTo7lHZGmn4ITS+
 /N/e7D9VYXRAkjPCethR/hFqSl4UOVE=
X-Proofpoint-GUID: k-x2dU_8N4GPs4jekkT8GrTWqPrXgZBF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180045

Enable the SDHCI controller for SD card on the Monaco Draco EVK using a
device tree overlay. Add the fixed vmmc supply, the GPIO-controlled
vqmmc supply that switches between 1.8V and 2.95V, and the card-detect
pin configuration.

As on the Monaco EVK, the SoC has a single SDHC instance that can be
routed to either the SD card slot or eMMC, so storage support is kept in
overlays rather than the base board DT. Drop the eMMC configuration of
sdhc_1 from the SoM DT accordingly; an eMMC overlay will be added once
hardware with eMMC populated is available.

Also add the overlay to dtb-y so that the standalone .dtbo is installed
via dtbs_install, allowing the bootloader to select and apply it at
runtime.

Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
This patch depends on:
- the Monaco Draco EVK base support series:
  https://lore.kernel.org/all/20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com/
- patch 1 of the Monaco SDHCI storage series, which moves 'supports-cqe'
  out of the SoC dtsi so that it is not inherited by the SD card config:
  https://lore.kernel.org/all/20261214-monaco_v7-v7-0-75d69e816c73@oss.qualcomm.com/
---
 arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
 arch/arm64/boot/dts/qcom/monaco-draco-ac-som.dtsi  | 11 -----
 .../boot/dts/qcom/monaco-draco-evk-sd-card.dtso    | 57 ++++++++++++++++++++++
 3 files changed, 61 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 715d3b08ed6c..d6cb90610b28 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -108,6 +108,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= monaco-draco-evk.dtb
 monaco-draco-evk-el2-dtbs := monaco-draco-evk.dtb monaco-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-draco-evk-el2.dtb
 
+monaco-draco-evk-sd-card-dtbs := monaco-draco-evk.dtb monaco-draco-evk-sd-card.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= monaco-draco-evk-sd-card.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= monaco-draco-evk-sd-card.dtbo
+
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk.dtb
 
 monaco-evk-camera-imx577-dtbs	:= monaco-evk.dtb monaco-evk-camera-imx577.dtbo
diff --git a/arch/arm64/boot/dts/qcom/monaco-draco-ac-som.dtsi b/arch/arm64/boot/dts/qcom/monaco-draco-ac-som.dtsi
index 2016cdbb3ef0..5c0994286b9f 100644
--- a/arch/arm64/boot/dts/qcom/monaco-draco-ac-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco-draco-ac-som.dtsi
@@ -243,17 +243,6 @@ &remoteproc_gpdsp {
 	status = "okay";
 };
 
-&sdhc_1 {
-	vmmc-supply = <&vreg_l8a>;
-	vqmmc-supply = <&vreg_s2s>;
-
-	no-sd;
-	no-sdio;
-	non-removable;
-
-	status = "okay";
-};
-
 &serdes0 {
 	vdda-0p9-supply = <&vreg_l4a>;
 	vdda-1p2-supply = <&vreg_l5a>;
diff --git a/arch/arm64/boot/dts/qcom/monaco-draco-evk-sd-card.dtso b/arch/arm64/boot/dts/qcom/monaco-draco-evk-sd-card.dtso
new file mode 100644
index 000000000000..d00c9034b94e
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-draco-evk-sd-card.dtso
@@ -0,0 +1,57 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+
+&{/} {
+	vmmc_sdc: regulator-vmmc-sdc {
+		compatible = "regulator-fixed";
+		regulator-name = "vmmc_sdc";
+
+		regulator-min-microvolt = <2950000>;
+		regulator-max-microvolt = <2950000>;
+	};
+
+	vreg_sdc: regulator-vreg-sdc {
+		compatible = "regulator-gpio";
+
+		regulator-name = "vreg_sdc";
+		regulator-type = "voltage";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <2950000>;
+
+		gpios = <&tlmm 32 GPIO_ACTIVE_HIGH>;
+		states = <1800000 1>, <2950000 0>;
+
+		startup-delay-us = <100>;
+	};
+};
+
+&tlmm {
+	sd_cd: sd-cd-state {
+		pins = "gpio77";
+		function = "gpio";
+		bias-pull-up;
+	};
+};
+
+&sdhc_1 {
+	vmmc-supply = <&vmmc_sdc>;
+	vqmmc-supply = <&vreg_sdc>;
+
+	pinctrl-0 = <&sdc1_state_on>, <&sd_cd>;
+	pinctrl-1 = <&sdc1_state_off>, <&sd_cd>;
+	pinctrl-names = "default", "sleep";
+
+	bus-width = <4>;
+	cd-gpios = <&tlmm 77 GPIO_ACTIVE_LOW>;
+	no-mmc;
+	no-sdio;
+
+	status = "okay";
+};

---
base-commit: c29d41dd147094d6619f850ef7c11c71d1dc45d5
change-id: 20261218-monaco_draco_sd-51aa3018efe1

Best regards,
--  
Monish Chunara <monish.chunara@oss.qualcomm.com>

