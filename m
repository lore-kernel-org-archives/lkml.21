Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709906;
	b=b+vlgJdjGHL02fChD57uLrRz6g0hAnP6r2UPhqJgUH/Z+w/Jt//venBNO32efkLNMafT
	 U/Yv82S4UfE8YYjutPaE3uZKTgbXoht0wywlXD6Wv/kL8aFSHEHkGj9QBKF7RhXgPaGNe
	 pnUMfUMl2i4z0yIyC7XuDwfUnT5ym7kfsB0/MH8D0itVQZAlHhA/NzCsFn2k9xnooMu38
	 naQgK5y43Z+XQzneQ3miTPEwo86gdKLZZGpGF3D2kTZUBQxXi0yaTr6+nJ0NMlcvy07pa
	 QWUjjAW0L60lepMgn1ZvwFd9UkXtCVlDTJ6T+iVH+IV3gd1I6RpGuBFRasFiJFf2jsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=;
	b=b7KDz6Dg1vD0nUG1zSCeS/qrfhzTUKDSZjwO0pAdUt3ZHUr1fIHtzI0wY0ULSvjFUm6O
	 CxMNGS8PVtEyzksXQvgQDTFRBADYx8YOIE5mC6JDZTo+JX14guFddHWyBEQ/wksnHT5Hf
	 mzTjj1nVgm+Dg5UaoF0/2rjeJpFtkTCv25amd9JD8ytk0eHIsNUobG7L68EPHXoZBzy0+
	 dT5Mqk/GRPRIq+zKX87iDXGd5xzDWf64DAKuVxZT9l0QuJV5dOj4F2V4gnRuVYr4BaNz4
	 oP8WrY04YpcHI/AyVyuP6zFxkrQn3Zm8CADeD2TXLfUHKKQjrC7T8nTFjtwNV9Xtx0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKmqEt4d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0Wqb5lf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B939606A688
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B939606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKmqEt4d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0Wqb5lf
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VBYF3302328
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:38:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=; b=WKmqEt4dHol4X8GK
	8fwtQKEIwLe5M+m510BEX9MaC2+Lwn4iee2xQocbyE0PFYbRS7MguHPCmko2IgZ5
	rjJo9KBOpoF3XJkqfV52Jlpq1JVlcvOb3+mrKlmHB4L/CTl+liLFwkw6r3Vwv0Uq
	MLfDMBACG2LhEtP7WZp/RhpFJGF4NwKIxcLC7XHnXvpFBRVPqGOenucCSGYNmuuY
	yXiFhMEgBtCTT5iigvyAeIkJL/+osFU5CGlwfUNYqduJm43IygqohJM2WiGem7NR
	f+sk1ynifL1lNOZX38257TEmjmQuPL9BjY5gmTtlYcJAw+9JNWv8hP+oBJH254NU
	tzYy8A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawn2n6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:38:24 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbb34bd09aso8556264a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709904; x=1799314704; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=;
        b=E0Wqb5lfgagbjdX29UAoCXC7CKHP5FpEweUk3Frcr3OAvoFPqMzXj5rcO+4wI5rUt3
         osAIp3uoh5a+MrktuMpdo/rOX73RMNaQ6k7VSphhvR+odILiCgN4QWUlwHb+95YnQlZC
         ReJRXoKPMei7CgYNfEtN1rZ04/FmLLmo3f9/tR8UZigLuKTn+Om0tGVK8vu1Im0ITzWb
         89Xt3yKxdr4ia3ZcApIll46UyqUyHPO13HfAI2E8dam99AaWup2CJrft1OhO6UNbi2jK
         81IPWQVIZuMWnwEffT0/df3L9dIk0kjez3fMSmNKssSyC2Q8wjCyo/dm5F11CwyitK58
         YNXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709904; x=1799314704;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=;
        b=CuJzys7ttPNv1QRP6eDydMPEHFCf/VuaUwhgY4krL0/pOif/DY1PTkwfdlDEmEmWWz
         j3g25SQ+MYwLqCrfeXyxA0AF0tnD5EWlQwyfYrdJRlvmdRXhe1CdvJDooBrmpESs6EGe
         slWIKGkekhKah+nSN0oiK2aUjPfn+iO7KhzO8MrQntxAuWwc1G5pgDsjs4wl4FuEHUgw
         IWzd+adnx0B5sn/K56pM08d7KaipW24RDb6SgeZs+Lclt9iNsop6561ZrMfMBkCwcvcx
         nckKli8ukmVjEJ7h8mL2Fww81j9NlwBlwQKb0cbhetgXIOYxny4JxHMAmyepEENk1cPi
         Kx0w==
X-Forwarded-Encrypted: i=1; AL+hErG3lqHOpbGUnUzOgROTSqECALpz0DwbZQj4oyVeyYSr3juObU8L/VJsk1v+ssUqI1g0W4Afu5NT4T/N01I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuoL8WsqT4rfucs0rNagDsKWoFXIoTRs17Bf5Pr8viiCMD0X6i
	9el3EzJ3WYYdI1IL1bsXyvTyGyA4mQ6j47229Py9W+HgJzOaULvFKapboN4b+zhsBV7sYodraqf
	U8W40mGZmy5xr0gUOusJYIAvaw3u8bhg4fWUzHG7mCfYH0qapElZ4BPkiVMRdb10+axUmBdpe6Z
	Y=
X-Gm-Gg: AZFdTZezrs5qmu10EEu/PIzcClOoxibwB9iN7hu51nIq85x80dmNtG9nuTx02ES0qG9
	QdzRbGjzuFmF36PxAqit9bcdvAGg9s1sfEFbu9ILDK7s0c3LUJo4PD8zGkIKEtz6CdDjDUiHj3K
	v5K2RbTE79DPJNhcXVNNn2gk7REzVMXNQp3jMpK6gBNMRx+ZBF418dqujjd0FBl74hbrlaBw3Wx
	3Irr/lXgzdSFsiKbIQUq0m098g47wumpzArs3OFe+gbP7oAX1eGJGMwot8u3dy8V0/S8kGfzrwd
	Qifb/Y3D52orl3IIwRCaXBWGLQk2Oe3SD3tvo4IrcV/ze77PUoC2/9mYLuP0itK7kFAJgLnVJbw
	yqE7jm9GG2D5MnlL3zNRgcLY0S1leASTcLSGTculynuf4yU86Hhjb2pRoEvqkIY/QkmgajYQwal
	igOnE=
X-Received: by 2002:a17:90b:224d:b0:3bb:af04:3f57 with SMTP id 98e67ed59e1d1-3bbbb49b6f2mr22997846a91.31.1798709903499;
        Thu, 31 Dec 2026 01:38:23 -0800 (PST)
X-Received: by 2002:a17:90b:224d:b0:3bb:af04:3f57 with SMTP id 98e67ed59e1d1-3bbbb49b6f2mr22997829a91.31.1798709902961;
        Thu, 31 Dec 2026 01:38:22 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:22 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:33 +0530
Subject: [PATCH v3 03/10] iio: adc: qcom-vadc-common: refactor code to
 limit code duplication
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
Message-Id: <20261231-pmic5_gen4_adc-v3-3-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=4878;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=RO3dQLmXzBNzs03Zb40f4dvmPVM24RLMoYQHVw5Upng=;
 b=jmkpvmXRw+U9/ohvuxNRfrAxIqU/J5Dg1XFe1zgFin0lG9Dy1AVd5vW/hXKbUoE37PQlnanxN
 NIwsKaS0lf2BJ/k6YoucmI6ahFDME5poz99De4CIyCUvrRbQ9brI4l0
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: cnLJ1230QOHNM1c6MQoFzWbauJEqFG65
X-Proofpoint-ORIG-GUID: cnLJ1230QOHNM1c6MQoFzWbauJEqFG65
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX3smfyNtEZd8X
 4uvubfy1sTMvo2V45T9iYeH+7Ky+SHOLsivhzI718WsymU1QGFiz0nqFvv0J1MxzN86rUpUguNs
 dJmn+VTSwD8acsNqeJ3P9TBg/mZ1xQM=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b362290 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=rNv69jze3mXwmMNHrWcA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX4T1QC+rWdnrt
 PLkAPSvodkKcCMS2lj3mkpY/AJH4IY9SpsUt3OqvsYwLjsuy2UYANsgJagvyPs/zYdhk0QZ0VFs
 j7f0GyriM5SnLgdOn2gG+w7Y2lDtd0+O2Q0wUQRI/K/7mEa/o7p9SPV6RvhDj8QRvYWdcFsmiuI
 QRDNDlbdErmE43Ij6dQZPRGm0anBD9CxaMx7Sr1AwF4ijTzdg2RAQeIuXeB+GslId75g9g3Oqh6
 dtbzFWhULz7IYfVpUMDyLjchtphvE8S7YP33/zvhotar0nxv/5/sUNeqh7dePSuYH5LeEeMMWIv
 OLXZWsGQvt0/WR0+KHQ1Exi2+ttZZSNuRAWF13gI3HRCeEXAYKCVu/bYACfbo1Ybw7/pXu63AlU
 Jp3fBZBxxn/tm8xb8K+fBJbC85J8XSrTgVzasXNRXzFR7CRo7e66ABSM/RtRthnegmYyfN0xHoe
 yTDzbCPRxzNxJqmX/iw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310038

Add new helper function adc_code_to_resistance() as well as new
full_scale_code_raw parameter to adc5_data struct to limit code
duplication when converting adc_code values to resistance/temperature.

Also add a default_decimation parameter to adc5_data, so that each
adc5_data instance carries its own default decimation ratio index.
This avoids having to pick between generation-specific default
decimation values in the caller.

These are needed for the upcoming Gen4 ADC support.

Co-developed-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
Signed-off-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 drivers/iio/adc/qcom-spmi-adc5-gen3.c    |  2 ++
 drivers/iio/adc/qcom-spmi-adc5.c         |  6 ++++++
 drivers/iio/adc/qcom-vadc-common.c       | 19 ++++++++++++++-----
 include/linux/iio/adc/qcom-vadc-common.h |  2 ++
 4 files changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/qcom-spmi-adc5-gen3.c b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
index 308d431e6217..7c3ec914f0d1 100644
--- a/drivers/iio/adc/qcom-spmi-adc5-gen3.c
+++ b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
@@ -528,6 +528,8 @@ static int adc5_gen3_get_fw_channel_data(struct adc5_chip *adc,
 
 static const struct adc5_data adc5_gen3_data_pmic = {
 	.full_scale_code_volt = 0x70e4,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc5_gen3_chans_pmic,
 	.info = &adc5_gen3_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
diff --git a/drivers/iio/adc/qcom-spmi-adc5.c b/drivers/iio/adc/qcom-spmi-adc5.c
index d57ba8526e0c..6608e09028b2 100644
--- a/drivers/iio/adc/qcom-spmi-adc5.c
+++ b/drivers/iio/adc/qcom-spmi-adc5.c
@@ -763,6 +763,8 @@ static int adc5_get_fw_channel_data(struct adc5_chip *adc,
 static const struct adc5_data adc5_data_pmic = {
 	.full_scale_code_volt = 0x70e4,
 	.full_scale_code_cur = 0x2710,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc5_chans_pmic,
 	.info = &adc5_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
@@ -777,6 +779,8 @@ static const struct adc5_data adc5_data_pmic = {
 
 static const struct adc5_data adc7_data_pmic = {
 	.full_scale_code_volt = 0x70e4,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc7_chans_pmic,
 	.info = &adc7_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
@@ -790,6 +794,8 @@ static const struct adc5_data adc7_data_pmic = {
 static const struct adc5_data adc5_data_pmic_rev2 = {
 	.full_scale_code_volt = 0x4000,
 	.full_scale_code_cur = 0x1800,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc5_chans_rev2,
 	.info = &adc5_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
diff --git a/drivers/iio/adc/qcom-vadc-common.c b/drivers/iio/adc/qcom-vadc-common.c
index b03cf584b165..14843b41d64c 100644
--- a/drivers/iio/adc/qcom-vadc-common.c
+++ b/drivers/iio/adc/qcom-vadc-common.c
@@ -530,20 +530,29 @@ static int qcom_vadc_scale_code_voltage_factor(u16 adc_code,
 	return (int) voltage;
 }
 
+static s64 adc_code_to_resistance(u16 adc_code, int pull_up, u16 full_scale_code)
+{
+	/* Resistance = (ADC code * R_PULLUP) / (full_scale_code - ADC code) */
+	s64 resistance = div64_s64((s64)adc_code * pull_up, full_scale_code - adc_code);
+
+	if (resistance > INT_MAX)
+		resistance = INT_MAX;
+
+	return resistance;
+}
+
 static int qcom_vadc7_scale_hw_calib_therm(
 				const struct u32_fract *prescale,
 				const struct adc5_data *data,
 				u16 adc_code, int *result_mdec)
 {
-	s64 resistance = adc_code;
+	s64 resistance;
 	int ret, result;
 
-	if (adc_code >= RATIO_MAX_ADC7)
+	if (adc_code >= data->full_scale_code_raw)
 		return -EINVAL;
 
-	/* (ADC code * R_PULLUP (100Kohm)) / (full_scale_code - ADC code)*/
-	resistance *= R_PU_100K;
-	resistance = div64_s64(resistance, RATIO_MAX_ADC7 - adc_code);
+	resistance = adc_code_to_resistance(adc_code, R_PU_100K, data->full_scale_code_raw);
 
 	ret = qcom_vadc_map_voltage_temp(adcmap7_100k,
 				 ARRAY_SIZE(adcmap7_100k),
diff --git a/include/linux/iio/adc/qcom-vadc-common.h b/include/linux/iio/adc/qcom-vadc-common.h
index 3bf4c49726a7..81e2f77ad6d8 100644
--- a/include/linux/iio/adc/qcom-vadc-common.h
+++ b/include/linux/iio/adc/qcom-vadc-common.h
@@ -127,6 +127,8 @@ enum vadc_scale_fn_type {
 struct adc5_data {
 	const u32	full_scale_code_volt;
 	const u32	full_scale_code_cur;
+	const u32	full_scale_code_raw;
+	const unsigned int default_decimation;
 	const struct adc5_channels *adc_chans;
 	const struct iio_info *info;
 	unsigned int	*decimation;

-- 
2.43.0

