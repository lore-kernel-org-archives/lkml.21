Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444298;
	b=5ZSV4/CIrC45jN6SA6LU/lyBZObqgvjFZKnZ+PN6Xr7Ae5j8pUhGKAGGql3xibzOiqnH
	 rgRqAzO0q1PouilAHJVuCGT2VQy2vEosNlAvqtwcdwlwzm0lfZvFimIJGMrv25BQqP1QH
	 7+253oheIhBOeIsaW6n4iayyDJT+RGtmvrLGeDjkYsVGPd6eVCfE2IzCkhgmHg6AgjqTj
	 1xfaH2v/gylwKRqimvOo80xvlJ3CyQeOZEhxfJEGi9Gsuk8FLAGKGHs41VE3FUk5bdxsu
	 9TPx/6mdBJTi1H2UgHiEBAQP62u2kHB8F8x8sWcEIxbtTMgvokfyTjp32sZZr8K+5Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444298;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=93p+eaudFQTECRgGRvR9t5MgmlrKQxKhuzV1W2jNI+c=;
	b=oT3SJ6kll7YYSnfJBxrJGgrXix2JWeTsarV4d4FlmVqPF4MD+fBDBT4xYuOVmrxlsPwR
	 xNOTh5LrailJFO14DB4xMqSQGXhx0SrVSl9X6GjqWRo6pfluKtT0wqgaMZMdCdPpKm1p7
	 LhdEOHE3x+kzZoYd+B5HikI5MipLPZZKVjVONGxeDnv+04WIxwG4NXrMI36rFS0OSd2Ua
	 xXrQDt7Gdk77uU3z7I3tf6LfcA03yBou8AJ9m3bds9C6lVSYrZ9RM7Ftsr/ajFFPpSnM1
	 GzhMz/uwzJY2uhwwSdfkAEC22ocBifM1JWiLTjW+wHx1eKmxZ7tt2FEU++4LjpRMNkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X2TPgmfP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=giLfmBXY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA85F606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA85F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X2TPgmfP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=giLfmBXY
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pT3K3749880
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:51:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=93p+eaudFQT
	ECRgGRvR9t5MgmlrKQxKhuzV1W2jNI+c=; b=X2TPgmfP1D0A8CQmhtMCl7wyyHR
	G7n703UFLOHOSs57J6/7mx3Ky/37wGIRc6OpTJA/cIP/OUlkpbVwMqoIZQfOimg2
	+Ob1qa+uf3tiXd3Iml1rPwRJc/zGYkWP9cocpCBBnvnvmJ4e6rP8UVw8b0cJ0pqo
	eNJ+2iDLHWHLvGPmvvLKE15ep/uL6px/hrJVWZszbxbq/5DQwPeKpJ7ShzWJBSEt
	7UWpv3L9BMDairWGJdaPpw+SIjF9mfvZCU9WLs2UBW/mF0Jy4TUH8dHltds9yz1R
	nFzF6LM5Bs/fQ6PKY9I72+PB3sUIVG406gtr9BDK9J/1t7Ik6UtwWMD6IXw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh4egw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:51:36 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbd9ebc831so3632107a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798444296; x=1799049096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=93p+eaudFQTECRgGRvR9t5MgmlrKQxKhuzV1W2jNI+c=;
        b=giLfmBXYIc47LngcpixZO5nZuN/4+k9FGDCzU7nRCvHSPvtWhYcaZFHlgqZOcBOuHg
         SLdXrpfAnvm6POJUsaSwbPi9IXRlc8VltHM1qkicKJlRjls9pZRzsHO1Tly7be9JRi3q
         UIlkfu4koP1xmaZk+KfrQlHdk+jAe6vXKpCnusgHBWF1VdctLnGwJph7UcqW+mm4xvlG
         ONyVt57UfLruoRTYEfNux/RiPfmZmYcpOxjxwo3lMaiQpHR0D9p0lc2yxZDvEQd6RakB
         188nK94xMCYlPcvGikr3OiCWweAYtFUozCz3Ll6ZPTGg6Qs04S0TfB+9EAYiaJXbtyZI
         Xb9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444296; x=1799049096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=93p+eaudFQTECRgGRvR9t5MgmlrKQxKhuzV1W2jNI+c=;
        b=C2TJAOB3/9sh2yMzbCg5US4adAG5y+l5NOwj8LV43zoKQkzZ0ryK0+B1b/bt5dbign
         OCUiN23IwCzMGgxsMKV28/8rUvwJiYMjOFTgpSuW4/Qm8wc+GRwV9uPpUnOmjEgBWTt4
         1oM/NNuYVM+l8rkPc0REZgZ3h8McGyMR91ywSMMqD5orhadIdGcziZSu2G/1oDr7FDhX
         87di866KO0ZCjwdmzA/vgjLpTcKu+5KGsUKeiqYXEmPoPsv1JNVrxKSiY5zzlWh0Ycvj
         iIWs6LxCtxVUmdtKr8mqBMVf6ydYbxQV/puTjdMbuJvEUCPEHYw09JiCXted0pI7lHds
         3JcA==
X-Forwarded-Encrypted: i=1; AL+hErG2/k8TDdfet+4x3A5Vy+GOtBvryllSUjAGQq4fqUfNV2lDa2vb2UQL/41wRlX+MzTdrP+fevy+SIIhHXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdEiG/EdLhsZ3D6pMWx+pgP1k3HnVmxsBCGjcyRTc+au3NCejO
	98ddet+Hik1XHdpzhTx/A4xtEa9ccc4fUL/nLo+607K1TNjcdbSHBnPZtrpkECEI4Xu4QxISorl
	ILYBAitx4AT48/iBFYuW4/E2K74s+i5o1Jq+Emr3AYl5CIlIub7HtNvwzdPyCxMg4Vdc=
X-Gm-Gg: AZFdTZfBm5ZmIBCa8+OR9PV29qoZR3uooTbyhOn07e6Kq5k8e6zd+dD74Pge7i6nFzK
	ZJtRyGRnhXL5rvL3NZH0RoWdGumfHTBc/n9V+UcwuTY9gEfBc8BveLfMd0+Xu/9at86v6KE1Qk9
	Gv+sJ8+2MKe5Re8oxlci/iURLPLqCkEp/9zZ403O/SxAQgaGh6Tt5rBOmITCTqy1m6zD+yDdt+/
	q6fT3b3D+Jrmd/OY5jodQTHWs1KZTh6iVwVM2SaAlvcV79Nx5ulU0hOGQl5GTXFNWPYAfaAlOKZ
	rFUt7FT6fJCdgeTUODA9nyfqT//GISrXZbdmbQ99kLC7U/q3GgEXoMdDcTnE/3N56JaCx02Zaoy
	ax5uiFUY30yEF2FCr6VDnWtgkeNyHnqwX+SWXmqBhLFbyEctKNBcjNDvjxjs4SZiLxvsf3S4rO3
	fgqQo=
X-Received: by 2002:a17:90b:4d0d:b0:3bc:97c2:4625 with SMTP id 98e67ed59e1d1-3bc97c246d1mr1201201a91.38.1798444295567;
        Sun, 27 Dec 2026 23:51:35 -0800 (PST)
X-Received: by 2002:a17:90b:4d0d:b0:3bc:97c2:4625 with SMTP id 98e67ed59e1d1-3bc97c246d1mr1201187a91.38.1798444295072;
        Sun, 27 Dec 2026 23:51:35 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm45426172a91.10.2026.12.27.23.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:34 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v2 1/4] firmware: arm: scmi: Add a channel lock that Raw mode can release
Date: Mon, 28 Dec 2026 15:51:13 +0800
Message-ID: <20261228075119.171128-2-xin.liu@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX0leYZs72t8Xb
 GHDMhawFD4ZmbKNw34WIKKEYGrpMjb/M6x0kLX0iyp9PJOvnVGEqe68DautlS31nuvLAkkoHiOa
 z/zPHpfE8CEBrv9QccWmr0HlDFnOUkUfEgbSj6svoDQlh4tbHuFMdSjPeQUZoeVvRGPs83q4EJC
 wDCpJyqUqhGSTb/BiZ8BSp8n6GhLEHpnXSsPb/MYTfJv5C+jab6m2889JsxH6yptvyg+N6h30sg
 YZOxWnrnog1KUPsrfSrk5BH+Lq2qgrA7YkR6/vjYHhnJt5Mi4ltvOltp++tmfC/wyZmdkXqGek7
 LSLUECQqFlJ3xt1lU4QnJBYjTfKSMann6eauFqe3Cxg9U081+uZfv2VdA7mRQXEOm2+tmG79IVb
 jVIIIAbQ5AbShC3DYKOhm+gLKl18zObSiwTmZu35Yww2rbY6KmxGHAiimwTXy0je8mp4JpYxioK
 zObCeeAKpzNDtywEcew==
X-Proofpoint-ORIG-GUID: ChPIWRRFQA6C_gfYuIOpQFo3FddcUNWL
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b321508 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=b3IeZw3AGro1JLqqQAgA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX+DbsmUofqnLV
 SX9EyCnigGYFeBzr06lX74Zcllkbp5NgF5OqR0J3JEhR8BAXxeuyeivbN88fthMjfFdwgszEcro
 Rl3CACvc19/oyZWIx8OCgYAXWKN+KUk=
X-Proofpoint-GUID: ChPIWRRFQA6C_gfYuIOpQFo3FddcUNWL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280030

The mailbox, OP-TEE and SMC (non-atomic) transports take a mutex in
.send_message() and release it in .mark_txdone(). SCMI Raw mode calls
.mark_txdone() from its deferred worker, scmi_xfer_raw_worker(), so the
mutex is released by a task that does not own it: on PREEMPT_RT this
can leave the writing task blocked for good on an rtmutex it owns
itself, and CONFIG_DEBUG_MUTEXES warns about it otherwise.

Add struct scmi_chan_lock and its helpers for those transports. When
CONFIG_ARM_SCMI_RAW_MODE_SUPPORT is enabled the lock is a binary
semaphore, which may be released from another context; otherwise it
stays a mutex, so production kernels keep lockdep coverage and priority
inheritance on PREEMPT_RT for regular transfers.

Raw mode is meant for testing and debugging only, so kernels built with
it give up lockdep coverage and priority inheritance on these channel
locks, also for regular transfers when
CONFIG_ARM_SCMI_RAW_MODE_SUPPORT_COEX is set.

Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/common.h | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/firmware/arm/scmi/common.h b/drivers/firmware/arm/scmi/common.h
index cdd6f887fae7..f6a9cfb54576 100644
--- a/drivers/firmware/arm/scmi/common.h
+++ b/drivers/firmware/arm/scmi/common.h
@@ -18,9 +18,11 @@
 #include <linux/hashtable.h>
 #include <linux/list.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/refcount.h>
 #include <linux/scmi_protocol.h>
+#include <linux/semaphore.h>
 #include <linux/spinlock.h>
 #include <linux/types.h>
 
@@ -272,6 +274,56 @@ static inline void scmi_xfer_async_response_disarm(struct scmi_xfer *xfer)
 	scmi_xfer_async_response_arm(xfer, NULL);
 }
 
+/**
+ * struct scmi_chan_lock - Lock held by a transport across a whole transfer
+ *
+ * Some transports take a channel lock in .send_message() and release it in
+ * .mark_txdone(). On the regular transfer path both calls are made by the
+ * task doing the transfer, so a mutex is used, keeping lockdep coverage and
+ * priority inheritance on PREEMPT_RT.
+ *
+ * SCMI Raw mode instead calls .mark_txdone() from its deferred worker, so the
+ * lock is released by a task other than the one that took it, which a mutex
+ * does not allow. When Raw mode support is built in, a binary semaphore is
+ * used instead; Raw mode is only meant for testing and debugging.
+ *
+ * @sem: Binary semaphore, used when Raw mode support is built in
+ * @mutex: Mutex, used otherwise
+ */
+struct scmi_chan_lock {
+#ifdef CONFIG_ARM_SCMI_RAW_MODE_SUPPORT
+	struct semaphore sem;
+#else
+	struct mutex mutex;
+#endif
+};
+
+#ifdef CONFIG_ARM_SCMI_RAW_MODE_SUPPORT
+#define scmi_chan_lock_init(__l)	sema_init(&(__l)->sem, 1)
+
+static inline void scmi_chan_lock(struct scmi_chan_lock *l)
+{
+	down(&l->sem);
+}
+
+static inline void scmi_chan_unlock(struct scmi_chan_lock *l)
+{
+	up(&l->sem);
+}
+#else
+#define scmi_chan_lock_init(__l)	mutex_init(&(__l)->mutex)
+
+static inline void scmi_chan_lock(struct scmi_chan_lock *l)
+{
+	mutex_lock(&l->mutex);
+}
+
+static inline void scmi_chan_unlock(struct scmi_chan_lock *l)
+{
+	mutex_unlock(&l->mutex);
+}
+#endif
+
 void scmi_xfer_raw_put(const struct scmi_handle *handle,
 		       struct scmi_xfer *xfer);
 struct scmi_xfer *scmi_xfer_raw_get(const struct scmi_handle *handle);
-- 
2.43.0

