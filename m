Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444309;
	b=wwon6lrqaJJ70/jbj5mz0uilFqS1roeESG27Pc7SlgsQsE1k2+Bm3pZfo/868W6FOILW
	 Ztwfk1SLh9cghEjcGiLoyWE53d2ow3MhHXsMDzvbQLn41bvQRB0sRzXi28P6ifwGZPQMm
	 OXFlOYGBBIVwF2xO2TJX5hs4ZikUm9eE1lMRUhc6aeTFmUz8Lb/RvHReyRuEvb7/nRbtL
	 JRqcv0owLPP5cZZntJsgesrWD1Dlm3wSrnoFLOkvlrDghNT+1Uo1TDJ2oDOau2I9l/nkg
	 MGe8hhAJD5YZCrUPpdViU+uuBXW/ePu7R+p8m/iKbQnrf8Snwj3u8LzOxjZtqFTEtyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444309;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LpWM7AcIjyRoQcLYnaUjkkC6UZTi420Av6CuJlKRHv8=;
	b=CCscnpWMtTBagxye7DociG787ZJgkYJXoBeCjpGCpJ77JTvUtqnzGrZ2/52+1VuKqcaC
	 6OhzRs/qJiq2UdnziC1cfelhE6NMuKv41H8zxTc0+gw+Xd9+5oRUO1zkaon1mIezWhlvg
	 Rm48fkvmsbEEOd8tWoAox14jKN/Yd93qVg1I42UI715lnYtOxoVAMIkrJ3cN7Kws1l1QT
	 y+Q9JhfVximjbxN4WaAoDVTJnu0npDEH6AGy/USSOrPRNndXZalK1qh0/Vgc7UO+ivegx
	 aiwU4260FywEQ7KKsGjQC7sNmtJr5pCxgYQ7ejs2gf4hpjVZ0jylGaywnY4unscKLPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1pivle4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AC9gIpPl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BE2606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1BE2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1pivle4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AC9gIpPl
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pHPt3749617
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:51:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=LpWM7AcIjyR
	oQcLYnaUjkkC6UZTi420Av6CuJlKRHv8=; b=P1pivle46tzjLh32sa74GJxNrmn
	TaHkfaO+3xovluWqhKOeZ15WyOe60GKUahKDH91SpqL0FHkf7m0evGRFYdgupHTz
	lM67/JEa/rr4D+Zu4Ao/6s0jug9ACWnIHdL0jXJJD9fuHRseFoxzsZbcs5HMJc+3
	HaFXc0RgY+spHV2ABR3/GS5uWaiWIdgwmYiSx0lvWenziLP8CMdfdtPmRvVqpii2
	o/12hNNbox9PfvpG1qFOkwM1e+z0OjyStz51awQYBNOqeJ9qN7PM2YKTvdsso/RF
	dfkS7mB+wN3kMyN5xZgZ+VVeV1w1y/Vk2N64ZcL7RU7FEu8rxWfaQyrBWGw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh4ehn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:51:46 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbfd324fd9so3252353a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798444306; x=1799049106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpWM7AcIjyRoQcLYnaUjkkC6UZTi420Av6CuJlKRHv8=;
        b=AC9gIpPl01oWw1Ea6Z7A9WlU3+vuJ/+2Z0wj4wcI/9S6of4wfl7Yx2CiwLjnyNjlKS
         lOaL+Lx1j/n1go6prxKb0nfik4EUbIn4pzyaRRqlDIMI6sgIKxNvCUkmba/8sXppMW1A
         qGfIMNrYGbeq3sMl70dx4mvimlH4I5cEW7f7nvHU28vTYuIW4t2/j7mpCXcYIul99Icx
         9vrIKdI4aoDRxx+/q4EuymxpodDXm7icIgdMNk2VVVv711iEYJCb3KYSyReV9TABlXUX
         vb32llgUoWDvK9FOGQckI39+ipaUSogAzisbzbIByqgXxviyV2O2llmWr5QTnMWZ00Y/
         4f8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444306; x=1799049106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LpWM7AcIjyRoQcLYnaUjkkC6UZTi420Av6CuJlKRHv8=;
        b=oFwFEZQYetV5s23kFbk9shIt+ZkNarZ7EanxG9C6n+Mp+O6gGCq3li5uSFaQ43Wnj3
         jt+bUhm89dtDSP9V3krFK1rGaIUSO2u5UAUGyrkelaSCVYWCpvzZK2/OmkkiY9dmkD5i
         PPuN++TRIGzMZr3aYYZ5zTgkJp/HNnT31bfHrukivyTN8k7VRjl5ewKqARBxskcqOOwA
         uivJhUxQFIwtg11pXgIAO5zZsg/CAnClkDt1WKhCy42OtNlXlnz69NmV2u1m6/tu4t1n
         RGgQrN/Fk37X4KvZQGeUVBprzJMXSRAO0grpoeK6dFBrj9kGZleSkpdZUaXkBfJfrZox
         iQzQ==
X-Forwarded-Encrypted: i=1; AL+hErEznnNHJfqT1pOb4mskBN8zl3thJhK9/xAhJ82uGMUBY7zxMuZdqCoTg4hu5JrIOaU6YkPhydxl79Qyego=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvThktmwDwz2nCVlBZqw1noOePeazVQYEo0XS5v72E0Cpkvsyq
	to/QOm9vvLV5iwsl0iacGzzXSCsgGgTrnJSmKHwWuCp1N2Q/R1EpT+3oYSes0JOvNOulVTIaU2N
	MO6RLGCqpZYKZw118mVQWggSZta8jA/opSY+pW9Rfh8S8dL3u9vY05nccaAo8k5yvG8o=
X-Gm-Gg: AZFdTZfvtdj0M/23BCiLWqD3g77STWZGP2wIyViVTW4lss7GC+kHZ2eX0C4+TJN5Pfd
	jQ/vdMoPqgcYF2qjj+KF9aBIv/6pBnDt5eOm4v+CKzsZ+CiDLGi6ZpAhgFnGRGSiTpmMdEVoh1m
	1JLRUuSS9cJZPYTY4nlu3PTakq1Vq0ewnBaK34vdYF/GqHd7l/Qm9GlkQnTcsRJ4EnAMPBCZa/h
	m+MqI5bXs8QsZEn+mwGtl4wSGra6Ka92EUgZN649rBjCj3AjYklD4+tVITR4ztPuvE4fJj2r+HA
	BNR412rMilS4Fo0CcPYFbM/TIiIUeTI1Vyz/w0GxsqtdNdCPbCdQVUQvP/omO5WcaaxmyYMD3Ve
	g9XJCO0oFrEYQqdq/ZczTu2SehoEutplPqKhyZSv8UaFY9ta3ihxA9C7fzyu8Cm+xX8poLLcLIw
	V43+c=
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3bbbb491063mr14760912a91.40.1798444305682;
        Sun, 27 Dec 2026 23:51:45 -0800 (PST)
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3bbbb491063mr14760900a91.40.1798444305212;
        Sun, 27 Dec 2026 23:51:45 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm45426172a91.10.2026.12.27.23.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:44 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v2 3/4] firmware: arm: scmi: optee: Use scmi_chan_lock for the channel lock
Date: Mon, 28 Dec 2026 15:51:15 +0800
Message-ID: <20261228075119.171128-4-xin.liu@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfXwe/jhKiwmxJ4
 K5Vo/bHg69HoYhnoyzr7DZHBlUjZKol+URi5iZAakNKk8m5ynXcMhv5rScyMKC6/QjOw09MXXfN
 v6g11SWseVlv02ZSSfuXqWMBwjypUVQGiOtSlp2I4KJJ6jphE2/WlJvyXggtwA52D/+Ashw0RhX
 RcJKIx0deg4uKNHTk7BWVc8/puwLhQxsVjd+0Nf4H5nWxTHfDRkCn3ZGdVst049clUCupLgef82
 qBQUfNDN4i64ZADNp0H2D5bpVIIg2OwQ21CUQfO/nbtC/IxWU8ldNkQqHbDs9dBp1WW9UkBsIuR
 BSQg4LMEWaRxlH3/l0Zv7vM1mq/ZxC2oGf8p2yb+aV4RbXFt9f8ApKpNjhj49QeOcQAiSaxJ4U+
 WJq7wY5VoofHhtlB1QXpDbkUC4FFEShICHp2IDRxeVVLaWooZw0wk2/aROdvABsRKT3hTHiHiLZ
 rItfsVHJwcg9X+mKZIw==
X-Proofpoint-ORIG-GUID: dNiHc89mlLBpNmkYpyqesVmNzxeIYU9R
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b321512 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=WniqMUz2O7rHeUJTV78A:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfXzY3zxLmMaSYb
 WWRlbamiD6WffBhOSfXSukCNyvQP60qnBDcMMo1KJF7YPtUTJ59DBHC8wg09sAdwcDJCLC1r6pF
 DbmaQj5xFV2Nn4PhgXxVK02XENsslGk=
X-Proofpoint-GUID: dNiHc89mlLBpNmkYpyqesVmNzxeIYU9R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280030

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

Fix this by using struct scmi_chan_lock for the channel lock, as done
for the mailbox transport.

Found by code inspection; not tested on OP-TEE hardware.

Fixes: 3c3d818a9317 ("firmware: arm_scmi: Add core raw transmission support")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/optee.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/optee.c b/drivers/firmware/arm/scmi/transports/optee.c
index c4e9f4a8242a..9d6f38f43ba0 100644
--- a/drivers/firmware/arm/scmi/transports/optee.c
+++ b/drivers/firmware/arm/scmi/transports/optee.c
@@ -106,7 +106,7 @@ enum scmi_optee_pta_cmd {
  * @tee_session: TEE session identifier
  * @caps: OP-TEE SCMI channel capabilities
  * @rx_len: Response size
- * @mu: Mutex protection on channel access
+ * @mu: Lock protecting channel access
  * @cinfo: SCMI channel information
  * @req: union for SCMI interface
  * @req.shmem: Virtual base address of the shared memory
@@ -121,7 +121,7 @@ struct scmi_optee_channel {
 	u32 tee_session;
 	u32 caps;
 	u32 rx_len;
-	struct mutex mu;
+	struct scmi_chan_lock mu;
 	struct scmi_chan_info *cinfo;
 	union {
 		struct scmi_shared_mem __iomem *shmem;
@@ -395,7 +395,7 @@ static int scmi_optee_chan_setup(struct scmi_chan_info *cinfo, struct device *de
 	cinfo->transport_info = channel;
 	channel->cinfo = cinfo;
 	channel->channel_id = channel_id;
-	mutex_init(&channel->mu);
+	scmi_chan_lock_init(&channel->mu);
 
 	ret = setup_shmem(dev, cinfo, channel);
 	if (ret)
@@ -466,7 +466,7 @@ static int scmi_optee_send_message(struct scmi_chan_info *cinfo,
 	struct scmi_optee_channel *channel = cinfo->transport_info;
 	int ret;
 
-	mutex_lock(&channel->mu);
+	scmi_chan_lock(&channel->mu);
 
 	if (channel->tee_shm) {
 		core->msg->tx_prepare(channel->req.msg, xfer);
@@ -479,7 +479,7 @@ static int scmi_optee_send_message(struct scmi_chan_info *cinfo,
 	}
 
 	if (ret)
-		mutex_unlock(&channel->mu);
+		scmi_chan_unlock(&channel->mu);
 
 	return ret;
 }
@@ -502,7 +502,7 @@ static void scmi_optee_mark_txdone(struct scmi_chan_info *cinfo, int ret,
 {
 	struct scmi_optee_channel *channel = cinfo->transport_info;
 
-	mutex_unlock(&channel->mu);
+	scmi_chan_unlock(&channel->mu);
 }
 
 static const struct scmi_transport_ops scmi_optee_ops = {
-- 
2.43.0

