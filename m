Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548110;
	b=H16cB8XECCgIHUcuxknRZ92afYpAohhc7gxf/rmR8a1lM3Gm+9qrWtGRYDF7uNtn57h/
	 FOL5RgjxNacLOgd025xHVwkDfNQjONln4n7Whwthyuqy7wznS03zfjKBnfn4Y2AqsfkkD
	 n3x5MWkqjKJEhrIT0Al7Ndylp+8140XKrsjis4l9hAGsPg24pwSGr3Ds2xtRMujogGLHC
	 PG9nzz3+IdJ4b377iLuxYfS0roxqQRjIR6SyR7DvUu3rCXaGLnZnZLvEzCWYdtCOY1F2t
	 xl6fNqzfaWTr7kstA4ZBpwrRxTqbfGOiH6kHAPYJL8wHPC+cBBAt4p68xwbYJ7LzO9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548110;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=;
	b=nuDDCNBDWpbT/hfVWymXzLtyHDGI8SHoiagTzZmPGYyq2eBRtOwCHUwR+S5tBYtpnZyb
	 NAqztlWhsWkGG/iuyQC8FGwIOsvcAvVdcHhB3czHr6r40VTCx9b1NI9wH+MEJCjC2fpuK
	 99yJ6vGZYTa+jj5zxRuyqaX9gFtNWrytRX00icAA1s2J1ofvU544kUAQ7cxu7Focf9lt0
	 f9wmQmuagIK82927Clf7InhDh+GcLfvMUzc5TfSdAn6t51Ni04PSDXdY9hpTqnJRQ/w7s
	 /s1q+1RtDspRA1RcQrgJL6feDa4bt8eCXy2gZBLSR/VozR2DYUBC1zZh+oYKz90YpwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RgdlFs7G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HkIp8yY0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EA6606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69EA6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RgdlFs7G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HkIp8yY0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkhA01550111
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:41:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=; b=RgdlFs7Goa6QeWqt
	LREDqwMz+U/hRb7NxAICtH2SzJ9hUDcznTQ4tUy84w5QjjuRUQFX4gSQ54GodGaS
	0zXi9lUVPYudMeDhP2x9lv7HhDEU9N0KKzONf46EuuhCaiWyh0yD3M89YHPvFT2E
	L/alZtIu0pq4Yqoep88tKnS2Yqb2oucHNLHYWP9OZPbcFoZVfryAZGFkiubSbQFS
	8S8cyVsToW4j4anPJKFkFfQV9AIDv6ODJ82vOP6lK3RZJ9fUGFMj9Trc7ON4+So3
	JLF4d51Pzgbw9nG7sviS8rNhoQVq3c1RDbQn8lJbJzmG1Q/fACnKzRVwGHu72btR
	wooYGw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwsttk4b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:41:49 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so4803875a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548108; x=1799152908; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=;
        b=HkIp8yY0wDFCk3lV66nN6h8mq6fQIUCyRz2Pu7Pgq4OaHNNieDwenYQKoX55IhIkZZ
         oYcaPvFqZkpjS0cFItnLNWk4tUmJsMKhIvYvFOtHPTEXzdWqRo4pe/mtHHq8M9qPSM8z
         HSVGzltzw2miaB4XcIHKY7Qg4ZzG2k277ytJ8jXrNQXpwUVky06w3J265yhyUQuMcXXZ
         d5cO6c/ND4vK/Fj6SI3DlFGKEHxlT8QGhitbHdmdLvt2qenUZgnpAUsHVrni/BaONbJV
         UIvK2EK1cJqer2WLYrC14tGw1DRFngsBUTwSnA1Qnna1RVdfQeJKiN69uSYug9NljtcO
         IFhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548108; x=1799152908;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=;
        b=oohWh1vQuHrl6wsZ5bptHF5dpP2f4y7IDhzQ5minUZ9qf9c4uilJBahWsgskye3/ru
         FXiLpgRV6PaOIkz1e80ru64/2zS0LxA5sAi7Fucqf8+eU0uH/fnO0Jtf+GoRN6NXRD4O
         8ka/BHDZOcMUYhWU2H+je0Tm88VMKD1wnDXnvXN44w1ReG9+DmGpY/6QgWHDcUkcQDGq
         pXh0TIgl53RDeDEcOm7A9z+rVSqz3JvVGGhZsUaZ0TvGNmisQw9++8TDtI2wxRXYr++2
         RXVnY2Bcfgy6fdUPc7HuPR5tBd4bnbGqyZ+Sdlu4TOpAtW8CLb9Q62p3Tnlk533pAWyJ
         0C6Q==
X-Forwarded-Encrypted: i=1; AL+hErHhbXoizn2693bCIB4JvYqBTAKeSFXCNKoF8/V8Zx6QDnb6Urv4bloS2tG92SdWjTCRkoY9qUbU8j9NwE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1XKpoi1ydFTqwagSeFuMLMaSpnsCcrpvpn2Ru4IRcuGvBIvzO
	Ecq4MHVgK5p0V+YyHN5R6OZ4oqojGAeo2Vmt2eqJJ1VpqeS0X4RzhGRa9WFuTdgxw4q9wg74Y1l
	+oBu4yB797vvaK3ww+r9y6GwC5Ud5ETgdy+LQPSy3Re00Zq3PSFbmnNBmYcwbUfiEaVc=
X-Gm-Gg: AZFdTZfTzwHOn1fktvnxckVmZUhvx9nl/4RHxwdY8mNIBUS8sP5yaUvaytXfJHiSujO
	rnzdLb4WYflcZmGEXFX2FbFGKvY/8Aga9OQlLmwQ86U/LYcWaayPie2Y58Z5AhPbTNEt1LS0y2L
	U4f+u9kt/iq0rqqokkdO7ZFJ8XYvaSLySUAGEvD5KUAP++lGFNNyf/dGYxN79WDox8wGWJ1ZRJE
	gBOLnO26+110qXUh+XaurGCgS6Hrx9ix0h7JI6eOOoOKakUuUwyHbziRKhhPm7xrSmEPYyDE7d2
	YfTgqNLTBgGtcXe2oFmTmCvrz1lgreHczYJDJ3PLlXYMFuZcLQcSDgcUFDWCrq583Eo+lPvieCK
	RGff8Jk4doIZQe/uZcgwMZTB2va5L4yKva9QRHK1TxQ0s4uPvEjli7sDN4F1xigN1Y3yJ5AWzta
	eDXgCtQRcp6U8ZMA==
X-Received: by 2002:a17:90b:5745:b0:3bc:2539:514f with SMTP id 98e67ed59e1d1-3bc253957afmr11309753a91.49.1798548108282;
        Tue, 29 Dec 2026 04:41:48 -0800 (PST)
X-Received: by 2002:a17:90b:5745:b0:3bc:2539:514f with SMTP id 98e67ed59e1d1-3bc253957afmr11309731a91.49.1798548107721;
        Tue, 29 Dec 2026 04:41:47 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.41.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:41:47 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:26 +0530
Subject: [PATCH v10 2/8] regulator: pm8008: Add PM8010 support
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
Message-Id: <20261229-pm8010_i2c_support-v10-2-8aa52effc7c0@oss.qualcomm.com>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
In-Reply-To: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=8101;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=2tMtfvnoldG3MpXcya1mO1NaH/l5IB60r9kY9/b1RJg=;
 b=ZaHAZalkcj3EfURsfME6Dh0XYjAlUsXcQo7dNgI/RwdFv5yTS8vrU9qh7jkpIwTC/+5fK0bVJ
 cqUeLUHmsPUD0oKm3XKuPkY7lGtV7+MFSFoZMW655HrvVGM9MXhT1Pa
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfXwDxKB7cHbkMU
 o4uzIgzErigUy6AYZmDszoF0l4EwOyJDh12OzwqUSqjKuaTlQuCGqsM8sp6X7gFF+p8nINLGV7U
 2LSoMALoA0ofQ8zKqVoViN+/YgN8sRo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX4qLZTKPDhUvB
 6lGfzYvWRRr/WTC7VKXrSMvBuN5ykWinH1ejRIIX65hnWae7pF6HmWrZwi6eACDA0J+PekhYyen
 2j1sq1dZ86YLGtfV0Y1HjMgL5Q6Rvzn8RcgSx4c74bPnRvuDrxOT1BYEMumAHWoQDdG/DmTjtlS
 SHZmw8YAks4U6l2Z+BMn/MKqhpCReLd24qF34WVmZ0DHCCCWJLaUljlSbspfd6v70UawYBabOX6
 x36+j6PCj3RPCg14gA2nodTUjzCywZmKYeDn1HTKqUtJyswXr83qVoj8h6dKP4DvHOJttDUX1Wx
 BxQ5neehMdD4DJkqYAv4hcTfIplubF3ScPZ7E6HSXy0//Arq2ffa8Mmpx9JVnRNAAWQVvzcpYHC
 ueZc6qUG3BGo727V9VPIHmfBkYYDVd/7yIeboWvc5vZWKy1fvsSRuGMK2z/5ZJfReEDkEKnB0S5
 M72L0sNV1Q4OdCwwHOg==
X-Proofpoint-ORIG-GUID: rz3A9uACg88pxgEMvCVWS344IogmvdUP
X-Proofpoint-GUID: rz3A9uACg88pxgEMvCVWS344IogmvdUP
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33aa8d cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=CF1g25cjMhU89PGl3DsA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PM8010 is effectively the next generation of PM8008.

Like PM8008, PM8010 also has 7 LDOs under it which are used to power
camera sensors. The PM8010 LDO are of different types from the PM8008
ones and have different voltage dropout values. PM8010 LDOs do not have
a voltage step rate configuration register.

Add the necessary changes to support PM8010 LDOs.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Tested-by: Oleg Keri <okerixx@gmail.com> # Lenovo Yoga Slim 7x Gen 11 (Glymur)
Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 drivers/regulator/qcom-pm8008-regulator.c | 109 +++++++++++++++++++++++-------
 1 file changed, 85 insertions(+), 24 deletions(-)

diff --git a/drivers/regulator/qcom-pm8008-regulator.c b/drivers/regulator/qcom-pm8008-regulator.c
index c1ebe5a0b500..0ea4ac016dc2 100644
--- a/drivers/regulator/qcom-pm8008-regulator.c
+++ b/drivers/regulator/qcom-pm8008-regulator.c
@@ -39,24 +39,59 @@ struct pm8008_regulator_data {
 	unsigned int			base;
 	int				min_dropout_uV;
 	const struct linear_range	*voltage_range;
+	int				n_linear_ranges;
 };
 
-static const struct linear_range nldo_ranges[] = {
+struct pm8008_match_data {
+	const bool has_stepper_ctl_reg;
+	const struct pm8008_regulator_data *regulator_data;
+	const int num_regulators;
+};
+
+static const struct linear_range pm8008_nldo_ranges[] = {
 	REGULATOR_LINEAR_RANGE(528000, 0, 122, 8000),
 };
 
-static const struct linear_range pldo_ranges[] = {
+static const struct linear_range pm8008_pldo_ranges[] = {
 	REGULATOR_LINEAR_RANGE(1504000, 0, 237, 8000),
 };
 
+static const struct linear_range pm8010_nldo_ranges[] = {
+	REGULATOR_LINEAR_RANGE(528000, 0, 127, 8000),
+};
+
+static const struct linear_range pm8010_pldo_ranges[] = {
+	REGULATOR_LINEAR_RANGE(1504000, 0, 255, 8000),
+};
+
+static const struct linear_range pm8010_pldo_lv_ranges[] = {
+	REGULATOR_LINEAR_RANGE(1800000, 0,  2,  200000),
+	REGULATOR_LINEAR_RANGE(2608000, 3,  28, 16000),
+	REGULATOR_LINEAR_RANGE(3104000, 29, 30, 96000),
+	REGULATOR_LINEAR_RANGE(3312000, 31, 31, 0),
+};
+
+#define PM8008_REGULATOR(_name, _supply, _base, _dropout, _range)	\
+	{ _name, _supply, _base, _dropout, _range, ARRAY_SIZE(_range) }
+
 static const struct pm8008_regulator_data pm8008_reg_data[] = {
-	{ "ldo1", "vdd-l1-l2", 0x4000, 225000, nldo_ranges, },
-	{ "ldo2", "vdd-l1-l2", 0x4100, 225000, nldo_ranges, },
-	{ "ldo3", "vdd-l3-l4", 0x4200, 300000, pldo_ranges, },
-	{ "ldo4", "vdd-l3-l4", 0x4300, 300000, pldo_ranges, },
-	{ "ldo5", "vdd-l5",    0x4400, 200000, pldo_ranges, },
-	{ "ldo6", "vdd-l6",    0x4500, 200000, pldo_ranges, },
-	{ "ldo7", "vdd-l7",    0x4600, 200000, pldo_ranges, },
+	PM8008_REGULATOR("ldo1", "vdd-l1-l2", 0x4000, 225000, pm8008_nldo_ranges),
+	PM8008_REGULATOR("ldo2", "vdd-l1-l2", 0x4100, 225000, pm8008_nldo_ranges),
+	PM8008_REGULATOR("ldo3", "vdd-l3-l4", 0x4200, 300000, pm8008_pldo_ranges),
+	PM8008_REGULATOR("ldo4", "vdd-l3-l4", 0x4300, 300000, pm8008_pldo_ranges),
+	PM8008_REGULATOR("ldo5", "vdd-l5",    0x4400, 200000, pm8008_pldo_ranges),
+	PM8008_REGULATOR("ldo6", "vdd-l6",    0x4500, 200000, pm8008_pldo_ranges),
+	PM8008_REGULATOR("ldo7", "vdd-l7",    0x4600, 200000, pm8008_pldo_ranges),
+};
+
+static const struct pm8008_regulator_data pm8010_reg_data[] = {
+	PM8008_REGULATOR("ldo1", "vdd-l1-l2", 0x4000, 172000, pm8010_nldo_ranges),
+	PM8008_REGULATOR("ldo2", "vdd-l1-l2", 0x4100, 172000, pm8010_nldo_ranges),
+	PM8008_REGULATOR("ldo3", "vdd-l3-l4", 0x4200, 80000, pm8010_pldo_lv_ranges),
+	PM8008_REGULATOR("ldo4", "vdd-l3-l4", 0x4300, 80000, pm8010_pldo_lv_ranges),
+	PM8008_REGULATOR("ldo5", "vdd-l5",    0x4400, 296000, pm8010_pldo_ranges),
+	PM8008_REGULATOR("ldo6", "vdd-l6",    0x4500, 80000, pm8010_pldo_lv_ranges),
+	PM8008_REGULATOR("ldo7", "vdd-l7",    0x4600, 296000, pm8010_pldo_ranges),
 };
 
 static int pm8008_regulator_set_voltage_sel(struct regulator_dev *rdev, unsigned int sel)
@@ -100,7 +135,7 @@ static int pm8008_regulator_get_voltage_sel(struct regulator_dev *rdev)
 }
 
 static const struct regulator_ops pm8008_regulator_ops = {
-	.list_voltage		= regulator_list_voltage_linear,
+	.list_voltage		= regulator_list_voltage_linear_range,
 	.set_voltage_sel	= pm8008_regulator_set_voltage_sel,
 	.get_voltage_sel	= pm8008_regulator_get_voltage_sel,
 	.enable			= regulator_enable_regmap,
@@ -110,8 +145,10 @@ static const struct regulator_ops pm8008_regulator_ops = {
 
 static int pm8008_regulator_probe(struct platform_device *pdev)
 {
+	const struct pm8008_match_data *match_data;
 	const struct pm8008_regulator_data *data;
 	struct regulator_config config = {};
+	const struct platform_device_id *id;
 	struct device *dev = &pdev->dev;
 	struct pm8008_regulator *preg;
 	struct regulator_desc *desc;
@@ -120,12 +157,20 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
 	unsigned int val;
 	int ret, i;
 
+	id = platform_get_device_id(pdev);
+	if (!id)
+		return dev_err_probe(dev, -ENODEV, "Missing platform device id\n");
+
+	match_data = (const struct pm8008_match_data *)id->driver_data;
+	if (!match_data)
+		return dev_err_probe(dev, -ENODATA, "Missing driver match data\n");
+
 	regmap = dev_get_regmap(dev->parent, "secondary");
 	if (!regmap)
 		return -EINVAL;
 
-	for (i = 0; i < ARRAY_SIZE(pm8008_reg_data); i++) {
-		data = &pm8008_reg_data[i];
+	for (i = 0; i < match_data->num_regulators; i++) {
+		data = &match_data->regulator_data[i];
 
 		preg = devm_kzalloc_obj(dev, *preg);
 		if (!preg)
@@ -145,18 +190,21 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
 		desc->owner = THIS_MODULE;
 
 		desc->linear_ranges = data->voltage_range;
-		desc->n_linear_ranges = 1;
-		desc->uV_step = desc->linear_ranges[0].step;
-		desc->min_uV = desc->linear_ranges[0].min;
-		desc->n_voltages = linear_range_values_in_range(&desc->linear_ranges[0]);
-
-		ret = regmap_read(regmap, preg->base + LDO_STEPPER_CTL_REG, &val);
-		if (ret < 0) {
-			dev_err(dev, "failed to read step rate: %d\n", ret);
-			return ret;
+		desc->n_linear_ranges = data->n_linear_ranges;
+		desc->n_voltages = linear_range_values_in_range_array(desc->linear_ranges,
+								      desc->n_linear_ranges);
+
+		if (match_data->has_stepper_ctl_reg) {
+			ret = regmap_read(regmap, preg->base + LDO_STEPPER_CTL_REG, &val);
+			if (ret < 0) {
+				dev_err(dev, "failed to read step rate: %d\n", ret);
+				return ret;
+			}
+			val &= STEP_RATE_MASK;
+			desc->ramp_delay = DEFAULT_VOLTAGE_STEPPER_RATE >> val;
+		} else {
+			desc->ramp_delay = DEFAULT_VOLTAGE_STEPPER_RATE;
 		}
-		val &= STEP_RATE_MASK;
-		desc->ramp_delay = DEFAULT_VOLTAGE_STEPPER_RATE >> val;
 
 		desc->min_dropout_uV = data->min_dropout_uV;
 
@@ -179,8 +227,21 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct pm8008_match_data pm8008_data = {
+	.has_stepper_ctl_reg = true,
+	.regulator_data = pm8008_reg_data,
+	.num_regulators = ARRAY_SIZE(pm8008_reg_data),
+};
+
+static const struct pm8008_match_data pm8010_data = {
+	.has_stepper_ctl_reg = false,
+	.regulator_data = pm8010_reg_data,
+	.num_regulators = ARRAY_SIZE(pm8010_reg_data),
+};
+
 static const struct platform_device_id pm8008_regulator_id_table[] = {
-	{ .name = "pm8008-regulator" },
+	{ .name = "pm8008-regulator", .driver_data = (kernel_ulong_t)&pm8008_data },
+	{ .name = "pm8010-regulator", .driver_data = (kernel_ulong_t)&pm8010_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(platform, pm8008_regulator_id_table);

-- 
2.43.0

