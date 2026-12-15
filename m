Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321012;
	b=Rmcz+lTraHWtoSfGwngHBfZJvsOOSuUh60h3MUXEXxLhqCfNd3k9jfAR9Lwe2lNlEOC6
	 bdV9n6uyiaSs2oecpQ8b2XWvU0H0DlKmiO04+S2e7tTIIIpZnGNF5K/z9t5He6xlGLUxl
	 3azrVpznc2UzVJuMdpEBCkTdvmf3YhnSZRSn5GWj4CkuLsW+ij/XIdGHh7uM4FXfxlF6K
	 vWujWfwraw4EalaV52fJO8L3L/ixbQ64AK81yv9XCLmMZKjHMFYoPuGxgh0IPW2AhOQow
	 6dfmg1DOwNEjt49ObmUTWeA890kDCg8+qlK5M6JQI+R21AL9jZ9w0gxvypgu/cheT7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321012;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bU7RCHMA+smlRObWtcrDOjk2pD8+t+1+TewvYQAQGpY=;
	b=imbQfZJ6E+UqMzryZ7indVLFsr0mYrsDb2a9/Bti53+eNDetIUfl5CKoQVk9KV1JaN3O
	 aGcFQjuqW5ebeEP0YWsZQCfeG5Ub7ZZtJMitCPMLgB71I/nBxb7IiqEDgG9DvNbIBkrL2
	 +sh61EVCgVkJLT+Zzqu83xFHrZF1QuzypOO6SSkNVVsjk6CPOPpWFUmg36wLSr6gF0wrl
	 NXTNx9Bpg2MAMMO82yQ/1K7rKqTYtJVPOQjyAyGqSGfNIk96no+AK/1PUsDtRM0O/kqEP
	 w6+T5Co94U3RJB5SUBHqlsAOVevGtyDPbLYFbORs6n8UlbUVxk03z2Bpo64vh9rOfew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bHqyJ8Zz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1lWoCJp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D207606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D207606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bHqyJ8Zz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1lWoCJp
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Y2Zt4029563
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:50:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bU7RCHMA+smlRObWtcrDOj
	k2pD8+t+1+TewvYQAQGpY=; b=bHqyJ8Zz/s9lKas6k1WMockg36/9X4/Rug2wUG
	zg+WQ7O+dGC+//MAMVzve7CWH1wPVcgirJSKdeSb0ChKRjVakmLFx15dhcj0UW10
	xELRk6gwN9ojwsjrjv4z3b75sSv26dwGuQnZJTV3pUH+Sg4lfjbFy/GyrmC88tdr
	GKLR1TP9bUoo7JlkbHtVOWK9/ueZW7zDGLKwfmI4J7RDjOeDcKlumQeHeIAvOC2d
	NunPKFXqarXlR3OWRKOqAiLTMVBG22F81VNwrI6EL1PvQ0VCK2klORIRnQPuMcAs
	pK2+f0Dv68cob5wLKXhzU1En7LkAlH+Ue8R+f8o91WDOPbiQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08frr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:50:11 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921df40991cso4690846d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321010; x=1797925810; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bU7RCHMA+smlRObWtcrDOjk2pD8+t+1+TewvYQAQGpY=;
        b=Y1lWoCJpflas5h84Yep9j9/8bzxx2a9LAYfoiWPvwJo7Z8wnRWtszxfC7c5zave3E9
         b03/BJ+VbV6awPXMlbmlBmPw6SpJQjDSfqwFc2YXCcbA/Wn06M52Bjaa7vbL5cUezyfd
         qpdppgkobKjVhX0g/9M2t6BeMd7P/2t+QLX5/OZgNVYcwnNos8Cb7jeu9+MqUYomyDmB
         WXg9gI1piHRxGpPuNsYH5X1KSBHEeobofWD5vOwHGH4cruXoQeCS7/QmAavZdw5Uxb6g
         voseLIVlG0xNgGPsATdky7Fs3UkQtL0EFtHp1xa+RqgP8frrRMlaGElC3CuU24y2+vdL
         1nUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321010; x=1797925810;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bU7RCHMA+smlRObWtcrDOjk2pD8+t+1+TewvYQAQGpY=;
        b=iCVThkfW/lRGYgICK/4VEMbAcGopSD77TydV3ehdCLyUCGQZ/JFEW/DPD5H5KRnzT0
         2pmnk3Yo8JSP07/6jw8Wc2aPvKMWmpJO8nsV5I3Rlh9tJeQS3OwtWnOHBrhU1fWnUmCw
         OtDJEbF5kSSY5qQbDifDeLwZpK3Da+alXJK19aci6dPZXWu1K4rJPaHt3Z+tftIkfW89
         O7bJp84zqPd98Yndlo1MXCiYYOWUHbwaovD6frk5avNWu0jY2bIWwtOuszuF3AACZdqg
         OtR9pnQ02LTalz7T74pEldhNk0M6ohjwVNNHhxRWBu38lgeICkCmmh2Ly7cAXh85jdWQ
         9bVg==
X-Forwarded-Encrypted: i=1; AL+hErFU3OlTAwgo5LZaP9ToORR1LlBO3qW/CW1Kd75B4dGIqGq5MLFHPdSatR23eox6Ly/yw7e7Y3FHB1x54NU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+obgM/MVdNuRAT/x7NHjSxYNwXj0IPiQupHmk9CXaTJR075AxV
	bUjqMya59Pm4sOsp/0jIXB0nDX3UcbajMBiP9qE9DC7c1T0EM0/TRQv04ynTdvvZRgqcQRaErms
	O9qjvZM6kAsK6MtGVlOFZ4vJ7eOrZ1k9wcl+kMRFUul1VYruckQ02QedBHxte6mRbBUM=
X-Gm-Gg: AZFdTZdhq+YgRTlVzEVLHlsQrwpw2e/0bEGqfaCInqcDlmsz0p9lmKvxv8Q7YeKFoWA
	HAoynzLYHF6a5A3t3GWe24X6Y3Dia/6YNYhu1qGh8LP3iu10TrhiNEaacU7daUdlTSJ7BpveOQl
	Ny59dVYasMrMSgs0m/wyn+wKnKZ+IgNA1SRXqNec4/OfKDA32YjNKHtyyBL7+y0zqhYPPCm/b9v
	8CsJpPJrGNN9ipacutoaXS5BMDza2wXDt0GlEG2gaB5ezGo6H+u5jjbMOozQyBeg32bbWpLGaIs
	NGo3fOGvhispFKCux5AAiJ4lVhCBgXcMAO8S5EA3xLeDROJZ+t/ukD2aQMHyp0eCopB4aiK5WYQ
	2cfJUMgBYtsTry2EP8gojuZHdgmlh2C5OgtEv27bMxQbfe0plUBRgmsR8eXgM5Ad7I3wLNqzI9D
	pP/mN54szWAA48J4NrEQLc2p679cdR8GwmZWKjtkx0kdfNT+jHYQrRhVNXZn4Ehmu5IwHeFA3q
X-Received: by 2002:a05:622b:28e:10b0:560:29f8:d8aa with SMTP id d75a77b69052e-56029f8dba5mr43829131cf.7.1797321010188;
        Mon, 14 Dec 2026 23:50:10 -0800 (PST)
X-Received: by 2002:a05:622b:28e:10b0:560:29f8:d8aa with SMTP id d75a77b69052e-56029f8dba5mr43828781cf.7.1797321009543;
        Mon, 14 Dec 2026 23:50:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040defdsm258037e87.63.2026.12.14.23.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:50:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:50:04 +0200
Subject: [PATCH] arm64: defconfig: enable the AX88179 USB Ethernet driver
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
Message-Id: <20261215-defconfig-ax88179-v1-1-9c1a2dd16f32@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACvxIGsC/yXMQQ6DIBBA0auYWZekQ6Jgr2K6QJih0wU2oMbEe
 HfRLt/i/x0KZaECr2aHTKsUmVIFPhrwH5ciKQnVoJ+6Q42tCsR+SixRuc1aNL1ybHQwHfbBM9T
 ul4llu5/D+++yjF/y8zWC4zgBsy7NNHUAAAA=
X-Change-ID: 20261215-defconfig-ax88179-af72d7619dcf
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: Birger Koblitz <mail@birger-koblitz.de>, netdev@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1534;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=F0n8Z1l+Pzx5nMERAKMYp6drDbOYVuBOQT5DNDLN18A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIPEsr26jq3F5Ah0zRKWPQef1yQZE0wtAbOK2j
 +8KjRlkKlyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayDxLAAKCRCLPIo+Aiko
 1QwWB/0TNu/hmhuKqnq+HBX6B6K/6zJZh70sON3MzqhyozlEOCO8Ed8ytoZabPgWOy1ayw4RW6b
 oIGsQZdJHZlRaXdDoSYWnE8fp2Rc/GDfBjlZkn4iemWEfW6WYV7u1v+JVc+A3/cXl7uCpRUCGS6
 9q9onuFez6IEIgOJtACOviZI1xjPTfkuf4BLpS93Bb/zMHjhMMmRagECA+qswLJrcMXziltlQ1v
 Lp7GNfkFgmnSEmdXRjPvGFWyv2C9eelwdPIQI0GKnEqIRUyo/aMEaPSxQlU4BuzmVr13rm8qaZK
 tfn9nSy2YRuQzfIpJJkAquDZQEV/gf2J7Zs3fAsKJaKdtfIc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX+ET13fxV7HVB
 jKSpa2HgoSBrDK1GxW6ooFteUb/19e0P6i3IZHtZP8drcptwvrpP3g5mFWJgSlzCpgGYaWDd5Sd
 LsMPmbLJn6l3zBZpBp4J2PN3x1Cbi7UCjCO5v4D5ArBi/rcTeF6HoXPKXsbLKx6OTi6J+4AUqh8
 sCvmbMcFkGS4CupQqjStF3Yc+vAbnnYUdZqq2/8cGnMBabPcApebg3SYZkPPzZuSbJku7il4KgZ
 7oTHppahVIMtqovCDj38sOxa40kwx33RxAZP4RFct2lPXDujU/KmtHpIcLqhYs19CK83xZjahO9
 LznIgvQcY0DDxPCzmLI9GYGhwTqVzG0J+tl5n457gW8yEsrmM8ExuqN3Ll32yoCYLBMR+jf7Dsw
 pxwkaSBHZMEzgOuqw4UuiuFU8lUen7oR7bSiF9zPoNbJJrNeW9TWuTOeIpmEo4X1PeEzHOFCKu+
 mw8vM8yXq5D2LX+KSEQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b20f133 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Jnh9U5QVQdmLfLD_xj8A:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX1qsq6p5MxPzP
 +/J6pQsmayL33dENInqfghg35pu2uVuoai9BGvtCbqb1CtNZWOAgzbVlBKoOuj2sed3u1xnG+Tx
 H6YHBpTwRZoQco4KJIoL+IggxkQ536o=
X-Proofpoint-ORIG-GUID: 1IgIxsbzhm0SWFIIk1xqkm7Qrffj1l2u
X-Proofpoint-GUID: 1IgIxsbzhm0SWFIIk1xqkm7Qrffj1l2u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150030

The driver used to be built because its option was enabled by default. In
net-next the option was renamed, and the default was dropped on purpose [1].

Enable it, as the Ethernet adapters of Qualcomm RB1, RB2 and RB3 need it.

[1] https://lore.kernel.org/20261113190535.0e74cbb7@kernel.org/

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
The option that the patch enables, CONFIG_USB_NET_AX88179, exists only
in net-next for now: commit d7e3ce733ae3 ("ax88179_178a: Update driver
name and information") renamed CONFIG_USB_NET_AX88179_178A and dropped
its default y. Merged through arm64/soc, the patch would enable an
option that doesn't exist yet, and arm64 defconfig builds of net-next
would lose the driver until both trees meet.

It might be simpler to merge it through net-next together with the
rename, with an ack from the arm64/soc side.
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..e4e5bfb804f7 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -495,6 +495,7 @@ CONFIG_USB_RTL8150=m
 CONFIG_USB_RTL8152=m
 CONFIG_USB_LAN78XX=m
 CONFIG_USB_USBNET=m
+CONFIG_USB_NET_AX88179=m
 CONFIG_USB_NET_DM9601=m
 CONFIG_USB_NET_SR9800=m
 CONFIG_USB_NET_SMSC75XX=m

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-defconfig-ax88179-af72d7619dcf

Best regards,
--  
With best wishes
Dmitry

