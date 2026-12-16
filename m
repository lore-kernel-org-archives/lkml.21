Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407721;
	b=bhsSpv24N3nxvyXLFoNbFsrX590wrZLLCxpznVP50GsaCT6A3SVdQPVK6NIaIkvpJV3T
	 LO0zpt6ujN2JutPxFyyOht60Xg+FKqkGHPgxKSaI4BrgCUwTxDjDKLO5AavFm9uD2EXaU
	 bvcHwghVQTfxjEWrNRd92KXjjB1JLXGFe5iUoIeN+m2Itn1m0/z6vyt6BX/WHOzCgXx3Q
	 1CSZHmq4y28POxyuYX81G/gLQzKBOvD6Ox2oiFDkeK5EJDDmAC7lG5BFsJDlqr9TqVoNd
	 uLbZVxUBwW6x/m4Hyx0mI+0Pbp55cfngsDJ2p3uPifzh2bclOsP1IGxmeonRbIaesGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407721;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4o41513Wl+Q0L1Ne0SZxLtbYTgL1Jy4OpvF7yw1wLDQ=;
	b=2xJ2WMSIyWbl0HZJB/f29dq5h57rIE0GkkgbmCjI9b0J8XkNjIurF0g73j0Rq9RracHk
	 o8UPi1chB6odQCrQKo3yQLx5acrm3oKZaFKwf5iPb7UwaeyYzDaVDcy2X2VDmP1e9MNB1
	 +zRk6TLvP/UA0HVU9qbcXtvVmyijTg9waVAUl4lOw17MvhOcZiY43k6T7vgnDTD0rE8PB
	 pWlS4CLO9pCedWClbDVV5cVlCjOSvGLBkrzxNTUbnc909UKX8TX/viQnSkDPJua4g0Btx
	 wHph6PCUP1TTzyR8TFGAHPwkars3Jt0GQAMmPBw7BwS/JyS0jwUFiexll3ia5qznRRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AJ0bFwC9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GYdkhPlm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44447606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44447606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AJ0bFwC9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GYdkhPlm
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG3Kn9S3169477
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:55:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4o41513Wl+Q0L1Ne0SZxLt
	bYTgL1Jy4OpvF7yw1wLDQ=; b=AJ0bFwC9hIFT0rj8hkVqmTQh/4VOP/GqIhNRJC
	vAys6R8B0FrGBxiIXtiv2qosuS8qE1vwREbpqmAJMGZnjNvKp+9e2ZH+RrifcHiT
	/5Nmho5CxvXnhTK1GkVNRxPklk/PkIV0IeSPrRW80AnJZi9TcfB02ka07XgxgwBr
	BJNs50RIcXWQ3RZDR8GaSbmhyxmniPYoEJ1XHZtLwY5z0uhebaWwbWWdy720Cf3l
	2I6XU7YiMFK49Z4X19uOdVNMvmgXBsbmKl+EXHzdJXP89goapBBJHQGBPOyBCROS
	YMPqOTQ40HU8vFiIO1XndAnatrL8u4Ih2qFOnpFaniGq8YkA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f2ps1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:55:20 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a20873e1cso116184eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407720; x=1798012520; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4o41513Wl+Q0L1Ne0SZxLtbYTgL1Jy4OpvF7yw1wLDQ=;
        b=GYdkhPlmLPE82xpCXhOHzvQifX30TZy6RCFl2/tOCpRESX4iEal5F0m5Z5ZHr8XR8k
         SyNn4XjUw034GvJMRyXr0UPF0Oy5IEXySlGtl7qutjR4UTp1KkyHUDRXkqHW1tt2FRml
         Oq8FuyWS1FyT2YY56kk6XYboLnjloiBr4O12781Fs9IEHoZ2W9m03eQkksSwRpR/TF2T
         vEOXJRRhe9BLq/TAD1o0HVAjcDE7oMA70JjtR7y4rrDwy82HtDyIYbc6FWFIoTkx//Ka
         3RqFxXr/CJmniZD/y0kdKlbTw65LPotZ47EHwGQQR1GFqatzwRCFpL7sqwkrutPSJbEE
         0yuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407720; x=1798012520;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4o41513Wl+Q0L1Ne0SZxLtbYTgL1Jy4OpvF7yw1wLDQ=;
        b=w9RGMbdFIkwfnazKn1WHpZXgzTTPZQB/1inmeoaNpbPG/UHITgz8MJSzZLcrZXJVcS
         lcw5AymiYg36QvYm0lo9HtI57Yrp8RbZliCONu4sVaRLv7cutFLHJGi9rHeAN9uhHu2y
         rcCsZgFci/GP2Zsae6y+baZ/fo+CLNjpjsDXXvxPup6r9Og+vq29F2v6g9esJyJyWika
         8Av4wYmZohJLG2GgkY/Ax8SRhLErn3Behs5nL1doTK1pruDXTdFGUHhN3RlBRQQL2w+N
         gDZtwBGhinGAXHcieboy6tdN/ZQm5uwTQmRzjrAU4Q+F+I0DjgjQAr9fvjVB5jdE8NQS
         oWGg==
X-Forwarded-Encrypted: i=1; AL+hErFChUbNysH0a/F/mVjryFpRTXBnKmrL7dcr5nARWvY14zZ7enKzjYq6tLvn8FsmC87qDhLrV0Bks6GLFNM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDnfgvCGrjlITWvb8KgJec+2qu5VhJZtfxhDb/wFFR+e0OaMRX
	MC08CECqVisWkKHCfKYZGScJR0b2tFdmoAdUWPtQb+CnAHyZ3y1k1cKGJxj7V5IOC5pOX4oWFUS
	R5RCf9TlKKtWF2V3NaIW/5r5V9PED+Fkr6QrF3utnfq8ts5m2Wrd6zas7eXsAjAigrQA=
X-Gm-Gg: AZFdTZeVQD6YGFlLP3KtbJVtHVEGiP/s12dRbKavwG+kTFueAJ8kXdAc8FGZe3apKGX
	RePLOg5mIFxh2lXft6hLYB14a2KwyPnyAKnPLH2zXPu9bjLHzS/miq44sQKvJxhlzCrdmGjqs3M
	8+x5mlcSjwJ9T8pJE84bhEQ14FYRp3DOfJAI9jWeB9AHesa8WRoUtMTXJnb+6YsnvmeeLFQ8jkl
	n2yedcNkMuzKRwdeM5HE3K5Q+d0lZKkPPr9cReb8JPG9ZI875Kd6MHr5gCf9UfbYLiADAPNr+tB
	UxCy0zHV7CRQHZQa4O320E2AklVWx848mL2g7RtJhgpGhyMw4Wv5ZCZTRMAcMBBEbnfOBRTsg0P
	ZqAMDfUrJ/JOszk+w3kWQLJh7W6b44or9q4m60PlM3rchJQUQ126WSMTYkDo7wvzWErjJsg5SUF
	DDMM3HvVS+Y2XgPuB4Ulc+Jn6cCx4L0Qw=
X-Received: by 2002:a05:701a:6982:20b0:1b6:2f33:5324 with SMTP id a92af1059eb24-1b84c45bb17mr2734330c88.0.1797407719473;
        Tue, 15 Dec 2026 23:55:19 -0800 (PST)
X-Received: by 2002:a05:701a:6982:20b0:1b6:2f33:5324 with SMTP id a92af1059eb24-1b84c45bb17mr2734307c88.0.1797407718748;
        Tue, 15 Dec 2026 23:55:18 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm9117772c88.6.2026.12.15.23.55.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:55:18 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 23:55:14 -0800
Subject: [PATCH] Bluetooth: btusb: QCA: Add board IDs 0x0310 and 0x0312 for
 QCA2066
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
Message-Id: <20261215-btusb_qca2066-v1-1-62bffc20b2c8@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAOFDImsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3aSS0uKk+MLkRCMDMzNdEyMLc1MjEzOj5DQLJaCegqLUtMwKsHn
 RsRB+cWlSVmpyCcgQpdpaAP3czWpxAAAA
X-Change-ID: 20261215-btusb_qca2066-428752462cf8
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: oPEisSpjkvoP-v8zatqgvfJX_Daqh9KK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX9ZqPZUHooikT
 RrC+B7e8UdJ8XLkIQwMbAEYSQOG5tuCIq4VYSpsRBMpEH85eyGwDDw9A6rsmQfDDpZXwMzkf0Xm
 SdJ2lSH20N9zIGS/pYEBPYvsYw0+booQ0D/JtIuQNA/m3FyAhROuLRt8AEs9X7/ttUJIEe/HRoQ
 a2CBznczI1qOGM4/1OACJI3ZZi1sMRPa62e9pU92lcfsDFYtyA/khYFkzEVjyi+wvKb1QztpDRa
 xDKMBWv3njol5vHJiWm7YhLc/8sT+lksrW63GNwC8P618cdsrLVhOjt9HUxcYVx9Ob8P62BZ4zT
 9UyQjjZLMy6RZVNDcscwXOeD0M/wULOOG63NsCEMQqRZvZMbDORmh+4vEpYl5GXs/jIMNbkzARr
 8yQl2Dyii3w6S+mcmqvgBMsFpNtsrzEUsuaOpl7IMdgVJ3hdKqAWGlqklqpfCg1FlHNXstjMeCA
 r7Sc9ggWk8Yz0Cos6RQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX1+F6dSo4PDjB
 mHIS04yy9gX5B/kkIBovVpjIMwyVnUpEYkvl91Jp4iOcXVKvgFqPs7UQxfH/I6uqvCqY8m9LzUP
 4CFAaVt1jKivchx2tTuwBDL6UAvpLf4=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b2243e8 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=JQB94e62CXEBIIISmtcA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: oPEisSpjkvoP-v8zatqgvfJX_Daqh9KK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

There are QCA2066 (ROM version 0x00130201) modules with board IDs
0x0310 and 0x0312 for custom requirements. They need the board
specific firmware from the 'qca/QCA2066/' directory of linux-firmware.

To ensure the right firmware is downloaded and Bluetooth comes up,
add entries for these board IDs to qca_custom_btfws[].

Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 drivers/bluetooth/btusb_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 1390dbd0988d..a6df8f42c14e 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -3643,16 +3643,18 @@ static const struct qca_device_info qca_devices_table[] = {
 	{ 0x00130200, 40, 4, 16 }, /* WCN6855 2.0 */
 	{ 0x00130201, 40, 4, 16 }, /* WCN6855 2.1 */
 	{ 0x00190200, 40, 4, 16 }, /* WCN785x 2.0 */
 };
 
 static const struct qca_custom_firmware qca_custom_btfws[] = {
 	{ 0x00130201, 0x030A, "QCA2066" },
 	{ 0x00130201, 0x030B, "QCA2066" },
+	{ 0x00130201, 0x0310, "QCA2066" },
+	{ 0x00130201, 0x0312, "QCA2066" },
 	{ },
 };
 
 static u16 qca_extract_board_id(const struct qca_version *ver)
 {
 	u16 flag = le16_to_cpu(ver->flag);
 	u16 board_id = 0;
 

---
base-commit: d01a7af308a4190533103debd3ac7604c3189018
change-id: 20261215-btusb_qca2066-428752462cf8

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

