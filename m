Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107330;
	b=pjPAK4+9BVBK3AJAnWe2Rx9G/OHLY1vNIWYIDhRxJzinfs/+j4hrWWd6PMPVWcFAxHdt
	 QPNVSJ9dFBx75EDrcjAZhRXBBH/YQ68oy4ZRWNFMkyHE1rKGNT34QnrEjSj2eSNfeqR1s
	 UQGbHiHn0UYjwRPmgxrfQ8cBh2NZ2AHdtkJTbQZ54U5b/2GtsWkrvPEr+Rx8W/MyCzNjE
	 UBUpO8cIaEDID8ubftjy6p85cNrDMcxwyKQXHN4zBNlcFh1ZdnokL5GPZ/+yM5C2GtX//
	 b8Kjp67i8q+bSCz8i6cztDEl4iyZ9Vps3H6r4s9IISGTLPr/bJcqLJM+Gr3ES+af8lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107330;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Rkixsbh4AqcfmdBvsh9YWRUVFJLCjRawPUnEPoW9waU=;
	b=VS2r948pwzeYt8DeqLoGA5tS+iESP0W6nwFdbzCuBl4XDJgQfpNsfcdgSQE2eqZopEbx
	 8MHj+Jr+35hdtE5VgNb8xMgzXZQrdwNMWip2tAvpKTGgVQpv73wl65e6C2KrfXy0jlyFZ
	 qLHT9MKPtqF67kmg2izAcKpkfpLK1OH03XbPQ5uXi6Rc2stc7wOrqVl4y7JpeHY1xxLET
	 P+v2Y+aaAKIgUMXvf43D2NGuTy5vD0pe6uJJCOFCBEKv+hRK3lWEvfkNB+BKG6Y/cpUeY
	 Ocx3GoPBkRpPLElK2BttSXDrqcOUkC7HRavCntinZagwd4McbjPtJx4Lr+Q1EEf8sxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DlvA0cWY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fkik6yO3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420DF606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 420DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DlvA0cWY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fkik6yO3
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93cVZ143022
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:15:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Rkixsbh4Aqc
	fmdBvsh9YWRUVFJLCjRawPUnEPoW9waU=; b=DlvA0cWY8eI+TvKDcbFuJFHUcWl
	YesDJAuubIx6cM47p8yfMuNKiPdkNFWj/Fmcw1DNxWOMGtLVA5OYiJQz4PjpfaOw
	Rii+rgtaALOVTJZvsstmZFgbJSs26CXf6imqp5nJB5rksPqO+F+Gs1dqqKrI85cA
	6J4QnzKGTDyiuSgaFRi/u4ifWLVw3oQNCju8FJSaxYaWa8SFZBBSLf7slif9hUYL
	i/iTApt+gPgt2rSSUptBGz/+qoWXETIyzL8M/MweNE1mvzfFce8wdvtLsaZjljGz
	20DkmDwDsbMsLr5H5952YUxb9JG4ddGHT/UZ2BFl1Avvk5IwCuAr5VWqW7A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2jbtv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:15:29 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so1983283a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798107328; x=1798712128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rkixsbh4AqcfmdBvsh9YWRUVFJLCjRawPUnEPoW9waU=;
        b=Fkik6yO3r6ANzVvOC+PuLoQkLhHyVGXlQ8u4VN7SI9YfFALU7D2FwE6qYuQQ/5HpXD
         5bG5S/wpdb9Xh4SRN+3t5CxiyOGlwsA16O3Hofd4bugDokLN8VFo8nz+naCVgFbI2BYM
         d422+6LCzOOlHq4vsbVQoUrLyWSaEdpHMWT/ej+46dQDT5V3IMsmbZ6JrGfKcfPKTS5r
         4xHL+0mW0jy1v7q65g+Xo4GkSHnRAVqmcLKBEoMF9hM8/3mVgCnCgCXBGYVlZ4hMTiqv
         gOWC0P2lKeTj+wAtGqcAcuTKozndqAwD28EAZks1yX9lFMPO+tkostENyXY02WzzLFcl
         nBKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107328; x=1798712128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rkixsbh4AqcfmdBvsh9YWRUVFJLCjRawPUnEPoW9waU=;
        b=X6GrrcSmkWgBxUZ7Tkr41iz58i6h0w+j+dt4Yxq0grlSa8aExTVadrfPtIktN8mFW7
         3rje6Y/eYiRwGbycCudE6MbCi1zj786yeC9kBD/EDJyKiHu0i97+oeucEAu3VCjRo0XT
         xD2SZUvpov2WHZKVJXCxYsYWMwEu8GABPKxPphVNKVL9/eL1T+wPxju7+DqLBYS5Eyu+
         LLh603EFyQgyKat8Y4XvZedsoQRAJql4w9Ir0zWZqLJUWuy8xtglJhiDnYCRRns+GtZ8
         O7CDnQnA+NLzFkxHZ/Icn2/sVtpsFdmGlIcDcYX/+6u5wD7ReJmvUYAgxq+R4Pafz5lw
         WUug==
X-Forwarded-Encrypted: i=1; AL+hErHVtGDnz1mDeSLeNhJcUxSgQ10WIui7njDfUw8PWUzxtiHr3d/fHCVaXI7ge8PaN3rtREEAAXHHpIZovaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsxB6XIBATnSKFOwl6gD0WrWHb8WMGnP+YVM4bCw0HOO9KMeLs
	yQV3yn3qmPMjxZO/aRg0MEn4xJen/CRdoXI9HMiokQ5MUQpJEYMLBoa3wweldVPtlu2QzNOpLR2
	SqVO+o8mqX6g+SXA7zMG0qtQ/ziBIwpdjGNhY5nO2Gj7t8/ZvUuCJ4Tivxeni7gAdzLA=
X-Gm-Gg: AZFdTZepbs92oSMjYXlyMx3LBM4PyINg0CssKdB60wKIz3b4JIcU0mn4PU+OU3RHzqs
	1WLsQkjRDnSz2goXBMTh3MrDP6JA/y5ONu9Pawj3Qr1HVw8M8AvG5IfvCUyIbjB9Ngts6lveRWz
	vZNU36s4QYPynIq1AO5PCPdYHTxSVXno2U6Yhbjn3NuwMLy3Fp7HOsAhPdgMmr1+vxxAsr3I873
	QiB4VeiUObX7AhVa8P17aqUR6Jd+5HVzUC8e9Jb5I8z4lho6J4gZMZCNtO/5NFDfKWG9Dpc+9+x
	mXi7q5RVolJIOioLrkS1ssrs4ut3bYTmJov5wrFGKRi7M3p06jP0yWo4AiabdqEf8nttP+EcDOv
	QMT18lQmdMn78hqW496GMHTKMsHN4lBXRsFDaH/IN1vI/JChcJ+Qhghs1+gfnj2OyDRoergmMtQ
	YtU5w=
X-Received: by 2002:a17:903:37c4:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f7721278a8mr73432165ad.34.1798107328064;
        Thu, 24 Dec 2026 02:15:28 -0800 (PST)
X-Received: by 2002:a17:903:37c4:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f7721278a8mr73431995ad.34.1798107327606;
        Thu, 24 Dec 2026 02:15:27 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm105993755ad.49.2026.12.24.02.15.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:15:27 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, bigeasy@linutronix.de,
        rostedt@goodmis.org, clrkwllms@kernel.org, jenswi@kernel.org,
        sumit.garg@oss.qualcomm.com, justin.chen@broadcom.com,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/3] firmware: arm: scmi: mailbox: Use a semaphore for chan_lock
Date: Thu, 24 Dec 2026 18:15:06 +0800
Message-ID: <20261224101510.787235-2-xin.liu@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX1VQgPx3fRMEd
 5U+Agcrk+1b+CLMwNmh3Br63pE0j/aiJDbQCvkXXnQ5sKlSTeJ6Ge/MoVBl1I7VuZVLMsuLDmyR
 paXXL9z2283l+bRQLPT/l6FB8cEywcikegouk12QQZHAi2NxkknX/BKyIDiFj8XpyLHxERrx8I5
 DaPes9QgZsrspOHpVY4H1LwzSX0o3hkOtlwHJpClbFPTpa+3Tdf4SRZ9eykPsjSZyUrBKvY9xG/
 mclQOeWIw1itmkmj/S1QIv5bvAoSI3CKbopWbqJ6sCMnFz0hY2ZiZU9Pb2opCAbfc7aPk/+xBMI
 IokY9eNFIgQIGlV+Le8nE5Bf0XNSejMmdMYN4OjlPbYDVIpUrpHxu8r9EdA6K7556k/Kl8KMqkN
 iQI8/5tV1y/SiesT1TT46Wtry8P9nGxscxg5HsHcvooCzIBKp5kN3g14umzcLtqX0AanaMI1UNm
 O6qgvRTZfOfuJX+xjuA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX3NPnoHj9j6hK
 ORRtUHSj2LcnrKsU9RkGkARZ5GjLYhmu1PFgu23KT9tb/R49HgR1sH7u1FnX9fx3JSZgUG3LVXW
 6o2/gO0SjONkU89jSNxT/C07PRuXvn4=
X-Proofpoint-GUID: 0G2dYpgWDzBx43VIWO3OOvJeHDBgFEdV
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cf0c1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=GsLh-GQzOUoLrTaVa2AA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: 0G2dYpgWDzBx43VIWO3OOvJeHDBgFEdV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240040

chan_lock is taken in mailbox_send_message() and released in
mailbox_mark_txdone(). On the regular transfer path both run in the
same task, but SCMI Raw mode calls .mark_txdone() from its deferred
worker, scmi_xfer_raw_worker(), so the mutex is released by a task that
does not own it.

On PREEMPT_RT, where the mutex is an rtmutex, a task that writes two Raw
messages back to back, before the worker has released the lock taken
for the first one, then blocks on a lock it owns itself. On a Qualcomm
Hamoa IoT EVK with CONFIG_ARM_SCMI_RAW_MODE_SUPPORT_COEX=y, two BASE
PROTOCOL_VERSION commands written from one shell:

  ( exec 3<>/sys/kernel/debug/scmi/0/raw/message
    printf '\000\100\000\000' >&3; printf '\000\100\004\000' >&3 ) &

trigger:

  WARNING: kernel/locking/rtmutex.c:1698 at __rt_mutex_slowlock_locked.constprop.0+0x158/0x188, CPU#2: sh/1003
  rtmutex deadlock detected
  CPU: 2 UID: 0 PID: 1003 Comm: sh Not tainted 7.4.0-next-20261221 #1 PREEMPT_{RT,(full)}
  Hardware name: Qualcomm Technologies, Inc. Hamoa IoT EVK (DT)
  Call trace:
    __rt_mutex_slowlock_locked.constprop.0+0x158/0x188 (P)
    rt_mutex_slowlock.constprop.0+0x60/0xe8
    mutex_lock+0x58/0x64
    mailbox_send_message+0x2c/0x7c
    scmi_dbg_raw_mode_common_write.isra.0+0x2cc/0x4c0
    scmi_dbg_raw_mode_message_write+0x20/0x2c
    full_proxy_write+0x70/0xac
    vfs_write+0xd4/0x43c

and the writer never returns.

Without PREEMPT_RT the same sequence does not hang, as the second
mutex_lock() just waits for the worker, but the release is still done
by a task that does not own the mutex. With CONFIG_DEBUG_MUTEXES=y:

  DEBUG_LOCKS_WARN_ON(__owner_task(owner) != get_current())
  WARNING: kernel/locking/mutex.c:1009 at __mutex_unlock_slowpath.isra.0+0x240/0x404, CPU#9: kworker/u55:0/148
  CPU: 9 UID: 0 PID: 148 Comm: kworker/u55:0 Not tainted 7.4.0-next-20261221 #2 PREEMPT(full)
  Hardware name: Qualcomm Technologies, Inc. Hamoa IoT EVK (DT)
  Workqueue: scmi-raw-wait-wq-0 scmi_xfer_raw_worker
  Call trace:
    __mutex_unlock_slowpath.isra.0+0x240/0x404 (P)
    mutex_unlock+0x54/0x60
    mailbox_mark_txdone+0x28/0x38
    scmi_xfer_raw_worker+0x9c/0x234
    process_one_work+0x18c/0x2ec

Fix this by using a binary semaphore for chan_lock: it serializes the
channel in the same way and may be released from another context.

Fixes: da1642bc97c4 ("firmware: arm_scmi: Queue in scmi layer for mailbox implementation")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/mailbox.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/mailbox.c b/drivers/firmware/arm/scmi/transports/mailbox.c
index b12bd07c2867..6f0f008930fb 100644
--- a/drivers/firmware/arm/scmi/transports/mailbox.c
+++ b/drivers/firmware/arm/scmi/transports/mailbox.c
@@ -12,6 +12,7 @@
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/platform_device.h>
+#include <linux/semaphore.h>
 #include <linux/slab.h>
 
 #include "../common.h"
@@ -25,7 +26,10 @@
  * @chan_platform_receiver: Optional Platform Receiver mailbox unidirectional channel
  * @cinfo: SCMI channel info
  * @shmem: Transmit/Receive shared memory area
- * @chan_lock: Lock that prevents multiple xfers from being queued
+ * @chan_lock: Lock that prevents multiple xfers from being queued. A semaphore
+ *	       rather than a mutex: it is taken in .send_message() and released in
+ *	       .mark_txdone(), which SCMI Raw mode calls from its deferred worker,
+ *	       not from the task that sent the message.
  * @io_ops: Transport specific I/O operations
  */
 struct scmi_mailbox {
@@ -35,7 +39,7 @@ struct scmi_mailbox {
 	struct mbox_chan *chan_platform_receiver;
 	struct scmi_chan_info *cinfo;
 	struct scmi_shared_mem __iomem *shmem;
-	struct mutex chan_lock;
+	struct semaphore chan_lock;
 	struct scmi_shmem_io_ops *io_ops;
 };
 
@@ -221,7 +225,7 @@ static int mailbox_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
 
 	cinfo->transport_info = smbox;
 	smbox->cinfo = cinfo;
-	mutex_init(&smbox->chan_lock);
+	sema_init(&smbox->chan_lock, 1);
 
 	smbox->chan = mbox_request_channel(cl, tx ? 0 : p2a_chan);
 	if (IS_ERR(smbox->chan)) {
@@ -300,12 +304,12 @@ static int mailbox_send_message(struct scmi_chan_info *cinfo,
 	 * messages are queued up the clock starts on all messages instead of
 	 * only the one inflight.
 	 */
-	mutex_lock(&smbox->chan_lock);
+	down(&smbox->chan_lock);
 
 	ret = mbox_send_message(smbox->chan, xfer);
 	/* mbox_send_message returns non-negative value on success */
 	if (ret < 0) {
-		mutex_unlock(&smbox->chan_lock);
+		up(&smbox->chan_lock);
 		return ret;
 	}
 
@@ -320,7 +324,7 @@ static void mailbox_mark_txdone(struct scmi_chan_info *cinfo, int ret,
 	mbox_client_txdone(smbox->chan, ret);
 
 	/* Release channel */
-	mutex_unlock(&smbox->chan_lock);
+	up(&smbox->chan_lock);
 }
 
 static void mailbox_fetch_response(struct scmi_chan_info *cinfo,
-- 
2.43.0

