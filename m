Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444303;
	b=rRpYtNcRMXFTC+dGj5Yy1bvaGC21QtH2jdWPQ91HnZuuItZom3yeGr4L6Ct3gtk8PrkN
	 oP+QOo19+eCYx1y2mMeSEFNKxgrxY6C5NmMJXGFF96cf/PoWtyl/rKiCWmltAp9oePXjv
	 bVrXeAx2QRRTmPMQ1XaYReGHh47isiFFIq+hXUGv+t5bRuu9cEgHzXuCMlt+B56B4goHO
	 tYnP2Dm6SGD5/oVnzO04HOSjVh4UByBbE/QzEJ0R73KvNA/q8T2EBJL32vY1ojfCRrD/K
	 zj1WdQiNd3L3MS/LsXvn/ytPDfJZCs0SIObLw8VYCTmES9Gohe/NSq6RKdOjgddYdGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8QQkclNX1mzPGs4HE1iKwC1hMpfAxhLDw5+WAR90jBs=;
	b=fL+8cDkMKVTRkAVFip7RSF9t6WePZqXR6KOP+6J7mzrca414yCTEvQfRJHSpnKtwgqNr
	 ShyxzLlosavm8GLsAnbHRMeSRvnJAZatlC9RivvUQ09HKaUu0/s9RSFFK0eVwUq5Hq8IZ
	 1GiWL1jRElKDdYx1+ka6kHMsoI866FeU2PXq8WTemhQsIjkTwzRJbjFFq0B2UGM5JCGBd
	 oAaPQ4s1A49+/oEA9btxLEW5pgNBESYlsxQWAvnfsuFe9YwumWPkjIYup1PPyXeD8PCge
	 qrad5NMXFrFD0IaDWBfk1UVbwxmlTt/1lBTLzKLi9Rgwfv1opd6+d6rU4PTSao1ssHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bkyYD4Nr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZs93gUA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B7D606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B7D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bkyYD4Nr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZs93gUA
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pSIf2618652
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:51:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8QQkclNX1mz
	PGs4HE1iKwC1hMpfAxhLDw5+WAR90jBs=; b=bkyYD4NrQP/aXCxW2NiSXe3/bc9
	CcwfGko44AcxJoAvpbK8R+dMLI7K//V+hm1YS5Rm1Jhy8qJkc+ojOGdYdgArUHBK
	ohoQ6IkzuF67hTCaMUIDTcJMyjFjRnGFUZH+syXZXq9eI46O1vxFBZJl90n8K9rR
	gXiF2uvO70Gzd4LjKVocNXcTi+qFhAjJAauiY2dFKcH8qqsQpPEQWIurVFaRwpau
	fyCdpAJLGPGunmrVj87esIkYNZb+RqLnZPvLvJ7GcEkvd1jCGXQ+bHQKAXQDBAjv
	GqmcpVFCN/tpN7aqLP5EI4CXQx0tfmNDAQjyxirIiCTQYtD7pqtXUxRQrKg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0vcqj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:51:41 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2560f4971so2654760b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798444301; x=1799049101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8QQkclNX1mzPGs4HE1iKwC1hMpfAxhLDw5+WAR90jBs=;
        b=SZs93gUAm4fFcrSFPxpDGpERGZUSS/oyXoJ9XM/oEi3yrcC/ka6VgKntI2OsHTjeb/
         8+fNoqcMnzWMSE1ZIrYdc0t9mAhg6d1BcQQmPvDYe1Z9ez0r9tguBExuZZ13nVbcuIBf
         puMtXQsmXlAlhI/ZRpIPHja2eYshUiLM/SJxC7Lx8sD7fZL0OkKLuqnHh3cq/lpkWGYV
         C6kRti/yML6g6VvXUNxc5lp9xD6H/d1x7yewX/PU8d4hOXmyzIgC2svqiYWhQ0sm5rkn
         naeEpXGg3suLrpxovvF/nDWABt8F2ASGoPw/O+bcoEOhHGVBOKmKW8a/+c0k97hTVzaL
         TBmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444301; x=1799049101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8QQkclNX1mzPGs4HE1iKwC1hMpfAxhLDw5+WAR90jBs=;
        b=0QNEkXPVpZsRl/qzpI5IwlsQwpuvOs8yopkwa+lEUz/6gV/K4CiH6PZQiLCSo6CDQQ
         bWMgat41gwP2zx5xC0l8QjiEvldvlPpnRQ7/FQWQ9gMxHr0q82QNJbxwwctuZ6D64/E2
         Ny4DubPUvizFsH7zLAlZQp8NRSNm8QpmZTk8UMTWz7n7hSeJaqaDGQ6N+3UGp7dqjFDO
         tArxZsmkzT/1n/s+4OinAl9RTK7yUguVPSuR9zWdcRWGaj9FdoHh1ti9rDc0axrEiSp8
         9k1BNuhw1ooru/XZo/jjiFPK23VlyeNZVAWzSvYxdRZ+QDIapV1WmJ1oR/KEiWmgHtsu
         fNYQ==
X-Forwarded-Encrypted: i=1; AL+hErG4wkcPyTMcap4L7on/VxQxy6EGMYTu41gWzPEM2ciOwV+SJHtfiHapgH1lgIE6w2mRzjiMb0aDjy39dgY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUMir1CmRpPkEYKHRLynFo1MxbpLS6lkYcDA+8JvdXqSr664IB
	o+RL2mbAzeENuNwmL7fm0KVvTsYETS622F+0KIdz8EAniF76Nk+BADBd+p/8mVAFZENn6kKmmtC
	Nki9wyPqLDDOxD0SLZgUs0kPD5MdyJyoA9x9e+GMlRpiUDCWROqXhtYFb4O8Zapir640=
X-Gm-Gg: AZFdTZdjV/hrvIW2Nri8rNTA9rqECgSTlxKdrbjkP1IHBmIW91g3m+AS4UwgoTX+UCs
	/S7jiwo1mtIuSfZGnvYILuizQYORhI9cqt+QiJpQpHY1pVCTfUAAnz7ReEhTYbAV7Dn27krd/Fg
	1ZRZ7UBbCuX8Mp1ed37MlJqn4sY0RmPmbqAkEi4ZySYTDIZ/kbj1PUa6SOhxcMd/b8wl3N8hTBi
	wQbOH8yVI88dF7ai5+oAw3bzdUE7pe4b7tFSZLl+/JAVZ6/zze6Be5h1ZjhE4Gh0T0jzfLWTv/k
	7auyyWYollTk0BOAiBmnVuTMf5HZlbPM0Qn1UFE1YVlK2MyWQteyAcYIVZGdDLJqWGLs1Bcl6LD
	v6WRHx1f6ZJ89Nfg5FUp8CTEw2wouZeACo32EwsfnBsePhET/Uqdw4j5323xnDW5t26cNlkTo8g
	h6Vp0=
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3bbbb22701amr14460016a91.10.1798444300617;
        Sun, 27 Dec 2026 23:51:40 -0800 (PST)
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3bbbb22701amr14460001a91.10.1798444300138;
        Sun, 27 Dec 2026 23:51:40 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm45426172a91.10.2026.12.27.23.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:39 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v2 2/4] firmware: arm: scmi: mailbox: Use scmi_chan_lock for chan_lock
Date: Mon, 28 Dec 2026 15:51:14 +0800
Message-ID: <20261228075119.171128-3-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
References: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b32150d cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=qYjGkt_71eyILH-5Dk0A:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX537u8hn8HlpF
 nm07AfSZXEOInKlweT5Q/2mS9fp5bXt8BrGl6VP4bsP8L5eD9Dy3Dv6UV2I+r0OZP2pJFl6Er9L
 ozRWAHzi6wssdlLT/EN6oYLss0AqGioqVnfMR6CjNHgXb3p6SVLL/KpVL1lLh04WBFMWn8r7Xrq
 NxPAuY2QjU620qctptMMqOjmgHebAafuMtzQJkeZ+tDggp5fLq1ov8Otcv0TkE6mEMywPmtKFlx
 +TQjNpZaTeUReQJEGkxyJ//i815kDj83hxZ6BT4kj3Oe/YNUqlz7HvNVCviu9Ms/m2QRU65Wicd
 XgHWh2NSo5HItS/ZwPkPc7sh2JPoLazMbtw0K47yQVl9s7E3CSqR+qP0ZPLZE52DK6ifT7td3SO
 JJw8DmnhnzGbny8sUwXMleuiRk9zHBl4qE5zErUZTWsDLRgZGBEWVR9Gny/LAATN0bKdZIMLmbv
 g3dx5P03zLnbbU27/2Q==
X-Proofpoint-GUID: XMcZSXAO8qOEuUHWprthQwWsqXuxqG8-
X-Proofpoint-ORIG-GUID: XMcZSXAO8qOEuUHWprthQwWsqXuxqG8-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX1bouKBPfXNel
 xBLxzTOBVdioQtWbwEJKSJg+fso7LZudtysyDpX3Rxb5jMQIr40eV1SxRiEIO6ICbbH6LGwU9/f
 qNcPLn9D2xFdHPGfjPY9vuFdN3zs4q8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280030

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

Fix this by using struct scmi_chan_lock for chan_lock: it is a binary
semaphore, which may be released from another context, when Raw mode
support is built in, and stays a mutex otherwise.

Fixes: da1642bc97c4 ("firmware: arm_scmi: Queue in scmi layer for mailbox implementation")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/mailbox.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/mailbox.c b/drivers/firmware/arm/scmi/transports/mailbox.c
index b12bd07c2867..2b83dbf58818 100644
--- a/drivers/firmware/arm/scmi/transports/mailbox.c
+++ b/drivers/firmware/arm/scmi/transports/mailbox.c
@@ -35,7 +35,7 @@ struct scmi_mailbox {
 	struct mbox_chan *chan_platform_receiver;
 	struct scmi_chan_info *cinfo;
 	struct scmi_shared_mem __iomem *shmem;
-	struct mutex chan_lock;
+	struct scmi_chan_lock chan_lock;
 	struct scmi_shmem_io_ops *io_ops;
 };
 
@@ -221,7 +221,7 @@ static int mailbox_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
 
 	cinfo->transport_info = smbox;
 	smbox->cinfo = cinfo;
-	mutex_init(&smbox->chan_lock);
+	scmi_chan_lock_init(&smbox->chan_lock);
 
 	smbox->chan = mbox_request_channel(cl, tx ? 0 : p2a_chan);
 	if (IS_ERR(smbox->chan)) {
@@ -300,12 +300,12 @@ static int mailbox_send_message(struct scmi_chan_info *cinfo,
 	 * messages are queued up the clock starts on all messages instead of
 	 * only the one inflight.
 	 */
-	mutex_lock(&smbox->chan_lock);
+	scmi_chan_lock(&smbox->chan_lock);
 
 	ret = mbox_send_message(smbox->chan, xfer);
 	/* mbox_send_message returns non-negative value on success */
 	if (ret < 0) {
-		mutex_unlock(&smbox->chan_lock);
+		scmi_chan_unlock(&smbox->chan_lock);
 		return ret;
 	}
 
@@ -320,7 +320,7 @@ static void mailbox_mark_txdone(struct scmi_chan_info *cinfo, int ret,
 	mbox_client_txdone(smbox->chan, ret);
 
 	/* Release channel */
-	mutex_unlock(&smbox->chan_lock);
+	scmi_chan_unlock(&smbox->chan_lock);
 }
 
 static void mailbox_fetch_response(struct scmi_chan_info *cinfo,
-- 
2.43.0

