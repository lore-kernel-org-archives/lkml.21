Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383920;
	b=2C2Z9Sa0qVPtB5rsa/xXza61vDbZ2qKw4XE8c1tdClXenCaVBB/CHp0qIJMWqf/8+v7O
	 lrIUNwfqXseHp4iQG8puClFz4hksStDfrW13vVfEljWXx46oCuyGcuQmNgGY5Kez8LnIc
	 GUwhi/y/ilWhfgPHdZzsNizD+PfTz2FEQROMIjCvtsTnhw8RjCp6fL0FQ4Pd5GrLY6GjW
	 yhpzEFqvUYeH80HmpOHFFim8Bp12mcILixqyFI2SatQBxIfp7lc1W7fAncXQsG/CWG5xv
	 DMCJRXcTPZKElJrFQwrtXsk5LcXB9ZDzgFSPWFZOBFkjGgDln79Iu03Gz0PDFPDR8iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
	b=KcBlpbnuIfnAUED3jrtMG7pSZHLFBGS27p3xTxNE8yeoaapRq1Prarwsa/5G45tn/J/d
	 dVZaAKakkRpH+IFbqOxMI8RWOeF1AdwKONpbl/CP1Trr2URnO0OGShvILAwnJBDhD13ve
	 3LC35aJ/2x398SVP5nXLlpy7Ljp9yYArZ/cm4Mcg2CSaYVb2VMtGNJxXuhUvscINCiD3u
	 H5xfzrKYTXXlsXle3iluLpX4anDSDhtam7R8rNhw8SwuiboqROz5wjrUuws7InSUIhUIY
	 os0DGJ66LU3SLxcSZpYF4mUOYyPPLMxt9MznXENYRuqH/lciUGQ+Jh/JzN9PfLpqMFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKvW9Fif;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atmgi4Ke;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B61F606BF1E
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B61F606BF1E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKvW9Fif;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atmgi4Ke
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIK6S2223397
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 11:32:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JuorYAq5Coo
	e7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=; b=jKvW9Fif6L7wKG2WCeIz0KEiB+8
	CyMyfur+UNbmBGnqvjRhlozp9F7d1gVxn3UrRG9Tnk9ASilSFKO0k6e1jEqkc07H
	JH61xQp2h8VQSQEmbzjZPwo5M85tA/MoqGgBUrPu9MOvLVWeVlO5H5Go2rc1GNco
	mfjEVJjC85xw54lq3kQQo9NTIDnT4Qntw/GzPR3rkJtaWBHpysK5AFLMwdAcfwq7
	lEr6tkxK+leJ2ECV7Qa+7QFUNozNlnGkSzeRB6LRbd1f/4JBhrLSkTJ8LZsiZcqy
	vk/mK3/Zf1TBQnHr4f7IJ9FvB3dUjep5HyWRwkD67Cxbu3sIG4C4SvreEIA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7rh357-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:31:59 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9905fc56b60so595234241.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383919; x=1796988719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=atmgi4Ke2a0MZznunRIljgev2xbxrmKsUj5lmyinST+fWDIGWlQEBH/+4P1FRRhiVM
         p5BldeBRjKuIjPTXSoFTsaRgIq/fXkY/NneWpzyAzI0wZLPnRCJUCBAyLiUYV3JNlf8f
         4tUPGi1HFNAIyGXXcAssV8dr1l6HsUx5UnbICAzXqSWjmn9IAYmAuSWKtIJkPpg3QKZj
         Y+FW03D/FPYwnTbnpe+cVHC4f/jixugBfQUtZ1vUMASf1KqpC8g/mnIwYGFLnH8y0Cbb
         MIDjbkiIQa7S6FZSMhk9AYkimmDzW9nq81JLXl00v3PO3U3BXjcDDIhqU0ZOjSaV4acP
         BLmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383919; x=1796988719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=e8unXY1zrTi06swd0HT0WX2U5y3LX0aKWKtpHswsc4t8kIQ8iBXHRJsfjTFQFEdgKz
         sMIcRQZNQcDWqWNqcsiJacuxlJ4WE4OpTGSPC6Kc0rqwdgcJ/42ApSFuNrkCUpGVLKoi
         LcAlFw2o5jAn93WvVsxE9uBD2bp20e7EkRAINQCLCDATz6BevEQR/YGRvbNcWT1vrDeH
         u7P73TzeWfTNR15ZYqCCBDTL3+2acZEVP4XOpwGFHGO/Wn5cY/Dxwg9fX/U2V2FveUgY
         fnPBPhwIZjixxKHB0IC9F9gRy4j6F9AMESMLj4Gz+DoMEE10tPy47FaJH1h61ZJV/Y94
         jOZQ==
X-Forwarded-Encrypted: i=1; AL+hErEegZ9n/k9oyBt0HaAi7WbduVnevL+e2ru4gooCeIYkSVgnpBu3Sp3x+OVSmeZoM66M0MjMhJ6nCgB5YBc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nXMVnmO4GojLsh99PLRltI5MqPBqIhZMZc3vhAlo44auglP90
	ZP+j+7mpsMDjpd0qI2lQ7sFXRiLOOvXn7Prr5aSBfeN3ytmRl0shXUOpvkwfUVM6TTZ92yNt4gR
	2qFdoildZeHNf8KKn1H3C2cg2FKGoDVJDZWe/RqeqytJbCGhpXMeLWSfXC3TUZc1nvl0=
X-Gm-Gg: AZFdTZf2hp82YalH77thSN4i4jxnvYrvxwOphefESKp3ZvA1yBsBufTU1eYiL9mGxjt
	6Khekth6RYZZ0w0dNwrt95tBbXPbMVFN44QAS7EbX5LBufGhipXPrdRlRLaCV9QimxeidJZMUon
	oNQuOi6bRCFHtvvS6AICwbuKuVbDAkGW3OeY5LbtqwSAy0C1ulb79YOWbkvTKJ7C/VqlCcP9D9D
	krSM2EEtGSsWTJn0sebn/voeI3LqJh3CQQ2PobOgShxqw7VflcMAC52CGnXHCb0luWP1yZu1YgN
	6w6LO8Y0WKqqex+7MtpjPIVgM2K0sUiqdMBiz59MXj+pGJlnlfNT/aJHbbczpqhwR2v9unr68zz
	3lWa1zhodaq8AJ0Lr+9C7aHwIUDpNczPqtvtVj5Tiv/PiwPPzswsosXaO9a1TT2x2
X-Received: by 2002:a67:e118:0:b0:7bf:8ec:4996 with SMTP id ada2fe7eead31-7dad6a16297mr2704320137.20.1796383918940;
        Fri, 04 Dec 2026 03:31:58 -0800 (PST)
X-Received: by 2002:a67:e118:0:b0:7bf:8ec:4996 with SMTP id ada2fe7eead31-7dad6a16297mr2704297137.20.1796383918460;
        Fri, 04 Dec 2026 03:31:58 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:57 -0800 (PST)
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
Subject: [PATCH v5 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback
Date: Fri,  4 Dec 2026 11:31:00 +0000
Message-ID: <20261204113101.1141644-25-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: bvsbEZSaQR8LJAK4l9v56uHzOjqbrSjY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX0JKShi5svnbz
 DKifZm22pKV5emObGjYgmVz6ba0PFO3n4hFQpl8wCo+J4SrI79xCONcpUXNWl3JpuKoc9kW1fXN
 KAaEhzeQtAJmasfGsTafqLO4/l3HthA=
X-Authority-Analysis: v=2.4 cv=PtEG/AM3 c=1 sm=1 tr=0 ts=6b12a4af cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=1BEd9In6Z6Z53C4sQqAA:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: bvsbEZSaQR8LJAK4l9v56uHzOjqbrSjY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX33VkePDGnhxK
 2+xjY+4VHfXnM0RQzFZyyac8a4mWB80Lmisj08WFS3Dyu1VHXQj8vw8gbmlvC+3ftiDT8TPT81U
 P12sQD6k71j1H1FhC7zAsVovmvWNVHoOBtv8KAKOdB22vMC2HtIRosFylF7ERCLO0gn2SIHv541
 wHEiXIRpQP/czPnURtNilO7FmO5C74qmxr5neuClMTF+8hoVRZZbJi5Z6m+/LMaQkrCuqeKYObJ
 BuzYb1EK9AoFjdoqQFRuxILVvBWdpvcrH+a5k0l4gM2C0uGHCDd30GBH2foxdIUB0nkjJ2PLgn/
 ra85YUbjF56AsGGbEJqgCOiekxpFhYGF7MNmkGT2m3JLKJNMa58tqV7gInHZJWGDkb12vPwpvew
 nY077XY/vFraro6+ImB36040x+siY7HlOjyPWQWML6XRRaC6E84YaWsMlDx2ob64NuM8+Rp6sKI
 HaPMBrFjayOItWyjaUQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The VI sense master ports (10 and 11) are picked up from the VISENSE
slot of the per-speaker qcom,port-mapping, which differs from the
mahua-t14s Gen 7 layout (12/13).

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi   | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
index 93c7e3a02041..2242bbe59d94 100644
--- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
@@ -478,7 +478,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>, <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 10>, <&swr0 11>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -1340,7 +1344,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
@@ -1352,7 +1356,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
-- 
2.53.0

