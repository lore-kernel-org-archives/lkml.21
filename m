Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408262;
	b=o7Qg7Pqo0QxjZ3LuXwJBT6sLz9JJachY7J+SaTLSgWU8CQ+IPqUel2JnU2pldRZXYiWx
	 RxFd5VhbopMZ61ifPvAfgbNubY6xVBoPPmPShFDZyPVR9L0Ml7x0X6E+kQDPn4n1mjYlM
	 rNdouQTAibJ0CcaL8IGIrRswei9875siBPAnUe01GZ1bs3NJW5/98CzJg4yf20w6SYxvO
	 KPwx6xcETzcThyM3VhHQRbkAJoVpa7kHjWGXZrmLARqcQ99YQBFHf1T0J6VqYfQFhtoPp
	 +Mj1F4PF52QsyxkoVUb7BTo2y1xbFSKc2Tqg9mX8xOXl5CNshhF4maiiY6ZZ7BKqhXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408262;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
	b=fqapJvqYYQw2n6pV0Mmf6CKuFhdfGCAQxwjA0jpLqPY5jtwYuhnlvpWsyFnwLsZkr7tp
	 GgP6l1PVyFfqA8EYH7ueqqAEmL60LpUyWriAaxjjUOKWPaHN90/0MxQYOqDGL8MVH9BQV
	 e/zwtxyCKk/HvXCixsYToMF7rz/lDcHQLpMCAl2b7I3muouHUqeo0xrzYz95Ng+QOMvLq
	 awzs0G8Ea1FqOmGj5Eabx+g9xq8KZ7Ay7NKe4AGGJacVEFOs8MRPqDh15NmZG5dz/FNi2
	 CTUArs3TRk6tH9mzU7uonPem2tKh3K5I0Ud279n6AkFOIZqyHsPSfcZ4JYGfBtB6XFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CE1xhZJX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fqt5ZCH4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD3E606C057
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD3E606C057
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CE1xhZJX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fqt5ZCH4
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7schf2095458
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jGkkTM3LLt/
	pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=; b=CE1xhZJX1n92xjjc9X1hxT832+b
	+tIW3cLf0CrWhwERttUUm1rt/A2hytloNrL5+MT8GQ7g7QS7BL7iz1T8QQeI2ptS
	JzY5srdeFuHzMpmBwdM3zlU/meCq6Zl6//CWVqXeyIVloer9py8GnngvLKj1w0zv
	EcHmQK5mnF3UuLwURu5q0O2g2rQIhd4al01nzadVBVZjCB9MHPsxsSMRQqI6vWBv
	aGNGWG1ISjSnQbvbhJHaBTyW7O7LC6EoOiZKUwaSD+pAAr6mpUIUYZSoMq20Y3Fo
	S6STqqdvWo/fi5cFIypfQhtdsmHyVUxGQgnVLEpfLM49DfHfsEM7gZOVx1Q==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4bb88-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:21 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f040f23d0dso576521e0c.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408261; x=1798013061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=fqt5ZCH4RCYXfdbVLWIKOWgM1kR5z8P0NSSmfKWxInrKU2DGoTq4LIs4gxVey46GhL
         aukl8USCnzdvGC6SI52jJDSFPaHSHzcbW/jGSi3diSEoTgMxfFrvywqdrMQmFQt+iYsm
         n7PP25tOB+hoJWttAzf/+LWw7RZB7N22dsSC4g59qeCf7aiBjC6WHN+k8lrkf24Spjru
         2d/TpvquRxErBTIcSp5qzW7F2toF7bxp9UfDc6WCqjXvCRtmSEQVK4iSBPU6mK1fcolc
         6U0ygk0SoSIHXNbFzf1NnkUH6lsn8q0SmupiJrvvSX4OBJG5C6aEsi0NAnlVy8RIJ7K9
         HGeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408261; x=1798013061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=FJTupniAc3pplWIMdYv6nvoZiNUIwjq8gd1DFq8+XBI0gi2HixkTwi97N+2+9du4hZ
         T2cNjQMFaGwwRFMgV8HOyROIjUnh3fTXNDV1A8pxDo3GrKcpX1QFYs1HBVkvacRDIqc+
         T5WxlFAGe1rHtRlDvx8XJGX3DKLbWPXJPfreGCzs0h98U14C0hDaknGlqIhD5PlH9Fd1
         G5xBss8Vph4CETXDNuOslUwxNN/3wKRn6jWRmJxjX8fKJNaaHv+7szXWclh5cfwj6C/j
         vgexpnEDtWgM5xW+HP7yWwgg3OKIrQfmAP+X/JIAZgi2g+wvjxCbvtv6S6tADin8FOgm
         5xrQ==
X-Forwarded-Encrypted: i=1; AL+hErFoDxYC6rNQS2lVNXsfup3UxC/IztgJFW64a6QNOvqxshla+NXjt/A13iydT93oqMhV895DvGUJM13cvdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjpAYqzR+5291NusO0KRUFniyHNBl8/bvqGjms9yFF/6TsnuHh
	/z+c13U09i+8cY2dnyqLUD4E9JajpDzVkWa1M3HoQTqO02JyxeKvcIdpS6Ms7m9mfIKbF/qrMHx
	Eq1Ad283Wm3ercQMOgwbpsmvaOjV83melEtMz2PQzY8g55KthH4oVtrh4PL5XHhxE/Rw=
X-Gm-Gg: AZFdTZcRXKDboNB8JJO4wCxCpHCqTVEaxEUdUkPkqS1wOMEAwj4VMaWlG1pFaH/lK59
	xIhgxAWRBGXIWQ27KZVz1ROWELZCh/vSKwAZmm1YeNngwcoZTOgJhb209fjWZA/ODDGWeYsDMwb
	BnVPQay0kVFwqr7y8fGvtiL8LPC933/xDQQb+wYV6kijTFCKvnFUaR6A86ixyds4Tx0d9YsAu8+
	yBuDHeVbp/c469CfCFjQumpbFplicVoUlLBZ35yFUY9qsZ3oI4wqphIOYLIRqS99L9vxv0qbtNk
	XqKI4k0dzjAZq3e5vNtdl3ifm96kymDeyD3Z8MxOeP2ryEmw9a+T6a7ZN0ck8cYdXI0r59gm62U
	p1GysWgwyfBWffIqIDoblvk9y2pDTpRFWZx8xIFS7fWQENz+N2u4DEWkIkPxD93waTNAyE/FZcn
	0=
X-Received: by 2002:a05:6102:508f:b0:7db:30a6:d8ab with SMTP id ada2fe7eead31-7dbd03a74eamr825177137.35.1797408260301;
        Wed, 16 Dec 2026 00:04:20 -0800 (PST)
X-Received: by 2002:a05:6102:508f:b0:7db:30a6:d8ab with SMTP id ada2fe7eead31-7dbd03a74eamr825163137.35.1797408259799;
        Wed, 16 Dec 2026 00:04:19 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:19 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v6 24/25] arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
Date: Wed, 16 Dec 2026 08:03:22 +0000
Message-ID: <20261216080323.19893-25-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX8GsCVlfPTsv/
 ZPwGoyUTYn7y+galHFf8t24GGSNl6+htbg60A2EOTejsOufhDLaN2vO/iS+A2nKh32rw6+CamVz
 Q2WTZHi0THH7WkyTPPjsYcZYjWBkRkA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX5KrQBpX7ZMGQ
 Nxw7I2fXQ62pbxX8kkYDAcDWdrDZwWJxFpNAZRmqaOcnQErOJh6GQaDBTI4ENx5KkeEXrE47X/6
 Uk/7veEkA139W/WcKOvrLFFU9pqda4ezDRXaZKCsYmgMXlUketUX2EdldScUrUiU71tDD9nubu2
 BfSdA8JxCX8jH4HhsyVofWj2dpAFESHckz3LHWETXVRdCbjLzN8UN6EgExWicI0ubR3Ezi1lkC9
 HEzYlnz5ih90CHG+/Y1kXWEoqDtx2HwIbKwBdek+OAG/XoffktGsHbJIocH8mXJmB2jT044Jhtz
 UV44cbWTVSZytUC+NHjPkLdzEIr+a8M2AGVi5h9fczTJv6bR0QPPTW+rWRaZE6spVr34qFWbjH6
 2fGYGI/JPD/SRNaV4RaI83RDPbDnhTEm9hc9YS3M7+KZeuA8FACT1KGlyyH/OiAWbvIdur6DqCO
 MCPVqADgyZErfGuZyng==
X-Proofpoint-ORIG-GUID: mdhWzPMNcxnnmjBJvCCjzXYE29w02ytO
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b224605 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-GUID: mdhWzPMNcxnnmjBJvCCjzXYE29w02ytO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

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

