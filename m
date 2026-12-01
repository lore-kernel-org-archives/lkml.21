Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108556;
	b=rezLdpKlK9fLNIjJCk8lzzcV7K+RJBauJUFW0SGfcJ513TbMcyfruwNh22GDbBJvOseA
	 6zoyDWn+pKvq9QEs/3L4UvFU4Cppk70+5pNaV/tihf5OaNeKYecFO1l3ln9SZ1Lsh9aIP
	 Hgcn3iGRwS/iGCy6uF48o0Hvvmjvg0ZfX0vuoiRrCaUN1f1pTCDBDXjEs7fYhEdg7NODK
	 3gZG+P+hxf0qdmIOBPl2Anltx3X2LDNADUoud/mcuBE4h0OMSUN3zYlWa4AlRFtlO2BCt
	 Os05NppAUintGF9kKr9GpjabpguGZFotiSIMm8lwjt3ziv7W0YhvqEWGX0Mp5f9xhlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eR+3MMAgm4ZhCui9RJgrBu6UiFb74rYzdYIalNGCgr4=;
	b=MAHmnR6bNykNXrUsZ66T/5sh9iIO82HrrCUlYcKKGcfOC8vPfdiFbjS/soHkX1friT1k
	 avdB0QMIP4knyRZLv330k1qZx+pugFNjkArnla8kVQS/fipxvA8+Ak7uqM25GUGsWynhX
	 7hUBcuybhAiITHaLcodx5/CVgwP6qAo2x4BBBwTaRrIKmI3sFqAsGlt3hkDSjFx2Qib5E
	 GeEl7wyq3Fo9L35QH8Qf686fHOkhJhpITWnDNB7C7QQMh7jWONaXSWjM/BgeCs/rrduod
	 rBpWcR0pag7mRPRdsK5ZxRRjhTSgQAmB2jLyAWEy0mX392Z9IrMnR50Uib/4oUK+5jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpw2YqME;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LosL82oz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975E9606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 975E9606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpw2YqME;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LosL82oz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16mhHX469118
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 07:02:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=eR+3MMAgm4Z
	hCui9RJgrBu6UiFb74rYzdYIalNGCgr4=; b=bpw2YqMEd+Jpdki9gqwZFk4aqk2
	NfB7SSPwPqMZ22INgNrkOx7Dy8iXGpsNbU0unByTnqTeHBnRqLj8BEXdedonBvAr
	u98nFzqFKYaYm0sHThOWh5zjYBjLN5kcTZPyX38aC6vrhdriYenezSA1g4zfmmuh
	PLiv0AbxJug5N9GEAQ2fWgU3rSxPaam5GcaJJ0eCK2dMnwlR5efM4Jep8ANBnOQs
	glZFvf9KjifBZec0TuzsWif5RRkpxfcj/7azXy9O79eyBnpPxhq4d5Q8Yki0e+ly
	nfvanvylQ4Y/8BDbmcgtEfsK0ju9FyopvQ+P7FgA3z2Dcl4FeYyL3VROMXA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa20211-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:02:28 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04580de55so66025745ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108548; x=1796713348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eR+3MMAgm4ZhCui9RJgrBu6UiFb74rYzdYIalNGCgr4=;
        b=LosL82ozGUHiCzPzsWxp6Y7N4oX8RBH3s6X7rf+UkLVJaNgiE15jfuDLkCEG3KOz0k
         iOuhIdWvhS9qiwAnz/87X4mCBV3OrdtdtGRhi8uAC+Uv5jLGXq3+g8OJDRoNz8Vm8jAS
         SRTxKp09ulbCsJtbH3KcBA94TriiRQOg3d59p6n+dxQITqfugVEU4XgW6LF2czlvyOIZ
         eNKBassRXsO53BM6Nz0StGC0USrRjU/aLNfB3PqNG/tjC2AEaUZaAq6FUhO5N94U8YbH
         1IsTHzb0/ZD8pDfAKqBmoixr8vbleNvJ/gJETwSWcko0HDZD9BSdU8PDqr+yvn9moNZl
         R3yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108548; x=1796713348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eR+3MMAgm4ZhCui9RJgrBu6UiFb74rYzdYIalNGCgr4=;
        b=bNr0iGgcS6nJPHTod3vfFl5FEsYIKvy2R26e+S8OSv8B90wq8NhrzObST2pu4Vq20X
         Qun00fFT8oOpAtKYZnKAOAfJarH79+duRkNWnweqByX+yZXy9aB2cRY1XVoy3s1R8nYI
         62qfdFm4SWuQTD1wF00Etc2kk3ssBIe+FSXmlWggANUDFNEXuRIqtAKGlCL5loAzDhWN
         S6GRFvf0pEjoZcG/tOOa0NsT5K/mivRyxE0fXu3PO7sC7DyItvqIHS/tMmXJFswnXNz4
         La5yXE8KaACdRgtxkfIzkbK/FXWt2kJEBE3aiNHu7v92ITWkfWjJ23ysZeaI4yd4BnSY
         QrDg==
X-Forwarded-Encrypted: i=1; AL+hErGv4LPswoJywJr2VC9hlbeGI2U90+4o1fY8kDhBkkOTd/NtvDmKZa95EoKbGro5beIVl+LWXIKh1LgPSuc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5L14TSD2tY08l56yC4zQ6atu1SHJV+LVSUce1/ZUVH5MIoCxE
	PW9VmepFeP8FMWcmZ/3DNLC8dnxHpzy0WPKUxFFbpuN0u0aPWyX1oYLps/e/J9gBEIV2GHLOb0z
	wnJd1yNJ0K8dhCi86n9ITQJhCF9iMp6lw6EkvMCedfj8MZdqEXD8mIXEE46qYAZGd0rM=
X-Gm-Gg: AZFdTZe91Iogn+62pE1dZjGNJzmZ6z8hsQaS9ORBb2EDOnfUbkkYuMKgRgSBM1XXhpX
	uL/1tdK373NEc0j1gRyfRmJ1CSwtGJc5RXD/I0AAu7LWtjy2+VFnK/JInrpjc/U/M3DfBlqlUaC
	TxbPix0RTT7CIRlfm7/0wWDNHcfNwIGF6Zn+47QbVav6u8chbhPVJYK1wPEG6dtPxXXTTlWW54l
	2Z9F0jk1GZSPfCe7pMY6FJOzaZo6thDZizP8PX+XxwoIPJ/898xPp6xt9gKBTq2SHvB/Z8iaEYX
	ghwFlE/kZqLl4293ZFsBplWqqyLp+jTHI3SQtnWH4oZufszY6qS6IdgeTN7d+DXN9wFjwru2mKt
	kFnIrf6if9oJxnoE4CbCuZgZYDJzlCDHqcXnuhJKHDMaDU5GvwFV+/BmgYP5uU4O7d6/8wggPaJ
	ks/ZCd3c5VaGDtUd/+g684JpJ/kPcB9wfi
X-Received: by 2002:a17:902:d2cf:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f03f1767e8mr410673695ad.15.1796108547789;
        Mon, 30 Nov 2026 23:02:27 -0800 (PST)
X-Received: by 2002:a17:902:d2cf:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f03f1767e8mr410673365ad.15.1796108547242;
        Mon, 30 Nov 2026 23:02:27 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:27 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 6/8] remoteproc: qcom: pas: Sequence HPASS ADSP cluster boot root-first
Date: Tue,  1 Dec 2026 15:01:35 +0800
Message-ID: <20261201070137.360878-7-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
References: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0e7105 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=f-kjWi4VwYE3GG3RzIUA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: nU4jIU0VR9vuqFQcroE3VSRXiRvtozOc
X-Proofpoint-ORIG-GUID: nU4jIU0VR9vuqFQcroE3VSRXiRvtozOc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX1WDfzZERGoHo
 zADWzYa+OEIdm8zLsgLJLu7ZC6T8VSitwUKwGcUhRaDcB03Of0AR6i4M5dGcqIWPsqW/8q+FMrE
 Y3t5/XJAZLtNAopsJXCcrP5WY5fZ/m0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX95PCLiufKeCE
 eTCoNKpl1CyjbmsAm/jsVgjNWPOnVbp1tO1VCo5fTQwKE3btUqZJTlqb0RZS2+vb5eg17KzFEXi
 p3gYuur3U8BWxJ3OWhMdPUBLQcvMiO9NVuYOLqjSTMF3sc72qvewpOZ0LLsYJJ8Bs8sYT4wrUIU
 fV0W109qCSQ/+toKbFj4ATUQ/qGwfn+X2/8NBacL1mZUlm/GfwO2b0Y7lI9aV07KmgsJZUaj3vs
 8KovqzgGSj+iMtR00+PF/TC70BzTkvHIMOeDPeh3istRC+YU/6MvNjERO1/KtrBERmh6SCQS5u9
 SrLkt0OCL6ylOmTCObzyMuIsnLC6VlGXoh9C/wWArJaABKmQdyRIfBs4LQKQPFjSLm/auZzV50U
 C5VaB4W9SV3L1DAlu0Sv1u5AshW40GyhQAufowpY9/W3zqWH5B2MRGSp1/3cWiZQtoILj0cA0Tp
 sUyZcbwRd6sIpMcgkgA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026

The cluster root owns the HPASS resources shared with its siblings and
initializes them as part of its own boot, so ADSP1/ADSP2 can only cold
boot once ADSP0 is up. Booting a dependent member first leaves it
without the clocks, resets and NoC configuration it needs.

Gate a dependent member's qcom_pas_start() on the root having started.
The root being enabled in DT does not imply it has already bound, as
probe order between the two is not guaranteed, so fail the boot if the
root has not bound rather than dereferencing it. If the root has bound
but is not running yet, wait briefly on a completion the root signals
from its own qcom_pas_start(), so that a member racing the root through
a restart does not fail outright.

The completion is signaled by the root's successful start or attach,
and only cleared again once the root's own qcom_pas_stop() runs. It
starts out cleared, so that a dependent member cold booted alongside the
root, e.g. with both auto-booting, still waits for it. A root that has
crashed but whose recovery has not stopped it yet leaves the completion
signaled, so a dependent member observing it fails on the root's
RPROC_CRASHED state instead. The state check cannot be RPROC_RUNNING,
as the root signals the completion from its ops->start, before the
remoteproc core marks it running.

The wait is bounded at 10 s, enough for a whole root boot, which may
spend up to 5 s in qcom_q6v5_wait_for_start() alone.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 87 ++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 0665a9498d07..5c96b2b82903 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -178,6 +178,7 @@ struct qcom_pas {
  * @lock:	protects @members and @root
  * @members:	list of struct qcom_pas, linked via cluster_node
  * @root:	the member owning the resources shared across the cluster
+ * @root_booted: signaled once @root has started, cleared when it goes down
  * @refcount:	number of members currently attached to this cluster
  *
  * PAS instances whose descriptors reference the same qcom_pas_cluster_desc
@@ -190,10 +191,22 @@ struct qcom_pas_cluster {
 	struct mutex lock;
 	struct list_head members;
 	struct qcom_pas *root;
+	struct completion root_booted;
 
 	int refcount;
 };
 
+/*
+ * How long a dependent member waits for its root to finish booting before
+ * giving up. This has to outlast a whole root boot, which may spend up to 5 s
+ * in qcom_q6v5_wait_for_start() alone, whether the two are cold booting
+ * together or the root is being restarted after a crash. A dependent that
+ * gives up early from crash recovery stays offline, as rproc_boot_recovery()
+ * does not release its rproc power reference on failure, making any later
+ * rproc_boot() a no-op.
+ */
+#define QCOM_PAS_CLUSTER_ROOT_BOOT_TIMEOUT	(10 * HZ)
+
 static LIST_HEAD(qcom_pas_cluster_list);
 static DEFINE_MUTEX(qcom_pas_cluster_list_lock);
 
@@ -218,6 +231,7 @@ qcom_pas_cluster_get(const struct qcom_pas_cluster_desc *desc)
 	cluster->desc = desc;
 	mutex_init(&cluster->lock);
 	INIT_LIST_HEAD(&cluster->members);
+	init_completion(&cluster->root_booted);
 	cluster->refcount = 1;
 	list_add_tail(&cluster->list, &qcom_pas_cluster_list);
 
@@ -284,6 +298,62 @@ static void qcom_pas_cluster_exit(struct qcom_pas *pas)
 	pas->cluster = NULL;
 }
 
+/**
+ * qcom_pas_cluster_wait_for_root() - gate a dependent member's boot on its root
+ * @pas:	the non-root cluster member being started
+ *
+ * The cluster root owns the resources its siblings need, and initializes them
+ * as part of its own boot, so a dependent member can only be started once the
+ * root is up.
+ *
+ * Return: 0 if the root is up, negative errno otherwise.
+ */
+static int qcom_pas_cluster_wait_for_root(struct qcom_pas *pas)
+{
+	struct qcom_pas_cluster *cluster = pas->cluster;
+	struct rproc *root;
+
+	/*
+	 * The root's PAS instance has not necessarily bound yet, and may have
+	 * unbound again. Without it there is nothing to sequence this member's
+	 * boot against, so fail rather than boot into a DSP whose shared
+	 * resources were never initialized.
+	 *
+	 * Note that nothing refcounts members across unbind, so a root freed
+	 * under a concurrent sibling boot remains unhandled.
+	 */
+	scoped_guard(mutex, &cluster->lock)
+		root = cluster->root ? cluster->root->rproc : NULL;
+
+	if (!root) {
+		dev_err(pas->dev, "cluster root not bound\n");
+		return -ENODEV;
+	}
+
+	if (root->state == RPROC_RUNNING || root->state == RPROC_ATTACHED)
+		return 0;
+
+	if (!wait_for_completion_timeout(&cluster->root_booted,
+					 QCOM_PAS_CLUSTER_ROOT_BOOT_TIMEOUT)) {
+		dev_err(pas->dev, "cluster root not started\n");
+		return -ENODEV;
+	}
+
+	/*
+	 * The completion is only re-armed once the root's own qcom_pas_stop()
+	 * runs, so a root that has crashed but not been stopped yet still
+	 * leaves it signaled. Don't trust it then. Any other state is fine:
+	 * the root signals this from inside ops->start, before the core moves
+	 * it to RPROC_RUNNING.
+	 */
+	if (root->state == RPROC_CRASHED) {
+		dev_err(pas->dev, "cluster root crashed\n");
+		return -ENODEV;
+	}
+
+	return 0;
+}
+
 static void qcom_pas_segment_dump(struct rproc *rproc,
 				  struct rproc_dump_segment *segment,
 				  void *dest, size_t offset, size_t size)
@@ -446,6 +516,12 @@ static int qcom_pas_start(struct rproc *rproc)
 	struct qcom_pas *pas = rproc->priv;
 	int ret;
 
+	if (pas->cluster && !pas->is_cluster_root) {
+		ret = qcom_pas_cluster_wait_for_root(pas);
+		if (ret)
+			return ret;
+	}
+
 	ret = qcom_q6v5_prepare(&pas->q6v5);
 	if (ret)
 		return ret;
@@ -516,6 +592,9 @@ static int qcom_pas_start(struct rproc *rproc)
 	if (pas->dtb_pas_id)
 		qcom_pas_metadata_release(pas->dtb_pas_ctx);
 
+	if (pas->cluster && pas->is_cluster_root)
+		complete_all(&pas->cluster->root_booted);
+
 	/* firmware is used to pass reference from qcom_pas_start(), drop it now */
 	pas->firmware = NULL;
 
@@ -572,6 +651,11 @@ static int qcom_pas_stop(struct rproc *rproc)
 	int dtb_ret;
 	int ret;
 
+	if (pas->cluster && pas->is_cluster_root) {
+		scoped_guard(mutex, &pas->cluster->lock)
+			reinit_completion(&pas->cluster->root_booted);
+	}
+
 	ret = qcom_q6v5_request_stop(&pas->q6v5, pas->sysmon);
 	if (ret == -ETIMEDOUT)
 		dev_err(pas->dev, "timed out on wait\n");
@@ -707,6 +791,9 @@ static int qcom_pas_attach(struct rproc *rproc)
 		qcom_q6v5_report_fatal(&pas->q6v5);
 	}
 
+	if (pas->cluster && pas->is_cluster_root)
+		complete_all(&pas->cluster->root_booted);
+
 	return 0;
 
 disable_running:
-- 
2.43.0

