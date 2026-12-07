Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635490;
	b=l/Duw0rMnGd4V/90LuyPi8X8V9kZ9ef2OPfMMEmE4TcxXPLvSu+qsy0zJlaJMpyTaTrT
	 aJ99F+6r8mPd33xlVX5bkoImM/Pb7QwIAEQAxaMplPXuwLO76UKjT4xao74JMXCCaSq3H
	 JjJOwBu659LadBI1XwEEwpwhRiOJ7nkEo5zov54Z9Ep3qLcLDvmYwxA+lAIlHnd3ujUTo
	 PvvA84lKaZfXChguRkD2Lv66YpialjO65cJA/gwG2k4qeGJvVcohcDiYqaAl5w95LPGif
	 3XTNUr57pISu9fpEfrXw5Gix34Of44WvOde0mP7JuMxdGpR74hMI9j+73FKOKbua62A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
	b=m3uLvimrmQ4exGOHo8WlT+r+cafE2tMaG94mRzcpayvojITzrO4hEgVZPFoztFuTpHmE
	 DHHChoG3b5rYOmavyKD/LU3Gxl0DqOlIoPZNwcND4Vqgb3nYu7677etWl3Q0kbEZB/WLX
	 0wE0aUSnemkF40w/wzSMVDz7K+g0NC5gRVFyibSlApBkrEWljQUzA91490vpup4Erpsc9
	 6QPfhFhP2EDRljmzwvNIL9da8uLZlWnr/ojQG2dlqCApF276TXH0uzPYgeQ1wVLkTmzKE
	 Uj3fIQasEWxPgZQu1scAMIVT7gjtX8IaL0gO3aE7ywHr1zgUeosMatFbNfEABy/Z8Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORPzmsW+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/0bSY88";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA3D3606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA3D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORPzmsW+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/0bSY88
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kB1Q3656079
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 09:24:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=; b=ORPzmsW+budKeNmN
	OsnawHo27GXZqN6s69C0+mbmxgxjoaLNh7+8OtN/kHgamoLOYVrbPA+DCitHvkyJ
	bBC0vODP31tI7+iuzRJMxmvy1BGuXWrpPlLG0AUwAVcHN+fm3Y+SwLzGwkxr1bSW
	nuoryOiGO32p/4CjSp43eIX2X7ommX+MrMZHmhhwQwgI+Y+5FYCnrFIc21fhDFKf
	KeibVftDd3e1tSea+XC834ooQzzt0SKKH5Y46wJ3hAReGrPTGTkrbzGlDi13U12E
	TMlcliSzP6Qkz8FRzyZors7xhBI8UiPHbVtXy5Wu3RID90f2XP+t0zlJequM5VRC
	EXV2dA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwxv8f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:24:48 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc37ee6562so630156137.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635488; x=1797240288; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
        b=V/0bSY88TNZ1/RF6fLGB6s99bHidCE4kyHbWtpW5Ubxj/5XyUlpU85FgJ6vqIdYn0z
         vP7QGGPKWv5FOw8ri4cJ7gTu1gup4btKBjXNWfIPBI3RhRmIs9v0wmHSn91BHPqffT7X
         Zlzwud++8OORQxgRvQ2On68D/SHTjPNNjChIZVqhL/28mESx9cRuJ5hlimZMcS4a8S7v
         1s3q8AhBLfMRMRsLCaeetiS9GBqhkZudhfjG/ptZWG39Cyhk2g7YR+hi5/SfwRfdFXHZ
         p8PLyVzS87B4wpf1q3DsWScRCBTMcTPPtLLgtvWqQHooNHeeAVWkdxQE6pDE2wFBz81E
         nKww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635488; x=1797240288;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
        b=eboSMu9w3leuoNNPFGYEndcSWz3fq6nhQ1vKzRRhl5xaUQCwxypl0KT8SV3EhQOcfG
         EUyKxjftceBHmdZ80EtSw+6GQ1qP579LjlndBi1Jt8o8aKN91yIPssBRKv5cVO+lHTxg
         qpYlQ4nqqUwlI8zUB1pdrU0tlCn+OKNYdsKKUsmG40N6OVZ7f9nlQ/X5Mz8GU/5ImWS6
         GlW4KoWbssUGvlYkuCVH/MGwRSsb7819XVtnm09YGGthe1ufSF+zAJ7jWMNGEBmUsneZ
         n4o1T/xJ314oIQ+aImJow2lMkzyYGR8mq5ykNZ+EzHJ9FO3tjzJNTeIdi1OBZfqrPYaD
         VsGA==
X-Forwarded-Encrypted: i=1; AL+hErEGwhltPNl1enweLLyfyuAk883ZgS/J4IxYrNHB1SdwpJADgGrrbnKkTFPPzHFIwXypYvIhqfFmRo5R3z8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZnSRGGrpovfN8F7zcSA6FEHkBDTIvxkj+CcgZoJ7HFDCgymuN
	JTUUCH9aEl8Ye2vBVW9jT8TL8I8AyG4crpw7BoS6jHYaN5JA2YZvYvi52KmxajRawXqbNM4YmW1
	tyL4bo+tiEYDVbled1XMxX75M/RhMOBYAi47QPDYXWhaFzJU8Qo6A5qF9jYzRswtv2rs=
X-Gm-Gg: AZFdTZfBg+kVDRg2cdFmceixYuSiaBeUoarQv6l8BVT5b6Q1tiAz1w4a0n+LHEnJjr8
	tNxPVw7VmGZdMrL4ld/P858JmyRCuHIwM3K0C4auXCavdcMLTyXzM6aD2MA3ssfuRbBZwaCD7VI
	lYFcSzcsjdoWRgF+Q7tt9p+koLLNIrCK42vcyyq3dAmPzlr9ITk3ADV7XHDTYAhauEwSBbsj2Ui
	JPqe4oB+pk0hFTOf9ac3srLCQSFWBq/ng+9Pq7AQ8vjxwlPFEa4qluqPhVjE9W0A5iKeJItWAcZ
	QsHUhH7QpRfJPdejKozJCEgPnHNccl9Y3yLw0BQ9wqHzL/O412WH/6jPwdLs5KHNK07FUNRH/XO
	tsTJz+CIC21DvY/FIPbNZ5v9murYTC8ykbxUeYCm/Bo5mhFxzHgaPRKaEvXqD1h5JYcV8PJF/qe
	PReYccLLjJvwEEMaq55V/jRKwOrgVlGLopAR2HeFVc6ZT6HjhZf1RnF4xvDZ9l2WLlix0BlmT95
	0Sf4YowNrxs+VbVULRS1TBrEjnx
X-Received: by 2002:a05:6102:6054:b0:7ce:a69d:b020 with SMTP id ada2fe7eead31-7daec56d605mr6995639137.5.1796635488069;
        Mon, 07 Dec 2026 01:24:48 -0800 (PST)
X-Received: by 2002:a05:6102:6054:b0:7ce:a69d:b020 with SMTP id ada2fe7eead31-7daec56d605mr6995610137.5.1796635487552;
        Mon, 07 Dec 2026 01:24:47 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm23233691f8f.52.2026.12.07.01.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:24:46 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:24:40 +0100
Subject: [PATCH v15 1/2] block: partitions: of: Attach partition fwnode to
 the block device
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
Message-Id: <20261207-block-as-nvmem-v15-1-3beab20f0f95@oss.qualcomm.com>
References: <20261207-block-as-nvmem-v15-0-3beab20f0f95@oss.qualcomm.com>
In-Reply-To: <20261207-block-as-nvmem-v15-0-3beab20f0f95@oss.qualcomm.com>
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
X-Proofpoint-GUID: UmFHYIxv5VoMUUKBHMnJpF4wZk-HiCOi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX3LvxWW0J1VMi
 8bBWOur6/KnXZVP5WhmYcCQdyd5v44Pw/mmHJv5ihcXYBOw5iOkHTOJ7f3P+BIPWrtuX9O8E1DS
 IB6GmJk/AJZItWT7Bg1+G7FKyCihR9Y=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b167b60 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=_IYX2gaGVZBpxN60pRUA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX3UyZXqp44buz
 R1Sh6R4gElapaVemBKKnYqh0hLgkKTvWvfNOLGuLedu6J3WCE9NMBnDoXzBrz1iV67nARPfeBlc
 Qt1ZSO/nsXAgBJb+YqPpkTZ5glgZ9Ux9dD/VDIYi3Jmfd8R/7/BMXflWNJRhCdUMx2PKZPDrxmM
 abhInAgL+YJC5jfi/hhMcUeR0hT/ptOVLfRWGVpuPE8s7TsQgJJhmH8luhmaXgx8QtTdIeRfpzE
 80E9qiRKGDMVNJ15SHHu5vGaKeUbnkIyHSgRU+ddT4Glmmle9/czLSgYj7gLrflq/ZRnxA2nGmT
 icbl+D9IXqRgYwdl4IWPgESPlVXsbhC507khQHiLkWxbRjDkdCL+KiOw/k42B2Gzp/RoT+wTdBs
 S81Do9NW5lSErmUYWZvBrIyK//SaB+NUAoWD3HJ5deq5CpFxIFAgvxuFj9PT7CQtqd3d1Ps4mxO
 pCdY5Qa1NmfYzRzEdAw==
X-Proofpoint-ORIG-GUID: UmFHYIxv5VoMUUKBHMnJpF4wZk-HiCOi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027

The OF partition parser reads offset, size and label from each
"fixed-partitions" child node but does not associate that node with the
resulting partition block device. As a result a partition has no
of_node, unlike the whole-disk device which gets its firmware node via
add_disk_fwnode().

Carry the partition's device tree node through the parser and attach it
to the partition's block device with device_set_node(), mirroring the
whole-disk case. This lets consumers describe per-partition properties
in the device tree (for example an NVMEM layout on a partition node) and
look them up through the partition device.

No functional change for existing users, partitions without a matching
device tree node simply get a NULL fwnode.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 block/partitions/check.h |  1 +
 block/partitions/core.c  | 20 +++++++++++++++++---
 block/partitions/of.c    |  3 +++
 3 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/block/partitions/check.h b/block/partitions/check.h
index b0997467b61a54a8a621b9c155c8329289649460..326081499d9a6be730dbd659c110449cfa06921f 100644
--- a/block/partitions/check.h
+++ b/block/partitions/check.h
@@ -17,6 +17,7 @@ struct parsed_partitions {
 		int flags;
 		bool has_info;
 		struct partition_meta_info info;
+		struct fwnode_handle *fwnode;
 	} *parts;
 	int next;
 	int limit;
diff --git a/block/partitions/core.c b/block/partitions/core.c
index b5c59b79ca7cbb28d4d93478ee1c80908f76ee9f..eee954df1ac6ef7dd4f02ad5c9d49aed778bf015 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -11,6 +11,7 @@
 #include <linux/sysfs.h>
 #include <linux/ctype.h>
 #include <linux/vmalloc.h>
+#include <linux/property.h>
 #include <linux/raid/detect.h>
 #include "check.h"
 
@@ -110,8 +111,17 @@ static struct parsed_partitions *allocate_partitions(struct gendisk *hd)
 	return state;
 }
 
+static void drop_partitions_fwnodes(struct parsed_partitions *state)
+{
+	for (int i = 0; i < state->limit; i++) {
+		fwnode_handle_put(state->parts[i].fwnode);
+		state->parts[i].fwnode = NULL;
+	}
+}
+
 static void free_partitions(struct parsed_partitions *state)
 {
+	drop_partitions_fwnodes(state);
 	vfree(state->parts);
 	kfree(state);
 }
@@ -139,6 +149,7 @@ static struct parsed_partitions *check_partition(struct gendisk *hd)
 
 	i = res = err = 0;
 	while (!res && check_part[i]) {
+		drop_partitions_fwnodes(state);
 		memset(state->parts, 0, state->limit * sizeof(state->parts[0]));
 		res = check_part[i++](state);
 		if (res < 0) {
@@ -247,6 +258,7 @@ static const struct attribute_group *part_attr_groups[] = {
 
 static void part_release(struct device *dev)
 {
+	fwnode_handle_put(dev_fwnode(dev));
 	put_disk(dev_to_bdev(dev)->bd_disk);
 	bdev_drop(dev_to_bdev(dev));
 }
@@ -294,7 +306,8 @@ static const DEVICE_ATTR(whole_disk, 0444, whole_disk_show, NULL);
  */
 static struct block_device *add_partition(struct gendisk *disk, int partno,
 				sector_t start, sector_t len, int flags,
-				struct partition_meta_info *info)
+				struct partition_meta_info *info,
+				struct fwnode_handle *fwnode)
 {
 	dev_t devt = MKDEV(0, 0);
 	struct device *ddev = disk_to_dev(disk);
@@ -343,6 +356,7 @@ static struct block_device *add_partition(struct gendisk *disk, int partno,
 	pdev->class = &block_class;
 	pdev->type = &part_type;
 	pdev->parent = ddev;
+	device_set_node(pdev, fwnode_handle_get(fwnode));
 
 	/* in consecutive minor range? */
 	if (bdev_partno(bdev) < disk->minors) {
@@ -449,7 +463,7 @@ int bdev_add_partition(struct gendisk *disk, int partno, sector_t start,
 	}
 
 	part = add_partition(disk, partno, start, length,
-			ADDPART_FLAG_NONE, NULL);
+			ADDPART_FLAG_NONE, NULL, NULL);
 	ret = PTR_ERR_OR_ZERO(part);
 out:
 	mutex_unlock(&disk->open_mutex);
@@ -564,7 +578,7 @@ static bool blk_add_partition(struct gendisk *disk,
 	}
 
 	part = add_partition(disk, p, from, size, state->parts[p].flags,
-			     &state->parts[p].info);
+			     &state->parts[p].info, state->parts[p].fwnode);
 	if (IS_ERR(part)) {
 		if (PTR_ERR(part) != -ENXIO) {
 			printk(KERN_ERR " %s: p%d could not be added: %pe\n",
diff --git a/block/partitions/of.c b/block/partitions/of.c
index 53664ea06b6540e3d1155141adaafac7286f2d21..4fc7c80c407de42b2b31be2c82e0e6bc2a30c9e3 100644
--- a/block/partitions/of.c
+++ b/block/partitions/of.c
@@ -3,6 +3,7 @@
 #include <linux/blkdev.h>
 #include <linux/major.h>
 #include <linux/of.h>
+#include <linux/property.h>
 #include <linux/string.h>
 #include "check.h"
 
@@ -62,6 +63,8 @@ static void add_of_partition(struct parsed_partitions *state, int slot,
 		partname = of_get_property(np, "name", &len);
 	strscpy(info->volname, partname, sizeof(info->volname));
 
+	state->parts[slot].fwnode = fwnode_handle_get(of_fwnode_handle(np));
+
 	seq_buf_printf(&state->pp_buf, "(%s)", info->volname);
 }
 

-- 
2.34.1

