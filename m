Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118807;
	b=aXo6r7UPH/LuEBrEPPedPWR9+QCZBKpQ4dSQLJNpHDg6/8wn10J7PXytwgT0bqJlElg2
	 hSDwU8i5TElG5MfwP0hFuReWIduux4/gKAcC0XWJUjHHe5UxPuR22ijj4824dulGEnFeO
	 dvdpiuwKC6TBGCBDgCbeMsrKE/MDRY/qEtGxa2GdBZkmWKuQQ5Id6FXhKID5TJmrXSLaJ
	 bsEsr50sTV72Bw2YKPEUY4IWuH8axTgty6uKRnYAniITVSUxHOaNygoFQpqz4vso4Bo4I
	 LWCawvMgF3lPgu3zEww6a3VzycDQj48u8LxigZmHCuYLy3A/nrRHmS9QfGecTlKm28w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ko4q246CFRwLdfXeoePTiUrC3nqLW4OHv9JuWMXZll0=;
	b=CItDl6dQIUKDtSMH+CcCydQoVm8OnvZmFWm+9Ss6LX+dcnsbQUlQgG00bK6e0LILRkRb
	 dv7EGly8iSVDMdcImpiwInSPw3fIzeg9la5/5ftT2PggtO0grH3stQYNkSsOyYyfcPweg
	 B0XvuKhgb3HEMBB6RWWh3dZzvKtnRUEVYsFtErPETQqGIcHxSlThu+I0dCB3W6PQD5V8t
	 2za94dsA2yq5BQezjRVRSvk+7n1WdXccLoDRXH4B3myB4Vrs0j3gMb28eZNBTUXOlz3WS
	 Z8DNFtwzdG+lAacEmV7M5ARkJ+nje1B0KR03+UOVxHvBNx8Kdwpco1asJcRpMaZTCUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jEPhgu8E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hPApaPi2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFB7606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AFB7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jEPhgu8E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hPApaPi2
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3pBW3283123
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:26:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ko4q246CFRwLdfXeoePTiUrC3nqLW4OHv9JuWMXZll0=; b=jEPhgu8EEBqLEIbk
	f5gBWC1ijFiWzCBgoZnXtf7RF2dR0Tyxj6lhYCwybnSRk4UM/BrVtB3eM+ap/mwr
	+OPxTt/JBAGm1mGYwWMKmHjj4axHRuL5TCKRzi8PxblgqAz1P0shvZekbeiqTrKm
	vQVeE4P0TZwDi/iHTQRN+ZG6wJKJ7rGg4xTqsWgjZV13OgYFxnP7+hVwCgYHA5O2
	XoFRTFo6H8SMmX9E7C14Eih/6B5GIpEvW195SHuKqLvuAajRE5DiZKnlc8Q6SIa+
	ChSmYI5ks74lIPookuVYdJX15bWcoCf0F58oW8jeCyJCYxJqhCX/v46vUBBadZnT
	OAM1Zg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw72kcm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:26:46 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso2571726a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798118805; x=1798723605; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ko4q246CFRwLdfXeoePTiUrC3nqLW4OHv9JuWMXZll0=;
        b=hPApaPi2mYZW3DqkeSCBraYjZB+64h2zG4Dii8uIuXNMan2GPoy4XWNEeNHbGDu8Kd
         HeCZPSa7qtAbnUcjUGFeBjP5dHYwVQVNqFGb1No6HY7pQpCGBfQl9tJIDAiJo7wyIqxr
         7Nc5uwqhAuOHNdE36v4h4jzQy559aj53Qcsth8nh9JHa5mvo9fDGxqlyk0mPYRrWsdDG
         dsxAnebMpv4L0Y/0o/Gjl0n291GpUNUc3uYirjFXJieyNNTkE17ilELywDjnoUkzdwHH
         wD8XPu9irHU5HLOw3NJecNemtyojgaLUkbqMUZYoOnX92zSdcnAHpTeGqR8ov6P52PB9
         B2IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118805; x=1798723605;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ko4q246CFRwLdfXeoePTiUrC3nqLW4OHv9JuWMXZll0=;
        b=xGxLqTcoOqn54Fy1dOHQ0BklXNb1DnHCUDQTTziJwEmWTj4icJkzcn00HCkAPCWA+n
         2TmlnsorvHgZ7Pfd0y6y8EERVWYFN9k4DKixDB9QV+FE30I96tnyRkmOsj1oV0WNPg13
         Gx8NGKjZ3/Ci2K4f0F02trCrz7eNSZALaNZegSFTUAqv8gRYtxMy5xFvhYl7b7QD4gBH
         0y/hJScJ5WqdMLttDVYYgp+A09EQivRNDGaYNYNHdNRcLWuilPagddj8KS+NmZ1nB5k7
         vf6mWfeuGu7jUVlN58IrWd3tFOnmc8YOT24Y0K+2IBVkPK0wj96XloU+1nx3gaYLSGJ/
         mSpw==
X-Forwarded-Encrypted: i=1; AL+hErG8uurfGut7NeRk0y6r518muDJPW3dtyJrDGuPYKSgh9vMFfBNq9jhSr7vsCggbvlqLR/0HsuDAE9SS+lU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVMoHu0O2y54zZPpmxSLreOSM1GE3YRQcl4XQa23BJPW5lKbbf
	griffSKAhY6OEsqBCCPor8XMRa4Y+yJQZ1VRm3HsbibQslZFTolHFSWmtN9tHIBZ7R2moh7nnCg
	ncaKpEvpF10ya5Gw53RvA6/SWo5VDrmOdCTya0XFedo6p91eluHQaLXp7umW52g94MXA=
X-Gm-Gg: AZFdTZe3nycfVwR613LAfJjkq9SLNrs+F2Fnsnbopwf3RjI8ZDzjrgb/nrBN06tT44K
	cvoJdhdg+V4PFgiJu8RGduZAMNb7DiD92WuICxMMZAZ9rgGiP2BM5CRVihB+otXqAcjhqxFo2lV
	ezzKjPBuMtIDbsroucuCDYB7QsIWeSzlPLa9MMyM++L3B8y571m5/b7MnH9s/A0Kyo/lA5i5cFW
	IKD1RpqLYLOXldt2EGI+mok9Pwkl9P7ICsX1gTo3O9sjFZDKBzSLT1YFbGvKnHoUkciQPbPVqgT
	j+Y3/JC/t1383RnMxItcYHnDI8ncTLRWHHQiWiQJNMeH6epOr0nLIJw9uMt/d15ujqzb5uWbQ83
	6FmaCJmk7Lgr4XRvHbXnkZgrBTxbbpesryt9yqjSAsD5QirhQYBt55yjotrZEVhJOVd7K/AedWH
	/dTY6np2enkE/aNDbjXLaFAwtn57nbFhXTAkRG62Lwa2tZ0AsPwXPpziQdV2BdMbBIgmsfLrz31
	mJCWBmRJA==
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3bbbb491063mr7709917a91.40.1798118805167;
        Thu, 24 Dec 2026 05:26:45 -0800 (PST)
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3bbbb491063mr7709897a91.40.1798118804691;
        Thu, 24 Dec 2026 05:26:44 -0800 (PST)
Received: from hu-sivagupt-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4215073a91.9.2026.12.24.05.26.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:26:44 -0800 (PST)
From: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:55:54 +0530
Subject: [PATCH RFC 4/4] arm64: dts: qcom: update SCMI to use new mailbox
 encoding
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
Message-Id: <20261224-mbox-v1-4-23822f62502a@oss.qualcomm.com>
References: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
In-Reply-To: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118778; l=5701;
 i=sivansh.gupta@oss.qualcomm.com; s=20261009; h=from:subject:message-id;
 bh=tOIBWSi7lWPUsuYc0SIiIeH5qGHlWdyROevn9jNlWwg=;
 b=6bWqy98LZfiSrCN6rUCp+GieVizkfMKrHNUecHHT7AtUHM3durGVy2ykln3DZl76OXqnsuntY
 LD/qHbtaq2zBZ4a3hOtUcPpMNFU/JtwGCok+QqE6/It1m7pvCLwGKJP
X-Developer-Key: i=sivansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=FlECOaX69DTzzKU8Gkt1zsAy0qNbAjbWuX+HULfCv/Q=
X-Proofpoint-GUID: jyV736hm8vvegLkzT5L3RhfOmqipJYtI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX8I1FxAMIEgmN
 6OE2KYqXFORUCcF6WaEYzWyKmU5H+kp7M3+Al7VBw6cNfkVb1+o0UxF/i1YkNhbmvejFX9ptPXd
 PBVCTGXKqRtk0+VhYBpodXrGxeBB1YmzvslNeTrBgEMjJeBedg6BYmrh11r2z2cyFN8li9+xjSO
 5ZpQfA+PsfG/RzNyL3yu3XH+sO7YwBAqwEkAvsHmSp5R8N7UYnWjVQNbhqj6VPZl4fDrml2Iggg
 1pQPfbXmnqfJZBnAKJ+F55G1DnKLRujcJpWW299iYWOQW7r/lxalxCZmdEYnqPcJqoHXqYTdi5E
 d6x+Oldp8Ly9PDMFTfaQFOkTnaSPSobaECrjQeDtwr2hgCSsvpbxI8h3AIAsPvU0ZhXghQCIBGU
 F1jCHMEng8XkHoNVqlMcwIpJNxwLXOZofu0ObhIQKpfK4P2o/RQkomQmKjPai17C9flBugZQxwB
 t/YvnLqTqlBiMrBTTzg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX/CuCYDoi7rae
 G6V1Di1op7owdwH479f1mv4vcQLH+oNPxQAtG+09mdEszuzgjKoTi7MYV7wjkI7uryXOEAie7mI
 iwOxEVxWr3noLrOpvLvduDvNJPv0sxY=
X-Proofpoint-ORIG-GUID: jyV736hm8vvegLkzT5L3RhfOmqipJYtI
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2d1d96 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=N_qI7lMjragtr8ymgcIA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240053

Use the new encoding to update existing mailbox clients.

Signed-off-by: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi    | 4 +++-
 arch/arm64/boot/dts/qcom/hamoa.dtsi     | 4 +++-
 arch/arm64/boot/dts/qcom/hawi.dtsi      | 4 +++-
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 4 +++-
 arch/arm64/boot/dts/qcom/nord.dtsi      | 7 ++++---
 arch/arm64/boot/dts/qcom/sm8750.dtsi    | 4 +++-
 6 files changed, 19 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 65a398c0a992..c29bde8ff533 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -18,6 +18,7 @@
 #include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interconnect/qcom,glymur-rpmh.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom,rpmhpd.h>
@@ -407,7 +408,8 @@ scm: scm {
 
 		scmi {
 			compatible = "arm,scmi";
-			mboxes = <&pdp0_mbox 0>, <&pdp0_mbox 1>;
+			mboxes = <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 1)>;
 			mbox-names = "tx", "rx";
 			shmem = <&cpu_scp_lpri1>, <&cpu_scp_lpri0>;
 
diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 48f47aa6ba3c..0e80e048def1 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -16,6 +16,7 @@
 #include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interconnect/qcom,x1e80100-rpmh.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom,rpmhpd.h>
@@ -336,7 +337,8 @@ scm: scm {
 
 		scmi {
 			compatible = "arm,scmi";
-			mboxes = <&cpucp_mbox 0>, <&cpucp_mbox 2>;
+			mboxes = <&cpucp_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&cpucp_mbox QCOM_CPUCP_MBOX_CHAN(0, 2)>;
 			mbox-names = "tx", "rx";
 			shmem = <&cpu_scp_lpri0>, <&cpu_scp_lpri1>;
 
diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 6b0a0ff0faa4..bb3f2f35c4b5 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -15,6 +15,7 @@
 #include <dt-bindings/interconnect/qcom,hawi-rpmh.h>
 #include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom,rpmhpd.h>
@@ -219,7 +220,8 @@ scm {
 
 		scmi {
 			compatible = "arm,scmi";
-			mboxes = <&pdp0_mbox 0>, <&pdp0_mbox 1>;
+			mboxes = <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 1)>;
 			mbox-names = "tx", "rx";
 			shmem = <&pdp_tx>, <&pdp_rx>;
 			#address-cells = <1>;
diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index e48a179d0722..44293b770f81 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -19,6 +19,7 @@
 #include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interconnect/qcom,kaanapali-rpmh.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
@@ -230,7 +231,8 @@ scm: scm {
 
 		scmi: scmi {
 			compatible = "arm,scmi";
-			mboxes = <&pdp0_mbox 0>, <&pdp0_mbox 1>;
+			mboxes = <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 1)>;
 			mbox-names = "tx", "rx";
 			shmem = <&pdp_tx>, <&pdp_rx>;
 
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index fdbe290350dd..e36a8801b722 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 
 / {
 	interrupt-parent = <&intc>;
@@ -351,9 +352,9 @@ scm {
 
 		pdp_scmi: scmi {
 			compatible = "arm,scmi";
-			mboxes = <&pdp0_mbox 0>,
-				 <&pdp0_mbox 11>,
-				 <&pdp0_mbox 1>;
+			mboxes = <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 11)>,
+				 <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 1)>;
 			mbox-names = "tx",
 				     "tx_reply",
 				     "rx";
diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index cf947acc5760..bd868b53fcb7 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -19,6 +19,7 @@
 #include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interconnect/qcom,sm8750-rpmh.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom,rpmhpd.h>
@@ -225,7 +226,8 @@ scm: scm {
 
 		scmi {
 			compatible = "arm,scmi";
-			mboxes = <&cpucp_mbox 0>, <&cpucp_mbox 2>;
+			mboxes = <&cpucp_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&cpucp_mbox QCOM_CPUCP_MBOX_CHAN(0, 2)>;
 			mbox-names = "tx", "rx";
 			shmem = <&cpu_scp_lpri0>, <&cpu_scp_lpri1>;
 

-- 
2.43.0

