Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383919;
	b=E9ceFZR7yjc2iahPKvuRuyoYvv+ZrKVYmIEMrq2ZtN9huntQTvJij8NG6sdvIFmEi4Nj
	 rmAXGCaibLIcG/bg8n9rqVGHt85Q9kZB2trAn14+I9kozHNdsYiVrvv/6RUUqBWfN/RDM
	 qt7yQ85n3iLscMHGXt71zDbM9etD31U2la8xAvJzFZ4vZcqnCHptSCoymjeIEUp6ydMM+
	 QbaF2Hzqmm9oj1PurhhuS//0jG78RYnYCCyrx8xINYf/xaF/Y6JjGt97nVnDu20+NN0nC
	 qfpQJYYd9jY/eCZhAjI7lsNe2AuhOQyQ/a8Sh9uP8bYYcr4o88Msa3av6l1F8us9vRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
	b=XW0DAViRwt3zGe1UPdozfcs9uPtXjDqL3GuxNi8NUliz10dRrshgO9KdxAOPHp5OqD0Q
	 xg+zlwsNX4uqutFTJ2oIFjUHS2RyXYI8weKdtgeR0LheJ9FCVDLRcSuslqLd546ql8vYs
	 3Bfq4hWyQ1Z0W2/UgVja59ksBLL1mb+0hHMVvkl+AlVXeB7K13v7F9Qs5OK7vMhcT1hor
	 DrEBK5RX167VAEqzruvMw7av+39IKMskSMiSHBaT0yiB0ipzIAYI0unuD1i9Ml+s81AEZ
	 1pSuoXstED6RHNojKx8PqatI88E7wyRRltJ+ghVTICoJzQGTQMBJ5RSlsg4hiWgxAlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oh3oM7KH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fjmyr5NN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBCD606BF1F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BBCD606BF1F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oh3oM7KH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fjmyr5NN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIbTg3558364
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 11:31:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jGkkTM3LLt/
	pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=; b=oh3oM7KHSflWmy4EXqoPaNLcXtS
	/Km9XnooQcsX1ZaDPHX0LBmD9Ibcy+dLQGXYHS6eaDquvZdJZ+qWodyaVGuYXUoh
	gMerCSGOztgSJFgo9ljONYMMsxW8yqUlGn9eA6A9O6XUtFm+SVIrQ3TURGYo7ieO
	CQzsoTdfdYPwRyd8IN/D3VILkRv6semY4GbEWUxe5unIer55lvbtDzZ2udCf3m86
	YlO0AWNEBxZcuWRawCWrnVMEUNm2ZbE1OxiuMrr1H+IeLIvSAGGM4K3DWmHdOWhl
	2sAA1JILk/0M/0yvWnJn4VXeLzys7L0O4ymIfRdfUV1/5eAkRCCUpRjxVug==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s14ep-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:31:58 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-946038e22f5so169123085a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383918; x=1796988718; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=fjmyr5NNR/fDxSJ2pNtf/ZWP8k/9heNmDuFjqex/afJH6tyQOpthWGHWGFCdK2kLMC
         Sw5Nu2Bc4SKY6E3s1e61ErZUiCS/bw8eL7E/NkoGTcxtraSaJsu51CmZ1PU2MN7gfJ10
         Bn46ZVaNh5wpa4RtibxVAfGlCQb2lxxbrCWfkARKZ0WkrZ2ZcJVigDUJ9ABIJVuGdNAc
         yS0sv3IxpI/H+btQax4y7hkQ1+glOlR49bZKSh5rgaOtVGhYcgpUb0REz377juhz0yBK
         4A2wWobM22Ylxb/uYaghy7L0BvSEULQP6pIWbrHTwdvdRgWZu+34cBOoW76feHYOhc8C
         92zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383918; x=1796988718;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=b4bH7VoQL0sXW/M6tLZRndEvn3M57UfUiUEdXaZH1KjF9OxLnR9vQxUt0CkzHbhKWE
         x+NgSYDeHkqJdG33j4bwumG2UgOMeqw0sWXpOqmQOt3AGUWWPNA+qw2dMDWF+IC8rmna
         8dvSZSYKBYLDeEI8Ion29UD0CsD9Fvut5aL3O8aeKf0xcfIqKNrHz0+bfv5RSGqcrwTk
         yjmDobzdzbyzx1XZtLF6/ypKe2of+o9oW2Vhk8sKW2rSG+gtx3ohSF9/3+RaRRSWPk+5
         yZizBWOae84sHy/x+RSk3E7TtXJ/lgox5rH6ezV+yvNr5rW0AS0KRN9BLx+MkBMf+16p
         R4gQ==
X-Forwarded-Encrypted: i=1; AL+hErGk5b3PvoeEtzQMODQC1WMTOMt6t071ftoslpo7qaa8z1R9f/rumIGZohia7Xr/5B9eMkVQqWY77+nn1iw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IopUNOy5Ola8HtaWi9eGZGJRBwifw/PH1OEjGf09X1kH74F3p
	tyvl83nys9+tyRiddS0GaOh1Drzx6/DHxfOlD3wJIUMn3joO9ESx4umMyBy3E6POt/gsFsXMOy2
	vEY9QAx5Di9Le2bbHoGUlEBFydayFfdfAxOEWZ32h5pqg1c4PBYFFIItrnpN4M45Nlsc=
X-Gm-Gg: AZFdTZfvCE3GcWkSImi5qqn1EnNDIPWfDADvDa3WHZSruBW90GvRFSaRDVs1zasK6sh
	XDRFOjz7imPcbwNl+/+MoSlgRPofTcdZaWraYCYOnZOlMNUkVdoHarrkvByaOfJzSySG+UFsKaQ
	FoMINWYl/Pn7b/V7SGix+fUH5phWEfxzTWTVTJbTL36IsbaM6mBW2I8AWPwWlgv7QqThhtSieHE
	FcRMwJJmzRjyz+ei5Ap0ssxcSv3KIHcl8gMxwDm3xsaIu/suNBTByxrWyp9GCAkYeLB/Eq34pEQ
	clL1/JTMx8P1zAnggVi0XYPT/MdvUMaGBkvenmdTF7PUSzHPZeG50VyRFHM3vw+BbxazIEK+ni0
	pOxmAFfbEbFMTPPsnPhxA9KH4/RPy8BmCjOUnN7MKEv1n6NNP1oNMqynYCdqjKzk9
X-Received: by 2002:a05:620a:46a9:b0:949:72c3:def2 with SMTP id af79cd13be357-94a82e19051mr255096285a.69.1796383917518;
        Fri, 04 Dec 2026 03:31:57 -0800 (PST)
X-Received: by 2002:a05:620a:46a9:b0:949:72c3:def2 with SMTP id af79cd13be357-94a82e19051mr255091985a.69.1796383916964;
        Fri, 04 Dec 2026 03:31:56 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:56 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v5 23/24] arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
Date: Fri,  4 Dec 2026 11:30:59 +0000
Message-ID: <20261204113101.1141644-24-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXzCuZDUh0hiWh
 Ul9T6QDmrBq7qcuTdkN0+q0q/HQ/mdOHUqnVKtIkHYeyy8URBaPQ6fwyc2LNHtwIVYW6aE+i4ug
 t6ZYUX7FumDnAPJaLnlyD/KcLErhwG8R73sYeqdSKm+Pam9m9d4OE4s8ZMg55kYmxSdkEWkhHKt
 VH4BKllj3KTq7wAaD8YOaYr4/oZavnnAxjPQnxSZS21Aq+htY8IuoJhfe683QlvbN2c1hwNwFZm
 LLAkSnRo1QrCoCnvoIPlMwIX3PVa2TyvoywwJswdFhyYK3SptY2ko0auxU4wOXkGXNjC31nV0DJ
 JznhXCQxfLVymALY7mzQJyte8HAQdpbMOg4mc41Dx9y4Fbi0mshRFrPUPo5BGLgvKimUjReLpdy
 rYgnZT1um0za+/5hZ9yiqtFjDEdvA14FtShhIRYi8tYP2ZWHO9l2wZOBQDHIq/2QO+v7Rlxf/ng
 jhKPEcfCf3m8ZiDQrDg==
X-Proofpoint-ORIG-GUID: N6mvqeDQ4Q5wes8Sk-iqLLACN008IYRz
X-Proofpoint-GUID: N6mvqeDQ4Q5wes8Sk-iqLLACN008IYRz
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b12a4ae cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX3XzRR880QTmJ
 kJ2oh11U66N1AsFmVrKp0ZhUZkp1Gt27fOwZoPnDeGoZqOEgU/HyXsa+kZ3EqJbmWYUGC8zcM9r
 TnFdOn9YahuFcv58K6ld9SDimV3c1Ag=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on the same WSA Playback link. One
MM1 playback open brings up both chains via the machine driver's
multi_direction_codecs flag; the SP<->SP_VI control link in the
topology handles the DSP-side pairing.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts  | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index 26d6d8285e04..35419545d715 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -269,8 +269,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>,
-					    <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -928,7 +931,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -940,7 +943,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0

