Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383906;
	b=IZXgvb7kWK0LbyY7GOO6YkkJm6N4Q2+gla58tBrkthFFJkNLWHSgiynYat9rhGnYMZAr
	 WAiz/o0QmmDc6yupMUxwBn+WoiQ/GfZgaSjsSetgKco6Y6LsInK1xnMhe2LhZ6x5ArviW
	 71AqgO1Q+ad8X5LBQSaItzz62T2XK3WI2BcSPyd2VNnw69laiByO3DmLph8gvDTF11SrR
	 D6W2TdJBfqdEgm5E85PxqV5ZdIs5xktPeAiZia+QdwzRi0pemeGVppkvlf/fMznkcS0HX
	 GVypJBW2mUXw5Uw7cw6oISTwHXcyg07pFiQeBF4POG6CtbsJg5qfdSDZrlB6QsTKtSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gDoTw0U0beLwxXMq3XFQL3kP8mqiHtynLdl+c0GA+rU=;
	b=yH7YsMDP04fDdXbWDRipx+bhiPI3H6wRpY3i8Zq1txgJ2Xp6HGDK8U1kal/hJPoLJcIX
	 j46FNrVKM3wKImkKCw8VVv32v0dlYBg3hfCwOAlb0jj3EFL2GAy2NZvqJByiQ3A5397SG
	 2iV23tUtLTaEZk/2aY5QqFebIQ/vXT9Xbvffu3g9+WZlUr44u9LaPP9R6Zw+AUyQzQbuD
	 SB+lFC5Y04Jy+U5C9yy6usOuWHncVsOqYMYM68gNnySW1VLjPqGDvR4zkHrU3lhz5G7aB
	 SxPHexfrn5HBb0F6qyuspCTedKFCnIpeqNIIFgwzvaWFMeUjPal0MIm56EHOU2yxsUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLDMsXgE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jpviDniY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B74606A697
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B74606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLDMsXgE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jpviDniY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIrM92325417
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 11:31:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gDoTw0U0beL
	wxXMq3XFQL3kP8mqiHtynLdl+c0GA+rU=; b=HLDMsXgEg7e1Hr9AzuGy5TsolKZ
	Kkl7xgL1inPSxpMov0R3pm49OU1Nz6Q+BLRUm0gIZ73s0ieZPvviQThrhCNoaw1K
	OIIUD3BwdlkHc8MoD2C38+S+6Q34biiRimC2E3f8rt9VgzdecnWOhBhoI6Z3AM8l
	F6bH53g3TuRVbKWnjUBdDeTYIC4Iy9O2F2B2Lqt93SYCdR42iCt3QgdDO1aZu6SI
	MvxhtJFVIqEbaglpHewcL1c09OBtdhB8Ahq8phHUoacNuu+1IqZOuDI0211/hXmx
	R+hUf/ODclWTZbYC9fL/otQGivnsk8plgz3/2KUH+szYOtgOg6/U471BnfA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nh44w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:31:45 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9213659143bso19883166d6.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383905; x=1796988705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gDoTw0U0beLwxXMq3XFQL3kP8mqiHtynLdl+c0GA+rU=;
        b=jpviDniYmgxYJY1rthqoM/JAwJnm8YV0ItQ9rC5nUFs6JzVROYxxoc87E2O+YeUdcH
         EXP3R3CyTcbggiKJoImCkdZYmOjKAM1iA7bXQQAftUpsyAEAxwOHyrUz419d1U1qH5+h
         hUZ7yVVMX2k3BGy7y77xr9wSnVeqrvdX1+r/apwBt9KXgyCVwLCtoLctRTjlArIkw0WQ
         EaEvHRDX9OHotro/tG+9Cyun5UDy9+l/2aJgPnRSVD9R1TMVK7er1uijg5ic3oRF1vJo
         T6776unvWRvSx43gsGWc2OjOeQEJrEfgHkDnJch/w/4eLCmPrR7RMknV36ie/0PDfcJJ
         /xRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383905; x=1796988705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gDoTw0U0beLwxXMq3XFQL3kP8mqiHtynLdl+c0GA+rU=;
        b=r864vX1h95ulVi4zKHZN19gvs18gxsx6jnZHQnbjbjcnMtDeC1HdrtDWxpBzaSUGGW
         TgxPPK4EnDhBAJ2xoEzUHrYHUWG+k8HjAvlA/n8kgPDfcu0HLs2CWVu4V+xOPChdXQjA
         xdCxos6fQAFLLMuO8wARuDUHQIhDjYvBsp1FEER4V3VHRLVyj9/rW7Y5tx3EZ+XvvjUO
         SwvyLJEuPD/q0w01QHsxMQFOpOm6arAvJAQXqb9OO6in28+5FQQ5mZ5UB1sibcVdybJp
         PF5hqNYTRZXvhtBbrs//D8Vv9uQjWU97cgk2RowsyrNshERqVB6RL8+FYgA3DhbS/WRZ
         QOjA==
X-Forwarded-Encrypted: i=1; AL+hErGrxq13F0cKedw8Ne9lWAV3GaqYDThYEpCvrXODaI8VI/mDhewIElQ3U2eruKR0CDNiPLo0Lze1eBJSEjI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9u8T1eUbf4RL4Mj/wyb9GfzfUrkYqbvtZ/0J4xzF5aS1AehwST
	EUUbSlUmBpmPI7CwdZD8kq94EYn/Gt4sTwgx2CEebwgXRwF48D8N++aKBQVbT9aOSl0QQQAO0aW
	+es48n87oY9C7/jRwaY8wKUhJ3NMH8GV8jQOPV5MmjMJodOa+kkPJ+efRPpqkHTSyse/u+eNlVK
	c=
X-Gm-Gg: AZFdTZecBsKIJ/ODIeFOZuFuk6mW/KLKaqbUHzOYlS5HZxffJot2WnAoCym/iWymd/A
	qsZhVjqpIQgXlC+p0QknLZECEZaLZBtYh7MsDwFNbRXjT9WJ9B/L4fekJBAlSoNQjzaem62U8aL
	PIaXtVWZrQf1BttqnKlzo+Xiioryclg7sDsdaVwu9ov5WMTASns/57Aciq0ywhePEiCt/VSwPMW
	FUhe2K97RbSD7M6+lYDIJQqmJE849oQ2LIyGc2f04wtTBKvL2dfvBdW24zw/xspvXl+ceLTyNFu
	vEjFfZuyrHbkEYBRDUCSCZaRcvh8sE1kqg9NNw1c/T7hR7r8h6/MsNNj7zY4qrzF9TPqxjJB0jj
	cZkjdljoj7tKFnzANjD1WP6GyMgSB14UIe+hlN1rJgYVxc/SEUclQiMchOpYBIRuE
X-Received: by 2002:a05:620a:459e:b0:949:70ec:7e9d with SMTP id af79cd13be357-94a827ee0ecmr246017985a.14.1796383904434;
        Fri, 04 Dec 2026 03:31:44 -0800 (PST)
X-Received: by 2002:a05:620a:459e:b0:949:70ec:7e9d with SMTP id af79cd13be357-94a827ee0ecmr246012285a.14.1796383903693;
        Fri, 04 Dec 2026 03:31:43 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:42 -0800 (PST)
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
Subject: [PATCH v5 14/24] ASoC: qcom: audioreach: send cached R0/T0 to the VI module in normal mode
Date: Fri,  4 Dec 2026 11:30:50 +0000
Message-ID: <20261204113101.1141644-15-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: cfp1-f864oI4GtXElm1PqK1pM3fhosou
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX8h0fq1C1B6Ri
 PIt4pVMXM4+eWiq/nuerKViwaAyPbOoaSG/lk+1lt94Y1K1u7lflQXQO2/BFrUjS0sNcb3E+aJ5
 CIOm0TPue0hkVzEp753G3wUwAQ690QY=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12a4a1 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=Mwi3BovQvHUnjdVep3oA:9 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX+HOzfJQRwVnc
 hV0ECl6UoR5Qyj1QIB4ca2MTjEX9MYKmyB35WjpLjN7zqU+LnhYSCOagT8J0CmvlYnmBWiDzThO
 wJ5elwzI95q+aVaL1Ic6g5Um4VHfJAMHPIA1F7N2MmIjpUxK9OfH5lYWwHGknyTrZG4rd/uOGlm
 h6QxoD3lIIrdgu8McTXH94FcgDHwLudmX8qa1ypvZBq3qYeuHRsN3FUOIDXaNd0vaBbDDYYLHD/
 9usYredKEiK0TAlmh9nZQ4ksIp2XollpN8DF7HThBqfng2Ig869mJaTEcezrrU6pEsXjrNvwUEg
 psTCaKoLr7LsXGaFcMEjol6mq3GiB5NViN1EM5FjV1Dc3o4OkTfnQXfK7GwBWDTEWbwK0PSibfV
 tdUOL5DQ4TCBHbsaVaMIgFqXyN8ZrKvWmxmymk0M1OZ4isBUwyupamHPqhTvnIhE9k9fALwVLvJ
 lKQjaJn6KfWSHyuYc7A==
X-Proofpoint-GUID: cfp1-f864oI4GtXElm1PqK1pM3fhosou
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

In normal mode the VI module needs each speaker's calibrated resistance
and temperature, otherwise thermal protection has no reference.

Send the stored values with PARAM_ID_SP_TH_VI_R0T0_CFG in normal mode
and store the result of each successful calibration. Values written
from userspace are range checked, and a graph whose speaker count does
not match the stored set is refused instead of being partly configured.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 211 ++++++++++++++++++++++++++----
 sound/soc/qcom/qdsp6/audioreach.h |  21 +++
 sound/soc/qcom/qdsp6/q6apm.c      |   2 -
 3 files changed, 206 insertions(+), 28 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index be37681f467f..3555c97c2000 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -35,6 +35,15 @@ struct sp_vi_r0_result {
 static struct sp_vi_r0_result sp_vi_r0;
 static DEFINE_MUTEX(sp_vi_r0_lock);
 
+struct sp_vi_r0t0_cfg {
+	u32 num_ch;
+	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
+	s16 t0_cali_q6[MAX_SP_VI_SPEAKERS];
+};
+
+static struct sp_vi_r0t0_cfg sp_vi_r0t0_cfg;
+static DEFINE_MUTEX(sp_vi_r0t0_cfg_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -285,6 +294,15 @@ struct apm_module_sp_vi_channel_map_cfg {
 				sizeof(struct apm_module_sp_vi_channel_map_cfg) + \
 				(ch) * sizeof(uint32_t), 8)
 
+struct apm_module_sp_th_vi_r0t0_cfg {
+	struct apm_module_param_data param_data;
+	struct param_id_sp_th_vi_r0t0_cfg cfg;
+} __packed;
+
+#define APM_SP_TH_VI_R0T0_CFG_PSIZE(ch) ALIGN( \
+				sizeof(struct apm_module_sp_th_vi_r0t0_cfg) + \
+				(ch) * sizeof(struct vi_r0t0_cfg), 8)
+
 static void *__audioreach_alloc_pkt(int payload_size, uint32_t opcode, uint32_t token,
 				    uint32_t src_port, uint32_t dest_port, bool has_cmd_hdr)
 {
@@ -1475,37 +1493,20 @@ u32 audioreach_get_sp_operation_mode(void)
 static void audioreach_sp_cal_watchdog_fn(struct work_struct *work);
 static DECLARE_DELAYED_WORK(sp_cal_watchdog, audioreach_sp_cal_watchdog_fn);
 
-static void audioreach_sp_disarm_vi(void)
-{
-	guard(mutex)(&sp_vi_r0_lock);
-	sp_vi_r0.armed = false;
-}
-
 static void audioreach_sp_cal_watchdog_fn(struct work_struct *work)
 {
 	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_CALIBRATION,
-		    PARAM_ID_SP_VI_OP_MODE_NORMAL) !=
+		    PARAM_ID_SP_VI_OP_MODE_NORMAL) ==
 	    PARAM_ID_SP_VI_OP_MODE_CALIBRATION)
-		return;
-
-	audioreach_sp_disarm_vi();
-	pr_info("audioreach: SP calibration watchdog fired, back to Normal\n");
+		pr_info("audioreach: SP calibration watchdog fired, back to Normal\n");
 }
 
-/* Finish before writing the mode so a trigger racing in cannot be clobbered */
 static void audioreach_sp_finish_calibration(void)
 {
-	cancel_delayed_work_sync(&sp_cal_watchdog);
 	WRITE_ONCE(sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL);
+	cancel_delayed_work(&sp_cal_watchdog);
 }
 
-/* Release the delayed work from the module on unload so the timer cannot fire */
-void audioreach_sp_shutdown(void)
-{
-	cancel_delayed_work_sync(&sp_cal_watchdog);
-}
-EXPORT_SYMBOL_GPL(audioreach_sp_shutdown);
-
 int audioreach_trigger_sp_calibration(void)
 {
 	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL,
@@ -1559,6 +1560,86 @@ static int sp_vi_q24_to_int_frac(s32 val, int *frac)
 	return val >> 24;
 }
 
+#define SP_VI_R0_MIN_Q24	(1 << 22)		/* 0.25 ohm */
+#define SP_VI_R0_MAX_Q24	(64 << 24)		/* 64 ohms */
+
+#define SP_VI_T0_MIN_Q6		(-30 * 64)
+#define SP_VI_T0_MAX_Q6		(80 * 64)
+
+void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count)
+{
+	unsigned int i;
+
+	memset(vals, 0, count * sizeof(*vals));
+
+	guard(mutex)(&sp_vi_r0t0_cfg_lock);
+	for (i = 0; i < sp_vi_r0t0_cfg.num_ch && 2 * i + 1 < count; i++) {
+		vals[2 * i] = sp_vi_r0t0_cfg.r0_cali_q24[i];
+		vals[2 * i + 1] = sp_vi_r0t0_cfg.t0_cali_q6[i];
+	}
+}
+
+int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
+{
+	struct sp_vi_r0t0_cfg new = {};
+	unsigned int i, num_ch;
+
+	/* One R0 and one T0 per channel, so an odd count cannot be complete. */
+	if (!count || count % 2)
+		return -EINVAL;
+
+	num_ch = min(count / 2, (unsigned int)MAX_SP_VI_SPEAKERS);
+
+	/* A trailing all-zero pair is padding, as zero is not a plausible R0 */
+	while (num_ch && !vals[2 * (num_ch - 1)] && !vals[2 * (num_ch - 1) + 1])
+		num_ch--;
+
+	if (!num_ch) {
+		dev_err(dev, "SP R0T0 has no channels set\n");
+		return -EINVAL;
+	}
+
+	for (i = 0; i < num_ch; i++) {
+		long r0 = vals[2 * i];
+		long t0 = vals[2 * i + 1];
+		int r0_int, r0_frac;
+
+		if (r0 < SP_VI_R0_MIN_Q24 || r0 > SP_VI_R0_MAX_Q24) {
+			r0_int = sp_vi_q24_to_int_frac(r0, &r0_frac);
+			dev_err(dev, "Channel %u R0 %d.%03d ohms (Q24 %ld) out of range\n",
+				i, r0_int, r0_frac, r0);
+			return -ERANGE;
+		}
+
+		if (t0 < SP_VI_T0_MIN_Q6 || t0 > SP_VI_T0_MAX_Q6) {
+			dev_err(dev, "Channel %u T0 %ld.%03ld degC (Q6 %ld) out of range\n",
+				i, t0 / 64, abs((t0 % 64) * 1000 / 64), t0);
+			return -ERANGE;
+		}
+
+		new.r0_cali_q24[i] = r0;
+		new.t0_cali_q6[i] = t0;
+	}
+	new.num_ch = num_ch;
+
+	guard(mutex)(&sp_vi_r0t0_cfg_lock);
+
+	sp_vi_r0t0_cfg = new;
+
+	for (i = 0; i < num_ch; i++) {
+		int r0_int, r0_frac;
+
+		r0_int = sp_vi_q24_to_int_frac(new.r0_cali_q24[i], &r0_frac);
+		dev_info(dev, "SP channel %u: R0 %d.%03d ohms (Q24 %d), T0 %d.%03d degC (Q6 %d)\n",
+			 i, r0_int, r0_frac, new.r0_cali_q24[i],
+			 new.t0_cali_q6[i] / 64,
+			 abs((new.t0_cali_q6[i] % 64) * 1000 / 64),
+			 new.t0_cali_q6[i]);
+	}
+
+	return num_ch;
+}
+
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
@@ -1623,6 +1704,14 @@ void audioreach_vi_calibration_event(struct device *dev,
 			 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
 	}
 
+	/* Only a run where every speaker succeeded gives a usable R0/T0 set */
+	if (success) {
+		guard(mutex)(&sp_vi_r0t0_cfg_lock);
+		sp_vi_r0t0_cfg.num_ch = num_ch;
+		for (i = 0; i < num_ch; i++)
+			sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+	}
+
 	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
 
 	/* Edge-triggered: the mode auto-returns to Normal on terminal state. */
@@ -1675,9 +1764,9 @@ static void audioreach_arm_vi_calibration(void)
 
 static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
-					    const struct audioreach_module_config *mcfg,
-					    u32 mode)
+					    const struct audioreach_module_config *mcfg)
 {
+	u32 mode = READ_ONCE(sp_operation_mode);
 	u32 num_channels = mcfg->num_channels;
 	struct apm_module_sp_vi_op_mode_cfg *op_cfg;
 	struct apm_module_sp_vi_channel_map_cfg *cm_cfg;
@@ -1705,8 +1794,11 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		audioreach_arm_vi_calibration();
 
 		rc = audioreach_register_events(graph, module);
-		if (rc)
+		if (rc) {
+			audioreach_sp_finish_calibration();
+			audioreach_sp_disarm_vi();
 			return rc;
+		}
 	}
 
 	op_sz = APM_SP_VI_OP_MODE_CFG_PSIZE(num_speakers);
@@ -1767,6 +1859,73 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 
 	kfree(pkt);
 
+	if (rc)
+		return rc;
+
+	if (mode == PARAM_ID_SP_VI_OP_MODE_NORMAL) {
+		struct apm_module_sp_th_vi_r0t0_cfg *r0t0_cfg;
+		struct sp_vi_r0t0_cfg snap;
+		int r0t0_sz;
+
+		/* Snapshot the cache so q6apm_send_cmd_sync runs with no locks held */
+		scoped_guard(mutex, &sp_vi_r0t0_cfg_lock)
+			snap = sp_vi_r0t0_cfg;
+
+		if (!snap.num_ch)
+			return 0;
+
+		if (snap.num_ch != num_speakers) {
+			dev_err(graph->dev,
+				"SP R0T0 is for %u speakers, graph has %u\n",
+				snap.num_ch, num_speakers);
+			return -EINVAL;
+		}
+
+		r0t0_sz = APM_SP_TH_VI_R0T0_CFG_PSIZE(snap.num_ch);
+		pkt = audioreach_alloc_apm_cmd_pkt(r0t0_sz, APM_CMD_SET_CFG, 0);
+		if (IS_ERR(pkt))
+			return PTR_ERR(pkt);
+
+		p = (void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE;
+
+		r0t0_cfg = p;
+		param_data = &r0t0_cfg->param_data;
+		param_data->module_instance_id = module->instance_id;
+		param_data->error_code = 0;
+		param_data->param_id = PARAM_ID_SP_TH_VI_R0T0_CFG;
+		param_data->param_size = r0t0_sz - APM_MODULE_PARAM_DATA_SIZE;
+
+		r0t0_cfg->cfg.num_ch = snap.num_ch;
+		for (i = 0; i < snap.num_ch; i++) {
+			r0t0_cfg->cfg.r0t0_cfg[i].r0_cali_q24 = snap.r0_cali_q24[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].t0_cali_q6 = snap.t0_cali_q6[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].reserved = 0;
+		}
+
+		rc = q6apm_send_cmd_sync(graph->apm, pkt, 0);
+
+		kfree(pkt);
+
+		if (rc) {
+			dev_err(graph->dev, "SP activation failed: %d\n", rc);
+			return rc;
+		}
+
+		/* Protection is now active on the DSP */
+		dev_info(graph->dev, "SP active in Normal mode (%u channels)\n",
+			 snap.num_ch);
+		for (i = 0; i < snap.num_ch; i++) {
+			int r0_int, r0_frac;
+
+			r0_int = sp_vi_q24_to_int_frac(snap.r0_cali_q24[i], &r0_frac);
+			dev_info(graph->dev,
+				 "  SP ch%u: R0 %d.%03d ohms, T0 %d.%03d degC\n",
+				 i, r0_int, r0_frac,
+				 snap.t0_cali_q6[i] / 64,
+				 abs((snap.t0_cali_q6[i] % 64) * 1000 / 64));
+		}
+	}
+
 	return rc;
 }
 
@@ -1822,14 +1981,14 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		rc = audioreach_gapless_set_media_format(graph, module, cfg);
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
-		rc = audioreach_speaker_protection(graph, module,
-						   READ_ONCE(sp_operation_mode));
+		rc = audioreach_speaker_protection(graph, module);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION_VI:
-		rc = audioreach_speaker_protection_vi(graph, module, cfg);
+		rc = audioreach_speaker_protection_vi(graph, module, cfg,
+						      READ_ONCE(sp_operation_mode));
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 9f1ef0a3e510..780d3df717d0 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -723,6 +723,25 @@ struct param_id_sp_vi_channel_map_cfg {
 	uint32_t channel_mapping[];
 } __packed;
 
+#define PARAM_ID_SP_TH_VI_R0T0_CFG		0x080011f5
+
+/**
+ * struct vi_r0t0_cfg - Per-speaker calibrated R0/T0
+ * @r0_cali_q24: Calibrated DC resistance in ohms, Q24.
+ * @t0_cali_q6: Calibrated temperature in degrees C, Q6.
+ * @reserved: Padding, must be zero.
+ */
+struct vi_r0t0_cfg {
+	int32_t r0_cali_q24;
+	int16_t t0_cali_q6;
+	int16_t reserved;
+} __packed;
+
+struct param_id_sp_th_vi_r0t0_cfg {
+	uint32_t num_ch;
+	struct vi_r0t0_cfg r0t0_cfg[];
+} __packed;
+
 /* VI per-speaker calibration event, raised every frame in calibration mode */
 #define EVENT_ID_VI_PER_SPKR_CALIBRATION	0x08001511
 
@@ -1115,6 +1134,8 @@ int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      uint32_t param_id, uint32_t param_val);
 u32 audioreach_get_sp_operation_mode(void);
 int audioreach_trigger_sp_calibration(void);
+void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count);
+int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 6494eb80f089..c410e2f6e6a3 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -950,8 +950,6 @@ static int apm_probe(gpr_device_t *gdev)
 
 static void apm_remove(gpr_device_t *gdev)
 {
-	/* Release the SP calibration watchdog before the module goes away */
-	audioreach_sp_shutdown();
 	g_apm = NULL;
 	of_platform_depopulate(&gdev->dev);
 	snd_soc_unregister_component(&gdev->dev);
-- 
2.53.0

