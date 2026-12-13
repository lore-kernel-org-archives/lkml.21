Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172913;
	b=as/jAGTvP0O8umEmQne/750QN5uZgiXr/pT54Lt/ngwqBebXr0P4GIOc07fYSLsT29wN
	 rk8kK8CCMmpP7RMAOKuJ9DfsyLKD62B12QwKkvB7IpORaimDYkPLOkg6QK0a2spIvwEt4
	 GbsSk+uISxUyPUem44jaqsZSa4xQF0fdEG2JmteSyk1uLqr3S1q1W9/X/i1GBF3oybwT4
	 ZbWDBl31PUVwf668pRNsVm/JCVPOgOFgdkITj5/sof+6AO5TqudSA9a2EP5cfM9Dr57KE
	 kFmUuXNjDN9x1iWP8/pD8C80KM+O+N7xkPuj2Du/CP9YSE8iM/61sfb7R+8WElZ4FBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QCyIsVRhDlC4k3ASz1x/dgY0Pjm32PQnR9ZEKF4MT9U=;
	b=AFzuiGnUqtCGavvkC6OUpsGor33Ww/IP/VqKRMSit6tzIyjmaghLqxwNJVDHmoA5V7o6
	 dXY5mYlEf2KRNSOpajhbpJSCw/4BEcBmdr15FGHpHxcqAErtHfoc5Y4gO2vQCKgViW3tR
	 bMPfH4sB+yvex2BJroGN6Rs4+bpIQjjM9nM5MvzNcqG4qF6to28BwxigInrGNiZN07AmP
	 s6EhJ2A4XflIcSksGciHsl919bH9MlY1Es5KmC3TtKtOgRTAFcCMHRFzJw4ESB3BHchvI
	 EQ4QV6QsGmDCusa+shmc/nSdhd4Tnc3wQf1aT4Be+n5Fj/6hzwW3+/8FuFHKjePxpNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jj82qkB4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="My1VMTX/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B45C606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B45C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jj82qkB4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=My1VMTX/
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCKYIKG2483682
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:41:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QCyIsVRhDlC
	4k3ASz1x/dgY0Pjm32PQnR9ZEKF4MT9U=; b=jj82qkB45Qd9FfHAXXeJOlqJ9JN
	pSGMdbKhWaAlgxd+lKXMUlMFLJa/YqVqNJzx0gT3SY2LKOpjnCkeA0z5vAcOS01P
	YTDakctIq1sq5lidLakQ2raiPgGdVllWKchN8S3p79+tAt/RDJ1F/tlhyhwMBr7j
	mZH/HcNzt82n1xJz7+TRS9aQds79Yc2ZF6kRlI22FWYZAmWNkVWCx29+Ndtmaipr
	0yC/7FpPJb1tnDTp6hLKFZ9+rStQOpC8WvKJ5CChbfkGSNzmnjVY1blPl0FHesE9
	Np/WcnVJmr/jsTw7snkWMJM0IvkHwk5GuPUP38Fw7oFvUDtm9XzhhS1xTew==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq2ur7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:41:52 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso3395230eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797172912; x=1797777712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCyIsVRhDlC4k3ASz1x/dgY0Pjm32PQnR9ZEKF4MT9U=;
        b=My1VMTX/ZUdzJzBJvFP2HVjMRla0XD6QO4MFpZfqPFapl4ZbXjRisZgiY4dl2Dt7z+
         LNkZlmdgzHwWQxZbMPXpUoBSuxhlVhlBkLNjB/BXBUPgY6NFZKLdiZsTXFFkcXkzU57y
         Tx4S1/WzP85K2D2a/ssxshOuAlzgX/ounS2p1viqYOOlr86K6cqY95waGpv//nAhkpJF
         ICe2qlNlOKmp1gFy5Az/vICs2VVEBBul1w7GrXJERTYKCp0M9ZrKUOM2VNLqDad1fwxd
         dwsnKCkpR0OhhshFZjkbWYlCZ+0JAXWaIh3/g/YRcQJ8gc4UeAOTD4Xmrvjqc/xYnBTd
         I09g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797172912; x=1797777712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QCyIsVRhDlC4k3ASz1x/dgY0Pjm32PQnR9ZEKF4MT9U=;
        b=X4mPivcJSOlZUh8ri6iroHMuwMyCqKq1TRPFhFTaP4URQDwCnNTShnamqlpi9dtZV4
         97EgfmJHmNBRMI7+fr7Msw1mgbVSR++1ZnKCAAr3CVwaiXl63fQIZ0xeUVIUmZgQVrbr
         2514+gJxuTvzWHS/t4QY+HtV1hgJQj2jwUqp4y1wYRQuda8IXxPG5PA8A8ekDp3wfWBa
         txcVxrr3Vfa2V27qdF9YQCbyEishxbSldhEqOOW9ymEyiexRycQSUDT4JtuLAsHuj3Ge
         tKyBHRVVxMZSicj/gRRFs/xhF1zo/NpLU+OuvBXfgZeH/vh3adJYQGX4NcQllbPGDSIw
         kLKg==
X-Forwarded-Encrypted: i=1; AL+hErE7/FtTOePbDQ4vUOewaZBW0PdWwEwcXMdPeLLtzSjLJ/ZkphdV9krdQ5li4AuVu+Cc5zkwP052J4yCbzw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk5VCqmjAyLiH7ePTBiz3Voolayc+xrEffmBFb+bNmc4FP5x9L
	ieCtmiBsWjAFV7+bzRyFfVV2YwbwLtn8PCfFjuBnp/iEoRS9CjmHQs1SNxZjLouSY9v3F/ai2Rg
	bt5l6IgzY6p6RC8swAiQ5AJ2xaLELllkEO8x9li9Nw7dECe1mz2V0XYa1aELAY6MTTh8=
X-Gm-Gg: AZFdTZeQS7VKR7XYSgIn7fUwXpJvStJcyfqoFfbggP3N9zJWr0bEHXFXuOrB7Q4qs/k
	QaFDD0v65swxqeM6xrAwWPFl0xGmrCJvqd8jzzPB8zpSkUiKihWQE4DOgB6jpgPZ3kHoU4sUMKD
	Vc17XlwoEvn7VIF+MBAC0ITlUavfXFAeOjk9cpvHUDxr2vH38EUx66N4AK1wgX7q5RbtH/p8zHM
	sotoj9IVP+hVjEKoqIV8DdZvzwugot8Cvth/dJXuNIsqZsaWa64eaJx/qs+WM38ak3Ri4UpMKem
	0SliakUk8lDCE/3TsTN8NiTMv9iuXkgpCoFCkF/r753aupvOBWLUcXv5+QtdOK4+fPtFZG/rDcC
	AQ6xN78lL6sf2Eqz4/gavAC7Hw+pX6wfVMEVlfnQdhl/PWQbks2u96aGKW0IuZuSOi6gEkwBX5J
	CiCImazzqGsmLbIICe1TazCS2BnpjcXq8Bms9AV2+bFzU=
X-Received: by 2002:a05:7300:3b08:b0:386:de41:be4e with SMTP id 5a478bee46e88-389f63fdf08mr5949073eec.27.1797172912006;
        Sun, 13 Dec 2026 06:41:52 -0800 (PST)
X-Received: by 2002:a05:7300:3b08:b0:386:de41:be4e with SMTP id 5a478bee46e88-389f63fdf08mr5949026eec.27.1797172911401;
        Sun, 13 Dec 2026 06:41:51 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7289021sm18961778eec.2.2026.12.13.06.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:41:51 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        =?UTF-8?q?Lo=C3=AFc=20Minier?= <loic.minier@oss.qualcomm.com>,
        Andrey Derkach <gabin278@gmail.com>, Gray David <3059305632@qq.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH v2 1/2] misc: fastrpc: fix use-after-free of fastrpc_user in dma-buf ops
Date: Sun, 13 Dec 2026 22:41:37 +0800
Message-ID: <20261213144138.99522-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfX+TmSRNeVJV49
 RsvcLEU1LpntcAMp/Xi2yp40xiE8xQLccJp7Ib8VtvGK4hqaSZOFLsXT2Od/5Vq+2WJ8cuJ/2UQ
 UjyfJO1SkCAgIJB8k6zKri9Wj5HoRb1+cMwO457Nb2OQs9mOja7K72d74RhZFC1/5YkbBdABDOl
 7+G+RsnIHkcR0813a/nTlfXTBhxb2WZ8Mhej/oA0vZtyTS9eT2yzL7HopS6yjDXTPTw3vNEfdNc
 SbcRsBwbh/33wRrT5ZmX0GhRWwPS638WKp3ZJaUOgFpYRGZDELA52OjVwRcpo2MxkyXtFtJ+Aij
 fKTqmQywoG8QnhlVXyA8ZAFazW6yPcBVSp9ahhIuRk37l6GOdJx9MjtoIhQm6hAjw9eqx9iMuJR
 ZsFRzKwJMtY7qTR1jA42oNqCCdBelTTX1gbukwlSzjQhJZICKJjQInUh9TN4qnduPZmw3J0gqRZ
 8iOIQqXNr19yY0poQoQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfXzeScjUH1jB89
 pYPO1wfRqrIs/XAYBTIEnf0/MQBfIE6X26xfYGQp6xLOyZUdui/1FTkOhfM1Wsvof60giCRy2Ss
 FdY+AGcLojAPUCRkJ3aLaDKOHORfgIw=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1eaeb0 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=dZbOZ2KzAAAA:8 a=18y8kf0zGk2ujNoxRt4A:9
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: b09lPGNdjhwTy4QZOB0IV2NoSfnA5MQ2
X-Proofpoint-GUID: b09lPGNdjhwTy4QZOB0IV2NoSfnA5MQ2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130057

A buffer allocated with FASTRPC_IOCTL_ALLOC_DMA_BUFF is exported as a
dma-buf that can outlive the fastrpc file it was allocated from, but
it holds no reference on that file's fastrpc_user. The dma-buf
release, attach and mmap ops nevertheless dereference buf->fl->cctx
to strip the SID bits from the DSP address. If the fastrpc fd is
closed first, e.g. when the remoteproc is stopped, the dma-buf release
reads freed memory:

  Unable to handle kernel NULL pointer dereference at virtual address 00000000000005e9
  ...
  Workqueue: events delayed_fput
  pc : fastrpc_release+0x34/0x70 [fastrpc]
  lr : dma_buf_release+0x40/0xa0
  Call trace:
   fastrpc_release+0x34/0x70 [fastrpc] (P)
   dma_buf_release+0x40/0xa0
   dentry_kill+0xec/0x2d4
   finish_dput+0x1c/0x90
   dput+0x3c/0x40
   __fput+0x110/0x2f0
   delayed_fput+0x4c/0x68

Taking a reference on fastrpc_user from the dma-buf would create a
cycle, as fl->maps can hold the same dma-buf and is only released when
fastrpc_user is freed. Instead, save the handle returned by
dma_alloc_coherent() in the buffer and use it in the DMA API calls, so
that the dma-buf ops no longer need fastrpc_user. Remove
fastrpc_ipa_to_dma_addr(), which has no users left.

The crash was seen once on Nord Ride when stopping the ADSP remoteproc,
among many test cycles. Whether it happens depends on the dma-buf being
released after the fastrpc fd and on the freed fastrpc_user having been
reused.

Fixes: 1d94ce8996d7 ("misc: fastrpc: Add support for new DSP IOVA formatting")
Cc: stable@vger.kernel.org # v7.0+
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712), backport to 7.3.7
Tested-by: Gray David <3059305632@qq.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8d75..0833dec76799 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -231,7 +231,10 @@ struct fastrpc_buf {
 	struct dma_buf *dmabuf;
 	struct device *dev;
 	void *virt;
+	/* DSP-visible IOVA, may include SID bits */
 	dma_addr_t dma_addr;
+	/* Handle from dma_alloc_coherent(), without the SID bits */
+	dma_addr_t dma_handle;
 	u64 size;
 	/* Lock for dma buf attachments */
 	struct mutex lock;
@@ -372,14 +375,6 @@ struct fastrpc_user {
 	struct kref refcount;
 };
 
-/* Extract SMMU PA from consolidated IOVA */
-static inline dma_addr_t fastrpc_ipa_to_dma_addr(struct fastrpc_channel_ctx *cctx, dma_addr_t iova)
-{
-	if (!cctx->soc_data->sid_pos)
-		return 0;
-	return iova & GENMASK_ULL(cctx->soc_data->sid_pos - 1, 0);
-}
-
 /*
  * Prepare the consolidated iova to send to DSP by prepending the SID
  * to smmu PA at the appropriate position
@@ -483,8 +478,7 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
 	if (!buf)
 		return;
 
-	dma_free_coherent(buf->dev, buf->size, buf->virt,
-			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
+	dma_free_coherent(buf->dev, buf->size, buf->virt, buf->dma_handle);
 	kfree(buf);
 }
 
@@ -516,6 +510,7 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 		return -ENOMEM;
 	}
 
+	buf->dma_handle = buf->dma_addr;
 	*obuf = buf;
 
 	return 0;
@@ -887,8 +882,7 @@ static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
 		return -ENOMEM;
 
 	ret = dma_get_sgtable(buffer->dev, &a->sgt, buffer->virt,
-			      fastrpc_ipa_to_dma_addr(buffer->fl->cctx, buffer->dma_addr),
-			      buffer->size);
+			      buffer->dma_handle, buffer->size);
 	if (ret < 0) {
 		dev_err(buffer->dev, "failed to get scatterlist from DMA API\n");
 		kfree(a);
@@ -936,8 +930,8 @@ static int fastrpc_mmap(struct dma_buf *dmabuf,
 
 	dma_resv_assert_held(dmabuf->resv);
 
-	return dma_mmap_coherent(buf->dev, vma, buf->virt,
-				 fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
+	return dma_mmap_coherent(buf->dev, vma, buf->virt, buf->dma_handle,
+				 size);
 }
 
 static const struct dma_buf_ops fastrpc_dma_buf_ops = {
-- 
2.43.0

