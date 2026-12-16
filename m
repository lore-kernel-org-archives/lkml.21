Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408261;
	b=A1X8kNtfYXzgJExRMGvBgWsTFjezo+3yiNFkK4bkxhl3QS5DVURGzsODt7ZG6uhXmGl5
	 NY7A03IN1r9lsjwd71s4D1lvgsx1eKd5+55mS+Mns2Zy2MinB2FlgL+zBeqTwGAy8XyGX
	 0t3f97Ojyy/8duEspqRitetM/lFg1KvsmRia27o16f8DPqOTxObV2Q9mb6nVLdj0S97vm
	 gGBY9DXXYhJ6Eo57seKN2C7UbitGRB1OeaVWWmzOiWYJ8h4LXEuhI3V42q/FwXic4Yacf
	 3k0hjdMuE6PGQNWKqitx/BTleYmyKDwqSeTbBVk9IvNB6A3auAIgKxeqpw1X6y/2zeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
	b=gEF9weC20C+2nq6L3XHE+aexLeCAQm30Kko3xkFfW/mHW83HlHIc4yC8nmyvbnx7rJmV
	 MVVynrCl6r67hRMspVx/j/g34e5aTtkXqqPO1DlNihbcWpdV5DuTrMd2M0PAQl3zSdwfB
	 nleUqhWPJ3E2i9VCoEWvxEpSftvHVkp8TdCcddY62gkTsYf2qeC7hnYIL91t053ZB+09h
	 2tP8mj0tRkJN+RDTDgAIedgBdFXMLMmzeP/Ag0Iq4IsWJp1UoyytDPosVvCjuwfuJ35sp
	 y3uc4KrHgBfvP3dKyYcSjB3VXD2WGFOPTHv9Jm8xZQqlB0eZ8WIUuXtPey6BZZvOj8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZunjbYJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="boPITin/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABEC606A6B3
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AABEC606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZunjbYJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=boPITin/
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7fMJC2548457
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JE6OeoeYruh
	y5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=; b=AZunjbYJmbzOxbG82d5XDFG1Nna
	Sb4ezVmmwqZDNnHNMlgKOJgnZSNQg19E+pabBVcqFTA/Y/wb+aryCK0mFsjlboLk
	+khKaiRfx6I5kxkcYiIa3tYTcNxqq0W3jKsHzeC44mJvIA1QI501R08SGm2lRU20
	9+MpG59wk5UttxJK6m7fWLXMRBRD1C/R0osv6gxFpTeaUJ7z3zkP4Oiz0RCA5pV3
	xj+pUHGOOx/JAoYeO/ZA9QdavQ/B8aeIMPrfkLN3fNTLfZbq2uZ4moVFIlPsh2Cz
	xihF3iQcnArz/0+nkq5vSrM4rOccUT2xlGIY/1ONQf3YnBiOX7a4jzR+1UA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh1gey-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:20 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db3623d63cso278756137.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408259; x=1798013059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=boPITin/VB1M2lwNzxT9WhA5zE2rf2DpUUX9rFe8JFbTJH9gdiXu/KvQ8nNHrAJBmy
         DtZ2NKOkzaC5nbO2Wq2xeYM3nYJk8mhmBrKdDdpxw66E7FKSOrKwTyrIVYB5IaW3gDoX
         BQRMWrzC4lLFhcWfCGgqI3VbItt2CPrVtpr95b5a9RUhWHLfxYX8E/O2FA+d/oMiRlt6
         dusU/jDl3cHgrbGdbr8psRleRwg4rEak6ijMU4EqlXLJVcHQ5Fpt+tpcnThBihDxryrs
         eUY9nAAaYmY6UYtmm6t7UFwbOFwWi+6/0gAUrkfLhx/e47bCpGOqPvxGwlNgJVJf6wF9
         /7YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408259; x=1798013059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=JABxjTVqk4kT6n+myoAd65CfqBhgv3us6LVoylTUkjNPSHmSlpJO9PLRwb0mtdMc/T
         DygfPTl9zppZgZIDS9uPqCYSLY1BLHN076vwRoOM6CZ9yJxxLu701SPocSlZ63ZJfoF6
         DD1/XsQpOpe7uRdckAnylm5Yp96M0EWDOf5uZi/KarsmBpa5qgCci/wg4YZsc+/LcJ9B
         xQMMhXcZ0JkSlUQkU1bxsFXtxrCf0M1cR7A2WmwAIjb1EAaVCXg19tDLRW7JtCzVf9z/
         7bjOIhEey2pr7ZB+Bc4JgvQVrG+OAemnlIy6pHg156Hr14psbVSAJydEczNXU63JnBUY
         4Q4A==
X-Forwarded-Encrypted: i=1; AL+hErHgXcAdNREeYU1A8dSWi2YQmN5is5euh6gv6Tgqh0NsRtmWwPtJTm6hju/g/xaT00FJKy/3vJlxKrY8GS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfsxKSVUEpN+IIdTeSf03SLISzvLGjnNSMu9+2Lqgd8DgAkfyt
	cVSrfd7If2fiCmEjWqpqfS3H82+Cs4QEoAhwWrgNK14T+nCWPGq45n3ZlQPJdIBqZpiqFBPHczH
	dJFGh4w/wHUpHNhrETbK6WlPPgIUNd0T+IGsmWv3RFy/PytLvBhDrOmxDG2FlC8wCTQE=
X-Gm-Gg: AZFdTZcbramuVRtnhAVw8h2TtB8b4toSBBg6wuX4I4oqr2ZMjrCR2K0cGL38/WRrgJO
	1pYv8kIbN4IycQi+OTR1lO6uvCcQ51mhpOLTQrd5ecFecD3zot2sJwpVfZXVXb54X7GCqslQ4+F
	Fkkg+EeFxvVsvxQw83unVXhpw4FV7Qks6UYN2LmJI1NDv2Me9bAUj4KPKOeOXeCY/pFqTNsVCGe
	mr5ObDwTO0pxfFhJaP4VyM48FH6vKrk4VI94MlWRs3PG6RPdVI+Jl90fE29+E7RNKddjxytIFzk
	SYFLZUZsQhXGgygUDxli82dMEOHzMeMw343o+00s1K+zCYchRof/jpPPvxDOKyV9C2WodpraV3+
	nKJnPHHxFavYJPGElnn8+zmrWMIa2aPyiKXHEi8AvieXjLg1I8QA8hywMpsLBdHBmo6MB30tf7I
	Q=
X-Received: by 2002:a05:6102:290d:b0:7a2:7ccd:280d with SMTP id ada2fe7eead31-7dbd02f1c07mr837889137.8.1797408258838;
        Wed, 16 Dec 2026 00:04:18 -0800 (PST)
X-Received: by 2002:a05:6102:290d:b0:7a2:7ccd:280d with SMTP id ada2fe7eead31-7dbd02f1c07mr837874137.8.1797408258316;
        Wed, 16 Dec 2026 00:04:18 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:17 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v6 23/25] arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback
Date: Wed, 16 Dec 2026 08:03:21 +0000
Message-ID: <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: jKKiHG3syVE1ny1gENzEuAfZwtb7DdHn
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b224604 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: jKKiHG3syVE1ny1gENzEuAfZwtb7DdHn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX9jduvj6cy3Kb
 N8ahgRSj4U9/oqgjPxeiPp/7U3UgXFbNVA3E8F7MHurNnrqn4tPF1S+mvtDACEK5jD/guwoL/vq
 CgroJBHLfVmdC9js5YKHsU1GfbFq+tg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXyFTod64XO980
 BtYohjvtjdN0lgOeZkB65ECV3+QLJ3AIafYN+03QDYs2fE2qWJECO767CkSrxFJPC8tsWTbv+M3
 rlFuG9mbtydiy8sqK57Kp66BSxwxxK8JkRy8frYry28krjjgKbCb1GMq/VOkX7GcArolDYQKhuL
 huuZEZ+S2dw+t2nIDoniaFMHfd/OlSP8ahK3eNC8WfQRmYpXNcAZaL3p2mjpxpYtXT672kie+/s
 8fnSOjz4voBxU/kEi8IDu5WDx8IRNtC/QMRgBpQIL09AB71lvQEYxp4OU31KG//wKaeJDErzdKV
 g39Mx5TjpD61palqJq27aK50TjH2hWNLqjnTCT+yx65G4gj2y6M5kRVAhL78x1NJktVdh2bkg2B
 ykxWvvf6vjxDY7vYLUPIlH4ZA0c/+ZLGZ2/qVyL+ZCtOVCSutsaJpYX3JkzJAIDxP664wsQR8bD
 aSwfiKNOawI17bjjDFA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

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

