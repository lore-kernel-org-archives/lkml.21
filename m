Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023616;
	b=TjqLlT5ThWrWpow+1xC6pIkI2vaS2sUKpX73hxSGa0w7dmYaik73my1a/TlGaKkZFX5J
	 q/SzJPQVB0Ifm1JWzOEZxgWeUVqrfK7sEGnpzP7gAqo9nDmya8AO6SqC40y87A9osyngi
	 dsiaj/s3UrcqPw1wek+m8QLgt1meS6ZAx1IWOc+ISMKqK8aHHrYZZHnbyTsqzDrLnj9sR
	 S43eei0ZGBkdyLXcESZ1vtoA1Vl4LkQRklLd/OZi/6vhSLaorgmcMMaciL0HdVEz3j4cy
	 Jji8korHuXmd1qo7pC6WzIFL0Et5uxKQsRfsW13ipJzY53TDllQN1QiwcBHfSQYQtsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023616;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GtgtvDXjHa+3yBv9eGWp4j8hWZ72rOj3znKFfEND7bI=;
	b=4XEhTYMfQ9vZEb7Ivl4KI2TqxSV3tVFlA/VllpFYDymtUVD4QteOUXtxLHHqRS004i2p
	 QfRlSYVc4jFSJMBkHqYKPQwSFGtDaxlnny3CyxGEBnOZ8dHy9S3HoNW4W4vheQf0ZWoKL
	 c3H8iUUufBbdhsdjhHnYpZG49b1446UmJ/BwLoURPzDYHRHOKhzxgFBjvltSYCxS85rgt
	 sp5IttZtnCSMSUw0/Ln0gb652MOa4rzxJt+/lVJxDPVtQq7eFDaSGmemCEnbvSRMJX0ec
	 Z9aeEc1oNgt3PfaM2yV//dfl9xayrxHjmxaS2eJZQn+m/e4gVsqs+/gzwPPQXYeHK6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nzR3Toma;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gdlYNR0w;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72A8606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A72A8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nzR3Toma;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gdlYNR0w
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pHMa1864206
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:00:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=GtgtvDXjHa+3yBv9eGWp4j
	8hWZ72rOj3znKFfEND7bI=; b=nzR3TomaCq8i9Sm1aUzeFmOswoAx7d14rfJEGc
	SIhN9FYrhCl/AiW2f/1d6Hvv6fCP9ktzoJNSOhcXee0y7+w7i/iZwP489fsYGCCa
	PdykYvmCBCbksEf0ckmKN7yDONW/8gg01adLYCU0frqKSVJd4yR7+dyo9k2+xMEt
	rBNhMxdv/tPTmgZNTdAy8Z45ipdTVwxoM7hpy/FQabyam7JVkmK2qKYigzQSQKuE
	4IGIvwq6OzPp6LUBm1v3kxtXatZXiwD5fLxBEeGxTRgAe7gxrJD/7vV4d5Fa8jIv
	ZgwgT3qz9m+QsBardjmiK6G9ZFStcVDd+cISgD0MfsACN1AQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bganpg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:00:14 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso1373811b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023613; x=1798628413; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GtgtvDXjHa+3yBv9eGWp4j8hWZ72rOj3znKFfEND7bI=;
        b=gdlYNR0wFSokMsWZiBA3hk6N9Vs1/aK/sKdBkLyyox69ayn6SU1hcjwy34dQdJfqVZ
         itl0MP1UFB0/GKV9s0X3UDePMHPT35r4waV53RVyEIq9zduV2WbBpLtF5wQh6+tXQr1K
         Hvcks56pe4qmxHatPy8GQEL8MZB5tkdz2dlapYxCpsfPTt1vfxdXh0XpK59bYPJX4Kgr
         ob4Ctlu0OV0Y8N1I37yDK3XJCtW664m7HZWTVtbc1epMAaYFCpgVRkUdEkMbLkd3xqM4
         MdtFSB7OEeDYNZu0SJrTlpAykEk2ZHw4mHb1YO6bVT8+2tPGzLETvCBACwY5Cijt50UG
         Slaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023613; x=1798628413;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GtgtvDXjHa+3yBv9eGWp4j8hWZ72rOj3znKFfEND7bI=;
        b=XYg1+pVaJQ9rFuGukH/dG+LKPxmhgRek6UuaQNlgsqy1Ci60MmppA9BSuAvFUHquNe
         /roy3Tk/ABgORJSSmCco3hIGBnKuDi5GiIqZwmUSk1A+B9dmYnVn0OfMh9AQ0LqkD9vY
         6xIsgN9zazmEMFLIpmGKXKiHxJZRa1er/Mt/ttE9/fLd+R9YbV9jtt/GrGwrS0WJhb6b
         +ZJ9sQEvOVMSsi1cMVGoWyTcz3XAVOKkmoWBY8k3LaFHzB51kqMONRSXcgw1YiOX4hpb
         d6kVc5okiIla3wNDsmoomw5Ku4NrTNKqScjzy9dWuLdtxPLQVtxL44yczR0L5tHA1dvi
         /AXg==
X-Forwarded-Encrypted: i=1; AL+hErEVK9GAX6v1e5y9jCTUAbvrZESGccSH7HRcHgrc8p+v2LKFRqyrqpXVzD+bXKvwEDyiJ46jJkoY3UCWj2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdAFBBEs1l0V0ZhZ1/1XVHAABK1SUuKBs5fp5UEgcOL1zDwyKw
	PIrpRWMCohPPQvgjyc+yHJy0xZc1nj8uhDNoIOSMEAtEEAERJdXUrXcpf3ROLYn8O4orhs1aLkP
	jaH/ADfkogF4yWmUCXTttDRC3XbY8ohXfo6CUap6JJQ4uSp2CSeDul2cC8Yg+qD6dzgA=
X-Gm-Gg: AZFdTZcDhAeNA31bf+ClmAF4i9FhiqbNQF3UmE1h+nZUv6EBMulbKjk2VEtJnzP8QZt
	v4OKGIYbOomUv+H/Kl/rVcP0ulgil+9eamuox2iCdqyZfiS7WMrMk2kdQFJho7+tKWoVP5lp7Ai
	CIt2zNixoCtZe2iq/TVQdQL6m960vPITZ6NoxDRSaK+O4/CsoSAwSSzjdwyCOOi+bnyrYlnCGWA
	FTTAiBBu+uy3tP7RiKv7a0O9FnUPsijtAcPmYNk3/K9guQx7xvst4HP9Mp2BbO+VP6yCUo6/6Hu
	Wvji/J7a0BaYNZz+Q7p3dNyvR7Sx4OnDCuzjh5CeXRvyCMINS0o+3kgjRXiEHMpYNoZ+GQrAIOq
	ATv7wpAxMwPD01xRmUFor3lAclGNnsKs9iaVkkx//nuD6FVltptCS5y7QhX7EJZkAbwe8EO6ziU
	CRygLUEyoh4hbHHHc=
X-Received: by 2002:a17:90b:39cc:b0:3bb:a373:d99f with SMTP id 98e67ed59e1d1-3bbbb225544mr4284249a91.11.1798023613374;
        Wed, 23 Dec 2026 03:00:13 -0800 (PST)
X-Received: by 2002:a17:90b:39cc:b0:3bb:a373:d99f with SMTP id 98e67ed59e1d1-3bbbb225544mr4284219a91.11.1798023612792;
        Wed, 23 Dec 2026 03:00:12 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:12 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH v2 0/3] arm64: dts: qcom: Add IMX577 support for Monaco
 Arduino Monza
Date: Wed, 23 Dec 2026 16:30:02 +0530
Message-Id: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALKpK2sC/3WMQQrCMBBFr1JmbUonlLZx5T2kSBJTG7AZzWhQS
 +5u7N7Nh/fhvRXYRe8Y9tUK0SXPnkIBuavAzjpcnPDnwiAb2aHEQSwUPvrELjBF0SuFBlttet1
 BUW7RTf615Y5j4dnzg+J7qyf8vX9CCUUjjDS2HRRanOyBmOv7U18tLUtdBsac8xfXc7hurwAAA
 A==
X-Change-ID: 20261218-monza_sensor-7991b14ab7a6
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=1635;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=KgR5yK+QoyEgP3wJR7vMSkGDko7a5MInT1eASpi9+JI=;
 b=1oovBeTLALEtSYfGFRIWAKo4vMcZlviXLguIhFSmQlChruYFD4rm0ciIQTB00DhpgfUDZFNDT
 cBPTgr7yDMuDpxa92tzyi/s5D2EVxlIQATmofRxRRzaKgxxjR1gijZy
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-ORIG-GUID: oir06Y8jytXNi4UQFLcQ9SN1k_FwogTt
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2ba9be cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=AIaEhjwAKverxwsRFK4A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: oir06Y8jytXNi4UQFLcQ9SN1k_FwogTt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX1+VWD3FUevU8
 k9vVWO3f+hjl5lhKqxzIXuqwhWJaCd/qvVE27B5gG7K+LRNcgTwggGt8U5wnG1smiU3T+ZhGGcA
 0WFVoUSnoh5koTuSAdk6//TU+lbH+ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX64LELbXAg6zy
 wMtxAYqvnVGQuGJn8sSr253ui7quPPacYfA9m9DKWBDGNWOr38iP9mqgPml1daIYG/dIjPltI7y
 XH2lxkTSkdy23Hhjkh/ibhL4lugfqcALL3B2d/Bd85oFpbPwAI5uWpgvIQBwnIgOX8DBv7FsYyd
 1EPHCHgw9c7Yfh3Alc0Ii3TkhXLjvnxmnifap3mnytInKZzjSYufrpfU720uy1CydxcxPCUx3OT
 rZOifiKFg4soHQdtLiKkufmkR1gncpOGmGRKJL8ZHutU3ikHnaiRFXP49wXlh6K6MJl3znnVJtL
 fySpahFYUSqP8oIf8mltxUzZY8tXjMFj2wACYCMGlxDauVDXogswf0iagUb3MtV7fCdXowHFzLa
 BQUGMZ5FL+3cF+4RZv7QUYa1cR+kSFXhdqvy/c5MJj1fUVHWsL5sXtL3EvMZ0bMFrEHpyyrHzHf
 CDv0F6CCQvqTo14atbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230041

Monaco Arduino Monza is based on the Qualcomm QCS8300 SoC and does not
include a camera sensor in its default configuration.

This series enables an optional IMX577 sensor via CSIPHY0 through a
device tree overlay. It also adds the board-level camera reset pinctrl
states for the three flat camera connectors.

The overlay was tested with an IMX577 module using libcamera:

  cam -c 1 --stream width=4056,height=3040,pixelformat=SRGGB10P --capture=30 --file

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
Changes in v2:
- Add a GPIO line-name fix patch for FLAT0_P17_GPIO; camera reset is wired
  to TLMM GPIO64, not GPIO65.
- Drop the unused qcom,sa8775p-camcc.h include from the IMX577 overlay.
- Add Reviewed-by tags from Konrad.
- Link to v1: https://lore.kernel.org/r/20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com

---
Nihal Kumar Gupta (3):
      arm64: dts: qcom: monaco-arduino-monza: Fix camera GPIO line name for Monza
      arm64: dts: qcom: monaco-arduino-monza: Add camera reset pinctrl
      arm64: dts: qcom: monaco-arduino-monza-camera-imx577: Add DT overlay

 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 71 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts  | 25 +++++++-
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 4 files changed, 98 insertions(+), 3 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-monza_sensor-7991b14ab7a6

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

