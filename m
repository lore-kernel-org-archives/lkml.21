Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388297;
	b=AO6xIa2OEEJU7NHmJPUie0H5T5niikdrf//Uqre1/WqXqUE3ZZYqqQfDiqoqc3yGKzEP
	 6j7mxOHRH43nY+quOMYWFghW1vYxNOPid7UHDj+EaNo6vGj94r6B7LD0J7hSibgJVYyVh
	 d1WG84DFeAet8ZW/KgGceGAHLR5b0bStjq/g1lnXOScNdfqWGwJE2z9NnNblYV6tjRxIz
	 WAp24VUw4M8z4e92Ws8m/Pt3IN06br/MA43yxXZrKDeCssCsqnr+/LH9esG6lnM4JTLTH
	 7yfniz/T4TjLhY9oi7dLvqDE2E5LJ0P8OCxX19+DoBcQIHNMSCoGUiGhDGoA3N8cbJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/jH5UBEP8at8zlx2yc4K+mYE6Pl+vD80MuCv5cFppIQ=;
	b=bsnLTxGLo7M3kxQYDy2eRXsYwfiSuBCn94gW5F0zXSCn0Pn5t1mApqlQqBJcpiJCp0nX
	 pR8euo957rmOyWn2mlQdl3IRhafgRuoZel89tze73klEWIcLy7uor4e1+pHXDeR5niiH8
	 KUzqoySZX29EfnPUH5suvtXCHhxsa7mDnjwvhFLyoiPGm7wj9xqa0hgDF6dnU9p9UsfoR
	 Rx4LtqmcSC62ZrMrhXeBvvp/b3Y2bK2CA1Ff4jvcz/Ay1T28ItoePsrM5QcYDq+Q+auY+
	 jmIb3XxA/lkb8cC2mcLMoYpdDaWVOBh86efuwjVOjQuzpzCHmTLSdWpSuQfonQspdqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j+FmH35H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZqWQtV9Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429E8606A68B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 429E8606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j+FmH35H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZqWQtV9Y
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG23xYd732721
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:31:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=/jH5UBEP8at8zlx2yc4K+m
	YE6Pl+vD80MuCv5cFppIQ=; b=j+FmH35HEoUUjs0g7Lvs5cnqPmXG/JFpV5QuSP
	InT4MDkcTV53iLDTrPlyQslz20W7/WrCswIV9PFPJNSxNlrZDwTBWFrxYUG4Mr2f
	Ub+vuufyDhWuylbwYvV2CbgE8skPGpY0jEYqe5CdloWWSFQWIp7eJF1qArJfcf9s
	UUuioK3bikVizOuoH19WPF7pQZ83kf6jDyGtx/QWVnBrXBSqc1R6yQgQsFmOyFkh
	18G+OzT0+Yp50Gte3A8Q/w8wH87agukJl1O/3gzz8DILmr4GhV0ZymU0Pr6/RGMk
	zfhIRBiLV6nlnCIWQhAxvXdOKnLL5kohGbeTFi+uKbYpg6lQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjg2vm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:31:33 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389adbf78b6so143425eec.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797388293; x=1797993093; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/jH5UBEP8at8zlx2yc4K+mYE6Pl+vD80MuCv5cFppIQ=;
        b=ZqWQtV9YcbG8H7NmDJEKTvsBVHx2wkrDtzdT/ekxJTaZHGzJ7VjlceR5r1uKIivoX2
         hoNROv4yJ6SVZdluqIY+RAv+oyTolQiV8mmOoe6c3/UOn14fjHUSnHLLphEWfxqN9SvX
         nZFmZlFWv+H7HqhJmnZfNJ/2hevAdo5skRfnXAZTNPU/8+vU3JgYGMH982uIqKskRsGR
         kR6grDDVnBfWiQTRefFYWd30tS5EQF3gOoeh/kV0gkydwjf+XpfeBFqN3UW0wBYw0dcP
         76fOAqzhNM9BB2ytT7N0HabVfFCq7fAf1rT222cJZDRH6JScmpFyoFZgyoOTvrDROC/t
         kYtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388293; x=1797993093;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/jH5UBEP8at8zlx2yc4K+mYE6Pl+vD80MuCv5cFppIQ=;
        b=nERJTizSVZvv55VvxRp3ZPQOb9WXIHulIAvJnsa33ydYpXYHejIY5dmGsZT3olT5cl
         c1EJfrawN+8kGpL7ARIz6w9AcLJlGpPCGv51gFcBaB02m3yY2WoX4voWqR3tI1c25XdU
         1jlMD25Ywc6HZ6YCjbja0BfVJOv4pkC9PpCnqcWmd5Qw+L78V267X4GiCmFnL0ux6uO8
         gOf19ladz0ZCHp0sASgJUDO44Pu7WWTstsoOHnpbBsfRxzqBe6ds6jg0MJ7MF8c72w2L
         F6HIERQ6noNE9o4hPG+w09cvpe9rygD2gtP55PLCihQcCEfdKBX1qTRpWbnAIJaq4Ejv
         Q9vQ==
X-Forwarded-Encrypted: i=1; AL+hErHWq6LfzyHM8ssN6ZkeHB8v0mjGQOadRVN8L8UFYul75HRHz136P7qHy30o3wztEhz5AR6zOcCWodR6kP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCGFa1efab+1UCJa3MO/q1v/SdF/nu/R1y4NFDrgzLeI7bn1Lh
	aYxHRxOBU+5L3C3S3cjemb/6lUdhZcTPFoGbDpU5RCjjyVFyixjeCa6OEgC+zTtahuhX118/B2B
	cltmLg0GSA5571fRHK+spEaeWEKD7MK2gtzp53K/cgEA0waolN4gDMo00JC4oV1vw0lQ=
X-Gm-Gg: AZFdTZd46IiA8U1RdLmNjKd5qXuUoQHT9tvo1e7gMyx4ACBk9U0MxLCEhq9z25V8j0M
	lDXbXuIONdB6VKp1OaulbeBMx1MwKqo2QlO4IrrIccs16b0+CSba/+JCGoyKjc1ImKXs4lO2Jtm
	NFWVuXkMH9wIXyrHR4tG99BejnrgY7pgJZb8C/Q4WJUWsnV2Yo0WLTJWxNqK7Dkhl8QqDXTeCzF
	pgO3bQm1SLC8pn3etHbozZseTnrlLasEVCMdVGG0OJ30TGqYuTj3Y5YPJi3mtExdsGDRPLp63dY
	xtoD9B3RD5J4DovJUHKzOFT40bBUhpeyMQGPHOMkj7hwpzpUpP9eFQiFO/MGe/67fLwo7Ftqpcj
	o3pV7Z/ToV8MkQvgBAWjjGUY4CB4PSlbygVyLEqqR1xjmz5mRTOkF9OqArzwvQEFSwaBPEnUvfp
	rNp/4bS8mhtxsWeLDwkMj9kc22QIGqVQ==
X-Received: by 2002:a05:7300:24d4:b0:386:a698:6755 with SMTP id 5a478bee46e88-38a53e3edaemr1930131eec.0.1797388292517;
        Tue, 15 Dec 2026 18:31:32 -0800 (PST)
X-Received: by 2002:a05:7300:24d4:b0:386:a698:6755 with SMTP id 5a478bee46e88-38a53e3edaemr1929819eec.0.1797388287204;
        Tue, 15 Dec 2026 18:31:27 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm8469164eec.7.2026.12.15.18.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:31:26 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:31:25 -0800
Subject: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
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
Message-Id: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAPz3IWsC/yXMQQ5AMBCF4avIrDXRUsJVRGTUYCyQFpE07q5Yf
 nl5vwdHlslBFXmwdLLjdQmQcQRmwmUkwX0wqETlUkktBr7aadjaBBUKxNLkRaqzTiOEy2Yp7F+
 ubn67o5vJ7G8D7vsBhwP6THAAAAA=
X-Change-ID: 20261215-fix_hfp_0a2a-aa9c67354b5a
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, regressions@lists.linux.dev,
        Kiran K <kiran.k@intel.com>, Adam Reeve <adreeve@gmail.com>,
        Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: _lagYi58IlJ1lF7a2DHk_9sF_MsLXONH
X-Proofpoint-ORIG-GUID: _lagYi58IlJ1lF7a2DHk_9sF_MsLXONH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwOSBTYWx0ZWRfXzMCZWermVBgs
 eCKELlBsGxlTt83ouxZ60tTWVuGhHS1el2qr6Oc2mvRKk7wBvuf58MrObfwGkEsvGZNXlJjJC7i
 7ZsgSKFl4Uuh9cOr66QlKGL29WtXaP8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwOSBTYWx0ZWRfX1osSo0+Zjh1E
 hnPendrkBYUd2t1O3ByokJu8gDNlDL6kZXp497yKeDt8SrsLgjdEnQ2reTG82iUZxSfJHIAIGQt
 egpwycCyPIsQHobssJHD9g34uPVeZMGR9cQ7XbrXIOfJudM3MdfTGCE75FFn4a1LML7ZOcpEbwL
 5+ZCA3yd4EX33Kq0KR8Fi1LEgBbK3JyOviHlWKvwd2luNB4fmYDMCpEQ5ftfzWcPZnneyLIZW2G
 pW6+VOFPMO+3Ym3wap4lnKKRsJhq7+0nR9g2KerQPcCXv5EYSunTGDM/AGDsbjj54LA7mys8fzu
 v9zS7eL63mhiC+zeX1c+ni+4JiI4IY+43rahJ7g1uavYx68pJGwta7uKUb+ZlyM8l1l+aUaUuuJ
 ZbMUdB9jLC5+oLU5D/4lqb+okZ3d0xlbtefAxw6uiEMlV3/En7rVqKwSOjflC2uCWdEZexJKkgq
 LFa7aDkEnjrojXGwZFw==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b21f805 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=QyXUC8HyAAAA:8
 a=EUspDBNiAAAA:8 a=VeEMSDxWN42OPQ_70g0A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160009

Broken HFP over HCI data path is also reported for the Intel btusb
controller 8087:0a2a

Core spec requires [Input|Output]_Transport_Unit_Size of
HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
but this controller rejects 0 with "Invalid HCI Command Parameters".

Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
controller.

Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
Cc: stable@vger.kernel.org
Cc: regressions@lists.linux.dev
Cc: Kiran K <kiran.k@intel.com>
Reported-by: Adam Reeve <adreeve@gmail.com>
Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gmail.com/
Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596766
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 drivers/bluetooth/btusb_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 1390dbd0988d..c92bd5eacf03 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -523,16 +523,17 @@ static const struct usb_device_id quirks_table[] = {
 	{ USB_DEVICE(0x8087, 0x0043), .driver_info = BTUSB_INTEL_COMBINED },
 	{ USB_DEVICE(0x8087, 0x07da), .driver_info = BTUSB_CSR },
 	{ USB_DEVICE(0x8087, 0x07dc), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_INTEL_NO_WBS_SUPPORT |
 						     BTUSB_INTEL_BROKEN_INITIAL_NCMD |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0a2a), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_INTEL_NO_WBS_SUPPORT |
+						     BTUSB_BROKEN_HCI_TU_SIZE |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0a2b), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_BROKEN_HCI_TU_SIZE },
 	{ USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_BROKEN_HCI_TU_SIZE |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0aaa), .driver_info = BTUSB_INTEL_COMBINED },
 

---
base-commit: d01a7af308a4190533103debd3ac7604c3189018
change-id: 20261215-fix_hfp_0a2a-aa9c67354b5a

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

