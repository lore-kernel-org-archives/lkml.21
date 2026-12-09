Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826141;
	b=U6IzZuPDFkgMfvB1eG3GuXJJ2n1iMTnEub64RoKEUT7ycDZTwZbwL5+gR+eBAluNU1X2
	 YEhJmCObKItSJJwpk/wa29XAKBQNH4GXmOTA/nVqcV43Am4QC5rqcP2xXXVMUKZDB5pNQ
	 NPZMaoTS18zobcLSyZ2Z+bWKzErrJwazDdxsZ5DaLiyl/qIkGmzfOrrlOoRGHjrgVz5X5
	 ttVAe1Rm4lcqaE5Ne5uPS14OkU9GJNgrxCZYZNcQleeWuICE9AYdFuEcn5pN0cFeHZIj1
	 RyRlV2zRfyt7XCRbORfxapPSL9/whJl8ncU8Tveaq4qadJMNaYviW808UDod6XqbOKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NsQHQ0Ntkq2NdOmpzAqPVNoGJ1LKmF2K1057dgwlzoI=;
	b=csUQwF1YvI6xBJK1DwlT+sWWU2vMQYw6vkSs1MUy+gzCboVo5ul2QXrcQ0IN1L04jDCk
	 vtLROi9mVibYk1bbyyVZNpklO0W1d76s99cg+lrNWIMGbhemHuUSramuaghSfohLvMUxZ
	 ykpWudneeU0sfQ34GLju+NR6pxsFpdg/Bo/HPa3QG/pOi5MhtAvEqkQU+khrTCX0CyP+9
	 UccID16ZuHDon/QgsJnf9/iOwUvv2trZCP0tIZGjKLC2vPV2mO3/1Wyhl1cpN6gqS3uUb
	 sDeXdgYfpTyip36x+tGu0APB5p65Nh8xxuqy+Y9a8r55uaA7lBzN7gjFdiXmuBpO+nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MM35xoZX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CN4g17Wn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5597606A68A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5597606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MM35xoZX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CN4g17Wn
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEqPg1063631
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:22:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=NsQHQ0Ntkq2
	NdOmpzAqPVNoGJ1LKmF2K1057dgwlzoI=; b=MM35xoZXh+mP+aGlbBz+JuwpDwo
	iQgwlhGHAcbFwTz+tHyjkk6PW1wL2llmKORbpAEb1GFSgsgyI3ZOE3S1RVZKn9Pu
	j9Ti6biJAI/9PJH8RMifWVbGvca0Whyt//Xeq8S18PpfCrGNA97r34mP8RMe3NzM
	kwYNuT3Oy6swT138o2kgF3N1hfXt8u8Rj7Xr7lYeyLuAhErmlIOgc4PiMvMuVbqk
	vRSF8YWD1H6bev3c3GFydlE6s/dVLo50PISC3YScPZ7ssMLdMDE0dRGPkTeuYJW1
	ztT0yZGzBJ2YoXzu6WQImF6qNomWIuaKQZ184Y/3tPHJV8HYwGEGOFrrvNg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqrtwq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:22:19 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f053f95aadso11178125ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826138; x=1797430938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsQHQ0Ntkq2NdOmpzAqPVNoGJ1LKmF2K1057dgwlzoI=;
        b=CN4g17WnOCbGIEz6w/W5e9n/e5IQW4xfyDMA+vEgaj0Ne1Nx2XTny/AvIzOF/V3EMv
         rWLQqC9Qtzw0ufH0uCmFvBqZAgFAtAMH+G757rz0fc7V4/dzEEzwqzr3pNdZfvdjAkyt
         jZqYtymCCe3iyr6BCAlKrc4fcnS+Fty07UK0ly5icJ6ZQV+L9oJkWRoIZDEBrboD492F
         oHwtFaEanRWWqCQPL8PFuGF7Z3XvS6LD72pWbJa2UAbw15g6whpgKtkrClkcDb8JL3Ad
         lIFLVH36CyTlHI/FTmtX8tSnTR9Ft5ZzqDVHBdWOLTIE2keQkS4J0OzUx4Lndt95Df8E
         C/1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826138; x=1797430938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NsQHQ0Ntkq2NdOmpzAqPVNoGJ1LKmF2K1057dgwlzoI=;
        b=Va75jVJ0SPIposl10Nmfh/A/3IKSrLYru2kjlfZJHs8G5VHgqQHw0PNP8kycMLK00/
         31eQKP0UPCKVt+CoPR8dqUMm9bz1HRxdUanVADpuVFsORVgnfvSBzZPuNZxkIORwH9G2
         /3ZHEfInFlJ0/ydfzdw7ucMuYJ5nH+7rcKJruBMql6jEIjOK1nvf2Ya+fv4OyyXquQR+
         AMWLUZozWQ5yRPYv9QdWptCK0EGjs6vu203uiYSSwhimqVxNov2IjEf8YGvyK2ISuddB
         3z6PBYuGh0LyJRdloWlHCrbmkAzi9fEe3URDi/eaMcCyh+v5ZR0232WDUF6azcW/DVhS
         Zr/w==
X-Forwarded-Encrypted: i=1; AL+hErE6qIHIhOknsw0krJXkWCrCGSEIW7YJ2+CibzyYfVpbn1CdD7z2LK+BymPyUC2VlXnb1k1DN4mkYikqbjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOhj8kyJZRQsYFEcv1ZO1XwFNjuNlMEAXmDQDol5WOCn+xCPhP
	fE9rWlgSfXem7haA5wXFlYnATvCgSw992V++zHRrN6Sy++wLVKEdlCMysLwYhAyHbvxpzusCQ/c
	nUE8ZHNjB21IsPWoHNvr0yZ8waW/+QPNReU4uQ/bldPR/Dg1+sjas5TR1/HHp7y/3caA=
X-Gm-Gg: AZFdTZeNKk4v5RAChCev/9WIxfiEHv6VPcSUq0tKpi9YeFpn1+UAwFDli3RDVtbbs9w
	UFjNr1lDMKbi+sNJqvA0EejlPLziUP1LpLJwyr3zEbXQENSCml0GJsAv8QoplvcL099+aR8O4ou
	/ZLDRb1fHFtTMsEGsnbyRoa7uhdYWyAeTBZWofdQYDXpx1+QWHQBsA4+gccNbj1vvDEnthCEZbf
	ItSbuMkUig0Gn88i6UmZP5UGtaWXpq+kpa6HmewYP32TCFtD91gQkSpKTnV+jE8Mdn9El/OkGEC
	kzHj5X61ZhrW7jWS3IkD4HGTmzfmcHXwKhbmrNXGdElJL7zeSDFFyPP+hxOF00KiedOeNhW11sV
	7mAfsT4W3XxnqzBnuWPik2laj94BPhH3+/CyRXj7XoLLCvkVW2v2GlmJqpeRAikcL8ecuWF3zLH
	f4KmGCUA==
X-Received: by 2002:a17:903:8c7:b0:2f0:20cc:32fd with SMTP id d9443c01a7336-2f42c53b58bmr30154905ad.51.1796826138552;
        Wed, 09 Dec 2026 06:22:18 -0800 (PST)
X-Received: by 2002:a17:903:8c7:b0:2f0:20cc:32fd with SMTP id d9443c01a7336-2f42c53b58bmr30154515ad.51.1796826138013;
        Wed, 09 Dec 2026 06:22:18 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:17 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 4/7] usb: dwc3: qcom: Restore VBUS override after system resume
Date: Wed,  9 Dec 2026 19:51:49 +0530
Message-Id: <20261209142152.3389756-5-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19641b cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=IFn2jvwIVmFqnHeiHmEA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXzrQnh21C+jVu
 B0opjER3Xxe0FNNmmtcnAo7W6XiZ56t382f9bwz5yo1VYooNEVrb4+kHXaRiY9ruSRGcUGCZ5mD
 RG0qvZJ9GrgV/In1chbW7UmiLzIf81Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXyfBLCvQuQSrk
 zP9EyUHzEtTv5b3rTnB3luWMoLbYlBVZxACGD6aOH3cm1WxNfJ4QaCkI0Adseyyf1yhRV/DMcFw
 eVrsGoc80pb/jwXNci7vkmN/36vfhBpV+eXDLth4+RWHufSmGcUCrbNP3Dt4E7o6aOjbcZi9UfE
 fr6jQEUjDxDYgzjxdrXxhZaVa+oZZ5C0zoEVRm1IfpM1INHuF2XtwtIwmVOXTf3iIlaNL7Eb/QB
 6iSWLFt7yWVraBaRPInFndTPZ8nu81g2nKLEmGWKHVeWbFkUNiCQ2XiJjjFkHxTi9yy+GukzQfe
 0A4A8K6U2RVqFGNFFUKSeg/UKQpYAfhPUjDjUBxRA9jIQ3WscyyVDapwv3QIHlRb11+AnyU+2YP
 6/h7nE4vM0OlF5r+UpDL4w2cPu193OhrYfaX/cHbDSUtDwqpUjUw4bVK1GlddI9J228ZWFLIWif
 HEPxC/7nDFpp4yo+/5Q==
X-Proofpoint-ORIG-GUID: yFR47u0AJ4s6ce6iwVgclfIfyIu8DKW7
X-Proofpoint-GUID: yFR47u0AJ4s6ce6iwVgclfIfyIu8DKW7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090054

The controller reset on system resume returns the Qscratch registers to
their power-on defaults, which clears the VBUS valid override that was
set up for device mode. Without it the PHY does not see VBUS and the
gadget fails to enumerate after resume.

Re-enable the override after resume when the controller is not in host
mode.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index bc2549923ec5..f718460936ab 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -487,6 +487,14 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 				  PWR_EVNT_LPM_IN_L2_MASK | PWR_EVNT_LPM_OUT_L2_MASK);
 	}
 
+	/*
+	 * The reset above returned Qscratch to its power-on defaults, so
+	 * restore the VBUS valid override set up for device mode.
+	 */
+	if (qcom->power_lost_in_suspend && !PMSG_IS_AUTO(msg) &&
+	    !dwc3_qcom_is_host(qcom))
+		dwc3_qcom_vbus_override_enable(qcom, true);
+
 	qcom->is_suspended = false;
 
 	return 0;
-- 
2.34.1

