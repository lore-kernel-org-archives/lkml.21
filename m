Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602732;
	b=hxVr48yTUgzwvgw+1nYsJ4AW5RkHuat9tKdxynTQfxv8WMRepLEVoifYpspL6MEibiqO
	 2FCrYgIDHM/9LCrb/S2LBMwPgQVOUpLHfZ5KxElJ7NTdnCqqesAR2p41cIPCs7krC/lEg
	 ckhmOr6BS6Q1qPc5nyccTBBG3E/BZy7XMUmUUDrhS93TWK7MRGvU366vHgA8lWtNU4bpr
	 y0i4cmShC1dxwBAhuFe4Q1gHJQyDvcqML6ZkzTkXdI54u34Csx0AtOSbbsBSHpXJ5eMf9
	 Q0oJgY7A/gUOb3QBzJgT6DSx1WB1jqsb34bz8+puRcrdJ6TigF5bPRRBPQ3+fLpzq7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J2/JGqu7M2X+iz4rSkD7W9E3kS8u0un5J4JwLGFIXbE=;
	b=zz1WfXkH9FcHTJ5xsbbPNyH+pzQeW26eRkvaz8OFoSvjWVVVquZ2r63p9AEPCSTN9ot9
	 BWlTqd4NWCnIxNHiXrJR1sC4jtNu7I/fopcngCpQDPXnJmRr3F50Z3GQiWjwYyv2zMZwQ
	 zBqerSq0PlDdHZKs/cskuSKPUbwfJDV1n4HxYJlSavgDNe1kpy0QRgQfmmGUG6l0YpwG1
	 GMUEi7RdtyYiZtKW1ilDqs1WRBK6kwt7CENEf1QgUbHqBbd8oWdXuqqbLLOYwp/Ejce9i
	 O9DXY45YaCVBElW5+nQzmP9wKX0+nfKC0qDdzN3jkKx7hAd97iGu2vSSBXsvOub/0AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mli2NZbZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OGNDVv/r";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D3F606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D3F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mli2NZbZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OGNDVv/r
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICx6Xe3972137
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:05:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J2/JGqu7M2X+iz4rSkD7W9E3kS8u0un5J4JwLGFIXbE=; b=mli2NZbZ7nYdOunm
	8ha3ts8RzTXfdLx87L1pNMgjhzpQVzl8bjG2VPng0EezlxIi+Y1E+U6TANpfCOYN
	2tbjL5z90tdQPOPBKdQIOk0awAQEBbmZEn1TXC7tinyqLu1D/xl39dqpFmCNkSGs
	m2+L3QP9rcqpCLUubFssJccmobiZHnCNwjW5RLz/tAHe55hD1kbR7DNfZbQdyb/G
	jK4T5a3eFjAwBd26yI05xrA4K1msTBIYS82pG3NVBN2CWR27S08k4hYETffqKfNT
	BNpNOlo3JNkQMdMD/Jtjf+2kHuRUtQL1uX6rfF7SKThS5dQ0lQ9I6y7a0tseJvPM
	8O/WTQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5ang7sc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:05:30 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e0b2d9ba4so1627344241.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602730; x=1798207530; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J2/JGqu7M2X+iz4rSkD7W9E3kS8u0un5J4JwLGFIXbE=;
        b=OGNDVv/rG3TP0+htWB1jeDljiowT20ognpMFCm2hLGRfi/R2ngabP/Ecv+pTYQKa3Y
         XLOquawnTXbiYC9y9B5VBSOaIPOdhU5JHn3PbOiiQTC3wCPi1WSwxPa8Z5YNuKPs05Rh
         pcM068KcdzyTNEgNLQG95NNIVd2Z15fwgYR6qfZmQ2W/ki2sj+FXqFvK/dZq4nnjRCH1
         zK68pDQR54IenPcbAPmC7eIb76uvgzYNRv68zGpBoJr2TUuAZFl9F+qVNdb/1MXUx/Ve
         g47YsZX939Zrd9HXQDJO9kueAyGhcCnDiyAWtMIoVp7y995QVrKEHG/jYD4egLQX9oWX
         hRsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602730; x=1798207530;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J2/JGqu7M2X+iz4rSkD7W9E3kS8u0un5J4JwLGFIXbE=;
        b=jfclsHmlic4JeCn5fuwkceaN4Xoau/tdZWT1fynCsP7Vx6v5IhpACwjTwalaQQVmAQ
         MCuD/PVrJxD08yUBm0s9rUjnrXrEGsMHpXKij/wR5MZfQ9jPQpv5zsqlWm1hQ6FS2yHh
         lkohPIbKx54aD40CFX4rKoQvAAGtlvKOpZdQ8EkfeZmmnphgI0UHvzYoXkHfsCF4j3Pa
         sQwNJ3sTh2w2uSquLODobRZPppghGliJeq06Pxt7pZZDb4HU1tsV3m/RPcxdOW0CRU+v
         tGvCzuHxsZzUEdg0Ug/lqcTf9w+TmpwQSlU3/5L7l0nJKL3brIopduErF3ScMoSv4zan
         hoiQ==
X-Forwarded-Encrypted: i=1; AL+hErEdYdu9l5Qn055xfClijghH/Xfs4BpC5+rtlwtwUbhcZeJvWrKySoIf0RZ4qXi1gIXRta+yMHMoxLG08h8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmnGiZVRkPl46//adk5+Fk3YyuMkbpjVrDJGyIscemriuwo3st
	2DGuHnmJVcg5ewRPwsXaXlhXb7XdTu318l5fhihbQwIw3hlvV3tSuWZolQ6mhRVhK65teRkt8ur
	Modauis159HZUVh6aMyFK8H6Qd5rhfa+1qo4Fl6Dzw9Df6fo6ES6tdR5laSrqCXnkYoI=
X-Gm-Gg: AZFdTZfwaqDasYi6fY2j0Ga6EYrsxPOwCMT7QG+F9m1/GNWI/stNY87tZjfKkC9RJ5B
	qUf5vueLSBnHb8+Bt+YvyWDzGbNeMl1vYNwgt5Hr7EiyZQqJfyFwZLLuGv8Lar2i2ViBRnHZZ4B
	K2N6z9rgHSTB8hP/Gss8Ec9/kZqLxlBj4mUOnCXAVxkifw8jAfhawMkQU06GwyDy8KkxhNcaNgM
	LBForvvEZvION1tAcCn4HYBwYf2+nrLCp/rXqeZbL7badkQzfuUCs+pETS69pCsCzVnLzQM9sqb
	Vm023Ub7jJ76PPwDwy+Ew1PSzWophpKfC8PkweVWqypJeswXMg+r8PnzuyCaPV3rHy3pLQ8firc
	jF1xUfKarHq0MXexabs9hrLPdqB2FvxqU1697DS2+JceceoKhnFWJ4/BLJALM73UzekeJn3dC8I
	vo2O9AQ30Cnj4qrcMMKIvS5ne57DV4BA7kSbsv52fWwlaVz1zOr4D+yj7jMcwPh313PRnLTTzP
X-Received: by 2002:a05:6102:61ce:10b0:7db:38fb:9f38 with SMTP id ada2fe7eead31-7dd6c1ccdaamr2019298137.10.1797602729511;
        Fri, 18 Dec 2026 06:05:29 -0800 (PST)
X-Received: by 2002:a05:6102:61ce:10b0:7db:38fb:9f38 with SMTP id ada2fe7eead31-7dd6c1ccdaamr2019225137.10.1797602728866;
        Fri, 18 Dec 2026 06:05:28 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de4a2dffsm20403041fa.20.2026.12.18.06.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:05:27 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:04:52 +0200
Subject: [PATCH 5/8] media: ci: test Hantro G1 and rkvdec on
 rk3288-veyron-jaq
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
Message-Id: <20261218-media-ci-base-v1-5-61d2f4bc3964@oss.qualcomm.com>
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
In-Reply-To: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>
Cc: Daniel Stone <daniels@collabora.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=15248;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Cgtogv/iS0R3KXKZICTzu4SnHrIftn+nxdWzUEMJMA0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJT2XbdXNMpK2evtMN7eMr0S2M2jidMM1pRoVF
 SyTTCDVdKOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayU9lwAKCRCLPIo+Aiko
 1d+QB/4xtGPf6fZso+cO92O2cIH3lr7iSEyz1PCBLp4Qo/SFqxsAK7GzMfF+IvjCG7Cz2SFofOw
 H6jhH3Fl15EkC8+LbGULqrIobVREdQa/KwTXWwJ61lf9rINoXrIe/3SIrbWQ2ji+jZ31v6ySRgW
 oprSeHGU4sa8iGbpmED+N1HyiYNlV7YPGbMDxvQ7fDB2GSkTbgtdqaS1Uchb8GKu5J/TVK22DXo
 qoD05UtA0v/SKizTn/KNCK/HPKUV2g8fNrXyPqq9iY0EKnq0MUPRBlovA4dXPYrtlDZV99h9hWn
 C1tjbmBgNiU9u2NfFLPcCb0W9EaTg7ZY5QEXiV3RCDZGGEmA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b253daa cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=e5mUnYsNAAAA:8 a=wZR7Cg4Tm-lbmuzIOjsA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX1R/YVxDQJGGu
 89n4bIhiWXse5zUV4iCM08iFdCro096cvPEIQwyyj41cfIB8nkCh536EyN47QV2mKcDoY8vL/SI
 6tFA0n7KifAcEah567X7hzCuNgCqvTQHBD1mP38Y/ndgTU1+lIvtxn4Q0JCppt3Pf8BTj8e2dhF
 XOyDj5EBOkfDlHon5/TVdNyzw2WhvBvqX0dton2qZY0LPHf8raqdduNHTXGFkUlxS3pl1gYKob+
 QP3TQU33JuYcYvGWTlW10QBGq4LOkeq+2+jDJMp12VfZQRMVZcNbnQ7+jl97jYS5qCKUatJvf9+
 XUfFBSx4nc7uGvl1NyHvIgORp5uE6sKv10I0yUNym89aPs9skYSufSledUJ1YK4kyic635HptQm
 we2R2N1bLUE1f84gYwOCysuUKsqn499qRZkIPjPN6jCXas/DBPAenusyXmiPftigq+PI2mttY/N
 mPLRJFGeSrSIBXRG5og==
X-Proofpoint-ORIG-GUID: Gc5-MIsXX8jeBX14pHpX8gNSkUzfoP2v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX6ter/ha4/RWb
 8/Z8FtFIxOFtRuO9Q0gvZO02+MmgSoUzHHL7nT375JofSeNSEmUA/obYMxGrUm+5Si95n4jOZjH
 xCUDFDvltSutVkiAMMQmU01yTqc2boY=
X-Proofpoint-GUID: Gc5-MIsXX8jeBX14pHpX8gNSkUzfoP2v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180055

Hantro and rkvdec are stateless decoders, and rk3288-veyron-jaq is an
armhf board already in the Collabora LAVA farm, with both of them. Build
an arm kernel from multi_v7_defconfig and an armhf rootfs alongside the
arm64 ones.

The two decoders do not share a codec on rk3288: G1 decodes H.264, VP8
and MPEG-2, rkvdec only HEVC. Each gets its own job, so that the GStreamer
element for a codec always binds to the right device. Stateless decoders
are run through GStreamer only, as FFmpeg has no stateless V4L2 support;
the rootfs still carries it as the MPEG-2 reference decoder.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/ci/arm.config                        | 16 ++++
 drivers/media/ci/build.sh                          | 34 ++++++---
 drivers/media/ci/build.yml                         | 12 +++
 drivers/media/ci/container.yml                     | 42 +++++++++--
 drivers/media/ci/gitlab-ci.yml                     |  2 +
 drivers/media/ci/image-tags.yml                    |  6 +-
 drivers/media/ci/suites/fluster-rk3288-g1.toml     |  9 +++
 drivers/media/ci/suites/fluster-rk3288-vdec.toml   |  7 ++
 drivers/media/ci/test.yml                          | 45 +++++++++++
 .../media/ci/xfails/hantro-vpu-g1-rk3288-fails.txt | 86 ++++++++++++++++++++++
 .../media/ci/xfails/rkvdec-vdec-rk3288-fails.txt   | 10 +++
 11 files changed, 250 insertions(+), 19 deletions(-)

diff --git a/drivers/media/ci/arm.config b/drivers/media/ci/arm.config
new file mode 100644
index 000000000000..296461231fec
--- /dev/null
+++ b/drivers/media/ci/arm.config
@@ -0,0 +1,16 @@
+# Merged on top of arch/arm/configs/multi_v7_defconfig. Modules are not
+# built, so everything a board needs must be =y.
+
+CONFIG_MEDIA_SUPPORT=y
+CONFIG_VIDEO_DEV=y
+CONFIG_V4L2_MEM2MEM_DEV=y
+CONFIG_VIDEO_HANTRO=y
+CONFIG_VIDEO_ROCKCHIP_VDEC=y
+
+CONFIG_CPU_FREQ_DEFAULT_GOV_PERFORMANCE=y
+
+# abootimg with a 'dummy' rootfs fails with root=/dev/nfs
+CONFIG_BLK_DEV_INITRD=n
+
+# rk3288-veyron-jaq
+CONFIG_USB_RTL8152=y
diff --git a/drivers/media/ci/build.sh b/drivers/media/ci/build.sh
index 74946665490e..ed497ac336ab 100755
--- a/drivers/media/ci/build.sh
+++ b/drivers/media/ci/build.sh
@@ -12,12 +12,25 @@ set -ex
 apt-get update
 apt-get install -y libssl-dev
 
-GCC_ARCH="aarch64-linux-gnu"
-DEBIAN_ARCH="arm64"
-DEVICE_TREES="arch/arm64/boot/dts/qcom/sm8350-hdk.dtb"
-DEVICE_TREES+=" arch/arm64/boot/dts/qcom/sm8650-hdk.dtb"
+case "${KERNEL_ARCH:-arm64}" in
+arm64)
+    GCC_ARCH="aarch64-linux-gnu"
+    DEBIAN_ARCH="arm64"
+    DEFCONFIG="defconfig"
+    KERNEL_IMAGE_NAME="Image Image.gz"
+    DEVICE_TREES="arch/arm64/boot/dts/qcom/sm8350-hdk.dtb"
+    DEVICE_TREES+=" arch/arm64/boot/dts/qcom/sm8650-hdk.dtb"
+    ;;
+arm)
+    GCC_ARCH="arm-linux-gnueabihf"
+    DEBIAN_ARCH="armhf"
+    DEFCONFIG="multi_v7_defconfig"
+    KERNEL_IMAGE_NAME="zImage"
+    DEVICE_TREES="arch/arm/boot/dts/rockchip/rk3288-veyron-jaq.dtb"
+    ;;
+esac
 
-export ARCH=arm64
+export ARCH=${KERNEL_ARCH:-arm64}
 export CROSS_COMPILE="${GCC_ARCH}-"
 export CCACHE_BASEDIR="$PWD"
 KCC="ccache ${CROSS_COMPILE}gcc"
@@ -35,14 +48,15 @@ git config --global user.name "freedesktop.org CI"
 rm -rf .git/rebase-merge .git/rebase-apply
 
 ccache --zero-stats
-make CC="${KCC}" defconfig
-./scripts/kconfig/merge_config.sh -m .config drivers/media/ci/arm64.config
+make CC="${KCC}" ${DEFCONFIG}
+./scripts/kconfig/merge_config.sh -m .config drivers/media/ci/${ARCH}.config
 make CC="${KCC}" olddefconfig
 
-make CC="${KCC}" Image Image.gz
+make CC="${KCC}" ${KERNEL_IMAGE_NAME}
 mkdir -p /kernel/
-cp arch/arm64/boot/Image arch/arm64/boot/Image.gz /kernel/.
-KERNEL_IMAGE_NAME="Image Image.gz"
+for image in ${KERNEL_IMAGE_NAME}; do
+    cp arch/${ARCH}/boot/${image} /kernel/.
+done
 
 make CC="${KCC}" dtbs
 cp ${DEVICE_TREES} /kernel/.
diff --git a/drivers/media/ci/build.yml b/drivers/media/ci/build.yml
index ee1f577c9832..c282149501e6 100644
--- a/drivers/media/ci/build.yml
+++ b/drivers/media/ci/build.yml
@@ -17,11 +17,23 @@
     - .build
     - .use-debian/x86_64_build
 
+.build:arm32:
+  extends:
+    - .build
+    - .use-debian/x86_64_build
+  variables:
+    KERNEL_ARCH: arm
+
 testing:arm64:
   extends: .build:arm64
   variables:
     UPLOAD_TO_MINIO: 1
 
+testing:arm32:
+  extends: .build:arm32
+  variables:
+    UPLOAD_TO_MINIO: 1
+
 # Disable build jobs that we won't use
 alpine-build-testing:
   rules:
diff --git a/drivers/media/ci/container.yml b/drivers/media/ci/container.yml
index 298e32d25993..ff7a19b6a20e 100644
--- a/drivers/media/ci/container.yml
+++ b/drivers/media/ci/container.yml
@@ -3,10 +3,10 @@
     CI_REPOSITORY_URL: ${MEDIA_CI_PROJECT_URL}.git # So ci-templates clones mesa instead of the repo to test
     CI_COMMIT_SHA: ${MEDIA_CI_COMMIT_SHA}
 
-# The kernel is cross-built for arm64 on the x86 runners.
+# The kernels are cross-built on the x86 runners.
 debian/x86_64_build-base:
   variables:
-    EXTRA_LOCAL_PACKAGES: "crossbuild-essential-arm64 bc python3-ply"
+    EXTRA_LOCAL_PACKAGES: "crossbuild-essential-arm64 crossbuild-essential-armhf bc python3-ply"
 
 debian/arm64_build:
   rules:
@@ -51,6 +51,40 @@ debian/arm64_test-video:
     - job: debian/arm64_test-video
       optional: true
 
+# The same for armhf boards. FFmpeg is only the MPEG-2 reference decoder here:
+# the armhf boards have only stateless decoders, which it cannot drive.
+debian/arm32_test-video:
+  extends:
+    - .use-debian/arm32_test-base
+    - .export-container
+  variables:
+    MESA_IMAGE_TAG: ${DEBIAN_TEST_VIDEO_TAG}
+    FDO_DISTRIBUTION_PACKAGES: >-
+      zstd
+      python3
+      v4l-utils
+      gstreamer1.0-tools
+      gstreamer1.0-plugins-base
+      gstreamer1.0-plugins-good
+      gstreamer1.0-plugins-bad
+      ffmpeg
+    FDO_DISTRIBUTION_EXEC: 'bash .gitlab-ci/container/container_post_build.sh'
+
+.use-debian/arm32_test-video:
+  tags:
+    - $FDO_RUNNER_JOB_PRIORITY_TAG_AARCH64
+  extends:
+    - .set-image-base-tag
+  variables:
+    MESA_BASE_TAG: "${DEBIAN_TEST_BASE_TAG}--${PKG_REPO_REV}"
+    MESA_IMAGE_PATH: "debian/arm32_test-video"
+    MESA_IMAGE_TAG: ${DEBIAN_TEST_VIDEO_TAG}
+  needs:
+    - job: sanity
+      optional: true
+    - job: debian/arm32_test-video
+      optional: true
+
 # fluster, the suites we run and their vectors, uploaded to S3 once per
 # FLUSTER_TAG and applied to the DUT rootfs as a LAVA overlay.
 fluster-vectors:
@@ -73,10 +107,6 @@ debian/android_build:
   rules:
     - when: never
 
-debian/arm32_test-base:
-  rules:
-    - when: never
-
 debian/arm32_test-gl:
   rules:
     - when: never
diff --git a/drivers/media/ci/gitlab-ci.yml b/drivers/media/ci/gitlab-ci.yml
index 845600caacfa..9fd84071e08f 100644
--- a/drivers/media/ci/gitlab-ci.yml
+++ b/drivers/media/ci/gitlab-ci.yml
@@ -130,6 +130,8 @@ stages:
   - build-only
   - code-validation
   - iris
+  - hantro
+  - rkvdec
 
 
 # YAML anchors for rule conditions
diff --git a/drivers/media/ci/image-tags.yml b/drivers/media/ci/image-tags.yml
index da7a0ca6c510..9f201f3cc984 100644
--- a/drivers/media/ci/image-tags.yml
+++ b/drivers/media/ci/image-tags.yml
@@ -1,9 +1,9 @@
 variables:
    CONTAINER_TAG: "20261209-gst128-app"
 
-   # Mesa's x86 build image plus the arm64 cross toolchain
-   DEBIAN_BUILD_BASE_TAG: "20261126-xbuild"
-   DEBIAN_BUILD_TAG: "20261126-xbuild"
+   # Mesa's x86 build image plus the arm64 and armhf cross toolchains
+   DEBIAN_BUILD_BASE_TAG: "20261127-xbuild-armhf"
+   DEBIAN_BUILD_TAG: "20261127-xbuild-armhf"
 
    # Mesa's images, at the tags of the pinned Mesa commit
    DEBIAN_TEST_BASE_TAG: "20261109-weston-race"
diff --git a/drivers/media/ci/suites/fluster-rk3288-g1.toml b/drivers/media/ci/suites/fluster-rk3288-g1.toml
new file mode 100644
index 000000000000..f3f4ce1c486b
--- /dev/null
+++ b/drivers/media/ci/suites/fluster-rk3288-g1.toml
@@ -0,0 +1,9 @@
+# Hantro G1 on rk3288: stateless, GStreamer only.
+[[fluster]]
+bin = "/fluster/fluster.py"
+test_suites_dir = "/fluster/test_suites_ci"
+decoders = [
+    "GStreamer-H.264-V4L2SL",
+    "GStreamer-VP8-V4L2SL",
+    "GStreamer-MPEG2_VIDEO-V4L2SL",
+]
diff --git a/drivers/media/ci/suites/fluster-rk3288-vdec.toml b/drivers/media/ci/suites/fluster-rk3288-vdec.toml
new file mode 100644
index 000000000000..680890d42053
--- /dev/null
+++ b/drivers/media/ci/suites/fluster-rk3288-vdec.toml
@@ -0,0 +1,7 @@
+# rkvdec on rk3288: stateless, GStreamer only.
+[[fluster]]
+bin = "/fluster/fluster.py"
+test_suites_dir = "/fluster/test_suites_ci"
+decoders = [
+    "GStreamer-H.265-V4L2SL",
+]
diff --git a/drivers/media/ci/test.yml b/drivers/media/ci/test.yml
index b80cd126eafa..07e879685754 100644
--- a/drivers/media/ci/test.yml
+++ b/drivers/media/ci/test.yml
@@ -40,6 +40,21 @@
     - testing:arm64
     - fluster-vectors
 
+.lava-fluster:arm32:
+  extends:
+    - .use-debian/arm32_test-video
+    - .lava-arm32-test
+  variables:
+    HWCI_TEST_SCRIPT: "/install/fluster_runner.sh"
+    DEBIAN_ARCH: "armhf"
+    FARM: collabora
+  dependencies:
+    - testing:arm32
+  needs:
+    - debian/arm32_test-video
+    - testing:arm32
+    - fluster-vectors
+
 .ffmpeg:
   variables:
     FLUSTER_BACKEND: FFmpeg
@@ -125,3 +140,33 @@ iris:vpu33-p4-sm8650-ffmpeg:
   extends:
     - iris:vpu33-p4-sm8650
     - .ffmpeg
+
+.rk3288:
+  extends:
+    - .lava-fluster:arm32
+  variables:
+    BOOT_METHOD: depthcharge
+    DEVICE_TYPE: rk3288-veyron-jaq
+    DTB: ${DEVICE_TYPE}
+    KERNEL_IMAGE_TYPE: "zimage"
+    RUNNER_TAG: mesa-ci-x86-64-lava-rk3288-veyron-jaq
+    FLUSTER_BACKEND: GStreamer
+    FDO_CI_CONCURRENT: 1
+
+hantro:g1-rk3288:
+  extends:
+    - .rk3288
+  stage: hantro
+  variables:
+    DRIVER_NAME: hantro-vpu
+    GPU_VERSION: g1-rk3288
+    FLUSTER_SUITE: rk3288-g1
+
+rkvdec:vdec-rk3288:
+  extends:
+    - .rk3288
+  stage: rkvdec
+  variables:
+    DRIVER_NAME: rkvdec
+    GPU_VERSION: vdec-rk3288
+    FLUSTER_SUITE: rk3288-vdec
diff --git a/drivers/media/ci/xfails/hantro-vpu-g1-rk3288-fails.txt b/drivers/media/ci/xfails/hantro-vpu-g1-rk3288-fails.txt
new file mode 100644
index 000000000000..426afc497e2a
--- /dev/null
+++ b/drivers/media/ci/xfails/hantro-vpu-g1-rk3288-fails.txt
@@ -0,0 +1,86 @@
+GStreamer-H.264-V4L2SL@CVFC1_Sony_C,Fail
+GStreamer-H.264-V4L2SL@FM1_BT_B,Fail
+GStreamer-H.264-V4L2SL@FM1_FT_E,Fail
+GStreamer-H.264-V4L2SL@FM2_SVA_C,Crash
+GStreamer-H.264-V4L2SL@SP1_BT_A,Fail
+GStreamer-H.264-V4L2SL@sp2_bt_b,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@MEI,Crash
+GStreamer-MPEG2_VIDEO-V4L2SL@MEI.stream16,Crash
+GStreamer-MPEG2_VIDEO-V4L2SL@Tek-5-long_conf4,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@att,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@ccm1,Crash
+GStreamer-MPEG2_VIDEO-V4L2SL@conf2,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@gi_stream,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@hhi_burst_long,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@hhi_burst_short,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@mei_2stream.60f,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@nokia6_dual_60,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@ntr_skipped_v3,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@sony-ct1,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@sony-ct2,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@sony-ct3,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@sony-ct4,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@tcela-10,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@tcela-14,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@tcela-16,Crash
+GStreamer-MPEG2_VIDEO-V4L2SL@tcela-18,Crash
+GStreamer-MPEG2_VIDEO-V4L2SL@tcela-19,Crash
+GStreamer-MPEG2_VIDEO-V4L2SL@tcela-7,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@tcela-8,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@tcela-9,Fail
+GStreamer-MPEG2_VIDEO-V4L2SL@teracom_vlc4,Fail
+
+# Interlaced (field, MBAFF and PAFF) H.264 streams: they decode, but the output
+# does not match, although both GStreamer and Hantro implement field decoding.
+GStreamer-H.264-V4L2SL@CABREF3_Sand_D,Fail
+GStreamer-H.264-V4L2SL@CAFI1_SVA_C,Fail
+GStreamer-H.264-V4L2SL@CAMA1_Sony_C,Fail
+GStreamer-H.264-V4L2SL@CAMA1_TOSHIBA_B,Fail
+GStreamer-H.264-V4L2SL@CAMA3_Sand_E,Fail
+GStreamer-H.264-V4L2SL@CAMACI3_Sony_C,Fail
+GStreamer-H.264-V4L2SL@CAMANL1_TOSHIBA_B,Fail
+GStreamer-H.264-V4L2SL@CAMANL2_TOSHIBA_B,Fail
+GStreamer-H.264-V4L2SL@CAMANL3_Sand_E,Fail
+GStreamer-H.264-V4L2SL@CAMASL3_Sony_B,Fail
+GStreamer-H.264-V4L2SL@CAMP_MOT_MBAFF_L30,Fail
+GStreamer-H.264-V4L2SL@CAMP_MOT_MBAFF_L31,Fail
+GStreamer-H.264-V4L2SL@CANLMA2_Sony_C,Fail
+GStreamer-H.264-V4L2SL@CANLMA3_Sony_C,Fail
+GStreamer-H.264-V4L2SL@CAPA1_TOSHIBA_B,Fail
+GStreamer-H.264-V4L2SL@CAPAMA3_Sand_F,Fail
+GStreamer-H.264-V4L2SL@CVCANLMA2_Sony_C,Fail
+GStreamer-H.264-V4L2SL@CVFI1_SVA_C,Fail
+GStreamer-H.264-V4L2SL@CVFI1_Sony_D,Fail
+GStreamer-H.264-V4L2SL@CVFI2_SVA_C,Fail
+GStreamer-H.264-V4L2SL@CVFI2_Sony_H,Fail
+GStreamer-H.264-V4L2SL@CVMA1_Sony_D,Fail
+GStreamer-H.264-V4L2SL@CVMA1_TOSHIBA_B,Fail
+GStreamer-H.264-V4L2SL@CVMANL1_TOSHIBA_B,Fail
+GStreamer-H.264-V4L2SL@CVMANL2_TOSHIBA_B,Fail
+GStreamer-H.264-V4L2SL@CVMAPAQP3_Sony_E,Fail
+GStreamer-H.264-V4L2SL@CVMAQP2_Sony_G,Fail
+GStreamer-H.264-V4L2SL@CVMAQP3_Sony_D,Fail
+GStreamer-H.264-V4L2SL@CVMP_MOT_FLD_L30_B,Fail
+GStreamer-H.264-V4L2SL@CVMP_MOT_FRM_L31_B,Fail
+GStreamer-H.264-V4L2SL@CVNLFI1_Sony_C,Fail
+GStreamer-H.264-V4L2SL@CVNLFI2_Sony_H,Fail
+GStreamer-H.264-V4L2SL@CVPA1_TOSHIBA_B,Fail
+GStreamer-H.264-V4L2SL@FI1_Sony_E,Fail
+GStreamer-H.264-V4L2SL@MR6_BT_B,Fail
+GStreamer-H.264-V4L2SL@MR7_BT_B,Fail
+GStreamer-H.264-V4L2SL@MR8_BT_B,Fail
+GStreamer-H.264-V4L2SL@MR9_BT_B,Fail
+GStreamer-H.264-V4L2SL@Sharp_MP_Field_1_B,Fail
+GStreamer-H.264-V4L2SL@Sharp_MP_Field_2_B,Fail
+GStreamer-H.264-V4L2SL@Sharp_MP_Field_3_B,Fail
+GStreamer-H.264-V4L2SL@Sharp_MP_PAFF_1r2,Fail
+GStreamer-H.264-V4L2SL@Sharp_MP_PAFF_2r,Fail
+GStreamer-H.264-V4L2SL@cabac_mot_fld0_full,Fail
+GStreamer-H.264-V4L2SL@cabac_mot_mbaff0_full,Fail
+GStreamer-H.264-V4L2SL@cabac_mot_picaff0_full,Fail
+GStreamer-H.264-V4L2SL@cama1_vtc_c,Fail
+GStreamer-H.264-V4L2SL@cama2_vtc_b,Fail
+GStreamer-H.264-V4L2SL@cama3_vtc_b,Fail
+GStreamer-H.264-V4L2SL@cavlc_mot_fld0_full_B,Fail
+GStreamer-H.264-V4L2SL@cavlc_mot_mbaff0_full_B,Fail
+GStreamer-H.264-V4L2SL@cavlc_mot_picaff0_full_B,Fail
diff --git a/drivers/media/ci/xfails/rkvdec-vdec-rk3288-fails.txt b/drivers/media/ci/xfails/rkvdec-vdec-rk3288-fails.txt
new file mode 100644
index 000000000000..4c8506ec09e0
--- /dev/null
+++ b/drivers/media/ci/xfails/rkvdec-vdec-rk3288-fails.txt
@@ -0,0 +1,10 @@
+GStreamer-H.265-V4L2SL@DBLK_D_VIXS_2,Fail
+GStreamer-H.265-V4L2SL@DSLICE_A_HHI_5,Fail
+GStreamer-H.265-V4L2SL@EXT_A_ericsson_4,Fail
+GStreamer-H.265-V4L2SL@PICSIZE_A_Bossen_1,Crash
+GStreamer-H.265-V4L2SL@PICSIZE_B_Bossen_1,Crash
+GStreamer-H.265-V4L2SL@PICSIZE_C_Bossen_1,Crash
+GStreamer-H.265-V4L2SL@PICSIZE_D_Bossen_1,Crash
+GStreamer-H.265-V4L2SL@SAODBLK_A_MainConcept_4,Fail
+GStreamer-H.265-V4L2SL@SAODBLK_B_MainConcept_4,Fail
+GStreamer-H.265-V4L2SL@TSUNEQBD_A_MAIN10_Technicolor_2,Crash

-- 
2.47.3

