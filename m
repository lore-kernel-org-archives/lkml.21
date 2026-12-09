Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826155;
	b=pH/rpvuU4vnPlPQat/po2qPIGKXPqK/AeZZ84v72SYhNLVQ5AadX/f79zKQdDBvViOib
	 BDa1/jOBpBvEByYIoT3NiLwMVM0NO22xK83ldVGE+3695ERCDy9A1j/CulNWWhgj9y1eK
	 n7bqxH2QG0xFk8Yx7yaSy1yiOR6YloNjJ9IHB3uofjT4LAO+NZAw6HfuTchiyY7LoUBom
	 WuufbpOfVodavQBE01NWGpLbk47Su7wuFPYZwgwCwfNgDrIgdsyQGDe7eqnyCEfNsRtB7
	 fvAqHVTpBA63VjtcL9w1iNc34k4wDxUYSzL4McW2EFx9uF5CXOmckd1Eyo7vqaRYBzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oqk+FHjJ3L1dP5IAwx32pHCFilGDsrvaJXx5C1ADUko=;
	b=Uv8LqaMNpxzKIJs3b9iZZRuqjXGDy7oWgwhhBA/OkFEo0fh9xhdhgeTalp4aLcfU8GN+
	 16eECec31+ca4Q2+UQoEqVBYBKr9IbzpU0ItBgVHLrFUhLH2m8GBoCSgvFIcpNZlqu8Qn
	 Xd51wVr6dSu4lSx9PCUhIt1r8eFQOrw/3cNqteqO/Dlqe6zrE5YxPLDXbvdgoP2IsvN2t
	 eXr/QQJCxqh9TKszj5pnOKd7NR3AmN+WL/CAdR6xFf4AocAepP1DPU3LkOVG2gp5tN41l
	 bX3XXbyCnnQqPjLU59sv8/IC5munE6S4iw9qJkhzAV3SQla04uaLBTbzIhQt35Ux7RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpdvXvow;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDo14HOq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942E8606A682
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 942E8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpdvXvow;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDo14HOq
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASmb72234455
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:22:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=oqk+FHjJ3L1
	dP5IAwx32pHCFilGDsrvaJXx5C1ADUko=; b=ZpdvXvowDFIQ7HkjF8lO7iayqUB
	ePf2xbqryAqtTIQY1Kybkx8QrV0aGkN/n0fKW1tCCrf0LeXGgLSGoGYXCh5ITlS/
	re9CTtlkSVQuSEeMxCGxx9yCk2byl5CgS5Fd3T+PU1+SK0q30BPgVqNaU1dIKeFA
	6Y5MPnOc49g/4gtIEzlxB9wRlLG1nKrMZ7aoEC3KYgzZZTlwp0K8agRDgRRCwMeM
	fmYX5+/uos/Ilcw9+klRK0NuSj+M5Mxrhg4Q5GsU+BAMObjF6b/FHFsznJedLigv
	ObhziTEAnj57zlbL/TDtkWOg8lE5spHhGrFp5ynksBL0NhqPY4aGKZF8PUA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjqrk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:22:33 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04580de55so6233595ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826153; x=1797430953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqk+FHjJ3L1dP5IAwx32pHCFilGDsrvaJXx5C1ADUko=;
        b=YDo14HOqOq3msmm7Ryk71VTWkeuFENmmwwDSZwvxuuksVmbhPQILlFgj3XbWtipkN6
         TXqmnrnz5qaLZTYPVQrDIh2hTeq/FVCvpA6iRrzvt5h9kgkcxWPp1A8wjOFrHIeDf3oc
         RhyHMlij5im0HKUYrXV4XMI0QyzrLCxtRbpeWTJ7k4U/qQiUE37i0xnLV/IoKPzHgME1
         QkQH4yMNxGIYl4/dYI/25ch6Z/L+lsPTNxDvs8UYJZq1cd4DDTQIu9ZBtXRlaquBk1Ur
         WM8F+8qgnr/Lqf0fUGsmlxkvkNPsYYLc1I4Kay3pIVF2IrBI11Yu7dvhvlNmGmLa99mw
         NwwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826153; x=1797430953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oqk+FHjJ3L1dP5IAwx32pHCFilGDsrvaJXx5C1ADUko=;
        b=vzc3Bs5TcmESee0LPsDrdapXm4nc+OTbrPV8stywLDAo/Vmmy2f/PI0d4p1X0okVfj
         X6WCD6PjgfUIiG/7jngid+5GLoP4EqjsAgcd0brLM+Grfo2xEVQzlfAzHPXh+9SqX+Np
         C2Hu70LLXPuUOmH2uv0UriRXTOfAYhaMLZxYjOiXFjpjt/zmjHF5TflevORytr2Y5z8w
         sPsHHFuKPuhTfi1ltiQAeNneXLwWKVAybJjcO1rlT35I4L4ppHEdokYVYjxOu2b1MOjA
         l8kz9WbhQ7oKaceVr0y/+u8utVNsIACmTzoRlYSZZq4EJpK53aPR3NuvIGrZ/n2YlzHe
         W/fg==
X-Forwarded-Encrypted: i=1; AL+hErFPdZ6jKEnVOpkssG2J2q/QP87fMsUVbw3Mzu/X/e/BHPJly7hkSzW/RNlVchkxekgk4+/IZ+VGKD+4s5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEu68XE/8ZZfqT6kiEe8kObTXy9SmKFxan/68uBHNcbM7Opj8fs
	yYE/BwAoFHEZdBdJ0w8m6UghduhbC2+oEOyycJOtuo6uTSr9EV6J9hq53eBUM57F2LtIH+lQRf9
	x+6UbAQfmb7DEB07o7AR9HhYcLon2YnJdYNhOjESvHqLrnWsdawMyiyUlu1xrnrF7zhI=
X-Gm-Gg: AZFdTZdhh1UVX3w9AK21saDlHAL0m6w51MSGDU4n9npJZGGnYREtOew5JKWaPI6sfhx
	cGd318ezPwnxslLTBX18MhUPNiwvVSuJ642xIpV416bvZGebNMAI+CgxUhPDAGB1pDpGn+ulkZL
	Su7OC4hZH/cp/93C9so5iUSm3tj/8SYtKPcgTsI5kwscB8tnR/W53XZXisNqiWYObCDCQVNPMxW
	CTqsRW1i68y8KaF0smx2bEp6qG7cA19WE7uwDgVrR/mRKzPoLvVLE8SyaBoMtiSZtkGIaQLmgJp
	RkmT1DK0qHPxe6bUTCWX3Qa6aQbGE5Q9894aHn4C1/7v561bkpu4Bsu8jgpQqrisU8SMLkJi8Ju
	H58dEpD/uEyl67Ypw3gNWoLhrr2ACofUKYfBss6wefVjtHl2M4X/iJSmt1SYJYOqBoXl0tds7Kp
	mJ9u/FsA==
X-Received: by 2002:a17:902:ebcd:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f42c33e61dmr30489875ad.8.1796826152680;
        Wed, 09 Dec 2026 06:22:32 -0800 (PST)
X-Received: by 2002:a17:902:ebcd:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f42c33e61dmr30489405ad.8.1796826152212;
        Wed, 09 Dec 2026 06:22:32 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:31 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 7/7] usb: dwc3: qcom: Enable VBUS override at probe for default peripheral role
Date: Wed,  9 Dec 2026 19:51:52 +0530
Message-Id: <20261209142152.3389756-8-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 8PuoTbzAZm4Uy8fmGWf3oU8ZsCbWMKOf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX/woWLyWn8DPr
 rHIMSl/VB09B0hkxtuVFgvu4dbCDfLUwqSW06w99akuU+7LmtY8m8YNQQJULz54CV3eLr0Kudwp
 +YgvrdlUeUXtorIvmY9AxlWMjyFW95M=
X-Proofpoint-GUID: 8PuoTbzAZm4Uy8fmGWf3oU8ZsCbWMKOf
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196429 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=6vjEpHyq_EskaYpSVAcA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX3EzIMF87VoTJ
 w/wVC6TWJNnna/lEiYgR2/ttfrX7IXLq5dELO4xkbje3ANiQ198yJSkPBcXGBtmfKx/4/xUXwXf
 CRmYb5+XLx2KpPSXrsbFCn3ze1AFxISxrZni24NTQfzBFT7qYIsiJhPapioXOjvuWx2c0qVnlHu
 rPdTTEJiaxMUrrM8vN3tP5Z53h9kdMlnem0eg01TmK6QtlEuAbdNnUTTFeulCYmXpvkaoHZrACu
 VxLn+lzB4SKVF2GF1H4ailN3fw4ESU9Z80VS1UFFRcSWrncgyEUvOcqRt2qZ8llnEg2jLnENUYh
 NB0dm52y2yCORqrcSZuLiul2r3ktp1Xa2PGIKUaJvFnkhssKbIGGWIUvH32lZ4QnpdYqlhsrrFH
 cqgTJBx4G4BhYFjGk36F3OLCn8j2n1BW/SGZdnNQC1fK89vHCjskiomdVn5IHsYuhN8tlflJ68+
 8LtxQdWabN/T0O8vqmw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

When the controller is in OTG mode with usb-role-switch and
role-switch-default-mode set to peripheral, the role notifier never sees
a transition at probe, so the QSCRATCH VBUS override is not programmed
and the device never gets a session-valid indication.

Enable the VBUS override once at probe, after the initial role has been
determined, whenever that role is USB_ROLE_DEVICE. This also covers the
dr_mode = "peripheral" case, which previously programmed the override on
its own.

Validated on SA8255P with an HS host attached: 20 unbind/bind and 20
suspend/resume iterations completed with no failures.

Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index fa4a410ab7e7..61fd2eaaceef 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -1037,7 +1037,6 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 		qcom->current_role = USB_ROLE_HOST;
 	} else if (qcom->mode == USB_DR_MODE_PERIPHERAL) {
 		qcom->current_role = USB_ROLE_DEVICE;
-		dwc3_qcom_vbus_override_enable(qcom, true);
 	} else {
 		if ((device_property_read_bool(dev, "usb-role-switch")) &&
 		    (usb_get_role_switch_default_mode(dev) == USB_DR_MODE_HOST))
@@ -1046,6 +1045,10 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 			qcom->current_role = USB_ROLE_DEVICE;
 	}
 
+	/* Force the VBUS valid indication to the PHYs in device mode */
+	if (qcom->current_role == USB_ROLE_DEVICE)
+		dwc3_qcom_vbus_override_enable(qcom, true);
+
 	qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
 
 	qcom->dwc.dev = dev;
-- 
2.34.1

