Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108537;
	b=bo/9wHJ2G/o1qaGojloMVYIcB//QEr2K6/8XK8zXlT3Oky21rA0v41A7yoFOKgXp+CRS
	 qM2fbtPM6zer44+7HYzN9Ajsah1L8ahMKYotESuexsS4KemSeskCGJq+pppSRiEfdVQ7b
	 gyhqkbawQ436U0guwepQ0Z3QQtV/p/1dbGnnoJA0QdH901zo+ff/uLNi6v1UIVS62H97K
	 WnoLbC8UuPKTcqdSNprsO2oXXkBQ9HR3HWXICiMRdUrd96hhzamUXo0TxH5cIR/+Kimu9
	 FMZCmyayAfHME/zTa2CiKfZbHhn6NgHZZtwps9dMvy84oaZ2fy5w79kSMNv53roQCXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Vp5HlGmvBTQ/bzwmlO49JMpTH1T5VaaOt1Nk/c2ChfY=;
	b=ZCBxfAYpgPRppOcV43KoZ+KOq5d1m59IeWV7Qt6nYbCUox1UExmh0Ox4y1YNrefz5MYN
	 JhcpBNDJCUh6EC2Z8hIBg8ku9IzZoQugurrJ/jEYtb+tNrjIESfTwBWMXLarQkhVpNzlh
	 6w7p8L4iLll8/mZDcYwAHIIzsvkFeNeYnkctTQTXLc4BYaX/KbAl3BvWwAX0M7d071Fnn
	 tyne0KJ0WHn+3Q/cpCR9Kpv4wv5tULW40iNzydRKvUa+ik4YNG8IJJ36XXdbEXSzi/mTW
	 hjj6IlXJsyQ7gxWPjJGZ7oEAr+qRqeLEVriGzNWkLkbDaJIfadpogzLO/ryNajJpihg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JpdrVQLu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jQsvapMw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A863606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A863606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JpdrVQLu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jQsvapMw
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B14u1GI742532
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 07:02:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Vp5HlGmvBTQ
	/bzwmlO49JMpTH1T5VaaOt1Nk/c2ChfY=; b=JpdrVQLu3bonJMHs//5Lz2248v7
	MSjAjxFqOSsM/DVn/02IND6LgSslhWGzsNLhGAK0vRxZcGpxy89BEFvisfv+dzYA
	PrGyC4uxibO5Hoa2MoWa5ExIAFbyzTP88chVXpTdNGdChj+fgne9Cnt6H17mIX8S
	2PqlNxTyLycfaGftxJ34rXbMzM/y9O4ITH4YusrHDKfMKUYVBvb/1NCkQZwpZNza
	SGk9bNJK4YgOX8Pdj35Wnp76SsHOZSIF7g+OqYcsWQRFxbBspkGdB3rSbh7Ff9tN
	NyaGmgctP6cg6WvGC2I6wJTz6DNonjrTc6Gw97zqL99ObuZ+yHEtRM/ho3A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4rf1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:02:16 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f04e19d945so97119045ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108535; x=1796713335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vp5HlGmvBTQ/bzwmlO49JMpTH1T5VaaOt1Nk/c2ChfY=;
        b=jQsvapMwK76jj3q76f0n3vSboIAnmBxiYlq3S/k10fcQmHc7PzypYipgv1M4Cfqc8J
         Tn1K69P+eOa3TZKNBew0/ybqUEGNMzkrlHfcy815vuXnIkcvdYFUE33FjVf49/S0Hw9c
         lLbPOjDWk/+/3DpJc5epAsjH7yecUE05F955it9nU/PHJQSbvZ3yD6UweNSLWN+kkzTc
         8t7037k/d18fvDn28AMPo2JVSwtHb7HSt+UoxKZE0z0cs82wUvVX/atraHMBCHnqxj6P
         4tc0tbthYb4rTexkz++X2BhHx2La+NNDmlgs+Z3xbHI+2X/zr6LiIf1oB1mqYU03yFKd
         5/2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108535; x=1796713335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vp5HlGmvBTQ/bzwmlO49JMpTH1T5VaaOt1Nk/c2ChfY=;
        b=jcYgticTx8lNz6A225Vf0nU7uRN55cE+JZhaK5cAY2LwrPHYnYJwO0JW32tEAhrt+b
         N6Slw59laYGFA7lbhFpx0EeEMo2qzFzeTwWIS6xdciRekQ+L2CXi0JwCG6a1rPwtnfs8
         hN9HG52BATQtODTvMRIxdgMyNPhlcyrw44xd+UJQ15Jt2eUMMG5xxQMuNuxmGyC4c1LD
         TLq8m5R5qoXImurMM9CfHg0/rDfX3xw8inoi/56BhpeUoNGLvk1kyGMpsovL6pATpp3d
         KGVRilxFVWB0u9/r2nuJnKi3nmiUEMq+Dw3CJEt+JM2gUF3MWjHF7f3Kpa7hv3goy2R5
         0vSg==
X-Forwarded-Encrypted: i=1; AL+hErHcMHpGeM1lH8cKkSfCHnLK4ZFsknH3vlBv8hRRo8OJB0l4OuPQH2YOEJg2aYfRe1anskiWOY/5jw3slng=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ooychHBF+GfNsPmgsdVnIZUfzwy0/Gml20Ai7dgXpzXzyah5m
	phNGDVNMDOY7hka4f21LJekWlyW+kEkPgUbDWF7Ku9TqXnCEqSpF+NPY4yud8HVGCpnTaxUDt29
	N5AZg+hTAoXoAmkxB9sF7skNobuSKU84DKXn4HDZxScrdFGJSfGAUceje+jeWCZSt7o8=
X-Gm-Gg: AZFdTZdAIfZRYJ0WgeH27/+4vkSV525BqVqCekUwQyrueW/jI37GjyhrC57Y5gslhZY
	Olu57ShPboWILcOVDjyLMI5mXe+YcsXU4+b1kpT6W3CylIgsynyGBKiDBMa5NfsKaNyADEaVg/A
	6PyfDvFOLAiCBJ/M+zD44B/pHkUaDLZUFBgbbhryiSEB+KogTYS1rX9D4nmIz7NydUq2w8JFDEP
	UgHkc0nJRYXdaUCjzZwkIPaKjjma1MxH5zYi4SGxbv4h+if1LYkiP/wBJ7nY5b4zleVF6WZzz/d
	PXqpN6kR+CKZ1IVyGBGbCvXsmyGUuR6//5sIFmreUS9Uc2r4WxCsMesFHNx6XCv58sGMiuAfwia
	e9CmkpX22jmLzpM7oLfw8oiCWKGLyBzJgktwXgkp6GM+xKyRyAcVOn8yI+o+0EAILU4ycmivT2q
	RiGft76o0x8WRVKloBtsXXrVK0FaeXwsNX
X-Received: by 2002:a17:903:3886:b0:2e9:723a:cf30 with SMTP id d9443c01a7336-2f03f0c190fmr351871105ad.2.1796108535050;
        Mon, 30 Nov 2026 23:02:15 -0800 (PST)
X-Received: by 2002:a17:903:3886:b0:2e9:723a:cf30 with SMTP id d9443c01a7336-2f03f0c190fmr351870805ad.2.1796108534491;
        Mon, 30 Nov 2026 23:02:14 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:14 -0800 (PST)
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
Subject: [PATCH v2 3/8] remoteproc: qcom: sysmon: Suppress notify between cluster siblings
Date: Tue,  1 Dec 2026 15:01:32 +0800
Message-ID: <20261201070137.360878-4-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX31tM4e/Q3rAs
 55YFipzrtxdhDsA3s6LtAzaIQOhnF5oX3+SML+6TungjE102DKhWKiFK4jxA/SQzR9jc6+uMgnu
 WaRaQ7RHLJsWmxIaOakk2q8uEBlHSFTTi36dsZy24N1xTNYbrxJJgp4QNHxuTvftSRJlz/Lb0oN
 aQwiEmhM/UOY6UZz6EqPTNkrbx0QokLBuQuBHywZwy4JGzareWDfEI14gV7OoC0jpJHqUllsMPF
 RyU8Pjfa3YpA0JOLkJk+cND2CzXT7LYIzYUMed35+n/IC194CF7PvJf9bIpYTYaBSPr1OhmPtVQ
 sqK6cNgp0qdCcBM1Dy0e+U6edd9vzTfRXJyPF7qTDnbnjQoZ52TVmbf+xSTB5AuP00sORDi2cm7
 1BhHNwLxIgvUtV8meChb+1crWCkY66F9DGgTuAqeugnBKcRp2Q4endHevpmclcJo9V/v3eb7X9U
 5avy1HejOMCtGiMZFXA==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0e70f8 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=46UpQkN11jhVck1dH3YA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfXxE57IO0MTfXA
 EM3m6gliUg/X+VXY3FEBwkK509ylYNAZBtv1jLbJt2LBAe1CTGkpqvb82+a0Fc+G/gQVWpaw5eq
 UShiym2aWba0XiYMZ4yT9/RNm+rJa9k=
X-Proofpoint-GUID: KOnT_OlwKlxlYz-eqwDj0TdY1p-KLHj6
X-Proofpoint-ORIG-GUID: KOnT_OlwKlxlYz-eqwDj0TdY1p-KLHj6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010027

Firmware on clustered remote processors (e.g. Nord's HPASS ADSP0/1/2)
cannot handle the SSCTL peer-shutdown notification sysmon sends
whenever a sibling in the same cluster starts or stops, and the QMI
request instead times out.

Skip sysmon_notify() when the notifying and the notified instance share
the cluster identifier their owning rproc driver put in rproc->cluster.
The suppression is done on the receiving side, so that a cluster member
keeps notifying, and being notified by, remote processors outside its
cluster. Instances whose rproc has no cluster set are completely
unaffected.

sysmon_start() also bypasses the notifier chain: once an instance is up,
it walks sysmon_list and sends the newly started remote processor the
state of every other instance that is already running. Apply the same
check there, so that a member started after its siblings, as dependent
members always are, isn't told about them either.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_sysmon.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/remoteproc/qcom_sysmon.c b/drivers/remoteproc/qcom_sysmon.c
index 61e1038328e8..fb6e741fe47c 100644
--- a/drivers/remoteproc/qcom_sysmon.c
+++ b/drivers/remoteproc/qcom_sysmon.c
@@ -67,6 +67,7 @@ static const char * const sysmon_state_string[] = {
 struct sysmon_event {
 	const char *subsys_name;
 	u32 ssr_event;
+	void *cluster;
 };
 
 static DEFINE_MUTEX(sysmon_lock);
@@ -473,7 +474,8 @@ static int sysmon_prepare(struct rproc_subdev *subdev)
 						  subdev);
 	struct sysmon_event event = {
 		.subsys_name = sysmon->name,
-		.ssr_event = SSCTL_SSR_EVENT_BEFORE_POWERUP
+		.ssr_event = SSCTL_SSR_EVENT_BEFORE_POWERUP,
+		.cluster = sysmon->rproc->cluster,
 	};
 
 	mutex_lock(&sysmon->state_lock);
@@ -500,7 +502,8 @@ static int sysmon_start(struct rproc_subdev *subdev)
 	struct qcom_sysmon *target;
 	struct sysmon_event event = {
 		.subsys_name = sysmon->name,
-		.ssr_event = SSCTL_SSR_EVENT_AFTER_POWERUP
+		.ssr_event = SSCTL_SSR_EVENT_AFTER_POWERUP,
+		.cluster = sysmon->rproc->cluster,
 	};
 
 	reinit_completion(&sysmon->ssctl_comp);
@@ -511,6 +514,11 @@ static int sysmon_start(struct rproc_subdev *subdev)
 
 	mutex_lock(&sysmon_lock);
 	list_for_each_entry(target, &sysmon_list, node) {
+		/* As in sysmon_notify(), don't tell cluster siblings about each other */
+		if (sysmon->rproc->cluster &&
+		    sysmon->rproc->cluster == target->rproc->cluster)
+			continue;
+
 		mutex_lock(&target->state_lock);
 		if (target == sysmon || target->state != SSCTL_SSR_EVENT_AFTER_POWERUP) {
 			mutex_unlock(&target->state_lock);
@@ -536,7 +544,8 @@ static void sysmon_stop(struct rproc_subdev *subdev, bool crashed)
 	struct qcom_sysmon *sysmon = container_of(subdev, struct qcom_sysmon, subdev);
 	struct sysmon_event event = {
 		.subsys_name = sysmon->name,
-		.ssr_event = SSCTL_SSR_EVENT_BEFORE_SHUTDOWN
+		.ssr_event = SSCTL_SSR_EVENT_BEFORE_SHUTDOWN,
+		.cluster = sysmon->rproc->cluster,
 	};
 
 	sysmon->shutdown_acked = false;
@@ -567,7 +576,8 @@ static void sysmon_unprepare(struct rproc_subdev *subdev)
 						  subdev);
 	struct sysmon_event event = {
 		.subsys_name = sysmon->name,
-		.ssr_event = SSCTL_SSR_EVENT_AFTER_SHUTDOWN
+		.ssr_event = SSCTL_SSR_EVENT_AFTER_SHUTDOWN,
+		.cluster = sysmon->rproc->cluster,
 	};
 
 	mutex_lock(&sysmon->state_lock);
@@ -588,6 +598,11 @@ static int sysmon_notify(struct notifier_block *nb, unsigned long event,
 	struct qcom_sysmon *sysmon = container_of(nb, struct qcom_sysmon, nb);
 	struct sysmon_event *sysmon_event = data;
 
+	/* Cluster siblings' firmware can't handle peer SSR notify; skip it */
+	if (sysmon->rproc->cluster &&
+	    sysmon->rproc->cluster == sysmon_event->cluster)
+		return NOTIFY_DONE;
+
 	/* Skip non-running rprocs and the originating instance */
 	if (sysmon->state != SSCTL_SSR_EVENT_AFTER_POWERUP ||
 	    !strcmp(sysmon_event->subsys_name, sysmon->name)) {
-- 
2.43.0

