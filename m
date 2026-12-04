Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370848;
	b=h/YUtrnP6wpP827ynN48T0Jc0JFJjj4p+p3dhuhDDd6+I8YnolXjf9nuOnytm+t7HFDc
	 UNjrrBz01xUHzCEMfByArnfncXFwM+qCOsXYXGP6DdPDlu58Xd/ova2LPCov8OyeqRh7N
	 IyFTBZrCgt1U3SDR3bc7+ctRI8Zh0YZcPucd0yJ7TuoAqJdlNXoe3JMoD9huZU7MO5ZAy
	 E3qrAaU20naQRPz/Dg/A0rLpFJKrZxpgI9FZhSQqxaR1pijMtmrkJ4IhTZ7cWL6SGcP+M
	 2qzxCXe06rNC6+0DyURy6E2jrRbDpR8IGRD6frpYgVX6+NEJYNm1vCPbtTaWZQ3hGwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370848;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jvOmRzBc2E2DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=;
	b=0I+qaZYjVeI2CJZRCf1TxKWo8vkZMwkGXASikrLOYP3MBxTqUTJ0Usv1lmbcWtV2JZ1e
	 IxbqZ/JWD1+HS5Ub6p5h73ihRJU8G2PfP2baLq1jWLWRKfwz8a6fcQsmlQEU1epKFiPno
	 w1PGt+K/Vw5dJPyBAhhoOh+MBxeEL+a1q142PSOfX5nHFptwav3ArZKzrR2AIZO4uVX5k
	 vVBNiwsraduJ4JLQcsSKpcHj7tzyiupa3M4U1cTMF6xn6fX+ccLv6tZwp0iTM/HvduxQW
	 WE1E4j8ET1th7mzE5z1fr0Ii9yDFsrEv29/7iCVyQEYksR8xfEKO0OJdVIoj3ihs/OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hemn1Vuh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KK38p8q1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4584606A6AA
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4584606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hemn1Vuh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KK38p8q1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GKYL1440629
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 07:54:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jvOmRzBc2E2
	DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=; b=Hemn1VuhGWT/CKjO2FbUHJxPSxn
	gLnSMKmwwfTf7H3IX7F25h8A7v8dyLQhMjqwg+u/bkp9xD6oCW2ObUVlwsglm8Rr
	KIvroy9PtHGKTJ08T8wyZTEANBuHVneMmb3Zg7Cptj5xaejI1CG7gRBl1Y4bbV7w
	xaIojRiMKoX5Q818WF/M4thSjD8940LHj+62PG8Bs+ty+aH9h5Zqm8l3MseJ0sEB
	mKUL/5D5ZtoX2tF9Pc8bjufJ/KvLmC2Ril9QaZu2HyvjE3Tv96ARtAEZ6HIHDeFw
	/5revHjrl17ByEDUMkFyUsMwXjT+Eyxfyic5k9Z9r6eDt0CSRkeCJwsTcgA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7rgenb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:54:07 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e13604fb3so401562241.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370846; x=1796975646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvOmRzBc2E2DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=;
        b=KK38p8q1yQpK4nWDYTY4KjTST3CLM30Qrm8ZkmLH2CZFF4fye82yha1VnhVcXniHyN
         Xk1T7wFivaA2KqUxmSByLOo3Dfei5oBrffhVqY7NkOw7/N5KfLUh1tPo5aKV//gfXkMG
         IZ/pqOlaRxbjowy7UHg3o/8QuAhRFdv4YRlDJgpnkcTEUobiwGCKt5H5f45nDJZhB5q0
         qAesbAEM+89AmTdLl2YBSi/jXI2Npgxc8z2dHONekPUHdJnKB76fwWiLnQQf9at1Mtx/
         w+w9i9xT96/WYxhbnRZGbPCTWUYfewR6JEdWPHGwGy16BPIX9MF8Lq6A5Ri13rqRqiv7
         HtFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370846; x=1796975646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jvOmRzBc2E2DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=;
        b=ep2AY5jTnySqKtZloQnWTUN7PCEN4fMOYFMyDN8sKr62UPsbNUNHUYveOIZAiN6zvx
         jW6bbnY0wLlF56ftP8izDBvxv5ZBKhw6MZyTKRenZ6fxHjlggtkMT1b0lOxMxAh3cRZe
         Bedqn9qMKTxfMN+5sI1Lx25IgSdLnUc+hRXQbavpHllYUExKvzIQNurDE8mAOMhEZuTW
         J3jF8ih/W4l/kckfjPEVkJ06yASnsTt/qq0f7SC/R8hQFAZWqQiAgaGizxFd6AyugWe1
         rSEWWYSI6gybPRotP9u7Q9JHxDDvK93ET4OBdSSkmZl+8sdyXmI6Y1AcBGJQRvHv8HUu
         C24A==
X-Forwarded-Encrypted: i=1; AL+hErE3px/esbrahvwf0wzYIy7lt5nrAmknu2kDtWiMk1iS9wuiNh4V/yt5H0qTpF8kQerF/+MBl9lOXGRUQ8Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nmj1es9guf8yYxA4r81kbQYS1eztcs0AXvoJMRMSqxm2lm86S
	K6WdMDhNG/++yW2pDTsoehI2AeIt4OGf80B8kK83/bFxbM1qD4qzuY93yRXt9AOB5zA+fYt+zU0
	25QlWCIDr4JMSOqrP35m8J9sVDDGuDnYXXeuDoy/t6qMaqcQMynDBQoTMsY+U9fBTN6Q=
X-Gm-Gg: AZFdTZflM0lsvAcmakSUfsqgEhyxgrKZ2i1azsJ42myVmNGXd8JWoPZ2H5dsF407U46
	7RwTAq0h5hOqYhBj3seEUJK/Lz9uxQ0xx7eAvgXAf6tmVXiZ44y0OIHlsPAVEuvDm78K7UvQW4u
	dOvXrLjFspCfd5MCK/XZUhaQzVm1DqcDMx5dO70zTLJcsNivCj1uL6kXG96vF0xVegh0fGGBtuJ
	Xl2AD9QbTHXhU5kfOsEXt56rctPwNa2vgA6pnPFzLN6DOg2rLRCaAWbNUG/On15EXybT1xhQItV
	QMMOkN2oJdnzsTnNUVqSFHO2dKIvz4MPRPeCG/gxxmbXy7IliNCCbfwAAzpCGiH6snzTS02y+FH
	lObmK9O5+bJdcR87eeZRC7/OXVyVRgnt3PIdV1UZx6Sj8j2NaWbXqElP0fHnGCZr3SuEQblL6
X-Received: by 2002:a67:e7c2:0:b0:7c1:9286:296f with SMTP id ada2fe7eead31-7daec8068dbmr801248137.25.1796370845693;
        Thu, 03 Dec 2026 23:54:05 -0800 (PST)
X-Received: by 2002:a67:e7c2:0:b0:7c1:9286:296f with SMTP id ada2fe7eead31-7daec8068dbmr801232137.25.1796370845236;
        Thu, 03 Dec 2026 23:54:05 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.54.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:54:04 -0800 (PST)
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
Subject: [PATCH v2 10/10] arm64: dts: qcom: sa8775p: add the Titan camera NoC node
Date: Fri,  4 Dec 2026 09:53:39 +0200
Message-Id: <20261204075339.4077387-11-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: xzUemHVDwgDGEqAf0xwQFua_x2h3twwy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfXyEZoYmcwh7vm
 RNY54SO6Inq+x6AvLZxsqNauFWOMOcrrrLtx82rIN+Z8dljOZWtZLsXWEdTeckTiqczN3MAHEOd
 xhbxWPLNKYnmygp1GFRl+C0ylyc6Sh8=
X-Authority-Analysis: v=2.4 cv=PtEG/AM3 c=1 sm=1 tr=0 ts=6b12719f cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=nNIQ5QJUbnKX6EULQ9oA:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: xzUemHVDwgDGEqAf0xwQFua_x2h3twwy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX9yMebqJciLJ/
 A3h5ZEq5mFaoCND2dFgWQHj6jmcLtRX7hDYd4uGjTR2/KqQhYvovz5hb+entkCaFar+dGJ6J1st
 +6+l4pXoSghP5s2lAOrHqeV90EIV4z4oS60v0PBx5uBA+7B+TgkqstNw2UKIp+7XS85Ff+2KWPN
 czTuq0eiPsuolVRVpUjlX8OwgelH9tKCwcJcp6lmtdBEi+lLx0uoz3038lJx+VR/56BQkmnUuQe
 LNoH2QNUxuD/e0tK7S1ozXxPAtrUK/wJO/LIldJdLUvQe42x+aU4UUU2U6E5IVHX8dtg3GQhsg8
 e3WBi7dFzRkfBU1D4nT4mG0bQDERNMWuItsG9mj/H7RMeqyzVoZ0/0+V4t4Cd8pNSdBtKGdkZP8
 KJcjTRt6W7khc1YGr/ENja+9FHDunQJm+9z4u6j/q7MD506iAzybidy88SpkoOIbCYH94AtJNLj
 R/d86XJxQ2jcQfzGTog==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040031

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..308c05cd6d1a 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -2001,6 +2001,53 @@ videocc: clock-controller@abf0000 {
 		#power-domain-cells = <1>;
 	};
 
+	cam_icc: interconnect@ac1a000 {
+		compatible = "qcom,sa8775p-cam-icc";
+		reg = <0x0 0x0ac1a000 0x0 0x9400>;
+
+		interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+		clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+			 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+			 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+			 <&camcc CAM_CC_CPAS_AHB_CLK>,
+			 <&camcc CAM_CC_CORE_AHB_CLK>,
+			 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+			 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+		clock-names = "iface",
+			      "gcc_axi_hf",
+			      "gcc_axi_sf",
+			      "cpas_ahb",
+			      "core_ahb",
+			      "cpas_fast_ahb",
+			      "camnoc_axi";
+
+		power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+				<&rpmhpd SA8775P_MMCX>,
+				<&rpmhpd SA8775P_MXC>;
+		power-domain-names = "top", "mmcx", "mxc";
+
+		operating-points-v2 = <&cam_icc_opp_table>;
+
+		interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+				 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+				<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+				 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+		interconnect-names = "cfg", "hf";
+
+		#interconnect-cells = <2>;
+
+		cam_icc_opp_table: opp-table {
+			compatible = "operating-points-v2";
+
+			opp-400000000 {
+				opp-hz = /bits/ 64 <400000000>;
+				required-opps = <&rpmhpd_opp_svs_l1>,
+						<&rpmhpd_opp_svs_l1>;
+			};
+		};
+	};
+
 	camcc: clock-controller@ade0000 {
 		compatible = "qcom,sa8775p-camcc";
 		reg = <0x0 0x0ade0000 0x0 0x20000>;
-- 
2.34.1

