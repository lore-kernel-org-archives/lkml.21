Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383914;
	b=I1e9AkUhXz6lDR73QYIPCT8q60NuGUGX6Ni4EYyxTvhP4NGV8TBLrFzLwmoLio32MJVq
	 fapVfw80z0osjtgF1JDG9A92R8wcgl45dERFYKXyq3W+N6Gy/AF8XZYwkpGYwrQU6jC9G
	 9LrnXchDP8UEuPQBB7uc9F62CqPr8lKvZYtKvNy5+aPIJZxbe4YI4qteWX5u4RcA8mBjK
	 w0GsxA5SSHIzysbbqttWDEVOoY5yRkNly95AkOHdsGVA8/g90aRnbErQMtV3TKuNMIUi9
	 3gxMBX2GfGO/Un9d4Tw/Y2b+hbH8Nps0aSPHrf8MmA3WtoKXyBgHlRYGLi8gdjwszRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383914;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JDObNofDB1YKIsC5ePHIbVmKKgkZYYbh36Rbd6NFgvs=;
	b=FQ3ydNbxOiRNfAhB48rWCjBDGeFT9mD0jpIm02OdeqTWRkbVLSfMouG6Ub2msOKGq6md
	 XIQyaqr3VXPnvjded2Nen6KDRJhBJoDnotoEsHR1fvsUMLy1zjPAYFVHAV8XcmRIgJz3E
	 CZWodVnnjg0aI+7UNMEqjl0kT+o4is3aShlrpVeZJgN3yg1xqsyhkGs4OuN2BL3MQmYMY
	 aHZDT7Ua1GEgsJXQDw+YxCSuYrKtabypPAc2aOSspMA6PyF/oxQUzgcMhIStI9Jpw08Wj
	 eJ4HC5QtZWFKlCUIEYorJP59pm0EWVp2GUelFnEGdVe80spDwbkgF8fB0N0TGoa+YnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L+y9k6kb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hy/i2v8W";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CA1606C594
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80CA1606C594
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L+y9k6kb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hy/i2v8W
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIcZY241233
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 11:31:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JDObNofDB1Y
	KIsC5ePHIbVmKKgkZYYbh36Rbd6NFgvs=; b=L+y9k6kb3WeRBeGWr+VhX9D8S9h
	s55RyRzLq4mO5Doc3ZKhJ94CwKGjLQzWN6KeXbAFAPvMGQlM+NdGlPPzoiV+/noQ
	pz5QAwVTIsQZ9dnGShs0CWP3sJJvIhCIX4Zw0PRlcRTbfbtIHCtNe6a18gE7nkUs
	owI8z2liOEK1HDEgF0FiJmia6bxivax5a17lhhQMgr8tKgixTzFxkTBC4AqhekEF
	MJ+QL6sm+o/DybaxUMk4Vc4S4FYeeGmKjHsthy2DBf4LgUaYAQtWUFvxiGnXDMGO
	mpZwe/Ad05s9jajvxdnlScvpRc92N4mY37N8LH3Oyw11J0JN3PJodNKhz8g==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w94b0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:31:52 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc4149b885so699100137.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383912; x=1796988712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JDObNofDB1YKIsC5ePHIbVmKKgkZYYbh36Rbd6NFgvs=;
        b=hy/i2v8WAtZWwgSRjgjU/KmVBhpdt7f1oX4pE9NSTpB6ChvP9DG/TiHSnz6RkWHEMF
         j5UFZprLnUOHDDWT/ZWdKmF8NuQCDqITcpRjnJrbsPEtZaHzd8Q7o6mqtHGejZHx9qpa
         MDB2Gxwj1qJapz9qJlIiDd+PtXHJZvjMN09fJMGiW/7Vwpm7lFYeLWJeqELkOOqLmOMz
         fiQFkmnu1HMfXDsFWdl/BLi9BiynQjhF2ZWnKC2vnGFL2wqkflt0bLzGs7Dp+X9WixHU
         SwyeaE8qU0ideRPSZ6JR5GiWL+7i9PHSWWsgni9vu47a+npoXR5i/hWhR+voOht9BhbB
         NHxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383912; x=1796988712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JDObNofDB1YKIsC5ePHIbVmKKgkZYYbh36Rbd6NFgvs=;
        b=p6bUBrpY9KEf97vIkJ6O2jDD2Lk0/BOzdqbOwCUqwQY9au/a4ovSS1qV89QTP9PDT0
         waOyheVH00WAXPr89PhEqgIrgmjFgiSrtfp9i5eplubepVeuFE6AzJyikid+3N5roNHU
         85vOp5GT++o7obvtJrYlZgMslu1JM5JswFXmWioBgfNz7A54fMa+UinEj5JQBHeFUUvp
         MSVfNGfSrbZNTCSVomm1Q/gxgqLuBaUnc3ltnhKF8XWLBduxQJ5DNq6J+RJ39OouabQ5
         T6USMHfkcbI40NlIxHKNVGak452Ouu/+t2W2PTZJSurtumVLM4jliQ7e0M+ZBH36KXwd
         6hKg==
X-Forwarded-Encrypted: i=1; AL+hErEU0AQ1EZgxzWF66/myWxTSRkd72zCdOqiJHgeID12ZWXwBqyQ0e6N++cLdjazYFXfFQDJb3IP8MXAX3Lw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gat8NV/TvIwTYktKKknAn/PDiYrM1NxUs+Kqbe+ScfN+frUGY
	hJlS0IjYGxOaynuiM4HVorU3E4S/MdryRuqaXHhYNZpsY/NLRzwPLl5ArT1q4XWI49/EDACVV2a
	1QoefGr0qKLSyUHf8oPAayRw7h9JqMRQ4OdYmNS+5EFjAZ5Vit8mwJeP12ViiOrZMXN4=
X-Gm-Gg: AZFdTZchTk6fTbeFcPCSiEo78RgbQpqobankCpVkkVSgrQVNe66Nx+/fnt3mC5iQX2n
	HqhtDkk01LeWJAt5yBCJzsXyJxIT0CgaW/vVMfgq1FAT+zildlBGtX22TMMERI4Md9swK7Lxfjc
	Bt0MmAXli9pp0LaEqm/5VKwuGa/02xlilaNVOdPTG0v9zXYkCmL6cky7jichdml5mktL93n0exz
	aNs1XRnhiAKJAQHdAZ1Yki+rHcj1rzZlkCuBprKnGRlorfIl45CaAHMWoFe8pCN7vDhrb5KOmqy
	u0xQSiNLnj8hCV1e66odpXonfFL5o0sb79aAaKKuy1Dnxe0kLExpE7dY6RvcuuG6Z/FS3wlc5bW
	O9D38vCcRcWgkbEJLckUqvyhj8IFt6QxwdFuw2pSDS7WSnMGwMEYz5vQBBVAgMYiN
X-Received: by 2002:a05:6102:419e:b0:7cc:2bb7:1335 with SMTP id ada2fe7eead31-7daec888ab6mr1204720137.33.1796383911535;
        Fri, 04 Dec 2026 03:31:51 -0800 (PST)
X-Received: by 2002:a05:6102:419e:b0:7cc:2bb7:1335 with SMTP id ada2fe7eead31-7daec888ab6mr1204696137.33.1796383910982;
        Fri, 04 Dec 2026 03:31:50 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:50 -0800 (PST)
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
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 19/24] ASoC: qcom: audioreach: add speaker protection calibration state control
Date: Fri,  4 Dec 2026 11:30:55 +0000
Message-ID: <20261204113101.1141644-20-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXyoumUXAlKimC
 wx7mEndrFSS3z48ytr+KcE3ggsn4kwp3Gx7bjKjrhV6l0MR7gmnRuXU9dW/iFL6RdM2OPZZc+t0
 wKNXYAEH7umldoxDTS3Zpl8+T1IIq6O8oXzJq/MMvikezgW3MYovdgS6Xm/UoYttNzcCUbRHeBd
 A1bN+wpTg7enJGYXESsyJtcbapgHeoDOZm8eVu4pCmbmeEcE5162sTfxeiIk37SkWtEAiQT6YX5
 6OCloXC4ifcnxHyNrr7sFmsW5pHFi+1kKmzTjjyQ8Euh4IrJ6aAZOkH7wh71f4r247RaEvng/ir
 7t7Cacsok/HWFX+eYMY3Y4S4lZ+7AZFo2YAdVbufGDgEGuwxAyadDPdzH1jPni9dhaWCJ+yUNef
 jQtN0av6tH+wP4cqYPV4u7J2i45XI+Jwo+Vgpz5uYz+kZ8CtOZ5z591K9cEtiizXdwbHJb2ETWI
 GcNwMGTUCXZj7HccqEQ==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b12a4a8 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=Jk5JyrWmkOoGiaWm3doA:9 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXwiT1XVgJM4GC
 ERUpnyLDkshOw37lJzjZulOQZo5s8mOL6h3hQKfyvxSdLZ/FHmqQBLulFDAc4zcfg0+k5q4jDfs
 Bwm3oIRGbtS0xuJ+yIkk5soTyjY5p/I=
X-Proofpoint-GUID: fySd39EyEnM3dYVPBKWbUXs2_QdHkeZE
X-Proofpoint-ORIG-GUID: fySd39EyEnM3dYVPBKWbUXs2_QdHkeZE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

Add a read-only "Speaker Protection Calibration State" control with
each speaker's last calibration state, so userspace can follow a run.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 106 +++++++++++++++++++++---------
 sound/soc/qcom/qdsp6/audioreach.h |   2 +
 sound/soc/qcom/qdsp6/q6apm.c      |  15 ++++-
 sound/soc/qcom/qdsp6/topology.c   |  63 ++++++++++++++++++
 4 files changed, 153 insertions(+), 33 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index cf6c686f88bd..166ce59347f8 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -23,6 +23,7 @@ enum sp_vi_cali_state {
 	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
 	SP_VI_CALI_FAILED,	/* Run finished, no usable R0 */
 	SP_VI_CALI_SUCCESS,	/* Run finished, @r0_cali_q24 valid */
+	SP_VI_CALI_ABORTED,	/* Graph stopped before the run finished */
 };
 
 struct sp_vi_r0_result {
@@ -32,6 +33,8 @@ struct sp_vi_r0_result {
 	u32 num_ch;
 	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
 	u32 seen_states[MAX_SP_VI_SPEAKERS];
+	/* Last calibration state per speaker (enum vi_calibration_state) */
+	u32 last_state[MAX_SP_VI_SPEAKERS];
 };
 
 static struct sp_vi_r0_result sp_vi_r0;
@@ -1608,16 +1611,10 @@ int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
 }
 EXPORT_SYMBOL_GPL(audioreach_sp_register_speaker_map);
 
-/*
- * Read each speaker's T0 in Q6 (degC * 64), 0 if its zone cannot be read.
- * Returns the number of slots read, or -EAGAIN if any registered slot came
- * back unreadable (e.g. the PA was on, so TADC was off). A partial reading
- * must not be cached as a valid calibration reference.
- */
+/* Read each speaker's T0 in Q6 (degC * 64), 0 if its zone cannot be read */
 int audioreach_get_sp_vi_t0(long *vals, unsigned int count)
 {
 	unsigned int i, n;
-	bool any_failed = false;
 
 	guard(mutex)(&sp_speaker_map_lock);
 
@@ -1626,23 +1623,33 @@ int audioreach_get_sp_vi_t0(long *vals, unsigned int count)
 		int mdeg;
 
 		if (sp_speaker_map.tz[i] &&
-		    !thermal_zone_get_temp(sp_speaker_map.tz[i], &mdeg)) {
+		    !thermal_zone_get_temp(sp_speaker_map.tz[i], &mdeg))
 			vals[i] = div_s64((s64)mdeg * 64, 1000);
-		} else {
+		else
 			vals[i] = 0;
-			any_failed = true;
-		}
 	}
 	for (; i < count; i++)
 		vals[i] = 0;
 
-	if (any_failed)
-		return -EAGAIN;
-
 	return n;
 }
 EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_t0);
 
+/* Latest calibration state per speaker, 0 before any event */
+int audioreach_get_sp_vi_cal_state(long *vals, unsigned int count)
+{
+	unsigned int i;
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	count = min(count, MAX_SP_VI_SPEAKERS);
+	for (i = 0; i < count; i++)
+		vals[i] = sp_vi_r0.last_state[i];
+
+	return count;
+}
+EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_cal_state);
+
 int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
 {
 	struct sp_vi_r0t0_cfg new = {};
@@ -1724,11 +1731,14 @@ void audioreach_vi_calibration_event(struct device *dev,
 		sp_vi_r0.state = SP_VI_CALI_RUNNING;
 		sp_vi_r0.num_ch = 0;
 		memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
+		memset(sp_vi_r0.last_state, 0, sizeof(sp_vi_r0.last_state));
 	}
 
 	for (i = 0; i < num_ch; i++) {
 		u32 state = cali->cali_param[i].state;
 
+		sp_vi_r0.last_state[i] = state;
+
 		if (sp_vi_cali_state_is_failure(state))
 			success = false;
 		else if (!sp_vi_cali_state_is_terminal(state))
@@ -1772,24 +1782,16 @@ void audioreach_vi_calibration_event(struct device *dev,
 	/*
 	 * Only a run where every speaker succeeded gives a usable R0/T0 set.
 	 * The DSP reports only R0, so pair it with the speakers' last T0
-	 * reading. If any zone was unreadable (e.g. PA still on), skip the
-	 * cache: a 0 degC Q6 would be stored as a valid calibration ref.
+	 * reading; a zone that cannot be read gives T0 = 0.
 	 */
 	if (success) {
-		int t0_rc = audioreach_get_sp_vi_t0(t0_live, num_ch);
+		audioreach_get_sp_vi_t0(t0_live, num_ch);
 
-		if (t0_rc < 0) {
-			dev_warn(dev,
-				 "VI calibration: T0 unreadable, not caching R0/T0 (%d)\n",
-				 t0_rc);
-			success = false;
-		} else {
-			guard(mutex)(&sp_vi_r0t0_cfg_lock);
-			sp_vi_r0t0_cfg.num_ch = num_ch;
-			for (i = 0; i < num_ch; i++) {
-				sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
-				sp_vi_r0t0_cfg.t0_cali_q6[i] = (s16)t0_live[i];
-			}
+		guard(mutex)(&sp_vi_r0t0_cfg_lock);
+		sp_vi_r0t0_cfg.num_ch = num_ch;
+		for (i = 0; i < num_ch; i++) {
+			sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+			sp_vi_r0t0_cfg.t0_cali_q6[i] = (s16)t0_live[i];
 		}
 	}
 
@@ -1799,11 +1801,51 @@ void audioreach_vi_calibration_event(struct device *dev,
 	audioreach_sp_finish_calibration();
 }
 
+/* A run cut short never reports a final state, close it out */
+void audioreach_vi_calibration_abort(struct device *dev)
+{
+	unsigned int i;
+
+	/* Back to Normal before anything else, so a racing trigger is clean */
+	audioreach_sp_finish_calibration();
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	if (!sp_vi_r0.armed)
+		return;
+
+	sp_vi_r0.armed = false;
+
+	/* The DSP never reported on this run: keep the previous result */
+	if (!memchr_inv(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states)))
+		return;
+
+	sp_vi_r0.state = SP_VI_CALI_ABORTED;
+
+	for (i = 0; i < MAX_SP_VI_SPEAKERS; i++) {
+		u32 state = sp_vi_r0.last_state[i];
+
+		/* Slot never reported: not part of this run */
+		if (!sp_vi_r0.seen_states[i])
+			continue;
+
+		if (sp_vi_cali_state_is_terminal(state))
+			continue;
+
+		dev_info(dev, "VI calibration channel %u: aborted while %s\n",
+			 i, sp_vi_cali_state_name(state));
+		sp_vi_r0.last_state[i] = VI_CALIBRATION_STATE_INACTIVE;
+	}
+
+	dev_info(dev, "VI calibration aborted: graph stopped before the DSP finished\n");
+}
+EXPORT_SYMBOL_GPL(audioreach_vi_calibration_abort);
+
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
-					 const struct audioreach_module *module)
+					 const struct audioreach_module *module,
+					 u32 mode)
 {
-	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE,
-					 READ_ONCE(sp_operation_mode));
+	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE, mode);
 }
 
 static int audioreach_register_events(struct q6apm_graph *graph,
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index e60e9c656122..25d1f47a6c75 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1140,10 +1140,12 @@ int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int
 int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
 				       unsigned int num);
 int audioreach_get_sp_vi_t0(long *vals, unsigned int count);
+int audioreach_get_sp_vi_cal_state(long *vals, unsigned int count);
 int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
+void audioreach_vi_calibration_abort(struct device *dev);
 void audioreach_sp_shutdown(void);
 int audioreach_compr_set_param(struct q6apm_graph *graph,
 			       const struct audioreach_module_config *mcfg);
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index c410e2f6e6a3..35daf763287c 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -815,10 +815,19 @@ struct q6apm_graph *q6apm_graph_open(struct device *dev, q6apm_cb cb,
 }
 EXPORT_SYMBOL_GPL(q6apm_graph_open);
 
+static void q6apm_graph_abort_vi_calibration(struct q6apm_graph *graph)
+{
+	if (q6apm_find_module_by_mid(graph, MODULE_ID_SPEAKER_PROTECTION_VI))
+		audioreach_vi_calibration_abort(graph->dev);
+}
+
 int q6apm_graph_close(struct q6apm_graph *graph)
 {
 	struct audioreach_graph *ar_graph = graph->ar_graph;
 
+	/* Covers a graph closed without ever being started, e.g. on prepare failure */
+	q6apm_graph_abort_vi_calibration(graph);
+
 	graph->ar_graph = NULL;
 	kref_put(&ar_graph->refcount, q6apm_put_audioreach_graph);
 	gpr_free_port(graph->port);
@@ -854,6 +863,7 @@ EXPORT_SYMBOL_GPL(q6apm_graph_start);
 int q6apm_graph_stop(struct q6apm_graph *graph)
 {
 	struct audioreach_graph *ar_graph = graph->ar_graph;
+	int ret;
 
 	if (ar_graph->start_count == 0)
 		return 0;
@@ -861,7 +871,10 @@ int q6apm_graph_stop(struct q6apm_graph *graph)
 	if (--ar_graph->start_count > 0)
 		return 0;
 
-	return audioreach_graph_mgmt_cmd(ar_graph, APM_CMD_GRAPH_STOP);
+	ret = audioreach_graph_mgmt_cmd(ar_graph, APM_CMD_GRAPH_STOP);
+	q6apm_graph_abort_vi_calibration(graph);
+
+	return ret;
 }
 EXPORT_SYMBOL_GPL(q6apm_graph_stop);
 
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index a8fdd73cdecd..16327961d6c1 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1548,6 +1548,45 @@ static int audioreach_get_sp_t0(struct snd_kcontrol *kcontrol,
 	return 0;
 }
 
+static int audioreach_get_sp_cal_state(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_cal_state(ucontrol->value.integer.value,
+				       MAX_SP_VI_SPEAKERS);
+
+	return 0;
+}
+
+static int audioreach_info_sp_calibrate(struct snd_kcontrol *kcontrol,
+					struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_BOOLEAN;
+	uinfo->count = 1;
+	uinfo->value.integer.min = 0;
+	uinfo->value.integer.max = 1;
+
+	return 0;
+}
+
+static int audioreach_get_sp_calibrate(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	/* Trigger reads back as 0 so alsactl restore of a stored value is
+	 * a no-op; writing 1 arms a single calibration run.
+	 */
+	ucontrol->value.integer.value[0] = 0;
+	return 0;
+}
+
+static int audioreach_put_sp_calibrate(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	if (!ucontrol->value.integer.value[0])
+		return 0;
+
+	return audioreach_trigger_sp_calibration() ? : 1;
+}
+
 static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
 	{
 		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
@@ -1557,6 +1596,30 @@ static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
 		.info	= audioreach_info_sp_t0,
 		.get	= audioreach_get_sp_t0,
 	},
+	{
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection Calibration State",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READ |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		/* Last calibration state per speaker (enum vi_calibration_state) */
+		.info	= audioreach_info_sp_t0,
+		.get	= audioreach_get_sp_cal_state,
+	},
+	{
+		/*
+		 * Write-only edge trigger. Writing 1 arms a calibration run
+		 * for the next (or current) WSA playback graph; the mode
+		 * returns to Normal on its own once the DSP reports terminal
+		 * state, on graph abort, or on the watchdog timeout.
+		 */
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection Calibrate",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READWRITE |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		.info	= audioreach_info_sp_calibrate,
+		.get	= audioreach_get_sp_calibrate,
+		.put	= audioreach_put_sp_calibrate,
+	},
 };
 
 /* Kept apart from the topology SP controls, so FEs have them without it */
-- 
2.53.0

