Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593228;
	b=kMvHXeqQLCiZm0zT7pz0RNZP2P75RrV4TNDz3sU8vieRfLWvWdoN1PhH1N1KhThPtAx+
	 a9LgPD9habGEkMncuQZ4yE/nUI6K6c2KxgohdRgDElEqRYq1y2osn+xsYtF39Y0N/AU5b
	 90gX5NXdtFWYqQCusBCswYsMPBUJYl1Fvxb98e2aGYHeyLaN47L3Ewi6eEunR5m99Qzmy
	 LUwNEniDXUJfNrHMQcMmYB1tLmjnEudvIOyUlgSj/Bkyx/9HVupzoCl7cTKuo7NozJl72
	 UXVH3HJrTAL967N5TIjsegVPfjmR57XYd/0ySL0PSwyvVudlTa4sU/22b4En+IfugCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593228;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eB5P/9TnKpSJD8qalVjZqjOQ4qIM37CjDuM1hCQ01Cw=;
	b=rpp6T7RkUHeJNRf0R1hEzXg8+v5MkfgMzGlzUUXXDGKRPXLrdt7mdbhIqzgppsXg0Zh3
	 FJu1KhfpFyad5c5RESMgft9+Q3il5T6dSRfIkW6jcc28VpquAnr2wrcHjJkf2uFQaA8U4
	 JegTqPStlqpGYmMwirxAmFtIt8D/vcAvvt1y84tLZgfQXFU5O3pJZeDquuvuK23JvGUTj
	 QsLogOAOu6NhT/evTXYuRUh1IY3QlP8woTn7mKs3tk/8EOPjy9lfGjaVsTaDvmB+LzLjQ
	 qRdWbegDc0ZNZt+rE/WvadT2Afxqx7F1HK1xqe5MQN9L/X/fI0MiYyUKQM0bl4T+koA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OgHawskT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O83LlvP5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622B0606A69B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622B0606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OgHawskT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O83LlvP5
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pt5D2852082
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eB5P/9TnKpSJD8qalVjZqjOQ4qIM37CjDuM1hCQ01Cw=; b=OgHawskTzz7Tv3dw
	1JvmtU8lbcMi0ONGvCxSStmPFFibirDlfB9nUvq9xLXBqeEAhkcmcR1T8H/OOiXh
	GG5HZXojQ9KX1Dh1Nq2CnKmEWE+OpYIEGW4y2DfBUrhfVjO1/C4nkQHlKYYO71qB
	U6z2hCI33iSpyW2Yj+EtPXho87RVe7wW0Th7smKgJIvRVVumujDc8Rj0QUSXlxB5
	GqZEhn1IuPjzSUMObnk/79fH6YMzJlBwodKa0TOslcg1VF9pGs4gdaCaDM36q1kr
	i50ZQtOPeHDhDdEd+rpEc4hJ1heTpSwtb/Ud0y4R2hHlGG3K3u8020U2aEwMDzy4
	BDuNrg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb965k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:07 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93909014c85so407495785a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593227; x=1798198027; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eB5P/9TnKpSJD8qalVjZqjOQ4qIM37CjDuM1hCQ01Cw=;
        b=O83LlvP5xqaFs4XPtcYGB9cw4yuA8cLOgAI7VoBKKjU1Bizybk1ZRh/KX1IZhnCwFf
         Jww0bHACRNmeXp4OAK0PTID9w08Dswsrw91HrgW4QJvAKec7VYFQOel2olxl8+Vk0N+R
         heDIdPn8AgNeJZ3WcGPvukeXQItrP3s3edBzFnBDTGw/oi253Ksye3T2p/Zo9tzkCA/s
         k8Ow0bGGIw5lxBX35vcyLydS5ytEJjxOdI8uWsLRWhvVESyXcZvFNlsIMw3pQgKKp2CE
         FcgYiEHMUtf1oG9yBIR2vkI0/jDE8jAxeoLMGtu2tjvY47do538tnZaovs6M+DW23SOg
         MpNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593227; x=1798198027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eB5P/9TnKpSJD8qalVjZqjOQ4qIM37CjDuM1hCQ01Cw=;
        b=Bmh2+zfFH4b6EcZsW+erSFvC8w+o9aPdSGfl6V5pgQjS/5/EEUPLhZTkxjvsz3VwTE
         LwmcLgX35X8DOsW20tV6YEuIhyu6GSYagwZHW4ZnpXP8lToR681FnEB+PYUrmsN35GLo
         oulUiOdc5lMrCMbE33PgJUUNrnI6VyfXUGyD3CpRf5NX+8qKfdjeT1Yq/NWsac5TRvsi
         3bf8BxK5h7vH8a36G2H5YLvuO76PXlvLvDOzEqpDoEZS3qk7K3naaVFMj3sScQya83Cf
         9KPlsaQa10j6nzMcEUf5IyHpThHAkb/CIZUk5wHEahDXTglBa9uhjKxy4JLfttqmfQ07
         GOAA==
X-Forwarded-Encrypted: i=1; AL+hErF/WboYsKqetiTg+v5QbzPmswIbKCM1T1ili/TDRlO4cSWYSCgmVA+PRDTRVnGB0H1YhR+NMDhwifKp998=@vger.kernel.org
X-Gm-Message-State: AB4q+uESdAowLqXfUHwMj2F8LYLI10De+7BfBgqJC4KeakqIhh4yaV2v
	DuqoKhxSNIx/nZb7un7+E4QalPlfhzaALVQEEJ56GG6APCGNggWMlNq71nKSlIr2U7z/NXnI6js
	Nj3z6w4GmSfSd0F5iHfuNYBgMFqqOVNRaeF2dc3gZtuRWUuIh8z86R9XIdG1vhYkNj9o=
X-Gm-Gg: AZFdTZd4lGibGMFnypE5WUE8U7GFc5E92e+M0Y+ZKYQ8iu3mAQKTd5bYK30DZJSjw8y
	5zdI8Q4ni6I1jW5m65K5rbWo+pAJEhZSJN00CWtkXwLDxXNP/zrGlwFyD9WxL1Wia4wzC2YDCWe
	R6av4ysybX22vLHpqDtVvwk+OYDnmOPmMOJWR4ooKI/oh/OWTL1Sog5H77M7K7ffYln4KoehkUy
	Gn2VrwFRlT7Sw+aMvLVS50ryE5s89AbndQb5i72TQB2s6PJ4+q3pCLwNSdaKsYIny/0YQIvWeVv
	GV24xQwRMDWFuaZAPHdn2Qy+iTvRuQwlHzw7XDZqc3E034+3ZmNJwZXaV750a3Tc21KT1xxR2/e
	TbClcrhJnW9HrFdWJZiQTZa+j5x16naYLFD6q9+6A20GslzSGEdoUlc+RAsuVr1MY+W1v6LvExL
	V98kYtHUcvI5Aqbm9HzGbuj8fr5EoRI98eIz11S/LcQwLmUUdaEaRDqEEp8ZrxyJYkgDezNxO/
X-Received: by 2002:a05:620a:4547:b0:947:b201:faba with SMTP id af79cd13be357-9504eb6128emr358043185a.66.1797593226702;
        Fri, 18 Dec 2026 03:27:06 -0800 (PST)
X-Received: by 2002:a05:620a:4547:b0:947:b201:faba with SMTP id af79cd13be357-9504eb6128emr358039685a.66.1797593226221;
        Fri, 18 Dec 2026 03:27:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de496873sm18542761fa.15.2026.12.18.03.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:26:43 +0200
Subject: [PATCH 02/11] media: iris: add VPU ops for the AR50 cores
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
Message-Id: <20261218-iris-sc7180-v1-2-2600d5dd35b2@oss.qualcomm.com>
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10876;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=HWwOwOPrbmFUYhkHgoNEUAT/XjbI0hc6r63dBZGlVvI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJRh+W+2+sBYlFArx752ZaNUTboGTHYXsP95UA
 wxT9F89nBOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUYfgAKCRCLPIo+Aiko
 1a+IB/4gSfhNvzrWaAIaK0HcjqWaO1h5T/dqlEzPrGDtFFu4N1ae5m1XNJ3NRYInM+HxsLEmD06
 nrzu5iYVH1TAnB6jn79jrWL0Gicc9mC6+7FXr4DZbaKjUL7NGoKzgxpKHY2Y/rq/VlPaa4Lton2
 N2MWSRLFoY+xhS1a+pAH9mIPWz5HQX245HmqzRqj9ImBc35EDi/Q7Xyw3W2K6B48uj2GsV/EsJ2
 j4rrS7IbHurXgKOlFr3bAsBOULCYlxGbxxlhabWgjyv6HhwrUz9Cdf0jvix1pNOG1fIvhOxxrPV
 nSBJe3rOVUqBgw562dKSF+wZ5PuoeAzpLQ6hhNYPTh/Lhj/W
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: hQvJgrEb43lnAqS1Pc_HM_4GRNBYJa7N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfXzusClJaO9PlX
 PXvP8z7AbwUqtGU2yv3DTXA13lrtFXAfzihgN197z3nPEm1F/7OVCHR8VA9P6zp0+BFL/qy8zcG
 XUKJ0aApfmKKG1LbzFoFnJP1qCiC+AM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfXz2uWwnLRfbCq
 4ukGSyj4a7GwA/c6EgXzEVFMuyeMjxssPPv3RhdL+ISbKF5dcJKflJQqYTDkgiYr1IMnUtjAf47
 1OKHSWgf4+cta2gr0qnziuTL8c1jJV8fdS8FLW61k5tktmLaS1BloigMOvyXV9vWSqTBPEFu/YM
 96qdnwAgiLV3vu/e+0snL+/97w7actr1YjuF8Uu0yRh8sSpQVyI4yaM4cju8xON/f3c63DTy7hL
 nnrQdvl5AblV2djkwnTiTm5BV/VWrBOfLrnE/bFAMaQQog8M6u87w7t9Dia1LHyZaPM3b2fTK9a
 dyYHDsaS3ea4bMDITwk44h6EihkxJsDoHYw/+/GONdxyb9LglDYQ0HwEKqn0WjbNZMqJ3K4WK+i
 oXnWg1MoGSGYLu79aVxV3HI1SZP0auLm2j1frB5DvsHRAGGX6hcitVpzB0H+T1hN3mDC6/xX4IC
 n4lQZ01Jhh3fOFv/5Zw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25188b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=1x7hae6qS339l9ySpH0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: hQvJgrEb43lnAqS1Pc_HM_4GRNBYJa7N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180045

SDM845, SC7180 and QCS615 have the AR50 video core, handled so far by the
Venus driver. Unlike AR50_LITE and the Iris cores it uses the older
register layout (CPU_CS at 0xd2000, wrapper at 0xe0000, no AON and TZ
wrapper blocks), raises the host interrupt through CPU_IC, needs the
wrapper interrupt to be cleared explicitly and has no NoC low power
handshake; the CPU AXI port is halted on power off instead.

Add VPU ops implementing these sequences.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/Makefile          |   1 +
 drivers/media/platform/qcom/iris/iris_vpu_ar50.c   | 276 +++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_vpu_common.h |   1 +
 3 files changed, 278 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/Makefile b/drivers/media/platform/qcom/iris/Makefile
index bbd1f724963e..2533fd461eb6 100644
--- a/drivers/media/platform/qcom/iris/Makefile
+++ b/drivers/media/platform/qcom/iris/Makefile
@@ -27,6 +27,7 @@ qcom-iris-objs += iris_buffer.o \
              iris_vpu2.o \
              iris_vpu3x.o \
              iris_vpu4x.o \
+             iris_vpu_ar50.o \
              iris_vpu_ar50lt.o \
              iris_vpu_buffer.o \
              iris_vpu_common.o \
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_ar50.c b/drivers/media/platform/qcom/iris/iris_vpu_ar50.c
new file mode 100644
index 000000000000..301cc6b8a02a
--- /dev/null
+++ b/drivers/media/platform/qcom/iris/iris_vpu_ar50.c
@@ -0,0 +1,276 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/bits.h>
+#include <linux/iopoll.h>
+#include <linux/pm_domain.h>
+#include <linux/reset.h>
+
+#include "iris_core.h"
+#include "iris_instance.h"
+#include "iris_vpu_common.h"
+
+#define CPU_CS_BASE_AR50			0xd2000
+#define CPU_CS_A2HSOFTINTCLR_AR50		(CPU_CS_BASE_AR50 + 0x1c)
+#define CTRL_INIT_AR50				(CPU_CS_BASE_AR50 + 0x48)
+#define CTRL_STATUS_AR50			(CPU_CS_BASE_AR50 + 0x4c)
+#define QTBL_INFO_AR50				(CPU_CS_BASE_AR50 + 0x50)
+#define QTBL_ADDR_AR50				(CPU_CS_BASE_AR50 + 0x54)
+#define SFR_ADDR_AR50				(CPU_CS_BASE_AR50 + 0x5c)
+#define UC_REGION_ADDR_AR50			(CPU_CS_BASE_AR50 + 0x64)
+#define UC_REGION_SIZE_AR50			(CPU_CS_BASE_AR50 + 0x68)
+
+#define CTRL_INIT_IDLE_MSG_BMSK			BIT(30)
+#define CTRL_ERROR_STATUS__M			0xfe
+#define CTRL_STATUS_PC_READY			BIT(8)
+#define QTBL_ENABLE				BIT(0)
+
+#define CPU_IC_SOFTINT_AR50			0xdf018
+#define CPU_IC_SOFTINT_H2A_AR50			BIT(15)
+
+#define WRAPPER_INTR_STATUS_AR50		0xe000c
+#define WRAPPER_INTR_STATUS_A2H_BMSK		BIT(2)
+#define WRAPPER_INTR_MASK_AR50			0xe0010
+#define WRAPPER_INTR_MASK_A2HCPU_BMSK		BIT(2)
+#define WRAPPER_INTR_MASK_A2HWD_BMSK		BIT(4)
+#define WRAPPER_INTR_CLEAR_AR50			0xe0014
+
+#define WRAPPER_CPU_AXI_HALT_AR50		0xe2008
+#define WRAPPER_CPU_AXI_HALT			BIT(16)
+#define WRAPPER_CPU_AXI_HALT_STATUS_AR50	0xe200c
+#define WRAPPER_CPU_AXI_HALT_STATUS_IDLE	BIT(24)
+#define WRAPPER_CPU_STATUS_AR50			0xe2014
+#define WRAPPER_CPU_STATUS_WFI			BIT(0)
+
+static void iris_vpu_ar50_setup_ucregion(struct iris_core *core)
+{
+	u32 queue_size, uc_size;
+
+	queue_size = ALIGN(sizeof(struct iris_hfi_queue_table_header) +
+			   (IFACEQ_QUEUE_SIZE * IFACEQ_NUMQ), SZ_4K);
+	uc_size = ALIGN(SFR_SIZE + queue_size, SZ_1M);
+
+	writel((u32)core->iface_q_table_daddr, core->reg_base + UC_REGION_ADDR_AR50);
+	writel(uc_size, core->reg_base + UC_REGION_SIZE_AR50);
+	writel((u32)core->iface_q_table_daddr, core->reg_base + QTBL_ADDR_AR50);
+	writel(QTBL_ENABLE, core->reg_base + QTBL_INFO_AR50);
+
+	if (core->sfr_daddr)
+		writel((u32)core->sfr_daddr, core->reg_base + SFR_ADDR_AR50);
+}
+
+static int iris_vpu_ar50_start_cpu(struct iris_core *core)
+{
+	u32 ctrl_status = 0, count = 0, max_tries = 1000;
+
+	writel(BIT(0), core->reg_base + CTRL_INIT_AR50);
+
+	while (!ctrl_status && count < max_tries) {
+		ctrl_status = readl(core->reg_base + CTRL_STATUS_AR50);
+		if ((ctrl_status & CTRL_ERROR_STATUS__M) == 0x4) {
+			dev_err(core->dev, "invalid setting for uc_region\n");
+			return -EINVAL;
+		}
+
+		usleep_range(50, 100);
+		count++;
+	}
+
+	if (count >= max_tries) {
+		dev_err(core->dev, "error booting up iris firmware\n");
+		return -ETIME;
+	}
+
+	return 0;
+}
+
+static int iris_vpu_ar50_boot_firmware(struct iris_core *core)
+{
+	iris_vpu_ar50_setup_ucregion(core);
+
+	return iris_vpu_ar50_start_cpu(core);
+}
+
+static void iris_vpu_ar50_raise_interrupt(struct iris_core *core)
+{
+	writel(CPU_IC_SOFTINT_H2A_AR50, core->reg_base + CPU_IC_SOFTINT_AR50);
+}
+
+static void iris_vpu_ar50_clear_interrupt(struct iris_core *core)
+{
+	u32 wd_intr_mask = core->iris_platform_data->wd_intr_mask;
+	u32 intr_status, mask;
+
+	intr_status = readl(core->reg_base + WRAPPER_INTR_STATUS_AR50);
+	mask = WRAPPER_INTR_STATUS_A2H_BMSK | wd_intr_mask | CTRL_INIT_IDLE_MSG_BMSK;
+
+	if (intr_status & mask)
+		core->intr_status |= intr_status;
+
+	writel(BIT(0), core->reg_base + CPU_CS_A2HSOFTINTCLR_AR50);
+	writel(intr_status, core->reg_base + WRAPPER_INTR_CLEAR_AR50);
+}
+
+static int iris_vpu_ar50_prepare_pc(struct iris_core *core)
+{
+	u32 ctrl_status, wfi_status, val;
+	int ret;
+
+	ctrl_status = readl(core->reg_base + CTRL_STATUS_AR50);
+	if (ctrl_status & CTRL_STATUS_PC_READY)
+		return 0;
+
+	wfi_status = readl(core->reg_base + WRAPPER_CPU_STATUS_AR50) & WRAPPER_CPU_STATUS_WFI;
+	if (!wfi_status || !(ctrl_status & CTRL_INIT_IDLE_MSG_BMSK))
+		goto skip_power_off;
+
+	ret = core->hfi_sys_ops->sys_pc_prep(core);
+	if (ret)
+		goto skip_power_off;
+
+	ret = readl_poll_timeout(core->reg_base + CTRL_STATUS_AR50, val,
+				 val & CTRL_STATUS_PC_READY, 250, 2500);
+	if (ret)
+		goto skip_power_off;
+
+	ret = readl_poll_timeout(core->reg_base + WRAPPER_CPU_STATUS_AR50, val,
+				 val & WRAPPER_CPU_STATUS_WFI, 250, 2500);
+	if (ret)
+		goto skip_power_off;
+
+	return 0;
+
+skip_power_off:
+	dev_err(core->dev, "skip power collapse, wfi=%#x, ctrl=%#x\n",
+		readl(core->reg_base + WRAPPER_CPU_STATUS_AR50),
+		readl(core->reg_base + CTRL_STATUS_AR50));
+
+	return -EAGAIN;
+}
+
+static void iris_vpu_ar50_interrupt_init(struct iris_core *core)
+{
+	u32 mask_val;
+
+	mask_val = readl(core->reg_base + WRAPPER_INTR_MASK_AR50);
+	mask_val &= ~(WRAPPER_INTR_MASK_A2HWD_BMSK | WRAPPER_INTR_MASK_A2HCPU_BMSK);
+	writel(mask_val, core->reg_base + WRAPPER_INTR_MASK_AR50);
+}
+
+static void iris_vpu_ar50_set_preset_registers(struct iris_core *core)
+{
+}
+
+static int iris_vpu_ar50_power_on_controller(struct iris_core *core)
+{
+	u32 rst_tbl_size = core->iris_platform_data->clk_rst_tbl_size;
+	int ret;
+
+	ret = iris_enable_power_domains(core, core->pmdomain_tbl->pd_devs[IRIS_CTRL_POWER_DOMAIN]);
+	if (ret)
+		return ret;
+
+	ret = reset_control_bulk_reset(rst_tbl_size, core->resets);
+	if (ret)
+		goto err_disable_power;
+
+	ret = iris_prepare_enable_clock(core, IRIS_CTRL_CLK);
+	if (ret)
+		goto err_disable_power;
+
+	ret = iris_prepare_enable_clock(core, IRIS_AHB_CLK);
+	if (ret)
+		goto err_disable_ctrl_clock;
+
+	ret = iris_prepare_enable_clock(core, IRIS_AXI_CLK);
+	if (ret)
+		goto err_disable_ahb_clock;
+
+	return 0;
+
+err_disable_ahb_clock:
+	iris_disable_unprepare_clock(core, IRIS_AHB_CLK);
+err_disable_ctrl_clock:
+	iris_disable_unprepare_clock(core, IRIS_CTRL_CLK);
+err_disable_power:
+	iris_disable_power_domains(core, core->pmdomain_tbl->pd_devs[IRIS_CTRL_POWER_DOMAIN]);
+
+	return ret;
+}
+
+static int iris_vpu_ar50_power_off_controller(struct iris_core *core)
+{
+	u32 val;
+	int ret;
+
+	writel(readl(core->reg_base + WRAPPER_CPU_AXI_HALT_AR50) | WRAPPER_CPU_AXI_HALT,
+	       core->reg_base + WRAPPER_CPU_AXI_HALT_AR50);
+
+	ret = readl_poll_timeout(core->reg_base + WRAPPER_CPU_AXI_HALT_STATUS_AR50, val,
+				 val & WRAPPER_CPU_AXI_HALT_STATUS_IDLE, 200, 2000);
+	if (ret)
+		dev_err(core->dev, "AXI bus port halt timeout\n");
+
+	iris_disable_unprepare_clock(core, IRIS_AXI_CLK);
+	iris_disable_unprepare_clock(core, IRIS_AHB_CLK);
+	iris_disable_unprepare_clock(core, IRIS_CTRL_CLK);
+	iris_disable_power_domains(core, core->pmdomain_tbl->pd_devs[IRIS_CTRL_POWER_DOMAIN]);
+
+	return 0;
+}
+
+static int iris_vpu_ar50_power_on_hw(struct iris_core *core)
+{
+	int ret;
+
+	ret = iris_enable_power_domains(core, core->pmdomain_tbl->pd_devs[IRIS_HW_POWER_DOMAIN]);
+	if (ret)
+		return ret;
+
+	ret = iris_prepare_enable_clock(core, IRIS_HW_CLK);
+	if (ret)
+		goto err_disable_power;
+
+	ret = iris_prepare_enable_clock(core, IRIS_HW_AHB_CLK);
+	if (ret)
+		goto err_disable_hw_clock;
+
+	return 0;
+
+err_disable_hw_clock:
+	iris_disable_unprepare_clock(core, IRIS_HW_CLK);
+err_disable_power:
+	iris_disable_power_domains(core, core->pmdomain_tbl->pd_devs[IRIS_HW_POWER_DOMAIN]);
+
+	return ret;
+}
+
+static void iris_vpu_ar50_power_off_hw(struct iris_core *core)
+{
+	dev_pm_genpd_set_hwmode(core->pmdomain_tbl->pd_devs[IRIS_HW_POWER_DOMAIN], false);
+	iris_disable_unprepare_clock(core, IRIS_HW_AHB_CLK);
+	iris_disable_unprepare_clock(core, IRIS_HW_CLK);
+	iris_disable_power_domains(core, core->pmdomain_tbl->pd_devs[IRIS_HW_POWER_DOMAIN]);
+}
+
+static int iris_vpu_ar50_set_hwmode(struct iris_core *core)
+{
+	return dev_pm_genpd_set_hwmode(core->pmdomain_tbl->pd_devs[IRIS_HW_POWER_DOMAIN], true);
+}
+
+const struct vpu_ops iris_vpu_ar50_ops = {
+	.power_off_hw = iris_vpu_ar50_power_off_hw,
+	.power_on_hw = iris_vpu_ar50_power_on_hw,
+	.power_off_controller = iris_vpu_ar50_power_off_controller,
+	.power_on_controller = iris_vpu_ar50_power_on_controller,
+	.calc_freq = iris_vpu2_calculate_frequency,
+	.set_hwmode = iris_vpu_ar50_set_hwmode,
+	.set_preset_registers = iris_vpu_ar50_set_preset_registers,
+	.interrupt_init = iris_vpu_ar50_interrupt_init,
+	.boot_firmware = iris_vpu_ar50_boot_firmware,
+	.raise_interrupt = iris_vpu_ar50_raise_interrupt,
+	.clear_interrupt = iris_vpu_ar50_clear_interrupt,
+	.prepare_pc = iris_vpu_ar50_prepare_pc,
+};
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.h b/drivers/media/platform/qcom/iris/iris_vpu_common.h
index bf3ac772abf7..0e5acc3e189d 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.h
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.h
@@ -13,6 +13,7 @@ extern const struct vpu_ops iris_vpu3_ops;
 extern const struct vpu_ops iris_vpu33_ops;
 extern const struct vpu_ops iris_vpu35_ops;
 extern const struct vpu_ops iris_vpu4x_ops;
+extern const struct vpu_ops iris_vpu_ar50_ops;
 extern const struct vpu_ops iris_vpu_ar50lt_ops;
 
 struct vpu_ops {

-- 
2.47.3

