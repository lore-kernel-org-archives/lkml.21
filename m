Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116703;
	b=m2wse3gdvzswVNLWHO5NaaCw83nmqPWIBpbBj3r3fxV6ikKCBgCN1VHpmlYEUvMWGhlj
	 t7OxPWoDNf2uKGUdwnzavzW7sCbjgZ74xaAWKm9a18G3us9a8xsW5V2reRZCvvbUjb0Ik
	 U1WQxxYzgrvQHYfl3ksQSYlFpUJnaf0mX/grMOnz0ZuWZH1lPzHwNGFPjES/E+tN7zcOh
	 JOycJ6nT6829lbas+kqh1e7LI8nw3kSrpldmVWzxLKP3Z1CILJUlGIep9l7jG4eQJzseT
	 gwp7v8yeb7Fmz6GhTq4ZDHqZV5wAG8CPh8buA85ADddbw3+CH0ksKVUfHSqsGJ47SJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116703;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Vvs5ARioV1PkTy6O2yJfqj8uloW7COq3devt+e43r3E=;
	b=RbK/G9PiUxvVjWInHasJk/E+jCcJSQ7/YqwwTfjLytDuLTlL0keduKdK4b06sVO6Zu4/
	 +vFzuStdlHACwY3Solkeeeam/uyVma2ErUhRCAZbCs6CxMZMDk5OqWhxUVSlF1hgX0YKz
	 zhDYDFRluWzCEAc+RxoiLEBOhAizeAQRZP1v6BnaZWnMrqFo6eJtkJpXev/O9KThLH62h
	 c17bcqAFWImFBCH1wkg7OrEPfuV9RP5ypuXj9D8c0YREnxV3Z07zop8PLpFy1GMUASVZS
	 mCUPRTv4oyXkP8O8yVYOeUVme79isDDRgUhpheMDd5KEgejiSZe/CVyu/G3ByBUiquQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IjyXsn0G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lxj4SsoV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA37606A68D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA37606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IjyXsn0G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lxj4SsoV
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18CPeU1043714
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 09:18:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Vvs5ARioV1P
	kTy6O2yJfqj8uloW7COq3devt+e43r3E=; b=IjyXsn0GE6hQOhXBuaolf/25NdN
	gvLJXaTn2tb/z66cgRFNjPZWawdupb9zF4m/7BGCgx74fm9CaFpSiTK7LEp2MbLP
	8IoaPZGtsr7DVjx6v85tFC3n+ZBcLK7iP+ldlImpz9grKMlrU1mM8AZCQGAL9PKe
	xBLYdYqdwlLXZ5Eb5djns3eiMLfQdswyYzu3gvwcnmS/vOGmb1AhAiy4Xy5FFIg+
	Jz+2RUbJQ/GVxgLy4KD44CuoKhLIjTPwLoAUbx3DlDqpiob6HMNPzMnQPapmo9n/
	w2K3RGF6xr+XW9Q4+hwKNzPp9MAH8m31kZnLydCp5p6UzD0kKO3RzfaFSzg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke31wxr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:18:21 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8aa185840bdso8530773b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796116701; x=1796721501; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vvs5ARioV1PkTy6O2yJfqj8uloW7COq3devt+e43r3E=;
        b=Lxj4SsoVdfJhel0hJmPlh1FxYSV34upbwA+D2XhaW8o9Z/8St7bgQ3XNwPVMSjPSvu
         p7vUoh0hpJD+4SrPG/xY+2k+aVjeiXPzMe/PLkH97soS57EMtxFRt7FguB/UWC9mof4X
         JONOzkmkgWz4TPEMT100tahI0lMbBB8vRqRmkU06BmYoLw0Q3pZOUzu7G8pueVGxV6qb
         /CwaaERz12Tj9l3HRT2vTt1WIFLKVrfssrWYfxZHMdu60RFtEebGX66JmtkGQSS0s9Jq
         fZHCCG3uI76fzbJMjZn4WZdGh5Ovxgbec9YDsYlxaVB/yIJGddpiOX3ot8N2x5NQxsgL
         IKTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116701; x=1796721501;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vvs5ARioV1PkTy6O2yJfqj8uloW7COq3devt+e43r3E=;
        b=M1NCg+aMioge+tAsz1x5QMLprKbhybHYr5umnl7uzd+FqwZTtAK6KSHNW0ua396HwJ
         69zLoqNtyHUKFWGE/MTEcroq4m8Sdu2tm1qzS1XKUiJVVdeRYf07Z15fdAJZqbNEjU0Z
         9GBz4aUnC6XfAepj88vOuPMrXT4R+gbMt9RdmYZ0n3ttXQANrr4RjNiGg4Dvl91h+/RN
         bji5DFwHIVRc5E7PR/3XberPhiw2JhRxqoJkO4wsHdcR4M+MC2B71I5SwbmH/Vw095tb
         UWQwylUKFBaH1zfn+Kq0EoDBw3aYoVBUWugzTpSlIcnTGIAP6nh9aeeIqC5j1zojbUd/
         1gVw==
X-Forwarded-Encrypted: i=1; AL+hErHYAT/n1pqzhPDgIbokYNApv2tbn/hDyCccG46nHFa/c9djM3WBE1aWvSWBCEVx+0Wu6IeN2CB1f8cj/d4=@vger.kernel.org
X-Gm-Message-State: APuU4Z//ZjLMSvdy7rVY4QoMAdWCQj8Gmhs1z+ADKOpAliyLZW93dRTh
	kIq/yUfLSkduwcIR/pEn+vXvJhcFfayGSRdAwiO6qowVYgfi4pcrk69trUk5jANXl9qKUXg8ljU
	xHL6HecU+5124jjlvnJxpRYsPqslLw9T2f2+sQ+gguh+qf5npP04hyzrcGW35TJp2weDoq9JHyp
	ZaydES
X-Gm-Gg: AZFdTZcCgtsnIa1QFSVQ9o4IS6cjMYJld9jFBpd4tjsQh2jR8CcRK++AmvzYQ4A5HeN
	/4OSGwK/A6oVshBdD4vqSdFuhNkFkyn9LrHybvoK1pDVQNKt1RIziTlTgkiiWgSSzpxUZcaZkuM
	CsZgKR2cM0GAN0Rb5gIA+GJ0QHoES3bVzhYQ2nGzBYvFQxOTbOBzRFFxSJV61FyZXEX6TWkdows
	H+TMS0yySa4tugSzce3byaEv25fNbGX7lp4uyYWmlMZoR0Ldn9B979NscRC1FvaUvYPqXdIWHOE
	gKfD/D/iDvZxoypSEEUOxO5iPXTOV6oQw4wu6mn+mtwXWyCz+WzjM/j5LJxeB5p8i9YmgcAfqzj
	knHlxyGQw3TITSm2JWbREiRwIFtxBfOB46+3DkHeCxZPtrRW10A5NTErMx2clRr/KxybvOefv+B
	9oGd09kDDyWVfh/vdt7BK9nBdBqwbjppDR
X-Received: by 2002:a05:6a00:2d8e:b0:869:9298:ba59 with SMTP id d2e1a72fcca58-8c876741225mr38738263b3a.0.1796116700552;
        Tue, 01 Dec 2026 01:18:20 -0800 (PST)
X-Received: by 2002:a05:6a00:2d8e:b0:869:9298:ba59 with SMTP id d2e1a72fcca58-8c876741225mr38738230b3a.0.1796116700090;
        Tue, 01 Dec 2026 01:18:20 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm19583190b3a.17.2026.12.01.01.18.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:18:19 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC 3/3] arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc
Date: Tue,  1 Dec 2026 17:17:27 +0800
Message-ID: <20261201091727.415871-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
References: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: B9t85225axN_tsIRGBUsGlS-qqZNnzL6
X-Proofpoint-GUID: B9t85225axN_tsIRGBUsGlS-qqZNnzL6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX4Vjt0PFSLK6s
 KXHM1t9i9zXJeAHr8LLvo7TNb/EViSbDdyeUk4v65GXXDywGaWZ9Ql7469rBn8TbyDCA3XFSjEX
 qLgWfAXsnTmdVNNi+l4C0XV4Uhv840aIEMxIO5KgB/ZF58dDOPnpf0XTHOxBibIr6zt2B95k043
 3RTaa6Lt51wRVFgLNmFONhxYUeTbjXgwmFUKqvcldbtZjGSAYnG+EW6hJXHrMnQP8y2fq21oekc
 RfURcjO6GyqxalQs6bvS+u1FVnRG8NChU9SA+1if1j6HR5eONVn74UeWZyohnKJ/QeZLlLf6W2j
 x8Nb/6uceexM4Pul0o/myUK/MoK1ZZ1eqszUK5yAdfnS4i9YmkoiksQ2KwkPoF+niB5cPf9PCU7
 FtKJ81v5JOUgFRQ7Z9wFX+dOm8C9hXsxjamSZLHEmMKPpUp8B+ekwZjvtQbPsQlaeQSAxECYdzP
 Y051Z71xkJgDGr17E+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX0KWz1LMrI3C4
 eB7xkRR6aFxObm5gkiLF9yCtJi+WCZ+hSAxQfU3HlJ8m3LOZzxMUoxnyqorQrHJ8TRAczT3Zo8J
 DlxltjGcPIds4j6tsC+BBohY9IVEaBU=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e90dd cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=eVStAJjhTAOgR7liDhwA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010036

Enable ADSP1 and ADSP2 remoteproc on the Nord Ride Embedded board.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index 3f764069bf1b..96f87fb57956 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -553,6 +553,20 @@ &remoteproc_adsp {
 	status = "okay";
 };
 
+&remoteproc_adsp1 {
+	firmware-name = "qcom/nord/adsp1.mbn",
+			"qcom/nord/adsp1_dtb.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp2 {
+	firmware-name = "qcom/nord/adsp2.mbn",
+			"qcom/nord/adsp2_dtb.mbn";
+
+	status = "okay";
+};
+
 &remoteproc_cdsp0 {
 	firmware-name = "qcom/nord/cdsp.mbn",
 			"qcom/nord/cdsp_dtb.mbn";
-- 
2.43.0

