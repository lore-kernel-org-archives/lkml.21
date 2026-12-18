Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594266;
	b=JTLhyd63XuSCqHFZWH6svMaVSGcTaM2BHW3uNRyd8rt+Lz9QzG1El1CvQtaiV0yTeBe3
	 /15qa8FXMCzMYEBjnO62eOpqLPwi8vxbTKFTqZszECu1WgxSUguItQymOFsyTS9XyKCCz
	 v3M+LZ6tp1nnxn4UoDiqM/e3p6aed9Ke/4p2oTRnZtEiZT7969mWLxlrCaUAWAdp1erCq
	 SoLPue16CZeKJSvicYE+eiW64XTjtELhUzg/dfm/v6hWK7/N5/XsPFC9NBKasjNJSXHiW
	 9VGU11ybLcER6Q0sMMGlmBmhAUPnYmUY0NXGncJQNc90McHd6/CM1ivYOt3yDCLVl8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594266;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=;
	b=K8/r4hgNidAliuMoRaUJLAqEeuXTIkSblmgouaHes155ZQQbbVLjGKvdzDKkCZ/uCVRN
	 wq6YF2gAkcL9Gid4Vr+MVDqGNvSzxJiUkuglUZr04JzqicfllF1ITaeeuHKaASFtdDPNb
	 CegXyQWjICCkywAZ+ze8URQag0rmiCvm6xP2hvDSYZrH6WFDWQa/LgVV8lMwKEPxrAYz0
	 AAy/6zhuHrZZo6U9CEWbv3tJL9TwkpTxze84N8LMt+8GXlMpDNTo8wZ/DJwGGK5hW2YpG
	 URwfRObBYm5I67i4WwDk89XUZF0DoQNNc2MDW7p65Sgdd62YTztprZk3s+AGvA3D5mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=leJmpGNK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iOUjAOGp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9196606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9196606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=leJmpGNK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iOUjAOGp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg7l51084690
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=; b=leJmpGNKZZg3yOHL
	nOtIC5qw3xENAzAbjjINUWUAip6bP14GLPG39Ie+iViszvmRk+naYlCnvqxAOqlh
	vFYpQykNJz6AHd4PTDecYxWvurKiKVTuZJWZbjjNTu11gf7pBWc3wmB5+SU6zHm6
	p8xf+FjR/hs5hw7m3joKJXrpXmXYZ/vA/1+y/mFKchld5PbRyu82cWH0Qw5nQkVJ
	baNf1pnEDnvwqddN2LHX2g/fId9ZN+XTAkXyUW4ZLPnWE7n15b1/7d+ulJfkvqYq
	kT2HGLCWFCpEtwvOd2t12PfCLdxYK5TkzQ2yjZ+aih4NyB2S/925WaBm3kbzFGr1
	2kKM2A==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbgad-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:24 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso1385786b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594264; x=1798199064; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=;
        b=iOUjAOGpkDpkYnEQYFgKCq7pyTlteevBSwDozV/vnXDnK0gHxLEFgFzA9u/Y+sCv4I
         K4CSg/KmsN91RcXEjUHqZTwt/5YYrXr5MS3he6a/mf2NMJd5Nm+LCM2ql8xS3U+F7Mln
         iKIWnDAixBRT2OwoTNi4hD+uP0eH2w3+IuVTtQxZFNxnUxCb6M8bYxyG50aHc/gW/QJK
         sgIK6YBkgsBlmKP4VDcTwHUaj2H0KYBzj6Tiy3ukLPeMH6+U+iwKkF6FVNBaxQCwg5k9
         wNvJDJTA9IhFXlRpB7OIKd7TicDVUW/t3Gc9+8j/bhzW2r4BcjDsf7DYYqNQeQsjgyEX
         1Kmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594264; x=1798199064;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=;
        b=YM9r/FvaLyGDcwmBA4r9IVBGmZIU7AARCNUXgCyiIKmGwVe+yOarDZOLyjyA+zjge3
         2vr1HFAlAebahurcRVRMf8eg6jCvLnhWjvUQUiqvVb7qmv+T63jpYvGQRrt9XaMW06JZ
         n1JaoLjCIUfELNxLbIh21xXEQACOhOs17ihVqsG3gp63W3fnXINhtjsyT/ydwJuGcGz8
         zsDnuQehRLRZXIB8g3CafNgFNASjg7nylK8MMSFG8ETQxZjhvp3JI5rsOO5y9eRiyBkk
         mMBw6/OwjlG2U5qZqnEKEGbfBiCGQLQcrACNmpAOyMkev0hcI7trR8ivM2AU2vD5ZHfA
         XGeQ==
X-Forwarded-Encrypted: i=1; AL+hErElFuVMpwt7ii+d4TiSndt1lDu6Zc0JwcnOCUdffTbKIw3fm6haOcNQfWazBTVuUUdhTgRkmKfzX62n3aE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzZ06aqiJxYMjLsE0Zv8IAG9WnoYYOf1hzTp8OsFxCipZENNYM
	rbqZKJDyZ+HRfTSGcvTAv0vR+w4iP8F1adh7TCilkA01nHdZCsSrQzeu79SFc+EHcqlwzLkrwys
	7PTrtixlr8QGxSvRJKzJZtkh2AbIQckYISQcn59o9DtxZ6gNaxhGHWrxBjDlygn7R7WU=
X-Gm-Gg: AZFdTZczRiwGapWiijUidqkmAUaNoTtrjHnGcu4SDWw8ZbQUlQ203dLI5JkRToxTYOs
	SwV/F6DXJcvm8p3O7UyKDnqJooOAkzm5j1uhLemM/HNqr1e2xrrC1Agu+w8cR9yQs+FixxiayLS
	IR2aWC4GH3YZ/JBGBhHPZCELq21XcBGX2jYzN+ilqpXMTw3UOw8T0oe6KyJYgbg0MBu9BIZMoOC
	PbxfXkOz5xfdLVPt0Y6q5h8joe5wycFmH6g5NULO0wUffFykwOYbd0xSiYr7LM4SsXZ4tBIl9B5
	pMOEMwZbaB9QrPxvlksdGa86u4QU5Q/OW9yyU1Mwhy9kISshfRDl4vYi+9e6t/Jt3u+49f8LjDU
	KQW/TyWCdumHNsFpuVB2lvlZE5nIOZPcOGPGf3RWwl+PXUmLXRp0jvJr/+7q/oOeUSy7GGq8iM1
	6kLwsmPUQoZza7gw==
X-Received: by 2002:a17:90b:2709:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b9702eacefmr3755609a91.58.1797594263478;
        Fri, 18 Dec 2026 03:44:23 -0800 (PST)
X-Received: by 2002:a17:90b:2709:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b9702eacefmr3755587a91.58.1797594262850;
        Fri, 18 Dec 2026 03:44:22 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:22 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:01 +0530
Subject: [PATCH v9 2/7] regulator: pm8008: Add PM8010 support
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
Message-Id: <20261218-pm8010_i2c_support-v9-2-d2559081e265@oss.qualcomm.com>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
In-Reply-To: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=8101;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=2tMtfvnoldG3MpXcya1mO1NaH/l5IB60r9kY9/b1RJg=;
 b=sQxj0i9SGR1kvkDoux2SuZ9eH3a2hilh1GlBrn4bMoKVuvcKGjQaw7p7hzXVxmdQiyphJi+ZS
 JCKzl8TC8mSB30efkrQ49dBMV3ijDrRahFQrSCpYzfkGZGLNks74MWy
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX6CRrTaprjy52
 WSZf5qaN34QVY/VKXAKrU47ZzEoDNaw5cb2tcV0xzs4BhuBZn4HTjfW3uK7vAKfXFiPv3NQ7Rog
 59X6kwxqUrMFOBEk3tuRiy/c9xVS7sWrnBj8GucAsOOgmH7cZvOYxvV1LN2hB8B3ii1y9dz42nH
 0b6jTM2sU71h5awuAH0G0qsRXydSty/tBbtX3O79WKwfq0r3O0uQ3q1+1262GgEAT2250/Itr1y
 tBS1fzSrWKbUrg9Omo9SbXG6HLnZoBe2TenxOTeYGLt8rYwtolHwL128fXTPZ/XGsU9ACYPtAZt
 xhwFmJEo2zgg0b1RgKFixW0CN7U+/p0Vq+k8WaZGC8EZLIhaMpT5+72WagTzfHyXM/ioB0P6p6S
 P3d11Lq/aw38S2nQduehj8xexjeXH5RNeuDP3CM1dX3iqTlIgNpFWZP5H87lFsqJb75qPVs82AQ
 RPGKC4XkLhvqPqtNq9w==
X-Proofpoint-ORIG-GUID: LJmW1Hr-Wofc4tkIcysJY8g9t9_SWLkf
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b251c98 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=CF1g25cjMhU89PGl3DsA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX50ny+L/H7k1t
 2fF6Xscb2ony5Pv0Gfuc6Id0rq+Z/RneImib1NxEvGZXl958SE7OUiHXYlKBn7NITVQkwecIyOv
 Vcm6ymG5cKkVi1utsHryYmgSZAPm7e4=
X-Proofpoint-GUID: LJmW1Hr-Wofc4tkIcysJY8g9t9_SWLkf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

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

