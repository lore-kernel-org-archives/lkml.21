Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192064;
	b=tPUJcxM8CSX458CgsFG1qCTB8hkvyrMnEwu+GzaqGnKmDT7BpGoNQlk1dMPuptqaQ6R/
	 PQvy0RxR6CfwssA0f1RZyeynZj/kkWZrlfOww48Bo9JGAayG6LMqLFJ8FbYDUjIfnuu+H
	 /3S+kFHS8JewmQHy/ReXj3koSDVWMBoFUjavmXLpweuhbsKpHrgstevP/TPRiaFmSrYCL
	 UKNjHLKAMTbFYppYwx6Ek9T5ceL4rLCWUGwrgnZe24kWiuroREwT5GdrBi+Uj/F4krdtZ
	 idrkmqcVjPkPKXFJKNVzgh0oeHJghK/XywhA7fl2BXlOmjZSstL6aZ0DLRJmQP1lUTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192064;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=;
	b=aExleaKD0ZGEF+qIoYxYw+QVRDj7UN3xn/d6rEXpcEjCWOkYWPEsxanCSqpCPAOTwKMO
	 tGBtcWyP0qyz81MAkZ+72Ctk92qSl2hfmwdOrxuOA+r09ACcIW4gI4uxBuQU/c/n65Krr
	 N4KyzWyH5jgcS0XMbkNBy+3sL+QlvRHAcAFU3P4jmaou0dXdtCLkiowqTj4L1lyKv5oK7
	 LxZLtBPxGmhKIYMo1pzlxfW+5zawREJfLKqm0bC4TyavECyI14LeZmjSENQfiA4kFAz41
	 fvJGtjNr/dw+j7uyt687raakzNPjctD6adMTOX/KxIrSp1sA1YsL5nOCOLxilFuD4pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pGg6wu+l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xdo8Q3FQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90391606A334
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90391606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pGg6wu+l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xdo8Q3FQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u5FE3583955
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 06:14:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=; b=pGg6wu+l0Uy1xej+
	UlQOySGEAbe6PSI2a38E4hENVM9I3PAsjCGkDiqBn9pU4mn5xPMhqtTD+y5S3n82
	Maboy6ScbH15dKXzpZ/ATEyzsC6iie7e07HEYrlRibxKe+3rLvASwtypcUEOPl7D
	Ui/rAoXXpspyvg/vzkVVKDtN/M6wEPi4ZPBZJUO/N8GwE2Y73/pzX5EACeCNr66+
	OJmOpRh+xI8vz3mc2SZHLBJByjBF9mqN+Xg2dPGiQ5WfmIetg10LlgEs3CfWOyvN
	CI+ul5gXOIigxUYToc+EXDV3lYwtvH3NEckcymy/A0jhNKOXeo7fbdUxnRsVCXPR
	2/bWRQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vjscg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:14:22 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3847a8f4e77so1707034eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796192062; x=1796796862; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=;
        b=Xdo8Q3FQ7UG8VShEXRjSumxVowJsKI1vzrQJxE0IKEqYl2PxVxForeCPY/gJDDqGp5
         a750m15PjTzFF9iB8nIyMez0q4kud8a3AT/dcftN+LxDNopIxXOsKuKS3Wa12zR0xWMN
         9/Mdtg/jrqFcJoZATZBhbZR4W9EcrzFihX/EP2NXV0rPM/pBPiSDg29MTvLEjviua3pT
         BS73XfEt2bHP9EwsjSu/P1FN+I0h6vg8ZZIE8+7kBLf3Ev+I0eZjL645JbF+qR1viZ5x
         srNqz4p9aXaoXRCeibda5tZUt5sbWbqXJUtePmgUQ8xWjbSEtkbR2RT9vFw9Mw1JGZfg
         lbfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192062; x=1796796862;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=;
        b=gzrpbjCZ5JYk9Tawx9l8CU4l4ypeDJRQ3pBIY+eMrlPKZde807500RZyUwYDcVEFlv
         ZtoeAgI2EEIyWy6VnzFV4d8kR2zyczuyTJ384fuNQ7sauyFQGbn1uD7JsU0ahfNCHYqg
         so2WQmWJ2AYC9hcKRMPYtpGF930zy9SivPWXQ1VgjVsL/hJrUVDQkwreulv+Yexfv+JR
         afzPXsFeCL5PeSHPnUJ9P3GXCLY8qxX6M1Z3YS3Zn8K1+ic6eLs8X2KRhe2zJweJPbkt
         JEgeYpXA0Qn/WCixnpV9qNg3AMCHZ+RMHlcRua8UAKc+jKbzy2+xCRWXm0aihULfJRuV
         OQaQ==
X-Forwarded-Encrypted: i=1; AL+hErEEAXrpoBGnzeMLVS0EL67pAvYhhcG4HirOuk4ljOzKsWGQ1fHyo38G6yZc/rL716iEoTbQRvaz5BvVVTI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zTNUf1lKPEzHKbNeDRuKWYSxy+iL4R1U9okmi+oV6chPkRyOf
	io+iAG8PB9kKZ+LWKsZ7K6UA6kbgn+2HowOSVVy35UjQzxLdOlYQmm0ldKJWVrROb3Wdl3urM5v
	YVK7p7as59GIqaywyxTbsJZHVfhBsJACyg9Km11EeNMon/N9nghPqIL1d2pBU7Y0ss68=
X-Gm-Gg: AZFdTZfGTLqRwCuT5vjcVeVGm9+pA//rh7j6+0yacIQ/YjtboizNzDbGVNkCEFDJcoX
	Bpu5ipcAm2XNSxGj2d/Zbwzo4jL3t3h9x3o3B7qz5QkXDVBlCeYE2JXXfdldKnuuqbIAuOPuEl3
	YAeFDDTHcjzBhMhcj2LD+2ZQRCPei1hA5f8QJQEJee0vEPXcfgiUkKLj9juA9IkXH9nsS3iFbz3
	4OwJ/Fqd3iP6M5cSzNE7/gsmFhzouv9T3uRBufaA7S4bIn6dS1Qk3jVVaOoOhYeDcgDoIyHnfLO
	AQWzcEoB3Kkr3hNlchbKFddMu0oK8hJdASSdOVl4vdJKLgSHjaY6yY+Dq77VFtKIXdR7eSuP2mn
	8kcwkAaOSkq23KUZWPADFEkPWsM+cQ82i7AN+lt41ToNPYnMoR/641siPLYIOjwUp4sU6hWJg
X-Received: by 2002:a05:7300:6025:b0:384:cea9:a109 with SMTP id 5a478bee46e88-3856925debfmr60679113eec.0.1796192062045;
        Tue, 01 Dec 2026 22:14:22 -0800 (PST)
X-Received: by 2002:a05:7300:6025:b0:384:cea9:a109 with SMTP id 5a478bee46e88-3856925debfmr60679052eec.0.1796192061383;
        Tue, 01 Dec 2026 22:14:21 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm127308756eec.26.2026.12.01.22.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:14:21 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 11:44:04 +0530
Subject: [PATCH 2/3] power: sequencing: pcie-m2: Add QCC2072 BT PCI device
 ID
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
Message-Id: <20261202-b4-qcc2072-aux-v1-2-9e43386e5417@oss.qualcomm.com>
References: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
In-Reply-To: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, quic_chezhou@quicinc.com,
        cheng.jiang@oss.qualcomm.com, shuai.zhang@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com,
        mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXx+YvJeWDlqBV
 v0WgoKlzhWl0W63B58dlNMOF6zyEXshGjVfu4J6JsiB4RMjFWW5+nrTGKJ9XbVSp/TtiVDFWnZY
 j/sxEEol5gPFYZxDR8DOwOzNC5buCNoMSCJ09SRHBSb/u2juxYwH0e4ANQs/6h0wsbcg8/A8T+6
 6j06pEIG23LVmdq7zN9L4vJe2nMICMH59PfLs/7xbZQ5BBdwOSUxfwq+fJI55LDLvv6R66vzQzw
 bOhdEtq0H+gh5ggPcnnwHfRuabqAJF8u7BALWiL3m+YK3PJMrXav/+Nv895QCmw4Ga6XyinQKKF
 X7JIb0eFWTHlOgFKLezwgYNrfxNS1HJ/K90G4B674Dqnt/yIyem6S+h77+Owe2rWToOO/9ojNXh
 rT/EmoWHL9z+CdAl96weZzcMGox4+seLXBI+vwBZLLbiQuCrtgs8hHrsmb+IagVCj35SRmGNlGo
 JanelN9Em5E8tw6BX9w==
X-Proofpoint-ORIG-GUID: Nl0VWVVuF9cE26SCZev4BZpkKzVZ5YfZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX+SrHjO77n0fQ
 X9izxU40LlnwxN/tsX/i9u6KHo8jNe75WFcEkp3I+UQGxOss+v65dYprdJbYdQ/QrLMqFbKQwZK
 jBAYD04MSowZB8VZTgSdbAHsqpVO+xE=
X-Proofpoint-GUID: Nl0VWVVuF9cE26SCZev4BZpkKzVZ5YfZ
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fb73e cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NI1D9o_0yyRGku4bACMA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

Add the Qualcomm QCC2072 Bluetooth device (PCI ID 0x1112) to the
pwrseq_m2_pci_ids table so that the M.2 power sequencer creates the
auxiliary device for its BT interface on enumeration. The driver data is
the auxiliary device name that the Bluetooth driver matches.

No devicetree binding or compatible is needed since the Bluetooth
function is instantiated as an auxiliary device and not as a devicetree
node.

This is why an earlier version of this change, which stored a
"qcom,qcc2072-bt" compatible as the driver data, was reverted: the
compatible was an undocumented devicetree ABI. The name used here lives
only in the kernel and is not a devicetree compatible.

Link: https://lore.kernel.org/all/9cc5af16-d95e-4f10-8b4a-5e29c136079c@kernel.org/
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
[wei: rework for the auxiliary device based instantiation]
Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/power/sequencing/pwrseq-pcie-m2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/sequencing/pwrseq-pcie-m2.c
index 3ff21fa33e3e..e11bf5a28b0d 100644
--- a/drivers/power/sequencing/pwrseq-pcie-m2.c
+++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
@@ -242,6 +242,8 @@ static const struct pci_device_id pwrseq_m2_pci_ids[] = {
 	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1107, PCI_VENDOR_ID_FOXCONN, 0xe0ee),
 	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
+	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1112),
+	  .driver_data = (kernel_ulong_t)"qcc2072-bt" },
 	{ } /* Sentinel */
 };
 

-- 
2.34.1

