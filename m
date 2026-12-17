Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501863;
	b=c5X5kn63PS+y7dcB2OcSHj2YBBN4htCfBVwdN4XlHd0FgALD3H67HG51ythChz3gwbkX
	 i5Olwy/wM7U9jeK/N7bvAZRFthFrT3pRqthmeMQMej2BayfNL3HUQ5u2MHL8u4QYbt56L
	 fwAr6esbgMfuXX7QDQFJcahAcdgL25z2t2TBG30ZhftnWIjJrmBus3CdEeSNyec103U72
	 WOBK/gre8qA/16pMQBLjlY7tCfShIq1HJdDoBZW6OPDBjFheCGLYkl21AC+C9QkQ8oONV
	 l2nMX/OXpePP0rIaNv8iROVlso0ByEr8kXmaLq/gm/ldrdoJidfeuXoXdyarUa4ORvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GIsehe29b/ATyli5wGl6bzXolAXUefGdS+tqoIgfwH8=;
	b=EAeVoWjPFB+4Zvikj186MYdmZfD89f7np9sLyhPv8nBn6Nm927/H5MQf6JMJNn5fvlqP
	 e05Sk71/zT2I36Bmy4X/hAGLPZp54p8kFVs7q/UdiVqTXl3JD3S7Dh5RBRtwLr4ZZH7DN
	 UDmtuRN1nC6C5uzW3POlBsAI5020ypm3NSuJmS/6nSUXhKceElx3OHyM/yfFVj6zPvoBC
	 Ccaxy6Qa7CYPR47TETdCYDsogTEIVG//ZuCITO2vOxYn6QJO2zvXVlG1Zau8bKcNhsNJP
	 Oi7xdXxImJssV0+iQplmjnisDqeXJjRGaNDBDBPb9PqTwGvF+yVb7gpY2gPAtWZw1bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=diFmxz4T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jES9wTxj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C6A606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C6A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=diFmxz4T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jES9wTxj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iSDa3859878
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GIsehe29b/ATyli5wGl6bzXolAXUefGdS+tqoIgfwH8=; b=diFmxz4THeg95dm6
	pyFLaoSRltVFg52eTqUz1rznWZXWBJkXC4ae8OLG01FYe7G9dpWKUB6Zb0Fhny92
	xFjGBaZb3v44tRl/fpJ3Yp0iBCPXVNid5+1QNUYP2jMzFGIQbIDKgizk2TnOkq2m
	ypyR5mNiR+eYKwLuZkWGkKX1yvY5Glz06Yizi/JoeFay2dOFsmljjXlaupTT9OtU
	6Vk9lFf+m6BFtD5eiTGT7VkEaKtl87Mvbqp3pywb4t4rTChMXQRdFdaTf9LnZMJn
	z21rjbVuNA2KbhSNmWuKRbV0VciU2XuzhPP+eLHjiIT4bBLjmuv/RscpXUfsjUER
	MYWJrA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce838b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:21 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53b32627eso9057845ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501860; x=1798106660; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GIsehe29b/ATyli5wGl6bzXolAXUefGdS+tqoIgfwH8=;
        b=jES9wTxjzFcjM2t+q9UkujEPhG21WucViYHHJIGLqbvh6IyFlQ92/9+g7qR5gJS8qZ
         quTCqbDrU6IdLpZAU/Jfn/cYZQ9SSMEh/aw1aSJ1vhIsewFkaSUKr61UB6TJxqkr8ARq
         9I59KZ9tzRFkDlnoaJAZ6ESS0LnodfuJfVnba63MYUyVp+EmXyLHYpm65o4DEV2k4xQB
         SZGYHuq8KVcFLutN4Kkx29bf+FCPnWc6Ld1Gj7GYDl/MbUR3ONAVbDtlDzM5Jhj8t5ns
         ahi+9chh89C6LD761DpNMXgv2muJ/VwiwwainlHbTnPUN8PEuxOTN1YxwgeyrQeBru1Y
         s4tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501860; x=1798106660;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GIsehe29b/ATyli5wGl6bzXolAXUefGdS+tqoIgfwH8=;
        b=f0IRhFth9gWsTTw5VM+FfeHPTLwu0V0UBd+X3r8godaZdZwlQNng4E/gbwE6Qhrch8
         QSdfDm/l463tHFBrXmRBgeWEmxSjYS8Q/NkL80Ve/aSfhdMDRqpBzu7UMaONNIIDZUM4
         TtlAIDbtIR/3HzGD9GI+BCB+QXY6ZPKEo8WFtFUMwR+HjthWgrGfRUj5hbD0T6gTCuJ0
         uM2CKltGt6yOQVFz8aApxOZgjx6dY5UMelGXMfhgE5CsRMVLszaeixehwOPLcwMUpQTa
         LqsXI2ZXwmJUdp5SOqXQRGDQY3CRuYyRcPrxVjTHyFezS6k7BrNw8Ze8r/4OwH7WR2X7
         h11Q==
X-Forwarded-Encrypted: i=1; AL+hErHVMj/7AJcrRc2VAWR9DafFSVElK3wIiMHEIRLtQpp4X4CSR/vjCKnBUuKQ1cUjB6eDirxcY1uSMzraSc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkuOescQksVff03j9xckWwF9TRpiY6OMWN1G7RAvunGdtTTt7j
	LUKihM8FwZqd4E12sKOhdJlN+WQZQWQpm3HnfxO6qRrOg5PWMcQ/R4LaKUEwi9KS8bP1TfT+O4t
	UbM7ptXNJnDDBfCX/I2Aq92LyOsd0SU3AAHe5+63zxl1w3hvFde+sgXLmFogWwm7YmfQ=
X-Gm-Gg: AZFdTZcVBYKaH3XXO4oYFQ9iA6PNQiZRzezWrDNcjxvcEfjO9bqBy/Fl1fxgLC9dowN
	TSbXQjYPkpG24TMhWpk33Y96UVgior40Yacbanhm5ebhK4bpyeKA9cY2tD3yI9P7F6qgDgoPVes
	RwXmDfDJXJKozoLqNOV+i+el2+HZxDFtb2VDe/V+VssoqtoHwFVQg0xu0HIjsXns9b9OpWq1G0M
	oCjqKfwy81rF5m6MgSJnMq/hiEGIc6rLwBaKEmEX/7Iza4m/LD+9MzjljaV8ehlE4hfWKoMI0Op
	+0sriHalTt6qxKWb0YCd9sQxWrjqQfUC/CyDCU7UmRJpPNlh3bHCVdZoE6B5vv40Vp1tUrc3D8x
	dELHEsOrOWAOaHmB2LDG0FmZ7j1ogDkfntCSfdCXVmGz+nSZBWmFAPRJwbcDRD9XAEobSOgYT8Y
	nqfmwXXZSDqrE/yqUSclmWJlesQbX4dPQAN01mPJqwMUPDdF8Gjg==
X-Received: by 2002:a17:903:3202:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f548b6eafcmr13252815ad.20.1797501859873;
        Thu, 17 Dec 2026 02:04:19 -0800 (PST)
X-Received: by 2002:a17:903:3202:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f548b6eafcmr13252295ad.20.1797501859305;
        Thu, 17 Dec 2026 02:04:19 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:18 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:26 +0800
Subject: [PATCH v27 3/8] coresight: tmc: add a function to switch the ETR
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
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-3-a74e60dc9011@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501831; l=5421;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=KdXOPcT2ivXRZBRTwfKZObPBqfGraByTfbLAug+mEEs=;
 b=/MSwxxqVzmWNlg5z+DUkCYU4YPimsugMxnDmt1ETbhApBfmpvWcK3cH6+iX0NXu2qeU8tErl/
 WCsXXGygBSYAIvsmCv4yaHXRpvVuP89GPXzET+mw655ykMOnhf2WkVk
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23b3a5 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=XrOnqjNa2oMXnLqE:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=tEQTSB5ESnbNSym9-dkA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: NH6vglrQtTHh0E4snry3oTZMGsO2QzpH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX5K3YMpXC2u6n
 yy8IS76/ZFLCHI30or1SXZPkCCgKArj2MzLQP1qagp+4EWkk/UBsRQ+ZKwYWEw004sJHhRWVHMy
 wvvUGgXEd+0LrO0XK+aTPsB66e1MwSk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfXwmCnnQPBgpaV
 +xPXakJ8Dgsa/tp0G2AwwiAgHfb+GEfUhcN33/qw/QmbzdbncP9LOWjKHjbqZKn+4z4dVS4yPyc
 VOxx2Tj5fBvfjAl6NW1/ktXGowu2EQLPGbulegk31VYj8P5HXddwalQuqUt4ilwjARqpLqW4lo7
 m8fqCwtezgwr+C0rdsJprQ3lI7YvWLjIej+RGnzFT8GVu2jiLotFk/wY3xzlmWt1F7H/1tQiSdP
 oxx2/ekhlC1Vvjw30WnNOJ1Xs1sKFSKig9xOGoZ1RNHbZkXcwXGpwlbAByU0QRgwFsADEo+RHXZ
 +ADFF73dAGan1ozC140uUlAt+giiThFVsYL7TG2xkd3vKxgsP1+P4dWpSOK44MMODhj/VHkbdI3
 QI3uGKRD4QGCHfueoCedXxpbMQJtI8durUe29npfnzbk/qLRytfRSb5+nEKuvHQa6CEWj+d33MQ
 naggt1p/DHZfy4XWupQ==
X-Proofpoint-GUID: NH6vglrQtTHh0E4snry3oTZMGsO2QzpH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170039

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
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 74 ++++++++++++++++++++++++-
 drivers/hwtracing/coresight/coresight-tmc.h     |  4 ++
 2 files changed, 77 insertions(+), 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index c32cec14477d..12384109fbda 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1224,6 +1224,76 @@ static void __tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 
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
+ * sysfs mode or has been shut down, there is no free buffer, or the ETR fails
+ * to restart. The ETR is left untouched in the first two cases. If the ETR
+ * fails to restart, the switched out buffer is kept as the current one.
+ */
+struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata)
+{
+	struct etr_buf_node *nd, *curr_node = NULL, *picked_node = NULL;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	/*
+	 * tmc_shutdown() stops the ETR and resets drvdata->etr_buf with the mode
+	 * left as sysfs, don't sync or restart it then.
+	 */
+	if (coresight_get_mode(drvdata->csdev) != CS_MODE_SYSFS ||
+	    drvdata->etr_buf != drvdata->sysfs_buf)
+		goto out;
+
+	list_for_each_entry(nd, &drvdata->etr_buf_list, link) {
+		if (nd->sysfs_buf == drvdata->sysfs_buf)
+			curr_node = nd;
+		else if (!picked_node && nd->free && !nd->reading)
+			picked_node = nd;
+	}
+
+	if (!curr_node || !picked_node) {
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
@@ -1286,12 +1356,14 @@ static struct etr_buf *tmc_etr_get_sysfs_buffer(struct coresight_device *csdev)
 	}
 
 out:
+	/* byte-cntr switches drvdata->sysfs_buf with the lock held */
+	sysfs_buf = drvdata->sysfs_buf;
 	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
 
 	/* Free memory outside the spinlock if need be */
 	if (free_buf)
 		tmc_etr_free_sysfs_buf(free_buf);
-	return ret ? ERR_PTR(ret) : drvdata->sysfs_buf;
+	return ret ? ERR_PTR(ret) : sysfs_buf;
 }
 
 static int tmc_enable_etr_sink_sysfs(struct coresight_device *csdev)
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

