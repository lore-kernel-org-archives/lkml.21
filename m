Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245199;
	b=omT++9RMFAMLi/cZoGjM3D4Q8h3/6juLIIUM9ONjRdgI57k/H9p/WWV53cHmchZIMMHk
	 wr3A+bSd0TRl2fgA4gSb7n2vQ+P/GPtw3NpnLd9KeoPm0rm1Je0haFCdoKRzfuJQck/tP
	 JF+fwkFXr+7+QerDPe2e2TKzN9znERUMJ9R+0pHfeBflVxG77I8mf69yUALMHkKlZUF0y
	 8Aq9lHoTgXmuHLd8o0EHovi5GYAYEB68fj7QipfuZJNYpu5JiBnfkLb7/UyKkmaBkTjRv
	 Zon1nGyPFkZ11nDQeAf1PUBXWy9VCRUueKfu8fYEwJObWrAos7k3MGe6+GpNVuZAEBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
	b=qt386vL6F4xQ+wJS6gJhl+JtpehgetNE+HuToIVUBgx4pSlTHOwobCd8XhtWUbBBFtPH
	 6DvYXArpv6RT53b9Zq9gnbBzZTmdnLTD3nM0AZCS5FR7J9l6QVevU5s0uy+zojp/q8oeO
	 rzPIqJEziim83Ejp47kSsog+qxcGV43M4Sb6Qxb7/jdcRDlUbG7eiC7+ex/autUDTMI2I
	 e1sgLPVHksY8pbT2+MFFagp4zeYqKiwyBi01pZ4of5dWXzXndK4A/Y/kWgxAaR4yK+t+X
	 A0NP01Vgf6sYuMEg241PZ+59iZfVmy50Cbo4GUBq4gkOUQoZEvQ6qqdiHK7dsWDBtlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7lwKua8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Kdh/Octu";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3CFE60A2629
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3CFE60A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7lwKua8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kdh/Octu
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh6C03230116
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:46:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=; b=p7lwKua813riHCkj
	gkY8HgWOgFZNcIcXnCwpM8sh6dxDl8nIj5TEaAVciyVXU8tRfBZCnCaOuVvTq80q
	9luIZEx+2W0BMLfXKoMX7zRGiPhNHDOh0KLJ/nMH2IF+kCOcCRSrba4OqONHRsIM
	EvizXP25Hl4igOCBysys+oiG985f8HTx6lDDy0SU1UU7yDm27bM1K5zETvMRbHpL
	bQ6Rjt4CeGd1x4MfZdJaSvyNZUV3nSy0IBojuPfC5AnF4gefNViB+zAkaSERUP4n
	TIcUgFdbAOwBG8ZLV6HBMXwdcrBE9bZWMzZ+pXUagA0ENkSG6RAs297o3F5+QDJZ
	QHzqFA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98dqy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:46:34 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1a8390db8so1088198a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245194; x=1797849994; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=Kdh/OctuNp+IQ1uxL1f2OASJhXRGZBIxsmjKu953f9n0VcRfMpO2V0Uwdg40FvU6hj
         ogt51jP1DLYWqev2/A2rZbg1bLoloPXSOJn84maXzc27qH6/pjgzmvw+61NOKMwyqrWO
         Kp3OXfjh0yOqlIUC/WaHtRuAuEkTCxlOYwkLhgxDgvcHyCiAbgFmWXZBQg7z6m6H0TFd
         ajgbBPwx7hx75nlB4oQu4w/pi+EFXivQKVNeE64Axzn0TV3pKDq9KcRgOeO9/L+HQYx6
         10sUpF0xIwCciXSaMBX25vks2iAEZddH8zbVj0rnvrGFV+mmWQDcYvF8NCKFngfFmThu
         CvXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245194; x=1797849994;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=z1c4/3ES7pNkjJ0qWjsfUjD9iBsuemq2Ku9Ql3EWFl3jWlsRrRdfCwvZ/J5o+RBljN
         9OrsjNRRbmromz9pce9dlfcfrEIHdd3pC0sx9hGMqOoOLWAlnxEdK/zHpc8bbckWM1/J
         co8UrtNMmAYLgtc6Hyb+HhW38QQTsmzo9e7yshnzz9hAKP0QJa3P2qlqco39piotclGP
         Om5PeFR3D/pZ0X00Vzoe8THqmyokz6uA3YGF6c9iegMecW01ITOHlFg/6Ki3LB6MEJgK
         077v/1TePEdKXGRxhB2SzHcPaWoQhe/J4mf6wQshDMp3dug23VAIO0F472hhfWp7X532
         1mVA==
X-Forwarded-Encrypted: i=1; AL+hErFcO8Ff0Edtss6eE0aGFIbINS0yO4zA4iqLbQdsJmVFMycR/urpPdyIvYFmqsjqIVRzLjFbkKNUYLbiWIg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zUMPK5VlFETcp3vGroCLR4tt5v+J9eTqtydaI7xsNlADRx5HO
	uroBBLcGCoVL995llB7js2ZeNwxqW50eNgob9AWEbvnivZ21XwhOJ8jQmTf2htd3SuwvpgrmPtI
	Q8f79tKnGrusR+l2Q5ghhZY/Bqgj8n6vfJHdUIDya7XwhzHJeRtZDfrEYbYx03Va7fh8=
X-Gm-Gg: AZFdTZcJoVVsToCUZBtCa7SWqnXJQpXNL1xPL5r9TfBKsGJkqNf4IPDgYAyRk8U1kjU
	0x87UWKl7n4bsmceV1hR98vmo4sDOadrfHdudLS1DOt6XZfDGxD9t/rl9vdJTOdfR6Q3eMTLP/9
	/3fh2lC9nFX9wWZNy9RC82WXv+KkK6k+ZmBexrkRBOKIoaJ34bcufGGN4v24RWNOFISPmfGbheS
	YqPH/o4C80XUdCgGAkGiptgbJ97b/xT/wB4p+nF6jkbsR+18qSvPV0lxG94DfLQFEUgscNSx8aO
	9+P4gDG/2MoE+3OFNF1jj02Sfq3Aka4XNVdxbQ38vRlb1Wt4aANVU821kbCI7lVlyrCBclp5aZe
	tTovo90IzNhi4DSyo8d/ySzKj4bvCFa/AloTJYHRwandUoa2+P2gP+I7PpT0RA7VTY3HYU95mjY
	o5VhPAjYQ5hSIgDgpAzjFxkzIBpOR0BFTM0n3/105f9gyDHR4cdQ==
X-Received: by 2002:a05:6a20:431e:b0:424:fe1e:ecfe with SMTP id adf61e73a8af0-424fe1ef1f9mr1780202637.13.1797245193500;
        Mon, 14 Dec 2026 02:46:33 -0800 (PST)
X-Received: by 2002:a05:6a20:431e:b0:424:fe1e:ecfe with SMTP id adf61e73a8af0-424fe1ef1f9mr1780184637.13.1797245193029;
        Mon, 14 Dec 2026 02:46:33 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:46:32 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:34 +0800
Subject: [PATCH v25 8/8] arm64: dts: qcom: lemans: add interrupts to CTCU
 device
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
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-8-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245141; l=769;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=H7DVeAEbHtXjXTSFqCLHvC7U2tJyZH+fovXbYP6ztKU=;
 b=ZrHIEI5uX0gmNd/NKsNOtqMYX7yUzsosqAt7WjxZZbpcxKICQfW9zvlxNbGvcST2ZPGi19Clz
 Yb68M+pFmw8Ce7LjZjEvJfMKzKypUYoq4Nsi6ZKK/AsCUz2QZRLqKTx
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fc90a cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=gBkj9RZkAcI1HbXH1KoA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: xLwVpmFOeynbsj3k9JSni0e8_k0rJLrG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX5DUSwiu1qXxE
 FlC8Iu2fc47kXB3RIKbG/hGOGPL+LqHn1YZ/YbJfcWDVk5SlDkpDLBQ2FqTBxxY4uz5M4wLhbar
 dC5dMu45fjtsUM7brc4JpAPYGGKxTQdl1KW8udrWt3FGCkC0SR0M2FiqdFmFflaNjMWu/VBO5z7
 16kNgUXEnYZQVnXYhKayGXETEK7RxTbdGMylfCwyYM0r+tbgCWX75fExz2JkDzQOedAsrnE/VC0
 URLo2ToWxR+nAYnWV6jMrmtRjPGMAEB2eKACaGO9ZwXupAbvqXBiGX0uIs0Fa5p0nUsOkfp7Glv
 Y4G6F4skPIYGDVP7+MNjxW1gcsOp5rPGgGgFmI79kIsu4aA+CZG7XxL8XHV2HsBOWvuteyVaiZP
 emQyq+hEaCCYgGzXdgouAd9OnSElmfGutWVKYOKs/I5aMxCo/GT7a1PrZE0/U85xFDBvqtjR1yy
 mwuWAIdCKnHfTuuhWKQ==
X-Proofpoint-ORIG-GUID: xLwVpmFOeynbsj3k9JSni0e8_k0rJLrG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX95R7l8zS5hQ4
 nazy7tdyWRsJyfSi9zBs9ueXr9N+utzUxcOHnUtCsyEz+EivyULiXQEZgd1W/Xzl/aAD87w1xEB
 FzsvZOpFWE65o6dbm+ZLMWLr2YpbHpc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140042

Add interrupts to enable byte-cntr function for TMC ETR devices.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..0f2c4879b4f8 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -1771,6 +1771,9 @@ ctcu@4001000 {
 			clocks = <&aoss_qmp>;
 			clock-names = "apb";
 
+			interrupts = <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 262 IRQ_TYPE_EDGE_RISING>;
+
 			in-ports {
 				#address-cells = <1>;
 				#size-cells = <0>;

-- 
2.34.1

