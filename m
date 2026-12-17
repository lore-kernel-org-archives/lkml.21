Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501849;
	b=eYkpoPoISOo2LIKqP3o4ou/CfexoQrBePF0QkquLMGkACQIjAS5fhy0iwkxBQPiz6Oyq
	 orXJnLbUzlV8WTLNU/kudRQ4gQTQWC5MhccVwxbDGNLeO+6JlAeL6AjyYhu+je8mUKlhZ
	 m/jFFJYdw5bmEBTUtR5FwF4fzwFuJaOzSwKBpPUxw64nHXlKoRJXyhXKUBskr2Jc4PbR1
	 kVyLqy/3wco502E7jHHtn8lAGrLj4tmB87EJXJZBHfDvaiJ0yH6XWk8Odn2bRBJBOrKv3
	 2Jf6gEthe+/hXKI6o/fyhpcaTTTqNAlkZbL2rH2JW1TS3Q47GoFfaUGd1hkkLf7YkJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=;
	b=VCEIiNloT72Bfyagg/BF77+iXim66kdcXxad1haSnXOpZFNDrALcaQkqdB2mORowqh3B
	 s7jHEAiDNuNUtNLDeYCuKIBKqJqkDrzXBXwjCynbrudIt6G4492w+owqWtLiC0ZxlweCW
	 S9ME2m7tY+g8JCL6HfmDWL0sIGuvOkZVEOexfwkZr9FMwJ4mgr9Pu+rloiSmlDaBVh27V
	 kGruxo1S/Yyqn+621a9Y56p4akjRA8myoFMKYrxVaLsHlrsw7EqoDrOnketgQGrb6phLV
	 8skE/T5J7K8bEHJ5OTnRMh4hLUhgcSopxty7wDY8IYlh5fekFWRZtHNb5mReoV57q6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPPVXBmY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RMAfGT2b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AB6606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51AB6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPPVXBmY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RMAfGT2b
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3c02772844
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=; b=XPPVXBmYbwP18daI
	DYa0LeIL1XVVM+kNAii1oD93wgNjq8xiGBq7DJ/AJBueuSxN4QvbV4UEkgEkfPul
	ARjAemAP7EdOuyfWOE7OrhRJ6kYABmSAas9xXDo1qEMQxRbOFBdbe/yDx7MiYmoF
	M96qGv8UhVUpaLxTUOqRmo89N3mHd56qG2MUmIHoHxEu7AqKalmFt/Fm/u0siYZv
	zgI2YCDdlzVhnVIMML4sKtPFra2K17MbSTpRfpNfpxEzxeD/sslKQaExxTu1bKh1
	Z1284omiqSRiO55ZcZ10AqAdbDZTdGqAaw2Z0RganZ6f5+X+Ef1Y+vlFaoFsXIU7
	joDz5g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3bx9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:08 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1426c0ee8so10312775ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501847; x=1798106647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=;
        b=RMAfGT2b+lvJ+roITl00S2fNxOIFdBIa71rCv0sTGRUe3eMztY7snCBLIOT7eGEmmA
         rGKMqZaHHJMnz6loZR1kMJ6j2udb4fpt+W+SGwRvAD1+APzSkc1Y91mSMivySsa3hhNi
         lApikuH152nvofeA4BPgg2nZhPYI1a/v7Se0ebWzXGD+mV1Xcb/2Sz+Jt75hOlrodrRn
         Te2aFIGvl6BBi/wRVfZ0Y5rE6wIFI9zG1nEvG9WBtiezEphBdmanGtqyoANgKDraBoEm
         7dm2IUminwnRxVU/NFa5X71RD1tgk/2OJs7fj1FFSZ/zg8BarpfVzHm+yQKXs60Ly+mO
         Kzdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501847; x=1798106647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=;
        b=CSXIQYpALaJCAvBHEQ520cHWO/9Hi1CGDjDMPKyFXNRms4cf7dSrhxc1o4lc4RWJhP
         Uc1qfZzDni+DYOuIS5lcgi85J93OD092QVU0U/08KDDBqrK7oZjvseShU7UbSAgB1JnG
         m0WWzmNb3fQF1bAG0eTXaDmiM1zHVLjCwk1WxAYhugfUIdNmCM3ySgeBPL72vhmtcId9
         uQgPFzTVK6SYCxX+lYoiMgO6s4Owf6WPj9BROHTpnZxp4CafgSzY41rWuvk2D+poqWtX
         ZRMor5YH9+bGARngsB8oGglJ2QxePyanx1FHF8c9ozSxmIr/VSALWLliIjCBuWv5CAtK
         FBXA==
X-Forwarded-Encrypted: i=1; AL+hErEo3J2nVptEAWRrfKG4thlI97tap3dKjn/7gmdmfHoYyTRe9+9Ocq8Fz+mhX5fcCQg54mvUdMFVBcZnZhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5Gxodk8l+vBdEUGCIM/N2m9l+y8wo9gUksNWKRnYbEfOJ4LOj
	9aTQYd4UwRDaiP3JGbfoIrFMPwi8BfkmhNKTFwp7wMKreQMJ1PKlfc6hX6aKbvd0UVYcAf2r684
	BzI9AVI4Iu5Y5Ib4B0wqEpmtFHbPqBzrmbnnSEoHfBwvUXh51A0cXY3KFN0QKMiSg+qk=
X-Gm-Gg: AZFdTZfPHAZ1p+jRYBOF2GdVHixbDMRciRrQVq6T3qDgI2caflmvlFeA2pu0v2WKla7
	MjTFyBi9s8IEwq4gg+bzVN4i3n9e6uuWhMxFrUGs+2xenrehU4Wys7O8Vc8wXfg3uaXuDYWvl6g
	GS+nAthGi+ReJqwxvzFOsx9XxlkXtL/vO6xomRIF2WtReE++dYfkzYMPW8MLpsTgQhI50xXA80D
	WIM+rM6AqMVAqhNC1oRB/wX0cDCFhiFOznustyAqez2lycC1L7dbi/7RX6R7i1DUlyImdRMp72e
	Die/P1eXzjdJADSbw/Vb6v3T54F4JwM9OHqOyPQ5KbhveFTLbY2IHhE2qJhV0XYQFFkDoNwPWey
	LuY8krCfjBE62oj3EC19qRpAnqzttdFy97sa7L3pSyXHXdlET4EyklhtKkeoZgCbz8J54m99ogF
	ubPRqPgwkD+hM2kDaP7Yz0Xs+ISt7zJdzzOGu0iY/1Sw27N1sS4w==
X-Received: by 2002:a17:902:c411:b0:2f4:9a7e:58f3 with SMTP id d9443c01a7336-2f54903c721mr13845345ad.58.1797501846979;
        Thu, 17 Dec 2026 02:04:06 -0800 (PST)
X-Received: by 2002:a17:902:c411:b0:2f4:9a7e:58f3 with SMTP id d9443c01a7336-2f54903c721mr13845085ad.58.1797501846455;
        Thu, 17 Dec 2026 02:04:06 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:05 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:24 +0800
Subject: [PATCH v27 1/8] coresight: core: refactor ctcu_get_active_port and
 make it generic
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
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-1-a74e60dc9011@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501831; l=4218;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=MLMwyFSNJ+pX2r3x0vrm2f0/gbZzEEvV6rm/bG2NPwk=;
 b=JjuortipcpGzdRwLKVJmWTCOzTtgErqOgke+iXPsvHrOgRR6ObfTZPJJ5vfIurbZ1uH6BHTzg
 9OHTrI9GjeYBTebfiAHXLqhbMmXZJIq919gG8/ydYBf9KGTqwTChneo
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23b398 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=X2OR_xvAb34U3jR-9o0A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: ebBjNzcQ9mB_N93Ytlk_mGaxu3KXYzSi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX1r0tERLLTndp
 QB8FM+N0/zLknJAgpWWCjA6UpNPOBDotzNAuj5tzmE0tTjuI/Zl9F7wGEsWqeOgLhpxaVHrNn+P
 H9lj8Xjztc4WP4OAfQiwdWy+34twODw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfXxTbiO8lpb3Jz
 xVN+M/nidyWAyrP/3jLg1wZ5UGIpcgeYsN0eSiuhh71PcS3hYZXG9WZ9A2Kp0x0sDXpXij7Djt/
 w+WIhCmTyjZr91gfSnr40kLn/z9lv4Mvg/Nk05Su5JYFToFvyhMO8cqNIzAPNokF4P/SWbeoeii
 dmoF36GL1nSzZMeBMzThUFmPOaN3EclAtudEw0RZ6D+xEYMsPbVvrT2K4J/WkVrtoracla4hTDi
 iVzLd3CeE2C/rOoThkN2KZVlf14CcYnIo6k5ULu0QNT++ThiFNbcq0jsSqYpr1Y/pMmnBrwMGE6
 TG0DkD3RojAq3tbKeXH4l2rNYKvFdyLxcbCq2SiukWcX9KU69s8RQu9yiiJGIoP4n0BhpOObaKG
 WUvNfRmOTY+SnYbaML855+wwEPENNzYjKY4uSID3vZWN0fk893SO6HrX7NpqdFZ8YWstUsqvojg
 d5ffpwJKd809UH0IK7w==
X-Proofpoint-ORIG-GUID: ebBjNzcQ9mB_N93Ytlk_mGaxu3KXYzSi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170039

Remove ctcu_get_active_port from CTCU module and add it to the core
framework.

The port number is crucial for the CTCU device to identify which ETR
it serves. With the port number we can correctly get required parameters
of the CTCU device in TMC module.

While moving it, skip the NULL entries of the sparse in_conns array in
coresight_get_in_port(), which coresight_remove_conns() leaves when a
connected device is removed, and check the port number against
ETR_MAX_NUM in ctcu_set_etr_traceid() before it indexes atid_offset[]
and traceid_refcnt[].

Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-core.c      | 27 +++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-ctcu-core.c | 21 ++----------------
 drivers/hwtracing/coresight/coresight-priv.h      |  2 ++
 3 files changed, 31 insertions(+), 19 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-core.c b/drivers/hwtracing/coresight/coresight-core.c
index fc06756f2783..1bbc863cb4bd 100644
--- a/drivers/hwtracing/coresight/coresight-core.c
+++ b/drivers/hwtracing/coresight/coresight-core.c
@@ -773,6 +773,33 @@ struct coresight_device *coresight_get_sink(struct coresight_path *path)
 }
 EXPORT_SYMBOL_GPL(coresight_get_sink);
 
+/**
+ * coresight_get_in_port: Find the input port number at @remote where the @csdev
+ * device is connected to.
+ *
+ * @csdev: csdev of the device.
+ * @remote: csdev of the remote device which is connected to @csdev.
+ *
+ * Return: port number upon success or -EINVAL for fail.
+ */
+int coresight_get_in_port(struct coresight_device *csdev,
+			  struct coresight_device *remote)
+{
+	struct coresight_platform_data *pdata = remote->pdata;
+	int i;
+
+	for (i = 0; i < pdata->nr_inconns; ++i) {
+		if (!pdata->in_conns[i])
+			continue;
+
+		if (pdata->in_conns[i]->src_dev == csdev)
+			return pdata->in_conns[i]->dest_port;
+	}
+
+	return -EINVAL;
+}
+EXPORT_SYMBOL_GPL(coresight_get_in_port);
+
 u32 coresight_get_sink_id(struct coresight_device *csdev)
 {
 	if (!csdev->ea)
diff --git a/drivers/hwtracing/coresight/coresight-ctcu-core.c b/drivers/hwtracing/coresight/coresight-ctcu-core.c
index 1f7c5eaf1f8d..d3aea32f822b 100644
--- a/drivers/hwtracing/coresight/coresight-ctcu-core.c
+++ b/drivers/hwtracing/coresight/coresight-ctcu-core.c
@@ -116,23 +116,6 @@ static int __ctcu_set_etr_traceid(struct coresight_device *csdev, u8 traceid, in
 	return 0;
 }
 
-/*
- * Searching the sink device from helper's view in case there are multiple helper devices
- * connected to the sink device.
- */
-static int ctcu_get_active_port(struct coresight_device *sink, struct coresight_device *helper)
-{
-	struct coresight_platform_data *pdata = helper->pdata;
-	int i;
-
-	for (i = 0; i < pdata->nr_inconns; ++i) {
-		if (pdata->in_conns[i]->src_dev == sink)
-			return pdata->in_conns[i]->dest_port;
-	}
-
-	return -EINVAL;
-}
-
 static int ctcu_set_etr_traceid(struct coresight_device *csdev, struct coresight_path *path,
 				bool enable)
 {
@@ -145,8 +128,8 @@ static int ctcu_set_etr_traceid(struct coresight_device *csdev, struct coresight
 		return -EINVAL;
 	}
 
-	port_num = ctcu_get_active_port(sink, csdev);
-	if (port_num < 0)
+	port_num = coresight_get_in_port(sink, csdev);
+	if (port_num < 0 || port_num >= ETR_MAX_NUM)
 		return -EINVAL;
 
 	dev_dbg(&csdev->dev, "traceid is %d\n", traceid);
diff --git a/drivers/hwtracing/coresight/coresight-priv.h b/drivers/hwtracing/coresight/coresight-priv.h
index edec5a7d2be3..fb0028b5517e 100644
--- a/drivers/hwtracing/coresight/coresight-priv.h
+++ b/drivers/hwtracing/coresight/coresight-priv.h
@@ -156,6 +156,8 @@ void coresight_remove_links(struct coresight_device *orig,
 u32 coresight_get_sink_id(struct coresight_device *csdev);
 int coresight_path_assign_trace_id(struct coresight_path *path,
 				   enum cs_mode mode);
+int coresight_get_in_port(struct coresight_device *csdev,
+			  struct coresight_device *remote);
 
 #if IS_ENABLED(CONFIG_CORESIGHT_SOURCE_ETM3X)
 int etm_readl_cp14(u32 off, unsigned int *val);

-- 
2.34.1

