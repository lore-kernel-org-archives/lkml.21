Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341681;
	b=qCqn+y4LL0WHM5eKOs9PUU5sslyTXtwtgM1ml+CHKoe1U/tIbpgA7EdZzfKvaIPptavl
	 6Yke/FZBhyaX0FiNul4jfotAsydyHc76UB4PLRUFolivhVgOdn9Q9cmHEdm85HUrCN3t1
	 lz9JLmJ4SRTQpC8f5Pn+R/IpX6mqMnuZP5mgZy/MNs87pFfbIAb2nzt0IdaAw29nxjXNp
	 owa84H2hsZjPTj2zRkbFiQFao6/xmxwR97ESkVzdqvXmHVWY6EsOvccKYXkmK9zpbLFWX
	 GpiOVoPZ71yxonFn6GOELAgTA7z8t2uH62PTy88QjdAaPQCRwnqe4srTukXcNYdmiyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341681;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=;
	b=EKhrQLERFW+ylwTxgjsUf2Yd3GBX2BgSozXoXvFCbVA5TUkBH58Xe5PnTLSa3FPPNSbB
	 pvoPtrPSB/mp4QQwyXYIV/82hnefC39JXeBNiPaiSF/97bBDwEcY3fmantF0jmgmkxHNB
	 mY7yuWUam85AG4p7J21/0uuKKSk3p8mQ7nYxapzfaWIZ++oLvcn4U5wh8EZIxqOKwRvZ6
	 QkEX7MCky2RV0RSvp4mLbG6WJ6IPVC6FQzlLTd98+yPnQHlO1PciYK34gb9otqOByrQa0
	 LZjGNaJnv4uOQ4XlZ6ewf/azWWJhNly3IfgA9DVe0Z+Lvm2UnhhbxYMNvEJ0NdTbxBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xi9vAsMg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlRpKUm9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E05606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xi9vAsMg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlRpKUm9
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Ulx065276
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:34:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=; b=Xi9vAsMgnq56dJJ3
	1tUmY0Pj79gcJPUFCyu4reeXcgOPYaOId5OCrUbYFuW4uqm8Yq+Ohq1p8OPTHt2Z
	+8WK0VmXPGKYeY5QhWUghNqJRRkm4zwFRbrTV/CJNdQOnMopLaKq5qYTxog+76uw
	qjZUtWNwfKN7JdZRBbCk07X+pTBjNyDJbAVbv4VCZpUJ7nRh8p0VyexkKhEiGgNH
	92itj6KY3RUzR3Zuone99mwQqupV49h14OLnPhmI+PVUVRtxtaPwF9GLD0liZLsr
	KhsKz+gS3OucJilP43a4/nVI0keftOpvbnjb+cKDA+KYRUaJtkLZ5Y42IBRQ3c1a
	J63JVg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52hbb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:34:40 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0558afebeso884132b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341679; x=1797946479; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=;
        b=VlRpKUm9j9J/pijF05euuQmV71MRyxKyvgqNuOZX5cKs3Nuz3HMvoXXbW7jc6wn8eg
         JWEE8z8Lqjdnty95ZBaNrYDs8s/jeFNaa0E/BrI0/K3n4+QNTpxLNh1oiwVxs5hV/Mka
         MZJUGMN+HL7w9fI+rGFN593699gz4tzawPViNYy626ZEbLYrttg9W4X5mCHc0d8RNlqc
         VDhHpXRf1XJGfuUyyJJYviG7d9N+lt3G+gPAQ9AuiV5AgAG0+XWC4hAMCh/AVLh/cos+
         4WXLy+bF6FqCrtXiD5GgeDUUASi6dVfW8ZbNFdobjM/Yxvx5hdFiwdns18cKmSWiNkbT
         FRHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341679; x=1797946479;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=;
        b=OkEgVWS/K7dpPPJB22TtBdO8qhxiwWjHTwe2HekeW7Kj0dDW7p5iESTfB60zMIzZsb
         7gngnPfxeJJLSOltRj4gR0IT3G0UZLlD6LrOXAwil4V+T7hi7ee2IstBK3Q4w/QRomEw
         F21Lrd6wRyXYQmhMdyIPknIpsqigw22wiEJnql4cFFrHd0UDzGXF13TYCtg8tRdLtj+O
         5AZEateoVAC4gkETZ+8NlmvxXxTZO24KmcQC8eIqWk/dr9wzNfhoDShQ7LsBK+eLZrKK
         /WPn6me4PiPvpVd/p+CjHtSU8wr6cQpPv7Z2zUZXX5yPQYH/3mfo2JhSBTpDkDHMxw80
         IjWA==
X-Forwarded-Encrypted: i=1; AL+hErEP5sjtPU7Xv1qR1aR1Z+9YAlXKME8h/Mn5+7BvXywNI2MKGn7aKJKN5k7I+24mUkylygoL7ZPoNYWlWHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbRK8blT53rBfiHxwW7r6Yri3OTqauaaFaFLhBPoruct08RLpv
	3cSsm767w8Luhj84rFrXOtWKjVNZLG10uGkX/fiS6HUKcEShKkVriHQb5V/BQjWNyHU4N2PWfm5
	EPw9i9eQ16d+XZDuMf/EZPHTVxWXmJqKiI9Uq4knsXc2dnBYX27cZJUUM8OdScrUe8Uc=
X-Gm-Gg: AZFdTZfPA7ExjaLf2jan7oVR3OrxwH75aKQomMwIRU3h564ZDabrsoEmaZYbcv8WAFQ
	imCEO+461FVkuPcPVRofATA67fgHFKyD1+qlSCggiLQ2fqc8PpE3VBFQF9aMmy+wue1hP4eRnkw
	1gOmfKkohkWpsk18iqvv/LP8VH3dWAMWzHheBIN0U3x8Rq0ONGZjDUW6JEZrV19hXxIbf0qP54v
	/zjpis4klY8ihfYyS7wjf9BCfjALpvVfNPmb0++le3u2MH1hdwRSPZN97THkStUL8pt0D4WLkqH
	cG7J2OvmtjmMKPDVKX1H3K14BbyXAgAUSJxSBn85WUw1l9t4BccXWv0VjDxu5IdK/btHTYKm7ig
	b2PlbAvuHdI05Je5GhmfdkfdksvMhh52Wi5ctOY3B3mUL4zu788cTy8Bkd03f+CZxAwmmPk7lkg
	==
X-Received: by 2002:a05:6a00:2e12:b0:8e1:9dec:a1c0 with SMTP id d2e1a72fcca58-8e9ea5d5d55mr7400646b3a.49.1797341679150;
        Tue, 15 Dec 2026 05:34:39 -0800 (PST)
X-Received: by 2002:a05:6a00:2e12:b0:8e1:9dec:a1c0 with SMTP id d2e1a72fcca58-8e9ea5d5d55mr7400616b3a.49.1797341678635;
        Tue, 15 Dec 2026 05:34:38 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:38 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:39 +0530
Subject: [PATCH v2 14/17] arm64: dts: qcom: hawi-mtp: Enable GPU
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
Message-Id: <20261215-hawi-gpu-v2-14-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=743;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=tzh3D1027NZkp4yeoEafsHS+TOZ8hHGfKIK0HPuXWSg=;
 b=bNqK/NBjRRtY3EayWWOrINTPg0Y2UNKMq7H3hrqyI2auCXj2b2R4yEE7cSm7q815RdfuMFpFj
 fHMCsHV/NI4B1Qt52qlwDhsrKON1F2GHuIeGpai2MgwWxNFocw7UQO1
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2141f0 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=fF9zt-HNKniO5dK11HgA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX4h2sdtHHv0vN
 RFuGVEZ1j8Mw9LOPyOse7Zq5JmBftqE3zfQTDXP0tPP+3GWGvMjN+IK+vSiSb9NshjrJ4SLiObF
 sb76SdgiW2lunyzc7UTwjN0R3z5+igynD0ric4Dl5K345lxNmPzI6is0GPesXLaWGy5llYPDZ66
 dNPagfpmoiRRToRkD2Mor2CFe+SoBGUZOkaARjnAM7wpSMZlwD/pYN7ocFomMPIP0MWIGDs4Psr
 agcqqqGG0Or3ePonhpXA2LvQqulfFov8sy2CrESLICjv/gy3LBB/Vi2hzhmIA1oFdj5vDjflGQX
 1eRtIMYS+uz8YBjfVNHgZAja2Ruu+tI7OFwbbW45YE8g9uCC8W0GPRiXuWfuplrQlDYvRiXKSe4
 1vpeQqQNO8Y2EqRtv5z/EXiDAd6DDQwadvqcw4/FOdsUgrq383IzbhezIltLq2jdVUDNR2vdnAN
 IRwisAI0JjYj3Gl7vlg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX1E+bRXLQk6/w
 372Q75WdWxTaxXe7qKzlZAbHPG0Mf/nw871OkXgKIyoN2r/VJFsM0Act2aeG2wgbzZR/HuImhua
 SDlUVesJIPDXigInZoyB8dRBOkFdmqg=
X-Proofpoint-ORIG-GUID: JULnziPmPbXVuMdYJyXMc9Pru0a8Ts5a
X-Proofpoint-GUID: JULnziPmPbXVuMdYJyXMc9Pru0a8Ts5a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

Add the secure firmware name property and enable GPU support on
Hawi MTP device.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi-mtp.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
index c38e5fab7a2c..26559b1f03e1 100644
--- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
@@ -780,6 +780,14 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&gpu {
+	status = "okay";
+};
+
+&gpu_zap_shader {
+	firmware-name = "qcom/hawi/gen81100_zap.mbn";
+};
+
 &pcie0 {
 	status = "okay";
 };

-- 
2.55.0

