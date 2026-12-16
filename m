Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408264;
	b=X9/ww2uJK93Xzg4mWJDGubgfxeupm/rYHfQApxdGYdbRqn18hr+T1Fvp7ThlR600haOz
	 B4sgcmr/MWpN5WHacq8XI3bOIpkl9vkzaZEGA1atNtzsfcI3TFG5yh9Qyjt8EB69vCU2o
	 smaG7H43ZhgxhEfvonFneMPrKzZq3mxDYi8qV91E/Zw0dxhZj5/JL+zM0pW5KG23lQCB3
	 iGqAYKbSVvyBRnF2a7pRElNdinoYdiGMPQnpfw79pqH4ONqgboMCfeXfuCb7I5sdDADt4
	 vkkND5Ap3NfmcMrSzakb7econoklYEkJBtVnxFVKCjchTd1V4JNVeBooW0QHEGPNbOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408264;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
	b=RG8jDFu+TC1EAr+atmTuDo5EMuo8xvRT+n5DPcIsvCrJ1ZzsjaGmAkI6RJc92Algcba/
	 XhOBzHrdWaDgIa7XFsL3X5CwtdzCnJpQrBbcgRcF4teJ0PGOrB9zzw+TP9NhvfWfK0JHx
	 QE7nJZ+Sn/VaSm9HmPKKgRm0pvQuMqEQNgHTdo1Vcea7i8QSAaPZblu53KfAnmVXZGzpy
	 NGoQJaqItHj2dmxy7JbrbxHos8ARQMh31BGa27v9tadyutarEOC7jgRmjyGxuwjgHNRms
	 L8oM0LDqUVyhFBGrejSTttATE4TLEH25C+M8hJCUvCIcD+TW0AmuDEfLKnINWxYJP9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j2xaxioi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkbtuPBe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5601606C06D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5601606C06D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j2xaxioi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkbtuPBe
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7cc4w088294
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JuorYAq5Coo
	e7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=; b=j2xaxioiWjMWmGEekMMEPmBNOyy
	ifWGNjUTX4JP3uS1PXshp2mDcYlq2Q665weYy8sGOplz4mSCPVdPp1h92vi0/vVD
	uTvn0XuGx1kr5UQrn5f/YcOYdX2FLliWjuFLBDUWQQ9paaKVKPQTM/wS4Zb73fgI
	4D3kcanD1dlCWJe4085tk9BWNmFy1/UY0sl/zG7IGerYMSC2Fba6tLB2tZTDzoSw
	qQXQGawXTsgFCnsIPH8tqifEpV07kmZ2svFjUujyUCkADgltaStBftGcgJdpGxzT
	12Bv5oMfJP+gPz/Ybv4JtO50dtQZvnnKXMldBPyTHeOCWKSMwSRnsJVKqmA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvjjjs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:22 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f17d4b7486so539713e0c.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408262; x=1798013062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=PkbtuPBerCPbLd0Vz5qco+8gUA65gWS26myQTbv+hutcTc/XanNagv0ND5Wc/ugESE
         nb+74Zkb+Jb/W+1cGt30aYvGN7CA4zWfI2kORkc6U6nsaeO9cmR6dpeKQ9Hdxfi25Fwz
         FJHU8E48yYcwaGtPovlI21Ig5b5FN/IKDvdxiCEZvLQf+FtMNhbJ92sjiUgfeMry2Vvm
         65zvkYOs6pLOevYxzzj87dmfnFIPtqyHVxZjCDrsMqhWZ9z4F9pi7MUKtiHUa0qN+tJ5
         Vwq6PX8u3hkNVMjaJNs7+RTTVC7wzJprehBSf/+89t85B5wXKqBwoNAu3jASOC5zCQHi
         8TQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408262; x=1798013062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=1PkXK+Sv9e+u3AU0PgkmXavalVHQA0Big7NA6wwt1jRKsnsPVddadtJK+ENWZvfZnh
         Bi3sVZrzJHGhHLI3NwvOKol0IRjqFf0sDpqSwj0bCDdfU/+/n4pMke+uSdzc2kwu3TW4
         jd4vMBkckahdGyRbQGu0O7yu8QoCdVclOvOs43DI1GwUjHs+X3wRxMgMpNkI/HaYJCyw
         iM2GMJoxmYhEk02X81hys9qSn1xsaCD2LpeHiUWmnjg0De91bz28emUfQe9W9FEIvnWH
         RU+BxldPoCNbJqBvMN4jIDR9FrGTu3CYbt67J9TUJ5DMGb05ldHasC9yddjBVKko/lYl
         QdTQ==
X-Forwarded-Encrypted: i=1; AL+hErFbGKybziIqIUjHShJ5wJ6Fd4+uMfQhA2LvQoEZkcVKr2ZF2ASsjW870/WQSG+J+TW0FrNb7cw5PY/miAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9dl8xgqtE0campmHlGYU0I7NRq0opWLYHSMSvrsHSnk1VVtUr
	Dd0kRtTkkUo5CbZTDr3DVs3ZrMl+g1fOm8rwSen9SZlqmzDIHYPWV2GTwqi0XFSOX+5jKGX8hlH
	7QLmYSl6Lu7+moq7Cyad9n6YykHWNbnZQTLIxQNgWkrVxsQ557h7Qe10ETTxSSUIzVyk=
X-Gm-Gg: AZFdTZcAZwNvc+Lk3mU8ZQuDT255eUhI1wGjSzYxnBi8Wl0ZGw1GCWp5uy9CuuF8Z/o
	wGhR5JSHibKRj7eAPhNNo4VpXHykkJlK9S8ZnqG+LNEYt0GchO8yZU18L9QqC+lnvd1AuscBTSt
	Hh49fGVEyrXdRatPE1Gb3PYC67i09+aO32LlA4qSMgpMGslSNXbyEEsX2U7d3sNAs9tIiMkyVJO
	iG+ILHvUMgar+upVBi/hbWaEMYhyShQq8HE8GChZZF1ys5UMNrpODKSnywo5KDMzQfjkR1yo2U8
	5QaTTk5wXMXTTuCVrac5utBfoIT30iPttLVIO3w6XbMc4ExGBKsIJ5DIAbmq69TPkjstvvKYZXL
	+lqN+q9hE6OzfyveEIsbHNNOo1dV8U8udFR6teD5zALrtd1ZatmYMpSfZDmfKwkDL33+BCDabmA
	c=
X-Received: by 2002:a05:6102:418e:b0:7db:2399:bf17 with SMTP id ada2fe7eead31-7dbd2521ca5mr521720137.10.1797408261766;
        Wed, 16 Dec 2026 00:04:21 -0800 (PST)
X-Received: by 2002:a05:6102:418e:b0:7db:2399:bf17 with SMTP id ada2fe7eead31-7dbd2521ca5mr521708137.10.1797408261286;
        Wed, 16 Dec 2026 00:04:21 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:20 -0800 (PST)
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
Subject: [PATCH v6 25/25] arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback
Date: Wed, 16 Dec 2026 08:03:23 +0000
Message-ID: <20261216080323.19893-26-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXzl8pL38XLkaL
 l+zZ4N5bj3arPOLWZ0FnKNIWPOLjyy7S7a8F51Tmrfeoiir5MVM0nnH2AR94XMuac+741QCIiBx
 iO0hrfnfv1sawrwfWlrR0Z33akJLpY8=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b224606 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=1BEd9In6Z6Z53C4sQqAA:9 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: dFIjV4xyxDfwmvS0CWQ8RkDh_tYvEFGY
X-Proofpoint-GUID: dFIjV4xyxDfwmvS0CWQ8RkDh_tYvEFGY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXz3cWfFmxY185
 LmkjMxyE7M6J4NY5KnaY9Ir4ML7YIqbeM3llKoICqDxZbbwYS63BcdmJ1xr2EoXASClem/VMnm+
 TkmBfnoo+e3CPHWYRbCeGLnKnNjjLGOTmHAvBIWhH6FqAJ72RcDTjSbmRkEJVpMJfE0H3JYsukI
 OZ9iifYhZVphTNIxJbRLw/H/Q44Jx/2DK2sT5uTq/oLo31jEVbEr5vuEzahmmyw5uhhjzN/7GWL
 zFeKcmaspw9fsC5+B1tDtQSlq78RT4Xh2l4h55xbTAH9FianaclYhDdwMvPp4JdSzi6uKs5fSMt
 WeoBq5cu5nCeL7CAVzgzMNXd7/2U9BVkBnOxADzek5VmS7LxqswYCD6RJd4Tx2EjkO9eO401QpV
 5rmLrB98/VcuG3sgjfN/I2uK+u5vYVCdgsIlk3iubbBtWcGKQjjQ2LQdsuEVs6isvT1klFQQHBS
 FSHCca+9C6xtjCMDYOg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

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

