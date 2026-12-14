Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245167;
	b=Kaa1DC0Tp2GWTpUQKRwibfPDKPVK8n7x/1xLaouaBQ1nY+lnJRlKSxgrx1UsrYtBNRBD
	 ZQ3kqECVpohbdpUYXSciNkMORzHKHDYcMZjjXKqC3LeA+tsX2UaloG+qHmFg8p9xdvMEe
	 T9gEmDk2jvWxhtGO+xPq2lm5tzFqnZb9YJU+/B6XYZRDM7jK/D/Kfp0tlS4VVi71xJV6J
	 v5A+Suj1v0noeB6v9BKqNGe7540qk6/kt4qccZbVt/TT7XH1JC7i3fHS3Whg/OXvuv1wm
	 HKTj5lqCjEhcTrBkRS+TRNYLt4eRejd4fEfjpikaa5a8NGS/JHyZraJ2j6U4LIVC0Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245167;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wc2h96TyIfkd1W4LBtTXgqFo613V0S0wYut3G+LQfUo=;
	b=f35zRZVzvDz8pB85p4SYT1TvxL7Kxh6VB9ST3E9/sdx+8kgfN9CPWwWw0TDKxE4BaMvK
	 DuyIHwGeX4KV5u+i7eec4JFermoSr0JtsVTdp2MxUjyZpwH2qhUfRShTs8W2VVa17QZv0
	 mDO5hhN/bSbJVMUHt4I6QtQMpDBkEm2Qrc/p3jquhkeh4IOtHGK1+K6GQDbXY3NK9oNND
	 UnFk7o+omQvWMkVJPPYrHxZuQtBt5UaZPOeFBz4vqC6M3bp6VBR6Zxrd2yguVUFivlEHC
	 hX1QkslXkd0kD45/UTKgyBoj7CYGTL9AIb8RrZG5CBtcwJsiJ06r36IemnSo61pQFTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e0g7uozt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R6TBwKLU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD98606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD98606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e0g7uozt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R6TBwKLU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAhCXH2706996
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:46:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wc2h96TyIfkd1W4LBtTXgqFo613V0S0wYut3G+LQfUo=; b=e0g7uoztLRL3N+zU
	i5ZJPWgmlQENdcwRsRJxHVDiWOy8DYIorEr57v2WCya+GusR2YbEpBau/XBysDvA
	kJkU0dPeA782E4wFFQ+r0U/sF2MiKlPIXEkUWEW73Ry03aqfIe+RNh4MMmO1fANX
	N1+cqJUuBvjX2CAcT63P/lirMmynynKvc12U+baQEj8/KpWuyGAn/CZ+WSktBc1p
	4DR6vWQ36N0CBQizbxim7mdDIGhyDRCOzRErfPXoOZwpekf1Tn26aT7mLaC7hrQN
	gSpd968bRHoRmL4nWbNH3Kn7ZhvBvZ0XtEeeODpA4bSHSCEpKFlZVs/ZhhN5gmkO
	b6GzQQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gs57p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:46:06 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1655b89d2so1781245a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245165; x=1797849965; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wc2h96TyIfkd1W4LBtTXgqFo613V0S0wYut3G+LQfUo=;
        b=R6TBwKLUEFv0qrbeOFM/AudxnmDw+zrRCPGTfVyPMlJ8Ic8+1glAKDwZQnIrRPnsfo
         hknGuX4NJc0xbRTissFQj4cor24qHlFPsMzVeVdLKMa588nSQCV3sKPARSV5PjgCblmP
         Mm4zmvdHC6ojsGYNcRULs16vbeGs1NfTxnmZMSdj3WKOpTxp8z9JIKYm1OawF9EjDDK4
         JJuIUGB+PpiYEGMlv/5nEvsx722iBArrS/W8+4e40EWAppjrOsVowqwgs7syHe5ryXNY
         hAc8iw3/aROxTquFg4bCkLPOn+ptbIjOcwiLlLtfm4DbR6vMwVp3+dqCVd4O17hNsQTh
         j+iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245165; x=1797849965;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wc2h96TyIfkd1W4LBtTXgqFo613V0S0wYut3G+LQfUo=;
        b=cxO+v9zHpV6qpDeZi73IQYCNmEt0Wc9bG/gm9OzTqJrRcynclJjPDgjCkqv2G4GygV
         n+pDYwrHJwYfqDkJ9mk6EH1R+yMcQ6nOhIA0CIu5FAxKuYbSX/BOCl49XasRVGwq6wJ0
         w4wDgdFKrjcJLKupBwGHilSi2WNnWxAFnT23Y+rhwrcf7e2lBO2FtForlmoLtzH1FpsV
         9qX/3JXcomayzYYSym8tpFN1ifFlPCtQRhRu3W+SmKEZeQnvnBhnjLWmJZOC1QmdK7XC
         4IQUZQ2SGE99qxsxSfi+/Grxjz4ZsKzadGd37RwWCmz9COZ7OlSqtPgPsIKoDoLk8c/r
         M5kg==
X-Forwarded-Encrypted: i=1; AL+hErFvFaN4MGyue6QcYopDnUIElTTtLurrcWUNxgxuL5XTZGvomW3RtIpod9lNiUUlENgWMe0W69aEzk50v6Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rQOMhGP53QwNHXvfkCUphFHjFt0FUDH++DHZkYCYbOkv/m73u
	/8XnGEFmeQfNFzYXVRbqyV/3QJQOtkCQaHJa9sMyhVM/ijvU/9cIiuyYTL3wYb5Z9+llmbYD0de
	aRkoJFt29hKbK0qNVs+1PkFQPuZq0Rfry5myjAAeqYC5JYIxY0lu0OV71XSNGI7BCfLA=
X-Gm-Gg: AZFdTZfa5BrC/luzaOMEXWJhBfNPzUXzTEKXCzSTF1CAw19gdVYUwEXO8n9za8hpVOF
	gMKLxFH301rmfhATnrcbGOvpMqtsNgOI3CHT8NJVCBRzXUy3L3wVinFK/yNBl86GSmuH8nGW16u
	TqEjiZvnO0Yu7MZ5ruJ2jNecb4j+lvnlYBXDFBZc4R+usvPwxjoPYufYO39uDRcot/SiR7KVo+t
	OW9dttVHrBIW/va4rsA3xDitFbDpoPtgXlenRSdVc6HYDzV1hqA5gzIJYWYawZfOaRK7vbVX4cJ
	dZcuFlE9C7CvFu5mW7AjujfZMObo6JT7Mq326JQ6KCgxu+oWq0z5X5/BtWmtfzeXCH9s6yejzE0
	rIM2zWtCgK6zbWWyCmynhc2FEvbK8dejNNng3mJ0a4L5EDX9UkDCoY43Eij6xt5+JhfWlnF+9Pk
	7YSpY61HpGfZJjipFRAE3JENHBOPgYcsa+ggv8OI2OaLG2S40OkQ==
X-Received: by 2002:a05:6a20:10f5:b0:424:e38e:b872 with SMTP id adf61e73a8af0-424e38ebc99mr2341051637.12.1797245165134;
        Mon, 14 Dec 2026 02:46:05 -0800 (PST)
X-Received: by 2002:a05:6a20:10f5:b0:424:e38e:b872 with SMTP id adf61e73a8af0-424e38ebc99mr2341021637.12.1797245164602;
        Mon, 14 Dec 2026 02:46:04 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.45.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:46:04 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:29 +0800
Subject: [PATCH v25 3/8] coresight: tmc: add a function to switch the ETR
 to a free etr_buf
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
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-3-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245140; l=4932;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=Yge28cDKPCPFpH8kU1rZDRIi/+dHGzJj9r+15dZ1FZc=;
 b=07djllTGCYSqEUc7C6JhyL4JtCoGYX81UH2hFwQgtVj4BGI3vOKunqMZYAGQmErP+dsntd/L2
 8VBaKFCFLpNCeSasHt0X0g6AfImVEIwJbjNJ0Gtwvov9pH5jYUB0QuJ
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX8r7qWYgmfTe3
 l2VcwGynQnNXKWptqR1X3fZquc55jFbXLFIh0cKcVkfcZ748Za4WmHeRMSPFyFZE0ImAMfl0JoO
 ZIQ937t+bVpHPGKQkqOnWMNnFM+wNbRwtEGq/PaIEDunpYjTNqWbKZPj8YwuTU0ZpVyXKgK5PAW
 nYDLsXX3ZA81SxNquCQ98rCmL20gmPuwAMjoST/GNlisqJcm7gfeNwHYcR1WNw4cOzU8zHI0ZkZ
 55S3Q1mYu4QuTaMIlrr41UdIcGyE55LeieFy/2Sooet4W4+vUjnrtFRr8p/WgLdAjt/kQ9pfvr7
 8oq4YGqfd6y/Cf5cOOz0FFukcr9nF9uZvHLLvYo2VBI/CLGCrz7cx6knXn7FX5mzikwq9tq/Jbt
 yFSKP4a9ILMY0+nORFHVOPaXd+yOird2Q4NYe2bZtOhyn095RELE+Pc25Uadvzmv+HqCey88Fg0
 yotM6abNSs4JKh2cGtA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfXzFQwvyN1nBPj
 GNfxZyPaqZGlwQVXqefrcQvBVmfgMLK6skmkydvu+NndfzO0eMWVpAjp1kLaaM7cfwb7m7fQYHu
 7dA0GBlOvEMjd27wNjHhmEwHK00UoCk=
X-Proofpoint-ORIG-GUID: HEUrjCLT7PE1Lr68kEc2DSjNnqv_eSIY
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fc8ee cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=XrOnqjNa2oMXnLqE:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=z-iXM9TJyjA7tvrExkUA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: HEUrjCLT7PE1Lr68kEc2DSjNnqv_eSIY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140042

Add tmc_etr_switch_buf_node() to switch the ETR to a free etr_buf of the
etr_buf_list without disabling the sink. It returns the node of the
switched out etr_buf, so its synced data can be read while the ETR keeps
tracing into the new one.

Stopping the ETR, swapping the etr_buf and restarting the ETR have to be
done in one critical section. Otherwise tmc_disable_etr_sink() can run
in between and leave drvdata->etr_buf out of sync with the hardware.
Provide the sequence as a TMC helper, so callers don't need to know
about the locking of the ETR state.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 71 +++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  4 ++
 2 files changed, 75 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 03eead4176d2..774f02898545 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1224,6 +1224,77 @@ static void __tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 
 }
 
+/**
+ * tmc_etr_switch_buf_node - switch the ETR to a free buffer of the etr_buf_list.
+ * @drvdata:	drvdata of the TMC device.
+ *
+ * Stop the ETR, hand over the current buffer for reading, switch to a free
+ * buffer and restart the ETR. All of this is done with @drvdata->spinlock held,
+ * so it can't race with the sink disable path.
+ *
+ * Return: the node of the switched out buffer, or NULL if the sink isn't in
+ * sysfs mode, there is no free buffer, a buffer is of the CATU mode, or the ETR
+ * fails to restart. The ETR is left untouched in the first three cases. If the
+ * ETR fails to restart, the switched out buffer is kept as the current one.
+ */
+struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata)
+{
+	struct etr_buf_node *nd, *curr_node = NULL, *picked_node = NULL;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	if (coresight_get_mode(drvdata->csdev) != CS_MODE_SYSFS)
+		goto out;
+
+	list_for_each_entry(nd, &drvdata->etr_buf_list, link) {
+		if (nd->sysfs_buf == drvdata->sysfs_buf)
+			curr_node = nd;
+		else if (!picked_node && nd->free && !nd->reading)
+			picked_node = nd;
+	}
+
+	/*
+	 * The CATU is only programmed with the etr_buf of the CATU mode when the
+	 * path is enabled, so the ETR can't be switched to another one.
+	 */
+	if (!curr_node || !picked_node ||
+	    curr_node->sysfs_buf->mode == ETR_MODE_CATU ||
+	    picked_node->sysfs_buf->mode == ETR_MODE_CATU) {
+		curr_node = NULL;
+		goto out;
+	}
+
+	__tmc_etr_disable_hw(drvdata);
+
+	/* The switched out buffer is free again once it has been read */
+	curr_node->free = true;
+	curr_node->pos = 0;
+	curr_node->reading = true;
+	picked_node->free = false;
+	drvdata->sysfs_buf = picked_node->sysfs_buf;
+	drvdata->etr_buf = picked_node->sysfs_buf;
+
+	if (__tmc_etr_enable_hw(drvdata)) {
+		dev_err(&drvdata->csdev->dev, "Failed to restart the ETR\n");
+		/*
+		 * The ETR is not programmed with the picked buffer, and it may
+		 * retain the pointers of the switched out one. Keep using the
+		 * switched out buffer, so a later sync matches the hardware.
+		 */
+		picked_node->free = true;
+		curr_node->free = false;
+		curr_node->reading = false;
+		drvdata->sysfs_buf = curr_node->sysfs_buf;
+		drvdata->etr_buf = curr_node->sysfs_buf;
+		curr_node = NULL;
+	}
+out:
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+
+	return curr_node;
+}
+EXPORT_SYMBOL_GPL(tmc_etr_switch_buf_node);
+
 void tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 {
 	__tmc_etr_disable_hw(drvdata);
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index ff2dbd85415e..917f88ccc00c 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -212,12 +212,15 @@ struct tmc_resrv_buf {
  * struct etr_buf_node - node of the etr_buf_list
  * @sysfs_buf:	Allocated sysfs_buf.
  * @free:	Indicates whether the buffer is free to choose.
+ * @reading:	Indicates the buffer attached to the node is being read by
+ *		the user.
  * @pos:	Offset to the start of the buffer.
  * @link:	list_head of the node.
  */
 struct etr_buf_node {
 	struct etr_buf		*sysfs_buf;
 	bool			free;
+	bool			reading;
 	loff_t			pos;
 	struct list_head	link;
 };
@@ -467,5 +470,6 @@ struct etr_buf *tmc_etr_get_buffer(struct coresight_device *csdev,
 extern const struct attribute_group coresight_etr_group;
 void tmc_clean_etr_buf_list(struct tmc_drvdata *drvdata);
 int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes);
+struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata);
 
 #endif

-- 
2.34.1

