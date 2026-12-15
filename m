Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326398;
	b=OQjK5T648KJe3eF9cfE80ShQAtW/TfADvu8q2yxedXw9C/jUfeET35lH/5awuMBFxV6W
	 DxzNM5XNFoYob7KpFWBSIl5tYuEPr8iOXZotzlmK+GNS7Pcd71b5AuzZkov7q4dce92i0
	 ckkv5zb6Ri2QGXvctQun+UbapS8MtqBp1ZTmd351ETGSZpUVcp/bMsVFmGHa5jWGFAxwA
	 H6G8EFmAl1Jc6ojLvTpl7oz+mR4z44jzfCXPc2sYgtlST5GhgXkUC9Z26mNIV6bMFC8mB
	 Q3PMqIGeaJEJLBREEeOKlHaD12sp1N5p9DBclvtv75llzYMFGf694RIGsOQfBAwaVow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326398;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VdimBmFD2AMmvQcp/l++ihR1K44jDh3WlzS7mNq3lOM=;
	b=SnV4RUyAW0jfzFQmNzwGVdBP2qlKiUb+8OtE7QxYzpCftZbsJAJBePc9kzBCqY7WYakG
	 HxTsjZgyDDIQkaT68wKQdykF0C3XR1EF2Aq2zC+bgaiRaIOD627nXMIwIJIiqnvaxDfqA
	 w3Bg5nwOrFG2PzYWXnbPwEvfClX7f8r7xowd2nqM0VQGk6rrrzVbzIm9TU48VUoA393NZ
	 UMQbLv6WFOh6dHTolfHwmkhuDe9n4r3MIHHMxoXTLMBWU1bOBiDh8RW3diXo3ro4NhDLI
	 V3ERjEZaLCzVpM5HaWUiagte1N2Ayhiyc48nosFXGFKPNjeu2m/TVIBy6b92Wu6jN8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AmRSNbwC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KNm++7j8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4918A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4918A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AmRSNbwC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KNm++7j8
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9AuL42932559
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:19:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=VdimBmFD2AMmvQcp/l++ih
	R1K44jDh3WlzS7mNq3lOM=; b=AmRSNbwClkgAxQGqeZj7wvHEC5/XnXOcAdgDco
	Nn2GH19BQ8IXRga9biS96LLSfWzCUAh9jlQ4w1wyxPCy4GjvL8kzgToYtkQrjGcK
	YRJikiyTQ0BOgBtukbejedU8/AL42CKK4BRb74RE1inczBBv/k244e/TgaeBy9ql
	AMLQx1b9MiZ7t1Ssu422J8opfP9Y4bN/EPtKPP2HzmNmLcytrJs5TRGb0Y6BfDv7
	bkNZTsqys0aOkLa98FvJOiTpXDGQWp4HlaoiFT0KFh1NWKO+e0y+SQ3AvMIdvjCi
	jODlvNBQ5rEAQo90A4vacucVWpQQp8BqIyUDXSs1jvl05iJA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51bwj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:19:57 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921dfb7ca12so9243006d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326396; x=1797931196; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VdimBmFD2AMmvQcp/l++ihR1K44jDh3WlzS7mNq3lOM=;
        b=KNm++7j8oTgkxO+lDsi4pK5OAcjT2Lf/m0j+5LqCWCuKPdyG9jAm0S9hiyjnDxDRe0
         iTSMS9S9cA3ob2zx7QokHqdkKHC1rWlUtG2/XGDpILItWegvBGldQyULyjOe+ijtoxy/
         5Qm/fJP7lsUdtoZrkjkN5ERP5qKaVBMMQBVAxf8tJC5lRgIQoaszx2KBx8Wypu+zpNop
         1kkkhfWaibVH6VRLRhq/R1lQqWAvLGwg2kp52e+qYimlGRpnq6plROxgQLgfl+QE3WBY
         MzkzMERJ92r4QkKDbTXC5rgA8XHlRWCbgnRD9vShsoTCXrfZxc6E7Nq+2ykYnJoNsIIh
         6T6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326396; x=1797931196;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VdimBmFD2AMmvQcp/l++ihR1K44jDh3WlzS7mNq3lOM=;
        b=reFtVjKmmYvLnePHU12ARk1g+ZTD7lWz7Zk85EyF+zytC2MjX9P4xgz8LVvo3SRHfR
         Yjn7eNC+vet9oqQd4BUDx+0ECEfoP+QrzaU2ti0XVQy8Fb7Gam6Xv2a1E5Td+QJ7TDHu
         B7VWw+JXcF9TVYNIlBt8+8y64BXIEwe/KhJWG0Ej+znDXB4/jbvjkRM8JKaxPYQZfnwE
         XgTVQXJuyg30QxwaDDm5m7/hweRTUMj6R8M5WYkP4lJXbdpHojtaxckMW7a3xCcD1Wd1
         SIHoj30uXexE23TTaAlyTc9Ws3rcvRak6CIvzeD4nfUaPjy4qM+9Nn/Ln0ZEFfrxUnhg
         BHJQ==
X-Forwarded-Encrypted: i=1; AL+hErG3MUYsIMhtRuhW4O42xSmoSX7ZwbQlGzWgri0xqewFb8avp2RU4C/NcQ4Kv7vxllerQjMsg+Tdl+Ck6Tw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IvTlPdjmE9Rw3tzoCJfO4VfJyIdzNpsrAeaGWZ2QpincWcAbk
	632BqIye9sxI7fzzYpClzn8x2jXtpwo7GZC6b5FSipOtK4YB2lkgxqyqNSWT34nXWrXxzDlxonN
	DXEENyWDMuv8iCBlmff+b/rBS1Tv1AbzniamXCRQtpsXdtSYCBQcc1k80dzwGacilTKw=
X-Gm-Gg: AZFdTZdlA7ymI4+x5DWGJYbVBGYZ0ZfRuaz9WzPrIk8ZLPin1TRf9qD/18S8AIK7ypl
	/HBc3Us/7QKx8Ko/CDhR+mOPcuZm7wNNGuxjle8ewT5cKpC75GpCqLlmX0ZnhXMOWEfNgw0Sgtf
	v33jnpI/eJPY2RotAH/R2vxmfFKeeO0aQdYMyTJYqzIU/ESDvg7AuvtGyRxCIOpueaZA9pjYvyf
	qjibNcGc12EU/bjHDf6REzGVK+Ty/n4FpvOO6wPHwxb6KVehXdhSQ7EEmoQGxki2WfHKexfhySB
	UO7sQuFq3gOpooavfVR/vlycspEZ/h65lkKTWUkLNkPemSlIdko6BqF4g3lbabadsSkwKenfLn8
	AwjxBanekS6ExTlJ1G8IHg/HA9ALmL04usCLnfkSRgd5LcXyXOABzWuJJA+kmLjf6SrmjoL8n+E
	v2m7/OxTZAwuxzQKGTgo5IWpEnx7CbxFBLgQ0Nhhz2ttksn/AYG1zGWLqnJEBnWI1RgtDIBdz+
X-Received: by 2002:ac8:5d08:0:b0:560:33bb:8b49 with SMTP id d75a77b69052e-56033bb8ce4mr11947141cf.58.1797326396391;
        Tue, 15 Dec 2026 01:19:56 -0800 (PST)
X-Received: by 2002:ac8:5d08:0:b0:560:33bb:8b49 with SMTP id d75a77b69052e-56033bb8ce4mr11946761cf.58.1797326395817;
        Tue, 15 Dec 2026 01:19:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046b0d9sm308978e87.83.2026.12.15.01.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:19:54 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 0/2] serial/pinctrl: qcom: Fix UART RX pin being stolen
 by the wakeup IRQ
Date: Tue, 15 Dec 2026 11:19:48 +0200
Message-Id: <20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADQGIWsC/22NQQ6CMBBFr0Jm7RA6KCmuvIdhAbWVGqHYgUZDu
 Lstbt1M8n7+f7MCa281wzlbwetg2boxAh0yUH073jXaW2SggipBokTfEXYzGvtGeZR11SpDhSw
 hDiavY7zLrs2PeekeWs3JkBq95dn5z/4tiNT7Kw4CC6SahDJGnqiii2POX0v7VG4Y8nig2bbtC
 0CdnNK9AAAA
X-Change-ID: 20261213-rb2-bt-fix-84896acf2083
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1457;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xXkRbmAuYp6ekg27PiH1oFnpXA+kginxPL2y5g1/QY0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIQY2+BayReO4joC7pQ05oa199suv+6HLaGMrP
 7nRAayaqvuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayEGNgAKCRCLPIo+Aiko
 1ZmxB/985mxpYnMu94lj3GoaaidlCWTfPdCiSn86U8qb7wNbl2BCpwvt7Xlw2cF84KDDC2zsKtZ
 jLvRsF4x+Zv68TUrQ0Xe+s2SwlKzaqMQ/aicM4YeUxtJCW/K74kYmnh7Jw9xc5u11i1B7NSmJQn
 rJTG+MNr9x/3i9jFiPgAQCXj+2EtgKsTbqmG4Dewyw8MTQiawxVQamb6s2EyNvFJ2cQyJa+khV8
 mCtERd519afbmY8/ahGqGppSJUkYuUIXa9w673nEPR6PokWL9/J24TynS46uvauvuZxtQe+09BE
 54tgfoEkdkXhaoXFcHRN9gn5h5qOcRWyQfd+Xz7UmSCc2AVj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b21063d cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=oJJjOzibLPhiTIw9Vs8A:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX90B8vQ4Dl77t
 g9FGJHnjyqRpRqryDOBUef+sj+EVvPpE9kUHYAYYFLEqktQuUMereSQLyNDFXPEtoQw1zxvv00Q
 b+ii6y9vlIcD6NeMiGDVZv0ez1NR54GEGzFaeyXQxVz1NahL+ZkDfjkao+5XjUJw+oA+3/B6krS
 AYBgz57u7ej53ASIho2oObWMGuACqS8w9Or+zmjY/sQ3iCoJ/XnQOa3RNzMXRmF3X6bPHwol73R
 c8hwzV9OtCKBlWr7aqzabVf4tan3sDPP1U77M+YQ41a2GLnaWg5ktrHX5HJqKjy+pEANKc7GtOq
 MisHksH6h4g7jp6R6awC/u+2QLxBTEXtUtiNHFuh8AyMrRYVLh/GErTdb+QMWXUggZGHJG4qacr
 rot5cknNIRzSd0vqDfnPIQ6SGAbqxLXajvrBA4Ht3JPuXH048E1meD2E8hZWmiGSq3FMcQyfytH
 v+ke8UNyxyEr0vLhk6g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX1JG5F02kUbBV
 c1UpMz/r0k1sYLuYwP/A8MjXRLorld42X/q5B4VmGbN2y1Tk1PyeNvD7pIyVoo+bVrpkaPkn0za
 8ahXFHV+J2pzH3CL0x/jeK17MF9GJoM=
X-Proofpoint-ORIG-GUID: nQVmIv5GSX_Mq0kOr2C9NlLzCXFWGW0l
X-Proofpoint-GUID: nQVmIv5GSX_Mq0kOr2C9NlLzCXFWGW0l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150036

Bluetooth fails to initialize during boot on Qualcomm RB2. Qualcomm RB1
and RB3 Gen2 are also affected, but recover on the first retry. Requesting
the UART wakeup IRQ silently muxes the RX pin to GPIO, leaving the UART
deaf until the next runtime suspend.

This is the second time RB2 has been broken by this, so in addition to
fixing the GENI driver, make pinctrl-msm warn about such requests. In a
few releases, once the remaining users are fixed, it should be possible to
reject them.

The patches can go in through their respective trees, but without the
first one the second one triggers warnings on all platforms which use the
GENI UART wakeup IRQ.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Track function-muxed pins in the driver, fixing the race with pinctrl
  (Sashiko)
- Link to v1: https://patch.msgid.link/20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com

---
Dmitry Baryshkov (2):
      serial: qcom-geni: Select the sleep state before requesting the wakeup IRQ
      pinctrl: qcom: Warn if requesting an IRQ remuxes the pin

 drivers/pinctrl/qcom/pinctrl-msm.c    | 63 ++++++++++++++++++++++++++---------
 drivers/tty/serial/qcom_geni_serial.c |  6 ++++
 2 files changed, 53 insertions(+), 16 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261213-rb2-bt-fix-84896acf2083

Best regards,
--  
With best wishes
Dmitry

