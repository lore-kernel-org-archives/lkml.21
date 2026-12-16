Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428331;
	b=Edt01PCy/nkNO1Ypu12kjaq5jMpYcpR1e7jT593iwCK/amvSnW9SqCn+FfqxXrTSTLMy
	 EG5wJUl71fflsXUfWAnRHHJkVWu1VxZgK6SaqICnbpNRcGJtC3IE+LoRieItLi0GZOdVh
	 CopnWHwRyFLt5kAkj0eP9Sqizqmktu58zFfLLdYbGQlBUAER2BVvieUvUntK9dOSwKBz+
	 5bF/uZmMl8s1NbevjfCO58hkTrG5Y76JS9f7QPDCdqJ+cCGkta7u9dUlWtFIdcwDLQD5g
	 PgPp5lmwJTEM6SoJde4Gv51uZgcKH5hFsfSNtQHjhWItKQA8qq3r7JfBaYdI3Y5lL1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H33ITUSp8xmHIGjxAoOfk8qeJ3Uy0tmmXaJkI0y0Gy0=;
	b=ZBh9yKlGgczJC5RRDaDUwTRg1f7NSIunbVry8gvAtdruFptcSoxrSttggcQxLnz0wUo+
	 DomJNXVtoJaOCNigvymsUj6DRcwrbEQCfLwl3WgHxJvF3jJoXXt/8fVpNsnchD5ohdpNb
	 HaA0txaJ7+a8kCx+Qw1qLdMtLHKF1nndvNhozZ24Xg0b5fILZfAwJODMPgmASsRmaCywj
	 k96Lsdu+VPmyXWkkAx+LePl7ewU1YdFEZbzXVyD+knFTS4CBNVPAcnp3cPZbb7tAnp69w
	 2Vf9xFAaBf2jXh0Yi5hzqdbGUfJHmxFI1c8H1+b/xh3baTWJ6BJPg7FN9bYgjL8u/Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVEMFeur;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kWXMqjZd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64D8606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E64D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVEMFeur;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kWXMqjZd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbLma3910785
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:38:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=H33ITUSp8xmHIGjxAoOfk8qeJ3Uy0tmmXaJ
	kI0y0Gy0=; b=UVEMFeuryPYoKDDln5oTOwdOMFYq1NbsLcIVeQ6PB3AWjYdvCCz
	UJpXOcMeprhPDeqF/dBkbtVseUEXvvaUdhjwCauVco1NjbRuW/Hrxjn/cxDv4L8s
	f2b0boI1n0nKVXOTjAK77S3wXQtWhHWr4CfPt9At70ZM9QzUFnwW2vXzG56GOJwE
	VB5bIKebbNdhHrLqHGdvBSmZWDE9rVkGcMVUdN24IZGNn3wklwEREebc2IKQsi0b
	dxJJdc+S13cvMfaD9OGxoURMPk3HEuiYbULr3X6+GSCQFTfWLtBOwx3vN8jPeGvT
	cZXfXZlJ6rMbpbXfJXmbPwWoLVSgOQH5HMQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2xyd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:38:44 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a486ff73aso4692824eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428324; x=1798033124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H33ITUSp8xmHIGjxAoOfk8qeJ3Uy0tmmXaJkI0y0Gy0=;
        b=kWXMqjZdbdlJITS83RKOVw1IaHsj/JUTzBS0DgaXt7YFxRjfyYNwZtzOt4B1UfWY3V
         IDkwrw9+AGHBwh4cmRd6B4fii4p/F0+ZIvEpvElEGqBbkIem/6Xo0yn5hKd6B9UAXSFg
         Eq6NrDHF56/M+fKV7Vj95QOMmRDeJECV489espzYNolrXLo6DqFwx7+ZDSgtcDmBHi/6
         pXukRg6Io23fFQN/JsJ/BTImmzR0eawullzStNvGgLHu7Zh50FE2hwDPqKy/EoE70Du8
         sWKcreZet6VwlAdmYOXAU9FlfbPsnty73mZzC4WhVjQ6kr9FkolPDSUWRPhtNebUmpj3
         HpUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428324; x=1798033124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H33ITUSp8xmHIGjxAoOfk8qeJ3Uy0tmmXaJkI0y0Gy0=;
        b=JADk7eAhR241uV+j2pGf+0iOIxOfbx4V53cr34VWh144G7WL0UW8rBMvv99m10pwCp
         WYPjq+1+JUlC7HSzuSboruOmYsV3OON8fg1UohxCe7w8h/2h9OCOPbYumpOlLnngfdzQ
         fU+YRylHAvhmMRhxdTG74BWMAWSip3vUhsuCOwHFmezZZozqFOUg8kXKMX9hPgfaSSxQ
         LI5Ue/DY/ClT64ic8OGjs1piWAjbVeveAA3dq8f2z9kNUomGfIXA4HuDWUWWUnvY92JN
         x9xoV5noTONOTd0oPScPdRaK+B5/0gWmruoyZ0aH8UwU6f0kXr/LpsOiZdTl0gLIUG+b
         Efxw==
X-Forwarded-Encrypted: i=1; AL+hErHPsnGNmeuW03AFK9WyWPtUw2mT+hyKgEuXxFrS/+nozZFFxo8ISfgzQKq5WSXBsW0ap+vGGHWsb0cPAfc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6jb6nAXDUiAE9x4EDeSCA6KNIo3L5XiyW9JNk11Tnl4nwj8Um
	/+OT4VJetJdlUB5ZXWrvRHdiSCxEih+xNgbPGCoa7KFydFcDl0cPIc/N94GK4GkSIGoFWddmbZM
	KWvZ/TfbqrkqZq3rrOD9OzCcwaPbDY1manNdomR2qgj2hOVgrq9ZPj2eMxj/X4+OH9C8=
X-Gm-Gg: AZFdTZd8gKFQskZrZCEcynKMaQMnR9iIHw+5OYeKX/h2Aqf3bMrzqnKQ6HzSRgmlCGy
	FQhZuQxkC5ZGvjGN8M1JRs5D8cQosNL8CcrFb9qK4mYPrI29R4Qr6MajVZPmDpmn3qi6s80Bl0q
	4/Op3tVxcYvdJKALHOvxzZpHaNQecnBtE7+kzSv0QgwP/4Zaxn5L9tQFErErEzAT8j+9hELM/KF
	eKh141Idy7qsnk9FqU6iR1W3yUAp7O1kjqy/UuwNJ0ARkqmE3/2C4rpqZOA9ZuawmkgsU+olne8
	ZkiCy4GbVK5dOR+vAXk8SBvtq57GYYzFuO2Rfayh5juZSRFka9BQx28XWKmgIcAf4zdhq4EeQHP
	ImaiH9ItqwEZn3HmDw4YLbQGaLGIKf08ae12B76v64CZX2XVIx4CMd3RKPYJzQC6Hb72ylsGWP2
	omXaIkBFeri7oZk+YUIVeNKc19z2YoYoM0WKUGSyFZuPs=
X-Received: by 2002:a05:7300:238e:b0:387:4b50:f0e7 with SMTP id 5a478bee46e88-38a578056f1mr2956963eec.32.1797428324015;
        Wed, 16 Dec 2026 05:38:44 -0800 (PST)
X-Received: by 2002:a05:7300:238e:b0:387:4b50:f0e7 with SMTP id 5a478bee46e88-38a578056f1mr2956923eec.32.1797428323304;
        Wed, 16 Dec 2026 05:38:43 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm13262749eec.27.2026.12.16.05.38.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:38:43 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] soundwire: qcom: Don't program port parameters that were never set
Date: Wed, 16 Dec 2026 21:38:36 +0800
Message-ID: <20261216133836.242910-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: WEWxdVSkBePqoIslE0BURmcFhxHoD7gg
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b229464 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=07tP5E-SCWN8ltQCHi0A:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: WEWxdVSkBePqoIslE0BURmcFhxHoD7gg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX25RiE+ZAsWLD
 4bUz4wEcrpvOmc3zRikK0eYHD0uhKRCYnn0nXBEW89jOp0+Hnign7DtQTN0ltIMtbTorikLNBY0
 jQaToAqQFtyspCoY8kVKzbiJ+lZ6d0g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX6tZELnOuIxPL
 KBA29/F6/FFUgNhDPQZE85Fng/yib6XiQXw+bhwTZwwSdl/2tvA9EEIi8e3OOea3zk6RnWOOnOs
 Tprs8SLxyyonwaZvFnr68cy4c1ZuxTXBLwIXoyEm49CX2N8Ptr8oeuJhbWDr6nCN/cUcT6GpRK9
 E2PtEMSTQZj0PGHu1JjZtzm0SYhUPSnGkbBxN4z+X62v63Vei69aZ4yMZMgZEd/kSwz8rWuKJTt
 ICENpAijDhyPHVTP3bLryjnK71MMIyYPLjPZf7gQeZI1Q5QzQ77lejIsOc+rTxM4b4XYV+LETBo
 AGRPTVOWI0wbv+p/qSTZv6TcLRT6Q5NzCkvRFr1X9EVdAXkFpzPTiH9ye9yrQhhiP0et5ulzUoC
 FeU2UuKCSV6/B4vM38WPmwPIn21z4PhLbg6QA+n1QS9pAJa1LcdzT05Dkb76Leapib7jytPdyT0
 zgiPdEwhrZmLl8O11fw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054

qcom_swrm_compute_params() only fills the port parameters of a master
port whose word length is set in the device tree, but
qcom_swrm_port_params() programs them for every port. For the other
ports, it writes bps - 1, i.e. 0xffffffff, to SWRM_DPn_BLOCK_CTRL_1() of
port 0, which is the register 0x100 below the block of port 1: 0x102c on
v2.0 controllers.

On X1E80100, only 2 of the 13 ports of each WSA controller have a word
length, so this write happens on every speaker stream. Since commit
55207a5b6959 ("soundwire: qcom: add multi-master support"), it also
triggers:

  WARNING: qcom.c:1234 at qcom_swrm_port_target+0x70/0x88 [soundwire_qcom]

No other effect has been observed.

Skip the ports whose parameters were never filled, which have port
number 0.

Fixes: 128eaf937adb ("soundwire: qcom: add support to missing transport params")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ad28a0fa345d..8346d0aac86b 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1209,6 +1209,14 @@ static int qcom_swrm_port_params(struct sdw_bus *bus,
 	struct qcom_swrm_ctrl *ctrl = to_qcom_sdw(bus);
 	u32 offset = ctrl->reg_layout[SWRM_OFFSET_DP_BLOCK_CTRL_1];
 
+	/*
+	 * qcom_swrm_compute_params() only fills the port parameters of ports
+	 * with a word length. Don't write bps - 1 for the others, which would
+	 * put 0xffffffff in the register before the port 1 block.
+	 */
+	if (!p_params->num)
+		return 0;
+
 	return qcom_swrm_port_reg_write(ctrl, p_params->num,
 					SWRM_DPn_BLOCK_CTRL_1(offset, p_params->num),
 					p_params->bps - 1);
-- 
2.47.3

