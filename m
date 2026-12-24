Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107335;
	b=s4gi2TwU0UO4d+8UE4z5PNPzM7Al0BUoyuNhUQdXNg4bnYfea++LgsybXuKtnX4SQPlB
	 oWpNGWqO7+pDLK/197JmRqTw55lR3kX/dapeTZsww753gqYV0mfeMVzcgDvqWTEYij4yg
	 DbMykaXtQbhn0WeVk5DJjZOgTmoydK5aQdXVbzvCTnt26j/hMj1OC+YCeMV+oAOp6MYSH
	 /a/VYl/iRO0dWyx7aOIjCptjaDciL6lSJ+krk9xAJCivKCZTen3Da0t0DIa20fTBAqPK1
	 KUrgt5ujISucsezYm/umNe6oNBarwfCKUt68cpoX90iATKah314GHNX2Ofw0rtJ0ovQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107335;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DUwQJ4Rx/zNO3qD/H/ZPTbf02Bp0amuyucTmNIwHnN8=;
	b=AFxQkvfOIkToxBsdP09HNvclRhHbOKxGqoBaN8YJe5kAh5uRuDJAhPfnsUkyec1L2urO
	 CwXdMjgamKoWts+w+LF7LDTqF1ED5166O/kA6l3m3M5kL/90nm8vWrWVKCJmhCe8VN+/O
	 YLGZo1SPHRwSgfnR2kRqWyfhwwNlNcRm/PJJUB/E/4Lt1x1g/dVkkxS6GJk8eomvGcclb
	 SrvmCO4sDXWzvVG4gFYESEVfip2/CV1lQCWMqGrZr6ToUD+Z2weR1cni9xUao4y6M/qcQ
	 NUs69jMqGZKu7uzsftZ1Q6b9/dwRV5cTgqJ+7BMME1swioehZ6XJ8cYE58L75zNeadg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5ujbQbA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L0Djlm1d;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51931606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51931606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5ujbQbA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L0Djlm1d
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93b8t1284198
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:15:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=DUwQJ4Rx/zN
	O3qD/H/ZPTbf02Bp0amuyucTmNIwHnN8=; b=O5ujbQbALrY4uKOubRTvDqDP4Fh
	ElirRBL0HQbMJlcKVMOhMTXIj4hvgmtG7ayRMdCLGu+Qv42oL/2XN+S92RKA6wYh
	8NK1tOtH4xDgAbJUS1nZPI5DUgd3slkrvt0/rMfAoJVWGgFlEjYYr/YMwBDmTYgt
	c+a4adFKUew8I9o+FksxWcyA2EV46cLW/5BbSA9qbChFwgl5hwe4nWLO/GVD5t6y
	756c9fMLTWKG21uAxrc+EOtmWw1BjTBqmfyYFw+tsUeiqtM5NDgkAXsfmPJyQK/v
	4UmjbvqYnYPMgi7M4Jz1sEuHhChrjRA4pwho1LcIWVnhcMpLzvvMwCybstA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stcmhc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:15:34 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso38958225ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798107333; x=1798712133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DUwQJ4Rx/zNO3qD/H/ZPTbf02Bp0amuyucTmNIwHnN8=;
        b=L0Djlm1d9C4RjfifSG3QWqSyKJ2smaLjS+owYXHN3AEUAPylbADeMMyxekt4e5361q
         HRWwo42YgPYtxu5D7m6U+CGJTpSQiV+RiGbJ0Ta8Bc33k1KQT1cyBPmBcDx2Sq/k0fNf
         Cw6oJx4GRas4xpBf5TqPnExv77OhKJ5uI20y+92AXDGKv9hk43aeIbJEasRsOq9KAniW
         w4BEuhn44YAZEp6wMkeI/jWyrJyxWCte5otuEhgCwH3HZgo1hIhO3ZVSn8F1M7Wh/InX
         Io2rXMePxhF0b4QZHAMA7Fnw963OBuqKoHpEAsJjiqrannHyLoI2bFr1QPca9okImNr/
         ZWPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107333; x=1798712133;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DUwQJ4Rx/zNO3qD/H/ZPTbf02Bp0amuyucTmNIwHnN8=;
        b=GJZe8vp5/ocSU6y8rCDtI9bUtvqxZyuIgcnTvfejbrs54BFbrC9x4UOIJYlb5uHgMA
         c430TjhmO3CtMNzWQVxE1N8FmgJzf2YiaROKwZTPU/N+Fq7P356Gs/5OFHZ87TXSKKVq
         EEzLqkz2FN3iwtKk/9DZO6LMBBZGuh59PUdp+KEDnzvh/73qBQW+EwAv5hMnYcLPmhXH
         uX3M9F+Fpmj0tdoSYghxnlC2BAkONEu/6ati88ut3h8jwjeIhge6P8LMqdjyw8ovvSJA
         64aHty6KSqNyJVTwwjqb3+lOLvCBk7JwD/Sriu+RqN5obvmKRWYuNhx6yqfP2zviJD8v
         r9/g==
X-Forwarded-Encrypted: i=1; AL+hErGbEd4KCtOjUaQa/MM+/z+KXk2gxrN3JvuFltt0uk14hsZkJY7QhtzFvTdUYydxU3MmLcMyJsHm3/0hPhM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXC8aYwy73cTXyY1WDPfu4qh/DHpUnpFRqHkZlNdLb/azUByDi
	us0Gus78bxa3feHxtGiYq3KFs1rYsPkJOWQPddPTJ0YZ343ypGHHzdOtLb+rm1+dhjIQeaUU7Gq
	PzRbr7L1hbjAVhTuF9miipkZrTBKYyfUQwsAh9VhkhANJAbpR1jKtqJCHIygAhmzFsEY=
X-Gm-Gg: AZFdTZfY0/sGjzXq80YYCetsVel27EgXs4XIds3fqcsLLrmIPSAJaocVovbvcVIR2uH
	vAPPHKrvyGO8nQNarvBJTVg5cc40nXoTroPu6I875D5SDrid31BtNe8rx0zhmOpE5cmV143eOwN
	8c+HVutQMCvRqJj9tKFX/LPBxhEV4eAYtUI63rlsl6UKj1BCn0SJx3QdS8pNBmOeuQYgoATKqPE
	TZinSZMXBNwp7S5P1mDjEQcPWhQvk/FQYE9k1reL6XMMH8QWHwUQkRi4YA0tAGeSYJbQ9o9jqEh
	dieLRaAm0j/aS3PCZod1LCufwUfg1tXPFjEk003SjsGi3JJs5sJtE5SzjM4OLtZ2GjI7YOB8BC4
	uTuXcwAahxCjYVqFRSpDIrXjzsfc/Bg7NRS0g3aG+Rgx/er+nfzBVwEy25qmP/YApaVxv51sdEu
	AxF0w=
X-Received: by 2002:a17:902:ec8a:b0:2f0:4200:7bae with SMTP id d9443c01a7336-2f77210e768mr87081075ad.7.1798107333131;
        Thu, 24 Dec 2026 02:15:33 -0800 (PST)
X-Received: by 2002:a17:902:ec8a:b0:2f0:4200:7bae with SMTP id d9443c01a7336-2f77210e768mr87080755ad.7.1798107332616;
        Thu, 24 Dec 2026 02:15:32 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm105993755ad.49.2026.12.24.02.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:15:32 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, bigeasy@linutronix.de,
        rostedt@goodmis.org, clrkwllms@kernel.org, jenswi@kernel.org,
        sumit.garg@oss.qualcomm.com, justin.chen@broadcom.com,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/3] firmware: arm: scmi: optee: Use a semaphore for the channel lock
Date: Thu, 24 Dec 2026 18:15:07 +0800
Message-ID: <20261224101510.787235-3-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
References: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX/5s/deA7Y4OL
 eH3YW55RsD3N+EMUhCd8kIANOMbAVpPN8ZJIlqxbR4I/yD/AuFPIEsBPn2ti8+3pmGoVpfg83Zl
 y8+DKnOtDt/vY1hSSk6lsAgmDiEki0w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX99v9POi11jpR
 O7sP768liBKYIh3Bj9NzWdeSIE+Kjwp7fQEok4Fva+hPIjX3CfFSAw3rPBuj2pjjkffIIEYV6j1
 xPK2djv6JizWVu4nkYhg8NERwhUMBX9x9K+F72VPl9Kdc7BaKi54ENGI/tdlByu7ygG8Vna/uDs
 BJZSFxO3A58rOvywqTgxuGZ6xS4u30a21yx6wVlwwQQwJnEIo7URG0cfun24vTuPuxxcqlWhmbl
 LXfTA76Tw94YHLLxIHMA3FA3tliUMfNettiOOMeZqow1itRdOQzyoj9VcGLLSeqY7cs50hdaKwP
 xTyGzp53Pdm3DgGUesDzPCeBEs7qgvZ0myPDG2950Iqp9APekEEOX7fj2j1CzlkFb41xUJ5G5sZ
 mS7Hq74Q37D9c8emq0/nJqBENm1e+8qwc6KPV3J3V1HygTHBdvAFk/orwESxxyCgpf/osI6HS5q
 ABFBTUS9bxBg153guYA==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2cf0c6 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=TZDI6YuE1UL8V_gXJoAA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: ehQmMZMfbz7pm4EJRDDcqW2T2ex14eFJ
X-Proofpoint-GUID: ehQmMZMfbz7pm4EJRDDcqW2T2ex14eFJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240040

The channel lock mu is taken in scmi_optee_send_message() and released
in scmi_optee_mark_txdone(). SCMI Raw mode calls .mark_txdone() from its
deferred worker, scmi_xfer_raw_worker(), so the mutex is released by a
task that does not own it. On PREEMPT_RT a second Raw message written
by the same task before the worker has released the lock then blocks on
that rtmutex for good, as shown for the mailbox transport in the
previous patch.

The lock cannot be dropped earlier: although OP-TEE has completed the
command when .send_message() returns, in Raw mode the reply is read
from the shared memory by that same worker.

Fix this by using a binary semaphore for the channel lock, as done for
the mailbox transport.

Found by code inspection; not tested on OP-TEE hardware.

Fixes: 3c3d818a9317 ("firmware: arm_scmi: Add core raw transmission support")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/optee.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/optee.c b/drivers/firmware/arm/scmi/transports/optee.c
index c4e9f4a8242a..c3854f4fe880 100644
--- a/drivers/firmware/arm/scmi/transports/optee.c
+++ b/drivers/firmware/arm/scmi/transports/optee.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/semaphore.h>
 #include <linux/slab.h>
 #include <linux/tee_drv.h>
 #include <linux/uuid.h>
@@ -106,7 +107,10 @@ enum scmi_optee_pta_cmd {
  * @tee_session: TEE session identifier
  * @caps: OP-TEE SCMI channel capabilities
  * @rx_len: Response size
- * @mu: Mutex protection on channel access
+ * @mu: Protection on channel access. A semaphore rather than a mutex: it is
+ *   taken in .send_message() and released in .mark_txdone(), which SCMI
+ *   Raw mode calls from its deferred worker, not from the task that sent
+ *   the message.
  * @cinfo: SCMI channel information
  * @req: union for SCMI interface
  * @req.shmem: Virtual base address of the shared memory
@@ -121,7 +125,7 @@ struct scmi_optee_channel {
 	u32 tee_session;
 	u32 caps;
 	u32 rx_len;
-	struct mutex mu;
+	struct semaphore mu;
 	struct scmi_chan_info *cinfo;
 	union {
 		struct scmi_shared_mem __iomem *shmem;
@@ -395,7 +399,7 @@ static int scmi_optee_chan_setup(struct scmi_chan_info *cinfo, struct device *de
 	cinfo->transport_info = channel;
 	channel->cinfo = cinfo;
 	channel->channel_id = channel_id;
-	mutex_init(&channel->mu);
+	sema_init(&channel->mu, 1);
 
 	ret = setup_shmem(dev, cinfo, channel);
 	if (ret)
@@ -466,7 +470,7 @@ static int scmi_optee_send_message(struct scmi_chan_info *cinfo,
 	struct scmi_optee_channel *channel = cinfo->transport_info;
 	int ret;
 
-	mutex_lock(&channel->mu);
+	down(&channel->mu);
 
 	if (channel->tee_shm) {
 		core->msg->tx_prepare(channel->req.msg, xfer);
@@ -479,7 +483,7 @@ static int scmi_optee_send_message(struct scmi_chan_info *cinfo,
 	}
 
 	if (ret)
-		mutex_unlock(&channel->mu);
+		up(&channel->mu);
 
 	return ret;
 }
@@ -502,7 +506,7 @@ static void scmi_optee_mark_txdone(struct scmi_chan_info *cinfo, int ret,
 {
 	struct scmi_optee_channel *channel = cinfo->transport_info;
 
-	mutex_unlock(&channel->mu);
+	up(&channel->mu);
 }
 
 static const struct scmi_transport_ops scmi_optee_ops = {
-- 
2.43.0

