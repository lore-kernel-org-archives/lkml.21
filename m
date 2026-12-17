Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511497;
	b=pQyBLUnfLfsSEYmg12JDO4l1HDZRjDAW7Ckeuop/CTEtWCkytGdgdVSfRffo3g45lVo3
	 7w0twt4xzhPE9WKBr6VhRg4+7BkdNYmsY4YgGS7fn1ooSuUrkk4UZ64naTjX3OIa+5fg1
	 c3tP5hTPvqnt+eC24ckC6LuupmBnK7MFk14mUR5y1HtOVo6CanZ99Qn8ZUCgDUPnNCg6O
	 nKbyBU8iMOsliBUci3eaH0ftZ/p4nGFTUCAlk2JOFF4eP6lfhA54ErOgzB0L7tFsilNus
	 fdVf8UxTU0+WFBX7vrBg/hoFHH8rcYbwvDl+6fDTwGhbAjf3F2se2PVqdFsJ+VrV4lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=72chPXcc3zy6Jdcntz8rySXJCWgZJiDo7oxuJimUzG8=;
	b=rEQhq+zaB6KpbUi/2fOGaA9lvWeTtPf5GL0SDeECH9am7Vv79afFKpNrz32czdHvy4cm
	 DPXLPDtcDhCizo3rlNpuI5rgl3+d4wUn985NYnlmJd6w8mmvvQWlXnEvMVN7ykVpdvpG/
	 YpJd9Y2TSO0aeVfLxyKj/fP0JzqpArnFpqXbozcqd+7hAryWZC/PuPBGGRKyVMhYkog6p
	 R1cD7i2l51hUOLiFsYGyNV1RUOPvjKFsF0MLbx38QEgWH8dTC6bGsmdaDi6yq5w0uHY8I
	 Qhny9FxiX3NtU4LlvDuttwx+xQtLbtXHy6HPsuFfqOrrdp9tzWDctp6Im+6zJUxlOtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c4Rrw+Rc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YiDekAkI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78048606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78048606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c4Rrw+Rc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YiDekAkI
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQUki109766
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:44:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=72chPXcc3zy6Jdcntz8ryS
	XJCWgZJiDo7oxuJimUzG8=; b=c4Rrw+RcwnR2Y3/MhPLMZChmXIGllS0uIM93x0
	/e4aFRc4jq+OwAt4lO2KZVsUsINDgJQm/3QTq/ZLDoV3UnemP8OXUehSf2TGQCwU
	kgiit9WP9nhJDYkkClkmWZgPmnlOVCqlh61JGIe6LLvwA7AG6pEmmmB9USps4oux
	ephJu78mqKqe5mt2rF+ciKErfagoybhCuNcw+JB9QHYswGxmjfDTvWSAACWMnzZL
	+qdT8XCvo2Mcky960iJoXyOofcIgmblSmlo+oqh+/aP5/RFbrdph6k24IN2t/ayr
	220orzbe9x0wY4CojUNUeNcAEa6sf9pImMsj6Rmw2DPCvDvA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s0cpb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:44:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d322fbso114590885a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:44:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797511495; x=1798116295; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=72chPXcc3zy6Jdcntz8rySXJCWgZJiDo7oxuJimUzG8=;
        b=YiDekAkIi6BHDom/kmbjX0EA/siHu1LEC/32Z2CHlTwvVDbsT3krYVfac5gHnuFGol
         10uGFpfkqx07gB+X0UoX+J3aT7aabuvA61eIc+gDbr93xqfe2WHvhoNYyJwyOGcldLch
         /jKvXcDhWUoG29RPSkcc1UdH2zUZRy0UX5tb7k3DwbiZJZzedgGFrK+2f8Ny3OLrulSc
         BzClddvjNjAh7t7SmYWHWqlxLLxkOyKFlKqW3FR9de0Lp0XVq/vIrPj4lW/6xL+saEPb
         xOwn4c3dF53Qu0FdlSG+gnsOdUye70Yqo8Gm1wAP3nre4OfHCVHpeehzpcGFI5LDWApl
         0OGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511495; x=1798116295;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=72chPXcc3zy6Jdcntz8rySXJCWgZJiDo7oxuJimUzG8=;
        b=OEPIDykMQPjrBtnH4zjUwZGDPm58g80INf6xBmK9oupbsqLWA4vgVpWWNDntAyI7N/
         GgqIhAZ6ZngKR437Odv22SVuMtDWIzLRejAYKP2ClNzQdssEbkkBM5PL18yv+fwSgidB
         eGMcvNVLGSc2TieeZ8kRTpENdtEefO24+txbs429+afDfGnyGcwP2BNF/YjS65xmRlss
         DMwJQ3ec5M+eZ2J61/yroSLCWXxhObKEV/nxHW11jM4mENYyKFuxtiTCfk/WPkzM755E
         occPfX4rZecARvTQN13UKomV/GnPobQZ1rCEznLNNU1CtOnC8yonXK61IJKm+36s3SOx
         Krkg==
X-Forwarded-Encrypted: i=1; AL+hErH9EJKdz72OpfPk5e3Pn0MMJEDxdaE8xha61KFHec2ypqSUxYULiAboKj+80Dsu3S8GFKgsLG4ZI2oXhGU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/kG+/i4+9Ff4O+1nRwqVpYRzM5fq7bTzQ1LtDNDTdx15/elir
	uaJGuZghPVwH8iJA1odWMjqdrhDs2awfwOzFsrGljtwSGsvG3DFUAJaTav/rKtfS3QJOJBhPCrx
	nuBdOJja/bKlRTeaYdHYenUwYHH4GvBWfbCkRpBqlr1NNpXMji8GgECUDyx0HEDYGc2Q=
X-Gm-Gg: AZFdTZfIa9KsqKJhC1wwMRmD+u78c1dG8i3DY2TFZdwVhwJZJFYIHGrur1m0rQMOMDc
	c7Kr4VT/Ba6TIxny3mGoolC7yh2sCkijnCJd5cYMRrUY+YjijKyUW52aF07W0QQn7XfooLcX3ZK
	cZ2/lHImXvO53XiVW8mcs5z/WEMCXfbP32wbZ14Vmk4a4u5K/jMpbxQii5QpRORhxBF5wLzrPwM
	+6YhdA/lhsgCM2SJWNuGx391IN9+Gc7KxESaYcJDd3U0WrRwAXiszrK0KoYdZzvj8lWMA7iZoPQ
	rcUwYo95m9JXZZRF5TayYeZ6c9DJeshAPsk0PLlRrv3tCEAURC24XrMGr0bSbsGD7Wt7bKgrnOg
	18k9LTCMNu+aN7xVYfAZxraerOBXvjNE3zv1rOwJVTDBBzOwm8CVvWhpKIwDKb5g2P50eFcLY8J
	UkGySSoSi95nZ44vZDtWzoyYDZhqVL9nT9VgfOyFMue/xJ7BAikgc+zOgRml+t3UFCU+Eu7bli
X-Received: by 2002:a05:620a:a901:b0:947:1d0a:c8b2 with SMTP id af79cd13be357-94f11c101eemr204031085a.45.1797511494616;
        Thu, 17 Dec 2026 04:44:54 -0800 (PST)
X-Received: by 2002:a05:620a:a901:b0:947:1d0a:c8b2 with SMTP id af79cd13be357-94f11c101eemr204028485a.45.1797511494061;
        Thu, 17 Dec 2026 04:44:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56560647dsm101884e87.46.2026.12.17.04.44.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:44:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:44:46 +0200
Subject: [PATCH] arm64: defconfig: enable the CoreSight ETM4x driver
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
Message-Id: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAD3ZI2sC/yXMwQqEIBRG4VeJu04YRQvmVaJFo792B8ZCmyEI3
 32slt/inIMyEiPTszko4ceZl1gh24bsPMUAwa6a1EN1UsleOHi7RM9BYPvoXVjZaddPysAYqtW
 a4Hm/jsN4O39fb9jt3FApf/20gM1zAAAA
X-Change-ID: 20261217-defconfig-etm4x-c164d7a25e55
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=989;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EnD/yq2a0TsP5MvFefDwxI3Yiw9t4yeoiIdNtw6hKnc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI9k/Fv51UJM9vhFCUKu8liC4d0oRhK/r2fj/S
 vFdjjyRw8aJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPZPwAKCRCLPIo+Aiko
 1ev1B/0SHeW1W2lRWD3ogIZS2uBuzJ9ULuBq3b8Djd2IixaSgTxppB654F170rGIVOpJD2mFXzD
 zRq2rsjnD0sAoTTEJdkIGYBD4eWxMye76vc5ScXKCOgyavXmtq8rS8kbAgRer1jTmmd2TCUEakR
 VDKPm8ct87Y4LkCw1WbD+CK6Yka9vfkzj7wmZtLyU2vVdr4BJe9NB2mWTsIpCr9xA5OTQbY4T13
 viWQM/bk7SIY+zqxIVdJggwcqnQ7XHaTwzo2bTVe3oFOsnFKFVRTDlfVZXsvNt9VVpL4ZslFdJY
 CzCs3LASETdJoMhhC/kKGq3DReNHYNn6YaoZchtvdQSXlOfK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: syN3t9rEpeUZJECTHiaFJteHTbU7KGOo
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23d947 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=dWwH4XSSQewwzTm7diMA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: syN3t9rEpeUZJECTHiaFJteHTbU7KGOo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MCBTYWx0ZWRfX47FczGbUd0x1
 3uIIcd0/KuaffesY87yGXP6gRx1XZ3nFGH/bB9BNXndxSUu2euD9llZG0GBBdSjAWrWcuZA1rLl
 lsrXwo92pYzJGiPoythDtCEFBQVvCLW23fU/kUWrjaX1ENjhgVrboKi1E5oK8KxaSxKxRNypmM2
 j1UbaOQRvgVPOwMJ8REIJMHqQvL8/1pri+eOEqt/RbhcuUPZglfd/oBIH4kF/76kp5dwxxR06Ca
 q7Sk7j1XXWtNhoBfBNHtS/FtzTB3tAm8CGQKyE9PBDdhVCP3551tpodfYyVYP9PsISFRnVJkkaR
 g7at0b3A8Ckxf8Hqsyn8NoGtEdRWXy2F62rkNvTbbPafDR7r6QzB7g6mdb0ifv3xPN9XjyrLXY0
 3tYCWRVMvd3YpvKBX8ZR+I4bYeED7/pdKgyhzOBEp3TkE7RAt28kbO77Jd0sno3MPwBDRm5lAGH
 CDEccJrkMZW3pM+JXaA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MCBTYWx0ZWRfX1lIKg+iVCwmy
 Dvn2TRFauJQoNVODA/aNguARVk5CueAQXUfP8B3k/E/G9X+yavUBzPzqmaAIGMULPxE4YG+Dw/X
 pHVedrcuIs06thEz/MZ8jzExB8XeQ9o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170050

The ETE of the CPUs on Qualcomm SM8450 and SM8650 is described in their
device trees, but defconfig doesn't build its driver, while it builds
the rest of CoreSight.

Enable it as a module, like the other CoreSight drivers.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..ddd054bae0da 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1840,6 +1840,7 @@ CONFIG_CORESIGHT_LINK_AND_SINK_TMC=m
 CONFIG_CORESIGHT_CATU=m
 CONFIG_CORESIGHT_SINK_TPIU=m
 CONFIG_CORESIGHT_SINK_ETBV10=m
+CONFIG_CORESIGHT_SOURCE_ETM4X=m
 CONFIG_CORESIGHT_STM=m
 CONFIG_CORESIGHT_CPU_DEBUG=m
 CONFIG_CORESIGHT_CTI=m

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-defconfig-etm4x-c164d7a25e55

Best regards,
--  
With best wishes
Dmitry

