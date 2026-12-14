Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228574;
	b=vGDyeOrSCfH61XIHxJ8fWcu3cIs68l549gLhgPCrQbrmA4ouwLfXQR0sLKxyHxjWKNPS
	 XrjcW7wCN2VFMfjtmjrpYmUiK/niqQl4JQhk+IQ/C7urOsJlYdsFz+gv45apjTeJuvQ2f
	 7ZT5V/Kz4JuDBAs3rVeiyudcKmHm4+ZI481ZudxptwtOwNUF8bR5hc3ASlbofqkZNWvBd
	 wp0X6dfOw0WdqKRWePZ7Yy6U/ib6UX5Qoy6OTmqkt7jV29jwKHjGcB+vLCqTyKNAP1T0P
	 0AMApeKaYEwA5sdRxCvadWvTCtALMbXPiQSEQAXSdRE19ZtbhKyhy0hPhr1VjEOMsyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228574;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=B1Qle/CN+TrkuClJ4HrWo07RL/uuWNBtCq4nQt1YU0A=;
	b=J2HwGg/0+1DgTlmQD3nt6mKtVj/OZwXi4oYApoPc6a+H4uLp9Ih22L7Rio5ADUsAIcYl
	 5OROQMceWllw8eWAZpriCulibtgUq2GfCkOCvDP/usSRkRCX1CrMjEm283PR+GFR8g1Rz
	 26mrCkZH7y2MtH0JZz1HNysgrOHQqJlNAi0ImY5MmTQbysBaf3LHBul9q9/7q8MHy+zRV
	 GfFaZpS7uFLEa9uzLCQidhkRETGc5BGsEqvlhzG2aVNrVLVUFbAUfDukB0ljGVSZPzmpX
	 uPpwe2W+LdMdlZ3yp5KdpYC6YCnzzCcwo/Jc6qbdxJobjBfRMfLbz65bCJFtDaGLMbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tt4JKpot;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PUfi9xff;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8658E606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8658E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tt4JKpot;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PUfi9xff
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE57InI1946475
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:09:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B1Qle/CN+TrkuClJ4HrWo07RL/uuWNBtCq4nQt1YU0A=; b=Tt4JKpotbX1Xpuyp
	Xy4qqeM5e+Hd1kYAV2BMBojWraM2L56wfphCRiLv7vIbaVZ6NB5Uk2HKAz8bPUrW
	L1ojoQDuJRvWlloV2QeEWsjnOzZ9LGVO/8HbgTZ6fNnMDaYau/XigtO0wOj63sut
	vr7tYsa9CK8drKPQOcb2myTVx7Pksa6A1MlGjnVYbVhayI7hu3BneQLfHRMSTPjt
	bip9uFfE7OgOUCiVp5Ka4UCOVBQmdoqj1HqR5GL8SnFWeCY02xCi1G062qHRzQnk
	nw+3R4SRhgkLGvquNthhYWrN1pI+rO+mLbZsAF/sd5j2bg7cTAYsnO2NSg97RVHK
	iNHV5w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gr5jf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:09:32 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1426c0ee8so44256525ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797228571; x=1797833371; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B1Qle/CN+TrkuClJ4HrWo07RL/uuWNBtCq4nQt1YU0A=;
        b=PUfi9xffL8bnCY2BQ4y44iJ4yFMyCuBQCYYblA1YUvFCQd+4dFyz1lCQZwYgC3UV0L
         t/Bo4a5V7Guf+ICRZfB+EYRxQ4eSYeN6+JgF785XF+kfMl0jT+4WDfF1V9qHjs350gpC
         WDT4BlUkXBCQKtOdldlW9rwmGCnvPby0fLYCCi+8oHFEq+u3PO2gSvfSsSg1macz/E3T
         dBCq/Sr+UYFZhBGgIZzHvRyScUiVI05RlBRY8b0bTRBIlK85XBcC3HkbT2SHWoBUb+NP
         UP5Pk82hCBvPpVRG9OY1HpihfCl/T0VxvCl6JhRyBGGaaOOCRqCqdwUptXimui9GBFdf
         gayg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228571; x=1797833371;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B1Qle/CN+TrkuClJ4HrWo07RL/uuWNBtCq4nQt1YU0A=;
        b=2KGqa3YnCIb+myRPDzuOO1p8hDciy53sDs1UWbNj/20FHNwX1kTLi6I9jxuoQ8gF9t
         mji9z4k3n8end483sTXm31CC3PRK1KlXFYF+m5FdxPfUxhQ2um/1507IrLxS2oqsPi9E
         QMn2cdtPaLgfrnXl5srjJtkX56FDNLLigBJZooGvkwrpjY0bjSQJ2muLgO5ah0h10LkJ
         VhMfBEcxPHEGGUWNPKMWO5biMkrd9f3e3Or1In2kOX5StCPJvbnrFotmGoVRTiPAEtPW
         fCKEM4wc5SMedrJTo9U4npd5eZUUqq8iidRZ2jqql4WHYE+YetwFBRINJ7FEBcc9w9qn
         1P2w==
X-Forwarded-Encrypted: i=1; AL+hErEKtz9cLIVcIaAh28grs8zbactnW3o0kvZN6dCuZowOorIX+FqalPyLkZBRQJmod9WUvF09pXQ7DOUTGTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxZnM6mu26EuVU25WMoBWttbkB21Dgeu8rm+bwHvx5lGTWtLLM
	Y0Nlp3pH3lEO9KGkLDzHvPebn3GzNBu4bY9kv+OkFRO+C4Radl4Z+rFRTSNMUgfBajQEiqK9mme
	98XI61cX8yamBp1e+a6hIGUgMOLMwwlDrYGBaeD9PPrSsx3eJ9knrobthGcixZoFf/jQ=
X-Gm-Gg: AZFdTZfUkVKplTYdaEIcNvxHTZQ2yxwjgAstUe7Af3b1fTRxyFoR6YKH8heMJuTsJUm
	OVbEtDrbQg/Nii6ykqMWyjNmTxjJO91TYhLR6KmAqe3BooL84ietQZm0P05u0SnPw+RX1v9ACEX
	RnzH8cg/x45Hq9OWdxvGSHbNjChOTKc4ZftnFay15riGt1mCxxUgPRnfngA1ZEYgzSOwV63bYwL
	8eMT3K5dzj96JlgDMnsSU4jG9L3aEDx+QZRytfuHCUptudtLDYm4k93mHNBxgZEKJ0ryg/D1Weq
	aFZM+nwW6xIb/wJJTSdLVkPhm89s1xV+EYUBXpX88KWful9r4AtIvIJsgSoFjvOTA6JDYbxpJdQ
	J5los9dvKet/AAfewhDUrxlfYF+RlffM0bVxm1TyfQVUELYF9f7YFQTMnssvCkhVb3ML2tK2ObP
	8x3Susjyi6
X-Received: by 2002:a17:903:3b4f:b0:2df:991b:4368 with SMTP id d9443c01a7336-2f4a93e2c47mr30921335ad.53.1797228570649;
        Sun, 13 Dec 2026 22:09:30 -0800 (PST)
X-Received: by 2002:a17:903:3b4f:b0:2df:991b:4368 with SMTP id d9443c01a7336-2f4a93e2c47mr30921125ad.53.1797228570050;
        Sun, 13 Dec 2026 22:09:30 -0800 (PST)
Received: from hu-parihar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b73asm31829445ad.15.2026.12.13.22.09.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:09:29 -0800 (PST)
From: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:39:08 +0530
Subject: [PATCH 1/3] misc: fastrpc: allocate the session at attach and
 create, not at open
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
Message-Id: <20261214-sid-pooling-development-v1-1-e2d93fe7640f@oss.qualcomm.com>
References: <20261214-sid-pooling-development-v1-0-e2d93fe7640f@oss.qualcomm.com>
In-Reply-To: <20261214-sid-pooling-development-v1-0-e2d93fe7640f@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, quic_chennak@quicinc.com,
        dri-devel@lists.freedesktop.org, Arnd Bergmann <arnd@arndb.de>,
        Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX98sVj3lrfXa+
 UulvccmC4qAoJke+9q/z+s0MNNi2NM0P3+wPl4dM1mDPghAp2ywZcv7Z0S3yRwaLIQap/EwifRn
 1pu/tRS9qEg5bf/lN5f/vufynrvEsWv+NgvcKl94B7+LfaH5RC98zflZG/RrrrR/nN0NuVMTx9W
 hPIrGxtwTLNtMg5l+nthir99ki3IT3CQfxfBF22TwFBEFMiI7q5lXfk/nwujb9dBerSfZCmzFu7
 dy4ZMdhmd4XA/zu50rCnBrSsmMDi555/6iPmhAZbeZyewfD5+d+gt6XkDMsagYl4usBR3Q1Y95L
 2sxkNa149IPu1GNujcoWEiLsx52/INNBDkNliczVMdoTyRVR8DURsaBLYmTf708QILRJnCdqNHt
 QlKkM595JKleETytpDoyQvkHm2zsYzDXvZ8MX8nSZvdsomS3qcvibGHE3KPbzQyHHKGctZU18jN
 vY4q7Dta6Mb5S1sZiwg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX35cDsj/xPPRk
 McRSzjkRns/KTN9r1f0S1eSmvyqcamBkT7LrU47+BtKLV49+RwsvwLFCbBp/b1XCBOFzZMMkj/p
 MZ8vfjOn6q1MZUuAKLkm/DBOvsi/+aY=
X-Proofpoint-ORIG-GUID: bOe7Ogg3PIS7w6INAB-ZjAHTkcJOiMzh
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1f881c cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VyRABJ8P9kdSJPOT88gA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: bOe7Ogg3PIS7w6INAB-ZjAHTkcJOiMzh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140024

Today open() takes a whole SMMU context bank (CB) for the file, before
the driver knows what the process is going to do with it. A process that
only opens the node, or that never offloads, still takes a CB, and open()
fails with -EBUSY when they are all in use.

Allocate the session when the file attaches or creates a PD instead, with
INIT_ATTACH, INIT_ATTACH_SNS, INIT_CREATE_STATIC and INIT_CREATE. The
first free CB is taken then, as open() took it before, only later. This
prepares for a session that depends on the type of the PD, which is known
only at that point.

Attach and create allocate once and never move a file's session. A file
that already has a session but no client_id, because it allocated
through the device fd, keeps that session and gets its client_id. A file
that already has a client_id keeps it and its session, and the call
carries on: this is what a retry after an interrupted (-ERESTARTSYS) or
timed-out (-ETIMEDOUT) attach or create needs, because the DSP may still
be creating the PD, and release then sends the DSP release call for
that client_id. Any other failure releases the client_id it acquired,
and the session unless the file already had it.

Attach and create decide the session and the client_id of a file, so two
of them on one file, from two threads, must not overlap: the four INIT
ioctls take fl->mutex, which the driver never locked before, for the
whole call.

One call can need a session before attach or create. An allocation
through the device fd, which the library does when no DMA heap is
available, takes the first free CB for the file, which it keeps for
attach or create. Any other call on a file with no session fails with
-EINVAL. The capability query, when the cache is cold, goes through the
file's session if it has one; otherwise it goes through the first free CB
on a user of its own, so the file that asked is not bound to any CB.

The client_id that identifies a file's PD to the DSP is no longer the
session index plus one, which would not be unique once a CB can be
shared. It is taken from an IDA, starting at 1 because 0 is what kernel
invokes send, when the file attaches or creates, and freed at release.
A file that never attached or created has no client_id, and no release
call is sent to the DSP for it.

Depends on: misc: fastrpc: query the dsp capabilities during probe time.

Signed-off-by: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 477 ++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 408 insertions(+), 69 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index db4da8d954e9..9b0a96384e77 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -353,6 +353,8 @@ struct fastrpc_channel_ctx {
 	struct workqueue_struct *cap_wq;
 	struct work_struct cap_query_work;
 	char domain[8];
+	/* Allocates the client_id that identifies a file's PD to the DSP */
+	struct ida client_ida;
 };
 
 struct fastrpc_device {
@@ -372,9 +374,12 @@ struct fastrpc_user {
 	struct fastrpc_session_ctx *sctx;
 	struct fastrpc_buf *init_mem;
 
+	/* Identifies this file's PD to the DSP; 0 until attach or create */
 	int client_id;
 	int pd;
 	bool is_secure_dev;
+	/* the session was bound before attach or create, and is kept when they fail */
+	bool sess_adopted;
 	/* Flags poll mode state */
 	bool poll_mode;
 	/* Lock for lists */
@@ -403,6 +408,42 @@ static inline u64 fastrpc_sid_offset(struct fastrpc_channel_ctx *cctx,
 	return (u64)sctx->sid << cctx->soc_data->sid_pos;
 }
 
+/*
+ * A file has no session until it attaches or creates a PD, or until an
+ * allocation through the device fd binds one.
+ */
+static int fastrpc_session_required(struct fastrpc_user *fl)
+{
+	return READ_ONCE(fl->sctx) ? 0 : -EINVAL;
+}
+
+/*
+ * fl->sctx is written under cctx->lock, when the file binds or drops its
+ * session, and read here without it, so each helper reads it once.
+ */
+
+/* Device to name in messages about @fl, which may have no session */
+static struct device *fastrpc_fl_dev(struct fastrpc_user *fl)
+{
+	struct fastrpc_session_ctx *sctx = READ_ONCE(fl->sctx);
+	struct rpmsg_device *rpdev;
+
+	if (sctx)
+		return sctx->dev;
+
+	rpdev = READ_ONCE(fl->cctx->rpdev);
+
+	return rpdev ? &rpdev->dev : NULL;
+}
+
+/* True if buffers of @fl are mapped through an SMMU CB that has a SID */
+static bool fastrpc_fl_has_sid(struct fastrpc_user *fl)
+{
+	struct fastrpc_session_ctx *sctx = READ_ONCE(fl->sctx);
+
+	return sctx && sctx->sid;
+}
+
 static void fastrpc_free_map(struct kref *ref)
 {
 	struct fastrpc_map *map;
@@ -421,7 +462,7 @@ static void fastrpc_free_map(struct kref *ref)
 			err = qcom_scm_assign_mem(map->dma_addr, map->len,
 				&src_perms, &perm, 1);
 			if (err) {
-				dev_err(map->fl->sctx->dev,
+				dev_err(fastrpc_fl_dev(map->fl),
 					"Failed to assign memory dma_addr %pad size 0x%llx err %d\n",
 					&map->dma_addr, map->len, err);
 				return;
@@ -567,6 +608,7 @@ static void fastrpc_channel_ctx_free(struct kref *ref)
 	cctx = container_of(ref, struct fastrpc_channel_ctx, refcount);
 
 	idr_destroy(&cctx->ctx_idr);
+	ida_destroy(&cctx->client_ida);
 	kfree(cctx);
 }
 
@@ -977,6 +1019,10 @@ static int fastrpc_map_attach(struct fastrpc_user *fl, int fd,
 	struct scatterlist *sgl = NULL;
 	int err = 0, sgl_index = 0;
 
+	/* No session until the file attaches or creates a PD */
+	if (!sess)
+		return -EINVAL;
+
 	map = kzalloc_obj(*map);
 	if (!map)
 		return -ENOMEM;
@@ -1134,7 +1180,7 @@ static u64 fastrpc_get_payload_size(struct fastrpc_invoke_ctx *ctx, int metalen)
 
 static int fastrpc_create_maps(struct fastrpc_invoke_ctx *ctx)
 {
-	struct device *dev = ctx->fl->sctx->dev;
+	struct device *dev = fastrpc_fl_dev(ctx->fl);
 	int i, err;
 
 	for (i = 0; i < ctx->nscalars; ++i) {
@@ -1172,7 +1218,7 @@ static struct fastrpc_phy_page *fastrpc_phy_page_start(struct fastrpc_invoke_buf
 
 static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 {
-	struct device *dev = ctx->fl->sctx->dev;
+	struct device *dev = fastrpc_fl_dev(ctx->fl);
 	union fastrpc_remote_arg *rpra;
 	struct fastrpc_invoke_buf *list;
 	struct fastrpc_phy_page *pages;
@@ -1192,7 +1238,7 @@ static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 
 	ctx->msg_sz = pkt_size;
 
-	if (ctx->fl->sctx->sid)
+	if (fastrpc_fl_has_sid(ctx->fl))
 		err = fastrpc_buf_alloc(ctx->fl, dev, pkt_size, &ctx->buf);
 	else
 		err = fastrpc_remote_heap_alloc(ctx->fl, dev, pkt_size, &ctx->buf);
@@ -1474,7 +1520,8 @@ static int fastrpc_internal_invoke(struct fastrpc_user *fl,  u32 kernel,
 		return -EPIPE;
 
 	if (handle == FASTRPC_INIT_HANDLE && !kernel) {
-		dev_warn_ratelimited(fl->sctx->dev, "user app trying to send a kernel RPC message (%d)\n",  handle);
+		dev_warn_ratelimited(fastrpc_fl_dev(fl),
+				     "user app trying to send a kernel RPC message (%d)\n", handle);
 		return -EPERM;
 	}
 
@@ -1552,11 +1599,173 @@ static int fastrpc_internal_invoke(struct fastrpc_user *fl,  u32 kernel,
 	}
 
 	if (err)
-		dev_dbg(fl->sctx->dev, "Error: Invoke Failed %d\n", err);
+		dev_dbg(fastrpc_fl_dev(fl), "Error: Invoke Failed %d\n", err);
+
+	return err;
+}
+
+/*
+ * Take the first free CB, with cctx->lock held.
+ */
+static struct fastrpc_session_ctx *__fastrpc_session_alloc(struct fastrpc_channel_ctx *cctx)
+{
+	int i;
+
+	for (i = 0; i < cctx->sesscount; i++) {
+		struct fastrpc_session_ctx *session = &cctx->session[i];
+
+		if (!session->used && session->valid) {
+			session->used = true;
+			return session;
+		}
+	}
+
+	return NULL;
+}
+
+/* Take the first free CB for @fl. The CB is not bound to the file */
+static struct fastrpc_session_ctx *fastrpc_session_alloc(
+					struct fastrpc_user *fl)
+{
+	struct fastrpc_channel_ctx *cctx = fl->cctx;
+	struct fastrpc_session_ctx *session;
+	unsigned long flags;
+
+	spin_lock_irqsave(&cctx->lock, flags);
+	session = __fastrpc_session_alloc(cctx);
+	spin_unlock_irqrestore(&cctx->lock, flags);
+
+	return session;
+}
+
+static void fastrpc_session_free(struct fastrpc_channel_ctx *cctx,
+				 struct fastrpc_session_ctx *session)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&cctx->lock, flags);
+	session->used = false;
+	spin_unlock_irqrestore(&cctx->lock, flags);
+}
+
+/*
+ * Give @fl its session, the first free CB, if it has none. A file that has a
+ * session keeps it; a session is allocated once and never moved.
+ *
+ * Returns 0 if it bound a session now, 1 if the file already had one, and
+ * -EBUSY if every CB is taken.
+ */
+static int fastrpc_session_bind(struct fastrpc_user *fl)
+{
+	struct fastrpc_channel_ctx *cctx = fl->cctx;
+	struct fastrpc_session_ctx *session;
+	unsigned long flags;
+	int err = 0;
+
+	spin_lock_irqsave(&cctx->lock, flags);
+	if (fl->sctx) {
+		err = 1;
+		goto unlock;
+	}
+
+	session = __fastrpc_session_alloc(cctx);
+	if (!session) {
+		err = -EBUSY;
+		goto unlock;
+	}
+
+	WRITE_ONCE(fl->sctx, session);
+
+unlock:
+	spin_unlock_irqrestore(&cctx->lock, flags);
 
 	return err;
 }
 
+/* Drop the file's session, if it has one */
+static void fastrpc_session_unbind(struct fastrpc_user *fl)
+{
+	struct fastrpc_channel_ctx *cctx = fl->cctx;
+	struct fastrpc_session_ctx *session;
+	unsigned long flags;
+
+	spin_lock_irqsave(&cctx->lock, flags);
+	session = fl->sctx;
+	if (session) {
+		session->used = false;
+		WRITE_ONCE(fl->sctx, NULL);
+	}
+	spin_unlock_irqrestore(&cctx->lock, flags);
+}
+
+/*
+ * Give a file that attaches or creates a PD its session and its client_id.
+ * The client_id identifies the file's PD to the DSP. It comes from an IDA and
+ * starts at 1, because 0 is what kernel invokes send.
+ *
+ * A file that has a session but no client_id yet got the session from an
+ * allocation through the device fd. It keeps it and gets its client_id here:
+ * a session is never moved. A file that has a client_id already attached or
+ * created, or had its attach or create interrupted: it keeps the id and the
+ * session and carries on, as the original driver did.
+ *
+ * The caller holds fl->mutex: attach and create decide the session and the
+ * client_id of the file, so two of them on one file must not overlap.
+ */
+static int fastrpc_client_init(struct fastrpc_user *fl)
+{
+	int id, err;
+
+	lockdep_assert_held(&fl->mutex);
+
+	if (fl->client_id)
+		return 0;
+
+	err = fastrpc_session_bind(fl);
+	if (err < 0)
+		return err;
+
+	id = ida_alloc_min(&fl->cctx->client_ida, 1, GFP_KERNEL);
+	if (id < 0) {
+		/* err is 1 if the file had the session already, and then it stays */
+		if (!err)
+			fastrpc_session_unbind(fl);
+		return id;
+	}
+
+	fl->client_id = id;
+	fl->sess_adopted = err;
+
+	return 0;
+}
+
+/*
+ * Undo fastrpc_client_init(): the file goes back to what it had before. A
+ * session it adopted stays, one that was bound for it is dropped.
+ */
+static void fastrpc_client_exit(struct fastrpc_user *fl)
+{
+	if (fl->client_id) {
+		ida_free(&fl->cctx->client_ida, fl->client_id);
+		fl->client_id = 0;
+	}
+	if (!fl->sess_adopted)
+		fastrpc_session_unbind(fl);
+	fl->sess_adopted = false;
+}
+
+/*
+ * The DSP may still be creating the PD when attach or create is interrupted or
+ * times out, so the client_id and the session must stay: release sends the DSP
+ * release call for that id, and a retry carries on with it. Any other error
+ * undoes fastrpc_client_init().
+ */
+static void fastrpc_client_init_failed(struct fastrpc_user *fl, int err)
+{
+	if (err != -ERESTARTSYS && err != -ETIMEDOUT)
+		fastrpc_client_exit(fl);
+}
+
 static bool is_session_rejected(struct fastrpc_user *fl, bool unsigned_pd_request)
 {
 	/* Check if the device node is non-secure and channel is secure*/
@@ -1595,7 +1804,7 @@ static int fastrpc_init_create_static_process(struct fastrpc_user *fl,
 
 	if (!cctx->remote_heap_addr || !cctx->remote_heap_size) {
 		err = -ENOMEM;
-		dev_err(fl->sctx->dev,
+		dev_err(fastrpc_fl_dev(fl),
 			"remote heap memory region is not added\n");
 		return err;
 	}
@@ -1619,6 +1828,13 @@ static int fastrpc_init_create_static_process(struct fastrpc_user *fl,
 		err = PTR_ERR(name);
 		goto err;
 	}
+
+	err = fastrpc_client_init(fl);
+	if (err) {
+		kfree(name);
+		goto err;
+	}
+
 	inbuf.client_id = fl->client_id;
 	inbuf.namelen = init.namelen;
 	inbuf.pageslen = 0;
@@ -1674,6 +1890,7 @@ static int fastrpc_init_create_static_process(struct fastrpc_user *fl,
 		cctx->audio_init_mem = false;
 		spin_unlock_irqrestore(&cctx->lock, flags);
 	}
+	fastrpc_client_init_failed(fl, err);
 	kfree(name);
 err:
 	kfree(args);
@@ -1724,6 +1941,10 @@ static int fastrpc_init_create_process(struct fastrpc_user *fl,
 		goto err;
 	}
 
+	err = fastrpc_client_init(fl);
+	if (err)
+		goto err;
+
 	inbuf.client_id = fl->client_id;
 	inbuf.namelen = strlen(current->comm) + 1;
 	inbuf.filelen = init.filelen;
@@ -1735,7 +1956,7 @@ static int fastrpc_init_create_process(struct fastrpc_user *fl,
 	if (init.filelen && init.filefd) {
 		err = fastrpc_map_create(fl, init.filefd, init.filelen, 0, &map, true, 0);
 		if (err)
-			goto err;
+			goto err_client;
 	}
 
 	memlen = ALIGN(max(INIT_FILELEN_MAX, (int)init.filelen * 4),
@@ -1791,45 +2012,14 @@ static int fastrpc_init_create_process(struct fastrpc_user *fl,
 	fastrpc_buf_free(imem);
 err_alloc:
 	fastrpc_map_put(map);
+err_client:
+	fastrpc_client_init_failed(fl, err);
 err:
 	kfree(args);
 
 	return err;
 }
 
-static struct fastrpc_session_ctx *fastrpc_session_alloc(
-					struct fastrpc_user *fl)
-{
-	struct fastrpc_channel_ctx *cctx = fl->cctx;
-	struct fastrpc_session_ctx *session = NULL;
-	unsigned long flags;
-	int i;
-
-	spin_lock_irqsave(&cctx->lock, flags);
-	for (i = 0; i < cctx->sesscount; i++) {
-		if (!cctx->session[i].used && cctx->session[i].valid) {
-			cctx->session[i].used = true;
-			session = &cctx->session[i];
-			/* any non-zero ID will work, session_idx + 1 is the simplest one */
-			fl->client_id = i + 1;
-			break;
-		}
-	}
-	spin_unlock_irqrestore(&cctx->lock, flags);
-
-	return session;
-}
-
-static void fastrpc_session_free(struct fastrpc_channel_ctx *cctx,
-				 struct fastrpc_session_ctx *session)
-{
-	unsigned long flags;
-
-	spin_lock_irqsave(&cctx->lock, flags);
-	session->used = false;
-	spin_unlock_irqrestore(&cctx->lock, flags);
-}
-
 static int fastrpc_release_current_dsp_process(struct fastrpc_user *fl)
 {
 	struct fastrpc_invoke_args args[1];
@@ -1851,9 +2041,15 @@ static int fastrpc_device_release(struct inode *inode, struct file *file)
 	struct fastrpc_user *fl = (struct fastrpc_user *)file->private_data;
 	struct fastrpc_channel_ctx *cctx = fl->cctx;
 	struct fastrpc_invoke_ctx *ctx, *n;
-	int release_err;
+	int release_err = 0;
 
-	release_err = fastrpc_release_current_dsp_process(fl);
+	/*
+	 * Only a file that attached or created a PD has a client_id, and only
+	 * then does the DSP know about it. A file that merely allocated
+	 * through the device fd has nothing to release on the DSP.
+	 */
+	if (fl->client_id)
+		release_err = fastrpc_release_current_dsp_process(fl);
 
 	/*
 	 * Drop the invoker ref unconditionally: no retry can arrive once the
@@ -1873,7 +2069,16 @@ static int fastrpc_device_release(struct inode *inode, struct file *file)
 	}
 	spin_unlock(&fl->lock);
 
-	fastrpc_session_free(cctx, fl->sctx);
+	/*
+	 * Give the client_id back only if the DSP confirmed it is done with
+	 * the process. Otherwise the DSP may still hold the PD, and a new
+	 * file must not be handed the same id.
+	 */
+	if (fl->client_id && !release_err)
+		ida_free(&cctx->client_ida, fl->client_id);
+	fl->client_id = 0;
+
+	fastrpc_session_unbind(fl);
 	file->private_data = NULL;
 	/* Release the reference taken in fastrpc_device_open */
 	fastrpc_user_put(fl);
@@ -1922,14 +2127,10 @@ static int fastrpc_device_open(struct inode *inode, struct file *filp)
 	fl->cctx = cctx;
 	fl->is_secure_dev = fdevice->secure;
 
-	fl->sctx = fastrpc_session_alloc(fl);
-	if (!fl->sctx) {
-		dev_err_ratelimited(&rpdev->dev, "No session available\n");
-		mutex_destroy(&fl->mutex);
-		kfree(fl);
-		fastrpc_channel_ctx_put(cctx);
-		return -EBUSY;
-	}
+	/*
+	 * No session yet: it is allocated when the process attaches or
+	 * creates a PD.
+	 */
 
 	kref_init(&fl->refcount);
 
@@ -1942,7 +2143,6 @@ static int fastrpc_device_open(struct inode *inode, struct file *filp)
 	spin_lock_irqsave(&cctx->lock, flags);
 	if (!cctx->rpdev) {
 		spin_unlock_irqrestore(&cctx->lock, flags);
-		fastrpc_session_free(cctx, fl->sctx);
 		mutex_destroy(&fl->mutex);
 		kfree(fl);
 		fastrpc_channel_ctx_put(cctx);
@@ -1964,6 +2164,16 @@ static int fastrpc_dmabuf_alloc(struct fastrpc_user *fl, char __user *argp)
 	if (copy_from_user(&bp, argp, sizeof(bp)))
 		return -EFAULT;
 
+	/*
+	 * This call can run on a file that has not attached or created a PD
+	 * (the library's rpcmem does it when no DMA heap is available), so
+	 * the file may have no session yet: give it one. It keeps it for
+	 * attach or create.
+	 */
+	err = fastrpc_session_bind(fl);
+	if (err < 0)
+		return err;
+
 	err = fastrpc_buf_alloc(fl, fl->sctx->dev, bp.size, &buf);
 	if (err)
 		return err;
@@ -1998,17 +2208,27 @@ static int fastrpc_dmabuf_alloc(struct fastrpc_user *fl, char __user *argp)
 static int fastrpc_init_attach(struct fastrpc_user *fl, int pd)
 {
 	struct fastrpc_invoke_args args[1];
-	int client_id = fl->client_id;
+	int client_id;
+	int err;
 	u32 sc;
 
+	err = fastrpc_client_init(fl);
+	if (err)
+		return err;
+
+	client_id = fl->client_id;
 	args[0].ptr = (u64)(uintptr_t) &client_id;
 	args[0].length = sizeof(client_id);
 	args[0].fd = -1;
 	sc = FASTRPC_SCALARS(FASTRPC_RMID_INIT_ATTACH, 1, 0);
 	fl->pd = pd;
 
-	return fastrpc_internal_invoke(fl, true, FASTRPC_INIT_HANDLE,
-				       sc, &args[0]);
+	err = fastrpc_internal_invoke(fl, true, FASTRPC_INIT_HANDLE,
+				      sc, &args[0]);
+	if (err)
+		fastrpc_client_init_failed(fl, err);
+
+	return err;
 }
 
 static int fastrpc_invoke(struct fastrpc_user *fl, char __user *argp)
@@ -2065,6 +2285,78 @@ static int fastrpc_get_info_from_dsp(struct fastrpc_user *fl, uint32_t *dsp_attr
 				       FASTRPC_SCALARS(0, 1, 1), args);
 }
 
+/*
+ * Ask the DSP for its capabilities on behalf of @fl, for the case that the
+ * capabilities were not cached at probe time.
+ *
+ * A file that has a session asks through it. A file that has none yet (it did
+ * not attach or create, and did not allocate through the device fd) is not
+ * given one: the query goes through the first free CB, as the probe-time query
+ * does, on a user of its own, and the file stays unbound.
+ */
+static int fastrpc_query_dsp_attributes(struct fastrpc_user *fl,
+					uint32_t *dsp_attributes)
+{
+	struct fastrpc_channel_ctx *cctx = fl->cctx;
+	struct fastrpc_user *tmp;
+	unsigned long flags;
+	int err;
+
+	if (READ_ONCE(fl->sctx))
+		return fastrpc_get_info_from_dsp(fl, dsp_attributes, FASTRPC_MAX_DSP_ATTRIBUTES);
+
+	tmp = kzalloc_obj(*tmp);
+	if (!tmp)
+		return -ENOMEM;
+
+	spin_lock_init(&tmp->lock);
+	mutex_init(&tmp->mutex);
+	INIT_LIST_HEAD(&tmp->pending);
+	INIT_LIST_HEAD(&tmp->interrupted);
+	INIT_LIST_HEAD(&tmp->maps);
+	INIT_LIST_HEAD(&tmp->mmaps);
+	INIT_LIST_HEAD(&tmp->user);
+	tmp->cctx = cctx;
+	tmp->pd = ROOT_PD;
+	kref_init(&tmp->refcount);
+	/* Keep cctx alive for the duration of this user context */
+	fastrpc_channel_ctx_get(cctx);
+
+	tmp->sctx = fastrpc_session_alloc(tmp);
+	if (!tmp->sctx) {
+		fastrpc_user_put(tmp);
+		return -EBUSY;
+	}
+
+	/* Linked, so that fastrpc_rpmsg_remove() can abort the query */
+	spin_lock_irqsave(&cctx->lock, flags);
+	list_add_tail(&tmp->user, &cctx->users);
+	spin_unlock_irqrestore(&cctx->lock, flags);
+
+	err = fastrpc_get_info_from_dsp(tmp, dsp_attributes, FASTRPC_MAX_DSP_ATTRIBUTES);
+
+	/*
+	 * On -ETIMEDOUT fastrpc_internal_invoke() leaves the ctx parked on
+	 * tmp->pending for a late DSP answer or an SSR, and
+	 * fastrpc_notify_users() finds it only through cctx->users, so tmp must
+	 * stay linked then. The ctx holds a reference, so tmp is freed, and
+	 * unlinked by fastrpc_user_free(), after the ctx is gone. Every other
+	 * outcome leaves no ctx behind. list_del_init(), not list_del():
+	 * fastrpc_user_free() removes tmp from this list again.
+	 */
+	if (err != -ETIMEDOUT) {
+		spin_lock_irqsave(&cctx->lock, flags);
+		list_del_init(&tmp->user);
+		spin_unlock_irqrestore(&cctx->lock, flags);
+	}
+
+	fastrpc_session_free(cctx, tmp->sctx);
+	tmp->sctx = NULL;
+	fastrpc_user_put(tmp);
+
+	return err;
+}
+
 static int fastrpc_get_info_from_kernel(struct fastrpc_ioctl_capability *cap,
 					struct fastrpc_user *fl)
 {
@@ -2086,7 +2378,7 @@ static int fastrpc_get_info_from_kernel(struct fastrpc_ioctl_capability *cap,
 	if (!dsp_attributes)
 		return -ENOMEM;
 
-	err = fastrpc_get_info_from_dsp(fl, dsp_attributes, FASTRPC_MAX_DSP_ATTRIBUTES);
+	err = fastrpc_query_dsp_attributes(fl, dsp_attributes);
 	if (err == DSP_UNSUPPORTED_API) {
 		dev_info(&cctx->rpdev->dev,
 			 "Warning: DSP capabilities not supported\n");
@@ -2167,7 +2459,7 @@ static int fastrpc_req_munmap_impl(struct fastrpc_user *fl, struct fastrpc_buf *
 {
 	struct fastrpc_invoke_args args[1] = { [0] = { 0 } };
 	struct fastrpc_munmap_req_msg req_msg;
-	struct device *dev = fl->sctx->dev;
+	struct device *dev = fastrpc_fl_dev(fl);
 	int err;
 	u32 sc;
 
@@ -2195,9 +2487,13 @@ static int fastrpc_req_munmap(struct fastrpc_user *fl, char __user *argp)
 {
 	struct fastrpc_buf *buf = NULL, *iter, *b;
 	struct fastrpc_req_munmap req;
-	struct device *dev = fl->sctx->dev;
+	struct device *dev = fastrpc_fl_dev(fl);
 	int err;
 
+	err = fastrpc_session_required(fl);
+	if (err)
+		return err;
+
 	if (copy_from_user(&req, argp, sizeof(req)))
 		return -EFAULT;
 
@@ -2235,10 +2531,14 @@ static int fastrpc_req_mmap(struct fastrpc_user *fl, char __user *argp)
 	struct fastrpc_mmap_rsp_msg rsp_msg;
 	struct fastrpc_phy_page pages;
 	struct fastrpc_req_mmap req;
-	struct device *dev = fl->sctx->dev;
+	struct device *dev = fastrpc_fl_dev(fl);
 	int err;
 	u32 sc;
 
+	err = fastrpc_session_required(fl);
+	if (err)
+		return err;
+
 	if (copy_from_user(&req, argp, sizeof(req)))
 		return -EFAULT;
 
@@ -2319,7 +2619,7 @@ static int fastrpc_req_mem_unmap_impl(struct fastrpc_user *fl, struct fastrpc_me
 	struct fastrpc_mem_unmap_req_msg req_msg = { 0 };
 	int err = 0;
 	u32 sc;
-	struct device *dev = fl->sctx->dev;
+	struct device *dev = fastrpc_fl_dev(fl);
 
 	spin_lock(&fl->lock);
 	list_for_each_entry_safe(iter, m, &fl->maps, node) {
@@ -2359,6 +2659,11 @@ static int fastrpc_req_mem_unmap_impl(struct fastrpc_user *fl, struct fastrpc_me
 static int fastrpc_req_mem_unmap(struct fastrpc_user *fl, char __user *argp)
 {
 	struct fastrpc_mem_unmap req;
+	int err;
+
+	err = fastrpc_session_required(fl);
+	if (err)
+		return err;
 
 	if (copy_from_user(&req, argp, sizeof(req)))
 		return -EFAULT;
@@ -2374,11 +2679,15 @@ static int fastrpc_req_mem_map(struct fastrpc_user *fl, char __user *argp)
 	struct fastrpc_mem_unmap req_unmap = { 0 };
 	struct fastrpc_phy_page pages = { 0 };
 	struct fastrpc_mem_map req;
-	struct device *dev = fl->sctx->dev;
+	struct device *dev = fastrpc_fl_dev(fl);
 	struct fastrpc_map *map = NULL;
 	int err;
 	u32 sc;
 
+	err = fastrpc_session_required(fl);
+	if (err)
+		return err;
+
 	if (copy_from_user(&req, argp, sizeof(req)))
 		return -EFAULT;
 
@@ -2443,6 +2752,41 @@ static int fastrpc_req_mem_map(struct fastrpc_user *fl, char __user *argp)
 	return err;
 }
 
+/*
+ * Attach and create decide the session and the client_id of the file. Two of
+ * them on one file, from two threads, must therefore not overlap. fl->mutex is held
+ * for the whole call, including the DSP round trip; it only delays another
+ * attach or create on the same file.
+ */
+static int fastrpc_init_ioctl(struct fastrpc_user *fl, unsigned int cmd,
+			      char __user *argp)
+{
+	int err;
+
+	err = mutex_lock_interruptible(&fl->mutex);
+	if (err)
+		return err;
+
+	switch (cmd) {
+	case FASTRPC_IOCTL_INIT_ATTACH:
+		err = fastrpc_init_attach(fl, ROOT_PD);
+		break;
+	case FASTRPC_IOCTL_INIT_ATTACH_SNS:
+		err = fastrpc_init_attach(fl, SENSORS_PD);
+		break;
+	case FASTRPC_IOCTL_INIT_CREATE_STATIC:
+		err = fastrpc_init_create_static_process(fl, argp);
+		break;
+	default:
+		err = fastrpc_init_create_process(fl, argp);
+		break;
+	}
+
+	mutex_unlock(&fl->mutex);
+
+	return err;
+}
+
 static long fastrpc_device_ioctl(struct file *file, unsigned int cmd,
 				 unsigned long arg)
 {
@@ -2455,16 +2799,10 @@ static long fastrpc_device_ioctl(struct file *file, unsigned int cmd,
 		err = fastrpc_invoke(fl, argp);
 		break;
 	case FASTRPC_IOCTL_INIT_ATTACH:
-		err = fastrpc_init_attach(fl, ROOT_PD);
-		break;
 	case FASTRPC_IOCTL_INIT_ATTACH_SNS:
-		err = fastrpc_init_attach(fl, SENSORS_PD);
-		break;
 	case FASTRPC_IOCTL_INIT_CREATE_STATIC:
-		err = fastrpc_init_create_static_process(fl, argp);
-		break;
 	case FASTRPC_IOCTL_INIT_CREATE:
-		err = fastrpc_init_create_process(fl, argp);
+		err = fastrpc_init_ioctl(fl, cmd, argp);
 		break;
 	case FASTRPC_IOCTL_ALLOC_DMA_BUFF:
 		err = fastrpc_dmabuf_alloc(fl, argp);
@@ -3028,6 +3366,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	INIT_LIST_HEAD(&data->users);
 	spin_lock_init(&data->lock);
 	idr_init(&data->ctx_idr);
+	ida_init(&data->client_ida);
 	data->domain_id = domain_id;
 	data->rpdev = rpdev;
 	dev_set_drvdata(&rpdev->dev, data);

-- 
2.34.1

