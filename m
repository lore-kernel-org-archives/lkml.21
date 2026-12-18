Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594988;
	b=GgiXKCXX+vxGwoTM3ZacRtQeKxm9EVbCSsmedXLyVnVYv+5S6J4flwWTsZn8QRg9BI2x
	 1qjOjygIh/Ov2cPaTo/ls6vTPBV4m3JUrOc/Fds+Ew7LMKj5a3Mi+felTjdakzGtutDXa
	 emdp2dD1GVLRGdCOb9ukmZCdBFNR94oTnMbdQ4+2BTnP7niOhpIkr/lojZGaaN5XK9QQH
	 OS6pfL3HfSdmslj4mBq53532q74In4GWl9jehy+1LY3abBu3EsyU+5OrbBs128u1iDFEQ
	 bMniSsSKVyBTQDYU9A6j9w5v+H4bsxBbZgxkqdm0WL2ysojoXcX0ewLCl17CFd+n/Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594988;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=og9FIncxS1SHli3dOX1qo/mg9DK2QRPiV/JQqs6ZyYQ=;
	b=1F0NKj2vD6nVqME+H95qdVU2H1dFTNUnOUtmN+RIh5i/3pSIQ9/kSE/SIPYt8egY2eA5
	 SSy3MKc1ZKXcGbV86+d35NBYVsFlPI+QPt7L7S6hc8qH9qzQuDyVNq6ZlaWmshARz8bAv
	 DqscinV3NgvWiZ3/uGsdQrxsheJmSVHs0zGRYJQI6MM1sclLgWVg7r2LrukErUHkAyicO
	 aH0ep9MKu6rjnPdXyDZ/oqqIK2/8iiEaI7gROzwGH2LR3ANlsBxJs1tB/lGlk/Qfkdd6W
	 GDkPvTPxP32Zgr+1kkJrFcuPlc3DgVDE4Wj3WrVv0H0/uxdhgmHk5dglW89d0+xTV4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBP7nZs0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=My99ajcE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ECA560A3817
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ECA560A3817
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBP7nZs0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=My99ajcE
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsk52075060
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	og9FIncxS1SHli3dOX1qo/mg9DK2QRPiV/JQqs6ZyYQ=; b=nBP7nZs0zkZ6vANR
	4FNmrVuYQ7Bq3Z9fHLJXPue8p4hGFavl42PcpN5jyZnqPW5tbvXUsiqsGIrUduMr
	eRwmmpwMksIWsJi4MVloMG2UDwyW7RkZnIAhbVLiyhnv8HgY0B/kk6fB/GZDdpYP
	0j+xaHd2ezKwkpa8yEZBkSFb+jYEHMWSA4vTNmzuSTISj3+5bJrj/x4y3r7Fw7XU
	79L5U3P3vYvqJkqh8TIXF19oVfa/sbfLhu/QrDnCcnVaXktTtU4XvUEJF1iahAvz
	PEcd4YIsBWfSsyT+cj1PG1zlfCcR2YUQl72iJfCbjpCSsV4a486CCWSTdVT3f0OJ
	BnJG7g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a6c2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:27 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b03c45677so386132385a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594987; x=1798199787; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=og9FIncxS1SHli3dOX1qo/mg9DK2QRPiV/JQqs6ZyYQ=;
        b=My99ajcEhcJ712uIjf6WRMJR9ynePX+vsslRBJN75KRPJ+KTZyULLE6KhNEnr4bAIf
         bQmrLuPU4Lv5D/nh750/q6b/3mpYab+DnFP/1Jgi/u8plKQ4iNkKuhi+advjiO7ZK6kc
         YoDeiTkfZyC6hXzwg1irGYyMmdYLsmGX4VP3BOKRvCbtwjg7riYUMnnvR07NJl/W60Xt
         yR0Ex6CK1jh9wdKuAdd2kvU54o8oCt61rKvA9S5Vzghdy7/KFY3kByPTTG/nDxGgIvtb
         oAnhDOm39BBxj34FKS0+27O3sZc8wKK7hUyj3qRagBBo/ZxzaHIHPgBmiJysBeEwXj4W
         Qu7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594987; x=1798199787;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=og9FIncxS1SHli3dOX1qo/mg9DK2QRPiV/JQqs6ZyYQ=;
        b=uRlYgYMs/J/zh5tDbixi5GsbJd766Ac3Vt401xL7LiAbxrhgfEoTK8/pw5BAiUhtUD
         YQiEXEwM1SK3A9Zabzsn7aIww2uI8oVCFvHAymxIq4OCxdNTAbN1ATAQtoY2T2oWcnOX
         rMEwukqgZbmXI26bpjai/XP8mYh6XQNC47GpSE4gPEJJlNTHTUCn605ZITDiGoSzc83T
         08O/Ecl9kv0S5jaT5ZJJaU8P8Nxm1km8HSv6soAxkXcQQMQ7so/b/rMXKXc2EMpuJJob
         MZtpXZOKY/bjnudryZt8C3sNlYHWvAHwKn5anivurhpbB11LNQrHFG+VRQpANVWpjVah
         PLLA==
X-Forwarded-Encrypted: i=1; AL+hErEwb71566yjbM139l0kqRBjkpcHNF3CtNyaoBs3RDPmZm1g2dQUtOsAIN0tEcnW04fcEkpWg8CZMWlptTM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIeNnTCqPqDhwqf46/6Kvl+XaVqhsfJesTwGGQ/E0QKSTSycD4
	PUF/a7nYR3XaHY1az1/UrYVCZjjIDzF9poWpzEu6e/K6EQlIgrud/Z4Y4LpSsjX9/NipsLgVSq5
	FvXSqAYJcMB7QClwXO32px4jZbe0LnEykYyFJ9WKxiNe53d/tKIbwyZB4ypH43/Cg44U=
X-Gm-Gg: AZFdTZdsX4/EuAFLqjwSEATuIRi+yb5mRM64obqSmA7Wh7jMkFQy4qVoMjX7+tsTlVu
	chsXNVVAEFdafm9oPSTZvikXgY2Jt6ZDf8D9Zyaxt5im35BNiKDg4hW7+bliFHor8GqB26RAblC
	sl/iB9e/MtnyA3AcQ9Eh8OZ8u0uzE4LwRQ7L3UDfdsUvnB07OS+I9JXkWL5g1RyQoFdM6WD5zKo
	PNdEZYFAAcAfIbUCcITXS/TYJfJ0LxO7FpRodS9gn+cjeQXXixg9QZOUH3+jeCccplPQRj0zzqi
	KUnKUXLuc0uJ6Ln2xsxrvelPuHjDwzahjy4Pq4F495XcViUDdRP6hBFESrhk+yKk6RG4ydgtmiF
	4j6xradrFC1sL2zkeaDTwhPI7HqE+wJ9WTOv/+mVY3pUIgLD2M7CIzza0RQEVkX/b8zNMjzcKXK
	GtK3q4F+7SH2aUyJPLiFnCpDxQcf/A2yjP9HhwVl/TBGrRbG3E+z0oYHeraliQQtPR0UAYCV1X
X-Received: by 2002:a05:620a:6f07:b0:949:6a4f:bd35 with SMTP id af79cd13be357-94f125ce995mr768310685a.51.1797594986608;
        Fri, 18 Dec 2026 03:56:26 -0800 (PST)
X-Received: by 2002:a05:620a:6f07:b0:949:6a4f:bd35 with SMTP id af79cd13be357-94f125ce995mr768307485a.51.1797594985960;
        Fri, 18 Dec 2026 03:56:25 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:24 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:42 +0200
Subject: [PATCH v2 19/26] media: iris: hold back a Gen2 resolution change
 until the old sequence ends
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
Message-Id: <20261218-iris-gen1-fixes-v2-19-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5708;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=DRItVaQ7wAzzXMoKgqIevBiHfHw3750Sn3TTaIuVKuY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR87vCjb4SFNJO8iTk9651rTj33kF9tYhjeGB
 OZXFPnlgx+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfOwAKCRCLPIo+Aiko
 1X/ZB/48yL6SOKKwrbCuPwmhN438v6c5Xa1nuc9RNp1ehQmQ3y5Myfpmkqwx7PBzZ7G3uXXWX38
 YOAo/+xYFdeE7PfSaqN4eiDZR+NqZwZaxr8z3gwuq4BHPC6hS2DUUUK4V2looBVDqSY7JxLjrlV
 92xWaMN0kAS5+XB/smRmZuPzOKrYOYFHByR90qbtNysb8Zw+v5iylieMg3LaKLu2wW2bZL8uDNy
 e9pUJljfdge3sCaINmJic4Rb0v1mHFtbeq7tYz6ZazYAXHFQfO7Oh1Au6LTw3nJkkcOC2+V5jpV
 kLU+LQ4w2HkMJdG8nFZGtMIMKryPkmG1xiSkkHEwhEuht4Rv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX9X2A4oyxqqwT
 wOyT+qaNkHNdjXvVJUEWUTseqHuD9wWnYMRdBsRP6VkLWVHDSu+t1AZo1ZHdmuS6JXIAhyjSVCs
 XQwe9BK+Xnuj2MpXF61GnAenYwhwEfizU0GpLZEq0gbSL58oRaTPcnFGa421bdi0BngBZVTaMGF
 KKKuADVdUYxzMCmfK3mVfvpm6aFOWtjb2dgsyoJ+Mf8293RqbXvB/VavMCB0CFRGu/E0zUZuR5U
 FDQigAwDQUUAEpfaue87BHTThcw/NuiRqZk1LU2Zt5gPhXAl+fkLfPhewmplMhifAh08KbkAsBn
 VMbPFdCPdbORQfaFBypxhtKQS3ICAOpzpV0GJdWxmXiYnIUZAQUtlYZUE9zTQrWrY+nrVd1TheM
 8C1kbXvAlUsjGWzwFDu6aEdpb+aNSLxg42A+RDoQrBs96Q/ndBBKE9tIqg6t+b0mhd84ZZFcJXk
 hQ/xae/wrJW8Dk4jAfQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX6fHmi0PegSbL
 8dBm/Hef28RnfZUTbvRgiw3fk6fpGgl3eMFgqqu2P0L6JxfUyryd2lXi79vFuHN5s1en+kzSCuI
 ql+2FqSdftGq215DomMiRce+uHb8kH8=
X-Proofpoint-ORIG-GUID: jshrMjlOgfpkuF4kF2TXwNa9tIwT7tm1
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b251f6b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=gol0PnM8UlzWhcK_Ic8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: jshrMjlOgfpkuF4kF2TXwNa9tIwT7tm1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

FFmpeg hangs on most VP9 resize vectors with Gen2 firmware. iris sends
the source change event as soon as the firmware reports the new
resolution, while the firmware is still returning the frames of the old
sequence. FFmpeg reacts to the event by stopping and restarting the
capture queue before the firmware has sent the buffer that ends the old
sequence. The restart then runs as an ordinary capture start, and the
resolution change is never completed on the firmware side: the decoder
stops producing frames and FFmpeg waits for them forever.

Send the source change event once the firmware ends the old sequence,
when either queue is stopped, or straight away if the instance isn't
streaming. Unless it stops a queue, the client then sees the event
together with the LAST buffer, which is the order the stateful decoder
interface describes.

A client can still stop the capture queue before the old sequence has
ended, for a seek for example. No LAST buffer will come after that, so
treat the stop as the end of the old sequence, for the next capture start
to complete the resolution change.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.h   |  2 ++
 .../platform/qcom/iris/iris_hfi_gen2_command.c     | 16 ++++++++++---
 .../platform/qcom/iris/iris_hfi_gen2_response.c    | 26 ++++++++++++++++++++--
 3 files changed, 39 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
index 21ab58e0aa84..43e27f8d0fa5 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
@@ -23,6 +23,7 @@ struct iris_core;
  * @hfi_frame_info: structure of frame info
  * @src_subcr_params: subscription params to fw on input port
  * @dst_subcr_params: subscription params to fw on output port
+ * @src_change_pending: a resolution change waits for the firmware to end the old sequence
  */
 struct iris_inst_hfi_gen2 {
 	struct iris_inst		inst;
@@ -32,6 +33,7 @@ struct iris_inst_hfi_gen2 {
 	struct iris_hfi_frame_info	hfi_frame_info;
 	struct hfi_subscription_params	src_subcr_params;
 	struct hfi_subscription_params	dst_subcr_params;
+	bool				src_change_pending;
 };
 
 void iris_hfi_gen2_sys_ops_init(struct iris_core *core);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 759aeea44cc0..b621815afac7 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -7,6 +7,7 @@
 
 #include "iris_hfi_gen2.h"
 #include "iris_hfi_gen2_packet.h"
+#include "iris_vdec.h"
 
 #define UNSPECIFIED_COLOR_FORMAT 5
 #define NUM_SYS_INIT_PACKETS 8
@@ -1157,9 +1158,18 @@ static int iris_hfi_gen2_session_stop(struct iris_inst *inst, u32 plane)
 
 	ret = iris_wait_for_session_response(inst, false);
 
-	if (!ret && inst->state != IRIS_INST_ERROR &&
-	    (V4L2_TYPE_IS_OUTPUT(plane) || inst->state == IRIS_INST_OUTPUT_STREAMING))
-		iris_free_retired_dpbs(inst);
+	if (!ret && inst->state != IRIS_INST_ERROR) {
+		if (V4L2_TYPE_IS_OUTPUT(plane) || inst->state == IRIS_INST_OUTPUT_STREAMING)
+			iris_free_retired_dpbs(inst);
+
+		if (V4L2_TYPE_IS_CAPTURE(plane) && inst->sub_state & IRIS_INST_SUB_DRC)
+			iris_inst_sub_state_change_drc_last(inst);
+
+		if (inst_hfi_gen2->src_change_pending)
+			iris_vdec_src_change(inst);
+	}
+
+	inst_hfi_gen2->src_change_pending = false;
 
 	return ret;
 }
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 45440cd288e3..ebc25a9af60c 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -120,6 +120,23 @@ static int iris_hfi_gen2_get_driver_buffer_flags(struct iris_inst *inst, u32 hfi
 	return driver_flags;
 }
 
+static int iris_hfi_gen2_drc_last(struct iris_inst *inst)
+{
+	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
+	int ret;
+
+	ret = iris_inst_sub_state_change_drc_last(inst);
+	if (ret)
+		return ret;
+
+	if (inst_hfi_gen2->src_change_pending) {
+		inst_hfi_gen2->src_change_pending = false;
+		iris_vdec_src_change(inst);
+	}
+
+	return 0;
+}
+
 static bool iris_hfi_gen2_validate_packet_payload(struct iris_hfi_packet *pkt)
 {
 	u32 payload_size = 0;
@@ -219,7 +236,7 @@ static int iris_hfi_gen2_handle_session_info(struct iris_inst *inst,
 		break;
 	case HFI_INFO_HFI_FLAG_PSC_LAST:
 		info = "drc last flag";
-		ret = iris_inst_sub_state_change_drc_last(inst);
+		ret = iris_hfi_gen2_drc_last(inst);
 		break;
 	default:
 		info = "unknown";
@@ -352,7 +369,7 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 	}
 
 	if (hfi_buffer->flags & HFI_BUF_FW_FLAG_PSC_LAST) {
-		ret = iris_inst_sub_state_change_drc_last(inst);
+		ret = iris_hfi_gen2_drc_last(inst);
 		if (ret)
 			return ret;
 	}
@@ -717,6 +734,11 @@ static int iris_hfi_gen2_handle_src_change(struct iris_inst *inst,
 	    iris_hfi_gen2_capture_fits(inst, &old_ip, &old_op, &old_crop))
 		return iris_vdec_setup_pending_capture(inst);
 
+	if (inst->sub_state & IRIS_INST_SUB_DRC && inst->state == IRIS_INST_STREAMING) {
+		to_iris_inst_hfi_gen2(inst)->src_change_pending = true;
+		return 0;
+	}
+
 	iris_vdec_src_change(inst);
 
 	return 0;

-- 
2.47.3

