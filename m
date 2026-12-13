Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126752;
	b=3WbUP1fyJc3ljE2EYj8A0EmhwkD5nTEbI7HYSE3d6H2RJHRt/L3qQc8M1BrLpQ3b4js6
	 YosNOk2IeMs1aUX8RTqz8GJgEBky8LAJpEde4FvNpVDHH0DDRl3v6wpUrBNFAclUObsKC
	 1Z6CJQYUc0ciB6YRd4jrbWasoYNMyJoZMSpe5lX/i167mESzdJGtenfGTsOdcBOXo2jHb
	 JXd6BaL1hexBPCHJz1wvcywCsAkEF2I3NPAxEs+gSanqhLHafqeUNO/MZC2HRvvo1q5+x
	 9G2ppGDGPjOBx2ByH914Hd89RwMW6PSB8a8sWNtFfqGkwvUYC1H7lhKnu2KHq7Fh9GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
	b=oUpphT2mrcYjc7qoEZddhiMYRo7kyXq+g1682Yv4OBZMAVrgRg7zOsg0gwZNCsELNAQj
	 4HYqSODsBYTiRGxw33CC0+Hhw3aMH9Nh2YL0gJu6LMFBcqLeaACfbEg6rVJkf2ocbexQv
	 NIPIok+vLp476caMDVGc0CPGJU99MyNHsmRRsezAgdUoucBZMEd1gQ5fxGSDLNqk/B8U6
	 j7nRH+kXIFsyPIWOAsiQRZ0+wClXkouwAP0s5GbvEfx6Eynamsqvap4t0Mtw6ZvGDhX0j
	 /duHndO672ca/NtxFmTgF61xIpcpf5/J9OIFT2xWzv3ukbm2CW2MRYrVxSE246AAjLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qz6CwIOI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLszBnUP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E58606A681
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E58606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qz6CwIOI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLszBnUP
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIahnO071272
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:52:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=; b=Qz6CwIOI+1J7C3WJ
	o27hxpAXDQ1B/YBBoSsSHof2gXbgRdIdytjbSPvbeIKJh+qr5RW1ea5LsRG+OilQ
	+Dg5j5Pup2wr/YcAyYu31i+izSg7G1qeQz7/16wJk23SbuD9c2A13emuPh/YaunV
	xUh4cbiplaLetZ+/Od3WT28uW5ks7+wUqGpS8ZQpr9E6zd6EZeZ7AvCyWnxoV/Z0
	fe1ldvcDYU0IA6bu8S1XFY1wUI+HlENnsoFpM2s+zYPSbisshftetXfw487WMq26
	k5AwK6YhWw4yCsE0wJGuUP1n50exeBI49wPD1oi2y0hOqwHkbv6GC+g6rEYCyNIZ
	EB4jdw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkstgt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:52:30 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5383d650f2dso51415991cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126750; x=1797731550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
        b=fLszBnUPVD8dI4GiLcj/xoi1pGdnjMmQKr8G+xWa/C0qpjRWr2TNJ1WrLN9QqvORKD
         uj162xzvD0k39vdT5kyQ3zeH3OVkhu1G1+kwyYvZBLuhERdKeO4jreWrKBCw4PBAQu3I
         Kwjn0ULzPiD/eZKI4bajZGAQ/pYnUUBPG8dmcg5yzJY3El2IdDs8cFu2JPDBO6NFdIOU
         wP8yohTQv4qhBL8AGdM0BWk3hdQJVC1387r2a3ijwRhzb9cKfnIQO4ofilXZqdYxDHq9
         cLC3SUguTs/K0HqfAYYTsyJ5r7yEZs3hrlNldrDlghnl4eydvyP8vejNGIeb16WqAdna
         pFjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126750; x=1797731550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
        b=lq8PUVH3ekWaHkb++7F/gCUlcIx1Q29w68g/taGhezQpyJMsGhKkoHchh+r+evsIlS
         Q5X5saprH4qsGvjWmbpQQ9DV0J+Dgr/aNw115+FgG21E9viRJJjtv3RH0QpkNssZojPy
         Wj2OmkfTEfrWqxggulVWyI9OmVK48loC3O20yUoIWrPWmFQuqL7U/N3PsTfES7faN2iW
         Zbdn8bVlg9MepVjsHSxZjyYTdjMrIY2rOH4eVAwUru3CvvGKecYLW7SuFcbNpf4QTLlK
         nk3bdo+u50lPEhWR/AlTgPygx/eMUW9XsgJGdk4x4QZYsGyYNCzoPo0kGB/ZFWjbstxM
         NCJw==
X-Forwarded-Encrypted: i=1; AL+hErHaTMTV3KWz8CShp5WMbloXXqker2vzie2g3TCwslk4HjB3U5sPgA9oR13Ke2NVZGSgbRZ2NECu+ake1NA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8O8Xtlp9QWgC7TJtufvRcUlTSvdxodhDPyus52yAlOvAWGvlC/
	UO3bs+xWqMVcIpvx9QKeHZ2IiST4iObFaXQW7duQ6geQifhhWFxyT+6nlaHMPtloeeb2vK34oBE
	VfgTw825XXo1JPohRJajsGB6/N7NSHZHgzo8aFHfIERb8zRAlWvnf4Vkb9U6WvrQZMP4=
X-Gm-Gg: AZFdTZd0aX1NR2C85KmXbEL1bbe6HaxqBt7PMxyLHp0CvDwr8IA4gd8eIAYkXXZM9eo
	26E4IyIu/Nz8ED1CWJe8+k6C/KvXCQuYHes7p6HM0WhLQC8W0WeQsliSHDm/X6I6LQzDkYu6z29
	CFogXS6yBoulPBndH+HzCVL6aRjDhbrJk8Wc/rEI73+8XFDyEw4+jXYj07W/I1hmqPNkYis6ixN
	0s0aljtJVFXyUMLQq62f6ju8rxg08SiUUrESsuHNWv93ix/lTkwSiPHST4qUf7qPDyEJj0l980X
	Z1fww0TQEqk+ApX+JNzQbA/z6NCfqiANq1a3/92KmeKHI009znV4POOKtMsC8Q//hq1/zk4jw3i
	BGVjV0o9PATZ7tpJUL1XOZAfQepe/EdyZTrq04rMGgYAWLlPr4FrpvWD+AfA+vHiFWehno4lntO
	xeJYhgqP8NHs8Un8YUf0eip5RFHbnU2+4rwBxnTnyGDiXWDNmRR1uh35YifaBSSA==
X-Received: by 2002:ac8:5dd0:0:b0:536:5ee8:cca9 with SMTP id d75a77b69052e-55eab583700mr45101691cf.12.1797126750194;
        Sat, 12 Dec 2026 17:52:30 -0800 (PST)
X-Received: by 2002:ac8:5dd0:0:b0:536:5ee8:cca9 with SMTP id d75a77b69052e-55eab583700mr45101481cf.12.1797126749676;
        Sat, 12 Dec 2026 17:52:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd0e58sm400085e87.51.2026.12.12.17.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:52:28 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:51:37 +0200
Subject: [PATCH 1/2] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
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
Message-Id: <20261213-rb2-bt-fix-v1-1-2921cff85262@oss.qualcomm.com>
References: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
In-Reply-To: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2091;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vb5ZDIMVwz28GSw5MU/Bopuc+h9h8RpLgiK57/kl0eY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfpVsZtgtwifObgOr8843Ry6mM8OSUWfhgf5t
 3Lrx7iC3s2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36VQAKCRCLPIo+Aiko
 1QCeB/9nVie1Nmr7SEp8St1jqM/oE9U8IUj9FBWsvTo+qgA1g2w2ps0Ot8abhCJsJ9N7vEPOmg3
 vwiftNdhBImcL9nOHc3X25rKvoKKtxo4R38qoL7NJKmkP/f1+kd8i+1ZB1OqVYgZSD2ZB2yTAo5
 68gW5VtbgdMmaVUbEqmB9omqYKmmxPu1/xYeIQgyIO0K+8ov1g34sDHqvrFXTOYqR0CHlZaoHPL
 xGJHooyDhSJuxGL4j4xPHh3u8Z2us21v2u+HKtf+z8+Qb+4bEgcKbS+CkNdh03xm6+enuNU5Ugm
 Kk5OZ10LXfTYiTaykAGS18JFWiaPqXzQk7bPeoDfEb/eIq/Y
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX46VLpXaDEwne
 LxbFuMS3SkKHLmFcffT/kk2HEsP+uqtSq7EHlPntER0NC0fBLMwLEbwo9yqai3DFuuuO8HOQVgc
 QYy55pDoY5XATWguR+T7TLKEvosOw4M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXy3Q9ls8pWuee
 yegp5H6sPzU1PZtw/Tf78LLhEEalx46n5CkUzQoBUPkpJT7prYeVJZ5N4+fBXaGDxdPqW/wsTE/
 ysFkgDX0lqXLTg0rDWsPzez/IXMPoMWyWjN/ykvWPRU95EhTpToNIoinrEZUBylFdZjX2XYH1SG
 Wo4bv6Q2LEeRfd+AAzCSQ2w9NZzVSs/9/kp+hDayHUUXwX6w/dtbMNZHFGn7+9QIwkGS4Osf9HO
 ASVNG9NtuogjNnj5IHotbQmpFyy/9olpjdX0qGXhuC06drrz9w6xOQ31fkgFd24z/9pQtTncUY9
 JFUsPxQQpTkuiOZeWJh94rr6m/oHqq6hPFGImF7bVJI7Hul9qHK1asEFCAqsdSuT1vW/AMjUVhf
 Y8uyZfstct8XS5okBS3lM1KOaOsybjmR2NkDcQdkHAiSq4vhpmlu3mP/iUizp1VT2zr5BSXrefX
 1dpN86qhQXymmLPn47w==
X-Proofpoint-GUID: uEG0ziaWgSztZoI20jhuI2IARg3omzuS
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1dfa5e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=jbOtsAFOC8SzzrdQwKIA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: uEG0ziaWgSztZoI20jhuI2IARg3omzuS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:

  Bluetooth: hci0: command 0xfc00 tx timeout
  Bluetooth: hci0: Reading QCA version information failed (-110)

Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.

Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
considers the default state to be selected. Selecting it again on runtime
resume is a no-op, so the UART doesn't receive anything until the port
goes through a runtime suspend.

Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
platform") depended on uart_add_one_port() suspending the port before
registering the serdev device. This is no longer the case, as probe now
holds a runtime PM reference across that call.

Select the sleep state, which has RX muxed to GPIO, before requesting the
IRQ. The following runtime resume then switches the pins to the default
state.

Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/tty/serial/qcom_geni_serial.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..35cf65c240de 100644
--- a/drivers/tty/serial/qcom_geni_serial.c
+++ b/drivers/tty/serial/qcom_geni_serial.c
@@ -20,6 +20,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/panic_notifier.h>
+#include <linux/pinctrl/consumer.h>
 #include <linux/pm_opp.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -1995,6 +1996,11 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
 		goto error;
 
 	if (port->wakeup_irq > 0) {
+		/* The wakeup IRQ requires RX to be muxed to GPIO */
+		ret = pinctrl_pm_select_sleep_state(&pdev->dev);
+		if (ret)
+			goto error;
+
 		device_init_wakeup(&pdev->dev, true);
 		ret = dev_pm_set_dedicated_wake_irq(&pdev->dev,
 						port->wakeup_irq);

-- 
2.47.3

