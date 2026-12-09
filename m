Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822987;
	b=RbO37o2ijSXygULPlfWtcjalo/alZDZuIoYIG35diWzSZDu3rZ+IUXlxnpySyENPnTbb
	 H9qZaqC6/IGuuiZFprqFuDkeAFKEDrwLcT7Ke2R95y/o3lRdCHPJ6MAk5ilI96GjdTa9i
	 skEOEb3L1uOgmgG5ioakLMlwPAINkvj+azok4BV90EBrGfOBd81L4Sy3BIt30YL+sr/4O
	 nID78Jw4XFt/t7jvWxywQ22epWRO/KRE+7wipnYsLoxq3nq0EUTtXm3AGdk75z+d6KXJX
	 ptQwpCPYu+A38K6Gj/Iet1YzzeKrKrtLEWbC5OKG+I9dITEoyGU1AaYS+/d6Mxx2v8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jMXaXTaRoOOkx9EyVxqBakKzOaIF2SHo9pxdipZj+aQ=;
	b=TlKfirzXISjIMyLEVTa8mUDQIL7OvZ6yvXZHBWQawacdKpZulyv80Cc4YLweJNHemTHK
	 F06gj8htSTFgtgPxbEtUYo1Kmm5EbqkttRKO+JwHLYndJb5LxzVGbrYMg+CLk3J74BNoZ
	 S+cEm10qr/ZTABcxAId+TOCcl8cAQDhr9n73X9C0XpuZ0KE2Z5gZyXrzbzLhnl8xan2PS
	 AnugQsybuwNLRMrXfuqT3SpCK3KXSji8nT0SnY4jExhacB7AwueRbHcYQU4WBi8vsDHLT
	 DnFVOmAuPF1y1DYw5ot9LrRzFMdVNn+1xwIS3rOQ6i5zYQnIzBfd8ZBcpDkVYOwHyUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U4MY5V2d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="FU1o4s4/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EECC60A260A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EECC60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U4MY5V2d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FU1o4s4/
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASKru423116
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 13:29:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jMXaXTaRoOOkx9EyVxqBakKzOaIF2SHo9pxdipZj+aQ=; b=U4MY5V2dfZT8rgcz
	s17BCq+uoFwGQbKtSNL6ZSnNsgo6+Cy+rV1luRHU3NeMecA/6BMcw8LBON99CMx6
	QeQOQWPiVZNMmEOCWR2KkIqYOF3xxZ7E02Bk8zCMvoXL7AHqsDBI/yjdTPrk5PHl
	2sGPSZLZ66gmOiKwXKKg7QHeof6VA0ZFdhdo08/CaXvLhfjoCnEfyzYPkzKDCmPf
	47Jb6nW7B/6MURehfhnnKQN4k7ueP+wiZSSk273xcNl21T8RemCD2smFNN+GHB7S
	xkD2ZAyt1csiR744EYHAZ6JYVoAvZre8NLVVZ4nVV/KPDhkDTfZSh11v+9xjAMYN
	dwTwYg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv3vk2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:29:46 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9212d968d19so17359526d6.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822985; x=1797427785; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jMXaXTaRoOOkx9EyVxqBakKzOaIF2SHo9pxdipZj+aQ=;
        b=FU1o4s4/tge8DIeIcWsOm00xPq3o2mzysL6zQjpdB17C9S6FCaV7jKsKpr3CzUFrkc
         xrmEDOkoBS3s90Ex0yGgL6TqvUYSMAkkGLCTDW93JGCV6w8z0TxOuTZlbc0vbPp5iheP
         L71REaZ1QuWZtRDXgJ4gm2ytbuDylSdS+zJNQ1RczMq1Sx4iBa1ecrCjLcwUH3bBNyBq
         0iYwFo7vUbZkfKu9/08qYgwlX/750sL/CxKRQP0tfVQQbCZBRKQP8Jf8MNlCepEUVYE8
         5aaQEg/w3EsJFymE2ANlMaeGHGZB6HHhafCHdqUbDAeGEzo18uJZ30StZiU30ze4Tp3T
         WRVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822985; x=1797427785;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jMXaXTaRoOOkx9EyVxqBakKzOaIF2SHo9pxdipZj+aQ=;
        b=EqdhMllRIOyurn/hNT87wRNbQpsBXTTO0aPrDLa4odgudCDjEkRIYRYVgvUJ+gCDE+
         FxpI51EXET+6RAz70IBAnNXXHBIS9r/suGjQidj5El3temJCowfzKInDazLVTWulOhAs
         lavM3aKtai+eYbhKdupHjNcU+iNzNRT5uqlqaYlLWVcUZDacJapGS/G67cJM35JQfECh
         WxJyMlATAX/D7gm7KoSQylyH1N3zfxEe4MC2lGon/FhtbQwj1l4ns6B01JKndOUG9cXW
         i5pGAtgV/CoL8NV9y8we5dt2V3gZn8q2zhbWFwqvHEHs4x1G+uPCHZbtBbI9UTOTFJLs
         LCKA==
X-Forwarded-Encrypted: i=1; AL+hErG5X3Y0BJgHJkxksKeqH7HE09l3YHLqSwc7pPTWiQWlLCuarb6op2ghQ1Etmp/l0wP3WuBpN2MvrH9Q1s0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zhYz3xVN4/aR/KM/MvM/Y2mt9UXSph2lIGYxTjEUB0dHXWkPw
	KRNcseN8HJtOoi8Sn62EjELC/92myLyRA3BONN7QN01D+NG8RAIthJbQBPuS6rZX1hOregFyCvJ
	RS1jP2t1z51Y5C5Xoct6VRG2571J1MwQQ2rYjycJMqPaVk+rIEdHE4a7vgAGuDikgPes=
X-Gm-Gg: AZFdTZfC3gnNpX6mT1b+qWZNroyOX5LCZYBFtV3sJCb1pw0wTeJt3SbhKwqGZk2k+Qe
	wsSInR0Bc5B9VBKmgwLnTjUzGwJE39D1akhpia0pbbVgDD+MROtdo8I6b7ADNfIBvnh68GdDRWy
	vHjlKySS80KCvubRK6MuhOtt+G4lKByBOLOMxg7Ejte5XPH4AL/7UYtLeZIUgHZJiDdwWJib9Y+
	Ym2mk7354Y9Xl4AI80Qh0SIRZlj++hIA0wVrzpL81YIEj0ZkdyF6q//B47+msNpqa6LgHuCS4zg
	X82sZzdGUE0nkbj5klH/u0yXgQs/KH7FsMstHTWy609zytkrZYdv63Vrn3wh0iYatTzxn0mJGKb
	FYm6fBkpqtO8PXcpQLvKt0TTzVdVlC5iPgGU5nI8IW7+W9d0J4UO6a3Ezml0Db8Ip4njGyiCYpp
	2QQ840OEIfv+wDN/LY8V1S+RdMl5NdCZB5hUHGcn0iaoVIlj/ESIYwNQa/ZyLowuXtmvKhZXnoR
	IMSAdjHnTqSaQtKhmi+9FeoeTdU
X-Received: by 2002:a05:622a:1f06:b0:55c:6d3d:b688 with SMTP id d75a77b69052e-55e7d6b85f2mr34163401cf.0.1796822984870;
        Wed, 09 Dec 2026 05:29:44 -0800 (PST)
X-Received: by 2002:a05:622a:1f06:b0:55c:6d3d:b688 with SMTP id d75a77b69052e-55e7d6b85f2mr34162711cf.0.1796822984141;
        Wed, 09 Dec 2026 05:29:44 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f23d5b5sm46110225e9.4.2026.12.09.05.29.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:29:43 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:36 +0100
Subject: [PATCH v16 2/2] block: implement NVMEM provider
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
Message-Id: <20261209-block-as-nvmem-v16-2-da95d4f75e18@oss.qualcomm.com>
References: <20261209-block-as-nvmem-v16-0-da95d4f75e18@oss.qualcomm.com>
In-Reply-To: <20261209-block-as-nvmem-v16-0-da95d4f75e18@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Johannes Berg <johannes@sipsolutions.net>,
        Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Simon Horman <horms@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Saravana Kannan <saravanak@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-block@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-bluetooth@vger.kernel.org,
        netdev@vger.kernel.org, daniel@makrotopia.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Christoph Hellwig <hch@lst.de>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: Ut3LSYgL_zw6jM6BSqYwo7bVCgx1oef6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX7nSRRCmstp5q
 is7V89A9h6sQRZ8i7pRjnA8Zmwl/XFRZ9q2jDzTSljrDyqlnroHEldAvYHG7P8XQHS3uEPItXUX
 sLXeaB9opaaiIQ8YBoYXxk7vEdsvFeV2YfX1jeFjkUrjtnr9gtlOWwnOROhHFRjBJPtARgwaoBD
 kcocx/cIjGTntx/Y3Zo/v3hAUzgRcW7eSOiMUmyinOiSZ/++qTyt+cvIdXY1R+1e/Id7deJvNUK
 6+lkTSNAowRD7ZuSdmHBHXQbjDBBKP7egXmb+QezuNIIyhomqWsNc2vT4KeBobu+1c92a0vOyPD
 So7W2kTjoE6T2eOS4ViKOXwmNKY3Bfb1yxqnTYiX2sLUyC2St8RL4SG7ZmxPlvP8zibh33XfBxI
 9N8KrhYQ5b0ZIjILCDL8JbtBifiK/47xYaHaw4CghxgxC8I/0f/ufqp917CZ2azyLsPZ8BNcene
 0QK3RJEtYXsaOnAcqQA==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b1957ca cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=VT4XjZGOAAAA:8 a=tfOvsPX-sqMvlN_Jc7wA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=6CpsfURP9XNmmWg3j1mJ:22
X-Proofpoint-ORIG-GUID: Ut3LSYgL_zw6jM6BSqYwo7bVCgx1oef6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfXz2bzCuYqGGdd
 BHLSPjHbccPm/Gasdj4SvSAKBIU0at2JRt0uESTgWYzaYbGfWC5UzjF/nPol5ex0mJDqKiiyeKo
 gDRXP0du3ZTEiAsLsZWbofap0hSQm60=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050

On embedded devices using an eMMC it is common that one or more partitions
on the eMMC are used to store MAC addresses and Wi-Fi calibration EEPROM
data. Allow referencing the partition in device tree for the kernel and
Wi-Fi drivers accessing it via the NVMEM layer.

NVMEM is registered for a block device whose OF node describes an NVMEM
layout, either via an "nvmem-layout" child or by being a "fixed-layout"
node itself (e.g. an eMMC boot partition associated through its mmc-card
node). It is a read-only side channel onto a block device that stays fully
usable in non-exclusive mode. Consumers looking up a cell before the
provider shows up get -EPROBE_DEFER from the NVMEM core.

Exclusive openers are turned away with -EBUSY, a device described as an
NVMEM provider is not a filesystem, md or dm member. The whole disk
overlaps every partition, so an NVMEM on a partition also refuses
exclusive access to the disk.

Reads go directly to the device with bdev_rw_virt(), rounded out to the
logical block size, as serving them from the page cache would require the
inode and mapping invalidate locks and a stable block size that only an
opener can guarantee. That also rules out kernel_read(), which needs a
struct file and so an open of the block device, taking disk->open_mutex,
and possibly deadlocking with NVMEM registration and removal.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 MAINTAINERS               |   1 +
 block/Kconfig             |  11 +++
 block/Makefile            |   1 +
 block/bdev.c              |  12 ++++
 block/blk-nvmem.c         | 175 ++++++++++++++++++++++++++++++++++++++++++++++
 block/blk.h               |  14 ++++
 block/genhd.c             |  13 +++-
 block/partitions/core.c   |   5 ++
 include/linux/blk_types.h |   4 ++
 9 files changed, 233 insertions(+), 3 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index c00d3612c9acf4665bf89376877f1ca883cb1b2a..0527aff11c92291aca50a4e716eca0438a583b28 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20323,6 +20323,7 @@ S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/srini/nvmem.git
 F:	Documentation/ABI/stable/sysfs-bus-nvmem
 F:	Documentation/devicetree/bindings/nvmem/
+F:	block/blk-nvmem.c
 F:	drivers/nvmem/
 F:	include/dt-bindings/nvmem/
 F:	include/linux/nvmem-consumer.h
diff --git a/block/Kconfig b/block/Kconfig
index 70e4a66d941ff66ecb0ec34f4f7eff7fd1e4be40..4899ad572c71ffdbb62460d57623216254893ddc 100644
--- a/block/Kconfig
+++ b/block/Kconfig
@@ -209,6 +209,17 @@ config BLK_INLINE_ENCRYPTION_FALLBACK
 	  by falling back to the kernel crypto API when inline
 	  encryption hardware is not present.
 
+config BLK_NVMEM
+	bool "Block device NVMEM provider"
+	depends on OF
+	depends on NVMEM
+	help
+	  Allow block devices (or partitions) to act as NVMEM providers,
+	  exposing factory-provisioned data such as MAC addresses or Wi-Fi
+	  calibration blobs to the drivers that consume them. This is
+	  typically used on embedded devices where such data is stored in a
+	  dedicated area of an eMMC, instead of a separate EEPROM or OTP.
+
 source "block/partitions/Kconfig"
 
 config BLK_PM
diff --git a/block/Makefile b/block/Makefile
index e7bd320e3d6971a8abf584f5de42776bb54e8216..826af86edce4e86eceb06c744e740abd0cab139f 100644
--- a/block/Makefile
+++ b/block/Makefile
@@ -39,3 +39,4 @@ obj-$(CONFIG_BLK_INLINE_ENCRYPTION)	+= blk-crypto.o blk-crypto-profile.o \
 					   blk-crypto-sysfs.o
 obj-$(CONFIG_BLK_INLINE_ENCRYPTION_FALLBACK)	+= blk-crypto-fallback.o
 obj-$(CONFIG_BLOCK_HOLDER_DEPRECATED)	+= holder.o
+obj-$(CONFIG_BLK_NVMEM)		+= blk-nvmem.o
diff --git a/block/bdev.c b/block/bdev.c
index e0a3dbb06837f0e82016cd531264e7d55cfddc23..357c5d721868ab4f3acddb9cfc150556c59fe3d3 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -994,6 +994,8 @@ int bdev_open(struct block_device *bdev, blk_mode_t mode, void *holder,
 	if (!try_module_get(disk->fops->owner))
 		goto abort_claiming;
 	ret = -EBUSY;
+	if (holder && bdev_overlaps_nvmem(bdev))
+		goto put_module;
 	if (!bdev_may_open(bdev, mode))
 		goto put_module;
 	if (bdev_is_partition(bdev))
@@ -1002,6 +1004,11 @@ int bdev_open(struct block_device *bdev, blk_mode_t mode, void *holder,
 		ret = blkdev_get_whole(bdev, mode);
 	if (ret)
 		goto put_module;
+	/* the partition table may have been rescanned by the get above */
+	if (holder && bdev_overlaps_nvmem(bdev)) {
+		ret = -EBUSY;
+		goto put_bdev;
+	}
 	bdev_claim_write_access(bdev, mode);
 	if (holder) {
 		bd_finish_claiming(bdev, holder, hops);
@@ -1036,6 +1043,11 @@ int bdev_open(struct block_device *bdev, blk_mode_t mode, void *holder,
 	bdev_file->private_data = holder;
 
 	return 0;
+put_bdev:
+	if (bdev_is_partition(bdev))
+		blkdev_put_part(bdev);
+	else
+		blkdev_put_whole(bdev);
 put_module:
 	module_put(disk->fops->owner);
 abort_claiming:
diff --git a/block/blk-nvmem.c b/block/blk-nvmem.c
new file mode 100644
index 0000000000000000000000000000000000000000..6ee58aa0d06953c9bb3a7a62d076043eb3891849
--- /dev/null
+++ b/block/blk-nvmem.c
@@ -0,0 +1,175 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * block device NVMEM provider
+ *
+ * Copyright (c) 2024 Daniel Golle <daniel@makrotopia.org>
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * Useful on devices using a whole disk or a partition (e.g. an eMMC boot
+ * partition) to store MAC addresses, Bluetooth addresses or Wi-Fi
+ * calibration EEPROM data.
+ *
+ * The NVMEM device is a read-only side channel onto a block device. It never
+ * opens or claims the device, so non-exclusive users keep working. Exclusive
+ * access is refused while the NVMEM device exists (-EBUSY).
+ */
+
+#include <linux/bio.h>
+#include <linux/blkdev.h>
+#include <linux/device.h>
+#include <linux/nvmem-provider.h>
+#include <linux/of.h>
+#include <linux/slab.h>
+
+#include "blk.h"
+
+static int blk_nvmem_reg_read(void *priv, unsigned int from,
+			      void *val, size_t bytes)
+{
+	struct block_device *bdev = priv;
+	unsigned int bsize = bdev_logical_block_size(bdev);
+	size_t bufsize = max_t(size_t, bsize, PAGE_SIZE);
+	loff_t size = bdev_nr_bytes(bdev);
+	loff_t pos = from;
+	void *buf;
+	int ret = 0;
+
+	if (bytes > size || pos > size - bytes)
+		return -EIO;
+
+	buf = kmalloc(bufsize, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	while (bytes) {
+		loff_t start = round_down(pos, bsize);
+		size_t offset = pos - start;
+		size_t len = min(bytes, bufsize - offset);
+
+		ret = bdev_rw_virt(bdev, start >> SECTOR_SHIFT, buf,
+				   round_up(offset + len, bsize), REQ_OP_READ);
+		if (ret)
+			break;
+
+		memcpy(val, buf + offset, len);
+
+		val += len;
+		pos += len;
+		bytes -= len;
+	}
+
+	kfree(buf);
+
+	return ret;
+}
+
+/*
+ * Test whether claiming @bdev exclusively would conflict with an NVMEM device,
+ * the whole disk overlaps every partition, partitions do not overlap each other.
+ */
+bool bdev_overlaps_nvmem(struct block_device *bdev)
+{
+	struct gendisk *disk = bdev->bd_disk;
+	struct block_device *part;
+	unsigned long idx;
+
+	lockdep_assert_held(&disk->open_mutex);
+
+	/* Is the part already exported as NVMEM or part of a NVMEM disk? */
+	if (bdev_is_partition(bdev)) {
+		part = xa_load(&disk->part_tbl, bdev_partno(bdev));
+
+		return (part && part->bd_nvmem) || bdev_whole(bdev)->bd_nvmem;
+	}
+
+	/* Is there an NVMEM anywhere on this disk? */
+	xa_for_each(&disk->part_tbl, idx, part)
+		if (part->bd_nvmem)
+			return true;
+
+	return false;
+}
+
+/* Register @bdev as an NVMEM device if the device tree describes it as one */
+void blk_nvmem_add(struct block_device *bdev)
+{
+	struct device *dev = &bdev->bd_device;
+	struct device_node *np = dev_of_node(dev);
+	unsigned int bsize = bdev_logical_block_size(bdev);
+	loff_t size = bdev_nr_bytes(bdev);
+	struct nvmem_config config = {
+		.id		= NVMEM_DEVID_NONE,
+		.owner		= THIS_MODULE,
+		.word_size	= 1,
+		.stride		= 1,
+		.read_only	= true,
+		.root_only	= true,
+		.ignore_wp	= true,
+		.dev		= dev,
+		.name		= dev_name(dev),
+		.of_node	= np,
+		.priv		= bdev,
+		.reg_read	= blk_nvmem_reg_read,
+	};
+	struct nvmem_device *nvmem;
+	struct device_node *child;
+
+	/* skip devices which do not have a device tree node */
+	if (!np)
+		return;
+
+	/*
+	 * Only register devices which the device tree describes a layout for,
+	 * either in an "nvmem-layout" child node or on the node itself, as
+	 * of_nvmem_layout_get_container() looks it up.
+	 */
+	child = of_get_child_by_name(np, "nvmem-layout");
+	if (child)
+		of_node_put(child);
+	else if (!of_device_is_compatible(np, "fixed-layout"))
+		return;
+
+	/* nvmem_config.size is an int, so reject anything that would overflow */
+	if (size > INT_MAX) {
+		dev_warn(dev, "block device too large to be an NVMEM\n");
+		return;
+	}
+
+	/* Reads are done in whole logical blocks, both ends must be aligned */
+	if (!IS_ALIGNED(bdev->bd_start_sect << SECTOR_SHIFT, bsize) ||
+	    !IS_ALIGNED(size, bsize)) {
+		dev_warn(dev, "not an NVMEM, not aligned to the %u byte logical block size\n",
+			 bsize);
+		return;
+	}
+
+	if (bdev_whole(bdev)->bd_holders) {
+		dev_warn(dev, "not an NVMEM, block device is already claimed\n");
+		return;
+	}
+
+	config.size = size;
+
+	nvmem = nvmem_register(&config);
+	if (IS_ERR(nvmem)) {
+		dev_err(dev, "Failed to register NVMEM device (%pe)\n", nvmem);
+		return;
+	}
+
+	bdev->bd_nvmem = nvmem;
+}
+
+/*
+ * Relies on GD_DEAD being set before, so that the readers nvmem_unregister()
+ * waits for error out instead of waiting for the queue to be unfrozen.
+ */
+void blk_nvmem_del(struct block_device *bdev)
+{
+	lockdep_assert_held(&bdev->bd_disk->open_mutex);
+
+	if (!bdev->bd_nvmem)
+		return;
+
+	nvmem_unregister(bdev->bd_nvmem);
+	bdev->bd_nvmem = NULL;
+}
diff --git a/block/blk.h b/block/blk.h
index 105fff157bfbd453ae4cfa993e8971ceb36d916e..afeb81f32e5c7d24ff9dbe1690f3ca3be5bfb196 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -839,4 +839,18 @@ static inline void blk_debugfs_unlock(struct request_queue *q,
 	memalloc_noio_restore(memflags);
 }
 
+#ifdef CONFIG_BLK_NVMEM
+void blk_nvmem_add(struct block_device *bdev);
+void blk_nvmem_del(struct block_device *bdev);
+bool bdev_overlaps_nvmem(struct block_device *bdev);
+#else
+static inline void blk_nvmem_add(struct block_device *bdev) {}
+static inline void blk_nvmem_del(struct block_device *bdev) {}
+
+static inline bool bdev_overlaps_nvmem(struct block_device *bdev)
+{
+	return false;
+}
+#endif
+
 #endif /* BLK_INTERNAL_H */
diff --git a/block/genhd.c b/block/genhd.c
index 69204d44adae11eb8bccf5db8d5d5eaa0fa186a8..31418c104c5f17774dfb986f877796dc79530b30 100644
--- a/block/genhd.c
+++ b/block/genhd.c
@@ -20,6 +20,7 @@
 #include <linux/kmod.h>
 #include <linux/major.h>
 #include <linux/mutex.h>
+#include <linux/of.h>
 #include <linux/idr.h>
 #include <linux/log2.h>
 #include <linux/pm_runtime.h>
@@ -407,6 +408,7 @@ static void add_disk_final(struct gendisk *disk)
 	struct device *ddev = disk_to_dev(disk);
 
 	if (!(disk->flags & GENHD_FL_HIDDEN)) {
+		blk_nvmem_add(disk->part0);
 		bdev_add(disk->part0, ddev->devt);
 		if (get_capacity(disk))
 			disk_scan_partitions(disk, BLK_OPEN_READ);
@@ -492,8 +494,12 @@ static int __add_disk(struct device *parent, struct gendisk *disk,
 	ddev->parent = parent;
 	ddev->groups = groups;
 	dev_set_name(ddev, "%s", disk->disk_name);
+	/*
+	 * No driver ever binds to the disk to act as a supplier, so
+	 * attach the of_node only, but do not become the fwnode owner.
+	 */
 	if (fwnode)
-		device_set_node(ddev, fwnode);
+		ddev->of_node = to_of_node(fwnode);
 	if (!(disk->flags & GENHD_FL_HIDDEN))
 		ddev->devt = MKDEV(disk->major, disk->first_minor);
 	ret = device_add(ddev);
@@ -580,10 +586,10 @@ static int __add_disk(struct device *parent, struct gendisk *disk,
  * @parent: parent device for the disk
  * @disk: per-device partitioning information
  * @groups: Additional per-device sysfs groups
- * @fwnode: attached disk fwnode
+ * @fwnode: firmware node describing the disk
  *
  * This function registers the partitioning information in @disk
- * with the kernel. Also attach a fwnode to the disk device.
+ * with the kernel. Also attach the device tree node to the disk device.
  */
 int __must_check add_disk_fwnode(struct device *parent, struct gendisk *disk,
 				 const struct attribute_group **groups,
@@ -732,6 +738,7 @@ static void __del_gendisk(struct gendisk *disk)
 		blk_freeze_acquire_lock(q);
 	xa_for_each_start(&disk->part_tbl, idx, part, 1)
 		drop_partition(part);
+	blk_nvmem_del(disk->part0);
 	mutex_unlock(&disk->open_mutex);
 
 	if (!(disk->flags & GENHD_FL_HIDDEN)) {
diff --git a/block/partitions/core.c b/block/partitions/core.c
index d609c424331b7857ca222fb06e68fc1a71bf47cf..bfe77002ae825a5ad9c66c729e65d3fc02bd065d 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -290,6 +290,8 @@ void drop_partition(struct block_device *part)
 	xa_erase(&part->bd_disk->part_tbl, bdev_partno(part));
 	kobject_put(part->bd_holder_dir);
 
+	blk_nvmem_del(part);
+
 	device_del(&part->bd_device);
 	put_device(&part->bd_device);
 }
@@ -408,6 +410,9 @@ static struct block_device *add_partition(struct gendisk *disk, int partno,
 	/* suppress uevent if the disk suppresses it */
 	if (!dev_get_uevent_suppress(ddev))
 		kobject_uevent(&pdev->kobj, KOBJ_ADD);
+
+	blk_nvmem_add(bdev);
+
 	return bdev;
 
 out_del:
diff --git a/include/linux/blk_types.h b/include/linux/blk_types.h
index 644b9528f2749f82df4d014adc0149dc42c986a8..6c442546623e31aae3d4e5c7e64b0b1836ef254b 100644
--- a/include/linux/blk_types.h
+++ b/include/linux/blk_types.h
@@ -15,6 +15,7 @@
 struct bio_set;
 struct bio;
 struct bio_integrity_payload;
+struct nvmem_device;
 struct page;
 struct io_context;
 struct cgroup_subsys_state;
@@ -74,6 +75,9 @@ struct block_device {
 	int			bd_writers;
 #ifdef CONFIG_SECURITY
 	void			*bd_security;
+#endif
+#ifdef CONFIG_BLK_NVMEM
+	struct nvmem_device	*bd_nvmem;
 #endif
 	/*
 	 * keep this out-of-line as it's both big and not needed in the fast

-- 
2.34.1

