Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922505;
	b=fEolJ6TFk9vQc3oUhdImY3GaffeTeoI8Dy0Qv9NExRumdLXVwYjT4FkvECZQrfY9tN4S
	 Rmlte/PaQ/BxuArMAxpnuBdaSGqwd98fsMIal9BDHfjzDFeMNREcgYXb18S3qWA9dwVpK
	 dXG5j+tQAsAjFkIK7HqKdBkxuBPuVC6F0qzyjLwD5DsfvfL3eaV/GHN86KvLjY7RFkXi2
	 hd8x/pHmABifROk5iOPWp4YJEKZtVY6iSQKM7EYcknLdFSUhrBtXWJdCPXKSRMnbFOaEN
	 bZhLmnWgbymcGGImtoJV+DP7QtAUyOCLJlcKFqWOlZFATHYXPKiUQrbJ0jHRgiED4+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BfRCxE0izSXo8R44hq5mLIhCY7uboD/A/1/P5vj3PiI=;
	b=BbnS5a45bzcDHO8to7l8WsrK5M/NkbLk6LdDjJTqpbve+ttKvismIb3hJ+JeWmGwa+S6
	 f3LnCZY0kUtucgXmvuNPY/3MQLxZpLGmD8Ze9tqc1iy4b+kacwkqUijne1tgJGOgPV66k
	 egiIyF9JIOpK4zn8iHEX4Ok+UEWw1l/VTdr6TY/cepNvEeNu0SB9kx+1Dcz5ify3bI+Gi
	 6BaBjXxQhQP4tKNTgwSYIM+OoKZiO+wocqE1RkuJS1mD8MO8x9WrzXTvA3dR+bvciYTsM
	 ClxwwugOEODEEpWYJbEjboH58Ub7beqqq3EhjRRbl3dIHX1SHb+ut0yhIJDtjKJTSMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aAdsI0RJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h5HB6eys;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2061B606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2061B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aAdsI0RJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h5HB6eys
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VSfT2289381
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:55:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BfRCxE0izSXo8R44hq5mLIhCY7uboD/A/1/P5vj3PiI=; b=aAdsI0RJKzzEewOd
	WnTLilpBwwtVPegTqbv1OSvrGurTpCP2OreBGEY98AitxNnEQjtP3YUrqgrkzfc/
	0HvoDJRG5ao4SmW0BT/lE5/X0An6Y6PECjAyCj3A7h0XRBOxVg/nNyBMwc43+A08
	Pv038BCDSwIisGTkOfSumKWehBmxaqoEAZ0GYzFSh1wWkvufh8z29YjZU+WB8g1y
	oTw3hdLTGEBqw/+fYG+mexFhtwgZEXBRxITOA49giFWjqzeQ3yooYrLobTl66ddo
	6ptbKjZwLhMnflFZc3oF0WDh0lX16WCpR4CqlLMB9Z5eZDxBeLm9+MnwjPLLGbtb
	PNqItQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6hs5c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:55:03 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f76ab717d9so5581315ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922503; x=1798527303; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BfRCxE0izSXo8R44hq5mLIhCY7uboD/A/1/P5vj3PiI=;
        b=h5HB6eysVnRl7StHPMfjYUYcZ+NE9mXjQ0mRR10n4MYls3HUhf8eTy6Ga6nA90N3jO
         ldaKWaRGB+g224CU0U/z5jCeHgBeSzAO5LHmUZDrAnYl3wpqQpKLZg70pluEmGYIw7L6
         iU8bOv88tq5+ZtlNMj++sGE5GGMnwCN2OrXa9DBHMG4NVjW7j8yZV1jbGieqEqs8h2Fx
         I7wmP+if2p5WpGgGNUVCAZbS6C35QjwAMhmuqYs/R8FazOylByjyHLKHQSGKbKHmzo0H
         reaxw3PlwQDPdkT1JNZIO803g+dxg9asY/AcaNjQoiBHCYTS/J6kjDkP6eWoxKxRou4m
         EFDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922503; x=1798527303;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BfRCxE0izSXo8R44hq5mLIhCY7uboD/A/1/P5vj3PiI=;
        b=UeFT+gtU4HP7kjI6oHduUOCBlxYo+3lwlbnKc+1c4ReIrhLSoCKYDqMUwB3C6a3TY3
         9+8foA+TJFO+KULVh27dKSMe7jIpNLviQ/0IG6XJbpDaoqAvOgAjKJqv7IM+RJYanoaO
         xSKzeUF9TsPwq4c1DM7QSCb296WIR085nZpIo1T/sqsDbHpQhUU8CN9po8dkize5PtGN
         HAOeTEtf7E2/j2DwcgGUrLSfWVR86I5eAjmKhlLXLcH1JtvJEzmTPr9r8aaFhy6Apal1
         YvH/jLl3WZ9uYGQ1oheEqVL3vbNxlJE6l6ux/IJitWL4/BEkLOFcaYbJAk1NFFrsJob5
         /rRQ==
X-Forwarded-Encrypted: i=1; AL+hErHPq362X0tW3TNOXxrSiW9oQFtx/Xxhtu3Ix6V6crzjv91H/xIQAdn1eQl3YR9hy7oOFIkQqMwxp2icib8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdZ2hMPw6umUP2kEmuYp6N6vQpmPVfRZiVGq7MfViFi8UTmQGX
	jtshOL6bSy9ZUgCzB/HDcq6dTb2IqiaYcOZCKLmoMYXM6DHxobyLAShwPYBrKFYoFuh0rqkuu7q
	1tUN7/sJEtWMIxAGfj/YJ8R/y8CTJMCkP9OTQ5jWZDOEA5y5B8z+DriZEh2SetuPR0Wc=
X-Gm-Gg: AZFdTZcSrhwLTHCqsa4gnKXG4eXxsujR7MbGadyb840ByIiUQn3eI5Ou+1nC0G7PYaL
	RllwpbSAMJyi1EhD5Ik8v1lWnLXQPOjpQIaxMdaiT4cC3H3yJyDZ6qTiWkYjuuKzYYLIgkCa85v
	6hvPHMkXZKRPvJNG8km4OS/oCuwLM/LFqBPYrSyBCqB9lWtuXRPedRTfstRSM1QdUk/yvPvq8xd
	hxJlCPxhSVqNlBY9ys+sy6ZmSdJFvVfYpGQb/zarnBbtQzj2QpZWlH3FEjCw8N1ZEMs2yjOCvBE
	OiDZwtPEOAN05Rqz+KYfiMV1wqK03sw0KJFZ4UVoPtTnmqMMWIgFLpkICPnaluLUFcgXevbJOFl
	t8Wje1qC2DMj8ok+IlJUVpETBsRmO/NpWm+dxoGeiF8Hg/XNL3l6Vdw/lXVmJM2ExMr7uMUAGZ1
	T6aS1CW6CZKawFP3I=
X-Received: by 2002:a17:903:9ce:b0:2f5:331f:fe2e with SMTP id d9443c01a7336-2f77210bc24mr10123925ad.3.1797922502798;
        Mon, 21 Dec 2026 22:55:02 -0800 (PST)
X-Received: by 2002:a17:903:9ce:b0:2f5:331f:fe2e with SMTP id d9443c01a7336-2f77210bc24mr10123685ad.3.1797922502272;
        Mon, 21 Dec 2026 22:55:02 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm62320845ad.73.2026.12.21.22.54.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:55:01 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:24:23 +0530
Subject: [PATCH v2 5/5] media: iris: Drop duplicate defines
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
Message-Id: <20261222-iris-core-open-error-fixes-v2-5-b07d9f17564c@oss.qualcomm.com>
References: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
In-Reply-To: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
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
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922469; l=2689;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=n5cKEFDvluliY5+aDTB0AfCpR4wmmvNUBC1Zil+EvN8=;
 b=Lk9XBfimPd7Zve+dmIZoy1T0xvCZ32D6Q82KZAxj2tQ7bWFWtMZk9RHaK4AsCzIqMWoSN/fME
 VospX76GcdFBjU6kl4sP9avgel0DsOXQVba9ca94VptZe79AGMISIqf
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b2a1ec7 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=nepAaaA2jC4sTnA6g80A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX7GqEYWR6t4d7
 Xq3bVBuyD3Zf+Mn5uMZzVVWxvgKE9ZKulE24AOm/jeag549xBLACWGDdAOfa5jcblKslrv0guj+
 w03/D99V33ltp+XCZELmkK/Lfmaciiw=
X-Proofpoint-ORIG-GUID: W4za7l9mQQBge7OAENkQsqKpIYRHiG2Z
X-Proofpoint-GUID: W4za7l9mQQBge7OAENkQsqKpIYRHiG2Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX0MFjuGosEoeS
 /v/n4GkA+gCSkaq2daRb8oOrYGrbhbbffQdeV2woa3yrRdVXTsU21iGmC9+gsv29lx6TtCyeFgi
 gQQzV6hoUpwVrqYpe89sIDKu9xJw0q4cVsBc04WhoO+FD/jmsdYI3VPbZckYfTFmOQ2ga3Zyczp
 8UnPHs9/bjbi2AN/4MKCIjq8uu8BWzwgj5u/Q0/FU9b14f4IyvPQ2bAtFunUAhojXLbAKKnHf1D
 KOMZGYB5QvDG5xvRMOA9jrtS0MhYZuPUMfsjStryk2wrDJhuuAwj/h68bypPFlWpgpTcvznmEON
 5IiBdkT/ehOc9OcZmVFHorQsQH7cvQv9WM0QM+3Qv+dLkbyix1ngTeggR37dYBIcjA2Ir8+xJrg
 3OUijC5s6kQl4KxbinPQRn7MCuDRWn3vip9ty6WaLM24tTOZU5WwndKxESP2gGo5wfXH43u2yUW
 vuoAVohcSBvje9c9gkA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017

Several defines are defined twice with the same value, either within
iris_vpu_buffer.h or again in iris_buffer.c, which already includes that
header.

Remove the second definitions. No functional change.

Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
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

