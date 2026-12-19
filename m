Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642819;
	b=qapVUsl09XIzIe7VEqFQmiRwmk1jylbH0kxxuUGtnP5FdZrWp23ZZHSfBvL8gCVAqaKH
	 Zd+wgUF1piMuSVu4XGd7ApqY4rXzSeDJJ4XzoWIN1vKWIFyGPZ0D2mR3wgSHeBnDWo/Mt
	 Yfsoco7HUhfp6HMj1haNOtvVEOUuf5xZ0bSB2O5hkGLJgNt+nLLSDiWoDHbxWKVkxpb/i
	 mG3qFiFTVzwozCjPbZk9rfJjHHabsgqbMF8rfYzyy/rlK2chwLH67WJOmhT6SNSTNSNv8
	 ku0C9qAxP2oAoupup7wN8J3gmBgmInMVEMmwveNAMO2EblVDnPaQhzH2PIXoloZyJ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hCuCfWre7eSytQ+gm1k/ifAPKv53LQkSrprV5J7zzeA=;
	b=w6zxBpwGWExJm4wYTGIhOEnIUndvO8gaURzSsR913M2+MCTrjOQq5eKRWu3fdHBBNb78
	 CFa/BFhUZjrfytx7xPJWv80nfEcqkun40FyYh49B9ZN+YU1k6g4SVhYc6VNpNvjeKZs2n
	 TG+nhQI+6ivsRejSCnVIF94Xl94W2X2W8IPN7p+ynE23TEUn9vjdd08SjyFtuzKK7ORmw
	 irBXoIGeHNBgwLilMyLfUmvKvbC5/X3KKl+UN+8SzdZ7MTAgQnejyeKrVY7f/j+w+87/o
	 jI7U2XhIVJ1ErfFCZnpcs2DEEPgFKCGGYHOkJbFqHS+2MuavvURuGVsB+YEQBhdc3pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gzx8TwOi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CYCy7Z7D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB768606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB768606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gzx8TwOi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CYCy7Z7D
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQnoZ3676507
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:13:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=hCuCfWre7eSytQ+gm1k/ifAPKv53LQkSrpr
	V5J7zzeA=; b=gzx8TwOienT9R7CJi2IMd/1yyPEQjsljXYA4Zu+Qq/X/nFnEdGj
	9xsJVApMkG4EXa1foeZ0pjIloBKm9R1RHK5VkIW3ll6VaUe9MoGAFJgtJjnNFkC9
	70gx2A6mteEgs7GYg3SkpatuS5hrr9KF3fF7prq+v9M9kWeDx4CpfjYva9ddzywA
	W9Qh4NKXNA4FURhNDTozxv26+cITnnnzeQleo9rNH1fh5YHrS1AsjtCV8X/F4RpE
	Qj+2bCG4Nf/222XN8W0RUcjksVFe51OImRfREBsDHE/eCY4K93D/VIyKEpRYFfZ/
	Y8HmOAWxgWk8P77H50ATz12P0ZLax1Oxytw==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb3c8x3f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:13:38 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-68039e1fcceso1726545d50.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:13:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797642817; x=1798247617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hCuCfWre7eSytQ+gm1k/ifAPKv53LQkSrprV5J7zzeA=;
        b=CYCy7Z7DBgIHW3adCvViLCkIk1AMFGD9DVX0lsMRFv3KUE0wGdl9us2gbglBEeiDz2
         VlX+YP3hnOo/vjuciKOEs0f5j2rwKJeB+V5QQ/qh70mXxAOLZe+/UNNy5ifbiBdLuLlI
         uYqdaxp2VLB4rHIG8B0mw8nYrL2sWAK0ZcWKMzchyXfLnu139jSkh5lDaiKE8+UOQMnX
         FRxBhZBkn7sAWAFJydPLguveLEENix9zFgIywRoGHJEUtQQL7k4UgJ+24CWPPYjtcGZ1
         PO6eFXzFPfaPa1JuEDjshvVAFdaSmPjM9O7reis8hkUN2Y/YN8SEf5TMJLYWPhGWxX/C
         pVBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642817; x=1798247617;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hCuCfWre7eSytQ+gm1k/ifAPKv53LQkSrprV5J7zzeA=;
        b=WD13uJizGCMDrHtmqOZ3wQvnxK9FScXvVuPsb2ysZZuNlCVGds1tOw+JrJXr5Fz9kk
         yIWyYjx3dbt2ZiveY1ET5O5+4J5NmrdZ06+m0kdpC6hzjvIn9c1X1oaeI1yLhGFKrW3Q
         oU3j3YZnD6JraFcvHvME8jtyoFtPg2eqIIviibWcyxeG1U5tn+yJsAqhoqBb4ruCcMwD
         LWl6XGndGdix+HwFqg81g3Tq6Pm+Q9QrgaX0CEDem+/EdPnFapoWDgEYz3YRkBO8DIlJ
         kn8/9teUPoIRTpzgvXKG18cJsahfqxx7cyPDSnV0AMhlHliPwU3iUCleLMECcUaB22Bl
         HPNw==
X-Forwarded-Encrypted: i=1; AL+hErF6RlUMu3KKZe4qIt+0G0G3vEmOKAzb1z7rm9w1K5RXhdrM7nV4v6s4HmpVWiu9koxzgF9euM/TzxeXnI8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/jzNVrzQNFNEd58aTOgnsKA6Sx1cMYONcm6CKF0KsoZxDG6qz
	AMS+sMdkFLslAlgQwuofJegjHKVtjIIW+ev3xVeoxBM2c0884uG1n1M/wuNQqAA3VGHI2+VQOT1
	j0dBhLK4mSjNX2frKEFHEv+kLLM3VeJvhGC8KzLSob17OJmO6KM+GmBeQjas1+1/THz8=
X-Gm-Gg: AZFdTZeIUjaMjTUUW33QsIIHwOUAjsmtVDk3cgWkUQ8ZAK0O8eJIOAMGHKge0AYe+cI
	YHI8fA021jwqLHmrJ/hRexNyzT0vpjWvuUyjAHX839lvCrUq/75ZDVy3cmsQYmcH7/b4W3EHNV7
	ViwU8LZKl/JYkie0gQGsDzIXiMs0SJyWn43P71DOananM0HinvdMn0cHmR6R/FRiT3/Igiyl8ur
	TjROg0E0gjHHbvI2bNfojA9LkU8WFb/yau37u73dznWtRLP5l4Mw5K63AreqmBEtfNewzWZHSw7
	syLi+vVmA/oh3RqnwmKiV4wMbjsiy7m72QGhB9gQ+p+gQfuulXBbioB0TzvvWm3XNTprGG5OZk8
	+5cB1Iq0G+ZlI7KnfTUUbkXKldIniFLtT/k5TQ4pcDfdQWzQfKcWOlPxxv23qaZvjM8T5YWA3g7
	gfzSv0i317hgbwkpbKCilZVsTOM6r0ZLalgBdwG2llw5zG
X-Received: by 2002:a05:690e:4586:10b0:67d:a565:a57f with SMTP id 956f58d0204a3-681d26984famr412905d50.6.1797642817164;
        Fri, 18 Dec 2026 17:13:37 -0800 (PST)
X-Received: by 2002:a05:690e:4586:10b0:67d:a565:a57f with SMTP id 956f58d0204a3-681d26984famr412887d50.6.1797642816262;
        Fri, 18 Dec 2026 17:13:36 -0800 (PST)
Received: from x2e.lan (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94a6004sm70961d50.5.2026.12.18.17.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:13:35 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH] pinctrl: qcom: hawi: add the I2C strong pull-up bit
Date: Fri, 18 Dec 2026 20:13:32 -0500
Message-ID: <20261219011332.67049-1-tyler.baker@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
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
X-Proofpoint-ORIG-GUID: ntkN-ctcoUemz8I6kS6kAxwSokpo_fwx
X-Authority-Analysis: v=2.4 cv=Sa9i5fRu c=1 sm=1 tr=0 ts=6b25da42 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=SL5EZmYx16Mg-Ehg0wcA:9 a=yHXA93iunegOHmWoMUFd:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-GUID: ntkN-ctcoUemz8I6kS6kAxwSokpo_fwx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNCBTYWx0ZWRfXzPT/84RngyRl
 cSEh+GJign5psS7S7hz+0F/3uuIwFVwKDT+bM9MQxkzTeGzC9F0hSGSqTjP6w1cqn0KgzTYjtEx
 3cAJv5YfrGu21c0OxKjirXR+cVoppy0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNCBTYWx0ZWRfX41hsYQ/FKic+
 h52kO0SGGoOfEdAdWFIsy2gseGIdx8lwETEfijdM/yp6ZMMxATRSxZMalfcL3+oKKJuU9I/ZDg0
 lx/csL2EhbjA97P+KfjNvz6ptf0on7AISCUpcgGFlb2TJeBnbqb5KGBl0nCsmsAwVdFwOoGZ0YQ
 8mQEkg58Zfb1FNcdhY+E/K7RYxOJ22zujg12lC/A1u4XPa/IjV6id3xNsZg+L5ZXJ/lUMo3fo6N
 k+9Tlu9h/pRGxsKoIPa5LhSzf2p3w4NpdRw+IRHoH58R1aZucKHQwxQHdPaijoQBabhT0YA9U3U
 hyNg5EXAJb4rqd6MFuRaq19bvaJLjbDo6aNxmO5PuVwG3Ym7fiTXCUg4g5/j+aNIkjxjIH6okNW
 RbyDHsvd32gzozl5h4zmm2qc0ri8Omr1tLFd3D0YdZ/RDXr8A+wRsyRMKZ8muKun/jE7iDaLDR9
 gvea4FBELp7beawLRjg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190004

The Hawi TLMM has the I2C strong pull-up control in bit 13 of the pin
config register, as on SM8550 and later, but the driver does not
describe it, so "bias-pull-up = <2200>" silently falls back to the
normal pull-up. On the Hawi MTP that leaves the camera sensor's 1 MHz
i2c9 bus too weak for its firmware bursts.

Describe the bit. As on the other SoCs, a plain "bias-pull-up" now
clears it instead of keeping what the boot firmware set.

Fixes: 90700e10d2ad ("pinctrl: qcom: Add Hawi pinctrl driver")
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
Base: next-20261218 (1c7085b7b1c1)
Without: https://lava.infra.foundries.io/scheduler/job/731485#L2024
         https://lava.infra.foundries.io/scheduler/job/731485#L2043
With:    https://lava.infra.foundries.io/scheduler/job/731486#L2034
         https://lava.infra.foundries.io/scheduler/job/731486#L2069

 drivers/pinctrl/qcom/pinctrl-hawi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-hawi.c b/drivers/pinctrl/qcom/pinctrl-hawi.c
index 91a17a1cc1..edc5b32394 100644
--- a/drivers/pinctrl/qcom/pinctrl-hawi.c
+++ b/drivers/pinctrl/qcom/pinctrl-hawi.c
@@ -37,6 +37,7 @@
 		.mux_bit = 2,				\
 		.pull_bit = 0,				\
 		.drv_bit = 6,				\
+		.i2c_pull_bit = 13,			\
 		.egpio_enable = 12,			\
 		.egpio_present = 11,			\
 		.oe_bit = 9,				\

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.43.0

