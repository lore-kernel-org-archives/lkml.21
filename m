Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528656;
	b=HPYu9WVgD4WThSQIckTzUI17wAFyib1/OOWJpzbzTTZ/HBYVfV+q7AJzrU96ycKipeyp
	 N8VWNrVWNbXvpMSy6/jaEK/ubNnCS61k806Nw5AX+FtVipFrXPa7h5HpqIioLt5e0GyLH
	 8AqEatt8KngklPJa/6mcw9JLl09/TQ9BKId1K7VWSjeMrVnD+grE7AHJkxKMQwuLR3zbj
	 QA4UP//9+spcszncb3K8FapxMzMyT6WSSZz7MTQPozAktznQVeLQbfUf3RuPqReOOKVbI
	 +P+odaDy4ydhVL5mez9mmsATtVU88+R/Wyp7aiKLHO9FZbc1i+oHSNbbJQRSLVhN/6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BU1xw+5SzYBs1OVhWeYMugH4MvKYxs3Z085E4g77hVM=;
	b=h9IrQdmPJhM7rVK0sabD+sBpPYKSuZppmZKw7YQ8BC6By2kPYsz50Zo7zhar14o0xJkO
	 yQ3Vxt3+JlfhmF07oP8YAC4E+KHMoaPzRpGJCLoJZqkz3FEIdx18KwBdDn0fFBrime3Ni
	 ATs7cHr6P49tl7Pp+uo96CHaTqkTf75DmFnNDkDi5Oek5D5T1IOGiNbrexToaK94Jvab3
	 2seGKRtu2kZ8ZAfJJJE8BLaOIq1t8lVZOfydYFUEv4SARa0m/Jm7rhkRbLIpQLTIq+ZWG
	 3i8q2HB5GphjypefnXFwsKwEew+IfYQiNIvyjmFsJHHYM+UgsYkiy3KHIm+xJkELBHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VTtSzSi/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CBwMg19B;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B32606A69B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B32606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VTtSzSi/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CBwMg19B
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8VSS4068195
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:30:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BU1xw+5SzYBs1OVhWeYMugH4MvKYxs3Z085E4g77hVM=; b=VTtSzSi/bvfSiem+
	EsNUdm/CoEeKnIwmTd3TC3lNLQL8OChAf9GvVpWh8iBKuYfvaoKbnKDqoLNENHMq
	R8eWspDOSX3KIuMxOBTbTMsAuX+Not7q8AmoVrY1RCefhnuyyWpYuKfLHX8wU9kW
	Yful/2vaBbpPZBpS1uFZEGNbyfrBGK9gsN2/Ig5XnsPd3QdiQPJ1OW5UZAb72Pl/
	wXXfyDX4cSddGWwTu/UuNKqc+GXZ8vETIPDPZ6lGuqwGm6ABR9q0ApbqBKnmg66X
	mL6XOMMz/XgStaapcgQM0DRmUTDjIQR15bEQ+iHTJ8R8V8+ix2pJrWDa3+5xVYF6
	AdtWdg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yjfrt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:30:54 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9496ff065bcso150318285a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528653; x=1798133453; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BU1xw+5SzYBs1OVhWeYMugH4MvKYxs3Z085E4g77hVM=;
        b=CBwMg19BO3GfhIqWfDvzccjXekA82a7XOI+MC9CbJXbaK3X8J5Rr4tgOMM7jWH4E3Z
         kWQj53/bH9S7r7V1Qb3RUoiNCoEJ2bMwUumroshcNw9YZbEYpcTHFC0TeP/M9Zdp0aiQ
         dwOEeDJtfhHN2Eg5frHx+bOPUuFxk/UF9uxqqCdINQbKEv/6fZrNgR40eUlf4q7Kk5oO
         FTAahDq+ywffGhW+WYYo5ANJxC92m1VNDRpPIzxXE7xYlda1I4XPCHGS8RAxElk1h3Si
         e6iaUE4TYMncfkurc5sabYnE04KXPr2vURC11s7FS122aivXqfa912ab6uli26YN5ZKY
         3ykA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528653; x=1798133453;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BU1xw+5SzYBs1OVhWeYMugH4MvKYxs3Z085E4g77hVM=;
        b=ghBm+LS9EWQKE/nphSyAI/uKmPjZmA+F3GWvow18zYr8SNZIB8XNm5TA7cYW21fBAz
         3vOuZn0dxi8MGGZN3LmegN4eyR7QFoN8OKvja+vv8iA+ZbX+Fta5y6YwBGv2ZqoCACI+
         ThRnrLg/meUIJlGg8gSMTIqCavuMJz6d+JqGmZ8YByXt3qZq+JFflB423ofweY890DlL
         5x/gH7MwaJFaG20m3IUjhJLme6cbf8Z38CSLe8m+hRkrBcUU/rMRZlZCF9s5Zobhy6Bn
         S2BVD61fcQez+U94tNGI95bezSyJGn5aeqbXXoEAw7Huyw7E75POvZvFziJ2/kP2y++J
         nirg==
X-Forwarded-Encrypted: i=1; AL+hErFLk7+JS9Qs3/jdY+Zpx9Z8Qxx6+vDZmGqD4v9/Y+scT+Ey3I9C9o2zieDss/fJOfXgG8ktd2bYy0W03zc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYtcoX48EjxSG6l88dRqZ2iTrlH0smugktzOIS9cTAfwKdv/xy
	hfTqpIqcUehkM4LZxEwZINgJya7Sm/aF8yPhaUSOOe8GnwwxBegBfpEKERwWQMtqsbMAVFAA7+3
	oZ/KFsfl8v0qIuM9DZFe+FrccBBdfJMy8/5r2c4JcY3YituFxr4omXky4FTTzSi8Jp2E=
X-Gm-Gg: AZFdTZeeOG6wVvHjr6Qg30FsVVeyzNRUIs+ciTIjG953FfNEUPFxsnveIgBkmyq2T/T
	zap1/1bCln9wae6esrhDgvwOP1Em7+UIH39kV5QuKuevXIplJ/o0fL0lEwcW+s8v2TvhdxowAFo
	s6ELkHaE3o1QfsFFpUgzPGFhiauVDi/wTkrMiCI5AyJ4X5uWbDnA+flrIRGufXHO3wAhXSg+ZeR
	ByvUTlm0zXM0Plgo+u6YAb4kZ2HNryrsmniPyygMlaQjOaEKTFAzVXJ/P/ak9/uTfsgYeXtaxJ5
	r55FOClZclWIBy0ARpB924hjdHYSeUEg/9UvwV0f4vKqZ+GcRDeRVQYisldpVqt7Ik0eJsZp5RU
	XZ8OdwJHT/LABojzRyjKS/BeSneIynhUB95qlrjAZn2cK6PHJbf/xY0c5osgd6mo1cFN5VsNUR+
	aUTymQG8pwuxWyRn1C8ovIzKLZ5wdGGT675C4DRkrQy+Z+zhVmZGwgWQkyIXZfarWNW8s6hvlj
X-Received: by 2002:a05:620a:2412:20b0:946:1219:89ee with SMTP id af79cd13be357-94f128b94d2mr341467385a.45.1797528653443;
        Thu, 17 Dec 2026 09:30:53 -0800 (PST)
X-Received: by 2002:a05:620a:2412:20b0:946:1219:89ee with SMTP id af79cd13be357-94f128b94d2mr341460285a.45.1797528652818;
        Thu, 17 Dec 2026 09:30:52 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc247a5a84sm2717321fa.7.2026.12.17.09.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:30:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:30:13 +0200
Subject: [PATCH v3 4/4] arm64: dts: qcom: shikra: Trigger the uart2 wakeup
 IRQ on a falling edge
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
Message-Id: <20261217-rb2-bt-fix-v3-4-e7cffd2cbdb8@oss.qualcomm.com>
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1098;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=I0cz36hWXZV8k6n+yzI/Ra7v72qj7cO2Xc1EjH34KOA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJBw/uIyUlAp7bejA5rJFjtHJ9y0reVlqVXXF+
 kzdu4ZFGFSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQcPwAKCRCLPIo+Aiko
 1a8UB/95eLRgytE0apVVUAeot5jjhm4mfJaw8Y533SOaTBv/98kRWHHxfZKz6czfj/oANiG4Nh8
 +V7MzSrSo1FI1c/PHZ/2fdWSBP5LbWL+0TdujExmLe9x8TIf+cs3s6rRkTZpOr8eV6Weq7xEJq3
 EP9ukjmGnXLpnMPD9OnzjNEJYPDGXtI1jp10nf8DyrcMH4PlO4QrsfduOkLjGQJ2fSomAbVPGm6
 HRzkN8WAq6VUUF/HaFAKpaPwlFMEdYJn+jEUqUmzhmeTmg8ukk5OY6SYMhuaf97bP4wvfPLQK4o
 vy56nE85SUj4MH8JoAb3Y7t7pmGmKfgcE2wAyM/dma/j2GrN
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b241c4e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=Je-HSj1cPlR2RAhmBNEA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX17uNdUKF80LB
 g5YYd01wTkIEJQBOAQ223ouOr562iIt2sUtMbk9/Gg6YCiJmjZELh7+uNCkCg5YpwdSdYucSD2T
 +NzrDowgGNtGLHW9QF01SYosDErD1DE=
X-Proofpoint-ORIG-GUID: 2MqbIOE8qaODGfs_MDxYoXHEgzjzR8wu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfXxXH/tglvgcfw
 fT0tK4jBcIJTaQFfxm8fL/Xwo2ofSMK0ohINDZTLvj970ETtafd0eW22XM7QEAUJgu4D9rzww5l
 HINd2MyCwV75zys1aewNs+9hzqlRe8q8AyWC1Gm7YXoEKemxLS4DrnC7dHfIqnG2AJ8NHr9PIna
 zA/tJnqCinRGh5rGdNgw8Zcl0uCUCVHQEQ9hNznZYzIUXq47D+1JMrR9rKFr9i20KRgdH80vG9E
 vuRI9EQujUv+CgMn46XPK+rOGgqTLerfKSZFlfh0lcBOwAAZNlLWTAcc7otLfJPDwE98Qpc76nB
 M+U2MID++FU4YkPVwyEA1GO7WD5VFFvnM/MvDiPzdlPo6BV22EAlXH69MbGnoOatv1TvwPqRDeD
 4Rmgpt2+J1g3VRgu2J+zeD0qkK83tH8ZhzJ/E/wFEZoaGwPjNp8iK5X4JBfrZL0whSbcdnQRoLE
 JeLEMpxlQt6htuS/gLw==
X-Proofpoint-GUID: 2MqbIOE8qaODGfs_MDxYoXHEgzjzR8wu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170069

The uart2 wakeup IRQ is level high, but RX idles high, so the IRQ would
fire continuously whenever it is enabled, waking the port as soon as it
is runtime suspended.

Trigger it on the falling edge of the start bit, like all other Qualcomm
platforms using the GENI UART wakeup IRQ.

Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 96bde9296bdb..c301581faa7c 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -1731,7 +1731,7 @@ uart2: serial@4a88000 {
 				reg = <0x0 0x04a88000 0x0 0x4000>;
 
 				interrupts-extended = <&intc GIC_SPI 529 IRQ_TYPE_LEVEL_HIGH 0>,
-						      <&tlmm 9 IRQ_TYPE_LEVEL_HIGH>;
+						      <&tlmm 9 IRQ_TYPE_EDGE_FALLING>;
 
 				clocks = <&gcc GCC_QUPV3_WRAP0_S2_CLK>;
 				clock-names = "se";

-- 
2.47.3

