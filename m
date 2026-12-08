Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758209;
	b=x8bXySvWToKcc5tlVosSTZqhl2DXDR2EZ7m0nI0P51LeYPJNMTcTsE4WyWIs7d8QKvY0
	 CNTRFXzFSauh52jDmKtI9dNvIPNsyDOVnjLjjTOaeDcUZH4CCyPyWHv5AMyIKrLSqfwmX
	 4D93xF6sY7JyPBOAXyGF3dF04K1+pR8Ix0I2G6osP7dLGKsFB0b4uo9yd7wjV6KE0+IDJ
	 45W7srYGcVZr7arJrLmzxP2wPsoT/1AG2fFUOEDHMFKv/SpssezzCgEJ6LICbOD5z4elC
	 VCvVH+UgUsADHr5XpTjeQ5sS3SIgH1knWwRTouWQUZrG7bCaLUGtBrutfU9tY2Acm7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=I/OJpCCbEdDKRUqtWibckbXRqMlm8k2EYSbWukegLno=;
	b=nxO+awJhWhnxEhgwQrFZCLzHwhksNrwlevKNInGDE4IdyUg36Ez2cElQdfsgxMRJsy2t
	 UrJHHakABiV0FgNYEdZpfwFK9SZnNQ06nJRg5AAqaUQkK98lVRhrgTk2vAnnEm31Bajdn
	 cdCT9U0LDqNXf3K7V1OVWh5WWMCPQN58/u26vs5CfutTfxB83Wlt7MDkgDLI1B+AahNbK
	 JOXIsOxexGAsXUsmh4/lvtEWC8x/KtmY434Ym8CzLp/M0fDsA7eFN3UveFJUMEsEkQwht
	 wiWZElQIQCZZ8DUGBQZgo/ovxCM+P15R7S97LedQaPShfDJsgFuwjaNN6hmkYjM2JMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fv+AYvZi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZaqUz/KI";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD3960A2606
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD3960A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fv+AYvZi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZaqUz/KI
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqQeM2541450
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 19:30:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I/OJpCCbEdDKRUqtWibckbXRqMlm8k2EYSbWukegLno=; b=Fv+AYvZi1304M1P9
	qtsZrGTzwZELqRUgF3ZOG4sry0cB1VKWGJbtyccs3nEP7mRs4yW2+X61QjA1tALI
	WblwN89H0SYyVg2hSuehFOcjFX/bwgldlupkjXcu9JVDOHHMc9KIGfXOee/49Rxr
	m+yPnNRvH/1rGTQWxb5laT/EV+HjDb0WX1GWUubeCPspwImHFUUdF4oeVLqhGwHD
	Xlt9snEe7LOuSFSqRSQ+kmQYuWAu5QB+JAUGHC2o8krgl61uTiDo6XbycheeqI/1
	Z2Lq7eKjwlVmATGII5kxW+PZLKolQGQ8A0A4CInj84+yYOqTPAh4Xx3lRt+5MMaM
	KJWPwA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv069b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:30:08 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99b8fbf29a9so22400241.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758208; x=1797363008; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I/OJpCCbEdDKRUqtWibckbXRqMlm8k2EYSbWukegLno=;
        b=ZaqUz/KI8eN4U7CAKAnTjKctXHFUkum13wIMMviRwnS3vpzZGsFC7W0oqJfksEyMMe
         d7ScDzEts2PbRSbk/NVjWYg9BzNRk5eEgVDIYBY4J0gbBWrL8xXYalpZiy73F+1EnU82
         POYlOpOA+MCRLUletzXCzAgM7GtWaTbBbZLcr9r9tlnoOR7JWy+jR4NLAxYVvYvRdlRm
         QGSeTykVWjqXpC5XwHNhiFSRRDfhHg017tt+m8gXLnykUxAFLxQQzNkwquR6pQJ3SKrE
         Rm1mwxGphghASM91TeBDfKPope90OIo5kt5e7wklx/FDkLMNiiUkFR+jA3TgjhPzsD5Y
         8KJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758208; x=1797363008;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I/OJpCCbEdDKRUqtWibckbXRqMlm8k2EYSbWukegLno=;
        b=FibWBiNoqkbXRcT/duQ+M4f1p3bxMNpCSfCsKqRth9U22EDvZE4QiqOhuqSwm27NHj
         KZleUTmgF5+hTVBurcO6gniqoIVeGFSEH8VvQAXDo34AFiolZrPVXvVm+PC1nhL9uX66
         gYWx1k+mh+hNJzy6rGKs0g2RTLgJO+Gi9Gspj/S1iGck60KeFE1ck9pFEIJJuVBvyq3l
         C/bPGJacFL0PFSZIbRGM0HI2gTSrUQI/lmdFbJ2XryuW8Crgrgy8M5k474p/8jmW/2Bg
         8Sn+el80//mvSdgZe6nsQh6WjGGFGtoN7WYZ7zvj7YNjp489xGnV3dkXZmaGL0KS97bi
         5DNA==
X-Forwarded-Encrypted: i=1; AL+hErEj/XVDRuXBdzXeHF1PmGJW3sum6E2Iw5xsygaLvhikn5EWJDhhV6MLuRH+2ImNjUPjb8CV1GqaLQAoCjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE19VsTJtGUtIEcOkML71fXjxt9Ir7iam7vOn+VhYNEq2KiEdW9
	Ezde0nlWhBzkrRSjwGhvvQ7Odle0xppQACcWbh2MOVqgNouLdA7+jFoqsX3LkRCk+uLoA69H+J2
	dfw8Se4aCi79e4RL5++9lAM6LruGLInaQSSo1IMv/y4g9zCDVGZNJyfynyOxYOUZipgw=
X-Gm-Gg: AZFdTZd3MucgboyfiNiGxNzWz23cu6bOnXKOpSfDJIbUHKeXfcAoBVrJCdT9dzypUYh
	ePoMBwFgXZcNaXXPODaYiEXiHHKy9Qv4XRp1dEHULoLGcuv8MFLbXNbmPgNjWkpTXWRoGWAJ6CR
	jZD8VxZBc7nSISpXUU2cFI983R4Sel/FzPqAYMijXBYSqZnIrI/oJ3uyfQ2C6IqZeeNEpWYCZpj
	OOHrl6kQbaBRQo76s8DmUcU8COeQNNu87pCQiDaqdyegfcbSfDbQL8dZyokkaFgBCW33wy9csoN
	0U7SYVQndZT097RDV3i/IB8PG1xQ9XAYTQBOGh70XAySbbBwnaN0R34rlj6QDsYgSxW/6OgHVhd
	/7XLgwDtV7S7ErD+lQ6gZhMCZibXNRjYP1TRbIYXf+tPRFqPo1vEjZMhC
X-Received: by 2002:a05:6102:5486:b0:7d2:7c63:5a0a with SMTP id ada2fe7eead31-7db49013b4amr152424137.23.1796758207055;
        Tue, 08 Dec 2026 11:30:07 -0800 (PST)
X-Received: by 2002:a05:6102:5486:b0:7d2:7c63:5a0a with SMTP id ada2fe7eead31-7db49013b4amr152345137.23.1796758206339;
        Tue, 08 Dec 2026 11:30:06 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm974050f8f.49.2026.12.08.11.30.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:30:05 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 21:29:49 +0200
Subject: [PATCH v3 3/4] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7:
 Sort the TLMM states by pin number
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
Message-Id: <20261208-t14s-gen7-ec-v3-3-1cd317a26c74@oss.qualcomm.com>
References: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
In-Reply-To: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        platform-driver-x86@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3992;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=s64uEwsPTfuN78GuhDAkzS+RoNqFFLjbmM91GsC7C2s=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGFqzw3juZh5SJjuFbhxciPKBP9AzJ/5JKHehY
 98haCFlyu+JAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxhaswAKCRAbX0TJAJUV
 VuD3D/4hsmhA8Px1gK7u9Um2MD30cCCvni58G+Zugo6TsIu1vQ9Aj3NCIbwdsMB07Tb+CFqNZcL
 0hjqTdwKgMsVoE7U1A/uf7JhKYtaMsVfl3muXBQ+zqL92qHzC6bCcTjQm87SDPNz1gQ7SLnBOo3
 GZdY1rzWFIErWgdRDhgSH/2oq5u1Goycs5rqNyi0GZIWitXS/bt1Rc7u25oZ8evHhYvVq/S/6hg
 ZCUzN3Awd/SpP4ciGY9/c/2YkGa5yBDKvuNDZVx3LJ2Dk1wjsHBaFJWKmyZtxW4XPMEgRgJKvJd
 cVWgpRmJ76W5clo5uA0cNwptr6lfHNGNf8CbrxfkzKLNTG49nNrlywKogjXve4i36zAYcpmZarU
 L/RoBFZ5wdGl6JBUNNVqzZDQvzu/jRG3mnswBhCdDb78CgXDR0dhtVTgdQYW0U2MO+i3GYQPl59
 Xplj9HI5BqZyrBOKkq/w+yUBgSrc/4ks1vNMqZbm3mfwX1GBIeint/Gg2uKp2vAROV/9CwkM3zQ
 vuVwwJAZ33DcrIvrLSRCMJ+kzkjM2/nj4nnP6xOd/aBjLJnf2CeKd4NySKP2AR30go0NL6APvNN
 HUku5LvZMHhRJBuh2uThoOYhi8SKTHi+Z47OoNAxBg6ThhkKhWNKOB1MsgyNHm/4al/9y9Q50y5
 dKayyMBpuAVRpIA==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: BFtLpgWJt7v5qB4jRzEmLoF09Nh9VA9d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX4ldHniUfbmtv
 Mh4RYh50ka03i2LC4BeOp9a4dI9OkzAPO76mtBUhwD4tyNkBc1PD3XTZCAaOHzw+2k9TcHsjBfd
 86E5oTrTzx4jKoJj69oOKft3k+rH70M4P5ATFnL9CRd2U4vspnAbVg8NRr5zC4FA1YZQlV1TVP6
 hJ9uczjWQZB4BgcvQkGXYY7xCZvYsD/sNzLcdDR0Nlxsi/mFLliFDYq6pD97WCW8udQVzwm8Hbi
 hOKApeYnb9xoq1TiMHZq5Te08vH3PSIOgBssqpcugx0tDSE0sc4wl089+KteAAxVIt2g/r70O2B
 JpWbXWy7kXEh2XrEeGKRBF35opUVxQ01bNcfN9nI3kqBtq5vYtqJQx3IaoF8RyL6quXpucWV10S
 LO/LvHJKqAc4wjxk3NSWEKxNx7tixU2AKT0NamF0TQGDOtQH488D58RDRk+jiCZGlhAjVqKzdPM
 oQoJt0Awv8+ix7zzeaA==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b185ac0 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=3GbjgAZf74ck63gajBsA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: BFtLpgWJt7v5qB4jRzEmLoF09Nh9VA9d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX/Pik9PrRwUBu
 gi09NvCaC/2CXvDeMZ2MDzOwiwxNWMS8ztT/uZuIKZmWDVU0tek6CG5cmzBBwf6Q9Wg5qPS6bbU
 mQqYjyMozC9vBvtsns+cWV7E0yY1kqo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080070

The TLMM pin states of the T14s Gen 7 are ordered by node name, while
Qualcomm board files order them by the GPIO they configure. Sort them
by pin number so that new states have an obvious place to go.

No functional change.

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 106 ++++++++++-----------
 1 file changed, 53 insertions(+), 53 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index b03b74ffcef9..c4b4eddf5e4e 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -866,6 +866,12 @@ &tlmm {
 			       <44 4>,  /* TPM */
 			       <139 1>; /* TZ trigger */
 
+	tpad_default: tpad-default-state {
+		pins = "gpio3";
+		function = "gpio";
+		bias-disable;
+	};
+
 	edp_bl_en: edp-bl-en-state {
 		pins = "gpio18";
 		function = "gpio";
@@ -880,6 +886,12 @@ edp_bl_reg_en: edp-bl-reg-en-state {
 		bias-disable;
 	};
 
+	kybd_default: kybd-default-state {
+		pins = "gpio67";
+		function = "gpio";
+		bias-disable;
+	};
+
 	edp_reg_en: edp-reg-en-state {
 		pins = "gpio70";
 		function = "gpio";
@@ -887,24 +899,32 @@ edp_reg_en: edp-reg-en-state {
 		bias-disable;
 	};
 
+	hall_int_n_default: hall-int-n-state {
+		pins = "gpio92";
+		function = "gpio";
+		bias-disable;
+	};
+
+	wcn_sw_en: wcn-sw-en-state {
+		pins = "gpio94";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	wcn_wlan_bt_en: wcn-wlan-bt-en-state {
+		pins = "gpio116", "gpio117";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	edp0_hpd_default: edp0-hpd-default-state {
 		pins = "gpio119";
 		function = "edp0_hot";
 		bias-disable;
 	};
 
-	hall_int_n_default: hall-int-n-state {
-		pins = "gpio92";
-		function = "gpio";
-		bias-disable;
-	};
-
-	kybd_default: kybd-default-state {
-		pins = "gpio67";
-		function = "gpio";
-		bias-disable;
-	};
-
 	hdmi_hpd_default: hdmi-hpd-default-state {
 		pins = "gpio126";
 		function = "usb2_dp";
@@ -934,29 +954,6 @@ wake-n-pins {
 		};
 	};
 
-	pcie5_default: pcie5-default-state {
-		clkreq-n-pins {
-			pins = "gpio153";
-			function = "pcie5_clk_req_n";
-			drive-strength = <2>;
-			bias-pull-up;
-		};
-
-		perst-n-pins {
-			pins = "gpio152";
-			function = "gpio";
-			drive-strength = <2>;
-			bias-disable;
-		};
-
-		wake-n-pins {
-			pins = "gpio154";
-			function = "gpio";
-			drive-strength = <2>;
-			bias-pull-up;
-		};
-	};
-
 	pcie6_default: pcie6-default-state {
 		clkreq-n-pins {
 			pins = "gpio150";
@@ -980,10 +977,27 @@ wake-n-pins {
 		};
 	};
 
-	tpad_default: tpad-default-state {
-		pins = "gpio3";
-		function = "gpio";
-		bias-disable;
+	pcie5_default: pcie5-default-state {
+		clkreq-n-pins {
+			pins = "gpio153";
+			function = "pcie5_clk_req_n";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		perst-n-pins {
+			pins = "gpio152";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		wake-n-pins {
+			pins = "gpio154";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
 	};
 
 	wcd_default: wcd-reset-n-active-state {
@@ -994,20 +1008,6 @@ wcd_default: wcd-reset-n-active-state {
 		output-low;
 	};
 
-	wcn_wlan_bt_en: wcn-wlan-bt-en-state {
-		pins = "gpio116", "gpio117";
-		function = "gpio";
-		drive-strength = <2>;
-		bias-disable;
-	};
-
-	wcn_sw_en: wcn-sw-en-state {
-		pins = "gpio94";
-		function = "gpio";
-		drive-strength = <2>;
-		bias-disable;
-	};
-
 	wwan_reg_en: wwan-reg-en-state {
 		pins = "gpio246";
 		function = "gpio";

-- 
2.54.0

