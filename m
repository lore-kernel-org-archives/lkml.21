Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967069;
	b=4s80PbdhQjSGaZ6CUkq+a67bmbOa4DroV8XbT0+AR7WbaFTPoAyGhC7Y8dRHfXbxoogE
	 0KSmtgt8bakKqNRg9BVH+IqVLYla6j6w7UXBYGqR0QbVjWHzxMOuduwVpwnAov9gw8Tjd
	 r5xJpO1AZXs4n6DuuhzUUB0evLt4UmUGe5RBJJw05ildaVRLyiS2/tqFLkYjpLIpdBzZ5
	 6B+aqAUL317A6y0JCXQ948r29/j5JgG2iQ/WmYf0X10S9BsE15Qimdl/WbSAfsQ1/ztFU
	 5fETOD0hL6M0ZybOimU/RQNuHBL2ISNocIRgyGRDJvc4RSAgIV/brIzc6Fg5nxhuHUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DTiTg8v9JduacEqYyzNpcT6WJXS2Ce17DMX3zpr0zgY=;
	b=heSM0bzHrcoygDlAFQRvbf0nCZSJ7SRDZAkTwGDJdNJDc9SH4EwnYoDmRMB4Srub7acD
	 V3fAiemKzhcWK1sJ16lZfYQ1OrBWscpUxLHUc4KL5/qqYpMmAOmuPj4cQQiFdR/ZGfLA0
	 iCsz62DkqVTp2uXMmFATvsBuAneeHOi12+9G8ryZFVvr2f/HBOozbx2xkcHra1nkAWGvi
	 +jhWegHZVJ/h/FBPvsdUy6GLx4k7yz0iNpHNHFeIoGOUG3VeH+qlVzTr9/0b1eN0wvuEf
	 4mTk9h/uahh/S4K+MosGFfRDXb5dai69R0YSCmzTWhKNDWqWOV4i1sKQibDLlPfX3dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MhRalblP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GlXkIsAm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D0F606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MhRalblP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GlXkIsAm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uOb4943574
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:31:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=DTiTg8v9JduacEqYyzNpcT
	6WJXS2Ce17DMX3zpr0zgY=; b=MhRalblPUmafDCTFeRTQc69QvgS3jwIJImMcVV
	PTICflSvI5xVeSkhU1MypQ8RooXgoXFwKFuLIzAQ0W0PRbcpGLy5eEebCnJ07+7d
	WF93CcNaISwqG215rDL2ufWxCW1mJoIm+iZTgcTMVvnNWMGNA0qaPIZqHwvu+McD
	0WEE62q2ieBHjpQ2K546cG4p2t8PkwS3RAVyTNb97qR0EDFatNH4mrtQdhc80lUd
	OhtUHsaNiwU6yAf/IxECxgD75onnpxHwgNu/ydRbiA8MIUTBC2miSPxyjO7oJ0sy
	KV5+AUfkb65nFWCY73o8cBtysKdTGFuVDOKmXUl43CSYSb2w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s4gk2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:31:07 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0422de188so1355905ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967067; x=1797571867; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DTiTg8v9JduacEqYyzNpcT6WJXS2Ce17DMX3zpr0zgY=;
        b=GlXkIsAmlqdJV17l5/L9jOaYbG1S7I9dz8NNT3eNFM3AgVPZuWJ3Ah/V/b6HSKKur1
         8fC4Uebq7rZwWO9PtfOPlg7L5f7f7y1QdKOci9U+56VvslzTH80U/ZCRebOdrCII1Y1P
         dch+qzKZ0r+yOx3jiRjNgzGyqp45j0q/Jjxsc8dX43ptZFq9ZoHaoA/C7+HAzZFc/oql
         eE95zYJd9JpTdmsKgiPXU48wwO7dkjDD08w3DlJHreonssNplciQSkIAeOFMEdgJL4AX
         jsyoFnk2yEhzlfKirCTTmnfA0thtJloc814MUT2iZHOH6s39LUoXBhv0To5d6meT3kvT
         rrog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967067; x=1797571867;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DTiTg8v9JduacEqYyzNpcT6WJXS2Ce17DMX3zpr0zgY=;
        b=hmHYYj8l4uDVdipx2GTEA2/zv3h5w+w/zQbjibl94mhm6vUtDbXf0hKSYbWjQZC2Tp
         lTb9g5u+k5mHO5jrAgbecS3hDLMpIL/XELP1AxyIemxJK9mnim0vkzcU2d7+JcHwf9H/
         zfHyZFp0+cT9nIcrGnBXvbt/+PgU4jjypSzyU+DZV0l4IYIfHsjTx1qTXz7lr0wKY3Ix
         xRI1QmHVg3caNk6KMKiQeC9rd37jP1BKKvNYutBCfh3pfuYXSuJoBYdjJex+WYV0PBoF
         czxCstL7SUOGWDH31lpaxJOgUELy7EU/5x4lHrqqKTNhceiDROPz0KuVBOr9/b4lTE0y
         jeiw==
X-Forwarded-Encrypted: i=1; AL+hErGI8OOl8+5X1/9cYNrnGhwvHtywHWeBfQPWwcqz1AlG/WljlJobLNbzKN9VUXOSJYM29A6Rwe+PSRY+HYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEZFuikJzt0IHQWExmjaZ0Po70fruDBTmZAor05R8xJJNRfYnF
	DCqDjfGE3SbhoqM8wmZglGrPFSOdRXMwfUaRHW9UDIyClBatsYdxNMjw8oQTVpIaLA4dKXZt8QW
	8nM7tbj94Y8w8rSi+0IUfQXh45QLA81iuM2IaDgIqbJa381WniVqmPfUBgZja38UA5SU=
X-Gm-Gg: AZFdTZdk33qH/E+IZHSg0SOiGTMWf+cgzEbHCrzG7KteV8e2/mypT8V4rYMNdc6bF22
	NA0ZJSDwZ3KAXgMARsjOTnkuRExSPfx1bfAibSUeIC7ulWqjZr9yWMutkjtNk46B1u/MgJsOpEl
	Idg5qZze6J0LEMbp2POibW2PVCvSfx+ogXxEnOomnC4FE3UV0qaK1/Uof/zPX+O0dPCfh7a+8gj
	lzrYjGfLI+EWYrSzRKWCWrp/15uu3fUJRSJf2D5xKH23VVpdB2RY8dFnvm8u5TISqzLiUPjasrM
	C06Xdi0ID02+8W617+5fL2yPNO6t8kPgK/s32hRHESgw1kK2u2nY6iTYEgIW1YaZ4dKRni//nOL
	0wFCfYeVkzxx4BhW3YnjJv6BolqM3ecmtASKCXIcZKNSB2EiRPavImgRZzMFIY3c0xfukDbLDTQ
	HMSMZ7xgAfzQKIh3VD9uqY
X-Received: by 2002:a17:902:d2c2:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f47b4caec2mr26735485ad.0.1796967066668;
        Thu, 10 Dec 2026 21:31:06 -0800 (PST)
X-Received: by 2002:a17:902:d2c2:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f47b4caec2mr26735255ad.0.1796967066273;
        Thu, 10 Dec 2026 21:31:06 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9763basm7959925ad.13.2026.12.10.21.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:31:05 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Subject: [PATCH 0/2] Bluetooth: btusb: Fix broken HFP over HCI data path
 for Intel controllers
Date: Thu, 10 Dec 2026 21:31:02 -0800
Message-Id: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJaKG2sC/yXM3wpAMBQH4FfRubbalhZeRZLtnHFcoA0peXfD5
 dfvzwWRAlOEOrsg0MGRlzlB5Rm4sZ8HEozJoKU2SstKeD670a8CqwKtQ2mwVJDaa6AUfU9N+zv
 udiK3vXO47wcM4Gg6awAAAA==
X-Change-ID: 20261209-fix_hfp-d94dbcd06d81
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX0mRTbUKHxZxQ
 P462R4vYzhS4BgMxJjfyNBQ5d1yWN4SxgtDWY4t4oRvTrm32LsI1sFYYrdcccEQOGSm0ija62jR
 NqbvXBcYT8L2rySAWR3OZaqJOnPTFzoOVHTxPRJ144kBojstbrjumYDBhCWtndp7ZWTKC82B1+u
 qpV/yPbNAdycJclSW97yb8/9swR0mwAyfAjnjYTgYZhl4LvqWjdNEPz0u8T5+Ql4Dq8xMjiZtGT
 ihzr7IVaeBlFQ6OALAH5ko7KoxHSkPys4TIhAHMNiBo2anMNJR4qnY8rYvmsoFe6qT5qCu0oGle
 yeUgsgk88JNt4ytmn3jYv609enU6nrHjG04lR66d3jjfj9U7vhZAK7n/BFZH8qPcDl/ay1YW4u7
 lwaF7P/hWBtPFWPWUFV+9XErVxdmTamlALihst6OJQuB68sC9rhMh2BcWvZ/mjxdDvAr8Czj/fl
 njLs5tj3439n+Ro0MnA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX6txQGGpFOS20
 3HFmuMAsBCiN4ktUsg7mIXHBO5YETogz/gP8WeixR1CQEyBGvzsSchKMRF7ZmJMNrIaZG9BY40r
 QRQykbHRn3MDL2gG93vD0P61LXWNngw=
X-Proofpoint-ORIG-GUID: h4-G4IN5g2ujB9PoARv-dJbH8HKSd9Cw
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1b8a9b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Wo8ZT-hw9m-wPg1CAPUA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: h4-G4IN5g2ujB9PoARv-dJbH8HKSd9Cw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021

This patch series fixes the regression that HFP over HCI data path is
broken for the Intel btusb controllers with the VID:PID below:

  8087:0aa7
  8087:0a2b

Fix by introducing HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE and applying
it to Intel btusb controllers.

Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
Zijun Hu (2):
      Bluetooth: hci_conn: Introduce HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE
      Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers

 drivers/bluetooth/btusb_main.c |  2 ++
 include/net/bluetooth/hci.h    | 12 ++++++++++++
 net/bluetooth/hci_conn.c       | 10 +++++++---
 3 files changed, 21 insertions(+), 3 deletions(-)
---
base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
change-id: 20261209-fix_hfp-d94dbcd06d81

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

