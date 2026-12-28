Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465918;
	b=WD0i2WLhBf4i8zuTrxGwFRPDk6n2N/OhwSsgxT7C9S3S2YgC0wCjdm6lol1Z68UyTPNk
	 r1O+XZ/w1hc26LdJaCnOrZNEcIzri5SrmINKYSvj9Jep64y+g3GkupaJT8OW3fbRz6pKV
	 sAAlmPzgtcvatwEVujgLtGmH5+4WSjqmzSOyd8CzhkKgDDd3J+LZ9r2amu4sSRDeDoz7I
	 eL1uG2MJBdUabfCGNgBFYvqGQbORlAyJW0KITNdCZcqtzTzNJg4UEC4xRHpQl0wrYpGWd
	 H/8zwTkNZSH+z6oNvKHx+BWbleiPXapxr0Gf/f+tHf/FPu9XSa9btRi73bNUs+W0FPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UlKjGYPi1670pQUltdNaXxYIcCCp+HzxerkhOGXf6aM=;
	b=T/tgZUJJHaYmGUNRaGmHjb7rLpo25O5HUhMMzwRGjR24xk6wH3Lz2ncGmUe/ty1vjeLU
	 r1MhnhXV8+w20aZgc/a/MBeDzidcywju3tenQIXUALIEfJ8E+iQNeVZnPsUd5EVKTnKVv
	 Oj9GsIFrtUIy7aWjLg4dNJP6Yi3r1emPnqxAlslZpPCaDCa0nnJYeQP0I3+pfV6RTM3gM
	 BpHxI+MAJHbcnua4GcEtua1KccXgEYm3BOytN0DTidZOmY6OGnVmnaBYIx8DpVBV9mMVS
	 nUsXAcTs2ievWUoD+cUR+Y8dOHdN9O3e7jayC55CBCe68N8qWz0SjQYDTPgQuWZWO6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5GRrvoM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkyMrO+n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA62606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA62606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5GRrvoM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkyMrO+n
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBqGoJ4129595
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:51:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=UlKjGYPi167
	0pQUltdNaXxYIcCCp+HzxerkhOGXf6aM=; b=I5GRrvoMdGV5544OAGR26dAS5H9
	VBSqYqHrdifM6/r2ogYlx9CBbwZ2+ycYpr2XGLDwlCUgUq1QjpltexfSEe4lrW5L
	/BZb3Owt3wQOUHGz7lAnbK5q1UVJRhkn5LhusAeXa8ocA4xKSVaBuiArmC86mQv8
	ws/B54LVYSmipUzhqa/HlRR94GmIEBu0OGj+ufBC+x9IiY/0XB15ypFevKkBIxyi
	gAJRlBoFuWStCga1+d1G3iqhJQtOuYkfaxYDXEWoKQygBNHg89tHwrfqQlrqa4Yx
	0Sx4IY3uxwGmQVDyoXznOwSFHLbMh+Wa22l1c8YlZnimMvQ8SDlgdlr4XyQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juphn0ej4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:51:57 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc38e4292aso1933046a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465916; x=1799070716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UlKjGYPi1670pQUltdNaXxYIcCCp+HzxerkhOGXf6aM=;
        b=CkyMrO+nnFrqAaPjn6F9bfFT2haj7oyPIiZ0h3z5YpYe7K5w7U9FuXTNgAdRWPSuQJ
         3GNSy94W2lZEAf5KnNjMAVmUYMsNmIOdfwoDOGq5ksS4OP9am9dtxQZhor57an//3p7z
         sJz0cF8Mg3Dte7QZL2YfrIUuYcIhbNA2tiQNPVcoBmsBNrmWVmLchk9UgBxEOxEvgoop
         KJyhhCLi402eH47zr5Ma+/M79gnkqHtG2Gvb3QT65DzkglqYCZ1UL4Kgr3yNWpAK+zPg
         nnBldY0/kuItniuFrA1FTKZEprptY/UcsLe+iuh7geJCENjRPF+ba+dvNOU5uu/Vlcsg
         sePA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465916; x=1799070716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UlKjGYPi1670pQUltdNaXxYIcCCp+HzxerkhOGXf6aM=;
        b=DV7VP/z3HgkZp+6MPx6lNrigxbE51EBEV5T7S3GLxMep5JKRhxRc/GQHAKQm83LNU5
         Uj2fOBUWPU9/2kZlM50tDjVgs57PCYPu85Br2+Yrh6nFXiJjQA9nQgzrmILR8pb7vYyF
         NTCxyacQo+HWuXHnxPkTFSUDsvWV+FMxylbMIa0KrR8O8nEX34c6v7ZisYLmUl/Z9PqK
         ObAQ64bCLKwDCgsjlsez4hnChhah6vMMxxKNAqLS1GT1+i/u5ZBm1bnEUeRP/Fc22JWN
         asOSWYRz4h4eSEbhXQyIi6Gd4YeUdsITcc3TAFvdCw1ZGmCCCDwX0TGfbkDYgrE6AYpr
         igUw==
X-Forwarded-Encrypted: i=1; AL+hErEzPh3XcUz54zU9Mni0r1fF99QOQk4nV4abz+epWTDRBP2xSK5ra3YShhwt3hVJ+9KPEoSZqvFTHTXNeF0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEK0ynGJNN7OeeIA+ONi+hKCMolq1d626ELCePCZOjkoo0qFx3S
	hwfq1rOWIgPY0C4TsuwPuaHzveBfVNRnCyzENXh04oy+piZ4AW+EsRr7HBvgNANjn81R6m6zRR0
	vLFFzTtUCLXGHmoa9Edvr8ETCpLcNaPzYEpaKn1yYNfVwXoIhUqiK48LM1ig0gUpNLWQ=
X-Gm-Gg: AZFdTZcNOr/rZxUCvP/jaKfXp4c+LEqbhvC8OCDsgtm+rfg2PJTikuGcvEXfanVT8cn
	234/urFlsKOCjScWbIC+PwYBuBJuyon9iQDNnRCqQUM8Ee+pTrsFMeSdP8DRCRhm4a3O0UQUgzn
	5NDdXbQKDM9FNA7C5Uf4WmTCOWWI7AHdw+05rB9QZziTtbhHjJdhyxEKH1BVR01oAXllNH7j6ji
	3NVBXQHZDX3YE/OFwBrikZs5KILV+dOayQ3+KuGS+sVC/aRrqttEZ5tBFRBo+JBhKniv41ETwys
	h4+8E9bbVQOzy1gxxj3bkEwnGb4MIlCgRxSMmCXxpbhls9QCFs8y1WbkvLDAStViZRHtV7t7Up1
	DK+h8TDZjUZaQWjNvXQQ7NAV5uFJWe352DTAf4XxCBxSBHFeCiRudf1Z1AAn0G9x9KdfiZpE+p1
	CXtIFmD4r+icFJQUQ=
X-Received: by 2002:a17:90b:5287:b0:3bb:c456:a8c3 with SMTP id 98e67ed59e1d1-3bbc456b1acmr13810852a91.47.1798465916308;
        Mon, 28 Dec 2026 05:51:56 -0800 (PST)
X-Received: by 2002:a17:90b:5287:b0:3bb:c456:a8c3 with SMTP id 98e67ed59e1d1-3bbc456b1acmr13810829a91.47.1798465915784;
        Mon, 28 Dec 2026 05:51:55 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:55 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v7 6/6] usb: dwc3: qcom: Enable VBUS override at probe for default peripheral role
Date: Mon, 28 Dec 2026 19:21:15 +0530
Message-Id: <20261228135115.2721732-7-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-GUID: t5BzOD4ui00BvFnWfk8WnupljMH9oxlU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX0I5oIKDlDIk2
 A4J7tBNDZlnhSYf3YYTt5VHsZ6R/3RoVsea74PcWHP544ZOz0D+RtNslMj37ZN8WBUuNpCaWUXu
 05gcV8MVl7ThkX1ABW2/YL8GuOZrwew=
X-Authority-Analysis: v=2.4 cv=OYMNnRTY c=1 sm=1 tr=0 ts=6b32697d cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=IuH4hWJJPPFG7NThT2EA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: t5BzOD4ui00BvFnWfk8WnupljMH9oxlU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX3UTmz2ujpTnZ
 /kb9+tgM0xEjdnbO9qUgET9q99taQDbTWS1L5NSPMjFdLFH0mtobWY3Bxqmf6MQ6Y5OCVXrx/mK
 KqiD226oMyA3KHTtFbgXgp9sYwkAr3KEN7t9fMqFS+bqn/tYk7HDBxtN/0I06gDHrkK8thxM5+N
 ichBTP/V2XAr63+ROeO9K7xPQe4uH/rvuYE48RpXyEDXH8jnC9VOfrpDd/xGDXa1cbpCS73XTms
 ExbOHGyESuZ8O/M4TFi35l0Gisn8r9+wVtrRMxCtZOr+qxHS/LL/RlC92m93Xd8R3R8+jASaqkp
 wMBFp1/UjblOpUFVehfu9WUnHYqiNpVPtBIodn/+OnViLcueY3D6byqegPYEvqxlAsPGW5BJbvW
 1E7pzpFZmaRxDx2VXKJpLLCp29YlZ73Oz6gztxTALUs+6sDvZ7JA2Q55JDnx5H9unesxjWJLVBs
 pQ5GpFrYjeqzIUxTjZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280054

When the controller is in OTG mode with usb-role-switch and the initial
role is peripheral (role-switch-default-mode set to peripheral, or not
set), the role notifier never sees a transition at probe, so the
QSCRATCH VBUS override is not programmed until the gadget is started,
and the device gets no session-valid indication before that.

Enable the VBUS override once at probe, after the initial role has been
determined, when that role is USB_ROLE_DEVICE and either dr_mode is
"peripheral" or a usb-role-switch owns the role. This also covers the
dr_mode = "peripheral" case, which previously programmed the override on
its own, and shares the condition with the system resume restore. As
with the restore, it is skipped when the core is built host-only
(CONFIG_USB_DWC3_HOST), even for dr_mode = "peripheral". In OTG
mode without a role switch, for example when the role comes from extcon,
the real initial role is only known to the dwc3 core and this driver is
not notified, so the override is left off at probe as before; it is set
when the gadget starts.

Validated on SA8255P with an HS host attached: 20 unbind/bind and 20
suspend/resume iterations completed with no failures.

Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 91f4d638b0b0..1dc03be01379 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -1137,7 +1137,6 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 		qcom->current_role = USB_ROLE_HOST;
 	} else if (qcom->mode == USB_DR_MODE_PERIPHERAL) {
 		qcom->current_role = USB_ROLE_DEVICE;
-		dwc3_qcom_vbus_override_enable(qcom, true);
 	} else {
 		if ((device_property_read_bool(dev, "usb-role-switch")) &&
 		    (usb_get_role_switch_default_mode(dev) == USB_DR_MODE_HOST))
@@ -1146,6 +1145,15 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 			qcom->current_role = USB_ROLE_DEVICE;
 	}
 
+	/*
+	 * Force the VBUS valid indication to the PHYs in device mode. With
+	 * extcon, the initial state is applied inside dwc3_core_probe()
+	 * without notifying this driver, so in OTG mode the override is not
+	 * set up here unless a role switch owns the role.
+	 */
+	if (dwc3_qcom_vbus_override_wanted(qcom))
+		dwc3_qcom_vbus_override_enable(qcom, true);
+
 	qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
 
 	qcom->dwc.dev = dev;
-- 
2.34.1

