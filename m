Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108546;
	b=uK8RQ1aNiajgtIBxWG6ggSm4/p0kFEaQRpPlZu32JYjsyWWE2wyIP7CF1IMCt9N5MMpA
	 BPaSrD3WgI6RhW9d0oFMvj30X1jSZHMyyC6e9lvKWcBXqDqTDSLdTUWJBCjGqEVbpDtGi
	 hFwyv2GklsMhNKVi8stw+ODuqOlwXnqiFf9d4WgoOJYV38HANeqed8lOuRaORTUUPn6/x
	 YsmJr3qYT/ItzE+Q87CF5AcnzB8OWASnmfuIE697Abwqc31qAg4+/h6xRAiPcA/ILAGuu
	 WlLJBTNhicYBC3LCQo/rW0XeFRFQlt9sKS/HCWy2zl4xKJJuMJGbaAY4LUqkdKq3VUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108546;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GcttgUMGgZdYyat6//GNY0Vk4SF2wOhTdbTPngsZVro=;
	b=QzeWq+ypXbXOsHvGTx9D2Fs0zib+6pje3ScQCqmOEZF9031tMqnB4fdnDtWMKAqZr2G/
	 jQzG9C3vMJbO2kjH+nHOP4k/+JqiJ79RmXGtVDAmW7VMKu3yKpV7eaExx0Ks/k1SeGDmS
	 zKZXOVgIDBw6Tss0J64i6gsF+YZpAtcPuAncKeXuXckWfDzWj9BSj8NMuBl2JmKPal7S0
	 Jyc0VCDx8F1Lk9zXWcNzpMKdVRELDgtw71zaLv5h6PMCumrPv2bbCcL3CK+H4+1cpaCiB
	 C8NpQaYC4mU1zn6wau/gTtmE7wu+dKV1TbflbhIIj641ZSTZyc+gXJRTEZSGXTv0dKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdOOB1Hb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CjdzOqi8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F43606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdOOB1Hb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CjdzOqi8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B14tvkP742461
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 07:02:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=GcttgUMGgZd
	Yyat6//GNY0Vk4SF2wOhTdbTPngsZVro=; b=mdOOB1HbYGUtgv9ztSoLmuPF9JC
	OPfchu5i3eRU6hVFINja52If5DBtKA77PBTZkme4/OpmnhIZuKJNNshrceu5Pq5b
	3I7ohb3KEiYmtT2wtOa8mnUAXxXdzFWwnUsuhM4edTzOU1ZLUWMT67LyOVpXbyWr
	4lGytLxYCyyqrBXDot6VIfkfTnFaZaF5knvXztrK4FjEtGSXRiHGnfEtZeDIHyXL
	uQg2JEoZ/UUBS4iz56IpUk9Hnz7mg3Mi4Kki7cvgafgmBIcCmF7u507J64nul7nF
	ILWcyVTSooXGsTEMwC60LxmlAGUimIDxrRQepMnokqIgd3ToxLsigczvktQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4rf34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:02:24 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2ee2d612733so86146215ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108544; x=1796713344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GcttgUMGgZdYyat6//GNY0Vk4SF2wOhTdbTPngsZVro=;
        b=CjdzOqi8JPzJG7hFT70VphRO7tYCPdGFKSKNh1Key11I3pkoEaep5jHBgmPVZg6iXH
         3qdux48UwPUiMRqDsZcMbwUvLJERYdJ4UCrcouskKFl3WcQ62WxjB0eRw/kU30Uyu7GS
         eCnryn64JSleUGVExLTlPaBoNV5/pBuHe3vbRbEkSBVMV9cyEAWWCGRXFeBHf0Wl0QV/
         OqblQUfEsAA1jLXMzxbFeVZmv9nQ6QMx5mvAdcHcsOQyxpAF6LMNYuMpmRYo4YHqnMFO
         ko+IY5YaUm8RV5+i8byQ4w/OoyL9a9eR9M1EZHiWRUHXwB4ZeL6kHB0qx7OJKsUH3k2G
         RnLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108544; x=1796713344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GcttgUMGgZdYyat6//GNY0Vk4SF2wOhTdbTPngsZVro=;
        b=gPN6gYAreD7hOZkwOpp8w3RJCkk0ngavbhJRAhNnrMb3YPhOITLh1lzfxtHgUa79YB
         vCpHHu+IZNtgmNV7vf6EYJWLMVpWWLXkhXr77Hn9FpcFDz3yEMxLSDw0CszlBDXQs0l+
         geDn7Zmy5UXNg7hTFik6CunXdPTPT0vpURD/jW6QwyRP4uNhrKxYfWEoU7YGATaRSjlS
         +VPlReoFsNpwYF9h5Rqv3tFoVuDuW30Y/UMTTTqZW/0dWNkbUsQ5k2QojgovLROMBP3S
         +VuOgEGt+nZZHbZD6PHiFKAemB+HpX4fMUY7rA3LlBvkAM48mEqNhiVIezAVj9+iZhw+
         U1TA==
X-Forwarded-Encrypted: i=1; AL+hErFgRS6IJ109Jku1aop6noV8KJQcREsX0Zx2BBHTizjs+ri2BjWG2Vlq7x30JKdiUDvGPs+0opDQ+V7SyxQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vRXDR5aRQicu2Rw1+rJfsJ/EFf0iFkY+r07MpD/puzgceR94c
	fSoBbOhWDc36NNn5FHwFtQv5lmVtIEGexHlvaxCHNxyfaBtRzPew2V12uZKxH+41VUdHZuLvFat
	OR8yOHO9S2VHQsCgekjGVtL3qBP9YxRWZ0VtT7R2WS3r0Sc80XCA9dDSqJE5NGhPvkcU=
X-Gm-Gg: AZFdTZeTf0Dp2k5ALZnGsuHNDinSnn3V1kO8GkvxY3AV5LSLSlM3Ado478zyA+JGP+z
	nHSbySym8kzecJOBIHpHPnQLw2f47oNGFYm8xQiJ1nM8txethdyR3mFKsHEZd/Zb5GS01jAq8lz
	IswL0Pe+hwbMBEPiSEwpwGNODEvSAxmIM3pSPjLlSAMaI9sJj0HqPjb7EynFQsuOOWWiv2Y+6Kf
	IWdmKUgzPxMA4aGh0Jm1Xjt7Kf+erK+iJeQKT6VMEgz9qFNeH4Ss0sDIr6MctYweFxmk3o/JW7n
	fia4rk4L5mltRziN76aXBoy//VYsvnXK3slo5eYgu646pLiGxvt/5aDzhQPVcH2G2Twpz0zlKMt
	U0ZFS0sXENseKFUscI64Qkw5qwwhbO7eUeHjMGq0j9eWZkL7cd+SdLQSkXO7e7jdh7hOS9N99i+
	lw8XzmVGw8CNDPUfRvykjIKXmqHpr0qihx
X-Received: by 2002:a17:903:46c8:b0:2e9:199c:f800 with SMTP id d9443c01a7336-2f032039d8cmr274042585ad.37.1796108543653;
        Mon, 30 Nov 2026 23:02:23 -0800 (PST)
X-Received: by 2002:a17:903:46c8:b0:2e9:199c:f800 with SMTP id d9443c01a7336-2f032039d8cmr274042175ad.37.1796108542997;
        Mon, 30 Nov 2026 23:02:22 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:22 -0800 (PST)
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
Subject: [PATCH v2 5/8] remoteproc: qcom: pas: Track HPASS ADSP cluster membership
Date: Tue,  1 Dec 2026 15:01:34 +0800
Message-ID: <20261201070137.360878-6-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX3XVGNXAXz5RQ
 S7OdiMaduh7WSyVzL/+JDwHvqDTxTRwSPSCBU7nhIgqYV11oUjoIBA4Dm1c8EMrxEStu9aKVcj8
 7BYuCyRuMhul2q7dALF3wrcRi/KnzCIHOqfoOZS1+Am30tmCfZSIax8vc6qekB999ReI0zbBQ9n
 UUVwrcd+wxvLhRRrIChsO7o2LxRfzyoUQNyRvGHxvQpDGUrZuHesBrJLZRwjEpOmY8MQyHx7SU2
 2PHkGIJzpm/ylff+e8mcF2xzZ7auqoNtkBEkM6UqauEjCaiJsQxMx5gcaY8zwAk1/ues+MmyhEd
 uPy3+/vhaqIPPU4zMWWen8oepkdXwK/7JJfgOJB/4uDK33hag25bLovCltb0RE6J/Cl6h8T9gJR
 6Ae27TuFk3T909WbdaXXAdmi7IFBZrLdfyv4uDMadQl3s+neP2MpcW3S6uv9vAqLqdPe2jeGzUK
 o/05gOwbeswxyxsF4sA==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0e7100 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=fVWTyG6T-0acyb8Ch6oA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfXz06LLqxmyl+J
 mYdMqhROAn29hkZnHDxR/s62jer0hiH8R1zURPLz45cseTDPQpPmHpMxyoSpp3VaKqYiwrvDW/1
 0HmZcafE2dEQThr9kXMG9dg8f5Q0e2I=
X-Proofpoint-GUID: Yr2hdwod4q8b9JfhMQUBsZkFKZJ4a7zo
X-Proofpoint-ORIG-GUID: Yr2hdwod4q8b9JfhMQUBsZkFKZJ4a7zo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010027

On Nord, ADSP0/1/2 share HPASS-domain resources (PLLs, AG_NOC, RSCp,
CESTA, THROTTLE, QTMR) owned by ADSP0, and their firmware cannot
tolerate one member being started or stopped independently of the
others. Modeling that requires each PAS instance to know which other
instances it is grouped with.

None of the shared resources are visible to the OS: they are programmed
by TZ on the owning DSP's behalf as part of authenticating and booting
its image, and the AP has no clock, reset or interconnect handle on any
of them. So the grouping cannot be expressed by having each member
reference the shared providers and letting the clk, reset and ICC
frameworks refcount them, as it would be for resources Linux drives
itself. It also is not a board property, being fixed by the SoC's HPASS
design, so it comes from the compatible.

Add a small registry of clusters, keyed by a static per-cluster
descriptor referenced from the qcom_pas_data of every member, and join it
at probe. Which instance owns the shared resources is likewise inherent
to the instance, and comes from the same descriptor.

Publish the cluster in rproc->cluster, which is all sysmon and
glink_ssr need to stop notifying siblings of each other's SSR events.
The cluster is left only after rproc_del() has stopped this member, so
that the suppression is still in effect for that stop, and is unwound on
every probe error path, since a member freed while still linked into the
cluster would be walked by its siblings.

Instances whose descriptor names no cluster are completely unaffected:
qcom_pas.cluster stays NULL for them.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 146 +++++++++++++++++++++++++++++
 1 file changed, 146 insertions(+)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index e8cf02e81a94..0665a9498d07 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -9,12 +9,14 @@
  */
 
 #include <linux/clk.h>
+#include <linux/cleanup.h>
 #include <linux/delay.h>
 #include <linux/firmware.h>
 #include <linux/interrupt.h>
 #include <linux/iommu.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/of_platform.h>
@@ -52,6 +54,18 @@ struct tmd_name {
 	int id;
 };
 
+/**
+ * struct qcom_pas_cluster_desc - static description of a cluster of PAS instances
+ * @name:	human-readable cluster name, used in log messages
+ *
+ * One instance of this exists per cluster in a given SoC, and is referenced by
+ * the qcom_pas_data of every member. The pointer itself identifies the cluster,
+ * so members are exactly those instances whose descriptor points here.
+ */
+struct qcom_pas_cluster_desc {
+	const char *name;
+};
+
 struct qcom_pas_data {
 	int crash_reason_smem;
 	const char *firmware_name;
@@ -84,8 +98,13 @@ struct qcom_pas_data {
 	int region_assign_vmid;
 	bool early_boot;
 	bool needs_tzmem;
+
+	const struct qcom_pas_cluster_desc *cluster;
+	bool cluster_root;
 };
 
+struct qcom_pas_cluster;
+
 struct qcom_pas {
 	struct device *dev;
 	struct rproc *rproc;
@@ -146,8 +165,125 @@ struct qcom_pas {
 	struct qcom_pas_context *dtb_pas_ctx;
 
 	struct qmi_tmd_client *tmd_inst;
+
+	struct qcom_pas_cluster *cluster;
+	struct list_head cluster_node;
+	bool is_cluster_root;
 };
 
+/**
+ * struct qcom_pas_cluster - state shared by clustered PAS instances
+ * @desc:	static description of this cluster, the key into the global list
+ * @list:	linkage in qcom_pas_cluster_list
+ * @lock:	protects @members and @root
+ * @members:	list of struct qcom_pas, linked via cluster_node
+ * @root:	the member owning the resources shared across the cluster
+ * @refcount:	number of members currently attached to this cluster
+ *
+ * PAS instances whose descriptors reference the same qcom_pas_cluster_desc
+ * share one of these.
+ */
+struct qcom_pas_cluster {
+	const struct qcom_pas_cluster_desc *desc;
+	struct list_head list;
+
+	struct mutex lock;
+	struct list_head members;
+	struct qcom_pas *root;
+
+	int refcount;
+};
+
+static LIST_HEAD(qcom_pas_cluster_list);
+static DEFINE_MUTEX(qcom_pas_cluster_list_lock);
+
+static struct qcom_pas_cluster *
+qcom_pas_cluster_get(const struct qcom_pas_cluster_desc *desc)
+{
+	struct qcom_pas_cluster *cluster;
+
+	guard(mutex)(&qcom_pas_cluster_list_lock);
+
+	list_for_each_entry(cluster, &qcom_pas_cluster_list, list) {
+		if (cluster->desc == desc) {
+			cluster->refcount++;
+			return cluster;
+		}
+	}
+
+	cluster = kzalloc(sizeof(*cluster), GFP_KERNEL);
+	if (!cluster)
+		return NULL;
+
+	cluster->desc = desc;
+	mutex_init(&cluster->lock);
+	INIT_LIST_HEAD(&cluster->members);
+	cluster->refcount = 1;
+	list_add_tail(&cluster->list, &qcom_pas_cluster_list);
+
+	return cluster;
+}
+
+static void qcom_pas_cluster_put(struct qcom_pas_cluster *cluster)
+{
+	guard(mutex)(&qcom_pas_cluster_list_lock);
+
+	if (--cluster->refcount == 0) {
+		list_del(&cluster->list);
+		kfree(cluster);
+	}
+}
+
+/**
+ * qcom_pas_cluster_init() - join the cluster described by @desc, if any
+ * @pas:	PAS instance being probed
+ * @desc:	@pas's static description
+ *
+ * Cluster membership and root-ness are properties of the DSP instance itself,
+ * not of the board, so both come from the compatible via @desc. Instances
+ * whose descriptor names no cluster are not part of one; @pas->cluster is left
+ * NULL and this is a no-op (e.g. cdsp0-3).
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+static int qcom_pas_cluster_init(struct qcom_pas *pas,
+				 const struct qcom_pas_data *desc)
+{
+	if (!desc->cluster)
+		return 0;
+
+	pas->cluster = qcom_pas_cluster_get(desc->cluster);
+	if (!pas->cluster)
+		return -ENOMEM;
+
+	pas->is_cluster_root = desc->cluster_root;
+
+	scoped_guard(mutex, &pas->cluster->lock) {
+		list_add_tail(&pas->cluster_node, &pas->cluster->members);
+		if (pas->is_cluster_root)
+			pas->cluster->root = pas;
+	}
+
+	return 0;
+}
+
+static void qcom_pas_cluster_exit(struct qcom_pas *pas)
+{
+	struct qcom_pas_cluster *cluster = pas->cluster;
+
+	if (!cluster)
+		return;
+
+	scoped_guard(mutex, &cluster->lock) {
+		list_del(&pas->cluster_node);
+		if (cluster->root == pas)
+			cluster->root = NULL;
+	}
+
+	qcom_pas_cluster_put(cluster);
+	pas->cluster = NULL;
+}
+
 static void qcom_pas_segment_dump(struct rproc *rproc,
 				  struct rproc_dump_segment *segment,
 				  void *dest, size_t offset, size_t size)
@@ -959,6 +1095,12 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	pas = rproc->priv;
 	pas->dev = &pdev->dev;
 	pas->rproc = rproc;
+
+	ret = qcom_pas_cluster_init(pas, desc);
+	if (ret)
+		return ret;
+	rproc->cluster = pas->cluster;
+
 	pas->minidump_id = desc->minidump_id;
 	pas->pas_id = desc->pas_id;
 	pas->lite_pas_id = desc->lite_pas_id;
@@ -1066,6 +1208,7 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	qcom_pas_unassign_memory_region(pas);
 free_rproc:
 	device_init_wakeup(pas->dev, false);
+	qcom_pas_cluster_exit(pas);
 
 	return ret;
 }
@@ -1082,6 +1225,9 @@ static void qcom_pas_remove(struct platform_device *pdev)
 	if (pas->tmd_inst)
 		qmi_tmd_exit(pas->tmd_inst);
 
+	pas->rproc->cluster = NULL;
+	qcom_pas_cluster_exit(pas);
+
 	qcom_q6v5_deinit(&pas->q6v5);
 	qcom_pas_unassign_memory_region(pas);
 	qcom_remove_glink_subdev(pas->rproc, &pas->glink_subdev);
-- 
2.43.0

