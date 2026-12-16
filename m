Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429493;
	b=b4TYCi8+eDID4o5jShm7cPRFPRwHScUuuY2tsdOGDg569IZzLSq87NkbHZJ+mqg2hggO
	 1x2bfElgALZDZsNXszAtH+VH6lidUdAZRabAXS/hTJr3JKMYr3i9rgyA7ZJaDTDBzeYQn
	 xFgHq/UXG/v1F6g48c1XNxmnMzKrigFZcjd0ydJMpbl/8KbbsML0xKo4TpxjPWkWqf1sX
	 afPfsBi6LaRazB70IsNlWA4jVafDVVOVnN8aGGFLHgX2ZHfmJwQQDBLFaFIWcfkmT/sP+
	 TmqVamVKXiMwCz/3ezRq+WKrFEf40Lpdgb6IY71BEtFXZhfWOPByxWUbIUOIS2Bgx2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429493;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=43hGFrQ6DpZFqEpLbVET407TvabyliOXugiwREWdjTw=;
	b=ipk9qpG0GFiwOIBT3AnvlmPivwxSRuvd+1v6CP9Y8+6RN48p4ePo6PUszHIyenupb3hh
	 5b68orcw4KWmkKOlculpb3ENqS74ieNFToCNXTwW4c0J8gQMKXYozc0h8ULG+WULwDHKD
	 zFLx0lrWSGpv5g7f8QXLdZmJoCV46mqUWz7AdJQkgoE9Qr8oHyTTGuxlZsGW75qvYWfg3
	 0RRtGo39BRnDV14Wy65jh6yX17jj1YfeyoX5ujm/lbb7EMFIfOyMHr3dqzmGdPSdrDkli
	 UnWs3iQfWDanosK4TQT4QghYeIxAkOIH/EAZY/Gp54/OXK0A1webRog4R98Mu6JMFiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QApWZgfx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="IZcE/+wX";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3037606A338
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3037606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QApWZgfx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZcE/+wX
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb7lm3380545
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:58:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=43hGFrQ6DpZFqEpLbVET407TvabyliOXugi
	wREWdjTw=; b=QApWZgfxmfOiRE4yiKXMa7BssKHSM03199wmi40aDPeYLrgmOwN
	LLKDEJHmQUwThFszyn6jpHzrrYq4PDlPzNxfLfsndbODMdvFaJ0SnGOt6zesJYg2
	FGSrD3rAtRoiFfe9EYNK++vBwf1/LfniHytNp6rDC2aFVNnJooKHxPhDJUQNv+3t
	s5ckpB3Col0ZN9bBpuhDcFWmDxEZ3BX+Js9sDiT3+Pseqzho/SGA7TpXEjFYwJkj
	J3IIVPSbbjnnkodv1t8NBOsqffikzcsWq2vg26XXizDTy0KlHHJ3fG1WdZN3roEg
	NqHqtZeg/YBj0fYnP67t/xi3orHJ1HBqovQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9d8s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:58:11 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b620482f7dso22899c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429491; x=1798034291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=43hGFrQ6DpZFqEpLbVET407TvabyliOXugiwREWdjTw=;
        b=IZcE/+wX0eHwun9nBz0ifgvV+qyvx9gk7nbZc9nbEANsasepmA0yKOrRq66TJA9A65
         S3hCCF7t0Z5touZOWTCPeBn8p2+IkmFfqzoyMj8h2U64/k8HNnUqJWct9YijJ5I6Szis
         2VmYEyGz/Qk/BucfxE6A5CUD2VdYZ4NLGp6a1zDSeUPneBKm/ctYmNfuM3OHH0RghesA
         AW54xMWpV7Tg7LSsD4X5ueORC3OL/Kuj3XNI+Pp+2tjtrdo/YnU0ONWiT8V1Jv9gvExQ
         YyhTy8/f1xbaoTus7KYCOgq1rTdmSUw3J2JX2ykPxDzJExo8kaVeyoEmQj3MXmqa0Qh8
         1JYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429491; x=1798034291;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=43hGFrQ6DpZFqEpLbVET407TvabyliOXugiwREWdjTw=;
        b=BmX5cc9dw5r/IDPyzawYaBFP4MKD3LZBbKgBmGn3tAiiU8sljcT/zN1p9aWcWCVMGL
         89jp6LcFjwCxrCh9PQtE8qQiC0xz/qVMrH3kO697cZDg+LdY++vJzq2ywM4HPFSuhG2z
         Qeet3c8rXh0iSHKuNF2/93ggakGAVcDULxs/YwIYKS/ozdUm++UuSSUbXUmYAphvRDIR
         2JDObMXITkPAKzWlxHlofp94h/nFlZujIpg/FU3aZGmgWWzOxE+uQueq5uWvsJDdh259
         nTGjvRqVrWydF98EqsjjzOzuN0OyOuETulYwFwQfH3WaQ6NTFSzad9d4s+ZBVZeajWUf
         Fjpg==
X-Forwarded-Encrypted: i=1; AL+hErEqbE6k0x/WDvNcxvHCYIFT/vFcmZugpKh+d000VflM8W1jB5BP79LIpZ+E9c3wfEeCG6g0uYFjymsC198=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0F3Q5GquUl4Gjw+YjEyP1DYSQJKLrBrkA4I6uTSfOCoUzOrQc
	hisedmuyZa9RThWv4fVyQIx8ibSOJvVJ163SH0TRN2PnLA+khvzmK36UWlDgBLHqPSEtDhACaad
	6iat7zRS64Ks6nRK86DO4slanCkwZUTMw+NDFRb5hUTf0G9Qvqvqij4O8QVWEsfDeu7k=
X-Gm-Gg: AZFdTZeLf7EsJbD0sGixTTTPdYIubcsAtT6qjE26E004jsRlkIg++nbVBK+OvM6VM6V
	Pw/kkEwwdeMSYZAaihInI5m1qINFLq9EXF6vhKWiuZCsmss9pEygkKEtKzFqy+5jQ0+RbrmdF6n
	E1wYqMm5jHt4t8crOPvirrVN9qFko8KJB8dls+ihcREqEWDweIZQp5kBcvYftcvlcN2/g9+JJjc
	x+GuQD9Pncypp9MQ3NPUbLAnIyR9w5BMAJvLWisJ6LLMdjyvu3DKFGhp8l1P0d3KLkSIA/Ohgop
	fGbL8dtSv6P+qTH+rVjnLlR2Qqt5TReGDSgB5fuiHd0U/4NdcXGvEoIoB4y1hPEytbfXme6Kbd/
	Pg4lV7tQFh2v2RKuQRS4C2X1nSfPl9RhfUUje2yizLamoOzmoJHuCRpaxpslrccsNG3czd8Dxyw
	7y2SRVDCbfjfOLLJewdR4YffxKWMNtgu9cr1sZullDFHo=
X-Received: by 2002:a05:701a:cc4d:20b0:1b5:1a15:5d18 with SMTP id a92af1059eb24-1bad1f3e45dmr45459c88.14.1797429491062;
        Wed, 16 Dec 2026 05:58:11 -0800 (PST)
X-Received: by 2002:a05:701a:cc4d:20b0:1b5:1a15:5d18 with SMTP id a92af1059eb24-1bad1f3e45dmr45421c88.14.1797429490277;
        Wed, 16 Dec 2026 05:58:10 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm10978103c88.2.2026.12.16.05.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:09 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] soundwire: qcom: Stop accessing the controller while the audio DSP is down
Date: Wed, 16 Dec 2026 21:58:02 +0800
Message-ID: <20261216135802.243329-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b2298f4 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=dvXjZY3JtQTGjwqSai0A:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: t6cEqVP3w9AjoB0o8_883UTKYpGaD1iX
X-Proofpoint-GUID: t6cEqVP3w9AjoB0o8_883UTKYpGaD1iX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX6farD1IlVig6
 NZx+VLwhD/dPjudvi5WWj8nI7HHc5m8GbKzuW6bT28Z0qb936+YFJ1mVKvrX/2H3YFmUGU4g6Zf
 jHnDyATDVeZ/zwPD+uZUYqLPf9f27Sg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX+VsUrA6CNe2N
 abOVljRL+CIrSYmSECIjgIhJFHw0ygbh+NQFKTslODKFPtVCAGFUCLt0Tmz6LV1FfC/QE2pZXnQ
 EugPbRw4fAPk8Vi4nsHFKCbN71lS6wOmADeDsQaTL51FPjiTE6zWPuIKNihF/9prLXAbyHg7VMC
 8kjV7S1VpNaaxvQq0ue1TyqDvNZ+T+FK0Qb8Y1DIRbvdkgoJXpMu20+wCp+2J4RM0/dha1I/REa
 Uys7s97fgfT2ulna4cZA0SgMLtbnpuh/Ys6zvm4365wfNzJhe1YgygkgqR1lWx1tsSCkClUtnSB
 Rj9OefCiJgIOi6l8NS6tc3egSU9bmIirrHUYhy0eqVwjr1jkAU1dvvavFy3+sL/9/1cJm+AyvqH
 Vewtpliycqnd08wneuqk5doEnRAZ/RwhKdvI5b795LI88poSkIukwleIAYsTS5+2VNJQ6PmHSgJ
 PiMlahV+CBWmXWTiWzg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

The SoundWire controllers in the LPASS can't be accessed while the
audio DSP is down. On the Lenovo Yoga Slim 7x, stopping the ADSP
through the remoteproc sysfs interface while audio is playing triggers
a hard reset of the machine about 10 seconds later, when the controller
runtime suspends and reads its command FIFO status. Stopping the ADSP
while audio is idle is fine, as nothing accesses the controllers then.

A controller that is active across the restart also never recovers its
link: it isn't resumed afterwards, so nothing resets it, and all its
transfers fail.

Register for the LPASS SSR notifications. Before the DSP shuts down,
while it is still running, stop accessing the controller and take a
runtime PM reference so that it doesn't suspend. If it is active, also
disable its interrupt and turn off hclk then. Once the DSP is up again,
suspend the controller without accessing it. Its next resume enables
hclk, which fails until the LPASS clock votes are restored, then marks
the peripherals unattached, since they lost sync with the bus or were
reset with it, and resets and enumerates the bus.

Also fail the resume when hclk can't be enabled, instead of accessing a
controller that has no clock.

The SSR notifier is provided by QCOM_RPROC_COMMON, so depend on it
when it is enabled.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/soundwire/Kconfig |   1 +
 drivers/soundwire/qcom.c  | 164 +++++++++++++++++++++++++++++++++++++-
 2 files changed, 162 insertions(+), 3 deletions(-)

diff --git a/drivers/soundwire/Kconfig b/drivers/soundwire/Kconfig
index 196a7daaabdb..96d6a393a7c0 100644
--- a/drivers/soundwire/Kconfig
+++ b/drivers/soundwire/Kconfig
@@ -51,6 +51,7 @@ config SOUNDWIRE_QCOM
 	tristate "Qualcomm SoundWire Master driver"
 	imply SLIMBUS
 	depends on SND_SOC
+	depends on QCOM_RPROC_COMMON || !QCOM_RPROC_COMMON
 	help
 	  SoundWire Qualcomm Master driver.
 	  If you have an Qualcomm platform which has a SoundWire Master then
diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index c57e6bec30d9..e897c9cf7814 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -16,6 +16,7 @@
 #include <linux/reset.h>
 #include <linux/slab.h>
 #include <linux/pm_wakeirq.h>
+#include <linux/remoteproc/qcom_rproc.h>
 #include <linux/slimbus.h>
 #include <linux/soundwire/sdw.h>
 #include <linux/soundwire/sdw_registers.h>
@@ -253,6 +254,16 @@ struct qcom_swrm_ctrl {
 	u32 slave_status;
 	u32 wr_fifo_depth;
 	bool clock_stop_not_supported;
+	/* The audio DSP is down: an access to the controller resets the SoC */
+	bool dsp_down;
+	/* The audio DSP restarted: reset and enumerate the bus on resume */
+	bool dsp_restarted;
+	/* Runtime PM reference held while the audio DSP is down */
+	bool dsp_down_pm_ref;
+	/* hclk and the IRQ were released while active, before the DSP stopped */
+	bool hclk_released;
+	struct notifier_block ssr_nb;
+	void *ssr_cookie;
 	bool sleep_forced;
 	/* Per-Slave SCP_ADDRPAGE1/2 shadow; -1 = unknown. */
 	s16 page1_cache[SDW_MAX_DEVICES + 1];
@@ -451,9 +462,18 @@ static int qcom_swrm_ahb_reg_write(struct qcom_swrm_ctrl *ctrl,
 	return SDW_CMD_OK;
 }
 
+/*
+ * The controller sits in the LPASS, which is unclocked while the audio DSP is
+ * down. Accessing it then resets the SoC, so don't.
+ */
 static int qcom_swrm_cpu_reg_read(struct qcom_swrm_ctrl *ctrl, int reg,
 				  u32 *val)
 {
+	if (READ_ONCE(ctrl->dsp_down)) {
+		*val = 0;
+		return SDW_CMD_FAIL;
+	}
+
 	*val = readl(ctrl->mmio + reg);
 	return SDW_CMD_OK;
 }
@@ -461,6 +481,9 @@ static int qcom_swrm_cpu_reg_read(struct qcom_swrm_ctrl *ctrl, int reg,
 static int qcom_swrm_cpu_reg_write(struct qcom_swrm_ctrl *ctrl, int reg,
 				   int val)
 {
+	if (READ_ONCE(ctrl->dsp_down))
+		return SDW_CMD_FAIL;
+
 	writel(val, ctrl->mmio + reg);
 	return SDW_CMD_OK;
 }
@@ -1862,6 +1885,69 @@ static int qcom_swrm_multi_master_setup(struct qcom_swrm_ctrl *ctrl)
 	return ret;
 }
 
+/*
+ * The audio DSP owns the LPASS clocks, so the controller can't be accessed
+ * from when the DSP starts going down until the clock votes are restored
+ * after it is back, which is later than QCOM_SSR_AFTER_POWERUP. Keep the
+ * controller from suspending meanwhile, as suspending accesses it, and reset
+ * the bus on the next resume, whose clock enable only succeeds once the votes
+ * are back.
+ */
+static int qcom_swrm_ssr_notify(struct notifier_block *nb,
+				unsigned long action, void *data)
+{
+	struct qcom_swrm_ctrl *ctrl = container_of(nb, struct qcom_swrm_ctrl,
+						   ssr_nb);
+
+	switch (action) {
+	case QCOM_SSR_BEFORE_SHUTDOWN:
+		if (ctrl->dsp_down_pm_ref)
+			break;
+
+		/* No transfer in flight from here on */
+		mutex_lock(&ctrl->bus.msg_lock);
+		WRITE_ONCE(ctrl->dsp_restarted, true);
+		WRITE_ONCE(ctrl->dsp_down, true);
+		mutex_unlock(&ctrl->bus.msg_lock);
+
+		if (pm_runtime_get_if_active(ctrl->dev) > 0) {
+			/*
+			 * The DSP is still running, so hclk can still be
+			 * turned off. Do it now, so that resuming after the
+			 * restart can only enable it, and access the
+			 * controller, once the LPASS clocks are back.
+			 */
+			disable_irq(ctrl->irq);
+			clk_disable_unprepare(ctrl->hclk);
+			ctrl->hclk_released = true;
+		} else {
+			pm_runtime_get_noresume(ctrl->dev);
+		}
+		ctrl->dsp_down_pm_ref = true;
+		dev_dbg(ctrl->dev, "audio DSP going down, controller disabled%s\n",
+			ctrl->hclk_released ? " while active" : "");
+		break;
+	case QCOM_SSR_AFTER_POWERUP:
+		if (!ctrl->dsp_down_pm_ref)
+			break;
+
+		ctrl->dsp_down_pm_ref = false;
+		pm_runtime_mark_last_busy(ctrl->dev);
+		/*
+		 * Suspend now, without accessing the controller, so that the
+		 * next user resumes it and resets the bus. If a peripheral is
+		 * still active, suspend once it isn't.
+		 */
+		if (pm_runtime_put_sync_suspend(ctrl->dev) < 0)
+			pm_request_autosuspend(ctrl->dev);
+		break;
+	default:
+		break;
+	}
+
+	return NOTIFY_OK;
+}
+
 static int qcom_swrm_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -2051,6 +2137,18 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 	pm_runtime_set_active(dev);
 	pm_runtime_enable(dev);
 
+	/* Only an MMIO controller is in the LPASS */
+	if (ctrl->mmio) {
+		ctrl->ssr_nb.notifier_call = qcom_swrm_ssr_notify;
+		ctrl->ssr_cookie = qcom_register_ssr_notifier("lpass",
+							      &ctrl->ssr_nb);
+		if (IS_ERR(ctrl->ssr_cookie)) {
+			dev_warn(dev, "failed to register for audio DSP restarts: %ld\n",
+				 PTR_ERR(ctrl->ssr_cookie));
+			ctrl->ssr_cookie = NULL;
+		}
+	}
+
 #ifdef CONFIG_DEBUG_FS
 	ctrl->debugfs = debugfs_create_dir("qualcomm-sdw", ctrl->bus.debugfs);
 	debugfs_create_file("qualcomm-registers", 0400, ctrl->debugfs, ctrl,
@@ -2082,6 +2180,9 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(&pdev->dev);
 
+	if (ctrl->ssr_cookie)
+		qcom_unregister_ssr_notifier(ctrl->ssr_cookie, &ctrl->ssr_nb);
+
 	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT) {
 		pm_runtime_disable(&pdev->dev);
 		if (!pm_runtime_status_suspended(&pdev->dev))
@@ -2161,15 +2262,53 @@ static int swrm_runtime_resume(struct device *dev)
 	int ret;
 
 	/* no bus of its own; the primary restarts the link */
-	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT)
-		return clk_prepare_enable(ctrl->hclk);
+	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT) {
+		ret = clk_prepare_enable(ctrl->hclk);
+		if (!ret) {
+			WRITE_ONCE(ctrl->dsp_restarted, false);
+			WRITE_ONCE(ctrl->dsp_down, false);
+		}
+		return ret;
+	}
 
 	if (ctrl->wake_irq > 0)
 		qcom_swrm_mask_wake_irq(ctrl);
 
-	clk_prepare_enable(ctrl->hclk);
+	/*
+	 * hclk can't be enabled without the LPASS clock votes, e.g. while the
+	 * audio DSP is down, and the controller can't be accessed without it.
+	 */
+	ret = clk_prepare_enable(ctrl->hclk);
+	if (ret) {
+		dev_err_ratelimited(dev, "failed to enable hclk: %d\n", ret);
+		if (ctrl->wake_irq > 0)
+			qcom_swrm_unmask_wake_irq(ctrl);
+		return ret;
+	}
 	enable_irq(ctrl->irq);
 
+	if (READ_ONCE(ctrl->dsp_restarted)) {
+		WRITE_ONCE(ctrl->dsp_restarted, false);
+		WRITE_ONCE(ctrl->dsp_down, false);
+		dev_dbg(dev, "audio DSP restarted, resetting the bus\n");
+
+		/* The peripherals lost sync with the bus, or were reset with it */
+		sdw_clear_slave_status(&ctrl->bus,
+				       SDW_UNATTACH_REQUEST_MASTER_RESET);
+		reset_control_reset(ctrl->audio_cgcr);
+		swrm_restart_link(ctrl);
+
+		/* swrm_restart_link() only enumerates without clock stop */
+		if (!ctrl->clock_stop_not_supported) {
+			wait_for_completion_timeout(&ctrl->enumeration,
+						    msecs_to_jiffies(TIMEOUT_MS));
+			qcom_swrm_get_device_status(ctrl);
+			sdw_handle_slave_status(&ctrl->bus, ctrl->status);
+		}
+
+		return 0;
+	}
+
 	if (ctrl->clock_stop_not_supported) {
 		swrm_restart_link(ctrl);
 	} else {
@@ -2265,6 +2404,25 @@ static int swrm_runtime_suspend(struct device *dev)
 		return 0;
 	}
 
+	/*
+	 * After an audio DSP restart, the bus can't stop its clock and is
+	 * reset on resume anyway. Failing the suspend would leave the
+	 * controller active for good.
+	 */
+	if (READ_ONCE(ctrl->dsp_restarted)) {
+		if (ctrl->hclk_released) {
+			/* Released before the DSP stopped */
+			ctrl->hclk_released = false;
+		} else {
+			disable_irq(ctrl->irq);
+			clk_disable_unprepare(ctrl->hclk);
+		}
+		if (ctrl->wake_irq > 0)
+			qcom_swrm_unmask_wake_irq(ctrl);
+		dev_dbg(dev, "suspended after audio DSP restart\n");
+		return 0;
+	}
+
 	swrm_wait_for_wr_fifo_done(ctrl);
 	if (!ctrl->clock_stop_not_supported) {
 		/* Mask bus clash interrupt */
-- 
2.47.3

