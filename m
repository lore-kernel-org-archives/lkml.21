Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576056;
	b=F7/kC4eTaRMHkXXKD/R6JGUIEHsaAUZnznW/H8dbNKe/pQhKBRueeOYUKkxiBvRydhN5
	 8LhPd+Igh1BE8zFOiSwNwpLQISNXcOpJufsMgnXoomdxA1ohjHonjqv0jopZto2OHIIqF
	 LLR1nwDyaPI7edPFqTFHP6MLO2T/nebMVvNOtWq0p0cLOydrRJNTDZ7+qFI+AZGyIiwS9
	 uAQjEN6T47LwFstgkWp7mhSg153Wokpy3KtmRLzks4prM5f8snARcudcwh89GuhluENEB
	 wyL+FdSbl5yb9v9XpKfGoPOy8dAh95uN5cw/Hre5t2jSFqrVwF0w9RH1JCes6jPdpuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576056;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b0+R3JuIMhw2dlzS+TpMlvBM6PjUqA2Mo47Ev9rHjjM=;
	b=aKHRWti8ww/M/ZnpjdH45CNo6KEmabWPQS3J7ksdAXR+NLXxUD/DhPn6GFlwzXzga/Dd
	 eF4fpDBQuUUSpiWjLmc2mr1BhXFGglX4xIi7bXzoiDmlmluauh31vyHryoQmm6+XZgfs2
	 KQEB1F5onkNKjLU8Nsxb28bbj/+jEid52E544sSFUssASCQBD4k6m1OpIxYKliecec5DD
	 MH5KCMHqjJXe1aierhdM2g/RD+cUClYiIRq7oKx6EQCqx1hFwx8+Q2wa+ZxQz0ZMXR+JL
	 I8Eh8uOmPPaFfRzFc/3voSKNI2ok5JCOX19qkTIVo8Ed5suDDfwBSlmCOt4ow4i3PdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YnyVF4LH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Jt79/AZt";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FACE606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FACE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YnyVF4LH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jt79/AZt
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bOoS1483496
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:40:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=b0+R3JuIMhw2dlzS+TpMlv
	BM6PjUqA2Mo47Ev9rHjjM=; b=YnyVF4LHUMB5DCwNHnBsVaEWjKnI4bntE/JjaO
	zolyRcWuUOmzE3zrKGvoB2mlhrMnffG8Sr1sLInqWOnJpKmPSY+iBK5ceTDbQXhN
	7WD1zPenMKCIvqp2Ojj9eIxcE24HMiG88AYHU553zPggPt4rjBcwKvfUiWCVWZ2R
	fqd5CqURoJmqYxsgoeaHbJm0CvghKbxXZkL1xFemtLxqua+BNaPDswsf4IZxPXoe
	3oJXSQ26qV4HNj0HpZUpqzzLVV8Td7UOmbitM/LCExqnWfnagldvL+dtie2qJijd
	tfYKD6HsvZ84wXvB5CoqHeha/uyC5CHTznjAdIZa/F981/OA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aa9bu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:40:55 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd65070d3feso304525a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576054; x=1798180854; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b0+R3JuIMhw2dlzS+TpMlvBM6PjUqA2Mo47Ev9rHjjM=;
        b=Jt79/AZtFKKZsFs76rykgiwDJmbnMmI259OqiC29TBW1bHLrHW/ubj5ypAZQMb5kZw
         vDA3sLPoWXHqjEFSEXvdxr+5og9xZKnB4CUTfYwbwfYN6oIvBSadbnHs6CqUHhHSPf1g
         Io/nZWeCDnr/jwoT6N+0n1Qdeq8dPrcBWk8n3SCkNII0pj+qcFSOLwmqhVpSvpWQ2Z0k
         9f9oqS5wik0oUo2g0qf1clULjUTGD7ymWDifVa4WKWEA2Mcb53JXwlyszodlJV/uCDZw
         xVR0N66q1ZzcR2aIOefSGWXZ/I7NuJjYMb5OFK5mnBopCIu3So/yZi3zPt/aiOC/YIE0
         xL2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576054; x=1798180854;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b0+R3JuIMhw2dlzS+TpMlvBM6PjUqA2Mo47Ev9rHjjM=;
        b=UkR3hpU8/D4uJw9AQa/jy752SLC15efWAdbuGAAfihyWNIMZIVFzOgf8barnzBXNc5
         gJVHEdJ7eGy9fXdIQqQXwImGQb4gf+40j363LOsOOaNEWfOmL/KP7TA843V62lhDuni7
         FJWfpez4u0t37aYFGG/xAnYHEZZmKATiFtXwIcZSSPW0mtWHdrulOI5GuNYC8F1r3o1s
         j9MjapAEXAtl3z69LB9Fw4CsQp7HN7c231fVld9++wAK7NOOmJAW/9izhaQYOWOWYrsy
         /sJXQGKMv0VoPylxLlJCADJg0XCw29ruC9Lv6pAsehYRL1Oi4uLWB/zGnNxFPwcszKZt
         +f2A==
X-Forwarded-Encrypted: i=1; AL+hErFXKUAGKSZzTWTkNlNfCLvuVDJoCnZZ3ln4amu8bSdznMBK2h6opJYskBNIDUP6cKcTN2BocGlF2oPm6Fo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE67gu8897vRtk1KPze98ML5Zx7ri2zugLr1oI5nn9rZCyS8QMN
	DrNaYTZb0vhagaM/I0JZRazB/cuFo/Q78ok3EvHJ+SA5cY93sSiH17N6mqTuhugFXiCpj+uFbPR
	ybpGastr9YtftJBToh7DN0nrN+AXA2aOgpX1XsxuWhaH8XR6snvSB54bNpSpZ7F2y04o=
X-Gm-Gg: AZFdTZckSmoYwG7bobn7k6SPqr/vKvmZ4mzKz+K9gEoRt4xOMxvJHivd9qdqthasCDW
	XlVXLBZsSNBauTrpxK2En0rm8CLnzQx8XlcmGhzk3ZGj/oK8gyJRqSPWh4V3gisPuHsTOONcqIY
	ArS2CIgKyb6m7cAu/e0Jcx2R1MPDkr0x2tR8oxG4ikKKfX4FkJUGbV7CaxJvNctgU4OBlGelbU4
	8RtIpQdJo0MybZZMAsL1WazM7E85EbNgjaWu6UYfIykQ1TWxsfguanFgKHvZCAGx3xkfgh6dRev
	f5ND0yfdMtdOUI6ShZdaNJWe8njr9rkJA6UZdObJAez7obaCR5wvhbg1OfB1i8g8uoKnkvlpqAp
	WPdmfhIR1ok83Obwy+k1aULhei+I1RjD1u9YwBr/lBZzUXtMBVZD6WYJtryW7Ag6AVB6Q6isJPS
	CZMe5Gp6Y1ijNhg18=
X-Received: by 2002:a05:6a00:3695:b0:8b9:3df3:5106 with SMTP id d2e1a72fcca58-8f185bc2257mr3592160b3a.7.1797576054092;
        Thu, 17 Dec 2026 22:40:54 -0800 (PST)
X-Received: by 2002:a05:6a00:3695:b0:8b9:3df3:5106 with SMTP id d2e1a72fcca58-8f185bc2257mr3592148b3a.7.1797576053630;
        Thu, 17 Dec 2026 22:40:53 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm9779152b3a.34.2026.12.17.22.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:40:53 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: Add IMX577 support for Monaco
 Arduino Monza
Date: Fri, 18 Dec 2026 12:10:30 +0530
Message-Id: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAF7VJGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3dz8vKrE+OLUvOL8Il1zS0vDJEOTxCTzRDMloJaCotS0zAqwcdG
 xtbUAQPsF+F4AAAA=
X-Change-ID: 20261218-monza_sensor-7991b14ab7a6
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797576047; l=1212;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=UL40kB6F51D7y/OzGj+7zS6a0Zl7naW7MQC0Wdx8UeY=;
 b=eO+vGz19zQOagYXOypZKMkzhiiv3uLOaVelYpnu+Ewvz7QwpIcjdRqnO7a4FbSqXajdLrdNH9
 8WgfVe5YcRVBlzhyWPOBtcLS3YvjrleAKXisJMw/z10fHMf7Hz/p20c
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24d577 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=AIaEhjwAKverxwsRFK4A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX0yGE1hP3v6ja
 tKB7feCIcvI5m5rZhjZuzHuL3Q94JZNUnkAWolWdmH1Mq+SvW6CIkAqcNVmuqWBejkeM1UF0Pcv
 +lQWzrbsR+7TspnyYoXNxrrfGi8KKAQ=
X-Proofpoint-GUID: 7L-LqtgxS6x-hEkgGLLQelLhFLNjjd_z
X-Proofpoint-ORIG-GUID: 7L-LqtgxS6x-hEkgGLLQelLhFLNjjd_z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX0OytyTd2zMsC
 QKMGQ1X8B2pQKJllaJH3KMzxCa/s7HziPIZnVB2cZ1NawVCyKmXJ6UPgDipIIdUcDub/a7+h/9c
 NTgqs3oaaRiKAp3qxHq/HJ7Tb8E/4GrrpN5MKHjJxqwfpjQDdCodTw5dQXE/Wc4f4nvOGuFYRtc
 BMYw2ol05W8lVcLv0PwRuKjTRFBIhWs8EjpUg13JMYgRed3tfEaI8Im4IYWsFdEsdlLOUmqFkcU
 62+CO7bj7uGxTB6m1dJTIP/YGs2NKrO9wIVtHOAgheC9lvMWpYAPye+n0xZyGqXg8XWCJJItzIP
 WyTNd+6kK/qd43ArLfqnSn3jHV8i0XsWhflIC3X/PTiAf5NVVnMGSJJIkk4a/CBqjjhCdhAtVPL
 YDnp6mrkpZed0qGbL46vluBTNB42h5kucni+VU69+zT35OYQ3LQ7tOh4AHu/xXEVpvfr1CcDCU8
 2Yxwcf4sET+scOvHxhQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180026

Monaco Arduino Monza is based on the Qualcomm QCS8300 SoC and does not
include a camera sensor in its default configuration.

This series enables an optional IMX577 sensor via CSIPHY0 through a
device tree overlay. It also adds the board-level camera reset pinctrl
states for the three flat camera connectors.

The overlay was tested with an IMX577 module using libcamera:

  cam -c 1 --stream width=4056,height=3040,pixelformat=SRGGB10P --capture=30 --file

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
Nihal Kumar Gupta (2):
      arm64: dts: qcom: monaco-arduino-monza: Add camera reset pinctrl
      arm64: dts: qcom: monaco-arduino-monza-camera-imx577: Add DT overlay

 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 72 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts  | 21 +++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 4 files changed, 97 insertions(+), 1 deletion(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-monza_sensor-7991b14ab7a6

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

