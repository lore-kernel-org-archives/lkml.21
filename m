Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228581;
	b=X4L5k5CQq1tiPmpwU26uLtTlxKidQltC0tp3f1fa/nbgo4/jrZwHmBYz4rYLW5F+pFxg
	 4CykN0Th1Ix9ge47aN400ZrbexcY11Dc26bJjD55/B3IX+oa1cIdxRcZsWfOrtmmEnsf2
	 snv3l1y2X+CyCvckQecPsQXZSHzrqCqNcySubg3sYAyZW6PKG2JrLqrN8hpfoKVPG7j9w
	 RlSq3kU386gUGutqHvuyDlmuWXoO8tbGKjQVaoS3Fu7XuRhagaEEFWdOdp34Geg4t4aGU
	 Rzf4OCS+MHqxgVPSnJMKYJR0yfb9QFTpU/sStVHaPRqypJ3xvn3PzaKwBya+NIqReTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228581;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oXkf6nJ9FPi09cuBC3rfeDrpRJFMuHnFWWaltQRjE8Q=;
	b=xrVAHCk0k8cHWmV4zCQr0miEfgRc5m9bxPo4vBcstkiAXIPXSkDW/kPyZ57HJAOh7XDg
	 J2OKGuL4fnXAHLmdsUpaHqbT1eJRYElTQEaCxxAtKP522hZBilwHkg3kwZT3NP0kr1Y3A
	 rThxmimTobUtQ2O0D+KGEWDwOSpf5//kK+SCrCWizVa4gRltaJVhPZ87k67ovhfNZ1X6J
	 PaSghXsMYbaUGeLgJC3uBa39eR4ldlK5P8p5CmL/kYKbxrQzdbAvl9iNO5MGo2jEcWjaD
	 8PR3XEqm72e5iX4EYc6K75j3x7AVPaYXUBeChOp4P9kb2UPSPTKb11GWl/vHjFnG6pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lEX1G8VR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PiVbhr42;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1F3606A336
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E1F3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lEX1G8VR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PiVbhr42
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3fDU63801837
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:09:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oXkf6nJ9FPi09cuBC3rfeDrpRJFMuHnFWWaltQRjE8Q=; b=lEX1G8VRZdr4jPZF
	wGH+7zYeH2qHX6Xab/SjxHaRTv+gnsQmwylc77Yn6uuxodAbb0AcNEcWdnxbZ45i
	uPTjGk3Jr/SUFoTf9zWCJtDVvbGZLWlPK88mTB8VoR3IgDB5xaHhu6sYxnbio5Fc
	/xc+2lHvu+MlF3k280FtUNUNNeC6gaY7yJ8YPlXjhx2Fs5Mr/57EEOLCNBRfFo9P
	sul8ynINgIM2HyjpYaeUJS5JM4vw2t0zCcnOq3HlGunrE8H3ww25G43oVlmJh4OB
	vUMpQFs3c2dDEcaAsYVuAWJ1YxS7VxoyQdJvI9d6ZOp+pOGGUJ9UCxBLLf02f+18
	f2yTNg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsgsyn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:09:39 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f05c68629cso18330955ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797228579; x=1797833379; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXkf6nJ9FPi09cuBC3rfeDrpRJFMuHnFWWaltQRjE8Q=;
        b=PiVbhr42/m1s/5StmLvmm7VTNcYKotG1jNGJ3MlCRCz/oFmTLKQLS7OvPFxFIaeXO8
         /8qe1zNdo8vvzHQYh2XOj6MTOk5KFjtg4f1/hIR8A+8xLI25Tw6Fm0ZsMdEnNmBSvmrF
         sNv729E/EY44pqZvFRDsuLBSXpoh8JtcWFkDD30wrlzWx/C0uycsQsLibDupn5CGe3X3
         WPc/jvcY7vDVX7S3eNh1m2JbDaLpjkPYrZtTgQ6XHVTS5S+ecqP/iLjJKkH+W5tmUjAr
         9mlSJCc9xN1uX2nX1i16qBwScMb1PyKUlsY1TzG8SvBT/knVfSbLO92XT6rDV0xQ6Z5Q
         hqeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228579; x=1797833379;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXkf6nJ9FPi09cuBC3rfeDrpRJFMuHnFWWaltQRjE8Q=;
        b=FNY5kgfiuVLUkEPGTnpyTXcdjL30h0Q6ZuMpk2aimP560/I7JQEpEtfLUJem+zESz/
         Rxxk0QW0Y1d6IB+q2DX0+WWVpbR4jkQwLMLo6JV//7NDi8PZLIZLgzZdFk2JHUFYjbMz
         /RHYqriFGeb9uM+Y4HrBIpRypxXZAi1glI4xAtTF1T1vpQiC+C0PkVtDxn8GjDWVCQJ0
         VR3xF1d282FEXuG7shjSEyf/GuDsu+CWsydvgfoA7hpL8p6nI9J5T1Rdo2Tw58GVVeXK
         +aQhLL+bKOa898JJ+99whXael/hVjbwR9gDlwhwdm9MWei+y37H/3bTVw9xUtFs8ZZWU
         eXXQ==
X-Forwarded-Encrypted: i=1; AL+hErEJAzZX1An3ai6HrEnVBKzIIwnjWEvw7j1y0XXjA+D5Hj+Kaq0nkRChWZmrCIVkQqRGViVibUe302vZs9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP4AE/j5ddEMY6JSZe9mbv8RHj78WTV946OeyaJUH/QfSEIq+s
	vJYSrURLAgRqh+tQd4fukUmNmfKOrJqguRrvl4ixCwiuwy6ePlB8hbrNprzqWY94ZozG3QAVXTw
	iywpwOFMPH9tgMbod5SyJ/XGXbfttGggh4Kg1W9hlrlKJZthUZetY7fsJK8lZmPIfytc=
X-Gm-Gg: AZFdTZe5gjUMi5EmNrlc69WV9roAa8ZdFQDUfPEX6GTgA6BK5mpyK5nB3W2FeHV+sc9
	hIMSxtsVk5FzaXqtou6SiTkZHEe6mSSQoOCwYX1IGmq49/QvWS047MRATVPX6rcl9Fs9E6LcUDU
	4P46ySBGP15WYpEiBhwO6PuCmKKMBEOu3r3J0eCPkGND/eqYoGJMfFA+4srmrfeeU4vGuFIKqdk
	/BhvzfX27qB79ONesOcdQAdM3JkOgdXPAvHLuA3bpXmQ7q/D3ykyso3XOdwGiLcJGb1CqJBK2Ex
	PYI3bDUJ4OjkER9kEIqkLy6By78YZqPIor/NwS/YVgbk/++cIhxBIonZqTKQrcSUviBuuCuaJ+B
	8gJ+QM2Q3PFgZBvKOXPFI0U2sZ7M2G7VG+6FCNgw6wKqbRoZkIh8jTZskMW2RrlcsE/qKLa0WD+
	PJejVhXFDt
X-Received: by 2002:a17:903:26c5:b0:2e9:740c:36c with SMTP id d9443c01a7336-2f4a93dfd66mr39276845ad.41.1797228578693;
        Sun, 13 Dec 2026 22:09:38 -0800 (PST)
X-Received: by 2002:a17:903:26c5:b0:2e9:740c:36c with SMTP id d9443c01a7336-2f4a93dfd66mr39276645ad.41.1797228578131;
        Sun, 13 Dec 2026 22:09:38 -0800 (PST)
Received: from hu-parihar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b73asm31829445ad.15.2026.12.13.22.09.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:09:37 -0800 (PST)
From: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:39:10 +0530
Subject: [PATCH 3/3] misc: fastrpc: enable SID pooling on the CDSP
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
Message-Id: <20261214-sid-pooling-development-v1-3-e2d93fe7640f@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX6prryIXFGC8r
 /2tmfniIv7jchFERB+8otQfd9AQ+3WBdcXTDd/uQRmYZBvoal+YaEFF8HUvZAb5jIIY8+/FkJgd
 ldhl4oQEV+qk0hg/LGQdKea7moPzgYs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX6O5FBPGHOzok
 dQ5tIvNFZJIgQwWsXagGijpNoKdSUKdu0oTbcokti0HGnmp7/V83Bp1hc4PIZ1drdGH/oO0FvFF
 g6cfZKom13lwiYHXfbcf7d9KyScEsmueyvXbCnD3s03Km115KdJsi49Iu/l8+LJZHeCNoVXy0Cn
 6TTQUJv6xwHyoLsLBmQeJnCuaP5q0fLqVNQObIM+F7YA0jFrM6uRWi5mJsEPKVoHnUynXhBEpSb
 XuxT6yqL+vpwNv1kZDb8eNbjuOf5cKE3wIaBjO9aWQDaoFbR6vGQnJZ11B5XE0dggrGQMFhXwQz
 e6BfEo4Lbx9xeK+35xnjX6Mun+DJYSn7bXuC5rErcYIH7mmsU2owyRwsul/JgqJCYnVYmmzzVog
 BQL/ExV9hwJLnegM3sIwxNmxpWqsrsLJDTy5i1G5BLY9lT/MmM92C6qjID2hfsvEs9iwKvtyLR3
 Irv8ckatuxOckcot2DA==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1f8823 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=ne9P8YcmMPQixkRJrW0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: PuSlCODTwJmM-IaHusjbL4P1VAMRICiX
X-Proofpoint-GUID: PuSlCODTwJmM-IaHusjbL4P1VAMRICiX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140024

Decide, once per channel, whether the CBs are pooled. The capability
worker does it before the device nodes are registered, so no file exists
yet and nothing can be using a session. Pooling is used only if all of
these hold:

 - the channel is the CDSP,
 - the DSP reports the ROOTPD_RPC_HEAP_SUPPORT attribute (131), which is
   present only on firmware that has the security change SID pooling
   needs, and the capability query succeeded,
 - at least two CBs are left for the pool after the reserved ones.

If any of this fails nothing changes: every CB stays dedicated, with one
process per CB, as before. No platform or machine list is used. The
decision is not revisited: if the probe-time capability query fails,
pooling stays off until the next probe, because the roles of the CBs
cannot change once files hold sessions.

When pooling is on, the CBs are ordered by their "reg" value. The first
three are reserved: they keep one process per CB, and any of them can
serve the root PD or a signed PD. The remaining ones are pooled and
shared by unsigned PDs.

Not part of this series: the per-domain IOVA alignment cap. The IOVA
allocator aligns every mapping to its size rounded up to a power of two,
so a buffer above 2 GB cannot be mapped in a 32-bit CB, and a CB holds
at most one buffer of 1.5 GB or more. That needs a generic change in the
IOMMU/DMA layer, to be posted separately.

Depends on: misc: fastrpc: query the dsp capabilities during probe time.

Signed-off-by: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 118 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 118 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 92971f7d02e1..f2fb78512b34 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -5,6 +5,7 @@
 #include <linux/completion.h>
 #include <linux/device.h>
 #include <linux/dma-buf.h>
+#include <linux/dma-map-ops.h>
 #include <linux/dma-mapping.h>
 #include <linux/dma-resv.h>
 #include <linux/idr.h>
@@ -41,6 +42,21 @@
  * only one session.
  */
 #define FASTRPC_DUP_SESSIONS	4
+/*
+ * SID pooling (CDSP only). The CBs are ordered by their "reg" value: the
+ * first FASTRPC_RESERVED_CBS keep one process per CB, for the root and signed
+ * PDs (any of them may take any of these CBs), and the rest are pooled and
+ * shared by unsigned PDs.
+ */
+#define FASTRPC_RESERVED_CBS	3
+/* Pooling stays off if fewer CBs than this would be left for the pool */
+#define FASTRPC_MIN_POOL_CBS	2
+/*
+ * DSP attribute that is present only on firmware which has the security
+ * change needed for SID pooling.
+ */
+#define ROOTPD_RPC_HEAP_SUPPORT	131
+
 #define FASTRPC_MAX_VMIDS	16
 #define FASTRPC_ALIGN		128
 #define FASTRPC_MAX_FDLIST	16
@@ -3107,6 +3123,101 @@ static int fastrpc_device_register(struct device *dev, struct fastrpc_channel_ct
 	return err;
 }
 
+static int fastrpc_sess_cmp(const void *a, const void *b)
+{
+	const struct fastrpc_session_ctx *sa = a, *sb = b;
+
+	return cmp_int(sa->sid, sb->sid);
+}
+
+/*
+ * Decide whether the CBs of this channel are pooled, and give them their roles.
+ *
+ * Pooling is for the CDSP only, and only when the DSP firmware reports the
+ * ROOTPD_RPC_HEAP_SUPPORT attribute, which is present only on firmware that has
+ * the security change SID pooling needs. If the attribute is absent, zero, or the
+ * capability query failed, nothing changes and every CB stays classic.
+ *
+ * The CBs are ordered by "reg" (the SID). The first FASTRPC_RESERVED_CBS keep one
+ * process per CB, whether it is the root PD or a signed PD, and the rest form
+ * the pool. A request on the pool is tried on its CBs in this order, from the
+ * first one. Pooling stays off if fewer than FASTRPC_MIN_POOL_CBS would be left.
+ *
+ * This runs once, from the capability worker, before the device nodes are
+ * registered: no file exists yet, so nothing can be using a session.
+ *
+ * It is not run again. If the probe-time capability query fails or times out,
+ * pooling stays off until the next probe, even if a later on-demand query
+ * succeeds: the roles of the CBs cannot change once files hold sessions, so a
+ * late decision would not reach them anyway.
+ */
+static void fastrpc_pool_setup(struct fastrpc_channel_ctx *cctx, struct device *rdev)
+{
+	struct fastrpc_session_ctx *sess;
+	int i, nreserved = FASTRPC_RESERVED_CBS;
+	unsigned long flags;
+	bool active = false;
+
+	if (cctx->domain_id != CDSP_DOMAIN_ID)
+		return;
+
+	spin_lock_irqsave(&cctx->lock, flags);
+
+	/*
+	 * Only firmware that reports ROOTPD_RPC_HEAP_SUPPORT has the security
+	 * change SID pooling needs. Without it, or if the capability query
+	 * failed, every CB stays dedicated.
+	 */
+	if (!cctx->valid_attributes || !cctx->dsp_attributes[ROOTPD_RPC_HEAP_SUPPORT]) {
+		dev_info(rdev, "SID pooling not enabled: the DSP does not report support\n");
+		goto unlock;
+	}
+
+	if (cctx->sesscount - nreserved < FASTRPC_MIN_POOL_CBS) {
+		dev_info(rdev, "SID pooling not enabled: only %d CBs\n",
+			 cctx->sesscount);
+		goto unlock;
+	}
+
+	sort(cctx->session, cctx->sesscount, sizeof(cctx->session[0]),
+	     fastrpc_sess_cmp, NULL);
+
+	/*
+	 * The pooled session shares a single device-less fl->sctx across every
+	 * pooled CB, but each buffer is still allocated against its own CB's
+	 * real device, so coherency is correct per buffer either way. Still,
+	 * mixing dma-coherent and non-coherent CBs in the same pool would be a
+	 * surprising platform description; refuse to pool rather than guess.
+	 */
+	for (i = nreserved + 1; i < cctx->sesscount; i++) {
+		if (dev_is_dma_coherent(cctx->session[i].dev) !=
+		    dev_is_dma_coherent(cctx->session[nreserved].dev)) {
+			dev_info(rdev, "SID pooling not enabled: the pooled CBs differ in dma-coherent\n");
+			goto unlock;
+		}
+	}
+
+	for (i = 0; i < cctx->sesscount; i++) {
+		sess = &cctx->session[i];
+
+		if (i < nreserved)
+			sess->role = FASTRPC_CB_DEDICATED;
+		else
+			sess->role = FASTRPC_CB_POOLED;
+	}
+
+	cctx->pool_sess.valid = true;
+	cctx->sid_pooling_active = true;
+	active = true;
+
+unlock:
+	spin_unlock_irqrestore(&cctx->lock, flags);
+
+	if (active)
+		dev_info(rdev, "SID pooling enabled: %d pooled CBs\n",
+			 cctx->sesscount - nreserved);
+}
+
 static int fastrpc_register_devices(struct fastrpc_channel_ctx *cctx,
 				    struct rpmsg_device *rpdev)
 {
@@ -3306,6 +3417,13 @@ static void fastrpc_cap_query_work(struct work_struct *work)
 	fastrpc_user_put(fl);
 
 register_devices:
+	/*
+	 * Decide about SID pooling once, now that the capabilities are cached
+	 * (or known to be missing) and the query's session has been released.
+	 * It must happen before the device nodes appear.
+	 */
+	fastrpc_pool_setup(cctx, rdev);
+
 	if (fastrpc_register_devices(cctx, rpdev))
 		dev_err(rdev, "failed to register device nodes\n");
 }

-- 
2.34.1

