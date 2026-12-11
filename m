Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967071;
	b=vTcvDFoaU38LfjtwaFGFFjxq+ivg96pQluyrSMTTVI06Wb1O/PeuQw4WYoS3AGUezUf6
	 mkLlaviscz0cv+biZVjSpkJGBdyqQJO6ob7RpOXSi6GrcKJltGmjUQVgQEPaz9WN0Ijyp
	 qysjXelKjThJlMC0LU1DgdCfWdN0SqIBdvDZOdpIvqhQ7hP1SoNeYMUqbt43ealxMPCiK
	 vVyCRCH0UkeDV8CCxfIcWAeubBZCFJVAAooUaYpYDsDiBteFDl1Qm+D/19C7+dl9lV+51
	 UNJQcLiX1RlBG/Zn6VQUbUVkrOw0iWEJzYFCdCmPnB23Rsvk8OEZJvhUlFckVfAxkqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967071;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=D24q/6DtWAvpWZIraXwLv0ccXVHlKpGLpYDCHlfXY94=;
	b=dVCMW/Zj9Nl3S8KzgfDvWExFPVpMco1iBV160w/5lgeerHfQMt+DHO5hVOvv1MaXri9h
	 ZYXM1dPPZIIvoV0Ki4ZdJoBJEyyrOb04ceD2UqmOuiURtfgWt9oxqYg+yCrylhM110Zgp
	 67P0rR1hsHOO1XKiUX90f+KpYu3CPUBYo3ueSYVuQUOG0kub6Vkb1RAolUV++3siqDYDm
	 PwVdfPu/h8IRVVFlASzaMZ6Tav/LVbV4JXFqa3LA5xXRRB+hI8wgkZ3nNa4XHJvNsQ+oy
	 LRZNZWntR/9f2f5xev4F+jg2JtrWjapSv3Sbi3wsFrWLgvU7B4dHcLamGR386munpJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=igU4ctZM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bHDL7/Le";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138B2606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 138B2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=igU4ctZM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bHDL7/Le
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uWTT1486812
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:31:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D24q/6DtWAvpWZIraXwLv0ccXVHlKpGLpYDCHlfXY94=; b=igU4ctZMxJdNGXZ8
	m8VGFW7PYr3VGZla2QNidbyg586c63/3kCCZsWLDWPKdpmdIhC/xPPF184VRhqHm
	T827AK2phpVSiBGfOVQGboAoJg9tC+FQ+nzD3dG+AQQj7i34JvxSD+3hn26AUVa0
	pl55ajmxs6ykm07oSQHswpc2Mu0XlhAIuZ415HOGgsIBWin0IGjA+n/UwDjFnRIE
	tDn+DObNsASfetGkTy8FpUpju+xqaAkkW6LwE0ZPnlWL1LTeFWiyjdJ5hGXn/w2B
	/eOZgn3KqzJpa9dvoEE+ngLpG6PTSZyXZk3OMCYk51CexZK/P+IiidVccszsqZMM
	rEQPPw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1su6m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:31:10 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e18ce399f7so41215b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967070; x=1797571870; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D24q/6DtWAvpWZIraXwLv0ccXVHlKpGLpYDCHlfXY94=;
        b=bHDL7/LeSTMAGNbMA2ax+b+32VFL4m+EmBzShUxc3eCeNViPbIbWkltnYoU8jv8Fqv
         asaOUhhMiVDRnxQ/mpAx169zQCpBbze/ocjkIjDuuqtg6R6TRlMzQ3I+QZrUosWv9Pr0
         AxkQRTibNNc/R1i5y81yktNqHq39NERfM0QfUDiWmM83fHXcYsTDtBwVZl0/0Uu6/Zmd
         IJ/o/na8XOwofqbc4uF6U8/M5XcIaPl0max3qL3AGWjCBcSH3ZSCIyJRBw1GhCDI8fMF
         u82tHe71jlqoNskHyfxMLHM+6xdEQZypIWJgVEOjr9yE+o/8DtWUEGUgsGiXZJPH7YgO
         OuzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967070; x=1797571870;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D24q/6DtWAvpWZIraXwLv0ccXVHlKpGLpYDCHlfXY94=;
        b=RHQ18wT/CJZ4iWhk1HzqjkWjnIl34Bs2nE0Y5FtdnTOn7vm43i/KNQi144I252tMZs
         9bXIw2xVWYMtpwHsHhCHZSWxtwIl6EIfaKd5jaOhexrLwccKY8yZM29W4YFQBt6j9+Jg
         +xboVNTZyZNNC1saoV9aaOQQPbB8qgd6ySnuInwMDpPlolbFKgYW2xPc3ZCikyNsTgER
         3SWD7Qn9P+6a0pX9IkN4rx8UT8N/3cpnW0YnZ3jL0u1eK/Lbqaz6J/iCXcg4MLJYAFnH
         v+lH/QrkeyCmUdNHfKArrU3u3Con/YplnD+Y5osO5vfkn+ryv8J2pdciPIKabKTBDWBV
         b3oQ==
X-Forwarded-Encrypted: i=1; AL+hErE4oThyVD67w+V/l+HCj1Qv7pJWYuymY0habrmqc8I5OtLwu+qSADCc3+N/EaW5zV37pNN+tgz6DjD/rWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnnvDzq6qhw150262L33CZZjLTif/4AgHQ2cOFcS96iTQkPVV+
	X7lKbssMkpIQjJ2qDJq2E8zlP75+97KCVN0zOKWLHq2BOPyvXiq+Hl1HoX+5ZHtn98pKcL1RnLR
	O8/AwwyfxsfmoYe0R/f714gdIrLZHs/+5shnGZVcrbWn0Fdn67+/qmVhkKqKvy+4r/KU=
X-Gm-Gg: AZFdTZc6ldDkjuMGCJ1zj4/EVhQw3S6Ms1dJlL+GBpOFSjoH0nelPHgvNKXemKcxuUX
	kdPV/bMpA4VD5Xa339RzoZtbf2LZM12/PdCRYHPVx3ZFPqW8RbHcaaYtIZiWc75ZOeL6l7UxXrv
	bFFV9KCdPFIKs4tJHKijPTsHOSQHNFluDa8OGzJ/JFqZM/P5x5xwobnSXaGsHPTzqvBL0HgaYFk
	ttHtOO6PHPezye4QnSQdrgYL7soIKlcj0SKS8SJVHEg8YO54D1b4RHsMNmOybwqRdDEv19k4MZq
	PjfYEMAVRu5EMEl0CehCZnzUHUpmgzgOvXRTkeXyEroFSxpXId2322CjWRshq7Gejq+XjkY8c1d
	GBla5w159CV4UkQ06DvTfh2jAK5o20uXEAyqqg9iFlBCxAFIB9M8wFQQUCEVRXH0kspLHMXz7Lf
	AaxxV0wsH4zidHKd0+ICzr
X-Received: by 2002:a17:902:ea03:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f47ba00ebcmr27583135ad.4.1796967069630;
        Thu, 10 Dec 2026 21:31:09 -0800 (PST)
X-Received: by 2002:a17:902:ea03:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f47ba00ebcmr27582685ad.4.1796967069138;
        Thu, 10 Dec 2026 21:31:09 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9763basm7959925ad.13.2026.12.10.21.31.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:31:08 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 21:31:04 -0800
Subject: [PATCH 2/2] Bluetooth: btusb: Fix broken HFP over HCI data path
 for Intel controllers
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
Message-Id: <20261210-fix_hfp-v1-2-b1abf827d314@oss.qualcomm.com>
References: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com>
In-Reply-To: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com>
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>, stable@vger.kernel.org,
        regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>,
        Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
        Marton Toth <marton@martontoth.dev>, Jens <kessmeier@t-online.de>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX143jecz1j0He
 EFRHr46Ar5Np293wkPeTfZQsy+spTgSbAx4V5ER/C+fCHdzjoUrbsPYk/5+3RU7iCtqHuynMc2Q
 7vdeiBklJoKU4n4D6MlRkX27PrKUD/3yYAr/uOYe4L1bRSVjn4nTfV00gLnckE2xvnDVlhKxayv
 BZON3NV8o4zpKRLBF5ZoEaZHcnwJH4FvDsa1lMlyK0mnKhaC5wiwCtiDFwrqFrq2kki9+zvOoWu
 GHKoRg+x8+TydNpS8akA5OgnX8GA8LbrnobuL1FldkiGCgw+6bRqt15OT2C7PEj2Rk9qs3/D/dh
 6gcn6fVamVokv0SVp1FNFFbJz6VdXl0gvfkqBZ8G4c9B5rTopAlbQLf42EXWoRn/maVlGdjHcZc
 8k1kVPixXsigHIBsnsRLx0Qoe5KFwJJw03N11pqtq+pijBoU3gehwSh4g/bDUGaNGvHemuRObn3
 P9JM2EF5z0E2Im/SV0g==
X-Proofpoint-GUID: TS9X8Y9pJYwGJop_Xpe1RXIidzlUFNEz
X-Proofpoint-ORIG-GUID: TS9X8Y9pJYwGJop_Xpe1RXIidzlUFNEz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX01y/bOaHj49Q
 6SNRuth2+vE4A9qBazYN8e7KAHaaMSDnVNd8BrjVdNKVk354CkfztbR62DDABO6khH6p1VBVur9
 3Q6PUUweP3ME+S0US/3WqmtCVRaVtR0=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1b8a9e cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=YfAk4-xtS184V-HfxSMA:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021

Broken HFP over HCI data path is reported for the Intel btusb
controllers with the VID:PID below:

  8087:0aa7
  8087:0a2b

Core spec requires [Input|Output]_Transport_Unit_Size of
HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
but these controllers reject 0 with "Invalid HCI Command Parameters".

Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for all Intel
btusb controllers, to avoid the same issue on other Intel btusb
controllers.

Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
Cc: stable@vger.kernel.org
Cc: regressions@lists.linux.dev
Cc: Kiran K <kiran.k@intel.com>
Reported-by: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>
Closes: https://lore.kernel.org/all/2026120426-presume-haven-a398@gregkh/
Reported-by: Marton Toth <marton@martontoth.dev>
Closes: https://lore.kernel.org/all/1796755965.e9e408db17dc@martontoth.dev/
Reported-by: Jens <kessmeier@t-online.de>
Closes: https://lore.kernel.org/all/8ae088be-b298-4f6a-8919-ccf81ffe06aa@t-online.de/
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 drivers/bluetooth/btusb_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index c18844e3c5ab..0e4c42904f88 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -4615,16 +4615,18 @@ static int btusb_probe(struct usb_interface *intf,
 		err = btintel_configure_setup(hdev, btusb_driver.name);
 		if (err)
 			goto err_kill_tx_urbs;
 
 		/* Transport specific configuration */
 		hdev->send = btusb_send_frame_intel;
 		hdev->reset = btusb_intel_reset;
 
+		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE);
+
 		if (id->driver_info & BTUSB_INTEL_NO_WBS_SUPPORT)
 			btintel_set_flag(hdev, INTEL_ROM_LEGACY_NO_WBS_SUPPORT);
 
 		if (id->driver_info & BTUSB_INTEL_BROKEN_INITIAL_NCMD)
 			btintel_set_flag(hdev, INTEL_BROKEN_INITIAL_NCMD);
 
 		if (id->driver_info & BTUSB_INTEL_BROKEN_SHUTDOWN_LED)
 			btintel_set_flag(hdev, INTEL_BROKEN_SHUTDOWN_LED);

-- 
2.34.1

