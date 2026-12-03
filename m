Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293370;
	b=yQcfAVbykDZJ8vRuASJ6Edp/zQTkvfb1JserCiv8k4AuX4+gqvSJ33RXHB1cw9a3qBzu
	 N89F3oXWG5NVX2Usy37ovkI+EXANU0kpTJjQenM7JPTInzRiiyzFET+m0aw7gpNHeSiRP
	 ykUaVh+kLeEgZZXjyhW/Sfo0V0TsdGDTQDaSwnsDuJT5NqH1DrAdtO71Qohab4MIHID8x
	 lLGxJdzfds7RK+/xCxts3HDQMAJ7hT+skvAamXJKm7fAYlhxHCltCxjWK9IVijoWWqnVs
	 29dbWhoBmfj7BoQyMttVRtaww6vz9Fu0VmI8EnDfCl0U5jsTLpMjE/OgLcf0nIEAv7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293370;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=trh2IdzSfHB+zF+JvXFQZ1FhQlW4/eXhHvNktH2x9iY=;
	b=FI9eSHd3IDSL1Q8bSHvk1w7XBqM6jZGyNTU09n8MJDdus/FKTyqfz8uBRz7Q1Ir+A1l1
	 8+C5Zd9O4t+npjG87r67R+igI1LJkmbQz9RZRTnjB3DSUraURs7t880A+RfdzPQzsIJdZ
	 SGVoxryULFi/g0py1yIF3XEneQTJX0A5KVelzzz9wvMaHl6PPlZ+fbZTUryvfnyDtOrDg
	 Ytz5o4Y5kLKLNzxHRpC+qkKbE36nOg7Zwq9NCHw6e2Xjgfw3t7hsxTPRyj3M3ljvQtDCR
	 3Ne/Wp2MoNV8UVxfvLdNAmFXzrxZkUMMrWykvtDXrsUdzpIt4aQwOFUAuPEvAlM5QDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="pW+Xe/Q4";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gp0WcQi+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC9C606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC9C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pW+Xe/Q4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gp0WcQi+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGF853707378
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 10:22:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	trh2IdzSfHB+zF+JvXFQZ1FhQlW4/eXhHvNktH2x9iY=; b=pW+Xe/Q4AegLbFDx
	tpMw4e3F5UACV/FsQsez6+/fUMHgxhJBFMX3t85LnDm2IKMDFY/mTfo1jaDgmqqW
	agJw4DcN6UMUkbim2fAL0ZrdQwiL29628hWewkd0pXldBvdNv9wpFx6OUnORxB6/
	AkQlOtDdP09HhobGEG01055KLxA4Fq/h2SR+gXr1EgQk1Y3BwYe/86WBU1usTcRg
	52Nzd0QF8ep1fz6l6tM1+CafHjJbnrWu1BQ58NEtpVKtYplu31iXweli9nAiBIAK
	PJwfLZ2FBvTKUrSC3P7Yki9w3jJthI0PbdsPOUuC6W1Vkq42MheRbLpm3UFYDlzM
	tWnAsg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5r9rq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:22:48 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1426c0ee8so62892645ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796293368; x=1796898168; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=trh2IdzSfHB+zF+JvXFQZ1FhQlW4/eXhHvNktH2x9iY=;
        b=Gp0WcQi+s+ZnBnEf4MT8n6BRrBM7lij0X4JXdm2k4OH7zpDElnWYS08EHsyXtBx2Pa
         97345xDBIxDf9C5uGsSJ9P0coPayU8aLsd42teHk30x92bMB1Z7hSTuJ7lCrcU3v2qkv
         v5EtIvSHsglWt6+B2dZLBPOGf2m4i1JypgxVMlsUwr9XR6PiPuB4e/XPMsZXE8jtjstk
         zuKVcVDRkcye14lHJPZUfDiwoxwp2h8etB7MI6W7FwYWszv6e+mVyOB7URp5W2Dsyafb
         mmHe/82kmqudVxhNsqAEFkvNW1ur3m0nGrLXnLyC1OSlGbpVfWfZBIPSfUd8sLRESGGz
         R+LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293368; x=1796898168;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=trh2IdzSfHB+zF+JvXFQZ1FhQlW4/eXhHvNktH2x9iY=;
        b=J34nZ4LrsTl4D1Xs1FRA8d6If6jJ/o4GukuBq304n0iIbdP9CPyjDQS29RQrMRfBbp
         dq3RcWSBnfR3p8clBSf1/xY1GhenNNG6K86Nnhr6V5eK5H5TyTEbfKW83Zu6TRYGc8pE
         6gmHDMS3VJ1m9210i5L0tpGpFb4gVhARI2mnpzofMG5B92w2fm9rxkkHS6iY/XljuxyA
         hJ7TvrqpWkHxz/wxdCUlcqYTo9fhC4C8hdI+La3r6bkKBi+7vhDsjZE3jgFv0CkwtuG2
         EaHA4TxuxhBW5oR4pVuOZ7tp1DdNEVhaB7WLCQ7uxIM2GuCCNfeQghrQT0iNTJJ1VLSs
         swLQ==
X-Forwarded-Encrypted: i=1; AL+hErGP/0Jmk3k3AYiuikjf5Sp7aZFFRcRnAQO/ZqL/5LMOB0af5o7d8kmdFjSrVY7pPNIq5I18ujKphg9+mhM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NkvLJbLgP9KGjICHQa4EimntkdTDbh1n20TkEKIyYnw32lUvS
	THGJcmplgYr3meeAbNJqFj3dEdxVk06a5EhSkAAzUuaadhoTuInU1/o0K2tyx9X8HvP/4Tv1S91
	NNstEP3Z4Wf3jZcAYF2UG36A3scO4ovhcYVWyMbKDH12RoLkNPQCwB5mE05hzgF22igo=
X-Gm-Gg: AZFdTZcEuDc9gym1UDJz2/RB3hfgKrQMvutcxkVMOQAyI7O799Iy1o42CGeRF+ybKKZ
	KVYUc4sVt1eFy8T6zMluWiVR/9ggZllVyO2/DRKGCL4o/LTIBuAnT+RfJg2qoZrEu7H0TGdiPHG
	Kks1GHyzBYB/HIWMabw1GgSm0IFo+LIh+qg488FQLD3CtfnRZqGtjHynoBcMYRI22SACqq73Pq2
	UEw5wdDorSPm9YRcmO5+/ooPV9Mm6vf2VIL2WuwdGosMVtqHNECAXOKmUirPXAc5rWm2w9KozYZ
	YJ4Lr52HgW9/S0wsnXlcRaSss784ZvAWcykpVpEQjsIph+B5Fxfg18DWedCxAZZQSd9D81EtF8e
	6zBrDj6n6gGmOx66q/s7RzFaLdjQDl/2gef2IBCA1JFBgoqVQza4EYihGCFOngweSgjRaGuZR8k
	kDsO9m
X-Received: by 2002:a17:903:32c3:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f065762a04mr493316585ad.19.1796293367607;
        Thu, 03 Dec 2026 02:22:47 -0800 (PST)
X-Received: by 2002:a17:903:32c3:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f065762a04mr493316405ad.19.1796293367186;
        Thu, 03 Dec 2026 02:22:47 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f17040cc30sm37274135ad.16.2026.12.03.02.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:22:46 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:52:08 +0530
Subject: [PATCH 4/4] media: iris: Drop duplicate defines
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
Message-Id: <20261203-iris-core-open-error-fixes-v1-4-c932ddcee73a@oss.qualcomm.com>
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796293340; l=2562;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=phOsCr6eyzVN0t9dZ8elQypY4XUCIka1HEMkkyB/8sk=;
 b=d6oElIMCq3wOMfmftM55AOacxpNszDvmm+Tjk/GeA2hwfDM8kk3oWsBf+f9ZWscZU24XRQ7xS
 ddd0nmqbt8KDMDyuIORYPNhzGhJ3+j4uNN5U1xv4hcsYBXMilvf0jT4
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-GUID: 9g50T03IkXSirEFvF0_32ptBz7TBtLxK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX6/4v/6x/k9KZ
 0WPlUy9wYdH0LTn5LUHcJ0kvdq/uC8KlilQ99o4+GcVNGfD4FA2s6G0y9ZyVdqp5big5jUGH94l
 dZaPj1718u2Z2i7G6IctP8Ir82SqQyuBsmhli/NngvoDHfGhzWuvXXnM++YjdegodyeRpfecLR5
 Kityu/VmuJLXQ3XzIS5vUjJf2njZHisqaW5JtFaVZe36NXTrJ/fUODar9rpuKmITlNb0/F0RVdk
 rFxK1f/cIzKLnPjheQ2dG4f6decjfeWDDd10yuiyj4fsmyFyfcHW2Vtel+4HKCuU71mZ0OcJL2a
 XW9t53+g0EpFpXmuwoxY+S/vpAYFQfXEv27NzfL44fb7SlMWXYQS68CQhYjQNMIBEo8rj95SLu+
 wzN4dQ4hTJFJxIEXIyE4mfEbn3DwupIeB5T03HbqWK9xtR3Osn0T63SohtZgEJ8BYgb+bG/VmBq
 /BqQv09CahhhuyV+mrA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfXwSYEmBHikgGu
 CH5jiY6843r3XRRs6p9q7UQiJI2+M63urpBLUKydWhMLW6crb96nvPVrvM3FRbFSvR4oBBAa7M4
 BKdeDvM5f6RhrhxqMw8cK/tO/yaS/20=
X-Proofpoint-ORIG-GUID: 9g50T03IkXSirEFvF0_32ptBz7TBtLxK
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b1142f8 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=nepAaaA2jC4sTnA6g80A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030041

Several defines are defined twice with the same value, either within
iris_vpu_buffer.h or again in iris_buffer.c, which already includes that
header.

Remove the second definitions. No functional change.

Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c     | 3 ---
 drivers/media/platform/qcom/iris/iris_vpu_buffer.h | 6 ------
 2 files changed, 9 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1177f..5801679bb07eb 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -12,8 +12,6 @@
 #include "iris_vpu_buffer.h"
 
 #define PIXELS_4K 4096
-#define MAX_WIDTH 4096
-#define MAX_HEIGHT 2304
 #define Y_STRIDE_ALIGN 128
 #define Y_STRIDE_ALIGN_P010 256
 #define UV_STRIDE_ALIGN 128
@@ -24,7 +22,6 @@
 #define UV_SCANLINE_ALIGN_QC08C 32
 #define META_STRIDE_ALIGNED 64
 #define META_SCANLINE_ALIGNED 16
-#define NUM_MBS_4K (DIV_ROUND_UP(MAX_WIDTH, 16) * DIV_ROUND_UP(MAX_HEIGHT, 16))
 
 /*
  * NV12:
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
index 2085e316a6bd8..404e1b1c89263 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
@@ -106,7 +106,6 @@ struct iris_inst;
 #define MAX_PE_NBR_DATA_LCU16_LINE_BUFFER_SIZE 96
 #define MAX_PE_NBR_DATA_LCU32_LINE_BUFFER_SIZE 192
 
-#define MAX_FE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE	64
 #define MAX_SE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE	16
 #define MAX_PE_NBR_DATA_LCU64_LINE_BUFFER_SIZE	384
 #define MAX_PE_NBR_DATA_LCU64_LINE_BUFFER_SIZE_AR50LT	176
@@ -117,8 +116,6 @@ struct iris_inst;
 #define AV1D_LCU_MAX_SIZE_PELS 128
 #define AV1D_LCU_MIN_SIZE_PELS 64
 #define AV1D_MAX_TILE_COLS     64
-#define MAX_PE_NBR_DATA_LCU32_LINE_BUFFER_SIZE 192
-#define MAX_PE_NBR_DATA_LCU16_LINE_BUFFER_SIZE 96
 #define AV1D_NUM_HW_PIC_BUF    16
 #define AV1D_NUM_FRAME_HEADERS 16
 #define SIZE_AV1D_SEQUENCE_HEADER 768
@@ -155,9 +152,6 @@ struct iris_inst;
 #define BITS_PER_PIX                   16
 #define NUM_LINES_LUMA                 10
 #define NUM_LINES_CHROMA               6
-#define AV1D_LCU_MAX_SIZE_PELS         128
-#define AV1D_LCU_MIN_SIZE_PELS         64
-#define AV1D_MAX_TILE_COLS             64
 #define BITS_PER_CTRL_PACK             128
 #define NUM_CTRL_PACK_LCU              10
 

-- 
2.34.1

