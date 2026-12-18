Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594949;
	b=ViX4iaLdBC2z2xrS9TXo8v+5TdHKdbpRtKbU0Gh1i7nBUAQWrLstlbPV/Z24F4M728gz
	 KJpZsyO1Dm+j8iNx242JY/rcua5rj8LauYQlheaSoWIVZERRikIQjNGQPIet5HXB90Egg
	 x5j91ZZmlOPsbpi85bfJzadnT0mpOKiSDb5hT/oo8XSCgAg2UEVIZcqPfZuVZSyHEUvPG
	 XhiyxN8uTU4L1b2FYzBzOJfHYvXMeUcg9pNsA6GhKohibk2w9dYDLH9wfGpdiYwINAA/4
	 kud6HLawqWvOc8wT8oYnNl9qd/Xi7PdRYjCtlvKGa5B+yiXrn+/ZPR1AwoAc5ObiP1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ATvWQlhcRcFpHVqXIw7ShuEf07OqJDsxNClzFllgOMA=;
	b=nuxRqBkNcdLFaHHr/frG2Wy56GYD3XozXOk+qaocWyZ2m9UOmLFFJl6drhyurXEP+Om1
	 rzHslssezgykc8pDOF03qnE37X9IAAk+bl/F6FceCoPrgdhNq3gUctPmp0Q5cV+6c4FED
	 De8piKkaWjnnLS5+EzVL43qWKENZ4QbpY4+NLzPi1QqIL5h61DrHuOBmJkraW1nfufxJs
	 S7oiaUPXHSPq8SGx38k5A6RHD5TzDID5ewBv3nRiEz5gBjv8eI5oMwbFaC9t8O1OA4JkZ
	 3okxkAapLWDsFBz8KBcSjzj8qIae6/Jox/hds6u/bUlsjjTDXdCrqxd+p4lv2yIMekA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvkEmWeu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YxYxe7J7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87979606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87979606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvkEmWeu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YxYxe7J7
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsmi2075069
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:55:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ATvWQlhcRcFpHVqXIw7ShuEf07OqJDsxNClzFllgOMA=; b=lvkEmWeukx50rU9n
	eNyBjeVuZf5VFQNCTVExI096QucdlAt6TrSjqoN4Sj5DZRdhbcUszb9uOSDijl3A
	6Avg77k0qPvSJOzaMkRAxWgDXavnnpaHlpxqT3WyIVzKWUx/tRCs/29ZFL8zmssZ
	+eogHkPXcJCMGqQtB+NhdecXNKxCylduJ+rqHXikOaEEN5+e6oYOO02aXcQrf7Ah
	QdfnBmSsrz6jJtHA5cayrNVU/DwPN3faIX+sushWE8rFGDcTTIONPPFfeaVWEApM
	WEGkgLU2zpA9LoMXH3yZW/y7oYel4MixnvpZzFISjn8SADCyw8ZrhABFqbXpvKQ/
	R1/UFw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a671-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:55:47 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844e383so359355785a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:55:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594947; x=1798199747; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ATvWQlhcRcFpHVqXIw7ShuEf07OqJDsxNClzFllgOMA=;
        b=YxYxe7J75HBsguodhMsJS4zmQYilCpWAUIj9KVlAaoqL+9R6TOFCvWsfLLBb8iHPwq
         goQFFEztpsEKpJF+scohRyAhlV+EFb4ON77LAm7xm+del0RRCLWc7laneRz1pvpbnyTO
         ZQ6Zx8VkAvYJwN/lFmY0Z0JLkiiekOmhmnaY83KqOxXBvV6iVPR7ZCFOQxWiE1OdSdnS
         FZguqa6rnSLkglNrJXFfjV+xYfkDZ2GzABqTGpLSc9VS6FkCIElKB3D5Ymld8m1HPXZY
         r1e8ESceoITQqkH33MBVRmzQ/WKDVGwA7o5jMjn3kOT3OSkv6Kq69N9g19qUQDUmVHn8
         O1mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594947; x=1798199747;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ATvWQlhcRcFpHVqXIw7ShuEf07OqJDsxNClzFllgOMA=;
        b=FQTWaCeCZqA6uintUntMSpUiedgMn+A390c5uTtG3v0A48qRMYidVDwrs2plEYBC/S
         OEdZc3JlhKKG53pstv//C1kDKxgpOY4VxR+4QGIjFyOxn8eefTW36noW+8G3uWgEPS4J
         Mpp5Yp8ETFVTdWrtzsqjW+QfgP/FOtdDoTmLr4GLoOXySR4igKXQGDihsa+U3WKgVwzq
         A+cLJwl1qOSlJSDQbM5up5WYmIdeNKJTjdQJ81cy+mQglJ5cpfHpgw/67sB9KC4W37p6
         o+uozGOptUwve90255nxCsWNljtBttf0/pR4Wo6dGXK3JeE1Yx8+ygIslt/5+ujw2Mew
         1kaA==
X-Forwarded-Encrypted: i=1; AL+hErE1hG+MS99vh53qmvC1UbDKiixGrs14q1U2kTuHNXRSt7Mqb6pM0fhr4aPOPMX733ueuP2VXj5UNRBEQgA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv7BiyzLnGtD9z1yoF5yExbBHS4l5XNislUbK2j8oTz21meLwa
	/eQygCu+xXT2y7oGGfWTi1nXnQ3lhfgq6l3FcBMb2QtTg2AAOwbqdMYYfhLaNINpJSdryp2XguO
	HL2nZDNLMuQG1K5tPQpdCYt5aXl0QWUAvcxtEluS8Ref+dw3sMZc/636pjehhGZrEzfC/TyOWO0
	Q=
X-Gm-Gg: AZFdTZedV2wd02+gwgdyIKD6oEB0orndWfuVPbOBBJJIVOUG+PfDWE5EvxiF31HFlo7
	fiDsYqYnpI+NMHKJF25SUPNkSt57OQiHO6urYjbZ5x6grC6I9vr1dgSNSgHEZ5ROrKbzq4vs/IJ
	QbSoMZ/dPuI7Sd+thlFs1cDYiOTU4qQJW3jmkZzZV7y9CgwP0qBK+kpqmvT2/mzUcanYgLliJUs
	hrvVckMwcnTtEuu3NadWU5r9hiN6lEc5WEdI0vfMn73pIh6XJgPccgDgBZU0UWZEweJJWxwLHY+
	maobid7qPsVzGgN4mPSD6daZQ3ZrzmLYGkVO4NENfG4mk37YlqikFbqbhL8wpsU7kGRFMuemPeA
	XJT92ssD7evUvaXJ5UnKjzt8JbUBLE7P0rTXqCvC7wPQfq6po5uh9OBWLXxGZJ2IOKpBDCZxGNb
	G28n6WHcuKo7/CPxSfCG8+xVY9bvtMjw+EcWFkPZsrs+6xDCarnXJvkxggwWssPoq9v+6nrErG
X-Received: by 2002:a05:620a:17a9:b0:94c:6567:1f90 with SMTP id af79cd13be357-9504a9873bbmr371361985a.8.1797594946579;
        Fri, 18 Dec 2026 03:55:46 -0800 (PST)
X-Received: by 2002:a05:620a:17a9:b0:94c:6567:1f90 with SMTP id af79cd13be357-9504a9873bbmr371357585a.8.1797594946067;
        Fri, 18 Dec 2026 03:55:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:24 +0200
Subject: [PATCH v2 01/26] media: iris: defer Gen1 decoder capture set-up
 until the first sequence change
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
Message-Id: <20261218-iris-gen1-fixes-v2-1-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10987;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RKSTLEgeA/wKdlbK0r69DgxHEeIGWpqac3g0nMRhlUE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR8x8GSW3CN+2bp26xKfqAmNpW3mL/oIoqfOv
 iPNkeLD/I2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfMQAKCRCLPIo+Aiko
 1YvyB/9+5ljeUXxh/vBSQnkKQS1FwSRomveqJ61pxfKJf0HroeD67EY3WcgWXuqzwfBoGVJsbYk
 GxxtQTm54hGiK5D8wQ9CsCLfis8UPEVM3PsMaqWXDurhUlQsPCpG0fM5Rqnhm9I1jMTEwmL45h2
 1Hll9haCUehHMjUerA+tFwiuVNsQrC+7Yg7FQzASgp7tt2Z+ogbeqBHibcksXPfkEYdEsXrOQot
 PvoNHr9oh5kI38D+upoSE05HBUszjCtnK2uvDalpDKYt6OCepILB9CWEuvcT5iSq5/66+cJQILd
 McrxyExG2QOWOhKAppF1IoVksZrSlfDWbUjCr9OkzcAFMg4O
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXy5JjD429iFjr
 rnk+tdvayFBKpGByuWB+8SjlpeCNguwZjNfC0oNIYNLR2xSCbNl9Xx1nFIlCX0rRkL+wBVtEsdb
 Xg6c3aUMtPXaIhS2OLpjSXt5PUALKCHd0Jq3LkV5LPeSdPeReRiHtSmGN/YyfgAu8xP1D7gYirD
 7C47s2uStqAdZOZeA9q4XIHwbCO1ot8KkOMdtRRjOHpG3v8rKE32HyRiuPH76ijjWHSPqzxqM6b
 lINWysgdN4UW365tYHDwMwTNImgKBAM8KjEhPvWEllnfx/V7n3pjog4aVxcGMwhq3HTtwcjnWww
 tveZ7BUDPZnQ0A2k+MWnrWaXzQ0kn7TrdKRWguw7w5APBshLtjik5W24ghFmbl1XuXvBFalPh9b
 xuxRxuXwc4f0JynagrPYlR6NQW4w3KTIBbtplM6rVuU19QXRAQry7AfZP4AQlWZToummN03CGYu
 Ajov8tHPlwyB5jJq34A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX/koOTC9NVNz8
 xozfC2goq7GAJPhxoT6MzQILp3vSH/7wJa+5dcjShULAmGzNVmvKWaFAD4PBQwSegKIbH2ecQua
 lRiQKOPAn9WzswD7BD+DefX3tD7+QFA=
X-Proofpoint-ORIG-GUID: CfirEdmEh4bCtLbk2UEBEuiCLpNPd8ay
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b251f43 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=uwFl26jMqBl1L-4pjCEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: CfirEdmEh4bCtLbk2UEBEuiCLpNPd8ay
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

When a client starts streaming on the capture queue before the first
sequence change event, as FFmpeg does, the driver programs the output
port and queues output buffers before the firmware has parsed the stream
headers. Gen1 firmware then crashes right after reporting the sequence
change (Err_Fatal in video_decoder_utils.c), and the client waits forever.
On SC7280 this turns most FFmpeg H.264 decodes into timeouts.

Venus never sends the output configuration before the first event, and
the same firmware is fine with it. Do the same for Gen1: keep the
capture queue streaming but hold its buffers until the event. The client
then either restarts the capture queue, which takes the normal path, or
resumes with V4L2_DEC_CMD_START, which now performs the deferred set-up.

The held buffers were allocated for the format set before the stream was
parsed. If they are too small for the actual one, fail both queues instead
of handing them to the firmware, which would write past their end. Failing
the command alone is not enough, as FFmpeg ignores its result. The client
can still recover by restarting the queues with larger buffers.

Fixes: 11712ce70f8e ("media: iris: implement vb2 streaming ops")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  1 +
 .../platform/qcom/iris/iris_hfi_gen1_response.c    |  2 +
 drivers/media/platform/qcom/iris/iris_instance.h   |  6 ++
 drivers/media/platform/qcom/iris/iris_state.c      |  3 +
 drivers/media/platform/qcom/iris/iris_vb2.c        | 22 +++++-
 drivers/media/platform/qcom/iris/iris_vb2.h        |  1 +
 drivers/media/platform/qcom/iris/iris_vdec.c       | 92 +++++++++++++++++++---
 7 files changed, 111 insertions(+), 16 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 47e9147a9b6d..0dc2951dab69 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -1172,6 +1172,7 @@ static struct iris_inst *iris_hfi_gen1_get_instance(void)
 		return NULL;
 
 	out->hfi_session_ops = &iris_hfi_gen1_session_ops;
+	out->defer_capture_setup = true;
 
 	return out;
 }
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index ffa98139f0eb..66992c1a212b 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -179,6 +179,8 @@ static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 	u32 num_properties_changed;
 	int ret;
 
+	inst->first_ipsc_received = true;
+
 	ret = iris_inst_sub_state_change_drc(inst);
 	if (ret)
 		return;
diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
index 771269e705d9..92c05dc6a152 100644
--- a/drivers/media/platform/qcom/iris/iris_instance.h
+++ b/drivers/media/platform/qcom/iris/iris_instance.h
@@ -45,6 +45,9 @@ struct iris_hfi_session_ops;
  * @state: instance state
  * @sub_state: instance sub state
  * @once_per_session_set: boolean to set once per session property
+ * @defer_capture_setup: wait for the first sequence change before setting up capture
+ * @first_ipsc_received: the first sequence change event has been received
+ * @capture_setup_pending: capture is streaming, but not set up in the firmware yet
  * @max_input_data_size: max size of input data
  * @power: structure of power info
  * @icc_data: structure of interconnect data
@@ -93,6 +96,9 @@ struct iris_inst {
 	enum iris_inst_state		state;
 	enum iris_inst_sub_state	sub_state;
 	bool				once_per_session_set;
+	bool				defer_capture_setup;
+	bool				first_ipsc_received;
+	bool				capture_setup_pending;
 	size_t				max_input_data_size;
 	struct iris_inst_power		power;
 	struct icc_vote_data		icc_data;
diff --git a/drivers/media/platform/qcom/iris/iris_state.c b/drivers/media/platform/qcom/iris/iris_state.c
index 5552725c614e..32a6a9184039 100644
--- a/drivers/media/platform/qcom/iris/iris_state.c
+++ b/drivers/media/platform/qcom/iris/iris_state.c
@@ -264,6 +264,9 @@ bool iris_allow_cmd(struct iris_inst *inst, u32 cmd)
 	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
 
 	if (cmd == V4L2_DEC_CMD_START || cmd == V4L2_ENC_CMD_START) {
+		if (inst->capture_setup_pending &&
+		    inst->sub_state & IRIS_INST_SUB_FIRST_IPSC)
+			return vb2_is_streaming(src_q);
 		if (vb2_is_streaming(src_q) || vb2_is_streaming(dst_q))
 			if (iris_drc_pending(inst) || iris_drain_pending(inst))
 				return true;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 8faf709c26c1..8b8d5799fc43 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -49,7 +49,7 @@ static int iris_check_resolution_supported(struct iris_inst *inst)
 	return 0;
 }
 
-static int iris_check_session_supported(struct iris_inst *inst)
+int iris_check_session_supported(struct iris_inst *inst)
 {
 	struct iris_core *core = inst->core;
 	struct iris_inst *instance = NULL;
@@ -186,6 +186,13 @@ int iris_vb2_start_streaming(struct vb2_queue *q, unsigned int count)
 		else
 			ret = iris_venc_streamon_input(inst);
 	} else if (V4L2_TYPE_IS_CAPTURE(q->type)) {
+		if (inst->domain == DECODER && inst->defer_capture_setup &&
+		    !inst->first_ipsc_received) {
+			inst->capture_setup_pending = true;
+			mutex_unlock(&inst->lock);
+			return 0;
+		}
+
 		if (inst->domain == DECODER)
 			ret = iris_vdec_streamon_output(inst);
 		else
@@ -235,11 +242,18 @@ void iris_vb2_stop_streaming(struct vb2_queue *q)
 
 	inst = vb2_get_drv_priv(q);
 
-	if (V4L2_TYPE_IS_CAPTURE(q->type) && inst->state == IRIS_INST_INIT)
-		return;
-
 	mutex_lock(&inst->lock);
 
+	if (V4L2_TYPE_IS_CAPTURE(q->type) && inst->capture_setup_pending) {
+		inst->capture_setup_pending = false;
+		goto exit;
+	}
+
+	if (V4L2_TYPE_IS_CAPTURE(q->type) && inst->state == IRIS_INST_INIT) {
+		mutex_unlock(&inst->lock);
+		return;
+	}
+
 	if (!V4L2_TYPE_IS_OUTPUT(q->type) &&
 	    !V4L2_TYPE_IS_CAPTURE(q->type))
 		goto exit;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.h b/drivers/media/platform/qcom/iris/iris_vb2.h
index a88565fdd3e4..1c52f94a1689 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.h
+++ b/drivers/media/platform/qcom/iris/iris_vb2.h
@@ -6,6 +6,7 @@
 #ifndef __IRIS_VB2_H__
 #define __IRIS_VB2_H__
 
+int iris_check_session_supported(struct iris_inst *inst);
 int iris_vb2_buf_init(struct vb2_buffer *vb2);
 int iris_vb2_queue_setup(struct vb2_queue *q,
 			 unsigned int *num_buffers, unsigned int *num_planes,
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 0dd33ff447bb..075535109318 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -12,6 +12,7 @@
 #include "iris_ctrls.h"
 #include "iris_instance.h"
 #include "iris_power.h"
+#include "iris_vb2.h"
 #include "iris_vdec.h"
 #include "iris_vpu_buffer.h"
 
@@ -397,7 +398,7 @@ int iris_vdec_streamon_input(struct iris_inst *inst)
 	return iris_process_streamon_input(inst);
 }
 
-int iris_vdec_streamon_output(struct iris_inst *inst)
+static int iris_vdec_prepare_output(struct iris_inst *inst)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
 	int ret;
@@ -412,22 +413,31 @@ int iris_vdec_streamon_output(struct iris_inst *inst)
 	if (ret)
 		return ret;
 
-	ret = iris_create_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
-	if (ret)
-		return ret;
+	return iris_create_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+}
+
+static int iris_vdec_start_output(struct iris_inst *inst)
+{
+	int ret;
 
 	ret = iris_process_streamon_output(inst);
 	if (ret)
-		goto error;
+		return ret;
 
-	ret = iris_queue_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
-	if (ret)
-		goto error;
+	return iris_queue_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+}
 
-	return ret;
+int iris_vdec_streamon_output(struct iris_inst *inst)
+{
+	int ret;
 
-error:
-	iris_session_streamoff(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+	ret = iris_vdec_prepare_output(inst);
+	if (ret)
+		return ret;
+
+	ret = iris_vdec_start_output(inst);
+	if (ret)
+		iris_session_streamoff(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
 
 	return ret;
 }
@@ -448,7 +458,8 @@ int iris_vdec_qbuf(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
 		iris_set_ts_metadata(inst, vbuf);
 
 	q = v4l2_m2m_get_vq(inst->m2m_ctx, vb2->type);
-	if (!vb2_is_streaming(q)) {
+	if (!vb2_is_streaming(q) ||
+	    (buf->type == BUF_OUTPUT && inst->capture_setup_pending)) {
 		buf->attr |= BUF_ATTR_DEFERRED;
 		return 0;
 	}
@@ -474,6 +485,59 @@ int iris_vdec_qbuf(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
 	return iris_queue_buffer(inst, buf);
 }
 
+static bool iris_vdec_held_buffers_fit(struct iris_inst *inst)
+{
+	u32 size = inst->fmt_dst->fmt.pix_mp.plane_fmt[0].sizeimage;
+	struct v4l2_m2m_buffer *buffer;
+
+	v4l2_m2m_for_each_dst_buf(inst->m2m_ctx, buffer)
+		if (vb2_plane_size(&buffer->vb.vb2_buf, 0) < size)
+			return false;
+
+	return true;
+}
+
+static int iris_vdec_setup_pending_capture(struct iris_inst *inst)
+{
+	int ret;
+
+	if (!iris_vdec_held_buffers_fit(inst)) {
+		dev_err(inst->core->dev, "capture buffers too small for the stream\n");
+		iris_vb2_queue_error(inst);
+		return -EINVAL;
+	}
+
+	inst->capture_setup_pending = false;
+
+	ret = iris_check_session_supported(inst);
+	if (ret)
+		goto error;
+
+	ret = iris_vdec_prepare_output(inst);
+	if (ret)
+		goto error;
+
+	ret = iris_vdec_start_output(inst);
+	if (ret)
+		goto error;
+
+	ret = iris_queue_internal_deferred_buffers(inst, BUF_DPB);
+	if (ret)
+		goto error;
+
+	ret = iris_queue_deferred_buffers(inst, BUF_OUTPUT);
+	if (ret)
+		goto error;
+
+	return 0;
+
+error:
+	iris_vb2_queue_error(inst);
+	iris_inst_change_state(inst, IRIS_INST_ERROR);
+
+	return ret;
+}
+
 int iris_vdec_start_cmd(struct iris_inst *inst)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
@@ -483,6 +547,10 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
 
 	dst_vq = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
 
+	if (inst->capture_setup_pending &&
+	    inst->sub_state & IRIS_INST_SUB_FIRST_IPSC)
+		return iris_vdec_setup_pending_capture(inst);
+
 	if (inst->sub_state & IRIS_INST_SUB_DRC &&
 	    inst->sub_state & IRIS_INST_SUB_DRC_LAST) {
 		vb2_clear_last_buffer_dequeued(dst_vq);

-- 
2.47.3

