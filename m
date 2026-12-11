Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003469;
	b=2jKKzd4aUgmTEcYmkwLJq1qfNLFIDYCRtxjMrnqUUT8C3ClYNJPGPJX/OREfGvraUEc8
	 2tJkvrcbMl9mA86rKzTzDld7EhbBwefqpx8Hjc+ACbXVxwYkQ1YqCBoKU/mfeysPSihN0
	 TbivJTnZEbfH4PRDXSa5+gKgZ8cQJSIP6Ke1CcWErVB0v5xFxbvSxlciFcFy6B5tX4QcD
	 r2eZ1EZPmCEMbYdpRLm5P8FsboT/aHN25FG+j9s88ifw/BiYCSiiMnMt2r0GlDLwgAtqM
	 xuM35JcCBJjzNiSa9EuJS/zEH+vMdQj2J7WXdbX247bCvwBEJwFOS8M2OAWoZeYoFLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003469;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=J0YX85mcgmHImi69pbmwKpHj4x5QE76TKI3XCEmOAQk=;
	b=SV860G1ixhHfvy6iW7LPqDfv3sj0h7IyGGdYOHaE7KwBVTcePDriGBd8eEFdqW4s9I9a
	 OC4Rx3A4xUiBPqO5atpDV7SOBpyFsdmkcxrGF9d/YwEs8GY1Gu9wpi4D10o1noTBEHB9G
	 P/VYI9EPObTnT280bcyLg1xjwuW5Dbg3WPtms2MMjin42v0gpQOqdDsItNkrCRRSFzEhv
	 zDlD6d3aK8ZMMLZ/G1JhGtHtgDfIuEWaHpXbmyjUZ2VjBa8Uf2i5k+z0KT4WsFldQ741v
	 liRWKxUGlOVwRu1eaSS+JH7S3JZWmFKtQl+/MHI4K1E9Vrpo5gFgqgx6knejsViTkkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=it08dmJe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoQBRJh5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D783D60A260D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D783D60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=it08dmJe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoQBRJh5
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvTvF3775317
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:37:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J0YX85mcgmHImi69pbmwKpHj4x5QE76TKI3XCEmOAQk=; b=it08dmJeRbiLDOcc
	bTQGQeG1w1gHUle1SgDjbBnEmfFRNE8R97GtobWNZOOVdufGuk+qeDLbnxXCOrty
	ZrIn5gYKiGcY2C5qYwVoKqiiHhlvxA5FmVlziLomV8nCKxqswRjGf6oUlfldTZzZ
	JGNOozQSMo1nktf1nDx/mJQ5jafkpKk8AgYiaFhdghL+fU/BRvafgol9J989Wlr6
	Vcwv3Cp4QHOOKPEfs5cNWHplRIB605JDb7rz18eCNeNFUhyusfwSXWGz1T1x5bMa
	x/gFbLahwh5b08AlHGJoG3JbCTQ7ygIRWjMGzcrVub4W1HJ70hl5UjPx4hTTfAYG
	HVKj+Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw3m3r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:37:46 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5383d650f2dso26701611cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003466; x=1797608266; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J0YX85mcgmHImi69pbmwKpHj4x5QE76TKI3XCEmOAQk=;
        b=CoQBRJh5sjMlZs6L4fYoxodzBmSdCvSiuglZcDuwGV5Vfxe2Bc3oyK9Qh7j4CeVzdA
         2S4wx1XKVtLRhkDT9W1+9aUnPv1++rpWMOSpyoB3brG819iySFYw64Nm9dY+ykMz+GVL
         c+dX8vbaiCG6NqYKxAB2f1ilEjxsyq9XdV6fCC8qacQ5S6uWD5aighdMpohxqMjdR+Gb
         rBE1uw4TMgy+QmUOtcMBk7Ih04rkYVJQPGxpNIjFbL+Cb++GrE/IarHzx5UF3ZWfimRQ
         TZE+Cljd4qHbb3u4LYu/opmH4IUiYLW+k4XPUz/WShCMBS0l7g04BL15XEO3XYQTmmW6
         4o4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003466; x=1797608266;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J0YX85mcgmHImi69pbmwKpHj4x5QE76TKI3XCEmOAQk=;
        b=VKfDC/r2a4L01yhHGaqSMnoHIOKQEXUGOsQzbvDxav1YueLqBe9ChbVZBiVHT72ecj
         LsZD/zZk0WLeKoHHoycc40JW4TCYPQ0Tr6Fy3C0M13uopmJJ6uX/O4Gu+Y2nZj77ituD
         qbWK9l4o+yejye6hJ1wki6zftR5NF8WhwGLlgpXQTeYGhJf4VH8QPfwpzdBmni6A2s5N
         wfhlcMnCOF5w2xUDCo0wEeqrp3Z8HKBwXW7fWOwCvmxz7n2p/lR8GoP4KHhdopEdvWWU
         AFIhs2uZwm7YzH1dO1tA2oWUbaceCE/iSRcV4SASbN9aw0cemFCdg4AvuapY+Sav1E7S
         4k+g==
X-Forwarded-Encrypted: i=1; AL+hErFWGoDoJvzKgOkknVFWrV4MGyJYttj89Vcpm7nRefiAL1CVkNfS7lmZT5gkQWWfTBw/g3xqZibiclpLMwg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/32ZWNyqFVqmVuQxg6bNsM9KJjeDkxmREVx30dU3/FsL+L70au
	6QGCWV4SJr4V2/G+SuYI/BFf81FxW29+nMgv0Ff4qvaoYW5MMzuhX1oZaaKalDvr0WNPKY2mjT/
	Yd359Gg6yLyCBxb+EH8OpPY/wlGqaybQrmQN5tSA02hqxua/H7y4R9umH4p0VWmSAVCk=
X-Gm-Gg: AZFdTZeY63o/FkfaVgEArP4Yjgx8DU/RL5YhLBS9LejoSwcWYYZPFFZE9Gf+PMJBhgI
	XlJLwNi7k1uUw93zDYULk5XEOHhF47UuSeCZ/dINq/D6ePf83gIq+0vSG4f8VvAm7byBRRWq0XK
	o8F/UORHwNiAbkyc2cUsIIYIDMNUxmKun7XUzeCXbzFpF784Cw19AvI8mjlqKoAm3c5CEdwTnl6
	318yfUvI/V8BW4DcxbLu3sAkB5E5XgGF5lp27Xx92aSzmch1Ly/jG9XWpStIi7nVK93xxwWuR+G
	BqzUqCti9cDOwDNh/ugcyMVWnOFL80Yrnn+9vQg4PsEv0WfkOf6vbqV9NnvdcEfyRApSNyBWRoK
	/pgb18toLTd/RuX8lFykhLWF0rBOWA8kX4xZAeR8eY8wwfMLEb4MApeBzg1gRA0poetR4/FufvR
	BdB4iu1YbzAr9fMG2gKzQkg0GaqM/DyuMisqu18s/YwVab8/b8k7YhptH5hr60RqD0M6hVcoZa7
	P7olBzDEtCbX8d1p1y9WdrCEN7CT95JqvLoJi8=
X-Received: by 2002:a05:622a:60a:b0:535:a5fb:645b with SMTP id d75a77b69052e-55e9922351dmr50021201cf.70.1797003465988;
        Fri, 11 Dec 2026 07:37:45 -0800 (PST)
X-Received: by 2002:a05:622a:60a:b0:535:a5fb:645b with SMTP id d75a77b69052e-55e9922351dmr50020491cf.70.1797003465312;
        Fri, 11 Dec 2026 07:37:45 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d06564c1sm95410366b.3.2026.12.11.07.37.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:37:44 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:37:38 +0100
Subject: [PATCH v17 2/2] block: implement NVMEM provider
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
Message-Id: <20261211-block-as-nvmem-v17-2-ffddcc5eeb74@oss.qualcomm.com>
References: <20261211-block-as-nvmem-v17-0-ffddcc5eeb74@oss.qualcomm.com>
In-Reply-To: <20261211-block-as-nvmem-v17-0-ffddcc5eeb74@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX+qllNzqp9NBB
 jsQZ7j6vmdv75s26xvv9L0bFyxvEHDLbAUZeOi31WFp3Wo4dvYQVhF5rYdAErrmxzF25rw8jp28
 PI23CYAJ5l67S+ybJ3wg75jvLYJOGZBQxn/KYftoOi0b7++dgUiQMYON1tZCHizEyowYup0uh2s
 ABcOSAegI4ihWDrqq5LPogSC9NY8/W8URFPt+tkoZ/bqVok7gInM7SxZutEXA8ovhPldQMgMXbG
 rfA8/9q4wFquCLU0QG+ZZKsd6Vv9yv8RWZMvSDjnygLoT6hOuPyk8+2pCpwYV6ygMwlxOtmeZo6
 uCG2E+ZuOg3YqGtOHomxov27LorjYqLrFGtlB3r9kVk5qYkYaL3WE/sQNEXNXErJnN+xptAu6WX
 r8hQ6ZWJk7sq2Qs6n1bydO/9osWwuz/zN5QsA+uatlYkyMuLXCQ+fnWhc2Nk7rvR1cKU4YByE6j
 vVxLjU7Ddd4BAGM7qYw==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c18ca cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=VT4XjZGOAAAA:8 a=tfOvsPX-sqMvlN_Jc7wA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=6CpsfURP9XNmmWg3j1mJ:22
X-Proofpoint-ORIG-GUID: xUJpu02-LK7CDScJMCreX-Zp4sWTguku
X-Proofpoint-GUID: xUJpu02-LK7CDScJMCreX-Zp4sWTguku
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfXxED8wBuBn2D1
 4lm7I1y+n6RQ/TQsnvUBEDpzhDenYg+lPWqNrCMP5ToHaTVArFXArU3FxaWBvfNIVpPt9ELXdps
 G5Gh9+wfCNuQkzdySF/cbWY4EyaipzA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110062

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
exclusive access to the disk. Resizing such a partition is refused as
well, as the size of the NVMEM device is fixed when it is registered.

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
 block/blk.h               |  24 +++++++
 block/genhd.c             |  13 +++-
 block/partitions/core.c   |   7 ++
 include/linux/blk_types.h |   4 ++
 9 files changed, 245 insertions(+), 3 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 8eaabe2747c5d95bd1b4d913106f6f720b61e69b..a8049acb2f8806420f53de8137c7ae76da546b62 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20482,6 +20482,7 @@ S:	Maintained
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
index 80a5c0ac4c5abeacf002cc372d3b1d89d1269994..945fd28883258c287a67d66ee3eaa616332500b3 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -981,6 +981,8 @@ int bdev_open(struct block_device *bdev, blk_mode_t mode, void *holder,
 	if (!try_module_get(disk->fops->owner))
 		goto abort_claiming;
 	ret = -EBUSY;
+	if (holder && bdev_overlaps_nvmem(bdev))
+		goto put_module;
 	if (!bdev_may_open(bdev, mode))
 		goto put_module;
 	if (bdev_is_partition(bdev))
@@ -989,6 +991,11 @@ int bdev_open(struct block_device *bdev, blk_mode_t mode, void *holder,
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
@@ -1023,6 +1030,11 @@ int bdev_open(struct block_device *bdev, blk_mode_t mode, void *holder,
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
index a6bc24c83135ce8cddede2772f6d9eaca52fbd61..5da4cd076f8d5ea4fe9b1f903fa6c84657699c7a 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -852,4 +852,28 @@ static inline void blk_debugfs_unlock(struct request_queue *q,
 	memalloc_noio_restore(memflags);
 }
 
+#ifdef CONFIG_BLK_NVMEM
+void blk_nvmem_add(struct block_device *bdev);
+void blk_nvmem_del(struct block_device *bdev);
+bool bdev_overlaps_nvmem(struct block_device *bdev);
+
+static inline bool bdev_is_nvmem(struct block_device *bdev)
+{
+	return bdev->bd_nvmem;
+}
+#else
+static inline void blk_nvmem_add(struct block_device *bdev) {}
+static inline void blk_nvmem_del(struct block_device *bdev) {}
+
+static inline bool bdev_overlaps_nvmem(struct block_device *bdev)
+{
+	return false;
+}
+
+static inline bool bdev_is_nvmem(struct block_device *bdev)
+{
+	return false;
+}
+#endif
+
 #endif /* BLK_INTERNAL_H */
diff --git a/block/genhd.c b/block/genhd.c
index 251a5b07baff9c9af8868fd0a0fb25eb58bca5fd..92f173e4e8813c32a61e2ba2a1c91abf3cb2f9e8 100644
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
@@ -496,8 +498,12 @@ static int __add_disk(struct device *parent, struct gendisk *disk,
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
@@ -584,10 +590,10 @@ static int __add_disk(struct device *parent, struct gendisk *disk,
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
@@ -736,6 +742,7 @@ static void __del_gendisk(struct gendisk *disk)
 		blk_freeze_acquire_lock(q);
 	xa_for_each_start(&disk->part_tbl, idx, part, 1)
 		drop_partition(part);
+	blk_nvmem_del(disk->part0);
 	mutex_unlock(&disk->open_mutex);
 
 	if (!(disk->flags & GENHD_FL_HIDDEN)) {
diff --git a/block/partitions/core.c b/block/partitions/core.c
index d609c424331b7857ca222fb06e68fc1a71bf47cf..167bddb59d62955e42baa816e3fe001aa1b0f2e4 100644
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
@@ -520,6 +525,8 @@ int bdev_resize_partition(struct gendisk *disk, int partno, sector_t start,
 		goto out_unlock;
 
 	ret = -EBUSY;
+	if (bdev_is_nvmem(part))
+		goto out_unlock;
 	if (partition_overlaps(disk, start, length, partno))
 		goto out_unlock;
 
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

