Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613141;
	b=DyQdKTSqEtQj5yYQ6rPie/m5piNr6BlbJa1kQW0Ql0QoSHTqs4vUMiSLFiwilxI7cu5w
	 OwvBeQRw7mn1x220zaM3wlo2EKtWCwqZR8pthApV7DCBVQQQrt3Igt0H8LbDTTFFPwPkz
	 wdzzKqRGJ9Zh0rW5IEUHRnDhSfV/VEfLc2aEijV3pq1lcWpcnVh4y+tm6OeF0NNmOYth+
	 E6a7D7eeHEZm1dxHfegvY/J6qLsrZJo0xqR7S8zoloUr7erb+uYjGImArziO8ac/L7FTj
	 B3XIPiWUgCJzxMDxM8Ec2sQ8OOm1M/AminBDBuTaR2h6+eLayO9rqO9XjeaFo6CVirw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b9/WBOsVGJEPEFAWSC5hhdB+0y3TeO2zqUYU4M3KC40=;
	b=rJnju8P6csmc+yL/MJRNht3npS+EAY0nMkwkYE0ahuD07QcepZkjOZtGSPULHD+hvG52
	 WBM66s5u5FirQsAYzjVyLBb4OUlnc5sqdRZI4YADuQ9hUOwwJUdZkZJX5Glw3ZePX294/
	 fjrZrO6Wq4HOlZsXX1LkqhPcHf5pTgJRRr7mAneEIG4r/VqcfNChr4f/ZskS9EktZuh2X
	 KT1w00DqXIaNi0bueM/xsV0EcaqdPdBWrWK106Yj+iuEdJaV0+Ou9yUBOg7R8Xd/XCnij
	 NuMjKjoSf3SwlWKZUA7ShLmyQeLTvPx2p6WWNCYdFE6RYFoHuUavwM5P5cdkXJGjqxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWkulUup;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LrxVVobk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F35606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F35606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWkulUup;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LrxVVobk
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a9op1467770
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:45:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=b9/WBOsVGJEPEFAWSC5hhd
	B+0y3TeO2zqUYU4M3KC40=; b=iWkulUupsJkB/R2aF14M3ylyGHUsJQx5kz7Xft
	DDGSN/3Q+YeB216GCRb4pkDJeul6iyV5iDUGNcEMqvmq6y6FbsTHde44O+MkLTtk
	SBOgiQvtmpmjp3mYQ8rfQi7OtIa3XQCLbawtZrc6ZKMYnA3tFLfppERV7Sd5De2p
	oZaqOawG870VZSXW4qgPy1Xvv3vSPq7J9grYyA7qXt5OP5wF3ZW9IcCROA5BiCMB
	YwFhwl2bYNSj8vlNzGN6Bym1IfZaFlpIk4xhZHktUIp5AAGPcFt1VZc4yIs7N45E
	Kk7/4u+8af6kM+GOo1MINNCWqIJtrE8AxuR3oa7S2HXRU6hg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa40psj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:45:38 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1426c0ee8so101157755ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798613138; x=1799217938; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b9/WBOsVGJEPEFAWSC5hhdB+0y3TeO2zqUYU4M3KC40=;
        b=LrxVVobk/QUK6fZP5JJfotofCJY8nD/TjlELZ+z8D2pTXlpl4wyN+XaNO3uu2X9ViK
         8YB1+Kyydtfs7cBXJFRYLSN2grSLye88j7Vd6qi/ik1ecQy19zVPQ3dlhudvDgaK7zeq
         tVCq3WCFubOOZbsx2MFCNhoUzKjTMVXS/gTHOxi0jvpvs819jsI0wBmIKD58eHlfr7lw
         UlEXXgffssGzOlQYlcaWn1+mpfRyL1R+5B13QXL0NSI5d3B1gyXyoJwICMAa/IVbtCGf
         vqf9gFXj1+jr7ZeR5GeMxTARgkUR3SynvX05KLLuCcaRAjL2UNPltSeZE1id8uOXJwwD
         YeSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613138; x=1799217938;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b9/WBOsVGJEPEFAWSC5hhdB+0y3TeO2zqUYU4M3KC40=;
        b=OFRMkD/0mKUu/pdXZGDAD3RnMCqo5zgYPuNlMFaAQkOW+cfpuIPPRKrH02vW7ZGkDi
         /xeA9zAMobaYNvUEtJ7g4eTJiGnmw3Mf98x5SGRbmeoxwa4Cog89+PLUftS+OymTeAhf
         kQbdKspm+fc33A0pAINw63TGJvOiz/rUK8hZr4BHiVspniJA7JXHhC7jafBLzUT/wVN7
         W7saejTz3yX8KXYF0fmn2Gc+h3xntX8iz9R92DK+B8OY0uS2CgygStrPyzlOHbww11R4
         ruGd1U0ZAtIftJN+Rakny1S34LeE99/pNyppSutvdH2SIxpBcW30A5WQTf89g4gJlcnx
         NK+A==
X-Forwarded-Encrypted: i=1; AL+hErFD+Y1mvfxh2aKdNjwxfjUJqBaXPYj28gH8zskxI93cTbDzfX9j85/xqPiNmaVIJMNxllzZ4LUbWgP9AY0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyv3EHuh/wSWouEvp/Qiba719TJs5tTTZXo79YG00mt9o7YNV6
	C3IBhEI5uesxR1fuJGMxpVw1jW/mS3nG3SbXn6uBO/qfb03CZTicckhIHysHC0nzGv/RbyhylG0
	5e1aQVnzlBwKKraSHHUeMP3m3AI5V6fUde5vDwqVGXEpFkEZ77t+W0/Mtm78XCgnHADc=
X-Gm-Gg: AZFdTZfoBv1qO2u7k36SQXiqPkD7Wol4lsVcYGxHzN1gxoKGIfYZNBHRw6uKzChUF4Q
	N1NyjJ8DN2bRXk5RBZBlWoxNfaWlbzIpnatAy4kK2dnopFqVnsLdv5w3MNmBswGVDhyuvjnfLTO
	Cuknj5Z1jYBXXJEFMNAk3F7xvZBF2aqsn31k0JA/dEchGV1IQAklFLrYP0uL89w63edBwPG+xXs
	t6GoOkUqrTSg4YvbmKatywC5pSc7IkHto+Q39GkaXWktZnq37r58KvkfOEISn5S0tjcMGVhHV0A
	SKib7++XzUiUMXOlicoOehMqlwzoQhM2krNfyy8mz+O5H1YB2c6H+ENW0X3ER0YOK0QJ1YRLdw2
	Porb/w+fqLotgHu6wqc34IaRVv9g0zjYK1zMmnGngcHJ0zZ3cGu61f/eeLMV3FO6FUQXhbCQNpC
	Acwufpnnbhtg9IXI6yCM4=
X-Received: by 2002:a17:902:cf04:b0:2f7:23a1:d68b with SMTP id d9443c01a7336-2f7721473a7mr209391425ad.36.1798613137773;
        Tue, 29 Dec 2026 22:45:37 -0800 (PST)
X-Received: by 2002:a17:902:cf04:b0:2f7:23a1:d68b with SMTP id d9443c01a7336-2f7721473a7mr209391215ad.36.1798613137293;
        Tue, 29 Dec 2026 22:45:37 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f776db4c6bsm168282515ad.44.2026.12.29.22.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:45:37 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: [PATCH v3 0/2] drm/panel: Add support for Novatek NT37802
Date: Wed, 30 Dec 2026 12:15:29 +0530
Message-Id: <20261230-jshekhar-nt37802-v3-0-4dd8e67520a8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIqoNGsC/33NTQ6CMBAF4KuQri0phfLjynsYF6UMUhSqHWg0h
 Lvb4sYFcTPJS958byEIVgOSY7QQC06jNqMP6SEiqpPjFahufCac8TxJWEZ77ODWSUvHKS1Kxqk
 UkhWVylSjgPi3h4VWvzbyfPlmnOse1BSc0Og0Tsa+t02XhN4f3iWUUVGCgKKtuRD5ySDGz1nel
 RmG2B8SVhz/daodh3tHllBB2yhZN8WOs67rB4jKANwRAQAA
X-Change-ID: 20261104-jshekhar-nt37802-a5a079c4cdce
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jayant Shekhar <jshekhar@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798613132; l=1806;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=L9PVY0MLwegL3uiaZP45HTBFbbgqvo5KqJVqb1hF9JI=;
 b=wP8k0VAhrI/MppQEeWom5nVIqjGzVzX1JHVfrBIqVszowPg8pa2ATd0ImigbNCbHkIjxcCu74
 vPplYYy+6CqAAzfoo1Dt4ykKiMTXA3Rhcg24HFirJYGTEF3tySWShjt
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX4sAdvUTcnB8W
 HR3HPwpIbgwUM6B4zbqLN+zTlV8TEmh0q8NU5N7juHNQCBSA03xfgIADOX/KmeT7LVHorQXBGh9
 w+9yoXy1hrN9XadW+8WMJ1n3GHVUKHxNv2P4UZLtHcfpoF0c0pMUDTNHXcnciyIBZIshMs640KU
 kxLjMkPl5RrGaEMUEYAHmb6KDF1BULtFR/yofZOckwzofGSWUpvPmOSs0h56j+HhrwXM7CqJB+P
 Es73k1c0aVmNr/wALFNR4PhiNh9sg63BS8Mv+QdZtVRtzY4ZUS0/Ch1Pz/5PxK4eOm+WtJwLoPN
 sGzGqjpBR0yqDxFnySsL3bHnFMkcn7rQpeV5pn35rKG5Lnu0yQfKyM6VnCmLUgjUV3h7lx3VDg8
 fKo2jmE6IZVnZyqTbKQEVcWYtKUahO2Yv4nMc0Z3N6zgMpVcNOLUx2ASLVfnGtJ0GnkKwoSy7Yl
 S89hc82d3ar0ZHE2ONQ==
X-Proofpoint-ORIG-GUID: AISs4DprfH5bfzJsyH6tvNRAqEHJpLfo
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b34a892 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=QyXUC8HyAAAA:8 a=e5mUnYsNAAAA:8 a=s5QlRKdHGtd43VHWYBMA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=cvBusfyB2V15izCimMoJ:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfXzf+xNW68jUke
 AG+Sd9HJlEzmABL6Uy9R9utAlVuqOJsdFhzfHK6V3/oGejGbvi9WS9mYtEQT1xcnZp2yY0hnVLr
 QE9Lc1KG0ey5SxbiFW2UCmTfnhIZcX4=
X-Proofpoint-GUID: AISs4DprfH5bfzJsyH6tvNRAqEHJpLfo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300026

Add support for the Novatek NT37802 AMOLED DSI command-mode panel.

This series first documents the panel's Devicetree binding, then adds a
DRM panel driver. The driver provides
the 1440x3200@120Hz mode with DSC 1.2 over four DSI lanes, sequences
the panel supplies and reset GPIO, and exposes DCS brightness control.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
Changes in v3:
- Rebased on tip.

- Link to v2: https://patch.msgid.link/20261109-jshekhar-nt37802-v2-0-a8e9efdcabd7@oss.qualcomm.com
- Link to v1: https://patch.msgid.link/20261104-jshekhar-nt37802-v1-0-58e5e7fb2556@oss.qualcomm.com

To: Krzysztof Kozlowski <krzk@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Rob Herring <robh@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Jayant Shekhar (2):
      dt-bindings: display: panel: Add Novatek NT37802
      drm/panel: Add driver for Novatek NT37802

 .../bindings/display/panel/novatek,nt37801.yaml    |  49 +-
 drivers/gpu/drm/panel/Kconfig                      |  15 +
 drivers/gpu/drm/panel/Makefile                     |   1 +
 drivers/gpu/drm/panel/panel-novatek-nt37802.c      | 544 +++++++++++++++++++++
 4 files changed, 605 insertions(+), 4 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261104-jshekhar-nt37802-a5a079c4cdce

Best regards,
--  
Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

