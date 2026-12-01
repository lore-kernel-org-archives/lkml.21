Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129322;
	b=D9C6Q6Shv7lHZUCrl9F8HPfJBOVxUKhWPtH+u7F40qNbSng4mCTC2aWzh/qKUlMzbLco
	 WixQB+btid9y1gAZfCNuyVuL197lglnBhcaWpzkvP1pToeORhGLxT/CobUekpjJSrLLjo
	 fVmwfrQ0TncxlEiJlwaeXlS3LqbaQkl59kBnSL/uZiKMJAA9tidmCtBgmvtuKWj3Y0yj3
	 zHovBwZvifUlT0H8ueFGYbW5KXyLocndtC2TRLvKW0Zk+ldYWlpBTufO/2Ih2XjnRxxuk
	 QteKRVlBQDONZSa3Nsr3HMbozzdGtN/Ji/9mEiGtespRXAt7K6YVEXaT4UuniKmJ7Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129322;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
	b=x/myJVvdiZmjmkaSJ7WffUPSwUCnNP0NjHBVcC17cSgddxcR9Sf8yZCx3r9VuAoGOlH9
	 YsIZOVXEErYfafIKmbKKVHyDEWReua+0MCzSMps/Gq0J69kG9QIs2SmOe/07OeciAOuRd
	 db2/nxFmeoJFiM58e1tZc8GCFD07SQH7FwMIR9jybRCPfQbKs4EEOCdiHAWNWp1ZBPgG6
	 0xT1VmjCdIYEY28lODFchR47hvH65uW5GCYBrTB3Gd5mZMJ43DdlPd9OmBPlLc11wZkia
	 fFXcYSAheGLnIMEtDk397UsjphXr3Kex/3Dk75fjPdjFVSp14X78ut77tk4zUWpSVoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VNWVWVyv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aD2bGYn7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BB0606AFE2
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20BB0606AFE2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VNWVWVyv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aD2bGYn7
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQPv22313338
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:48:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JE6OeoeYruh
	y5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=; b=VNWVWVyvpFZWBNw0ljGL1Sb3g03
	0V5oF7mdiZWmfyJXRN7PAgRam3T4heEbhHdWNCCwXdDrhb/nE71JX7ONy1xrGEx1
	321btTnZoyZz07kFglJiYtaQ3KliTJ/v5RbEZ4PSUhsqUyHbm846h02vzAezyJs/
	/1ImoHDQiCGM9e4PU84Hlyv8HfnWXWU0pAufl9Xvrn/FjW3wPz/M8QcppenjO5+v
	CDKOu4dnX7qSpQJIwpJVYjVOqWTvNiRyGVnq5Uj05Q8gGK9C13O3vOmps/8MGYBJ
	iAvbnMQfSDFjx0UrXxM0hL+4cJ/oPiq5DAW7zRJIE5wr6J0Si9KyZDoc/XA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62c9q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:48:40 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94961511b61so1852000485a.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129319; x=1796734119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=aD2bGYn7AJL0E/LdcjKBaajg5OvBOvn0sEVVA4yXqyYTwUr3hYST0890WDcq0nQ5bO
         ZBoIeXMN4MrYH9CboWy/jGP5LMT32HBChSgu2oDg78kLQirOg98492DkpL3J1icvBf8c
         rITc2TXsK3mtELcthihCTJHi26H6JA/LqQkqTjz14W0GcBCfliFZYi9QlNTWjtRtF5ce
         MDs6kwO/RIp2DdniZneRrPVL9tV4cTtP18x0S2WFqZv8VEkwpc8qHQp7xypYnbdQUnw9
         SqWkWStPZd/l7laa1MacBAU5DrHxM2nUF9H9vrCgmHNyUtzKvm1S0KNsJRggm1cOMQdt
         uVhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129319; x=1796734119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=O+ZqlFLQAa8UUWEoAKr6Dg4ZYthwyIoKX1MSgAX5YjQJ3So+BdhHSD/FHku01XSzI6
         7Nim097uZouG8EOdlIQwXMOtfeYSbAq15It67vMiUYPDFHxUAP1aBDMX08kVkzzJvdbv
         w2YQ7eE7gTCxRkVwj929xFWoWmgs9Ll5SV+KQw3Uepq94nkOEiqPC2U/XJZSRJMtDtoE
         MHi6wq2STcaQ+TOzgKwuYAqBSTvug9Zwihnq8JH881EE0jBizayQfyoglaf9Pam8tp1q
         16BLzMEuX3WS6ZrNOwKfJ5eE9/ISOyh8uSN0Vn9BfkTQ4bs86KOKXuePRtaAT1FB9SrW
         RNiw==
X-Forwarded-Encrypted: i=1; AL+hErHDSRnt2ElnsCHQDP1FzHDV7vz7MyA8CDcDwXOCQzMr4t/QDkvzHnenXi7Zm3fFQO+gSt95y3pfjW17IoQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kiyrfx4k/1jKuM2R6Jmyi402OVsRI23nmpMA6lEuOVms+ZHkQ
	i5zorTu65UebTPlizGTCZ3kzE84VW01OSDtX8uiMpDLeUYOzpThVqwjLIHlmLLNUqQrCM7AEg4v
	OTRdYnqq99U2Q1N+Z7oa/U0DgDGWKaDRFCDioFog7aNvkwmdaQbYN8D1w/uqsjlNUH+Q=
X-Gm-Gg: AZFdTZfbXCTeQRuGvsaN6Uku0rsEXy4hgTOgXlhkH4jX2VLp67NB2+rSVC4eXxKAoGK
	f/UkaRfQqnrMul6V/UI48hs42DsKr7mjXrwcUx9coFnWGpviqphbxPETSF8wQxg4nT2WReZf8rt
	Y9GXC3L7Htn7kObjG5Wo7CGoRPdKAhOlMJin8BRfWgSEnab5fgaYhJ/IwX57IX/qmY9nx5omWzC
	N4R+pLzfyQK/v9CxZ7FoBuHUouulmbd6Dq+aP9cHHUox6D4Kvqeu682icPMvwrF54ikJ1rauqVn
	pcr6+qfjhqC8j6d8hir622kM4uArx6vImj+L1RSU209bTDZRDRhMJ9V6ZKRx+WWOtUZZmySdvo+
	tZmcrSbTdLaRh/JPrazytrA6KPuf4+NDurM5KRpgwuqNxsAkLBnVGpdEpGr9ZHXDT
X-Received: by 2002:a05:620a:4627:b0:949:7759:7faa with SMTP id af79cd13be357-949ba9f7e60mr6448142885a.60.1796129319321;
        Tue, 01 Dec 2026 04:48:39 -0800 (PST)
X-Received: by 2002:a05:620a:4627:b0:949:7759:7faa with SMTP id af79cd13be357-949ba9f7e60mr6448135785a.60.1796129318794;
        Tue, 01 Dec 2026 04:48:38 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:38 -0800 (PST)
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
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v4 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback
Date: Tue,  1 Dec 2026 12:47:51 +0000
Message-ID: <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX15av604/QoCz
 W6B3Uy7uzi//wABXtuoafofuk+ua0YxLvyelKSHG47CwU32HyOvg1ZXUJ1PrdHlWlhUTZHDHMDs
 E5L8MUe6MUbP8s1s3Dj9QgJvYCOBw3M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXw7epcyz7D3u8
 DGCBDk1GxISfperrFpo7RDhUkRlWZBOycFTuj6tsVBe7T3/n3wAe3g0W/tYTITjI6YsmgGzF8jI
 pRTLvvX0LlmIOglUrpKXD1O1eWSKBGa57Cc+5fZpfyK75RWE/moh5KiMYI4KPcMF4KOsfBFNb7t
 jYtP0B1EmgvoYs9C9rpEcedZeOQ7st4XkN+c1RcBlyRUjPoPHb6scFZnt3JZ0qMaCq9EUk86XZ8
 IIJnahIRCcdE8yrPKW/LKbfdCV30FAMuMNF8dAroOpPh/O9gfys71c1bGMzJFS3nUsA1UMD6V0C
 /FJrT7FSriBPZhDU0HcR2OgBSm40Ef5c4rQJqGPLyQXoww7BamNHZutcatASOV6xCx/Ux5rY4nX
 QMWYudflqXVymQTeUrMxHVcrOtYl/sJnPJV1vNyw/DqmrwM4ioDMTuJEbyx/MUs+vFb1tnVz+yX
 00GxAO2q7SL90Wer4gA==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec228 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: keFCcHEW8gUIZlrIL96W1YrWZFwQYU5t
X-Proofpoint-GUID: keFCcHEW8gUIZlrIL96W1YrWZFwQYU5t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAIs to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
buses on the same WSA Playback link. One MM1 playback open brings up
both chains via the machine driver's multi_direction_codecs flag; the
SP<->SP_VI control link in the topology handles the DSP-side pairing.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 58158b51fe29..93bee2a97e54 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -257,10 +257,16 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_woofer>, <&left_tweeter>,
+				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,
 					    <&swr0 0>, <&lpass_wsamacro 0>,
-					    <&right_woofer>, <&right_tweeter>,
-					    <&swr3 0>, <&lpass_wsa2macro 0>;
+					    <&left_woofer 1>, <&left_tweeter 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>,
+					    <&right_woofer 0>, <&right_tweeter 0>,
+					    <&swr3 0>, <&lpass_wsa2macro 0>,
+					    <&right_woofer 1>, <&right_tweeter 1>,
+					    <&swr3 12>, <&swr3 13>,
+					    <&lpass_wsa2macro 2>;
 			};
 
 			platform {
@@ -923,7 +929,7 @@ left_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -935,7 +941,7 @@ left_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -951,7 +957,7 @@ right_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -963,7 +969,7 @@ right_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0

