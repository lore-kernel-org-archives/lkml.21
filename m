Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129966;
	b=UMZkjbkkZVbHIKyIXqAzeYv0SFm8WzhWBLa6wNvRaZWcx+zYh7ZrRKFCEdC7Gnh9D+KZ
	 Q2OXzahfV092kPCoifQNF3zDkJVOZnh4lnGVG9/4CO9krF9zvDQpZlhronbwIskF7IFo/
	 BBnNaCL6Vc1hI9Z7/XQTXl0Y4jOH71ryJ1XFTD4c0UVvAX4P6V6CsbZUrhA6bLkPM8PnK
	 zd4WraWHfcHV6LZe+xECNcD4oTfCW3N0cvVmqUnsckIEIlcTQs7MNHuKYt9IjFEf6LgjY
	 qVA8aPy1vSVTAU7+YM9pgJPltu05+0Qccvf21EfROFFhzPf246UsgRf5FwBlIp6mD1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129966;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+4OdKtBkMlVocSiOViDkwteYw+81H1U7mhaDvSgfyr8=;
	b=5JosdRLd76liNryUpzbq+8EOziJ5QhQHVIccmuOm/9b+gPN2Ih7k6cE7m11nBkLtrpRy
	 aV+8NCsPeOE9iwyv7SCytmH/XoMllN+vQaQ6dHle6ttfTI2tEDAbRAc4R/hkXnfxDI/zU
	 gnGIhhvGaxilKV2pSvEL48XiI1AGcWmfdfH6D1sg5Wc//28+v5rDAjTxyodhwsH3FFZqT
	 vGu2aaRRKW1spfR/vDwbzIaOENiQX17TOXg1LxqE6qkhs4n3Lvd1c0czCW7xKDzgOxImC
	 o3YjL4JQa/0A0C0M5liMfUwaut+b8mC5ltUJ8edRd7p7IZfRz4P64VYS/+VHLvDn56g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDGeOKwa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kh0AjucK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DB4606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87DB4606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDGeOKwa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kh0AjucK
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQCNO455676
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:59:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+4OdKtBkMlVocSiOViDkwteYw+81H1U7mhaDvSgfyr8=; b=XDGeOKwaPejoc1F9
	RlWPd6jRsOrRhMTOaAJo7ZoWv8ba9E1Z8mkpkjXgcDvmYCSQgsa4pRys+Tl2GIZA
	xKSxps1dWoZmSRjbjOdoaAOZhyUIzZxTDE78AeH3smDY7T1H/GPsIbbVmo4X0vSm
	6OLWegwBjkjSv8OzDropRiTwzEmz6zbysL2Z7Gg0KlT3VmDJ4+kIxtm1KlbzW/NC
	EuvdLKym10DmpJmuy5ubsWW/9XIvFkSg1/kPgBwj8NIZ07uWouPxneCbiabwgV8/
	BPSM+LaIrZ9FzJqbfEvfdQnE/hQ1znmxa/QIM8W0MYWFIhPMGiTN4eo32Yhk23r6
	Lh2Xig==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth1w4s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:59:26 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso2678818b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129965; x=1796734765; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+4OdKtBkMlVocSiOViDkwteYw+81H1U7mhaDvSgfyr8=;
        b=kh0AjucKOX5DBtPw1y2/f+Xs9taf/RIA2TMftWF19OINKnUv3AlIB/REdkOz0pN2w5
         wEDbXBzUyhcYpjOkkFIWi9rtql5cjm+28/VIOlPg6QDLj39ANqc5H9FkBg15Kz3Dyppf
         9fomAmHtaSKB8yMMiiTeFPwHAFgfoAS+rJ6ejnTCcekWWwHvzrn/I1VAFD9lZycCoIku
         pNZegnj5V2vmf4hdlYbVv8oICpdxtbE3sLRRB6sL3JoBqd5b1JqMfbCKum1c0NB3o0R7
         SpbPv78IHSHw4kEoO/CslkF6oYhNXNUGJ7kKTCtqqmia26NoBdhDL+vI6PX0N83KY5Wc
         3OdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129965; x=1796734765;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+4OdKtBkMlVocSiOViDkwteYw+81H1U7mhaDvSgfyr8=;
        b=tGxVh9NbQJd20Jo0euIKFElPDAb2x3D41VSC9yco/6ZSRsgm2lMmEIQUo9oZqzTQmj
         8Dlb+Woz3cfdI9YxYQRUEz7iLGJLwdCrdfmAMsX2PAKQ6zrC16Fhz0tyz6w/M54bQ8ph
         SMIFHuSuv3KhDSpCzth7uMfoIId0IkesqawM613tycn+eB6uaUGbxOv36/tK1rVgerkr
         MkFTNNSftXtaI3tmSFHn0Z3n0WzBlRwcq9mSYVEwpEMC3PuBKti2ul8mxmwCCjqaVCSO
         /dc8Ul2iwEiOt/2hOz1ukSk9xKZL9yJGKwZ62eY8S8FrSG1ALcqwdR2GLoJjTg9Xo6Lb
         3LWQ==
X-Forwarded-Encrypted: i=1; AL+hErEIPzD21FDuOMnbPcYEKOUnNTFu9vX7JxRvTFWjski9f0CV/WaH2uOB09cK1VrW0/6UOghtg0pUWBvT8rc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9V0xlFlstI0szD0Wep1xGq0U3nGV/KNTz8A4motEjd581B8rAz
	n2h8K7MrTeh/2EJm53eNv9/QoZj3RPAsy1PSjqE7vXxSAMw7ibE5jMopEaLBtzcZE9R5LMszQCi
	pjqf+3FK4kfTX/WtwnJyTBUsUJ7Z42ATV0Cg1e7DYt5orI4DHjcyOQTSPgtcMeZgoEEc=
X-Gm-Gg: AZFdTZekXYIMDL/KBbx10PfWl6rYdx5nl7Ot7KIFSdxVtFIWHGqu8wLywFCWVycH/m3
	nzeacHZgkSYFxMeL5pXIP852WHf7/AlN5DNVZ0AP7Rteh2zgW1QXK1j81OLtV+kjWSxUQGeQaSm
	DqzXoZHt3epCBQn3yi2z/6CrQo5E/wU1t4aTfWUi1tkadF+2Jk3uzfpk7jNIZxocmAWcxU3Bjz0
	WWnpZo1K4/6KRVW5vvXwrsQb1rqIk3WPI0MTipILZNwWP/JRDV5jGXeaKR21nu8ABb9HNvJaaYF
	z9AVLqZbXyEprWgQRql1Zp7ot/YMntlOnZASCo5mLrWLXun46Duzsh2z32SIXXjWE3ApJ5+bxaD
	tcWXYnInexNAvkUD2CD/AswU0xiGyYRFHVvCpUhYntuYkERde86lrbliD+rG2L4XZVsTKyeDl2z
	Q8Qd6F
X-Received: by 2002:a05:6a00:4189:b0:899:55e9:880b with SMTP id d2e1a72fcca58-8c87bacb423mr36298278b3a.14.1796129965358;
        Tue, 01 Dec 2026 04:59:25 -0800 (PST)
X-Received: by 2002:a05:6a00:4189:b0:899:55e9:880b with SMTP id d2e1a72fcca58-8c87bacb423mr36298255b3a.14.1796129964881;
        Tue, 01 Dec 2026 04:59:24 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87420be40sm19539289b3a.57.2026.12.01.04.59.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:59:24 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 18:28:57 +0530
Subject: [PATCH v3 3/3] arm64: dts: qcom: nord-rrd: Enable iris video codec
 node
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
Message-Id: <20261201-nord-iris-dts-v3-3-70f2111338b8@oss.qualcomm.com>
References: <20261201-nord-iris-dts-v3-0-70f2111338b8@oss.qualcomm.com>
In-Reply-To: <20261201-nord-iris-dts-v3-0-70f2111338b8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796129947; l=960;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=pHs2EXt3Ly7kxB/mmRHMk/SqMUVWrt28kbSeWVTkUgI=;
 b=EFtdcr5GY7E0o1RPm35sMrk4FHnEN2v117hNtnQhINXTCe7crdJb/mfPyZ9WYHzLTrimYf3Mv
 LDCiG6HcsK9BBzoca6dPyUkSFA93xR3z0bUZGKiKQYvrlx95NxO0Oxm
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-ORIG-GUID: wrXYTlH-UdCOLFVgfPL_9or1TkqzI9w-
X-Proofpoint-GUID: wrXYTlH-UdCOLFVgfPL_9or1TkqzI9w-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX2EW85kR/ooi3
 3ktvnY0o/2/4X+gR5E7GEgnwpU52CIok5m59FRTYl40A9uTS5/KClGPVlO2Ks1LZ9nm5dSzINRU
 CnXrPrbbF04+Nx2POTTRf+k0Oh8Wiyc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX5vt/pH7iYhqp
 bktmRRiyAH51tTEDIdPRehHCSXRrIahxMTHi5k8NeAuIiEy5dzg2Snveh3v7LB3zG44G3HufZ4b
 LwP+U9CEpW2QlhQl/Czq9gktzCELmAxmq8EdI3c/L5wXcxvC58dekhvDPHftF6rPdxb7Dt51tWM
 YJAQI+9S/9TCyxMyfQ9jRrlEB9f/ZkxWOBQrwPxyULBIH0nazuAg1Kap931/HDpY/BVCPrY0gKz
 EKIwFvfV8QZZRegnplgypS7YTOFlmexcEHGZtjtzNyYyPcPLtTkOy7HBKPswhVZIkNcGXDYXM5X
 xaZIo0cbJjE1TKqs2bxVKn3APft3FqKD93b0QmCnQW2G8wgeGgKLscQ1ENSkk5FHMupTxX7v6l6
 9UjcFIfUPaQu6YUfg8A9yoJ/AM1iCVSay7Wam8Ntt873Sj1iHyS9ArQg2oYwnKTBfNspThTjtUL
 VHTwTPB/5CnSRG4H5Aw==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ec4ae cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=HtMBSpEu5xi8YlTHYloA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010051

From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

The iris hardware block is described in the nord SoC DTSI, and enabling
it here allows the media iris driver to probe and use the video codec
functionality.

Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Co-developed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 827d3ba3a2383..cd57aa8b29c27 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -475,6 +475,12 @@ rtc@32 {
 	};
 };
 
+&iris {
+	firmware-name = "qcom/vpu/vpu36_p4_s7.mbn";
+
+	status = "okay";
+};
+
 &pcie_phy {
 	vdda-phy-a-supply = <&vreg_l6a_1p2>;
 	vdda-phy-b-supply = <&vreg_l4a_1p2>;

-- 
2.34.1

