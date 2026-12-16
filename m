Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448566;
	b=Mb+C7j9lGmVZyVbo8tri8lbLo3PZotx2djmbzbxG9bdkNxKXRuh0Dtxo/6LkGYuQOyio
	 qqOgVMiFNLqLOXLKq3kgH4c+8mJ+D8pcbeTGIWnxkvGfb6kadIzxVHsa7JEP5c+3/kG2s
	 P0A4eLT5Om03HTT8ElLx42rO+fUPUHMooLhggVeDfc9l+U9/TB6rXP4xkikJioMjBK4rP
	 S+OasFoGQkPT+5gS3qAAb69OJFy33vkAPNcxL2E5+QIftVKgNvSETbfC7p8QRpjPaSulx
	 C/SJibDevPo21aFj3LVRNsQjTmptfXn41/Wxu31hZiRHHfMa+z2FVp/LRyhHah/l5Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448566;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=esDncjNWNQL+FUEGTzl1ho/mJLypwVnQf99TVPdkyYo=;
	b=h6HsbySA59h1goeRYdxvq+LnzmFUgiQdwWEgfT4WAaZsQ24TTPP9F/IM+w+LkFCKgNFM
	 P0L7GcsgOmM29o/w4PT6yz/qENAjedu1vqegzXJUYYuqtEZJIzmVZG8HM3uAm/+nWTSJ0
	 EwPPSJDWRvCCWvv4CPV02hJUaeAFCWgEpDCCf2HmiL63E7BDmNsjUcv7s6NaZsbCRJTnS
	 7TBDIZH7DePQLEmbVdObU3qSgcqyJTb4iJRylxgzn7G2+H5UjpJzNymyboFFAscRZr8hs
	 I6ppb/yB2FHTtoZeRooLa2OjW3bTts1NmaOguNkQOJtklCFyNvQkcGNYpOshVIaeNXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="owH4hi2/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EU+mE+gJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E70606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E70606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=owH4hi2/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EU+mE+gJ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpTTF3947916
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:16:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	esDncjNWNQL+FUEGTzl1ho/mJLypwVnQf99TVPdkyYo=; b=owH4hi2/nY1Vds3a
	BK3J0OgzTXkA3T9CH5V4NWybSjgMDQKOnTBsuUWicedw/WQ9jHWbsur2vxXVQEb1
	uwdj6Bn9JDgfemzGoSk2hQi2OvliYX9DFMbh7xjBPLRARezq5mqWZdeH6tqRrDLd
	yVL+plJmj3CK7AndPgh5S69HYUJspbJyphH9/l3fan8MFJsT1jsS50YcN7SvlIvk
	FFb46Re34iHETuFSlUpoDoJIMMfgkJEOwGFMTTluqnQK0YXfcQ4IdcKJ+0Mv20rp
	95ASdO8D0k19kvyJCps9BaCuDYKdvK4Ke6hTdTbB7R82V+C4unQbD4P/+N/zR3xC
	wYP7ew==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9aated-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:16:05 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389fcb4c704so259445eec.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797448565; x=1798053365; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esDncjNWNQL+FUEGTzl1ho/mJLypwVnQf99TVPdkyYo=;
        b=EU+mE+gJ4ymFaiD0WSatldSO0LQstcapxKIsS4zj0gGTMDFsoCdtWWpUuM4skgMPgD
         NMHxOv2d9EunFtOhP/RvsJeX/sQO4dvnT+/5wD7cZI95ewCvD35qc9PmkrUPrSkBxhri
         roAsehJx+yg2R+lCvvzjJFgTNW4MAWINEspel/WsrbqYCtCHvUEFljZejOYupnKPlJ9a
         C9sYpGxBauZ+JVElONDoER5h9wd9TUvCyD7KYfxki5ASblqfFQcv7IgtEknerF80ozef
         wRx4trucQYyscKTIMqUYW697+pxsH0pb6rArxVPNp2QTQeWVg03Tef9eS9fWebTGkHgZ
         SkgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448565; x=1798053365;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=esDncjNWNQL+FUEGTzl1ho/mJLypwVnQf99TVPdkyYo=;
        b=oAnYsJWq3nR5sO6Tl8AbdlmwjxzvUPgdIIU44smWM8ZMDWhjF8rY0PClOv5V79jdFF
         QN3Hpl0vD8uC6N2SsbHtxlW0mePoxocW03dDJsgzHBOlyt6GTJpIaCcU773Xu2pGGnrJ
         tpFWGKwFWrLEpGEUM7VHOrlvhcl2UvSyaj1Cg3g5FR1TfhIJdcoJLcpCvjy/YNAfr583
         zR8XSPLQvhToTL9T5flcoTG6t4v92xF0pnm0L0TV0uMP2GqooYPIHxL7xckSQZ1WpvQd
         gVfXTxbRpc86fy9157Vo1Tdp0nPUWfwZrYGqR+tBlL1TQnS0IqFZ2IIOA+4AIWR9KCar
         1z+w==
X-Forwarded-Encrypted: i=1; AL+hErGGmYe503FVn251wIiUyQ20WXO9A7JvW0UEYR/RIXVoCFFKJDBHr/T+C9u9WWIOd7p81sVHFv3iE3KcKDg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI6mFDPC7XH0N3/GDZWRvsQors0hAD9ltUiGsDnj99R7Tlmbzv
	yiW0CQ6h1cVowQAJnf/6D/VFzGDua4zpX4rpLu2yS+T7SQROdlIolFLH8EH66pJwKLAagqyJzSc
	N9GhnmF135UUlLDqO7BpDbfy1h64IGhpbGb1mvWGFbtzRk5ljY1Jq1AWOCw3usLX5hgk=
X-Gm-Gg: AZFdTZfn1gZr7+y24eGYD4nOK5a6IY60hkZScGykUpbSGtb5+51EXYvdM7Wknvb3zqF
	5q6TKv+A572OzE40vct8K4wGka/KfqNqmc+tBeD6aAtlWRaHP8QsFY/2leSm6BmoyAQzxNnmYVP
	qE5ojeCxSpjd02hAB2s64LKCZqKXnXR9gkIsyK/6szb2DNWzTgxOQZ1dGN1LkyhfLDnEdEFi6hB
	R7LJ4vP5zPJe8YJhANlKPzewQRIh6VZuOvnPYo80WTbSET7AfI8BRErB82fCFvQCv4EEn0E1U7/
	cpBnePVrTCmVheszfX09akNGyDrQl4c4d1avX1p3QSIhLFhgfEpNjjTSYqGlyXFpcqI/vlNaBHp
	JKJfNDCNqON51TtqpJfbecrZ2itq2qDLKRzrxtt6cxikrMBZe4iwDmyQZiRlOG+eE+FGzMcrfiE
	PIhYgRy0LQ74AZ1O5aNFvErU6o/VmBAsZdY9G9a1T2jbR4
X-Received: by 2002:a05:7301:7105:b0:38a:43c0:9a5a with SMTP id 5a478bee46e88-38a542fdb61mr4939661eec.2.1797448564631;
        Wed, 16 Dec 2026 11:16:04 -0800 (PST)
X-Received: by 2002:a05:7301:7105:b0:38a:43c0:9a5a with SMTP id 5a478bee46e88-38a542fdb61mr4939624eec.2.1797448563974;
        Wed, 16 Dec 2026 11:16:03 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm14919116eec.10.2026.12.16.11.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:16:03 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:15:57 -0800
Subject: [PATCH v5 2/3] media: iris: add mahua platform data and enable
 qcom,mahua-iris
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
Message-Id: <20261216-mahua_iris_enable-v5-2-524f89fa4c91@oss.qualcomm.com>
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
In-Reply-To: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797448559; l=7954;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=m73ySzdA9FnzAjPI5jh0sJ9CpBEKNdD01Z41v/VEBWc=;
 b=Q+3Dqy3AKd7InOtWFdP8drhouAhTnijJ4e270NKq5me26smPA8oMNyi46Q1EZUuQAoJRYBlqj
 p9ainCMUGKAAQlO0jXCJUFH7qeFj11oc5qZPAnfZIbDZ5NBR+NChnUI
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22e375 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=qMmPMGTIe4Jfwz3yK_QA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: j3hIFtB-ZLZkJwgMQE7OviBFJLfRossY
X-Proofpoint-GUID: j3hIFtB-ZLZkJwgMQE7OviBFJLfRossY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX4pl6Ouxz+T8D
 ZyMfWdhcLL5woQGU3meN9uqm1cqU0qWCy88JtxD9tsUvkDUkQ863GiEpAdYraF0bwUa8/jXeKd+
 g1e92tPOUQyQgLKByW2NLxLqYrVxlbg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX+qQtefnNu4pp
 stPy4ssWnl1T1CDBJf/14c9AeZvQrmTf+ueHQwHPON5/tUHvqWBkJjGZ1IXb1bEbj7o8WAf8oL8
 F2Cw5zaUWc5VyQ++1bo/R8VMLHYn71O1EcXkmUs+tzzw8vE4S7Va3VVrRbdBoBqP5bHsCK/1tbx
 kgf0gPvMuQudJtJ8gdI1Jm0SI+Oekpt4vEwPvCU3k3hAutS9aDhBukrGFSY2ySjdu92lAqLzUTt
 R85bART/gTXzbcbU8QNEDqlOPvz9NnBxXxJ171R6ycHayoC22mcMdLEEFrLVPUo0pX7BMMluCql
 OQ6BRqW0BjaAjw1hfgXa9Iwp4MSjjYIvdtFCLQMLBCHdPNYniLTxpcLUHcw8GBGgUqHKmqgMI+E
 SlHbT355efHrwVr+a5PPfJfb5dCDC3AHRKtz92GXL2/b3EaTPiLRmr+EJ9iJGY699ovJv10xWs7
 IwwdRpXha8OHXmOHCHA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160076

Add qcom,mahua-iris compatible to initialize the hardware
and necessary Mahua platform data describing the needed clock
resets and powerdomain tables only for one core, vcodec0.
Most of the data is leveraged from Glymur as they are the same
Iris variant. Firmware, vpu ops, buffer sizes are the same as for
Glymur.

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/Makefile          |  1 +
 .../platform/qcom/iris/iris_platform_common.h      |  1 +
 .../media/platform/qcom/iris/iris_platform_mahua.c | 44 ++++++++++++++++++++++
 .../media/platform/qcom/iris/iris_platform_mahua.h | 14 +++++++
 .../media/platform/qcom/iris/iris_platform_vpu3x.c | 33 ++++++++++++++++
 drivers/media/platform/qcom/iris/iris_probe.c      |  4 ++
 drivers/media/platform/qcom/iris/iris_vpu3x.c      | 10 +++++
 7 files changed, 107 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/Makefile b/drivers/media/platform/qcom/iris/Makefile
index 4a70e124e75f6ea3f46cd33021dcc1f3cd7bee99..e9dbc0c94a1b4797b56917917cb6bc5c43c670ad 100644
--- a/drivers/media/platform/qcom/iris/Makefile
+++ b/drivers/media/platform/qcom/iris/Makefile
@@ -13,6 +13,7 @@ qcom-iris-objs += iris_buffer.o \
              iris_hfi_gen2_response.o \
              iris_hfi_queue.o \
              iris_platform_glymur.o \
+             iris_platform_mahua.o \
              iris_platform_vpu2.o \
              iris_platform_vpu3x.o \
              iris_platform_vpu_ar50lt.o \
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index 1eb8f33a7564f9cbcab6d2eaf80afb50af597e2e..a68f49ed59feb802eac6be115991db834f2c81b9 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -67,6 +67,7 @@ extern const struct platform_inst_slice_caps iris_vpu2_vpu3x_slice_caps;
 extern const struct platform_inst_slice_caps iris_ar50lt_slice_caps;
 
 extern const struct iris_platform_data glymur_data;
+extern const struct iris_platform_data mahua_data;
 extern const struct iris_platform_data milos_data;
 extern const struct iris_platform_data qcm2290_data;
 extern const struct iris_platform_data qcs8300_data;
diff --git a/drivers/media/platform/qcom/iris/iris_platform_mahua.c b/drivers/media/platform/qcom/iris/iris_platform_mahua.c
new file mode 100644
index 0000000000000000000000000000000000000000..14b085426ac29cf69824d1d0da142c026266a0bb
--- /dev/null
+++ b/drivers/media/platform/qcom/iris/iris_platform_mahua.c
@@ -0,0 +1,44 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Innovation Center, Inc. All rights reserved.
+ */
+
+#include "iris_core.h"
+#include "iris_platform_common.h"
+
+const struct iris_power_domain_data iris_mahua_ctrl_data = {
+	.pd_names = (const char *[]) {
+		"venus",
+	},
+	.pd_cnt = 1,
+	.clk_names = (const char *[]) {
+		"core_iface", "core_freerun", "core",
+	},
+	.clk_cnt = 3,
+};
+
+const struct iris_power_domain_data iris_mahua_vcodec_data[] = {
+	{
+		.pd_names = (const char *[]) {
+			"vcodec0",
+		},
+		.pd_cnt = 1,
+		.clk_names = (const char *[]) {
+			"vcodec0_iface", "vcodec0_core_freerun", "vcodec0_core",
+		},
+		.clk_cnt = 3,
+	},
+};
+
+const char * const iris_mahua_clk_reset_table[] = {
+	"core_bus",
+	"vcodec0_bus",
+	"core",
+	"vcodec0_core",
+};
+
+const char * const iris_mahua_opp_clk_table[] = {
+	"vcodec0_core",
+	"core",
+	NULL,
+};
diff --git a/drivers/media/platform/qcom/iris/iris_platform_mahua.h b/drivers/media/platform/qcom/iris/iris_platform_mahua.h
new file mode 100644
index 0000000000000000000000000000000000000000..fa30f33c5b03b515fa57e52a1b7413406cf5823e
--- /dev/null
+++ b/drivers/media/platform/qcom/iris/iris_platform_mahua.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Innovation Center, Inc. All rights reserved.
+ */
+
+#ifndef __IRIS_PLATFORM_MAHUA_H__
+#define __IRIS_PLATFORM_MAHUA_H__
+
+extern const struct iris_power_domain_data iris_mahua_ctrl_data;
+extern const struct iris_power_domain_data iris_mahua_vcodec_data[1];
+extern const char * const iris_mahua_clk_reset_table[4];
+extern const char * const iris_mahua_opp_clk_table[2];
+
+#endif /* __IRIS_PLATFORM_MAHUA_H__ */
diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c b/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c
index 6ed4de2d15ceca24d018628ec55b2cb3c42b3168..1962d27c181404998c4f31fbb7626bc9f0cc74bc 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c
+++ b/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c
@@ -13,6 +13,7 @@
 #include "iris_vpu_common.h"
 
 #include "iris_platform_glymur.h"
+#include "iris_platform_mahua.h"
 #include "iris_platform_qcs8300.h"
 #include "iris_platform_sm8550.h"
 #include "iris_platform_sm8650.h"
@@ -120,6 +121,38 @@ const struct iris_platform_data glymur_data = {
 	.max_core_mbps = ((8192 * 4320) / 256) * 60,
 };
 
+/*
+ * Shares most of Glymur data except, num_cores
+ */
+const struct iris_platform_data mahua_data = {
+	.firmware_desc_gen2 = &iris_vpu36_p4_s7_gen2_desc,
+	.vpu_ops = &iris_vpu36_ops,
+	.icc_tbl = iris_icc_info_vpu3x,
+	.icc_tbl_size = ARRAY_SIZE(iris_icc_info_vpu3x),
+	.clk_rst_tbl = iris_mahua_clk_reset_table,
+	.clk_rst_tbl_size = ARRAY_SIZE(iris_mahua_clk_reset_table),
+	.bw_tbl_dec = iris_bw_table_dec_vpu3x,
+	.bw_tbl_dec_size = ARRAY_SIZE(iris_bw_table_dec_vpu3x),
+	.ctrl_data = &iris_mahua_ctrl_data,
+	.vcodec_data = iris_mahua_vcodec_data,
+	.opp_pd_tbl = iris_opp_pd_table_vpu3x,
+	.opp_pd_tbl_size = ARRAY_SIZE(iris_opp_pd_table_vpu3x),
+	.opp_clk_tbl = iris_mahua_opp_clk_table,
+	/* Upper bound of DMA address range */
+	.dma_mask = 0xffe00000 - 1,
+	.inst_iris_fmts = iris_fmts_vpu3x_dec,
+	.inst_iris_fmts_size = ARRAY_SIZE(iris_fmts_vpu3x_dec),
+	.inst_caps = &platform_inst_cap_sm8550,
+	.slice_caps = &iris_vpu2_vpu3x_slice_caps,
+	.tz_cp_config_data = iris_glymur_tz_cp_config,
+	.tz_cp_config_data_size = ARRAY_SIZE(iris_glymur_tz_cp_config),
+	.num_vpp_pipe = 4,
+	.max_session_count = 16,
+	.num_cores = 1,
+	.max_core_mbpf = NUM_MBS_8K * 2,
+	.max_core_mbps = ((7680 * 4320) / 256) * 60,
+};
+
 /*
  * Shares most of SM8550 data except:
  * - inst_caps to platform_inst_cap_qcs8300
diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index f5e5044ec3be01c23eb9fdcf54d144b91b03fc28..e784e3e5c2b6309450d0e899d1e46b8e301c7055 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -643,6 +643,10 @@ static const struct of_device_id iris_dt_match[] = {
 		.compatible = "qcom,glymur-iris",
 		.data = &glymur_data,
 	},
+	{
+		.compatible = "qcom,mahua-iris",
+		.data = &mahua_data,
+	},
 	{
 		.compatible = "qcom,milos-iris",
 		.data = &milos_data,
diff --git a/drivers/media/platform/qcom/iris/iris_vpu3x.c b/drivers/media/platform/qcom/iris/iris_vpu3x.c
index f7260eda7f459ed371b5579a3e8582c1691e4190..93bc222629d4aa6a809fd2785d82098a50b48b05 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu3x.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu3x.c
@@ -365,6 +365,16 @@ static int iris_vpu36_check_core_load(struct iris_inst *inst, bool mbpf)
 	new_load = mbpf ? iris_get_mbpf(inst) : iris_get_mbps(inst);
 
 	select_core0 = core0_load + new_load <= max_load && core0_session_cnt < max_session_cnt;
+
+	if (platform_data->num_cores == 1) {
+		if (select_core0) {
+			inst->core_id = IRIS_VCODEC0;
+			return 0;
+		}
+
+		return -ENOMEM;
+	}
+
 	select_core1 = core1_load + new_load <= max_load && core1_session_cnt < max_session_cnt;
 
 	if (select_core0 && select_core1)

-- 
2.34.1

