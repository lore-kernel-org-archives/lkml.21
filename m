Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477221;
	b=vFRZtEPAfedWoKqAgcoFX1D7TJoPVKNZbiLNWl/RP+/0hTvU70thjnRYYHc6FHuPeC8V
	 gsHzXfs8RHTfNHRBCWrrq39V1Xz2MwFXBOpOMLkTZIhy3DjICHhyzU26CXMPen4uT2gFu
	 bmA4yQ++CHMX+Y0kfG7aJFb+LKODDsSu6ZWe5VDjqebuT0M6FT8EJLSeRcnOJMnWaFAK7
	 N4/mNzBkzZbBNcFNX25vj4g36K/l0zK59jj+vxtw80+8hor1JndmRRrc20BYSJP08gLzE
	 rploRRA4tlmUocEfHcjwUvsoQT64T8udqdvPNpKOdvcRWdGglULv+QMXrMcPNlICtxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477221;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HwwMkNxnB4VfO11dTWjYoB2teRDCHDArNLJFHFurI04=;
	b=e1hEK5+Dh268Zj72ui0W4Zvw/KfAtWUyle5feL1Z1cvQ0zLKF7kYN2PQyS2X6dsvQ9Gy
	 NZyZNfkyl3ps1Y+q4nIoeh+F+KvqTC04LNcK5M7uslRungl3waBkiKOoFYmbQWZ/Djhnd
	 0r2ccY3ZM+2UbNcqI9NtmU47fzYWA/4w72lZ1BenbjplLVvQGSenB9pSIPoGzHheRpoqu
	 tOkbDvNycJclQx6hi23x50/pua9jNnCLqnywR6l/i0CvZT6MChyRl8IDNriG71Yb6Nmvm
	 Mr7s4Fh/G3O/4WUDAm/893w2je6qBNypqZp2Ua0Z2wCz3VkmAWgD/YxRFi9SOHuVXvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PzxsKvIi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Wmdj6/6r";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD1D606A322
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD1D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PzxsKvIi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wmdj6/6r
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNu1NK3670739
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:13:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HwwMkNxnB4VfO11dTWjYoB2teRDCHDArNLJFHFurI04=; b=PzxsKvIizvxfaKhp
	k4Sr1+otzLdMqHbfpYQ6nNc4jBtXRdxCBOxxSMNygW21zFMmt56OlBru/5x2cCko
	DcR9EL8B+jLX0y86LV4pQ2E9MqPNw9n1P5dR1YLZ7EX4/G/29zaDVe09TBuvPyFW
	X05trhTZA38wO0i2hGo0Hcx4qTwjubqPlSQsthvguZcs+6TbJ+y9kD/JfrVV58n4
	yWmTX1OOMPe+KS7iA4XoOv5s6o1YM4mZTciTOufoY5h1tUo3OO/trCUxvcOK33cc
	h/2ERNBPoSZoBN33uBOaC3PWSJHEb+WmGDiNKDckLJYj4tM+b5sTurmXgV+2Mjg6
	uXNwZw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn1jva-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:13:39 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so89940785a.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797477218; x=1798082018; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HwwMkNxnB4VfO11dTWjYoB2teRDCHDArNLJFHFurI04=;
        b=Wmdj6/6rCE6kIKX5xMTVc9Te/Ho36YAXGG6eaY+wVlHOyr5wOhJAnhxwvBoAQomrIl
         SChuPY7jFWWcj2tuiZxPxaWNbXmJwFOaKXSQG5JfHGYY4bsetJR5+VRquK9c9lY57CJV
         bW/GcqSyJ4pQiriSz6oMiYhd2VgsFn3vdScX7e8UstK40UNC7m8DzseW5/cFCJZ3gFcv
         Yhsnl/wFDKGzYxRy5/DCeJQD9UNP2oZhOkAcFFwuybCKFRgGtS4ktxOooj1aCgfUDRrS
         XTfYH5K+x6XP38lxXMN8giyGLQDzUKvL5ZOe32FQ/7aRJFDpyjgPJU4DvFvXXM/HIqH+
         kJDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477218; x=1798082018;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HwwMkNxnB4VfO11dTWjYoB2teRDCHDArNLJFHFurI04=;
        b=tHGDFs3CfXAK49yujmn8LpQfJdhCt2wngcSStd7ac6TTHV/hGs7qp/WryWmUsfmjlM
         H1n8znA/NfvGMzH0aXHKrG0Qe3/Mw94sZs9nEM4tT19L8sedpsn7vVAMUlnwMFNpUX8t
         d55wRoWbweJNJ32KuGvAaa/6JQSBQQcrJo/pLQPocbybLYpJnNXYeui+ATBCa0rrsI0T
         Inl1+OqV5ljQyzIZztQaAwIXafnaF0u0cdsJN5qtYzeT0RkU5I9U/QuIDoX4XGfjjSHB
         g8L4+1YIoeU+Ha72qrdQ3pWthiPBcqgzhuumpk6xcQBadkZMrQzBVCViJQnkxCp20VsG
         8TPg==
X-Forwarded-Encrypted: i=1; AL+hErHaLaB2qq7IACzJxLck12ETL2gsI26C1i8Y7EfUqn068ceQ3raeZtga2SbKB/DWcf4tx6hZeh5HGA8910E=@vger.kernel.org
X-Gm-Message-State: AB4q+uExkMtbw7xCLXf0tAGYMhMST6eTB+f8dzoGXUhMsgSSG3mtaLnA
	Ewp6xpcS+JPJl4m68NdCzgQ6gpYKixiiEzlXtQAkDeFQD5E7SaykVY5hVMCpsL/qiNNYqiiXdrH
	z6O0HuGe+CsxFElWcAmFEVSxQPc5VDFDTnIji9vZ8hbfRFPrmeBICvF9JZM53x06KEt0=
X-Gm-Gg: AZFdTZdeVNUzoXpbqsuk+rLLQBSwGGALDBE2qc3Pn0/eSTnIp59iHb+UpryxydyiGCQ
	g11YOrVabUnHgmSN4wwQqaBd131yg9eSni263V7fhXP7A/xQtFDgv0XBjNL0ffEPEm506jJGowe
	tg4BoXOq0mvi9Ct7zUw2ZkheK/CFqATakPY8pcx9NWIErzOR4sma80CHbeKrKLfMUPBXaFh/4eL
	MVbxEfBxTmZxw+XirZ1wKehkrbZAo5wtTcXqLPOs7FhRcwcdVHnwj/b08bMgzBv9A56tGzu6dP3
	zmWDjFWunJyx2l2+TbhaahLe/3FfQubm7DhXDcpcJrNiTuCzQNcG0VnuNK7S5V0lzkmU9hZLsfg
	XKiICR1lqO8qJEHh+oScseOXO0nbnq3K3X5hdpNZ40py2UURBpVp73bms18ARGOS75vo4OLepJC
	rh14GdFwsoihRfjnLNqRhWmuZcEm9H+9jMFZHwPwPFyxkdEGB4jHltGjFk1nW2t6OLtHJG7Am3
X-Received: by 2002:a05:620a:a402:10b0:94a:d268:9d76 with SMTP id af79cd13be357-94f13943801mr46983685a.68.1797477218389;
        Wed, 16 Dec 2026 19:13:38 -0800 (PST)
X-Received: by 2002:a05:620a:a402:10b0:94a:d268:9d76 with SMTP id af79cd13be357-94f13943801mr46981285a.68.1797477217932;
        Wed, 16 Dec 2026 19:13:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddbddfasm9815621fa.10.2026.12.16.19.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:13:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 05:13:26 +0200
Subject: [PATCH v2 1/6] dt-bindings: interconnect: add Qualcomm MSM8998 NoC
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
Message-Id: <20261217-msm8998-icc-v2-1-b1179274bd6c@oss.qualcomm.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9702;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=fvY31FysnXXqorZeOkeaAFA5Xyiu+YuF6UO/0xA+MqM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI1NWsOFSpVl3fQbSReZ1yp5MTIdv3ucbuvqT8
 M4bQyZvQI6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayNTVgAKCRCLPIo+Aiko
 1WghCACI10vKN3zKqAQIjFDGkv3rKBe9DOPAeVrwbbTOsJ/q/kfWnl1nBpPeZRaCHqvut4/0XAV
 NpzPNZRMHF5DvGR2wLOmz0+17kjiKQ0ehppYPC56TIjx8yPVf6SgAGMAxW5akBLXfxo2KVTp9wI
 Xqegrfar7njtNF9dfc2oR24q/ui8/HTz/ZR4UOhyPxaDg3u8mQI1xyznd/saQuHUU4as4nLVkPQ
 b9Xyrim1KNuuMxluc8azGmehH5GvBkLnSMULkrqriDMflQZ2yTp4G4VWP3bONJPDnXSVYBTmfjL
 uyYK1lJDuHkGEuCVfeVH5TMTbk7End0hh/ilUL42W9/RUBjE
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: zdrVb3J_IaLFGcbOuomm_u94E4VaoAx6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX2TmNZvk55Tjk
 EpnJIjRHN5Kp/4P9k8IYCWvXj7a8hyzxOkKNs57CmD+gUH3H/K2f4C6inl1Mdn7juHCbz5N6LJS
 7CZTELDVLD9Vjg/ZFTTcqloa6T61a6PaupVWNgEEHIPQfNrWi9V7QiYOavWNonZZrvCB1z5V3ow
 PvMbhvRg8y4SyrTdSWH5gjaOML58LP+16PP8/p6skkZ1gHrMboEH9XD/2wTYbd68Stmra6lARhI
 LFOOko4gZegHLyc4dVM28X+Kd0uQkGfzHq3hTcoIqVethbhz5GglOoy5fqSMNauW6/VULacOiMK
 1on9Gkl6mqf0NX+1XnmhSzcfL7R/oZFxTrX0saJ868o2sGaNBQVSN7vVEDORzhfnTYyFl1F/KkV
 V422KEZGUxsTzSyaUkqpJzVluah57kRFzHOorh3mScN2BKdel60+gxRJ+SygJ/BEnTo0XeUPZiR
 F8CHOB7+XbELdb4oTqg==
X-Proofpoint-GUID: zdrVb3J_IaLFGcbOuomm_u94E4VaoAx6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX9I1QDf5FiNPM
 sLXb365yHfbBLQ2SZhj112yiRUUX8OH+zz+6fy8PFoa5L3oS3DvoS9dpwNEVS3g+PzG0HTpifp4
 c51jB2JmxXcSMgTOfdaVGqTIFrWIeuE=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b235363 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=gEfo2CItAAAA:8
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=tVI0ZWmoAAAA:8
 a=VwQbUJbxAAAA:8 a=VEq_dQRechr_YiBZk3UA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=sptkURWiP4Gy88Gu7hUp:22 a=cvBusfyB2V15izCimMoJ:22
 a=-BPWgnxRz2uhmvdm1NTO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170012

The MSM8998 interconnect provider driver has no device tree schema, so
the provider nodes it binds to can neither be described nor validated.

Document the eight MSM8998 NoC devices.  Unlike the older RPM
interconnect bindings, the bus clocks of these providers are RPM
resources handled by the driver itself, so only the interface clocks
appear in the device tree.  The MMSS AHB NoC has no register range of
its own - it shares the register space of the MMSS NoC - and is
therefore described as a child of the latter.

Co-developed-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/interconnect/qcom,msm8998.yaml        | 197 +++++++++++++++++++++
 include/dt-bindings/interconnect/qcom,msm8998.h    | 133 ++++++++++++++
 2 files changed, 330 insertions(+)

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,msm8998.yaml b/Documentation/devicetree/bindings/interconnect/qcom,msm8998.yaml
new file mode 100644
index 000000000000..10b6afbe1edf
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,msm8998.yaml
@@ -0,0 +1,197 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,msm8998.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm MSM8998 Network-On-Chip interconnect
+
+maintainers:
+  - AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
+  - Konrad Dybcio <konradybcio@kernel.org>
+
+description: |
+  The Qualcomm MSM8998 interconnect providers support adjusting the
+  bandwidth requirements between the various NoC fabrics.
+
+properties:
+  compatible:
+    enum:
+      - qcom,msm8998-a1noc
+      - qcom,msm8998-a2noc
+      - qcom,msm8998-bimc
+      - qcom,msm8998-cnoc
+      - qcom,msm8998-gnoc
+      - qcom,msm8998-mnoc
+      - qcom,msm8998-mnoc-ahb
+      - qcom,msm8998-snoc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    minItems: 1
+    maxItems: 4
+
+  clock-names:
+    minItems: 1
+    maxItems: 4
+
+  interconnect:
+    $ref: '#'
+    description:
+      The MMSS AHB NoC shares its register space with the MMSS NoC, so it is
+      described as a child of the latter.
+
+required:
+  - compatible
+
+allOf:
+  - $ref: qcom,rpm-common.yaml#
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8998-a1noc
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: Aggregate1 NoC UFS AXI Clock
+            - description: UFS AXI Clock
+            - description: Aggregate1 NoC USB3 AXI Clock
+            - description: BLSP2 AHB Clock
+
+        clock-names:
+          items:
+            - const: aggre1_ufs_axi
+            - const: ufs_axi
+            - const: usb_axi
+            - const: blsp2_ahb
+
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8998-a2noc
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: SDCC2 AHB Clock
+            - description: SDCC4 AHB Clock
+            - description: BLSP1 AHB Clock
+            - description: IPA Clock
+
+        clock-names:
+          items:
+            - const: sdcc2_ahb
+            - const: sdcc4_ahb
+            - const: blsp1_ahb
+            - const: ipa
+
+  - if:
+      properties:
+        compatible:
+          enum:
+            - qcom,msm8998-cnoc
+            - qcom,msm8998-snoc
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: CPU-NoC High-performance Bus Clock
+
+        clock-names:
+          const: iface
+
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8998-mnoc
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: CPU-NoC High-performance Bus Clock
+            - description: MMSS NoC AXI Clock
+
+        clock-names:
+          items:
+            - const: iface
+            - const: mnoc_bus
+
+    else:
+      properties:
+        interconnect: false
+
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8998-mnoc-ahb
+
+    then:
+      properties:
+        reg: false
+
+        clocks:
+          items:
+            - description: MMSS AHB Clock
+
+        clock-names:
+          const: bus
+
+      required:
+        - clocks
+        - clock-names
+
+    else:
+      required:
+        - reg
+
+  - if:
+      properties:
+        compatible:
+          enum:
+            - qcom,msm8998-bimc
+            - qcom,msm8998-gnoc
+
+    then:
+      properties:
+        clocks: false
+        clock-names: false
+
+    else:
+      required:
+        - clocks
+        - clock-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-msm8998.h>
+    #include <dt-bindings/clock/qcom,mmcc-msm8998.h>
+
+    interconnect@1008300 {
+        compatible = "qcom,msm8998-bimc";
+        reg = <0x01008300 0x77d00>;
+        #interconnect-cells = <2>;
+    };
+
+    interconnect@1740000 {
+        compatible = "qcom,msm8998-mnoc";
+        reg = <0x01740000 0x10000>;
+        clocks = <&mmcc MNOC_AHB_CLK>, <&mmcc MNOC_MAXI_CLK>;
+        clock-names = "iface", "mnoc_bus";
+        #interconnect-cells = <2>;
+
+        interconnect {
+            compatible = "qcom,msm8998-mnoc-ahb";
+            clocks = <&mmcc AHB_CLK_SRC>;
+            clock-names = "bus";
+            #interconnect-cells = <2>;
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,msm8998.h b/include/dt-bindings/interconnect/qcom,msm8998.h
new file mode 100644
index 000000000000..3eb571e65554
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,msm8998.h
@@ -0,0 +1,133 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/*
+ * Copyright (c) 2020, Konrad Dybcio <konrad.dybcio@somainline.org>
+ * Copyright (c) 2022, Linaro Limited
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_MSM8998_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_MSM8998_H
+
+/* A1NOC */
+#define MASTER_PCIE_0			0
+#define MASTER_USB3			1
+#define MASTER_UFS			2
+#define MASTER_BLSP_2			3
+#define SLAVE_A1NOC_SNOC		4
+
+/* A2NOC */
+#define MASTER_IPA			0
+#define MASTER_CNOC_A2NOC		1
+#define MASTER_SDCC_2			2
+#define MASTER_SDCC_4			3
+#define MASTER_TSIF			4
+#define MASTER_BLSP_1			5
+#define MASTER_CRVIRT_A2NOC		6
+#define MASTER_CRYPTO_C0		7
+#define SLAVE_A2NOC_SNOC		8
+#define SLAVE_CRVIRT_A2NOC		9
+
+/* BIMC */
+#define MASTER_GNOC_BIMC		0
+#define MASTER_OXILI			1
+#define MASTER_MNOC_BIMC		2
+#define MASTER_SNOC_BIMC		3
+#define SLAVE_EBI			4
+#define SLAVE_HMSS_L3			5
+#define SLAVE_BIMC_SNOC_0		6
+#define SLAVE_BIMC_SNOC_1		7
+
+/* CNOC */
+#define MASTER_SNOC_CNOC		0
+#define MASTER_QDSS_DAP			1
+#define SLAVE_CNOC_A2NOC		2
+#define SLAVE_SSC_CFG			3
+#define SLAVE_MPM			4
+#define SLAVE_PMIC_ARB			5
+#define SLAVE_TLMM_NORTH		6
+#define SLAVE_PIMEM_CFG			7
+#define SLAVE_IMEM_CFG			8
+#define SLAVE_MESSAGE_RAM		9
+#define SLAVE_SKL			10
+#define SLAVE_BIMC_CFG			11
+#define SLAVE_PRNG			12
+#define SLAVE_A2NOC_CFG			13
+#define SLAVE_IPA			14
+#define SLAVE_TCSR			15
+#define SLAVE_SNOC_CFG			16
+#define SLAVE_CLK_CTL			17
+#define SLAVE_GLM			18
+#define SLAVE_SPDM			19
+#define SLAVE_GPUSS_CFG			20
+#define SLAVE_CNOC_MNOC_CFG		21
+#define SLAVE_QM_CFG			22
+#define SLAVE_MSS_CFG			23
+#define SLAVE_UFS_CFG			24
+#define SLAVE_TLMM_WEST			25
+#define SLAVE_A1NOC_CFG			26
+#define SLAVE_AHB2PHY			27
+#define SLAVE_BLSP_2			28
+#define SLAVE_PDM			29
+#define SLAVE_USB3_0			30
+#define SLAVE_A1NOC_SMMU_CFG		31
+#define SLAVE_BLSP_1			32
+#define SLAVE_SDCC_2			33
+#define SLAVE_SDCC_4			34
+#define SLAVE_TSIF			35
+#define SLAVE_QDSS_CFG			36
+#define SLAVE_TLMM_EAST			37
+#define SLAVE_CNOC_MNOC_MMSS_CFG	38
+#define SLAVE_SRVC_CNOC			39
+
+/* GNOC */
+#define MASTER_APSS_PROC		0
+#define SLAVE_GNOC_BIMC			1
+
+/* MNOC */
+#define MASTER_CNOC_MNOC_CFG		0
+#define MASTER_CPP			1
+#define MASTER_JPEG			2
+#define MASTER_MDP_P0			3
+#define MASTER_MDP_P1			4
+#define MASTER_ROTATOR			5
+#define MASTER_VENUS			6
+#define MASTER_VFE			7
+#define MASTER_VENUS_VMEM		8
+#define SLAVE_MNOC_BIMC			9
+#define SLAVE_VMEM			10
+#define SLAVE_SRVC_MNOC			11
+
+/* MNOC_AHB */
+#define MASTER_CNOC_MNOC_MMSS_CFG	0
+#define SLAVE_CAMERA_CFG		1
+#define SLAVE_CAMERA_THROTTLE_CFG	2
+#define SLAVE_MISC_CFG			3
+#define SLAVE_VENUS_THROTTLE_CFG	4
+#define SLAVE_VENUS_CFG			5
+#define SLAVE_VMEM_CFG			6
+#define SLAVE_MMSS_CLK_XPU_CFG		7
+#define SLAVE_MMSS_CLK_CFG		8
+#define SLAVE_DISPLAY_CFG		9
+#define SLAVE_DISPLAY_THROTTLE_CFG	10
+#define SLAVE_SMMU_CFG			11
+
+/* SNOC */
+#define MASTER_HMSS			0
+#define MASTER_QDSS_BAM			1
+#define MASTER_SNOC_CFG			2
+#define MASTER_BIMC_SNOC_0		3
+#define MASTER_BIMC_SNOC_1		4
+#define MASTER_A1NOC_SNOC		5
+#define MASTER_A2NOC_SNOC		6
+#define MASTER_QDSS_ETR			7
+#define SLAVE_HMSS			8
+#define SLAVE_LPASS			9
+#define SLAVE_WLAN			10
+#define SLAVE_SNOC_BIMC			11
+#define SLAVE_SNOC_CNOC			12
+#define SLAVE_IMEM			13
+#define SLAVE_PIMEM			14
+#define SLAVE_QDSS_STM			15
+#define SLAVE_PCIE_0			16
+#define SLAVE_SRVC_SNOC			17
+
+#endif

-- 
2.47.3

