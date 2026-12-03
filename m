Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314275;
	b=yiDQ17zicY9m10KEYBG4H6cYDrXECdRqh3BrLayXQG5wthQqgx9/L3Ew3QHCYzkGLQ9r
	 qBN1burX0uFx2x0yBdwfZyDdpnG/WOJVs0oAL41tnPVstRreWm6evG70e7FLBSGvIlTfi
	 KAEHwdbVElvzs17aHi6LAe1mx350U6bBKApaRcsAZB9AJm6uWvV7UDD4pE65pS384WwFI
	 1XkBBST78qKQE8P13Vu0MttjecOdxW3SxjAQtm2aLCDvh8/vvNdD3FxU89+uJht4/UjAC
	 UBRz1LFcZ8tSF70JKKdD0OzfXiY6LWikWkRkKmU+BhCz1T1YeE8U3HSjL4qB+qP1y4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J5/OyXwJhXU4yZP/4FKYoLeC3OCOKokXIX2VsrAEeA0=;
	b=0ZiJ4jnYtnqIR2wnIRPQMBpMnoYsiOHZK5wr3tV3f2mFicB979aVMI4ipw6opGJseKof
	 z+MU7pDF1UDfpiNKuSbaqRefWxQyINGvJLx2BAHjODio6rv25jOGwBq/ycHz9qp/hJQC+
	 vO72bFSXCTUUyuuDE58zVyq9nVKp3SFnSTiRXv74pUq1fOyIL65HPDEzQIe99PWm/iayQ
	 IOanVXfB+je2nRwfK2WsNamll7jCKz1Zhckd0/zIB/QKxQA/CzZ2H6fhmiFwiIcW/FvTJ
	 l0HrHfpEUmuL+3g8zspAsPtIifP+OOO4+ZOWMeMBeMFTy80OO4HBwnhrbmRJdkqUULw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LWi+0Nzs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XjKGLDKu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8813E606A33C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8813E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LWi+0Nzs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XjKGLDKu
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmIED165193
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:11:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J5/OyXwJhXU4yZP/4FKYoLeC3OCOKokXIX2VsrAEeA0=; b=LWi+0NzsjTHXdzsp
	0crMLkjqXvdP2mJ6CdBLJo6uc/LVEBSUdbBJ7RaDHHy5akWMTMG7aF3F2eapcZb6
	sM1ABV/lepL0LrUecSeviRi8VoPVnnTgBjKUPtgoADRDDxUEQJ+3rX6dDTvjfg/l
	MXB/TVBCHdqw/fuZuuaPAa4ZCjUsZqbmyawgzlD1RQfbvtnVxS3/XPuGnPCz4/dZ
	iGU3apEJV9YHM1uviSqGPxAh+1ZQl6e0W+bM+tbjSGdsDolo+jPS1tS5KhRQWkNl
	hXpKJyiEcl5th/RY4cf5ZgCRlYU8Dg6kUua///zXCNtcrJRktQ3D249bqaPF4Nxl
	y41ZZw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c9a6u0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:11:13 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8bb1a7b0e52so9909534b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314273; x=1796919073; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J5/OyXwJhXU4yZP/4FKYoLeC3OCOKokXIX2VsrAEeA0=;
        b=XjKGLDKuWCQPWvWipDNCKzfOQRcsYoC07JsJezb9hOLGojC6JP7Af8cwkShzzxAYhl
         SwCd4VscZ5TGo2fFDKPwCgLxdI7OrsMS6hDl08OjHXTA1uwWVstupzlTVq77CvuGrUyl
         wcopAur0H3KkhFLw1BXQjCIV3ixFN/j6P0Upltsam7drlL1nKm5IjBGRgP4Ai5hXEL2M
         /gbERjcupiCUfjHaN7qObhEg+0XrUQbyJXfGBcOj8kM3pLg+ga2KI7XjSpy074RWRinG
         kQW2iQcKN1KT+kQ4PnPLKsCyVOYG4472jLDypiRhWkFv6rwf4Ocbfu5CUzxZwEu7Vn/D
         Ljzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314273; x=1796919073;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J5/OyXwJhXU4yZP/4FKYoLeC3OCOKokXIX2VsrAEeA0=;
        b=dUq2S6UGALZ+axcPsj5Twcxe/HoTR4EwrM3D0xm+MKZnlOCd+QqEgHd6yJUh/vtR/y
         VcmzudeJVZyYJez4iGJJoJoMcsTlDlmzqZVCnb3tV607IOPoYAQ7mo3pELupvXK/kvFY
         qEWngx3evt/y3igkm0AvuXloT1VVnBJexm2MWkyXLadVc/G+rE6b1ZUGu01RgcQgb3n1
         EaUNgbhq/3BuifrEaKXSJhgJZDwVrg2LM2OfYTKX+BF63zTWld4hVOlssc29v3fSU8c0
         1xev6jksSUjoqVFHZ8aauqodXnwOeqvcfAg/iBB4nmVjmJGCkvN9ynWkgDgahoX+SCWW
         Vcqw==
X-Forwarded-Encrypted: i=1; AL+hErHfnXZp3m0R7tj/JW2WoSHw9GyJSdkiAodcwmH8vtG7F/IoSnfEGCtSli11CfDbX2gqva9ilU5VbCXqxHo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9u51nKH796LPS/C6FaKqd8U+auF2updUW+9vc8SZitV7kxx/SY
	PoeyN7b1GVyh2yEf4dkL0EB70csI2IgpPCZioau4QcVw1cLHvGQEp/DN9YOV+qkds2ZZ+K49IX5
	rlMQ6EG7AOUXnSUaEFOz0QDvDjo6RIYWPSxELc8v+ZrVhvJ3O4YVVwFb9Vvta7kKT56M=
X-Gm-Gg: AZFdTZc+YszaGtNHKC97LrQyAFTYs9U4Nud+d3dSc7c4/uh8KEHJbIBZDO+CFR7FhJw
	8bbLvVeJNQXmd8C7vQFsQsog6SAtnCCdxUsZ7QbUrz5CeUddaXZ7z7ybe+uVH3yRiYRbzyazZyq
	RbhtrEh47O+dlYHC2dKyxUkjLOC3Ztge/auY4IoaeMXvusyRz62D2DQj8B4bESZHyWuVUpm2dsC
	Y5fN5zW/Db0YgenQkr5bbUJWLjJnJ0uxu43pF8CE6156SnewHKYL/S8H5rSDPQOR3UpdZ5u/l1d
	EyA5zbwN0H5t8DxkpYpuFyruL20Dc5Sz5elkMYR57lwMiMl7UaAcLcCjVBtHFQz2CRKEXtGAgPb
	WZbNWtytozB2qK7NQWtuC1/bH3d0V5mqAjcDBNgAdtXJmy2yr9uHI+3ezOR4LJBAtpjp/dKfzjm
	zbUaOqOe791w==
X-Received: by 2002:a05:6a21:3d8a:b0:414:4676:3c1e with SMTP id adf61e73a8af0-4144676430emr1756186637.10.1796314273178;
        Thu, 03 Dec 2026 08:11:13 -0800 (PST)
X-Received: by 2002:a05:6a21:3d8a:b0:414:4676:3c1e with SMTP id adf61e73a8af0-4144676430emr1756160637.10.1796314272694;
        Thu, 03 Dec 2026 08:11:12 -0800 (PST)
Received: from hu-vishsant-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm25011676b3a.36.2026.12.03.08.11.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:11:12 -0800 (PST)
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 21:40:52 +0530
Subject: [PATCH net-next 1/3] dmaengine: qcom: bam_dma: report residue for
 completed RX transfers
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
Message-Id: <20261203-qcom-bam-dmux-qmap-v1-1-abc2e80a03af@oss.qualcomm.com>
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
In-Reply-To: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314262; l=3886;
 i=vishnu.santhosh@oss.qualcomm.com; s=20251203; h=from:subject:message-id;
 bh=fYAAcBi+Z6SvFY2c3nMCt8os8jqSaMG7n3OFqJumk1c=;
 b=A7NkIndquwDH8+iFLYXa1aBRhz5o6UsI1cRIIZCVubRpErXh6Rz5C0cYMMqj5LEp/tpOTNmw2
 EGZyUnEMgriCYhtHsZv2qdkAQVltrENSgWDTm6ZuA63jCiG8IEs1ZLJ
X-Developer-Key: i=vishnu.santhosh@oss.qualcomm.com; a=ed25519;
 pk=G8/AJPecB1feGI7wxArGWGN0PPGQS0GUaD4THQCbdis=
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b1194a1 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=BUDnAa_mTI4vAE2gg9EA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: 72uv4W5kaJ8ZcBI0wSleruYAIQPEuL0T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX4szY60vZkHK+
 eljTXyuK2gf1oiuXIieIsnDdco3zCvgU+lABYAZMGTuxQlmfTF3hHZFj1sX3SoYcz03idMdPXb/
 iHCl6RCjlDF81I30YC3avf44Oq5tn0blhJQsk7gaMUS3L4Bp62jX8QeC2vEKReYbmJqPag0W0Jw
 QCEmDIMpNJQqRTiWafQKukMFYEiOpLLuYA9nttXcDkrWTI38/Jc5Fma7PnhCQ2ffB5sKMOdCKKu
 UrQNO4GDpQZK9CCF7828A340zGN1AEr8G2vs8FCdoWhx9oLwUlF7zaFs0T4jtzxrKeinnVRicas
 F+koswTOE0zTkTMMdItTlIoKphQ6qihHtWFF2nJqPb/Sc5Z4z5lZc2Yj6hiWgILMBELy00myhIH
 fC4QtKLmdTszNsOhwwTpmYWOs8vuV+fTX7X1kZhAA47WF/U/5MkTA2/MtpW8uxD03uUZZCJEG8v
 nV0TtYL+W9tfuZbL8Rw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX8zyr8iAd4/bZ
 78DtrjubI7cEl3JK3MOFze56trNQYWDSmNcn162bWVlI9Rgo6kP+2pFfUNpt+IH5BPeZTKxh9dy
 w41Rle4vQB5w0B4fTIbkISIif24NR/4=
X-Proofpoint-GUID: 72uv4W5kaJ8ZcBI0wSleruYAIQPEuL0T
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030064

For device-to-memory transfers, the BAM writes the number of bytes it
transferred back into the size field of each completed descriptor in the
FIFO. The driver ignores this and always reports a residue of zero, so
clients cannot tell how much data was received.

BAM-DMUX needs this, because the modem can send packets whose length is
only given by the size of the transfer.

Read the written-back sizes when a transfer completes, and report the
unused part of the buffers as residue through callback_result. If the
BAM reports more bytes than were queued, mark the transfer as
DMA_TRANS_WRITE_FAILED. If a descriptor other than the last one is
short, the received data is not contiguous and cannot be described by a
residue, so mark the transfer as DMA_TRANS_ABORTED.

All existing users set the plain callback, which does not receive the
result, so they are not affected.

Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c | 53 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8b24ecb9443b0c7eafb73ecfe8f01..b5d661b9af3df05ebd1ef909dea66a98ba938915 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -834,6 +834,57 @@ static int bam_resume(struct dma_chan *chan)
 	return 0;
 }
 
+/**
+ * bam_update_rx_result - account for bytes received by completed descriptors
+ * @bchan: bam channel
+ * @async_desc: descriptor whose hardware descriptors have completed
+ *
+ * On a producer pipe the BAM writes the number of bytes it transferred back
+ * into the size field of each completed descriptor in the FIFO. Report the
+ * unused part of the buffers as residue, so that clients using
+ * callback_result know how much data was received. Only the last descriptor
+ * of a transfer may be short, otherwise the transfer is marked as aborted.
+ * Clients that rely on the residue should therefore use a single buffer of
+ * at most BAM_FIFO_SIZE bytes per transfer. The residue is undefined if the
+ * result is not DMA_TRANS_NOERROR.
+ */
+static void bam_update_rx_result(struct bam_chan *bchan,
+				 struct bam_async_desc *async_desc)
+{
+	struct bam_desc_hw *fifo = PTR_ALIGN(bchan->fifo_virt,
+					    sizeof(struct bam_desc_hw));
+	u32 i;
+
+	if (async_desc->dir != DMA_DEV_TO_MEM)
+		return;
+
+	/* Read the written back sizes only after reading BAM_P_SW_OFSTS */
+	dma_rmb();
+
+	for (i = 0; i < async_desc->xfer_len; i++) {
+		u16 expected = le16_to_cpu(async_desc->curr_desc[i].size);
+		u16 received = le16_to_cpu(fifo[(bchan->head + i) %
+						 MAX_DESCRIPTORS].size);
+
+		if (received > expected) {
+			async_desc->vd.tx_result.result = DMA_TRANS_WRITE_FAILED;
+			async_desc->vd.tx_result.residue += expected;
+			continue;
+		}
+
+		/*
+		 * The next descriptor writes from its own address, so a short
+		 * write before the last one leaves a hole in the buffer that
+		 * cannot be described by the residue.
+		 */
+		if (received < expected && i != async_desc->num_desc - 1 &&
+		    async_desc->vd.tx_result.result == DMA_TRANS_NOERROR)
+			async_desc->vd.tx_result.result = DMA_TRANS_ABORTED;
+
+		async_desc->vd.tx_result.residue += expected - received;
+	}
+}
+
 /**
  * process_channel_irqs - processes the channel interrupts
  * @bdev: bam controller
@@ -881,6 +932,8 @@ static u32 process_channel_irqs(struct bam_device *bdev)
 			if (avail < async_desc->xfer_len)
 				break;
 
+			bam_update_rx_result(bchan, async_desc);
+
 			/* manage FIFO */
 			bchan->head += async_desc->xfer_len;
 			bchan->head %= MAX_DESCRIPTORS;

-- 
2.34.1

