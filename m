Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398371;
	b=kJ672kccWHv36vZvaRSIjX3YnPP86wjL9ZFKpYIce+pllKc7QHB9X/8mh6V8MW7Kh+v7
	 yFW68wgq7RtSy/siglDQlQbac6wMuYoOcTn0LnbBZEqsQn/Ih4ktLcGoDLHYbvFvqX/fJ
	 cFHRtwYybSTQPyhZH6kuyWvJ94HGkrRmlJmIbsKoEmNIac4fLys6xeMYHtTtrQJHy/orD
	 FD8Zhbpbw9/s8crRbsAT4qVONU311ciJY4CB2O0KuMvh6q999K3ZtgdHbodVCcjE5E3U3
	 ArRx64iW46aqfLrytz1nQHRWZ7vrw3SSore9ko7KRL7dGjQFbl0L5S8cm4EdOFj5PvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398371;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=;
	b=xfg2lgrDFxeRgwkCDET1sCuEjd0mRHaUYKeSjcllqN33SvSnFd5Zj/6u28rpS9vtQ6MT
	 z52PQOe88Ge8P2XHSnBah01ZOmPUP5AwWPf/u6QEiLdVvIJW11nmbHfaA+Tb8JvFMhQa3
	 k8Ke8Rrhyb4iEWOkRW420KdbeYDhM7R4d43qtbQudP6kSGNf8EHYsOCDaYRO+hfQSdxhG
	 bP0YQXlu/K1NrHwYWOlAf4NvB2O0f0nqA7fzJQIJBtrAcytEU7Vurp51KgdIgu1OEuLNv
	 8vMxlm7UQicXMQpePe/zv4vY82uMkRdVjI0j9XwS4FXe07kt/Hr9rjd4a6cAoM7tfSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bqP4Yw8e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xl2sgQ9H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13EB5606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13EB5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bqP4Yw8e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xl2sgQ9H
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG23xwC732721
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:19:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=; b=bqP4Yw8e/5Wly2dt
	UTJNCZcivJlNMVXZWq7chdg80Ei+otB/4TaEiyVDSz+/6Fdh/KEj5BYrcnOoJGAD
	KpJrkgU2KTsrsEBOWSH9zJpizUglN3o7BLjdE/vKg1EJz8RvqMOQL10cSK4obcAD
	Qs+MnjWxnkRYS6IXDpIxf/T1naDZ7+0R4KhCQJUZ9Eq2Jcz/tTZC/V7yeH6VS750
	Dm9C2nRftuEoMiPChloc4VEBs4Fbt7zzzXr9MyIa86bNJ8otM132ZAPg4wyrIAzc
	hr0D5B/n+wngFoKUyw7cJtXJswCPS7COGZXTMv88q8GzRnHbjOqo9xM+KNlkMlSe
	xr49zA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjgmr7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:19:30 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so1662981a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398369; x=1798003169; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=;
        b=Xl2sgQ9He3lGne+qYGPHRQH/sqCBEwez6W8ekJDK4HRDyl+vDM2OpWo1hi6fGjnF9D
         mdbk8EwzMgOhQWPJ6a4KFnszNZhLqyY7ToWhI4lvipVnW/lmeMPdtDs3I6vWD+N0wGGy
         ozHJYUgIkmcr3Ex0DpUtjrj8iyhCLzq3485p9isN3Luz6bE/fN40qpk23L2+O/6a7Nu6
         denunH7XCrlax+T8bWv3iUFDMPVo+Vxc2pXixGm1iU3NPqZsMLDyflwA7bQshglng5Dk
         5uxW176z59/IVy3AO2Elx7se/mtM2hbi418IATL/wdfXBc39AjmbwGMwhZSjhFEsXbbI
         Gg0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398369; x=1798003169;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=;
        b=sjtv/zp9rZZDBzTLMb6+6tDVcTltA9U15Bc6MnddH2p+DWj5i3W/7CCJyEnK7dJ/In
         nZxqPVzaPT0O+LsbZb/aJOICE4HI6CM54wLvf5WdoQ86NJAB3iteu9Nft5OSzW7VZgYN
         0kjKE8xletheWWNHiSm+6v+Etn3rvdFxxUOmKtg1cp7zF8H18esL79Gqw5+nZCSYpvki
         R1bzmN9Dix77yoP900CJVzB0OnZysV4VZaQMnx19PYGA/hntb89ubE0jjNO6KA74mdm/
         415Gv36kM4D3nBGTX49QeeI6+WP6QRGqTZWxvPIYA/jeMEf+ydqoyYyG0Dnz4/hKeLWu
         Abhw==
X-Forwarded-Encrypted: i=1; AL+hErE7e8gyWUXZCFUddTpyG686iS1fsFejWxB7PwAXTB6hwXz1WABDPsD1qbKOSVI0369punCNWT6nnVjk2ZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEO1RSgllnJTIEHvTBVgNN888ye8iZPOA+7muMTQrdXFpD7j4T7
	wp4Wxg0FBIvzLadY0tWufrukAyG6RRpcXrGhXt2EV6BEEVTi+t5VT5+tmzJpn17T9wbE+Mqyd/e
	l4Hk5oduhe2rxJJ5FlmZF5WsvXtfDP8n/5/hx91GHk/d1zWD/J62KGKOVe8UuJV5UnOY=
X-Gm-Gg: AZFdTZdv3S/q1WQCVC8A8aOIn/O3Bp0md8NPvMBIMpO6NBPE4V2mgulKpyFaG9Z0c2y
	XV+Ls0BDdSS+XLr29scm7QTRwMohNg/qEGoQQeDYcZvvfppsHg5jE1X9j2EwNEtNlUEznm7Oo0F
	ArL+87VNs+7KEV+AgqtOvEt558WulvAZy9IbIFsvOio/nLSNf5Yo7Yq57j61hXNUIOCzEAFiKdz
	G9BasqsOK/39jKmGzF4W9l26h2nUtXjPjfFffURI4ukUFdi0kXAhUO2Agze3CV0RAqllt4VyKMM
	84AqCzzx0nJAAwEK+aF3EdSXN4sR4YG/urnN7vv4/cvMN4uusGF6Ux4hFjNYmlfFdW8yIBD67pW
	TC3dGgzXt5RWTgUsodYO/TcoEAlbjCKZJlVm8p+xdtoNBilLSvkj30YaJ4vj0zP2W+x8LEXzLNk
	79K2iwE7XYOtLN2Ca1L8lIT7+UiJUkgrsG5NQMBJ77Y0114/qWvw==
X-Received: by 2002:a17:90b:28c4:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3b94619e00cmr1357403a91.42.1797398369236;
        Tue, 15 Dec 2026 21:19:29 -0800 (PST)
X-Received: by 2002:a17:90b:28c4:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3b94619e00cmr1357378a91.42.1797398368721;
        Tue, 15 Dec 2026 21:19:28 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:28 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:51 +0800
Subject: [PATCH v26 1/8] coresight: core: refactor ctcu_get_active_port and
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
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-1-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398354; l=4218;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=MLMwyFSNJ+pX2r3x0vrm2f0/gbZzEEvV6rm/bG2NPwk=;
 b=u3LOmqDd4LMOdiOz5wooub/wzTCq9mQYYyqAvQe9W6MVhxeWeYyEoDhWRkEEqEeFJ8TC67Mrl
 ZlN+9KbczXWBGBIt55Fwi04iNYHkvxw19BuhPCtEK6UPv6s/RM5Gnzf
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: wFmCy-g8wWeH-FciUyouaJ-lOnEZEDQi
X-Proofpoint-ORIG-GUID: wFmCy-g8wWeH-FciUyouaJ-lOnEZEDQi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX9/ZdvRTtDrhd
 tBMjfi1cSUt+7N/N+aWo+wF3UDLxfQhqtL7evLSap90Z8C+xTV/m5lEics5r1EjOewaPPDG+V8+
 3q/3fk0+OviC43tafqROUmt9jR2RpXA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfXw2+yqbc2HrVo
 6VxWTsKvmM+hkCZ6G/DJZ+TzVO6Dfyv+2s7GBs/+lODqI62Xj7Km0yHrhLlUFmjzhp5tMzG2fg6
 agb38nTCj0B56LJTh6QIiW//IwNH7juDCcwabWfOM/JWuCS3HJzZ6+WzqZtaQoxKTDZW3hnbECI
 k2vPUem/rIfnGHL48SX9BpghFVMp0zMs+n30MUvoVU4858HEA6XF8VFflp6Rn1lc+8TLSwLXMpW
 aFySuTZ716qq001gYy/oZZg6b0wK2JH5Ia2e/StKwohJsvJyk0TsjYb8q+M2rGEdI8YsnrT6MXH
 9XjkAUnB6sPRTlqe2OeLdeUq7GtO4K/9XuBMCaGK6PtAosJsdFUm/auvFsHzm16dDoDrOwgjBG/
 Lr6CbqJnyVrIsN+5iC10HLcsC+/aP+v9vebJSKSzspE/47ERdzEZ5CTfSoqFp25xO274Gmnovg+
 EZTsbJINDwKESGCaLgQ==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b221f62 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=X2OR_xvAb34U3jR-9o0A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020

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

