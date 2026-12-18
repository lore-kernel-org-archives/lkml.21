Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594958;
	b=0/HkpCpml5ogAr+K+9Bdmut4naRJZ4jTHwHFcK34joiN6694h8fxehyVw+8aNPeHOO5b
	 Fz86FEduoSA1RVKRmpS02eUANqZ2T7vQYn46LWfM0NUD1EjiynV2CnibUj97cPytshjso
	 7RbUiaCOE616nwTCctjnblAIz7hXtVHZViyLG1GU8kxqCkwzEU/LNWk23fTyXiTIvhKiJ
	 LCQxj1zhXDe9pBOx826U5hlEJ9q9KC4h01XixcnTJCFY6Rl5GIH+rzc29tN2TG3ilMvS8
	 wwOUpeQN0TAAO6mR1C85O79dO6qNC7sQ8SOQ7gzZakudapJSBOm8cgGaEOKN0TcMtlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594958;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LY73gr40fs7A0/OZDFi4ooBsmh9zzh7SCcvdM22WlRg=;
	b=LYlAveKukru3U+7+AkwiKTMH6NDISvBR4rG0rsl0ZF2NUK+nvnc7DBd+mQqiN+xH9T30
	 D92iLHnposJ1mQ2J13bdgJuKBECE3yjcBR4Eh6loxEWVp3Dcvjkf9SkevqIkuc0RgcNTB
	 9IMeY4SPt+r9ufXZYlLu8juJUWvUyPTjBfIm/hXqzXBnY4iOB53WJtgWskSS6y5tzFn+B
	 xRcFCzgdxdijbsz66dQsMf+OcX+qZD4QXCQ0mHpnkn74IEN7dL0JiA6Ob3DXjIZeth7yG
	 nb/gbdsWAhEWsNge7yTHRXhEh9RC05ly5I769hHXo7AqyNIoN87VWrqxU/LVfajjkDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P63tdr7p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oey53Mql;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D90606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D90606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P63tdr7p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oey53Mql
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfvh51523930
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:55:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LY73gr40fs7A0/OZDFi4ooBsmh9zzh7SCcvdM22WlRg=; b=P63tdr7pSF3ik2sZ
	J6LH8XywA6sbKvhbNyw5BTzp1DJR3OHSSkpGM0K9oTng5CFIOKTXvHBj67hSj3Mk
	cRPkB6x+FW+U64vbmZ3niHmkHSe2WC7ailqTJ3gjPlEsCA0wlhXjkHncGMCqm1M8
	ArvlZPgfRUsneoSKQzp6ULq6SZjtrhHQxyp6mnAuBdyNbjF2ibpDOM/2lCbRhD+9
	6aNIoCoWvTQSm1sDdXz/nLT23x6RotL59cvxe6WGX7RUamM2h4baTrxOyHFOxgkD
	QHznPErcIfPMySnwSdhnTomu1Rp18jx+pQ696eQhnzkZHr1pYW068z+0Zu62He2O
	UvgtBA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hug8q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:55:56 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9308eafb465so510946185a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594956; x=1798199756; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LY73gr40fs7A0/OZDFi4ooBsmh9zzh7SCcvdM22WlRg=;
        b=Oey53MqlYvg2aBaWXAnRqDgD8lIo0j/oEkEvtmbb8BlTHWxu+Sy4rHX5U0AAXwdCKt
         g8HXNIEB+t8qpWKizF0gBgnSQk8S7Lk6jgwD8SoP4DZqi0pj/rbecd1atOwfaXhEEJtH
         Bcr0uLNkkIZQfHcAHZ6Se7nYtJJHhE0B05jW6nQSLXTT50NpRZXeJ/sVgSQcynrlTm3z
         CGWDi86kBKFPSCWKwZvpMzJ8H3tZH1KWdWQsZGBTeAO/m0ghTguJTtkme65HVojH3Q+4
         2YSw3x3OypfB3dN70XNYBPmxQjItVs0v/9/kiJWbgPmXPc80jU7RDKKCX3tZ02ADxIc+
         9Tog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594956; x=1798199756;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LY73gr40fs7A0/OZDFi4ooBsmh9zzh7SCcvdM22WlRg=;
        b=aa/oUdeOvn7VM51l+jUQKHuPcc2Wnn/tdKrFUX7GQOY8HrUlSD3X1OAdPkEjKpsGm7
         jnhTVXXz+/+ghDJ3psuJqZbEd30Nm1c0YGBgLObRQ2zTfNotS2GD110UHgB2+HKrtAtg
         nIrjdkj/p0xBAejfBu7NnV1mW+C6DtHx3O4lh4UTl5wRVQ3em2wYCOK0toYZQZQKjaNp
         HwMZbb9lEVuuuXdXxZTCKJ8TOm69X20eloJGd9MAFTUf5YEmHJhKT7u1YkkZ0GllpdPn
         q9cHXqZ4ej5rtUJ+aqKbt7P5GstXvLWkLBWUgtGHoEcKzGgTOESk2/ZndYpddkOg7AHI
         iddw==
X-Forwarded-Encrypted: i=1; AL+hErEWPrI7ZH4wTDoDg3mRL92PnGLDxY60xMuxIzGwxZLug2+UFc7NWPIUFnLImP3K3nhp9UTbYRKto/srh3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEF/9SWaKmf/0GTv5Q9aSGn2Qd5zKCG7eoOEQUdqB7bipYktH+d
	a9YmVYUlWn15VX0aKiNtuW/c0RsJhBQSJFliwXj5p4pzNrmxvpq0ksygdHZnBCP8IgErKRS/Aog
	a1SmXvt45O+Jf78vcXNN08L2YQRafLNje6ERNjw3djjGS6fpO3kjz3hBxP8i6apZaeFY=
X-Gm-Gg: AZFdTZfREzSvhZb3XHNe/l8wMz8xAzPMqcvwZRfvVRx7aVQZMlyhYm1N9v4TNJe7QiH
	SAC9bXznpsCWEdOROWjukwJx2PWDe58FQO88CAM69qwvByI3LKly2izO1LH/9yNRt8V8w3y3vkL
	ethu7nHLlYJEukQCuOaB/HiiONthyXt8I47DbDcKwEf11OV8b5biB1FPDFi40LCgQWaUsUl3YgZ
	yHZ3F0yBUhIGTFWncwzfChKTqw11n9sBy7MHMFkTNuF90f/34OEh9ovR+gOMR0+YkB1b0ZYm2ua
	DQ7u2iY9Fd4mhNI2HI48Pi7cQCht+wFsqfrhVMRtQxdhAjEoR3lFgKQnzzOPfezUOIXXkKe8VRT
	EXJoEoPC4Q52HurSgVS5SRlnZvCzgMImDdQ+CSVBUUgRE6v5b5mTt3KKY9gB5UDPdkPTPogYarL
	ksGGO4pTJh0im4Mn0x0LKluO4d3ceskou4YoPlNlYKpGpGOk43Tr/XDVDGaluw9VMRT7ITPTL8
X-Received: by 2002:a05:620a:2304:10b0:94c:ac39:47fd with SMTP id af79cd13be357-94f129b0b39mr704105385a.38.1797594955591;
        Fri, 18 Dec 2026 03:55:55 -0800 (PST)
X-Received: by 2002:a05:620a:2304:10b0:94c:ac39:47fd with SMTP id af79cd13be357-94f129b0b39mr704101585a.38.1797594954989;
        Fri, 18 Dec 2026 03:55:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:52 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:28 +0200
Subject: [PATCH v2 05/26] media: iris: don't send commands for sessions
 lost in a firmware crash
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
Message-Id: <20261218-iris-gen1-fixes-v2-5-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=24781;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=0VzHuVplNakOgFrPkngAcRjcAYgHqHKsHX/sPAI58Vc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR8zM8j/bIXI3GI3EqsUwLG1JAnw99e9baBmt
 aJQp+Jql7mJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfMwAKCRCLPIo+Aiko
 1a3bB/0QX2E/5O8HRu9D3tqOdTV91nKMKZ2t/LAqKMOkJ1Pi09hFV0//0blLEOMUwZVWu4Kw3an
 Ba3HbiyJYSVZsGmkIy21gQxi43OXbpijyMmi/c3dmjqJikB2KcI9oDGjlgJoGcsMAq7eXCkAe67
 IKjKgRNUV53uyxqXJyeG0FMGnWklOxxu+9+tSE3LrhL/aS0nG7b3FaP4LqltlwyR53u4UgbgGG1
 d27cl4n+l+suCnSfbyXDds3gZIRfoiyOcRgfyZu08yfZLoPBSQo3Je7oxWFPGCBFmnQqRBATce9
 NIPq4onWgse/M2melgx+VRJNHi3tUbft4k4Wh8ucdc5L2PRZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251f4d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=D8sNVWDkW0Vs-ILM8joA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: wOD2XzFc9Uzc1SGcb5ACHFl4ENcDWTKd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX6kxCJ5fEwb75
 ibhAWCs+hxAvNVdgyxezaxA8O/ogF4GwLD/fb46U9E24Dq5B507qBoUqqSKgEZChv3rdw6FNvmH
 DHPwkAK2ZjrkGV6aJ0JNODovRnQDC0l6q5WumRsRPtgLnZz5o+zf9qMTcQmm/qFo6bGTRS2RkAz
 /IrDwyrcYUaoiH35jbzgWu7676kx4wMariD+9d3WFYU1/Q31Gce2FeCyLpep/zXNJI14Deq4LsU
 THuJv8HvGoTxGikJJYJuoXvwbIRFp0rykrEAifxgon1qCT9uaK+cfxq+4RxN2D9VWlbxTCEQp/1
 5IP70CgVRFk2BAWNEFiZxUF8LtGfQwSzb8X/3mpD2H/n4o5/9swxk33uACBytjnj+Yv4srDfJvz
 7bLF0ABo6Ma542pQ8lNum7f+M8Q/SMW+j0cmx2HuxhTIS3AE/5fgFUA6kPTdhoyl+R72b1ZnUSV
 x8WSke906SYF4nwpa/Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX7DeQPRBuh6YH
 I2G3vtoC6akDipWkyMvDMKQIZlDfO+b4QZnB6rus/o1TPF6xGboQAWA5/NQ6JMBZ7snWmuEnqZx
 BwQ+xCBZrKeiqsWeFEqK4X8t2gMd4HY=
X-Proofpoint-GUID: wOD2XzFc9Uzc1SGcb5ACHFl4ENcDWTKd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

After a firmware crash the driver restarts the firmware 10 ms later, but
the instances that were open keep their sessions. When the client then
stops streaming and closes, the driver sends STOP, RELEASE_RESOURCES,
buffer releases and SESSION_END for a session id the new firmware has
never seen. The firmware answers each with a session error, every
command waits out its timeout, and on SC7280 the firmware then crashes
again, taking down whatever else was running. In a fluster run on RB3
Gen2 several sessions crashed the firmware two or three times this way.

Count the firmware boots in the core, record in each instance the boot
its session was opened on, and refuse session commands from older boots
before they reach the queue. The venus driver does the same through
core->sys_error: once the firmware has crashed, no session from before
the crash talks to it again.

The same holds for a session that failed to open, and for one the driver
closed itself after an error, so clear the recorded boot for both. Wait
for the firmware to close the session in the latter case too, as closing
the file no longer does it.

Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_common.c     | 22 ++++++++++--
 drivers/media/platform/qcom/iris/iris_common.h     |  1 +
 drivers/media/platform/qcom/iris/iris_core.c       |  1 +
 drivers/media/platform/qcom/iris/iris_core.h       |  2 ++
 .../platform/qcom/iris/iris_hfi_gen1_command.c     | 40 ++++++++++------------
 .../platform/qcom/iris/iris_hfi_gen1_response.c    |  4 +--
 .../platform/qcom/iris/iris_hfi_gen2_command.c     | 28 +++++++--------
 drivers/media/platform/qcom/iris/iris_hfi_queue.c  |  9 +++--
 drivers/media/platform/qcom/iris/iris_hfi_queue.h  |  3 +-
 drivers/media/platform/qcom/iris/iris_instance.h   |  2 ++
 drivers/media/platform/qcom/iris/iris_vb2.c        |  6 ++++
 drivers/media/platform/qcom/iris/iris_vidc.c       | 20 +----------
 12 files changed, 77 insertions(+), 61 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_common.c b/drivers/media/platform/qcom/iris/iris_common.c
index 2ff15edeac28..292ae9fdbd72 100644
--- a/drivers/media/platform/qcom/iris/iris_common.c
+++ b/drivers/media/platform/qcom/iris/iris_common.c
@@ -187,14 +187,32 @@ static void iris_flush_deferred_buffers(struct iris_inst *inst,
 	}
 }
 
-static void iris_kill_session(struct iris_inst *inst)
+void iris_session_close(struct iris_inst *inst)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
+	bool wait_for_response = true;
+	int ret;
+
+	if (inst->state == IRIS_INST_DEINIT)
+		return;
+
+	reinit_completion(&inst->completion);
 
+	ret = hfi_ops->session_close(inst);
+	if (ret)
+		wait_for_response = false;
+
+	if (wait_for_response)
+		iris_wait_for_session_response(inst, false);
+}
+
+static void iris_kill_session(struct iris_inst *inst)
+{
 	if (!inst->session_id)
 		return;
 
-	hfi_ops->session_close(inst);
+	iris_session_close(inst);
+	inst->fw_boot = 0;
 	iris_inst_change_state(inst, IRIS_INST_ERROR);
 }
 
diff --git a/drivers/media/platform/qcom/iris/iris_common.h b/drivers/media/platform/qcom/iris/iris_common.h
index b2a27b781c9a..153403c7fa89 100644
--- a/drivers/media/platform/qcom/iris/iris_common.h
+++ b/drivers/media/platform/qcom/iris/iris_common.h
@@ -13,6 +13,7 @@ int iris_vb2_buffer_to_driver(struct vb2_buffer *vb2, struct iris_buffer *buf);
 void iris_set_ts_metadata(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf);
 int iris_process_streamon_input(struct iris_inst *inst);
 int iris_process_streamon_output(struct iris_inst *inst);
+void iris_session_close(struct iris_inst *inst);
 int iris_session_streamoff(struct iris_inst *inst, u32 plane);
 
 #endif
diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
index d558475986ff..6f300f27f636 100644
--- a/drivers/media/platform/qcom/iris/iris_core.c
+++ b/drivers/media/platform/qcom/iris/iris_core.c
@@ -65,6 +65,7 @@ int iris_core_init(struct iris_core *core)
 	}
 
 	core->state = IRIS_CORE_INIT;
+	core->fw_boot++;
 
 	ret = iris_hfi_queues_init(core);
 	if (ret)
diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
index 3e4cf652bf39..134fbe60a7ff 100644
--- a/drivers/media/platform/qcom/iris/iris_core.h
+++ b/drivers/media/platform/qcom/iris/iris_core.h
@@ -62,6 +62,7 @@ struct qcom_ubwc_cfg_data;
  * @iris_firmware_desc: a pointer to the firmware-specific descriptive data
  * @ubwc_cfg: UBWC configuration for the platform
  * @state: current state of core
+ * @fw_boot: count of firmware boots, tells sessions from before a crash
  * @iface_q_table_daddr: device address for interface queue table memory
  * @sfr_daddr: device address for SFR (Sub System Failure Reason) register memory
  * @iface_q_table_vaddr: virtual address for interface queue table memory
@@ -108,6 +109,7 @@ struct iris_core {
 	const struct iris_firmware_desc		*iris_firmware_desc;
 	const struct qcom_ubwc_cfg_data		*ubwc_cfg;
 	enum iris_core_state			state;
+	u32					fw_boot;
 	dma_addr_t				iface_q_table_daddr;
 	dma_addr_t				sfr_daddr;
 	void					*iface_q_table_vaddr;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 0dc2951dab69..20b1497e5bba 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -123,7 +123,7 @@ static int iris_hfi_gen1_session_open(struct iris_inst *inst)
 
 	reinit_completion(&inst->completion);
 
-	ret = iris_hfi_queue_cmd_write(inst->core, &packet, packet.shdr.hdr.size);
+	ret = iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);
 	if (ret)
 		return ret;
 
@@ -145,12 +145,11 @@ static int iris_hfi_gen1_session_close(struct iris_inst *inst)
 
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SYS_SESSION_END);
 
-	return iris_hfi_queue_cmd_write(inst->core, &packet, packet.shdr.hdr.size);
+	return iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);
 }
 
 static int iris_hfi_gen1_session_start(struct iris_inst *inst, u32 plane)
 {
-	struct iris_core *core = inst->core;
 	struct hfi_session_pkt packet;
 	int ret;
 
@@ -163,7 +162,7 @@ static int iris_hfi_gen1_session_start(struct iris_inst *inst, u32 plane)
 	reinit_completion(&inst->completion);
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SESSION_LOAD_RESOURCES);
 
-	ret = iris_hfi_queue_cmd_write(core, &packet, packet.shdr.hdr.size);
+	ret = iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);
 	if (ret)
 		return ret;
 
@@ -174,7 +173,7 @@ static int iris_hfi_gen1_session_start(struct iris_inst *inst, u32 plane)
 	reinit_completion(&inst->completion);
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SESSION_START);
 
-	ret = iris_hfi_queue_cmd_write(core, &packet, packet.shdr.hdr.size);
+	ret = iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);
 	if (ret)
 		return ret;
 
@@ -188,7 +187,6 @@ static int iris_hfi_gen1_session_start(struct iris_inst *inst, u32 plane)
 static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 {
 	struct hfi_session_flush_pkt flush_pkt;
-	struct iris_core *core = inst->core;
 	struct hfi_session_pkt pkt;
 	u32 flush_type = 0;
 	int ret = 0;
@@ -207,7 +205,7 @@ static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 			flush_pkt.shdr.session_id = inst->session_id;
 			flush_pkt.flush_type = flush_type;
 
-			ret = iris_hfi_queue_cmd_write(core, &flush_pkt, flush_pkt.shdr.hdr.size);
+			ret = iris_hfi_queue_cmd_write(inst, &flush_pkt, flush_pkt.shdr.hdr.size);
 			if (!ret) {
 				inst->flush_responses_pending++;
 				ret = iris_wait_for_session_response(inst, true);
@@ -215,14 +213,14 @@ static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 		} else if (inst->sub_state & IRIS_INST_SUB_LOAD_RESOURCES) {
 			reinit_completion(&inst->completion);
 			iris_hfi_gen1_packet_session_cmd(inst, &pkt, HFI_CMD_SESSION_STOP);
-			ret = iris_hfi_queue_cmd_write(core, &pkt, pkt.shdr.hdr.size);
+			ret = iris_hfi_queue_cmd_write(inst, &pkt, pkt.shdr.hdr.size);
 			if (!ret)
 				ret = iris_wait_for_session_response(inst, false);
 
 			reinit_completion(&inst->completion);
 			iris_hfi_gen1_packet_session_cmd(inst, &pkt,
 							 HFI_CMD_SESSION_RELEASE_RESOURCES);
-			ret = iris_hfi_queue_cmd_write(core, &pkt, pkt.shdr.hdr.size);
+			ret = iris_hfi_queue_cmd_write(inst, &pkt, pkt.shdr.hdr.size);
 			if (!ret)
 				ret = iris_wait_for_session_response(inst, false);
 
@@ -239,14 +237,14 @@ static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 		    inst->state == IRIS_INST_ERROR) {
 			reinit_completion(&inst->completion);
 			iris_hfi_gen1_packet_session_cmd(inst, &pkt, HFI_CMD_SESSION_STOP);
-			ret = iris_hfi_queue_cmd_write(core, &pkt, pkt.shdr.hdr.size);
+			ret = iris_hfi_queue_cmd_write(inst, &pkt, pkt.shdr.hdr.size);
 			if (!ret)
 				ret = iris_wait_for_session_response(inst, false);
 
 			reinit_completion(&inst->completion);
 			iris_hfi_gen1_packet_session_cmd(inst, &pkt,
 							 HFI_CMD_SESSION_RELEASE_RESOURCES);
-			ret = iris_hfi_queue_cmd_write(core, &pkt, pkt.shdr.hdr.size);
+			ret = iris_hfi_queue_cmd_write(inst, &pkt, pkt.shdr.hdr.size);
 			if (!ret)
 				ret = iris_wait_for_session_response(inst, false);
 
@@ -268,7 +266,7 @@ static int iris_hfi_gen1_session_continue(struct iris_inst *inst, u32 plane)
 
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SESSION_CONTINUE);
 
-	return iris_hfi_queue_cmd_write(inst->core, &packet, packet.shdr.hdr.size);
+	return iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);
 }
 
 static int iris_hfi_gen1_queue_input_buffer(struct iris_inst *inst, struct iris_buffer *buf)
@@ -290,7 +288,7 @@ static int iris_hfi_gen1_queue_input_buffer(struct iris_inst *inst, struct iris_
 		com_ip_pkt.filled_len = buf->data_size;
 		com_ip_pkt.input_tag = buf->index;
 		com_ip_pkt.packet_buffer = buf->device_addr;
-		return iris_hfi_queue_cmd_write(inst->core, &com_ip_pkt,
+		return iris_hfi_queue_cmd_write(inst, &com_ip_pkt,
 						com_ip_pkt.shdr.hdr.size);
 	} else {
 		uncom_ip_pkt.shdr.hdr.size =
@@ -308,7 +306,7 @@ static int iris_hfi_gen1_queue_input_buffer(struct iris_inst *inst, struct iris_
 		uncom_ip_pkt.filled_len = buf->data_size;
 		uncom_ip_pkt.input_tag = buf->index;
 		uncom_ip_pkt.packet_buffer = buf->device_addr;
-		return iris_hfi_queue_cmd_write(inst->core, &uncom_ip_pkt,
+		return iris_hfi_queue_cmd_write(inst, &uncom_ip_pkt,
 						uncom_ip_pkt.shdr.hdr.size);
 	}
 }
@@ -333,7 +331,7 @@ static int iris_hfi_gen1_queue_output_buffer(struct iris_inst *inst, struct iris
 	else
 		op_pkt.stream_id = 0;
 
-	return iris_hfi_queue_cmd_write(inst->core, &op_pkt, op_pkt.shdr.hdr.size);
+	return iris_hfi_queue_cmd_write(inst, &op_pkt, op_pkt.shdr.hdr.size);
 }
 
 static int iris_hfi_gen1_queue_internal_buffer(struct iris_inst *inst, struct iris_buffer *buf)
@@ -364,7 +362,7 @@ static int iris_hfi_gen1_queue_internal_buffer(struct iris_inst *inst, struct ir
 	}
 
 	int_pkt->buffer_type = buffer_type;
-	ret = iris_hfi_queue_cmd_write(inst->core, int_pkt, int_pkt->shdr.hdr.size);
+	ret = iris_hfi_queue_cmd_write(inst, int_pkt, int_pkt->shdr.hdr.size);
 
 exit:
 	kfree(int_pkt);
@@ -436,7 +434,7 @@ static int iris_hfi_gen1_session_unset_buffers(struct iris_inst *inst, struct ir
 	pkt->response_req = true;
 	pkt->buffer_type = buffer_type;
 
-	ret = iris_hfi_queue_cmd_write(inst->core, pkt, pkt->shdr.hdr.size);
+	ret = iris_hfi_queue_cmd_write(inst, pkt, pkt->shdr.hdr.size);
 	if (ret)
 		goto exit;
 
@@ -461,7 +459,7 @@ static int iris_hfi_gen1_session_drain(struct iris_inst *inst, u32 plane)
 		ip_pkt.flags = HFI_BUFFERFLAG_EOS;
 		ip_pkt.packet_buffer = 0xdeadb000;
 
-		return iris_hfi_queue_cmd_write(inst->core, &ip_pkt, ip_pkt.shdr.hdr.size);
+		return iris_hfi_queue_cmd_write(inst, &ip_pkt, ip_pkt.shdr.hdr.size);
 	}
 
 	if (inst->domain == ENCODER) {
@@ -473,7 +471,7 @@ static int iris_hfi_gen1_session_drain(struct iris_inst *inst, u32 plane)
 		ip_pkt.flags = HFI_BUFFERFLAG_EOS;
 		ip_pkt.packet_buffer = 0xdeadb000;
 
-		return iris_hfi_queue_cmd_write(inst->core, &ip_pkt, ip_pkt.shdr.hdr.size);
+		return iris_hfi_queue_cmd_write(inst, &ip_pkt, ip_pkt.shdr.hdr.size);
 	}
 
 	return -EINVAL;
@@ -771,7 +769,7 @@ static int hfi_gen1_set_property(struct iris_inst *inst, u32 packet_type,
 	if (ret)
 		goto exit;
 
-	ret = iris_hfi_queue_cmd_write(inst->core, pkt, pkt->shdr.hdr.size);
+	ret = iris_hfi_queue_cmd_write(inst, pkt, pkt->shdr.hdr.size);
 
 exit:
 	kfree(pkt);
@@ -1142,7 +1140,7 @@ static int iris_hfi_gen1_session_get_property(struct iris_inst *inst, u32 packet
 
 	reinit_completion(&inst->completion);
 
-	ret = iris_hfi_queue_cmd_write(inst->core, &pkt, pkt.shdr.hdr.size);
+	ret = iris_hfi_queue_cmd_write(inst, &pkt, pkt.shdr.hdr.size);
 	if (ret)
 		return ret;
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 63fddf658f3f..d384d4a5c28b 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -208,7 +208,7 @@ static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 		flush_pkt.shdr.hdr.pkt_type = HFI_CMD_SESSION_FLUSH;
 		flush_pkt.shdr.session_id = inst->session_id;
 		flush_pkt.flush_type = HFI_FLUSH_OUTPUT;
-		if (!iris_hfi_queue_cmd_write(inst->core, &flush_pkt, flush_pkt.shdr.hdr.size))
+		if (!iris_hfi_queue_cmd_write(inst, &flush_pkt, flush_pkt.shdr.hdr.size))
 			inst->flush_responses_pending++;
 	}
 
@@ -433,7 +433,7 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 		flush_pkt.shdr.hdr.pkt_type = HFI_CMD_SESSION_FLUSH;
 		flush_pkt.shdr.session_id = inst->session_id;
 		flush_pkt.flush_type = HFI_FLUSH_OUTPUT;
-		if (!iris_hfi_queue_cmd_write(core, &flush_pkt, flush_pkt.shdr.hdr.size))
+		if (!iris_hfi_queue_cmd_write(inst, &flush_pkt, flush_pkt.shdr.hdr.size))
 			inst->flush_responses_pending++;
 
 		iris_inst_sub_state_change_drain_last(inst);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 31f242411d64..759aeea44cc0 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -163,7 +163,7 @@ static int iris_hfi_gen2_session_set_property(struct iris_inst *inst, u32 packet
 					      payload,
 					      payload_size);
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -775,7 +775,7 @@ static int iris_hfi_gen2_session_set_codec(struct iris_inst *inst)
 					      &codec,
 					      sizeof(u32));
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -792,7 +792,7 @@ static int iris_hfi_gen2_session_set_default_header(struct iris_inst *inst)
 					      &default_header,
 					      sizeof(u32));
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -822,7 +822,7 @@ static int iris_hfi_gen2_session_open(struct iris_inst *inst)
 					     &inst->session_id,
 					     sizeof(u32));
 
-	ret = iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	ret = iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 				       inst_hfi_gen2->packet->size);
 	if (ret)
 		goto fail_free_packet;
@@ -865,7 +865,7 @@ static int iris_hfi_gen2_session_close(struct iris_inst *inst)
 					     NULL,
 					     0);
 
-	ret = iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	ret = iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 				       inst_hfi_gen2->packet->size);
 
 	kfree(inst_hfi_gen2->packet);
@@ -890,7 +890,7 @@ static int iris_hfi_gen2_session_subscribe_mode(struct iris_inst *inst,
 					     payload,
 					     payload_size);
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -1125,7 +1125,7 @@ static int iris_hfi_gen2_session_start(struct iris_inst *inst, u32 plane)
 					     NULL,
 					     0);
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -1150,7 +1150,7 @@ static int iris_hfi_gen2_session_stop(struct iris_inst *inst, u32 plane)
 					     NULL,
 					     0);
 
-	ret = iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	ret = iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 				       inst_hfi_gen2->packet->size);
 	if (ret)
 		return ret;
@@ -1178,7 +1178,7 @@ static int iris_hfi_gen2_session_pause(struct iris_inst *inst, u32 plane)
 					     NULL,
 					     0);
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -1197,7 +1197,7 @@ static int iris_hfi_gen2_session_resume_drc(struct iris_inst *inst, u32 plane)
 					     &payload,
 					     sizeof(u32));
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -1216,7 +1216,7 @@ static int iris_hfi_gen2_session_resume_drain(struct iris_inst *inst, u32 plane)
 					     &payload,
 					     sizeof(u32));
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -1238,7 +1238,7 @@ static int iris_hfi_gen2_session_drain(struct iris_inst *inst, u32 plane)
 					     NULL,
 					     0);
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -1338,7 +1338,7 @@ static int iris_hfi_gen2_session_queue_buffer(struct iris_inst *inst, struct iri
 					     &hfi_buffer,
 					     sizeof(hfi_buffer));
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -1362,7 +1362,7 @@ static int iris_hfi_gen2_session_release_buffer(struct iris_inst *inst, struct i
 					     &hfi_buffer,
 					     sizeof(hfi_buffer));
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_queue.c b/drivers/media/platform/qcom/iris/iris_hfi_queue.c
index 545bbe75e174..d5187ec58971 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_queue.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_queue.c
@@ -7,6 +7,7 @@
 
 #include "iris_core.h"
 #include "iris_hfi_queue.h"
+#include "iris_instance.h"
 #include "iris_vpu_common.h"
 
 static int iris_hfi_queue_write(struct iris_iface_q_info *qinfo, void *packet, u32 packet_size)
@@ -126,8 +127,9 @@ int iris_hfi_queue_cmd_write_locked(struct iris_core *core, void *pkt, u32 pkt_s
 	return 0;
 }
 
-int iris_hfi_queue_cmd_write(struct iris_core *core, void *pkt, u32 pkt_size)
+int iris_hfi_queue_cmd_write(struct iris_inst *inst, void *pkt, u32 pkt_size)
 {
+	struct iris_core *core = inst->core;
 	int ret;
 
 	ret = pm_runtime_resume_and_get(core->dev);
@@ -135,7 +137,10 @@ int iris_hfi_queue_cmd_write(struct iris_core *core, void *pkt, u32 pkt_size)
 		return ret;
 
 	mutex_lock(&core->lock);
-	ret = iris_hfi_queue_cmd_write_locked(core, pkt, pkt_size);
+	if (inst->fw_boot != core->fw_boot)
+		ret = -EIO;
+	else
+		ret = iris_hfi_queue_cmd_write_locked(core, pkt, pkt_size);
 	if (ret) {
 		mutex_unlock(&core->lock);
 		goto exit;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_queue.h b/drivers/media/platform/qcom/iris/iris_hfi_queue.h
index 2174fc5ce618..ed5520edd6e7 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_queue.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_queue.h
@@ -7,6 +7,7 @@
 #define __IRIS_HFI_QUEUE_H__
 
 struct iris_core;
+struct iris_inst;
 
 /*
  * Max 64 Buffers ( 32 input buffers and 32 output buffers)
@@ -175,7 +176,7 @@ int iris_hfi_queues_init(struct iris_core *core);
 void iris_hfi_queues_deinit(struct iris_core *core);
 
 int iris_hfi_queue_cmd_write_locked(struct iris_core *core, void *pkt, u32 pkt_size);
-int iris_hfi_queue_cmd_write(struct iris_core *core, void *pkt, u32 pkt_size);
+int iris_hfi_queue_cmd_write(struct iris_inst *inst, void *pkt, u32 pkt_size);
 int iris_hfi_queue_msg_read(struct iris_core *core, void *pkt);
 int iris_hfi_queue_dbg_read(struct iris_core *core, void *pkt);
 
diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
index b1492960d2d4..bcc44443dd90 100644
--- a/drivers/media/platform/qcom/iris/iris_instance.h
+++ b/drivers/media/platform/qcom/iris/iris_instance.h
@@ -44,6 +44,7 @@ struct iris_hfi_session_ops;
  * @retired_dpbs: DPBs returned by the firmware that it may still read as references
  * @fw_min_count: minimnum count of buffers needed by fw
  * @state: instance state
+ * @fw_boot: firmware boot the session was opened on, 0 if there is none
  * @sub_state: instance sub state
  * @once_per_session_set: boolean to set once per session property
  * @defer_capture_setup: wait for the first sequence change before setting up capture
@@ -96,6 +97,7 @@ struct iris_inst {
 	struct list_head		retired_dpbs;
 	u32				fw_min_count;
 	enum iris_inst_state		state;
+	u32				fw_boot;
 	enum iris_inst_sub_state	sub_state;
 	bool				once_per_session_set;
 	bool				defer_capture_setup;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 8b8d5799fc43..2e37d10899b8 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -133,8 +133,14 @@ int iris_vb2_queue_setup(struct vb2_queue *q,
 	if (!inst->once_per_session_set) {
 		inst->once_per_session_set = true;
 
+		mutex_lock(&core->lock);
+		inst->fw_boot = core->fw_boot;
+		mutex_unlock(&core->lock);
+
 		ret = inst->hfi_session_ops->session_open(inst);
 		if (ret) {
+			inst->fw_boot = 0;
+			iris_inst_change_state(inst, IRIS_INST_ERROR);
 			ret = -EINVAL;
 			dev_err(core->dev, "session open failed\n");
 			goto unlock;
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index 17b7a6b85c2c..b15bc7e5ca55 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -9,6 +9,7 @@
 #include <media/v4l2-mem2mem.h>
 #include <media/videobuf2-dma-contig.h>
 
+#include "iris_common.h"
 #include "iris_ctrls.h"
 #include "iris_vidc.h"
 #include "iris_instance.h"
@@ -242,25 +243,6 @@ int iris_open(struct file *filp)
 	return ret;
 }
 
-static void iris_session_close(struct iris_inst *inst)
-{
-	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
-	bool wait_for_response = true;
-	int ret;
-
-	if (inst->state == IRIS_INST_DEINIT)
-		return;
-
-	reinit_completion(&inst->completion);
-
-	ret = hfi_ops->session_close(inst);
-	if (ret)
-		wait_for_response = false;
-
-	if (wait_for_response)
-		iris_wait_for_session_response(inst, false);
-}
-
 static void iris_check_num_queued_internal_buffers(struct iris_inst *inst, u32 plane)
 {
 	const struct iris_firmware_data *firmware_data = inst->core->iris_firmware_data;

-- 
2.47.3

