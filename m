Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383904;
	b=HQ0d1qvaYRGBD3qDAiYOQqWooKRT0MF+JyfXLdluFF/n463/IrMam/vK9NFvJkGuKk4F
	 i6yhe+58rcWfNNOqVmNf6kqi/MnbmsSTkilt+IJd2d8QFnPvfHTGpq9SWj2jsak+wPT0b
	 /Gw8JoZM7abXMIQ9TVvPmFIw6vjM17fc8LdHGRXj7uJSZoo0ODzWXX26J9LcfeMZTcb0o
	 CBFbc5R5VSQrXQz6V495DR2xmHJFwSgx/DGRlJxmGvTj7EUbIW4Yew51GqEe3/5sCQtPw
	 NVTJtVsW7W9SnUb6ki88511Pr7TxgUIv506Wj9MJTo25AjJcqdDqGNDJplqQZee3XJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fd7VeBZCLob3XHMFvUE5N1R1JWA5gAQrQh36FYYTaBU=;
	b=DFSFQCL6ar3DHIKqAQt/95DRlePtUqK7mLEErniMHaGB32q/HsocMtWT11gZyqL90zl9
	 HX4FBkPtdybM4LlgyCXwYRDJUj5lLbe6sNO5wqA6qXJgTZeQVY2oskUR/Hd+Q5icmlcmK
	 CrYhfTcF9Qsv+tieUiKgm2EY6NpBIxSAz67D6uU5ExCOKUda43o/xy1rb+O4t9NjpMwjV
	 LXgIAPaPcRFL6l3OZJS1lyC6HYPMLYPPgYIhYOR5HEHihRLDEHn9OiNEbP55GaFgjnVoA
	 8VAw0u9ieukO+Tdcvs9vKV3GtGFZB1X2yyqPGnpD/q0paPR5HTZzA7ODelhTolMpjOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNkWPiBT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TJuWUa+4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE7660A5BD4
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE7660A5BD4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNkWPiBT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TJuWUa+4
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIOgG3558003
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 11:31:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Fd7VeBZCLob
	3XHMFvUE5N1R1JWA5gAQrQh36FYYTaBU=; b=mNkWPiBTPrb3RNYrL1aKKYwryqS
	JiT1TmEDRMC4L3QE2537gcCTQnWRIEy2hhTA21QvDS73RtsnV7jEYoJyo7DGh5Fi
	NnYkAiEHy0JaVAaftWvY2TQw5n4IAYcYriNg4Y5jgQaWit0UefD751YFvngETJTW
	rv+pOEOYAgyH81NU7ho+pKUquQt9CH4rBYCgqH8HE8fBFqMIHkr1BI2Pgv0lIcIn
	9o7CMhWQexstvILPHQFRo+jOpmRbctrzAGXhcKoBJkzjqnNyyO+nDuldEir4gvbn
	9UvpL6yx6Ihhad6Krru/acqueok71u3j3CMe43foa+vpaC9pvt8trJbpgUg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s14d2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:31:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9496ff065bcso82939685a.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383903; x=1796988703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fd7VeBZCLob3XHMFvUE5N1R1JWA5gAQrQh36FYYTaBU=;
        b=TJuWUa+4/zVbtCM+RWtD4I5RRogG8Nnf+gXXTX3T8I5WshFCX/myTidr+V+dwLsbW4
         X4XsLH20u6xe8jGxeVoj/SLSFw2d7IMOrTRKny/vJC7nylcyM7yEqqcMkjLFoLQKplv7
         V2lyXMwm8B5AAQdlunRsYfT0WfFGDL2zxXYMIaMEozahBfdbD2GurWac//xfB45B8jQL
         bNz8HnD9T23q4ztFnlH11ddjls4GU+nsLMfxUtEXhqDoGjw5byzvuMh1U6He+pv4fPDC
         KT84d9R/VANcBGKM2eU90bAvP5UkTrSskq7Zk0NvYnpniTqVPMUx6BbHnPlSd/dqQVvy
         MT9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383903; x=1796988703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fd7VeBZCLob3XHMFvUE5N1R1JWA5gAQrQh36FYYTaBU=;
        b=142h/DsWKmRSFEEdJYVfOkqkmfTtHKT4yNLTH9sceKN1gSZGDKUajSFTzbNmA4dM0m
         az/Er4LzKGYgZzRAGD8OYwB/hzgM+XwHEWpt2yw/yUfxdi1OfSszuM6Ze5ck6tp2e15M
         V6OhxKSlJTKB7qKanzhAvChH4HIh4SITkC7HSDb468ZgD6uvo12Mah2WtpdZ/jCATuT8
         fhu98jjc57d4D0m0D7PSYCzNmksmTZIVZo2u1EdwE0cMSwFBmKm04XiGuTogP7bOXGqa
         x+GCO7DRSHlQHQolOcLPj33p6ugWtfHMMbCuaaOA5bLdOBfJOF8O/iXmN092xUjTfEnU
         VEmA==
X-Forwarded-Encrypted: i=1; AL+hErHXgYTSojdNm9QciYaOjmzQPWvFoizzoqJgtWr8PNyNZPXOGuZPGbxzBx793MLwuSyvvXiWWEP4Bn+ab3M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5vOu/Vv8M/PcRF64mas6vucaKpBexmp3dVWjfCsCxis5LDURM
	iEUiDoKnTDdyR67MrNiQD4tLqKWCd/32NIRtEX/kyJknHb9ncqyX6phaObbKby/F4Ek3oJXDAvr
	rXl+JmaXxEEN8bsvgkjKoQ5faIiXpFuQiOXHHpT08wmRn3cdyeXa+Hms8DdxKEim2iGE=
X-Gm-Gg: AZFdTZcMfDyGOMKGUBlOIz455J9qJMDEYAJKw8rBXT/+MtDfCzZNoY+BNaHHyqVIWex
	KN1/eQQCS4xAWGdLNNGWGO0nMyw0aY1FpzCtSueUPGsS21EKKUHebGwJm9CLq4M8kcrPyilFOKp
	XuCQnXy0mtZ3aDiNRuQiKdfHCvnp9n4eDOzfJEXSrMDt9E4ix6vZTuS6BDvL+TWVvH0XBSgyqnm
	DxwQ+bttIaHdam0yd1IlzU9wABvk7e2d5xjBcXPbZ3oMTSSIDV1l6teE+M+k6wOoVi999/S1Cdz
	ZOYO9tytkDUe2sE1hpbtfuZCM2aBCevOpTimbndi8PNdJ0vmoWkH4Bh+Pco2vRmcXcvymO/TRLJ
	DWQ3ntJlh4UA+DjolLqkEaaRUKxfBH5BAHnSl/R5RB4+h99G4/a9jbj2ArmYHSZ6e
X-Received: by 2002:a05:620a:6487:b0:949:6e15:e1d4 with SMTP id af79cd13be357-94a82dfd355mr215852185a.56.1796383902652;
        Fri, 04 Dec 2026 03:31:42 -0800 (PST)
X-Received: by 2002:a05:620a:6487:b0:949:6e15:e1d4 with SMTP id af79cd13be357-94a82dfd355mr215845385a.56.1796383901925;
        Fri, 04 Dec 2026 03:31:41 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:41 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 13/24] ASoC: qcom: audioreach: add speaker protection calibration trigger infrastructure
Date: Fri,  4 Dec 2026 11:30:49 +0000
Message-ID: <20261204113101.1141644-14-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX582NHDEzh5Q4
 YH7dkhUwuztb/cqqxJ44ipmH7CtN/NJcl1188rTYYb6tOmihNz+Nq8nz7p1ZZsDamjawEyV3CK+
 CouVnbKuS70PE65PK1FoKcdUs/q3ww/Lr1+G9MRHQ41vuo8hvfV3oR3JRJ+FopkpbHRWcLdVn45
 11JnEuMVcQIVEb2Ollk7uIHp6arN4XRewir9tD2Ahnyd3TdS0uUkpT4RbDCLYBobm+E73o2nXPo
 228CBqAnzNoe0SdjVRcVMmvvycbe5nnc2EBqggLFFx/A5raBeM8xji6Dkgu28SYs0F7ypVX3kmr
 r/QDrdLvdo/DEGcKCcIMvRmQBe49uLyJhxEK5JBrzry2sSJSuIT6vFEz9cihP+F5clqYAitiLFX
 VEbZ3RIK4iJUB67vW6Vco1nIIUO5wPvMby98RB+3+QZLgMJeXIcJ9pRQdiIAU7aUmYVZWCi7i/6
 rlRAKx6JL19klmsRsCA==
X-Proofpoint-ORIG-GUID: ghppq0BKS7RmgI4m51IHPfJ4MO-AXMAs
X-Proofpoint-GUID: ghppq0BKS7RmgI4m51IHPfJ4MO-AXMAs
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b12a49f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=oKUF8eVsNXJyzI7buDYA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX1k2KuQ9wLVu0
 n4xqznzpPitUlMgWimWQTW9wkXqvfKX3j2pD0M1XFxSiDOIFvD8goUq1Uu6mKFkIx4CcNn9pqy/
 7aMrIJMmYoSUHNjtbU4qCxg22/MebsA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Introduce the speaker protection operation mode as an internal state
(default Normal) and a write-only edge trigger to start a calibration
run:

 - sp_operation_mode holds the current mode;
   audioreach_get_sp_operation_mode() exposes it as read-only status
   for userspace kcontrols.
 - audioreach_trigger_sp_calibration() flips Normal -> Calibration via
   cmpxchg, returning -EBUSY if a run is already in flight, and arms a
   60 s watchdog to bound the armed state.
 - On the DSP reporting terminal state for every speaker, the mode
   auto-returns to Normal and the watchdog is cancelled. The VI module
   path uses the current mode on the next configure.

The calibration run is edge-triggered rather than a user-visible mode
so a stale alsactl state file cannot flip the DSP into Calibration and
nothing can leave the system stuck there.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 91 ++++++++++++++++++++++++++-----
 sound/soc/qcom/qdsp6/audioreach.h |  3 +
 sound/soc/qcom/qdsp6/q6apm.c      |  2 +
 3 files changed, 82 insertions(+), 14 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index a187e0b13633..be37681f467f 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -5,6 +5,7 @@
 #include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
+#include <linux/workqueue.h>
 #include <sound/soc.h>
 #include <sound/soc-dai.h>
 #include <sound/pcm.h>
@@ -13,6 +14,8 @@
 #include "q6apm.h"
 #include "audioreach.h"
 
+static u32 sp_operation_mode;
+
 enum sp_vi_cali_state {
 	SP_VI_CALI_IDLE,	/* Not calibrating */
 	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
@@ -1456,6 +1459,65 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
 	return q6apm_send_cmd_sync(graph->apm, pkt, 0);
 }
 
+u32 audioreach_get_sp_operation_mode(void)
+{
+	return READ_ONCE(sp_operation_mode);
+}
+
+/*
+ * Calibration is edge-triggered rather than a user-visible mode. Guard
+ * against a trigger write while a run is still in flight, and bound the
+ * armed state with a watchdog so a trigger without a matching playback
+ * does not leave the system in Calibration forever.
+ */
+#define SP_CAL_WATCHDOG_SECS	60
+
+static void audioreach_sp_cal_watchdog_fn(struct work_struct *work);
+static DECLARE_DELAYED_WORK(sp_cal_watchdog, audioreach_sp_cal_watchdog_fn);
+
+static void audioreach_sp_disarm_vi(void)
+{
+	guard(mutex)(&sp_vi_r0_lock);
+	sp_vi_r0.armed = false;
+}
+
+static void audioreach_sp_cal_watchdog_fn(struct work_struct *work)
+{
+	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_CALIBRATION,
+		    PARAM_ID_SP_VI_OP_MODE_NORMAL) !=
+	    PARAM_ID_SP_VI_OP_MODE_CALIBRATION)
+		return;
+
+	audioreach_sp_disarm_vi();
+	pr_info("audioreach: SP calibration watchdog fired, back to Normal\n");
+}
+
+/* Finish before writing the mode so a trigger racing in cannot be clobbered */
+static void audioreach_sp_finish_calibration(void)
+{
+	cancel_delayed_work_sync(&sp_cal_watchdog);
+	WRITE_ONCE(sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL);
+}
+
+/* Release the delayed work from the module on unload so the timer cannot fire */
+void audioreach_sp_shutdown(void)
+{
+	cancel_delayed_work_sync(&sp_cal_watchdog);
+}
+EXPORT_SYMBOL_GPL(audioreach_sp_shutdown);
+
+int audioreach_trigger_sp_calibration(void)
+{
+	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL,
+		    PARAM_ID_SP_VI_OP_MODE_CALIBRATION) !=
+	    PARAM_ID_SP_VI_OP_MODE_NORMAL)
+		return -EBUSY;
+
+	schedule_delayed_work(&sp_cal_watchdog,
+			      SP_CAL_WATCHDOG_SECS * HZ);
+	return 0;
+}
+
 static bool sp_vi_cali_state_is_failure(u32 state)
 {
 	return state == VI_CALIBRATION_STATE_FAILED ||
@@ -1506,10 +1568,6 @@ void audioreach_vi_calibration_event(struct device *dev,
 	unsigned int i;
 	u32 bit;
 
-	/* A payload with no entries gives no new information */
-	if (!num_ch)
-		return;
-
 	guard(mutex)(&sp_vi_r0_lock);
 
 	if (!sp_vi_r0.armed)
@@ -1566,14 +1624,16 @@ void audioreach_vi_calibration_event(struct device *dev,
 	}
 
 	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
+
+	/* Edge-triggered: the mode auto-returns to Normal on terminal state. */
+	audioreach_sp_finish_calibration();
 }
 
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
-					 const struct audioreach_module *module,
-					 uint32_t operation_mode)
+					 const struct audioreach_module *module)
 {
 	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE,
-					 operation_mode);
+					 READ_ONCE(sp_operation_mode));
 }
 
 static int audioreach_register_events(struct q6apm_graph *graph,
@@ -1615,7 +1675,8 @@ static void audioreach_arm_vi_calibration(void)
 
 static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
-					    const struct audioreach_module_config *mcfg)
+					    const struct audioreach_module_config *mcfg,
+					    u32 mode)
 {
 	u32 num_channels = mcfg->num_channels;
 	struct apm_module_sp_vi_op_mode_cfg *op_cfg;
@@ -1640,11 +1701,13 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		return -EINVAL;
 	}
 
-	audioreach_arm_vi_calibration();
+	if (mode == PARAM_ID_SP_VI_OP_MODE_CALIBRATION) {
+		audioreach_arm_vi_calibration();
 
-	rc = audioreach_register_events(graph, module);
-	if (rc)
-		return rc;
+		rc = audioreach_register_events(graph, module);
+		if (rc)
+			return rc;
+	}
 
 	op_sz = APM_SP_VI_OP_MODE_CFG_PSIZE(num_speakers);
 	/* Channel mapping for Isense and Vsense, thus twice number of speakers. */
@@ -1668,7 +1731,7 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 
 	/* The DSP calls this field num_speakers for the VI module */
 	op_cfg->cfg.num_channels = num_speakers;
-	op_cfg->cfg.operation_mode = PARAM_ID_SP_VI_OP_MODE_CALIBRATION;
+	op_cfg->cfg.operation_mode = mode;
 	p += op_sz;
 
 	cm_cfg = p;
@@ -1760,7 +1823,7 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
 		rc = audioreach_speaker_protection(graph, module,
-						   PARAM_ID_SP_OP_MODE_CALIBRATION);
+						   READ_ONCE(sp_operation_mode));
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 062727d09612..9f1ef0a3e510 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1113,9 +1113,12 @@ int audioreach_gain_set_vol_ctrl(struct q6apm *apm,
 int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      const struct audioreach_module *module,
 			      uint32_t param_id, uint32_t param_val);
+u32 audioreach_get_sp_operation_mode(void);
+int audioreach_trigger_sp_calibration(void);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
+void audioreach_sp_shutdown(void);
 int audioreach_compr_set_param(struct q6apm_graph *graph,
 			       const struct audioreach_module_config *mcfg);
 int audioreach_setup_push_pull(struct q6apm_graph *graph, phys_addr_t bphys,
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index c410e2f6e6a3..6494eb80f089 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -950,6 +950,8 @@ static int apm_probe(gpr_device_t *gdev)
 
 static void apm_remove(gpr_device_t *gdev)
 {
+	/* Release the SP calibration watchdog before the module goes away */
+	audioreach_sp_shutdown();
 	g_apm = NULL;
 	of_platform_depopulate(&gdev->dev);
 	snd_soc_unregister_component(&gdev->dev);
-- 
2.53.0

