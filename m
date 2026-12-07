Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666543;
	b=nsagPbgOtAh5xSt6+wxA0BfkpeQ7RzXCpFahW+OulpFOE1up7RG+gPq6nSmax9KP4O8J
	 jjFqjzwc6EJzpS/45bw5ZMm48cDnE2kvaaNNKwR39LeEJc6coZK9ZqNfDuio91PyLZ3wk
	 +MfTWOzMc9XChpLldDbpL14Rwp+I9mXHuyp/H/Nra3bhEMfiILtDqQAJYtMmMPxjUS26J
	 gnz0mk3A/SO5QGKmnyqt+EncMbAmsAMy01xBRYLpgwfmiQ8TpkiG4ch9moU7tBNOHvV3X
	 UOx4utzck0ccqd/Mf+HMVHzKa+48ElNCAVDbHJMGqzoqXrrFQO5SIXTHohHDjcWQR0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666543;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sZ4oBtDLsDX9ai1W6JCyHZpcQ1z/HuSrf7ld5lZ+DGs=;
	b=ds8PYijg67jQaOHZ6yjj7SRPsRWlF1QVs2epZnn2Aknn2IIRI9EG6NK/jUwJpER/SFmx
	 0baRoXHFIdLUZo+zz3VlhtZJKJ098g9+QFtoIaHGE41N6JvhbnNH4xG9ALJofSvgamrs+
	 jzgv4NLbOVx/rhuj47vhRvP4DfTVn7SjmOLiSM8Fpl0umcjoGoMAwEc0HdO5EXXUhdhoD
	 5360co4LBbEoB5Xwr1kg9naNTjWi7pAL+6yDMq77hkNFXSgxKY8oQCdbK09GOgO66qbcO
	 RL4rrc8lP7HvDoIJJntyxu3T48TMse3S7QUF+TlUL9oLEteZ9ilzpE/A2fa7b2+pxYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OWgFm7r5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QK0wnYRX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A27606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1A27606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OWgFm7r5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QK0wnYRX
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV9SN2338029
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 18:02:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sZ4oBtDLsDX9ai1W6JCyHZpcQ1z/HuSrf7ld5lZ+DGs=; b=OWgFm7r5HUKJheT3
	sfUoTuNcw8SA/UPVCRS+eLuvXQaB6CsZwdBG5bfRhIiWskRaqVKukPVuSqcFNrfV
	w4O8012OpbGPY2TpCQB2Gn6dwMVRb4FfZgrF87QbNjIS7qUVFic8FS0vovTdBlV4
	AJAVzHISJS1wPB9oRwh5+2o8hyT+ZhU86x1CLL0yVNfMOH4NUwtnEmBA8a+dT+LK
	i6WsbhmLn29ihhB8IcY8Ovd9IegugVxMUN/W9vYsCnvYSpE/VmKyIhJ+LB3qPeSt
	1caNDK0Lys+24doYYB3vdt1RXrjFmVi5Akpi/wP836ROl2fYjhQPc63qmvKL7iVm
	4JQSfg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsj0ny-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:02:22 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b574438300so4358919a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666541; x=1797271341; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZ4oBtDLsDX9ai1W6JCyHZpcQ1z/HuSrf7ld5lZ+DGs=;
        b=QK0wnYRXt98FXWoKyia2l2KGJ+jik2SuUo16yZjn/fQlZWbW7hdSrChQQqWR4a+TZk
         IPrhLAIMCFfQVImyixO7bDfgGlXV1Zepw/2qvosWUw3LRIFuei9OpCOQRC2yrvcvYpHv
         1eCgiHDI8asU84ACSJXAl3ijzpZwa7eVIXe7cWiyQWfyqV5JUavTfG1G3Qbun7lO+1il
         0rFiUG5fQ4lEr2D93JpQTRt9wiZHD2H+iOGzLTFerry7o/l3q17Y++JV+ah6EdeMLAQS
         ZLvxSdRmLZCj6pfq9ArbJ+XlcbczgQeCQ+9uWPn746gov0e62e0gFdsKx8ZOk5RSzSKl
         nQ7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666541; x=1797271341;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sZ4oBtDLsDX9ai1W6JCyHZpcQ1z/HuSrf7ld5lZ+DGs=;
        b=wZBbD+dWVCtlmWOjTtZwML8MKzed9nuYl5BDorDgkcTIZCXQNHeYtfrOemFklVRaHD
         TbtJDiBwdEhXVxRJOgZqmOtQ1dBl3TkqiWbJx1Y7075vHgURnNS8y/kYnmvnIJ5D9Hvs
         TtgHih2jY0HbzqaSLdG8Jx5eiCEwR5zMd5I5VPlyDuZz/CkRtWLYds9d1UMAkV4O16JM
         53TrEPESiV4xTmgV3TjDC+FQ1rX3MlpzUWH6ziKXEHTAdNjHYmg+raA1qKimfCMcrTyf
         oduudp081D8xL/Vh43ZY0lB5XWCkvwAnzlpUtX3hCmEhZvfXEDpHDEXEisS2GymblN1x
         5Fqg==
X-Forwarded-Encrypted: i=1; AL+hErHp3UHCCUIOvfM4nXRKFcllwWnzQeE3yo5lYtNMiWieNAkRnsjvXsr5t47pkl0kWWKyDCRyb8V6VoknZPo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmMsbPmfQf4aEhbX84sgsB8mAFlyVN7RMwwL6DRLGPlI/DGhDl
	aB/zMX3BABaKLs6zR7euyDLubkAZ/nFbDoz4yVGt0NrvRoPKdYnROhL4ZVhxxKPJWwoL7LMnUf8
	03N7MeFk46nQeARmmaQLwF3iy5YTWcFbxhzvsbSxpOGzu5tM0DZNveKQo2aCO5ufdrEL95lfdWS
	w=
X-Gm-Gg: AZFdTZed2t2UY0K7V99/A9K47z6Xjp8h5SqXc9N/QxNSv8lTxU8aoOY4JiZb3LVmaBP
	XaOwoA/0ksxWcAs79ojR5ixhmiothkMrC9MYGgkzj/1AV3/oQ06yOhIa0i/t80za336KdxOGlnA
	BldWho6rZaF7BlS+z0LtwO1ed9B9hHV57qMJj5d43pWzbQN8jdC4qEeZqDW1siLEItRZqjx8K7b
	UdZT3PL8iyQiZro/TGpApUHsRRDk45etcP0rPHpuRyrWdXVCe2/tK1v+dfbGbptccGo7Q2XrMj6
	xK5SzeZJeyISF0ZJQHlE8hc7OEOKyG9Z6wdd+GPmF+qgtaCL3aIamNboPSeMa3SWdKrMxe5YyDZ
	amXDgHEj8RTp4O/ye8nZiljlPTvroGlt8fzJlLaPRgaD6QjH44bG4OKv9t0lAhMy+/u5Duo8c7V
	lDh4Tl0Jeltg==
X-Received: by 2002:a17:90b:4f8b:b0:3b3:bd07:665b with SMTP id 98e67ed59e1d1-3b5e06844c7mr11100365a91.40.1796666541405;
        Mon, 07 Dec 2026 10:02:21 -0800 (PST)
X-Received: by 2002:a17:90b:4f8b:b0:3b3:bd07:665b with SMTP id 98e67ed59e1d1-3b5e06844c7mr11100326a91.40.1796666540881;
        Mon, 07 Dec 2026 10:02:20 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:20 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:40 +0530
Subject: [PATCH v9 2/9] ASoC: qcom: lpass-macro-common: Add missing v2.9
 version string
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
Message-Id: <20261207-add_shikra_support-v9-2-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
In-Reply-To: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=1281;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=f/nwwRyjnEUJbdgBBiY79dBsBgqzfV4KSRegkdQpAWw=;
 b=6m5fL7Zk1lS83rEy8QR8hGJ7zlt3wg85MJ6KFVZLxMM0LCvHteSwE1R8RiCnjtHCIgcQ8oFs9
 st2+tuXE9PND/OysE6plSRo1Okbr8gSj0OhOD5R+9OlKzilWI/MBYqT
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX18RTcFMkQ19E
 0TssLa8wPbLvYNlRcAu0xZ+/lW+MX5ljVmClZXrsd/jUx2FKSe7DFJpgYCVPVzqB3Witmmlw1kM
 wFNsiAyQqyL/vWf1LPQzS/bfCUpiQ0s=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16f4ae cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=nrwinYagBEXx2xsFsuYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: yiADCqYq1RoUln7mqOR6bhzliuO_Vefr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX6NYnbSIrKGcC
 C9QYFlH/zLrxd/No04aJ2QXRZ2l4Nqp0gjV3+KMj9gFoi4hlhT0kMvtw78qEWv0F/d31hgJmBK4
 w8QljlNeHYTD3hXCs53rhy3dVw7MkoCB+INm9OyFYb78FPKcWRkpgHcw5aadKZAfKGVu9P22+94
 6kzWdNRHm2eRuM57GPzjdxdd7GoVI7pcxqYYBj04IZtNulW467ebBA6Es7OydqtzodPijD/TZ1v
 TN1HPrECQP2bLE9crUCTjP5zRPEwRUfnYWDF7QLwCNMOdCcS70nZ7ZXbxHVrnE6Ue5a5A8Rzfw4
 IbsBGW4z932WcRGPUKsAIQ7/HXOsSepFVZKd6WlHMpKer+XtEqnojbMtus11HOZDByBhpPzUI95
 SNeZbcQLbXbCTprnlRHykv7Qf7aGeNZC6ROZu0NoTpQGnF9PapjpoTIqEAHgPhORCFYvY/stMv4
 1/e0W8MENYoIkPZGFpw==
X-Proofpoint-GUID: yiADCqYq1RoUln7mqOR6bhzliuO_Vefr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070061

LPASS_CODEC_VERSION_2_9 is detected by lpass-va-macro.c and consumed by
lpass-wsa-macro.c, but lpass_macro_get_codec_version_string() never
learned about it, so the probe log reports "LPASS Codec Version NA" on
those parts.

Add the missing case.

Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Fixes: c73e2c5672da ("ASoC: codecs: lpass-macro: add Codec version 2.9")
Tested-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Tested-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/codecs/lpass-macro-common.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/lpass-macro-common.h b/sound/soc/codecs/lpass-macro-common.h
index 10ad682019fa..573b2145e1c4 100644
--- a/sound/soc/codecs/lpass-macro-common.h
+++ b/sound/soc/codecs/lpass-macro-common.h
@@ -68,6 +68,8 @@ static inline const char *lpass_macro_get_codec_version_string(int version)
 		return "v2.7";
 	case LPASS_CODEC_VERSION_2_8:
 		return "v2.8";
+	case LPASS_CODEC_VERSION_2_9:
+		return "v2.9";
 	default:
 		break;
 	}

-- 
2.34.1

