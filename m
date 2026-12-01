Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106680;
	b=wPigxOD9Ewtg702n7mhpH8NvFQ+TQXwBp90QJSKFi7VJq7oQCcaM78kAa5xgEt759Fvk
	 HKMs1eGQvYbMA/HGrQ9Kdp8U4s5PvsbXbRv/RC0e+b3CSw+CNu5WGrkXjz6wiITh6wPGO
	 /7GBfG1IUxfyGSNbg1EHfV1aOZoZSd7s+YSmudZoK9HOhqe+p6Khq1OTjg+3hu+QsRU2Q
	 c6gJp6+61Rv1TxGW0KabNR58dNXm7Kjzl8mADmDnby/rflmerRUCHEpJndL1GCSaybFow
	 D8LAu1cISGlBo22DI+AJmVYlFa/WpQD3CV+fIv/N/n54e7afiTx0SBlt+mCZEKs6nDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106680;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FvZAQnzICsyobSIsR9hGehB4EGrZ5pvc0bN+bBhtYWY=;
	b=3kJSAALSQGgmql02j0eVJOjKsLw6cpdzYq8eLAuR3GUAWPCVa5vRWJCoPxWWy4kfaknA
	 P/MQDCjPyo9n4T0DxsOp7ZLeDbM6ZyZnxwCIyD+QnkyjP+6+aKKCYuJQPRyUWN5SyuSX4
	 ZFC5z/o53EiviLdDnnoyhRuGp0J+FyQAOTfwmgsIGs44nIXtiUqMs4+O0VkidPskenx1i
	 7zO/7BDAHHbGmVf3+3LOJf9Kgx5w+0guti9WKU/0/QmgX8f9A7j0va9SULXmvm/qrVJR3
	 r1GUjR3bf4lYRAnDaTbVyKUjTCA/84V8mGvK8J/2ssS5IP3+Vp9JMyHkX9y3zOBKAMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KbXUaGq3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aWze0aVp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAB6606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DAB6606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KbXUaGq3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aWze0aVp
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L9ts024662
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 06:31:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=FvZAQnzICsyobSIsR9hGeh
	B4EGrZ5pvc0bN+bBhtYWY=; b=KbXUaGq3ltdp+oSZXQ3gkzmmY5VcDy1SCSPrYP
	vnBWG9Vq5xn0RIoMgy8aNo1bJj2C20Z3iatyG/vV0BOZambhFTHd4Z7LPLXLtBPc
	a1EEWlwaFCSeFuDK/cm9opGrEtdNA8vyb+wRhLnutxEn1e0IZEiDnMFDYrfpFzG+
	Ey7VxxO77iWbzII3kqqmKwOli/wd9p5A7ZDcyA885aIyMeROon1uXB1bcZ3VgO+b
	kiZe1Uq7yPYgndM5DUS6MCudNHNGwIAD4BpsZ/1dagwCMNm4XgSE7Eun7PvQkJeG
	SxqDh5DFsNChQzLUU40ZlYvM7JMZMo0Zkr3NsH3XB/2EZECA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgt1ub-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:31:18 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so4086886a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796106678; x=1796711478; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FvZAQnzICsyobSIsR9hGehB4EGrZ5pvc0bN+bBhtYWY=;
        b=aWze0aVpb+5ieHDpV142CW7Bm1gVosSVBL/ZTZROdSRzgG1PESs5nkl9ZOUwt4s4ez
         yNryANSGLyxAtuVkXrZ88WpvvAK/yQGmVIeaucOk89rY8ba8VWW/H5mFRTSJyXnLgd+e
         rHTuxZ0jpS8DIih7bOZ0tr2ByK9MXd5uf3dDKvpIhwowVriWCeD+zxAoFJIixvlNS6wW
         +C/8JjzO2Zz8RIKH9HCxe80aHSKM0G84fE+o0VDQ3s0yoamH5bvRfUu1x8yfgot7K1LZ
         q4tWuhlYs65Ia1NOILvBBPLLk8KwaRPJL88BhqWuYxzukNkGvkyKZaU86VFPg0VZo3Ie
         wWtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106678; x=1796711478;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FvZAQnzICsyobSIsR9hGehB4EGrZ5pvc0bN+bBhtYWY=;
        b=sFXMjyzHEuhu2a3XMx7qa21UnT7mbxz0mbNpvefOIH95xUXnUP2BWIrqwsmSKcpMGg
         ll3OfAPYf4aYDSI1m/EGslI7doHatKpmlq3DhCgKguRY+qEQ4zTc6o7rXl1NlV5WCpgk
         HsL8wM0glITwxOl133gF5naAA7hlJoIO7dlgLtFNvfaLI+ncg70v2G0HZ6WdUFZck8t5
         ClI+WmDDCtbg9Ko2QXdQFvbLWf+6knR+9IaKhez35suHfbR1+W/DtBWYygspoiPyAVeG
         5vf1xdLILsk8ZDSmwV4MQfZsyeRAoZU1aSQthXqq51Ug1bCLKx0qivE2Yau6qfzLmP5o
         P/og==
X-Forwarded-Encrypted: i=1; AL+hErEsc790xWV3ErtoEe8uVL5al8Z19/YUx9gpR//BI1mEqMs+ZELfUH+Q5A6yftmLyIRcq7GkE0Hm4WAT+zs=@vger.kernel.org
X-Gm-Message-State: APuU4Z87mBXdSOENT/cLYMgYdgleGNGnkKgAlcnzu0Ooa+CK25C3u5p6
	kSfpY/BSYp5Y4abc/S4dHc7h/GAR1fBX9J1sb+c3yL8+7HT8X5qnGsJwbKR6FqCcQxCsLbduhGs
	zSKSY8+fCW32tubq82d15yHn6dWJ3HnfnDyMs6vQmQBx3UD7r5ApZeDRckyQZoEBg36U=
X-Gm-Gg: AZFdTZc3QYEZmLLANvNAOxbS94PLz5szJ3ebNxhRPR66u7gBa+GFASOODVbHj6YekTF
	Ft/REPpoY05yuOss2w8mq2chhqUP3wFg8+Zduwts0e53TwBTlHGKu6Yh9ZWbIAZCXP/SGS7aBhn
	Mok3lQ5aVYbr2ilgm4+s7gbQ/Kzc6otKmtvHZ2s2eCXeuNdsmvMb7LX0zBP/PWtkZs7F+IKJUn1
	EttVhTUPaO3sQ6OHe+hMAym2XJ3IJQiKYSNINmnMwKiWidY4aHusRuB1VVOI86HYCSDJ/mPss5u
	aWe4mML6oXy1Yia1vwfIRGz4UsxpsazyoCnNOzhqwjifOfF/beZLd5qyEhw40AU/rLUV1Ad2EjV
	MzzagNhkJZSJ1kyT/zPcpwBhmiGyWAUNecajoNNe6DPrv+ETQsTt/n2aE3dWibCAX5QxKGL58BW
	VO7SCzgmx/uS4rMY377ZzwfV7APts47D4UX5s=
X-Received: by 2002:a17:90b:2d8a:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b41c96cde4mr39429872a91.47.1796106677821;
        Mon, 30 Nov 2026 22:31:17 -0800 (PST)
X-Received: by 2002:a17:90b:2d8a:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b41c96cde4mr39429832a91.47.1796106677166;
        Mon, 30 Nov 2026 22:31:17 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b52dsm60215719a91.5.2026.11.30.22.31.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:31:16 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 14:30:57 +0800
Subject: [PATCH v2] arm64: dts: qcom: kaanapali: enable ETR and CTCU
 devices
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
Message-Id: <20261201-add-etr-ctcu-for-kaanapali-v2-1-91f1d133f7c5@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAKFpDmsC/42NQQ6CMBBFr0K6dgit0qor72FYDO0gE4FiC0RDu
 LuVE7j5yfuL91YRKTBFcc1WEWjhyH5IoA6ZsC0ODwJ2iYUqlC6MPAE6BzQFsJOdofEBnogDjtg
 xXBB1rS7GmLMVSTAGavi9y+9V4pbj5MNnby3y9/6lXSRIqKm0zuDR6lLffIz5a8bO+r7P04hq2
 7Yv74YB2csAAAA=
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796106673; l=4969;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=y0A0DgnHN7iLI/ak8V8qrAu1y7vQTCPPRqGz330vpZM=;
 b=b7FU0nfuPSgzVsVZg6HjRrqBLoD8XzHiU9dBYG0h1lGxsPdy6eBA1Hf6XQrOTZJTUea8VfgL2
 YIbkke8981BA4EGlaunX8u0WFa9A55IrRHqQPd2nQqlknocSOwXKIwI
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNSBTYWx0ZWRfX1rw3wlmwQDbK
 KnwZXbGG4Uud6ODzCLz30NGcAjMWi14wMjr2sCsNKqsIQAuOfg/OPqkhAcJKLwMlzHb1e2RFvPp
 MRr2wB0pNpcm/7M+jcfjET0CgkuicmXEN6HxQA9BvYBfWj2lPBsKzIT2D7sRdtA5pRH9QEt6YnX
 33Uew2dZ9yGM3XLYR+tHUUv3nCn64eJUepI54xnf85dUuSbsyOSrKqURvV1bUyU1G+DB4l85LMd
 qxUE8Nc01LgYcrqjPIQZXt39n9cSHjECoKcoHoXYFW0ikor++DlXqXPBxXJ+mCWuuRkWVQSWBe+
 U1Ms2c7Qx+i31SFXOK/YgrTkozNZoVg18eiHjUWuqkzxnAcTDm4tJsKu8kVi009mVfDbRqUHAi3
 ai03sAyCpEmuk154zEDQphMzjcIYsDO5Vuhr/Wq8p2XDi7ygjmAO8VvY47OEOewTvjrLc67eALk
 nfAjF2Egiho0mwrU+yg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNSBTYWx0ZWRfX8NS6A5Yg6Z9/
 T/IylZPr3shtXVKBqG+LyZkD0IkmFJArkN2ylgIEr3GX7R5lxHZgVm6dhZnTqmshKTJgXXwBjnH
 0TXpGmDXe7LqDCGA8T119EhIJFPyaKE=
X-Proofpoint-GUID: qV3jdUg03UWIIYhnUdxPHfgGNIf0LSXO
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e69b6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=kFQAvpsttJVeTngcj60A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: qV3jdUg03UWIIYhnUdxPHfgGNIf0LSXO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010025

Embedded Trace Router(ETR) is working as a DDR memory sink to collect
tracing data from source device and the CTCU device serves as the
control unit for the ETR device.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
Changes in v2:
- Collect tags from Konrad and Abel.
- rebased on tag next-20261130.
- Link to v1: https://lore.kernel.org/r/20260714-add-etr-ctcu-for-kaanapali-v1-1-be5cd7a3c656@oss.qualcomm.com
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 176 ++++++++++++++++++++++++++++++++
 1 file changed, 176 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 132577d540bf..6bd5f93123ef 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -4739,6 +4739,35 @@ card-detect-pins {
 			};
 		};
 
+		ctcu@10001000 {
+			compatible = "qcom,kaanapali-ctcu", "qcom,sa8775p-ctcu";
+			reg = <0x0 0x10001000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb";
+
+			in-ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+
+					ctcu_in0: endpoint {
+						remote-endpoint = <&tmc_etr_out>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					ctcu_in1: endpoint {
+						remote-endpoint = <&tmc_etr1_out>;
+					};
+				};
+			};
+		};
+
 		stm@10002000 {
 			compatible = "arm,coresight-stm", "arm,primecell";
 			reg = <0x0 0x10002000 0x0 0x1000>,
@@ -4878,6 +4907,121 @@ funnel_in0_out: endpoint {
 			};
 		};
 
+		replicator@10046000 {
+			compatible = "arm,coresight-dynamic-replicator", "arm,primecell";
+			reg = <0x0 0x10046000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb_pclk";
+
+			in-ports {
+				port {
+					replicator_qdss_in: endpoint {
+						remote-endpoint = <&replicator_swao_out0>;
+					};
+				};
+			};
+
+			out-ports {
+				port {
+					replicator_qdss_out: endpoint {
+						remote-endpoint = <&replicator_etr_in>;
+					};
+				};
+			};
+		};
+
+		tmc@10048000 {
+			compatible = "arm,coresight-tmc", "arm,primecell";
+			reg = <0x0 0x10048000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb_pclk";
+
+			iommus = <&apps_smmu 0x04e0 0x0>;
+			arm,scatter-gather;
+
+			in-ports {
+				port {
+					tmc_etr_in: endpoint {
+						remote-endpoint = <&replicator_etr_out0>;
+					};
+				};
+			};
+
+			out-ports {
+				port {
+					tmc_etr_out: endpoint {
+						remote-endpoint = <&ctcu_in0>;
+					};
+				};
+			};
+		};
+
+		replicator@1004e000 {
+			compatible = "arm,coresight-dynamic-replicator", "arm,primecell";
+			reg = <0x0 0x1004e000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb_pclk";
+
+			in-ports {
+				port {
+					replicator_etr_in: endpoint {
+						remote-endpoint = <&replicator_qdss_out>;
+					};
+				};
+			};
+
+			out-ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+
+					replicator_etr_out0: endpoint {
+						remote-endpoint = <&tmc_etr_in>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					replicator_etr_out1: endpoint {
+						remote-endpoint = <&tmc_etr1_in>;
+					};
+				};
+			};
+		};
+
+		tmc@1004f000 {
+			compatible = "arm,coresight-tmc", "arm,primecell";
+			reg = <0x0 0x1004f000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb_pclk";
+
+			iommus = <&apps_smmu 0x0500 0x0>;
+			arm,scatter-gather;
+
+			in-ports {
+				port {
+					tmc_etr1_in: endpoint {
+						remote-endpoint = <&replicator_etr_out1>;
+					};
+				};
+			};
+
+			out-ports {
+				port {
+					tmc_etr1_out: endpoint {
+						remote-endpoint = <&ctcu_in1>;
+					};
+				};
+			};
+		};
+
 		tpdm@11000000 {
 			compatible = "qcom,coresight-tpdm", "arm,primecell";
 			reg = <0x0 0x11000000 0x0 0x1000>;
@@ -5692,6 +5836,38 @@ tmc_etf_in: endpoint {
 					};
 				};
 			};
+
+			out-ports {
+				port {
+					tmc_etf_out: endpoint {
+						remote-endpoint = <&replicator_swao_in>;
+					};
+				};
+			};
+		};
+
+		replicator@11306000 {
+			compatible = "arm,coresight-dynamic-replicator", "arm,primecell";
+			reg = <0x0 0x11306000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb_pclk";
+
+			in-ports {
+				port {
+					replicator_swao_in: endpoint {
+						remote-endpoint = <&tmc_etf_out>;
+					};
+				};
+			};
+
+			out-ports {
+				port {
+					replicator_swao_out0: endpoint {
+						remote-endpoint = <&replicator_qdss_in>;
+					};
+				};
+			};
 		};
 
 		tpda@11308000 {

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20260714-add-etr-ctcu-for-kaanapali-9aa6b297778c

Best regards,
-- 
Jie Gan <jie.gan@oss.qualcomm.com>

