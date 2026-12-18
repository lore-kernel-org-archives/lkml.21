Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594953;
	b=E45t933MwA86QrkdOgoh4B9I3VVx1rDrp2Mid0URGjriK916GFInXrfl8B1lDgIbGxW+
	 BY/pOqPgc4qzpiM/3UYXURV1HiMUyAnSSkyU+h/And4YDKPea3EcWgRxyh821gSuKSynb
	 tg7oR3FlT7uUJzdmSRfq/vXEYYUKCWWxTLI9MLjmFw2e8XbU7O9MwIC7U0e65gcdcQKI8
	 tZhM6tLFHxPRZBHk3kvR2ddqtj2WzJi2InDaFjTdBbSYRtgKmWyBJ2iEuJu5OxPRPiV+9
	 eq9LK2vU+nSGxwdkgmbqBe2SErfngMifaZzJip2W62IHxM5/Ae/9T4PPtmESwVJNHgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JWmhdtGVUKRXNKllSOg+EfBfsNiecELDIrdRa39Hw5Y=;
	b=FHoPzDxvTsARMeldGPGI51mP3VzbskegwiGTnokf0bbWCyiu5L/SfUTxKwUwttl5TvyF
	 S3ZLQjMB1q+KnTeJHvWoVCsCjRkInHL9a87OjTRi+CPxV/2aI505ySlqMtJcGXDtYKWGt
	 z7pS+fO3paxYrc7V8rFOlg/FNv2+YCrFmJfiG/DAqd/NYdDzpJuJ0I9tlXFYJaxG+8V+w
	 /lEuevpY2rdPVTrL8lryoxBHR110/k5hT6LQ42aP91elVVExiC64YOBwJ2rKZx/jiStZn
	 4Vb3BR667GgX0eLjpJSHMXC/j6oezyqK4ZxjhoTRKkPwXkM85GzSc9ojcXyk+1HDDkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BUNW3H3b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KzG8D1O5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9080606A33D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9080606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BUNW3H3b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KzG8D1O5
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsjn2075060
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:55:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JWmhdtGVUKRXNKllSOg+EfBfsNiecELDIrdRa39Hw5Y=; b=BUNW3H3bp/Jt4o+X
	BgY3iikA9+faY8pB7cBs23pr7hwovvsGjILFbl664jNuxQt2dqenwtmIpujII9Fo
	m+jFfA2/3ilfATBRavT5vQA9DJMub8EyVx28ttooSFNM1hoGLi8nF8OCMydeFItV
	ih0LI8vQc0SA3HwboDBZ3VtqhzaIbZXzwV0aGIAEjIV6zo1liBy6OHPM/qrYa9YR
	Qbiqo5mgmAfeNfzQqASdg2D62Gu6QT7TB8PLyqTflXjkOKL7L3TVDnrwLErFvJKy
	YNq0zUfFhgu2rzJQj44qUC1JR/XYDz4s7oWnMBKUno6yGVUgwUfbyNJJVzBjIBD+
	EopxGQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a67h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:55:51 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e09c4d687so334135685a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594951; x=1798199751; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JWmhdtGVUKRXNKllSOg+EfBfsNiecELDIrdRa39Hw5Y=;
        b=KzG8D1O5FM9Tmuol2CmnWmcHzVPZCEg4yr3EgIxBEQ0ujjygSTXk7b34IIZ0U4gw5r
         sM3cgUg/hBOrsM8uYUVhPyN6RJ0CFdlsbHq5xcSxNX1MMpNhq67Z/tW1AibKMlxrs+zK
         d/GMahsDsFD4Jm31juM6DhRb6wYcCZF44Jh3xKuI4R1sZ2G0EAwI6WREQxURD32smaOc
         7iSjTen6GQHqOFtvcCYKWL9OgTuEraU3OtL01EcqCrhhWPH9XAYn+2W3C5uIVgnkvuPT
         vxIqZgDLOdvbQWyI5H3e6JEFBhv+Z6+boDcj4yPjWBECbRyvExF5bWEhm0WwKucuTP5/
         5k1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594951; x=1798199751;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JWmhdtGVUKRXNKllSOg+EfBfsNiecELDIrdRa39Hw5Y=;
        b=iD9caldOce1qA22iCMa5XWmdotb6Thpd+TBBz8oMLWoGrafcdPR1L9ZXMCRGEzAHKU
         XFs4QHIpQpN/dtmGGdHBMa11aY130QMYq6diyHoqXDdYHBTKNdOAr7VXOdRFvC7/nUbm
         E3FO1DZqyfAG5ZVBfpEZiljzxxEpEz7TmUUkfmePek2hF5mskfR5eTfza2+3PoWdSVXh
         eoY6L6aUk9S+mx/PgSWKRiP4gYt0bW1PgU71MEyB7iwHXoUMvrH5mIUBOtRomuLLUiVe
         YKmpDIBHx3tK7FPDnzdJMUiyZxpgul2/H2E9QwQX4Tb+dVIztlPKopS8zbQbjBmWmThW
         BZwQ==
X-Forwarded-Encrypted: i=1; AL+hErEPcwCkF97JGfS3LBpEQemMcqRZZRkDyhtB4w0ZMDOMKZS5Np/HffoJr4bnEFV5EZEHjrQIhR1GtOD4Mc8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNCeEFNLpG+JNv1Ev3oK6cXdfSvtTVUkNmBCFXrG4WfPXtc1iK
	3q+OT+iJUHy0ujexQ/ZBvgoexahIwrMNqK7tdv5oMt5wqbw8zwlmz2XyEDipiuScs2VMjNDPY8q
	sSY07ku4OVrPtTQa3Abw7RWhDG3ojlvFJjljwYddlbKzKuJph8Z6jzEraNENZT7L8QhY=
X-Gm-Gg: AZFdTZf1RrRjdrCtMq30KTxZbnjRmaMxsMJCiS12ts9SyHZafQSzbwOt/qenOU1LGay
	lyaDW/uDw13D8O2CHfC+9ir+C8/4jfJJbnIWN7+B3w6Rn3mlj6DlBKsJqxrGHSUX9v7nNMcyhQQ
	tKemJ/lhIrMPbG6O2vy1hQG+Q4YA2oWgX8cClAHoajCKdw8t2th+WHpdKHL1uX/HiscxGpuZFJx
	TzEylkN0T5WvuIOfyFhsIntcJ7aAPkcZH0+I/fi1LRexi+BRkOtodBVoR710kNPvukXsu517+W0
	crvtcFi//D+f2KE2XTqyloDxR93jrLCwABuk4A6RL66HL3+KjYb+BWcs0QLjY7oOWNEe9Fov0Zx
	QIJ0MhIF/08YeMcfteURfzT5b/eqgqM6+rIpdWZfYYYP+7kHRjNqSsyD9J3i3FShY/g0TKiWpuq
	WAH0h9CtnlsSS5/I/sofwAhggK/SZJoQQm8GpCVZdnbtslMYlPsAXmuwu6/vbeoZd88ZehBX6i
X-Received: by 2002:a05:620a:178c:b0:94c:91de:9070 with SMTP id af79cd13be357-94f11c0f812mr983411485a.43.1797594950746;
        Fri, 18 Dec 2026 03:55:50 -0800 (PST)
X-Received: by 2002:a05:620a:178c:b0:94c:91de:9070 with SMTP id af79cd13be357-94f11c0f812mr983407685a.43.1797594950079;
        Fri, 18 Dec 2026 03:55:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:48 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:26 +0200
Subject: [PATCH v2 03/26] media: iris: keep returned Gen2 DPBs until the
 next keyframe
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
Message-Id: <20261218-iris-gen1-fixes-v2-3-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7923;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5QIXiJ8KiWo6bCZythi8FY1FXqh5Z7FTJ32neV3dbsE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR8yZlw4VRuz7CfiynmcA8SOWyncLQVZXBd68
 fST/384m/uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfMgAKCRCLPIo+Aiko
 1a3UB/wP15isWEaxbtjKzQfMW022Jz1H38mTlUoih9fW4iiAZyuaOKowdTBvdpb+RPcuURLUFRw
 K8KEiqVQPY6ly5c+VH39PNwT6RHHVu/7YRk63DVQyPi/a7HyvgD85cEq9jhpZXHFxsCVPF9iPmZ
 4S25zH3yUTnVwyeFlQGnNsRzCS11e66lIuvIhK0pyKwSBgd4/itSv0UoZkV6jUeaf8cSJ16bx1O
 cuSmH+JzixVj1iyqFJQncHEnjAksedBOKHRnsI2uV1kO0mNKLiY50fp8+LPcbU/yi6oMss3Q0XY
 NIbmgeq9sD4aCdzx13pvLZR6RIVju9FMF4iEqBsun9Lyvo2w
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX18mtOkopr63y
 fJ6ynTr3N6qh4OUS450SEZ5lYkfAl3Sbv4Us2nzK1qNEs/yBGLzsUkPTFmlw/jXh/oHtAC69m+f
 ByMCtN38Eoqt5mkOVrbNOWBGf0+B9VXg4Fgrimbiokn55uIUAceRigoqqnE5kXJvHwx/d8on5pi
 Di2s6U7gNEU4kDJWZjTkaM4UBqqcEv0auuaieSD00ni9JqOLlbfTUt1PX2+jWE4bCUGNRDaQ5CF
 cOQWkiTuM2CqlCQfBzrMblSe+cFbuaQTc+LMCEfbrRxx/yYom8mnECqLajgV5hApTd3lMk1Dj4Z
 sbn+/Ty9CtlERa+FrrAAOyrkYAD3yjlel/zia/TCqEkofB4yIFZ3ch3E/4ZPj7kiJC1k0smlW6F
 BIUz+csLtgG2BJ687WR7qZy/p/uL72dnROqVNXA3hCTOjbrXgR4Q5E7+fPGhzhAqB+ZxaA6D4bW
 iJrnfn7pFyeSffsy3Ag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX087sgqSvRbRv
 KE0yNnBMaIkkY465mfjlakD161M+gZxVFJn608kjCllMrnQz2IvXuvBJ6ZCXxxkuxMKLQQXCyaO
 E8I+4ho4eKs+uU1jMe8U/Irc55oeQ48=
X-Proofpoint-ORIG-GUID: UCB6ogGCqIiX7ef6txbBrn_Iq-WNUe04
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b251f47 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=l5DN6RYPu7bbL0RtANIA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: UCB6ogGCqIiX7ef6txbBrn_Iq-WNUe04
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

When the raw port of a Gen2 decoder is stopped for a resolution change,
the firmware returns all DPBs and the driver frees and unmaps them right
away. The firmware has not finished with them though: a VP9 frame after
a resize may predict from the references at the old resolution, so the
firmware reads the old DPBs after the new ones are queued. On Agatti
this hits an SMMU fault, the firmware watchdog fires, and the following
sessions fail with it. Every vp90-2-14-resize vector triggers it.

DPBs the driver asked to release come back with RELEASE_DONE set and can
go at once. The firmware gives no such signal for the others: it rejects
a release request for a buffer it has already returned. Park them on a
per-instance list instead, and free them once the firmware has decoded a
frame that resets all references (an IDR, CRA or BLA picture, which is
also how it reports a VP9 keyframe), once the bitstream port has been
stopped, or after the firmware has closed the session. Cap the list, so
that a client restarting the capture queue over and over can't grow it
without bound.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c      | 21 +++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_buffer.h      |  2 ++
 .../platform/qcom/iris/iris_hfi_gen2_command.c      |  8 +++++++-
 .../platform/qcom/iris/iris_hfi_gen2_response.c     | 10 ++++++++++
 drivers/media/platform/qcom/iris/iris_instance.h    |  2 ++
 drivers/media/platform/qcom/iris/iris_vidc.c        |  1 +
 6 files changed, 43 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1177..3587626f97ae 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -11,6 +11,8 @@
 #include "iris_power.h"
 #include "iris_vpu_buffer.h"
 
+#define IRIS_MAX_RETIRED_DPBS		(2 * VIDEO_MAX_FRAME)
+
 #define PIXELS_4K 4096
 #define MAX_WIDTH 4096
 #define MAX_HEIGHT 2304
@@ -658,6 +660,23 @@ void iris_destroy_internal_buffer(struct iris_inst *inst, struct iris_buffer *bu
 	kfree(buffer);
 }
 
+void iris_retire_dpb(struct iris_inst *inst, struct iris_buffer *buffer)
+{
+	list_move_tail(&buffer->list, &inst->retired_dpbs);
+
+	if (list_count_nodes(&inst->retired_dpbs) > IRIS_MAX_RETIRED_DPBS)
+		iris_destroy_internal_buffer(inst, list_first_entry(&inst->retired_dpbs,
+								    struct iris_buffer, list));
+}
+
+void iris_free_retired_dpbs(struct iris_inst *inst)
+{
+	struct iris_buffer *buf, *next;
+
+	list_for_each_entry_safe(buf, next, &inst->retired_dpbs, list)
+		iris_destroy_internal_buffer(inst, buf);
+}
+
 static int iris_destroy_internal_buffers(struct iris_inst *inst, u32 plane, bool force)
 {
 	struct iris_buffer *buf, *next;
@@ -690,6 +709,8 @@ static int iris_destroy_internal_buffers(struct iris_inst *inst, u32 plane, bool
 
 		list_for_each_entry_safe(buf, next, &buffers->list, list)
 			iris_destroy_internal_buffer(inst, buf);
+
+		iris_free_retired_dpbs(inst);
 	}
 
 	return 0;
diff --git a/drivers/media/platform/qcom/iris/iris_buffer.h b/drivers/media/platform/qcom/iris/iris_buffer.h
index ab8e5d953101..47bc8cf225f2 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_buffer.h
@@ -113,6 +113,8 @@ int iris_create_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_queue_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_queue_internal_deferred_buffers(struct iris_inst *inst, enum iris_buffer_type buffer_type);
 void iris_destroy_internal_buffer(struct iris_inst *inst, struct iris_buffer *buffer);
+void iris_retire_dpb(struct iris_inst *inst, struct iris_buffer *buffer);
+void iris_free_retired_dpbs(struct iris_inst *inst);
 int iris_destroy_all_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_destroy_dequeued_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_alloc_and_queue_persist_bufs(struct iris_inst *inst, enum iris_buffer_type buf_type);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 73c705e562e1..31f242411d64 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -1155,7 +1155,13 @@ static int iris_hfi_gen2_session_stop(struct iris_inst *inst, u32 plane)
 	if (ret)
 		return ret;
 
-	return iris_wait_for_session_response(inst, false);
+	ret = iris_wait_for_session_response(inst, false);
+
+	if (!ret && inst->state != IRIS_INST_ERROR &&
+	    (V4L2_TYPE_IS_OUTPUT(plane) || inst->state == IRIS_INST_OUTPUT_STREAMING))
+		iris_free_retired_dpbs(inst);
+
+	return ret;
 }
 
 static int iris_hfi_gen2_session_pause(struct iris_inst *inst, u32 plane)
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index e836628f4fec..ce353dc11d72 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -390,6 +390,11 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 
 	buf->flags = iris_hfi_gen2_get_driver_buffer_flags(inst, hfi_buffer->flags);
 
+	if (!(buf->flags & V4L2_BUF_FLAG_ERROR) &&
+	    to_iris_inst_hfi_gen2(inst)->hfi_frame_info.picture_type &
+	    (HFI_GEN2_PICTURE_IDR | HFI_GEN2_PICTURE_CRA | HFI_GEN2_PICTURE_BLA))
+		iris_free_retired_dpbs(inst);
+
 	if (!buf->data_size && inst->state == IRIS_INST_STREAMING &&
 	    !(hfi_buffer->flags & HFI_BUF_FW_FLAG_LAST)) {
 		buf->flags |= V4L2_BUF_FLAG_ERROR;
@@ -447,6 +452,11 @@ static int iris_hfi_gen2_handle_release_internal_buffer(struct iris_inst *inst,
 
 	buf->attr &= ~BUF_ATTR_QUEUED;
 
+	if (buf_type == BUF_DPB && !(buffer->flags & HFI_BUF_FW_FLAG_RELEASE_DONE)) {
+		iris_retire_dpb(inst, buf);
+		return 0;
+	}
+
 	iris_destroy_internal_buffer(inst, buf);
 
 	return 0;
diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
index 92c05dc6a152..b1492960d2d4 100644
--- a/drivers/media/platform/qcom/iris/iris_instance.h
+++ b/drivers/media/platform/qcom/iris/iris_instance.h
@@ -41,6 +41,7 @@ struct iris_hfi_session_ops;
  * @flush_responses_pending: counter to track number of pending flush responses
  * @fw_caps: array of supported instance firmware capabilities
  * @buffers: array of different iris buffers
+ * @retired_dpbs: DPBs returned by the firmware that it may still read as references
  * @fw_min_count: minimnum count of buffers needed by fw
  * @state: instance state
  * @sub_state: instance sub state
@@ -92,6 +93,7 @@ struct iris_inst {
 	u32				flush_responses_pending;
 	struct platform_inst_fw_cap	fw_caps[INST_FW_CAP_MAX];
 	struct iris_buffers		buffers[BUF_TYPE_MAX];
+	struct list_head		retired_dpbs;
 	u32				fw_min_count;
 	enum iris_inst_state		state;
 	enum iris_inst_sub_state	sub_state;
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index 0101983c4505..0ba96a86cba4 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -198,6 +198,7 @@ int iris_open(struct file *filp)
 	INIT_LIST_HEAD(&inst->buffers[BUF_SCRATCH_2].list);
 	INIT_LIST_HEAD(&inst->buffers[BUF_VPSS].list);
 	INIT_LIST_HEAD(&inst->buffers[BUF_PARTIAL].list);
+	INIT_LIST_HEAD(&inst->retired_dpbs);
 	init_completion(&inst->completion);
 	init_completion(&inst->flush_completion);
 

-- 
2.47.3

