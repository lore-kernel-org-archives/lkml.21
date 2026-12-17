Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501857;
	b=dx01rdraY14QWeMN1t9teWnOnmLP9NKeHohhhEVxV5ouoJ6SE5+XP41keZCX4CbsJHij
	 q9MuPLqm1lWSY+IvdCgqqKAGn8LFhErTfPq3I5/oMvlHgstzg2CZnIy1xaPYmK1IUFHrX
	 9e+vKASjjtHo5PAO0dUQywmuiPg8eTLmxrqm+7hsN792PMARo+n1/ikrnLN3owh5RuuG+
	 F0tufR+vvlGF6S5KwtoPJD1+xGbOV4pw3AO53nsKwfgL3h7tUZzqdxvmR/rMP1aMbaXi5
	 bOeMpdQJulPOycoQHLhQz4ak7x13k5T4o394nCl2ice8PBAkx/1by17j+QdYzANtwSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501857;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0HQ2GtmNYE0NwhFOiFQVMXFblXqFWP8a6dB7JDxRDaU=;
	b=G7LTPCRl+Sov206ub0pVWyXJQFMhdPKEpzwLwB7TWxBINadZmXMsAVHfpXQQP74pcaJI
	 tKTHbPhQZV9gDIsvkQiROsWOp3ok+17Ad+j5FW0vdWPO5AwSqtWfH1Bp5sh0C4sQXrZdj
	 9hVvmRWAaApqHMmj/7u6G+IGAbuJkivl4Pm07fwyYGmjDIcMocVy/vZOtIAxrLsCEudMn
	 AK8fvIN3ZUY/CUVIpif+FPYUAILoM2ivK2vZ0lJQdEFefyH0LV5sMYk3/IKtmx8e10fCB
	 +36zOBQeLvczX07yzobo6Th+wEXNcuRagZXg3AxJloflJnwUQ2Fnpm0WnE5iDpWxlBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CvWHWQ+0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WvvfRIOr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD10606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BD10606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CvWHWQ+0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WvvfRIOr
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iSDY3859878
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0HQ2GtmNYE0NwhFOiFQVMXFblXqFWP8a6dB7JDxRDaU=; b=CvWHWQ+086Ad/pIl
	jo49+jf+V6C8qPqBsNoJsOVnuCjrsmMmMLsNVbIs7Oq6oAEtTjgz6aaan4vgHDxX
	uRcKUcY4d6WjEvCVlxB+NBhAGclN1kI6XMfAX9+ZsnW4JOnuksWmY+oA3+nF0ycX
	QT8Cw83YIHpbIwrKj3Cs0sORNGf8ysCHe5Yelh6A+R/A9koQhcHYnSbPusaAHZJe
	wxS36+cJ/3N0OAKf+19gn6D1us0RUsgkFYlUnbk77gcqI4KElxWQ1uN9+p+YYv0R
	trq+ULqb19JxLJuyzELues48nCA8yKuSRuKZ9LxY6pcXiMtZ93D2I2DAB5syylnX
	tupZ5g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce837t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:14 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1a5506329so7194805ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501854; x=1798106654; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HQ2GtmNYE0NwhFOiFQVMXFblXqFWP8a6dB7JDxRDaU=;
        b=WvvfRIOrQtD5WmOpKTbArDY9SbjOesSDKbRK+d373rNXvBUwYmMR1Vd1d3MUjneQQd
         LrZL16E9kaX/xryha+VLpfgA8wEb5E5bs8+PmMObTdTR3Vy7b29cLmzn86QJuJyMbO6v
         jg0AnoEfnFK6ngUGA7sX1OuOgyKEQgh6PWVAgww9fZT8NXjMDGCJ5wAkzJ99d+9SVBzz
         Cz4ntTsmNKC6jyzzl9MVgODSIPCmnsPQXB3qN+s3ILk3ewvZIqchMJL7hF85iXKuDiwf
         o/dZ2oujpVDaY3dJk76WFaaJc4ucl5AganVNMqtUDcSOlWFu4DvQtQiERMFeZ0qdGm/A
         Fnnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501854; x=1798106654;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HQ2GtmNYE0NwhFOiFQVMXFblXqFWP8a6dB7JDxRDaU=;
        b=xjLP2h44A3jVM5DPAOrnnpa7FyBPKDSvTLgTO/pdqtNRELMFa4mJoK22kr6ZlI5FcB
         52Tph+tLn7byjQmPtAxniJnr0wHDpsz4IiOCztwEnQfsNDmF+2O5jCyxtn7eirA/C0we
         zofHSlqDCoNbJu7uOJhSY+6rVZKHFySCg+1rqls+dqQKhz6JifSYRYvuFBd3bOp4+srz
         9Ln901RN/phm1GAY2Cg919qfZoYfCR4CfATzBDWZk6dv1OXtmwwWX9slN3m+vUEhsMey
         oeEV+egNrWbPQTCDQQ/4xtiP4YXc8ExMQ1JZdrZQzrPrgRtF5TG7HJBnwjdxL/9vOAV4
         Td8w==
X-Forwarded-Encrypted: i=1; AL+hErEQeNj2tChNKGkMbhQ1oH+HnwlXW94apJe+39kKxNl5ykEQ0b+DGwcKZBgwNUljQfc/DND/La5wfbcH9vs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpci7WxA0EPGmwNZkJnQz9ONKJdwYqey03Q0teF2KdZI0tI7mA
	8qP4JwQOHajlWXwF1XsvXWaAxCUFsFxsXSgwFOttt+IBYu5nKWUAeI0Rj/E+yD4iEagkQZOWHM3
	cCuFyAepvEN2A/93rsV9KMxXunfzySWEBvrasZ/T+RruF+p/orDWh3oLqnF3xxAF/Uro=
X-Gm-Gg: AZFdTZdyT/Pf5tpysh7K6qS4gSSdQPjjg2vLsgMPghIFb027wYSDEpGPqwxzIKTJEUA
	SfChuaw322C8ayNg41jSCjwgUjgOcL2QpLbDcRcYgelXmU9EZNiJTRUKQ+nMFbSKOrfEZrQTHEM
	wGPnuguCR0+63mfkWBm+cL5nYTihjHG7sFye1opQxk8f0NE5b1K5NNpvphnNa9G5TxNIupOEfAH
	m3wGuv2HiDSnPqhZ8/GRJ0UslPZvW8ViHOD4Tl0jONHyaeFku7BLpotFruNUS+k9mDaGn1chp00
	gk2Sz3aH+/0n0kQSU82dldxsXRWIX35zPZymOdeUtTLE33guZwdAG1K6Euk6QnrJwU0Skc4QRK5
	CoEMtRdmZIVUftOYmmP+hCSRTmj+Sej73/JD2thiAP8P0GDzUils76aZGFlS5w27p/UDjL2UFYG
	y2V/m9w1iJY0dGyh73FXkDnxrXvXyABl1WUXAMVmq/7Zu0ZoYJyw==
X-Received: by 2002:a17:902:fc8f:b0:2f0:446a:dd3 with SMTP id d9443c01a7336-2f548eb836amr10938705ad.37.1797501853729;
        Thu, 17 Dec 2026 02:04:13 -0800 (PST)
X-Received: by 2002:a17:902:fc8f:b0:2f0:446a:dd3 with SMTP id d9443c01a7336-2f548eb836amr10938445ad.37.1797501853159;
        Thu, 17 Dec 2026 02:04:13 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:12 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:25 +0800
Subject: [PATCH v27 2/8] coresight: tmc: add create/clean functions for
 etr_buf_list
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
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-2-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501831; l=11459;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=s4crGCpXF4sf2+elgOQIGdue0hTRhVgIAAghFwd12yU=;
 b=6mzWKQaGveDRROsofb8px8RtUjtIxOnxoff4whSHB96ShRS51k5ickulznS6EI54579Ghc5cs
 z2t4BvtwWUSBmQda6PpXNroigxcQ/R2WLOf4uANuWdyrqg5A+ANzffZ
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23b39f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=OORY7ou7Mq13ynqxED8A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: nbI4FWS243YTnXS6Xjyk_rIu9pNaW3r6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX2S06RY2jhXt4
 3miSFjbDzUorl5s257DVK4ROMCDlHcAydsa+8Pd+90zNl0X7+n4q2Qa9DRx5yTCp5zalhksyWgN
 cZ31EfT5ImiwkH5Rdq3TTh3ED6bW6nI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX2NpkCJWvqLey
 S5m6SkYfbZpX2/6Zvu3jf67YzPZuJrhtVUO6Md5E3a4HaXPjTVEXOcDMHLrAj7gpoaq3KP4kO2I
 j98bKXpnB6KTaDnvU6PDhsbHh6SYmCFqP+1vcmxCCNqUkXjsGwyg6a5dYmC35nQ8nPvrMpI5orl
 vrixnx1btsFw5fQXS2vMu+7uD6akmKAEiZLRXkt7i0SK1d2MWTXqOtSpPKJKYBHSAOtVxGRxhDl
 dYKBWOsJeTbKAv46ZpYpJncYuAw67qwLO5jQwGqVm18qAV9u+pK9wMREOabvPjipsgLIBpM1Rgq
 mjYxrDGcclmgQO4a7Ij8BbTkslpeK5J88pwWqWq53oLFbBN5JM/qMEFyOX3hzsAU1ChTzZqE3rV
 XGSddH9nCf2tRG1JzVzf/dTFrGCQz5Wsc3CoOYnVQITQG15DGIZfP/n//C0bCKseDGwOhdxrciT
 D0s5ff+04WM95chrncg==
X-Proofpoint-GUID: nbI4FWS243YTnXS6Xjyk_rIu9pNaW3r6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170039

Introduce functions for creating and inserting or removing the
etr_buf_node to/from the etr_buf_list.

The byte-cntr functionality requires two etr_buf to receive trace data.
The active etr_buf collects the trace data from source device, while the
byte-cntr reading function accesses the deactivated etr_buf after it
has been filled and synced, transferring data to the userspace.

Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c |   1 +
 drivers/hwtracing/coresight/coresight-tmc-etr.c  | 206 ++++++++++++++++++++++-
 drivers/hwtracing/coresight/coresight-tmc.h      |  20 +++
 3 files changed, 225 insertions(+), 2 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 0ef4b817b297..dcb2103bdecb 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -835,6 +835,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		idr_init(&drvdata->idr);
 		mutex_init(&drvdata->idr_mutex);
 		dev_list = "tmc_etr";
+		INIT_LIST_HEAD(&drvdata->etr_buf_list);
 		break;
 	case TMC_CONFIG_TYPE_ETF:
 		desc.groups = coresight_etf_groups;
diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 361a433e6f0c..c32cec14477d 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1268,7 +1268,9 @@ static struct etr_buf *tmc_etr_get_sysfs_buffer(struct coresight_device *csdev)
 		raw_spin_lock_irqsave(&drvdata->spinlock, flags);
 	}
 
-	if (drvdata->reading || coresight_get_mode(csdev) == CS_MODE_PERF) {
+	/* The sysfs_buf is owned by the etr_buf_list, don't replace it */
+	if (drvdata->reading || coresight_get_mode(csdev) == CS_MODE_PERF ||
+	    !list_empty(&drvdata->etr_buf_list)) {
 		ret = -EBUSY;
 		goto out;
 	}
@@ -1918,6 +1920,205 @@ const struct coresight_ops tmc_etr_cs_ops = {
 	.panic_ops	= &tmc_etr_sync_ops,
 };
 
+/* Free the buffers owned by the nodes of a list, and the array of the nodes */
+static void tmc_etr_free_buf_nodes(struct list_head *head,
+				   struct etr_buf_node *nodes)
+{
+	struct etr_buf_node *nd, *next;
+
+	list_for_each_entry_safe(nd, next, head, link) {
+		list_del(&nd->link);
+		/* The buffer is NULL if the node doesn't own one, which is ignored */
+		tmc_etr_free_sysfs_buf(nd->sysfs_buf);
+	}
+	kfree(nodes);
+}
+
+/**
+ * tmc_clean_etr_buf_list - clean the etr_buf_list.
+ * @drvdata:	driver data of the TMC device.
+ *
+ * Remove all nodes from @drvdata->etr_buf_list and free their buffers.
+ * If a node holds the live sysfs_buf and the sink is enabled in sysfs mode, the
+ * node is removed but the buffer is not freed; ownership stays with
+ * drvdata->sysfs_buf.
+ *
+ * Locking: must not be called with @drvdata->spinlock held. The spinlock is
+ * taken internally to serialise the @drvdata->sysfs_buf accesses and the
+ * removal of the nodes against the ETR sink enable/disable paths and the
+ * generic sysfs read. There must be only one owner of the list at a time.
+ * Must be called from process context: buffers are freed with the lock
+ * released.
+ */
+void tmc_clean_etr_buf_list(struct tmc_drvdata *drvdata)
+{
+	struct etr_buf_node *nd, *next, *nodes;
+	LIST_HEAD(free_list);
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	list_for_each_entry_safe(nd, next, &drvdata->etr_buf_list, link) {
+		if (nd->sysfs_buf == drvdata->sysfs_buf) {
+			if (coresight_get_mode(drvdata->csdev) == CS_MODE_SYSFS)
+				/*
+				 * The sink is still enabled in sysfs mode. Keep
+				 * the live buffer owned by drvdata->sysfs_buf
+				 * and only drop the list's reference to it.
+				 */
+				nd->sysfs_buf = NULL;
+			else
+				/* Free the buffer below through nd->sysfs_buf */
+				drvdata->sysfs_buf = NULL;
+		}
+		list_move_tail(&nd->link, &free_list);
+	}
+	nodes = drvdata->etr_buf_nodes;
+	drvdata->etr_buf_nodes = NULL;
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+
+	/* Free the buffers and the nodes out of the lock */
+	tmc_etr_free_buf_nodes(&free_list, nodes);
+}
+EXPORT_SYMBOL_GPL(tmc_clean_etr_buf_list);
+
+/*
+ * Check whether the live sysfs_buf can be wrapped into the etr_buf_list.
+ * Must be called with @drvdata->spinlock held.
+ */
+static int tmc_etr_check_live_buf(struct tmc_drvdata *drvdata)
+{
+	/*
+	 * The sysfs_buf is in use by a sysfs read session, or the list is owned
+	 * by another session.
+	 */
+	if (drvdata->reading || !list_empty(&drvdata->etr_buf_list))
+		return -EBUSY;
+
+	/*
+	 * The sink enable path reuses or frees the sysfs_buf of a sink which
+	 * isn't enabled, so only wrap it while the sink is enabled in sysfs mode.
+	 * The mode of the buffer may have been changed since the sink was enabled.
+	 */
+	if (coresight_get_mode(drvdata->csdev) != CS_MODE_SYSFS ||
+	    !drvdata->sysfs_buf || drvdata->sysfs_buf->mode == ETR_MODE_RESRV ||
+	    drvdata->sysfs_buf->mode == ETR_MODE_CATU)
+		return -EINVAL;
+
+	return 0;
+}
+
+/**
+ * tmc_create_etr_buf_list - create a list to manage the etr_buf_node.
+ * @drvdata:	driver data of the TMC device.
+ * @num_nodes:	number of nodes want to create with the list.
+ *
+ * The nodes are allocated at once and the buffers are allocated first, and
+ * added to the list in one critical section once the state of the sink is
+ * checked again, so @drvdata is not touched on failure. The live sysfs_buf of
+ * the sink is wrapped into the first node to preserve the captured trace data,
+ * and the buffers are allocated with the size of it.
+ *
+ * Locking: must not be called with @drvdata->spinlock held. The spinlock is
+ * taken internally to serialise the @drvdata->sysfs_buf accesses and every
+ * update of @drvdata->etr_buf_list against the ETR sink enable/disable paths
+ * and the generic sysfs read. There must be only one owner of the list at a
+ * time. Must be called from process context: buffers and nodes are allocated
+ * with the lock released.
+ *
+ * Return: 0 upon success, else the error number: -EBUSY if a generic sysfs
+ * read is in progress or the list exists, -EINVAL if the sink is not enabled
+ * in sysfs mode, its buffer was replaced or a buffer is of the reserved or the
+ * CATU buffer mode, or the error of the allocation.
+ */
+int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes)
+{
+	struct etr_buf_node *nodes;
+	struct etr_buf *sysfs_buf;
+	enum etr_mode etr_mode;
+	LIST_HEAD(new_list);
+	unsigned long flags;
+	size_t size;
+	int i, ret;
+
+	/* We don't need a list if there is only one node */
+	if (num_nodes < 2)
+		return -EINVAL;
+
+	/*
+	 * All the etr_buf of the reserved mode are mapped to the same reserved
+	 * region, and the CATU only translates the etr_buf of the CATU mode it
+	 * is enabled with when the path is enabled, so neither can be used as
+	 * separate buffers of the list.
+	 */
+	etr_mode = READ_ONCE(drvdata->etr_mode);
+	if (etr_mode == ETR_MODE_RESRV || etr_mode == ETR_MODE_CATU)
+		return -EINVAL;
+
+	/* Keep the buffers of the list in the size of the live one */
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	ret = tmc_etr_check_live_buf(drvdata);
+	if (!ret)
+		size = drvdata->sysfs_buf->size;
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+	if (ret)
+		return ret;
+
+	/* We know the number of the nodes, allocate them at once */
+	nodes = kzalloc_objs(*nodes, num_nodes, GFP_KERNEL);
+	if (!nodes)
+		return -ENOMEM;
+
+	for (i = 0; i < num_nodes; i++) {
+		nodes[i].free = true;
+		list_add_tail(&nodes[i].link, &new_list);
+	}
+
+	/* The first node is for the live sysfs_buf */
+	for (i = 1; i < num_nodes; i++) {
+		/* Allocate the buffer with the lock released */
+		sysfs_buf = tmc_alloc_etr_buf(drvdata, size, 0, cpu_to_node(0), NULL);
+		if (IS_ERR(sysfs_buf)) {
+			ret = PTR_ERR(sysfs_buf);
+			goto err_free;
+		}
+
+		nodes[i].sysfs_buf = sysfs_buf;
+		/*
+		 * The buffer mode may have been changed, or the CATU mode may
+		 * have been used as a fallback.
+		 */
+		if (sysfs_buf->mode == ETR_MODE_RESRV ||
+		    sysfs_buf->mode == ETR_MODE_CATU) {
+			ret = -EINVAL;
+			goto err_free;
+		}
+	}
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	/* The sink may have been disabled or its buffer replaced meanwhile */
+	ret = tmc_etr_check_live_buf(drvdata);
+	if (!ret && drvdata->sysfs_buf->size != size)
+		ret = -EINVAL;
+	if (ret)
+		goto err_unlock;
+
+	nodes[0].sysfs_buf = drvdata->sysfs_buf;
+	nodes[0].free = false;
+	list_splice_tail_init(&new_list, &drvdata->etr_buf_list);
+	drvdata->etr_buf_nodes = nodes;
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+
+	return 0;
+
+err_unlock:
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+err_free:
+	tmc_etr_free_buf_nodes(&new_list, nodes);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(tmc_create_etr_buf_list);
+
 int tmc_read_prepare_etr(struct tmc_drvdata *drvdata)
 {
 	int ret = 0;
@@ -1928,7 +2129,8 @@ int tmc_read_prepare_etr(struct tmc_drvdata *drvdata)
 		return -EINVAL;
 
 	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
-	if (drvdata->reading) {
+	/* The sysfs_buf is owned by the etr_buf_list */
+	if (drvdata->reading || !list_empty(&drvdata->etr_buf_list)) {
 		ret = -EBUSY;
 		goto out;
 	}
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index 319a354ede9f..ff2dbd85415e 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -208,6 +208,20 @@ struct tmc_resrv_buf {
 	s64		len;
 };
 
+/**
+ * struct etr_buf_node - node of the etr_buf_list
+ * @sysfs_buf:	Allocated sysfs_buf.
+ * @free:	Indicates whether the buffer is free to choose.
+ * @pos:	Offset to the start of the buffer.
+ * @link:	list_head of the node.
+ */
+struct etr_buf_node {
+	struct etr_buf		*sysfs_buf;
+	bool			free;
+	loff_t			pos;
+	struct list_head	link;
+};
+
 /**
  * struct tmc_drvdata - specifics associated to an TMC component
  * @atclk:	optional clock for the core parts of the TMC.
@@ -245,6 +259,8 @@ struct tmc_resrv_buf {
  *		(after crash) by default.
  * @crash_mdata: Reserved memory for storing tmc crash metadata.
  *		 Used by ETR/ETF.
+ * @etr_buf_list: List that is used to manage allocated etr_buf.
+ * @etr_buf_nodes: Array of the nodes of @etr_buf_list, allocated at once.
  */
 struct tmc_drvdata {
 	struct clk		*atclk;
@@ -275,6 +291,8 @@ struct tmc_drvdata {
 	struct etr_buf		*perf_buf;
 	struct tmc_resrv_buf	resrv_buf;
 	struct tmc_resrv_buf	crash_mdata;
+	struct list_head        etr_buf_list;
+	struct etr_buf_node	*etr_buf_nodes;
 };
 
 struct etr_buf_operations {
@@ -447,5 +465,7 @@ struct etr_buf *tmc_etr_get_buffer(struct coresight_device *csdev,
 				   enum cs_mode mode,
 				   struct coresight_path *path);
 extern const struct attribute_group coresight_etr_group;
+void tmc_clean_etr_buf_list(struct tmc_drvdata *drvdata);
+int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes);
 
 #endif

-- 
2.34.1

