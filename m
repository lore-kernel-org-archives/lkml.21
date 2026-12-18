Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594995;
	b=zFwfhglcu5oPeI9o5qdiwgNu3myNOsFzDcF5ZjiUsPb26s6/bTOirpGX+KrFmeht6p5z
	 VwhNCDI6p42jA2G4wxNBClJZiTS+lfkH1vz3vAFV7ZMhh2uGXc/9sHJKDYQLDafmgA79S
	 NeSTS7S1atXsIR2a/j491fkuyHu94Apd8m4bcd8k6lB00vsRm2Z8bs4L7P+LxpyWfMLw9
	 fLWg8P5ASjr7lxhPgdBc7uD1g7DX1cvlZJlQcsui7HgR0Ey7Xe82aNWfiBADN00f8GMkE
	 wFC1KstRWNXmIJT+TtKRf/HkRxe5s1z2dLV9E0/LWHSMUotFweNMVx9z76q8uwbV8vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594995;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kCx/Vm8nrxQB+EIDU7cpF4/xFnjWvMCDiwdZDf9f0x0=;
	b=bpCsgoOoVhBRwQMrXeiKXHRd2GcD9x9wZN7Z44q29akFcuQd+obts5lIDXwVpBW2SIoI
	 jDIDw7OxJxFTZA28PzNPny/5S5AcjM/dCuNktQlVmx9v8i2fARZdt2GxsDq2j2AiOEq6z
	 Hvmk49Nqq56Y2tCnJspkurOEIlB+q2FB4PHC7zqLBh2vryDj5P3KRfqqzlsv2/nbl3qxt
	 6SbQF6MEaPDRpcmB9FnVvRfGJmXUn8ANLtL50b6PTA5lBNM+0dvp0bSIe8vScV+lgnZVL
	 c7dptYB5k7JnS915ROcYzfl5nFxn/GvKRxYenN67inYf9aFKY4/PJZ41wjAs9LfQziA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjnbYbrU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDXbH88g;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5001060A6F51
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5001060A6F51
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjnbYbrU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDXbH88g
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftEs3727653
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kCx/Vm8nrxQB+EIDU7cpF4/xFnjWvMCDiwdZDf9f0x0=; b=pjnbYbrUBa/JMfNc
	XSMq0QNtZON7s71/f4AEy1dMMTrSj7AHT1r1rl3MCIp6nu+wamEAQL/0iAEI5UuP
	iSZ/LXkQ668H8KznBlLRQnCG5CjQOEwocvDt7E8M/n/uap15fyGCf6VIC79jgikg
	wqxGxnV+STGS5BWp4t9N3A/KvmCbNwa9IK+FNWXNnmuqhbcAZhKIksEa/t3lE4de
	3zn+IkYBHCJdDU3BXbWjdXyG/vo+XqzCL3Q/W/NgXdgtF3GApFMYEz+KeqANdb2I
	+4hJP8nkmIMv4NI0CJOHH6TK1MQc0+SUOuv8iCjGNy0Ep58XgyKYI93fUXqi6LWE
	aMDcMg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9a74-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844cb60so119876585a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594994; x=1798199794; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kCx/Vm8nrxQB+EIDU7cpF4/xFnjWvMCDiwdZDf9f0x0=;
        b=YDXbH88gjWb/hoyGs7HQ/0LvR8OINGU8uONhPgtq8LTUpB7u0MeG5N8oOKEUuhLg6J
         n1WbMVMK6XbMDNWDHV8ZdGqRoARMcBWb3RKRkG8Ux28PMrsYjV7MBZC5Z+WVxX2ANeSt
         Qo8zEjJy/Hv1rQiy1u+sgS9Y/bylB88Txatrrq7Xzo2VcIoGb1XAXvQeNQ0bu/w8dqPp
         Rc6ma6et8E2fDtuk2Q8kuc4euTmbe3nDOVbPjSY6OOUd4G/fy7YUYCGCFjr/3HzGZP2K
         vhiKwVkrIVu9XWppbERKNVuwK7IvBVDDq5iPKJJB8KCbCa2LeF74CtU4hdAZEZ/ot5Xx
         AAYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594994; x=1798199794;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kCx/Vm8nrxQB+EIDU7cpF4/xFnjWvMCDiwdZDf9f0x0=;
        b=UTUrrW1UYVH4a2ZPDyY0nOYu6exWc3Uoiph/XiOjTqe/+op7e/aqz+NqMRJKJHxod1
         G9lfGs30uvKy/z6ogjzrmWnG+5wC+TxEv8cIvzSYX2zSW4D7tGJ/qLermT/CLFqKRc/m
         5G3wfn0HPC9OAZ9K9lI3/TrbT0vUYnh37atFOyumNhk5+0lSAh9lodBR8XJBVKInAD2X
         iVN9fLokmYrviWBU63enHTFBQWF3bABiXgWaQcwmIFGhKXSZOfMPqccTjsHCcUJugAzb
         WdgbB9OsqfG+3CgD8kQE0UURIuaGmx/2OiPLmcNWjanbv1nCrQ80LQRA9kEy5m3IuJ6z
         CtAw==
X-Forwarded-Encrypted: i=1; AL+hErEgyx+mtw5XSaSJJlRccekuOveGyvREj8wQ2k/EMPiX81lzEwWRmSlQBpBK6PPF/Lz8taB8Wu66KUDAi40=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWAJKtE8YSB9ZPHgh7utmVbiz7nrGeO5qKmCPvE76otl0bZioX
	nctLVHdRx1RZoHC/Qh8n17f5OiDMqkahBqLP9CbJQhYy0ibt3pgcE/wWb5B4s0jmefjDVl6rIuw
	18dGKULK25qFFxpPJlamrGRxLwNBp8eaNL85OdzhYjsoi414cHdTQGS/xwU+7IzIG4HQ=
X-Gm-Gg: AZFdTZcVPoMYZswvhZVTw1nZ96+GUio9f4SwZ3JBGE5il1fRI5xj+HLqpB3kW6aGmkY
	6nQLu8oLBCkHZNT89yf1yMWw5EEJKgy0yX0W3Wvw2tr6pDklbGkCCx7jkhDckEWOAYz/Afd9aYE
	4xZEyQ/7DAo2L72+XmRKfoFsI0IjtyszGfgYQkdbxC0aDLzVnOJRdHQsIdAVaBPSRDIvpo5a/eC
	cCCFo/9Wg1/UvDla4X4BCbki6olvhU9njVH/7tKZt5HezGKes39gEpxQzgANiut0ELVpfVeN3CU
	zsWs5djLq3tmnhTzYdF2/PlZZfpcpyBHzikJ0jCio5ceUwX5bDehLmFqFklskwT+sU42YgCXxBc
	k+7L2O84sQoga2lb7nTcpF2zDW3oasvvgXvfzqAX1TtujIvCqj6YX0fA6hHTgByPKYzOllYQsfZ
	0cwVMm2iNX/d1TDAumZTOfs6qkc96d11O3cnS3T5G5NmW6q0XEQpVSEsfeaAQihQ79BEHhGgCz
X-Received: by 2002:a05:620a:7084:b0:94a:7620:2b91 with SMTP id af79cd13be357-94e6e00589bmr1193896585a.34.1797594993617;
        Fri, 18 Dec 2026 03:56:33 -0800 (PST)
X-Received: by 2002:a05:620a:7084:b0:94a:7620:2b91 with SMTP id af79cd13be357-94e6e00589bmr1193892685a.34.1797594993090;
        Fri, 18 Dec 2026 03:56:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:46 +0200
Subject: [PATCH v2 23/26] media: iris: release internal buffers before
 ending a Gen1 session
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
Message-Id: <20261218-iris-gen1-fixes-v2-23-5eaaf1d8b652@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5719;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=iFGgjEbMvNFeNDtwk2qmZRw/Mb+HAzVXwwtpDi0AhVg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR89Y4Uppe16+cBEkHbJ1n+yjib0izL7mpUXd
 xRk1h9QQLSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfPQAKCRCLPIo+Aiko
 1WE9B/4qXyvVESgvV53bMp1yNCVc5aWnH8bErxbn5u9EwIVpS7L+NBBTAMmWKglFf0wxvkDSLZp
 ed4HpRTObeG4yHEEIv8G/GkMMuk6RfLfSynE4l4NsXUyQoSCsfWWNdIu1S9/tR0K/liHyhPjr6S
 YKQCJAV62eaiJQSS5tppkq5WEs1d/3LZ3c9dnQYoIwCQ5ChPIJYaPDdSAb4lJ6lsSya15JxBED6
 cPnRe+pdNHrZmgXMDEBXkkZgiiRY40u6LEUsIIY23HtUW3HknN1gbLHe4hyv/jK+5J0/EkrYYkf
 j428enppNuKLzs56ioqh7uIprHHNn4RIeIZrj99q7czOzoev
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX931kSkCkUbai
 U+1QAoNDR6fEd21T6rWGLaYX4Ga3jZeNt8IH8p78DUB+ZGWkL3qjRXxAd6jrwGho04pViR18/3U
 uRROPBjpydPRnU05NhBS2mM4fdDB+6jrBPXarXB2yeaRqP6sc7u5rw1oKKaL4X+ZQK9S25uhMGm
 xLvwEysZG/mMiq/6P3glwoH6uai1vq43MLdaEmPGFxVQsEpZmYKoCDp0h/8wuYGSm/nIEaOt/MW
 +ufy1knEaNT1NkafU1rwMSNDArD02uZTDiJ/mmISNojAoL93BaUrFsDFNxnY1eTpUl+g8oH8Ucb
 3yQiEoCu/5FVxnpHqREH3sWf4XtZTt1dgsV3gVx9HO+8kmrHEdFbtkVL7zek3liMtazk5KJb8k+
 X/hGLaLO9mCH+ovRcEtIhUIU9RBCVBTRNYo58i+MEB029VnfC0Fm5hCx2hmCHvdzlhd47TAYw7G
 pYGjdlsjojHJAjZYGmw==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251f72 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=vxPBB8VmUKHOYRW0FwwA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: TLKmOSBbUAgW-UKLJRwuYHgZuLeRLsut
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXyyE97k0K3274
 qxN+0PZmC8XHako3WqpAKVcD4bsQ70t9Jqbvr5peQ/8BZQnN0p7XMF2ZmWoy05B80urgBBYq8QA
 nmK3sz7uL+LhNdjgVHIBlv5fwSfu/5I=
X-Proofpoint-GUID: TLKmOSBbUAgW-UKLJRwuYHgZuLeRLsut
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

When a Gen1 session is closed, the driver sends SYS_SESSION_END and then
frees the scratch and persist buffers it registered with SET_BUFFERS,
without ever releasing them to the firmware. The firmware is left with
references to memory the driver has already unmapped and reuses for the
next sessions.

Release every internal buffer the firmware still holds before ending
the session, as the venus driver does on the same firmware. A failed
release must not keep the other buffers from being released.

The release waits for the firmware with the instance lock dropped, so
another thread can free the next buffer in the list meanwhile. Look the
next one up again after each release. Also re-arm the completion for each
command, so that a late response to an earlier one isn't taken for the
answer, and keep a buffer the firmware refused to release until the
session has ended.

Fixes: 73702f45db81 ("media: iris: allocate, initialize and queue internal buffers")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c     | 38 ++++++++++++++++++----
 drivers/media/platform/qcom/iris/iris_buffer.h     |  1 +
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  8 ++++-
 3 files changed, 40 insertions(+), 7 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index 6137666ed7d7..fb406bf4ea11 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -743,19 +743,27 @@ int iris_destroy_dequeued_internal_buffers(struct iris_inst *inst, u32 plane)
 	return iris_destroy_internal_buffers(inst, plane, false);
 }
 
+static struct iris_buffer *iris_next_queued_buffer(struct iris_buffers *buffers)
+{
+	struct iris_buffer *buffer;
+
+	list_for_each_entry(buffer, &buffers->list, list)
+		if (buffer->attr & BUF_ATTR_QUEUED && !(buffer->attr & BUF_ATTR_PENDING_RELEASE))
+			return buffer;
+
+	return NULL;
+}
+
 static int iris_release_internal_buffers(struct iris_inst *inst,
 					 enum iris_buffer_type buffer_type)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
 	struct iris_buffers *buffers = &inst->buffers[buffer_type];
-	struct iris_buffer *buffer, *next;
+	struct iris_buffer *buffer;
 	int ret;
 
-	list_for_each_entry_safe(buffer, next, &buffers->list, list) {
-		if (buffer->attr & BUF_ATTR_PENDING_RELEASE)
-			continue;
-		if (!(buffer->attr & BUF_ATTR_QUEUED))
-			continue;
+	/* the release may drop inst->lock, so start over for every buffer */
+	while ((buffer = iris_next_queued_buffer(buffers))) {
 		buffer->attr |= BUF_ATTR_PENDING_RELEASE;
 		ret = hfi_ops->session_release_buf(inst, buffer);
 		if (ret) {
@@ -767,6 +775,24 @@ static int iris_release_internal_buffers(struct iris_inst *inst,
 	return 0;
 }
 
+void iris_release_queued_internal_buffers(struct iris_inst *inst)
+{
+	const u32 planes[] = { V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE,
+			       V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE };
+	const u32 *internal_buf_type;
+	u32 i, j, internal_buffer_count;
+
+	for (i = 0; i < ARRAY_SIZE(planes); i++) {
+		iris_get_int_buf_tbl(inst, planes[i], &internal_buf_type,
+				     &internal_buffer_count);
+
+		for (j = 0; j < internal_buffer_count; j++)
+			iris_release_internal_buffers(inst, internal_buf_type[j]);
+	}
+
+	iris_release_internal_buffers(inst, inst->domain == DECODER ? BUF_PERSIST : BUF_ARP);
+}
+
 static int iris_release_input_internal_buffers(struct iris_inst *inst)
 {
 	const u32 *internal_buf_type;
diff --git a/drivers/media/platform/qcom/iris/iris_buffer.h b/drivers/media/platform/qcom/iris/iris_buffer.h
index cf6e27f79f7d..3fb8f4e78a8f 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_buffer.h
@@ -118,6 +118,7 @@ int iris_queue_dequeued_internal_buffers(struct iris_inst *inst, enum iris_buffe
 void iris_destroy_internal_buffer(struct iris_inst *inst, struct iris_buffer *buffer);
 void iris_retire_dpb(struct iris_inst *inst, struct iris_buffer *buffer);
 void iris_free_retired_dpbs(struct iris_inst *inst);
+void iris_release_queued_internal_buffers(struct iris_inst *inst);
 int iris_destroy_all_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_destroy_dequeued_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_alloc_and_queue_persist_bufs(struct iris_inst *inst, enum iris_buffer_type buf_type);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index c540323d00f0..df497e60dcb5 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -143,6 +143,10 @@ static int iris_hfi_gen1_session_close(struct iris_inst *inst)
 {
 	struct hfi_session_pkt packet;
 
+	iris_release_queued_internal_buffers(inst);
+
+	reinit_completion(&inst->completion);
+
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SYS_SESSION_END);
 
 	return iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);
@@ -451,12 +455,14 @@ static int iris_hfi_gen1_session_unset_buffers(struct iris_inst *inst, struct ir
 	pkt->response_req = true;
 	pkt->buffer_type = buffer_type;
 
+	reinit_completion(&inst->completion);
+
 	ret = iris_hfi_queue_cmd_write(inst, pkt, pkt->shdr.hdr.size);
 	if (ret)
 		goto exit;
 
 	ret = iris_wait_for_session_response(inst, false);
-	if (!ret)
+	if (!ret && inst->state != IRIS_INST_ERROR)
 		iris_destroy_internal_buffer(inst, buf);
 
 exit:

-- 
2.47.3

