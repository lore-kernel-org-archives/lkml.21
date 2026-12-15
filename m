Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315855;
	b=wH3i2FNhYlbk2LKyZOS6/VEJkkNOYhFndfVivcg7XrXK0jhnaYVIKItm44B+VaReTaeg
	 bqdcWhA6VvFWZV87sxWX5GTisGM2s0ow2p2TWbeABx7f6gRvlaz/EYnrAuwr5+gQkuOxv
	 AD2g48VJC22T4gn9Cv/xoWy4aWdzdT7o1Zu7q6QQM6wZxTMVs+Je/XMrIIc1Knu/gMBHd
	 mH10QrFNl0pcNQKRS1fo/zvtjkE1ZNcxQpYSuoeFQtZixy35rnrSM8WdkXntwyluRzkFh
	 +HsSoMFXfSTX0yujqHIJLEjsfaWYrI9Fx/WPKQlWdP0jNVsxQYHrrsuG5XNfTUqtFzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ofmoR18x9xdiHnHIsQGnhVJicizH8CAy7tyjAtLABZw=;
	b=krZXAnhFrNF7k9tDqiVUmJs55A900k6X7pVa03tkCJy0w5mzo4ZPexCD/kZ7PF5kbAgp
	 ug5jdZYVJkolaehdvnqwgJD+d1ktZu28TTsk8anQBZQHDtl8hFMfFsuLy7tnLETOAqFfQ
	 KKsgCUDcDIn2MaioQPI2PuRxj2Inzfp0ps4ot1PJ26etZVJYHo3FWharAcNI16ljIPHX6
	 nSKAlEIrIoyx3eE87Vnb/YpDQU3L22unDFQJz3JCtkNck7ReFZXo3KGs/aVYWR9+JuL1z
	 n+ViQMS6nuwHtJPg9lgZFW14h/P2d4BeMkV20EgdBMHSOFVyn19G8m9dLaU9RwpmMuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvxsHKCd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UtjkrYux;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B788606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B788606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvxsHKCd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UtjkrYux
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GXrI3334140
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:24:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ofmoR18x9xdiHnHIsQGnhVJicizH8CAy7tyjAtLABZw=; b=HvxsHKCdvxlayz8H
	Q5vbCTjAocWxri8w3XX1uK0Hp/Yry5+r3OwVjXccfWsfhBb+JOUMhAyrCJeVGyaW
	dEj6wV3dIrp3AScqGe6aqNEGX4ESTVJl+3CavEtuTTE7F6ROV3vRzR+E8t117s8n
	Og2Grdx+NiI4Dq+f3GS2UoguhZ8PYs0GvjPtasC5d8IXPXbeC+nOV6Fjm2dK+wRj
	t8+YlLBq7sGHbLIkmilpAxJ1/ll1N9GupFI9REa0Cvw6UETZwlGiMhhEshScPhU7
	kFQI3xf3/hB6NtOq/gtC3Dmr+z11A0SiP3FwazQa2mEnSENgTMzRp2W4rK84mpOa
	nXYz5A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9fc5v2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:24:14 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso401878a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797315853; x=1797920653; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ofmoR18x9xdiHnHIsQGnhVJicizH8CAy7tyjAtLABZw=;
        b=UtjkrYuxAMcqWwzdDmf14eeTGxrKSd/KlhvDbkI6ScUypInY59CXUKIMBWhbtBDErB
         mB7TsViv0rUS4DbUCndBEjJy3O95XSgGoaVhEbH46k4RH8hFCOM9V+2MuZvkWuKKinop
         NsdNYqLuiJkztLJely1OLqHjEUObTJqCl6qKEW2qcS9abZd58GtFqcabbnP0OUZDclJo
         h8Mwk3Blqx/GSFNtA8a6UvQhIezBBa2X8KV23bqCTAq3ntqU3YbD423N0gg0YlEFW2Zt
         y/zO8Uzd9C4XtKYBm3JHcOVij0irgtnxy3zXM6+w7HVKaNNysPrnKYmrihH8sbFZ/Kbp
         VcxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315853; x=1797920653;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ofmoR18x9xdiHnHIsQGnhVJicizH8CAy7tyjAtLABZw=;
        b=IlN1NpBt+YY7w8No55PN1xLvDE6cG/6brwdujCP7XvxhaHUtHUYnrxwXmABjcL9Iz2
         1ds4vgm99nfuakEkvY/BEoTBWlXrh+a0VkfT69VCf8iDYcrIIpWrz6HX0e2+l8acgOSM
         c3bQmqdrtoKmivH7qFopT6sjDCoqBkG9abPq6/QtDqN5CKQxOLThuSl7rjSyto6n8hXT
         sov2UlAVoK6RipjZRZS1XS5kP48aLX6ZKucEyx4VgBkYgmfOg0g8GrCSDns/oHx2O9lQ
         NEaUL1zdYOlAhx6FGC4Pvv0VJK1eHoKhSpzRMPyOvnlXu91N+bywaetAezjvq41NlyTR
         qMCQ==
X-Forwarded-Encrypted: i=1; AL+hErEPDZSF2kfwcFj4zj7ANXbH8ujMsMUtbilyQCYX/cXEW/43Snw/XQPOi/d4MgiB8uN2YQLMtzXUvCgXsL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeRmJi9mK39W5QzZnQTe+mFDeSWBas/K9GqevPF9r1l8zEVs52
	Z7YbPNNZpmRDWiWtiBzKyYrIYg1f1740jLbuXNu//PdC+QEQ8CyxvKwWd6rFaEJqwvBIt8haXYG
	Rc0waQzGYZCZbkxy7dI6RjIZbZq5z4Nk5u5TsYt9Cx4xWikRUcKvQvdQLNtpePGG4SeM=
X-Gm-Gg: AZFdTZfbUl/qGbXOf59BnRT7oUHjaEvIKgoaIEgmpo+y+ZdCJUNblOQGFnQr9G4+uv/
	5hG5Em14UMQgpnJfT5GSNiXZuIYHaui/d2zTGAC2mp/78vIZmYGuEV7vN3HRd7LQCOM2XGeuXFk
	JS8LCwArMyN7io1LILEotFYkhmqjizNje6WC+xjqxB79T711//5CeeVRUrcDZSxyZ9fkmyL8VYv
	G53MD+zZeYdWFumo33RUnCzFdoKuXAY3oy9VEHZRkiHO5tn/+1jF76WZEk8TJNGPdl0pHm0sWBB
	odPxvAKPcO1UYo+e888hhogguXJyuw3l1eEUxUcuGTyFCdbvZd8hm6R8v1MrqZjaXH+qq+nRHCN
	50PTyXwsDUvIpAOmD86hHds/eNhBp5guZ9IfTZlIQRuh/M+Os6E4Q0k7zumfhYP6+9jJ+HuhbN2
	o3xuc=
X-Received: by 2002:a17:90b:398b:b0:3ac:83c1:2c0 with SMTP id 98e67ed59e1d1-3b8ea05c616mr6428451a91.64.1797315852677;
        Mon, 14 Dec 2026 22:24:12 -0800 (PST)
X-Received: by 2002:a17:90b:398b:b0:3ac:83c1:2c0 with SMTP id 98e67ed59e1d1-3b8ea05c616mr6428436a91.64.1797315852107;
        Mon, 14 Dec 2026 22:24:12 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a29f49sm7765865ad.18.2026.12.14.22.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:24:11 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:53:39 +0530
Subject: [PATCH v5 3/3] arm64: dts: qcom: talos-evk: enable ethernet node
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
Message-Id: <20261215-qcs615_eth-v5-3-9866182bb24d@oss.qualcomm.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
In-Reply-To: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315830; l=1655;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=L6nWQBr1Ufk5vGMu1P9STATIu8o4c8kdnClMPZ2jX98=;
 b=P+rN816Mnbz5UwtKNLfOuiRYq/BkBCUx62z8Cksg3zIk1pgQ47vr5U9p8VOma8ztCi4NM3MyU
 FPsoMUGgrsVAth67LuiQKAQcsrFbFDaC0YBUlMGSW5N34OlYh+EEm6D
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfXzDhvqkXiv1/c
 oEfaTXjynxrJj+WUDQkRzJI1xEk705yk3fr7xj03ttaIAxzpQuEbaXg5hzU1RueA9k2sdqvzJoO
 7GV5DiOwb4LmqJUWB2+shtyAvZ8okTHm1Xh20QwQf4Mp6gWIRl+jWlGazA6faW7TroCKSzvryVo
 rXEXlr2sT7s9J9huOR2yecprjE0ewubVzpUI4lPatzeAeMmlDKDkH+SeqGOSDfYwkCpV/L8/kbR
 aHe2b35Bg38FcdUpdOXC1haCptjyhd6fZWkqxFKoBtw9posmyimJtOwqvRP70lvLOvXhdGgu+1w
 CBi7GMyrSpiZHoKeWviaAol1XiAnTFhxFA0HmtvBQMiEkpWzH34uXDFCO3McrPGCaOjdTV/zij2
 2kaHgohZY67H6ARJkU+7qsvyGE7zttXvHHbAe+zoKZ9ae/XAoxiS0bUhsidTBN+scLHXGhR5bpF
 suGFJRmxJQGSryRyY7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX5wmt+RQVfJWM
 UqNYfjWjgYYPF1e72n8CsPb04MbYleVmw882vohrjRj9VcvA/iOGsz5SE4VA/vjUOQyZJlBI6oG
 DXhO0H3hPo6LE2NsCy9UB7J/W+PZjZ8=
X-Proofpoint-ORIG-GUID: XihVTu5Z1oHj8IZyS4_gn2btk8crZ2NO
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b20dd0e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=2pJHI85jRlGR-6_JyjoA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: XihVTu5Z1oHj8IZyS4_gn2btk8crZ2NO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150025

Enable the Ethernet node on the Talos EVK board.
Configure the RGMII PHY, its reset GPIO, and its interrupt.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos-evk.dts | 43 ++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos-evk.dts b/arch/arm64/boot/dts/qcom/talos-evk.dts
index 2ec3710a227a..2a9e52028e3e 100644
--- a/arch/arm64/boot/dts/qcom/talos-evk.dts
+++ b/arch/arm64/boot/dts/qcom/talos-evk.dts
@@ -112,6 +112,33 @@ vreg_v5p0_out: regulator-v5p0-out {
 	};
 };
 
+&ethernet {
+	pinctrl-0 = <&ethernet_default>, <&ethernet_phy_intr>,
+		    <&ethernet_phy_reset>;
+	pinctrl-names = "default";
+
+	phy-handle = <&rgmii_phy>;
+	phy-mode = "rgmii-id";
+
+	status = "okay";
+
+	mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		rgmii_phy: ethernet-phy@1 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <0x1>;
+
+			interrupts-extended = <&tlmm 121 IRQ_TYPE_LEVEL_LOW>;
+			reset-gpios = <&tlmm 105 GPIO_ACTIVE_LOW>;
+			reset-assert-us = <11000>;
+			reset-deassert-us = <70000>;
+		};
+	};
+};
+
 &i2c1 {
 	clock-frequency = <400000>;
 	status = "okay";
@@ -193,3 +220,19 @@ &sdhc_2 {
 
 	status = "okay";
 };
+
+&tlmm {
+	ethernet_phy_intr: ethernet-phy-intr-state {
+		pins = "gpio121";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	ethernet_phy_reset: ethernet-phy-reset-state {
+		pins = "gpio105";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-pull-up;
+	};
+};

-- 
2.34.1

