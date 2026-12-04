Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383901;
	b=e9axF591U7i/4pE5xEsTuAR/WU90y5QDPXdm3BCvTGw4rySovSoAoZKg3ea+tA50VBS1
	 umwMjlx9KakCADO7qmap7L1FQg0QKPUM1gvCMiBNEPjAXhohHz3Ygtc5nZSynXTc2or8L
	 Cio0ptFr/qEsd2fogUM4ghiuCO+Ta7I1n7tWV9KgcN6yYX848mtkbcQw5FDPDCrgSO9o/
	 hdELT94y6MKUktxJYhOHU2EOoH5ejJy9ReyGZWUkfvibEqaGJlnai9URyL3uJrQTOpDYt
	 ObWHDxDd8RV50iY7f2VKPyMazj9Hxy2kS1+i4T+A2jGBuesJ2hn29WVBdc15ppjmjig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YnYFJIo5vQ0kGvcGfwMvf4YsSo5pcGbUzk/LWhfTJag=;
	b=mEjXTQ9uo9o+k1akQ3fEbYviUDs+/f5quIYw406dbfjPHClZ+lidelxugL4Ho8htygke
	 A2AaTaNpp+KCHCx3Xp+JhVnh4btGu+126JfE3vQKlOUGyGF83K4GNYvT0CcxZY8zbF7vR
	 XZB0Tw4yVEp8Jh16+cGi+bfaOTmUN+69BDZEuiQO24TEH62NV4uPp+nfX54LrethMcz7L
	 fcnvqGyGz+KtQ9uAJ9gfALIHDKNUGd04pK1evZMJ1x6cQgQWpeRpe1S1d4Du0QM5JQilA
	 6/ipjrUzmGAGLp+DUVCi24jBknNAfalGsT95QAdARr4IsqZDqFsJlZFXX/VGNfXVhVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BgbWMzT+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ai2tJnUi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B002606A695
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B002606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BgbWMzT+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ai2tJnUi
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIrM82325417
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 11:31:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=YnYFJIo5vQ0
	kGvcGfwMvf4YsSo5pcGbUzk/LWhfTJag=; b=BgbWMzT+U8qBo/IWh3LAVNpW3eC
	7Z0N3FjfeW+j8uc5hLPg2x9E5WFtTY7h0X89Unii8gCUx096COX5jsj6pU2SucSb
	XZICjebtB9d8sRFSzH0uVaXTO4xCp6OnshvdJHvgKSiXDI+5PhEqWUFfCZAqKZmd
	UAatvJ3tn0AZeYwHUedZvEZwOugY40x0WHpx+6I7OFLvTTJRtyPg1ptiAfMiSUnT
	rwoHyYBU4dSi0LXVh+1PSKKxCvXDYnekGzrWMamkfOPC+2CKKhzMTvIyi13nRKUq
	4+pMwbYukWpBqUnlYSpRQEBQDpFqOU5VfGRBauMSL878QBfL+qi2cP+09sA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nh44b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:31:39 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso112857385a.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383898; x=1796988698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YnYFJIo5vQ0kGvcGfwMvf4YsSo5pcGbUzk/LWhfTJag=;
        b=Ai2tJnUiRi0k9Z/vPCd0gU9CGyNuc8/fMr0mcEGbelnOzApAr+2i6MRx5g2mBzBSV4
         uNyRLMgOY1Z9i9N7vsxbSUaBY56mjOft0u3deLGc+v6ygN9v8PQPvcTW7+euBTeWDxoG
         U63TfWT2GbbIacEUrrphEK4wW0+Tx9lHH9gekH+3jJH+MTqHmRda/S1/TYplFf8vvtbL
         cVlrLkoh0E9UqaQyi6C70TRoR5MuNyQS25GVvgzWM4YscrzymokSnPRf1RHuJDgKIe5l
         mMB0pXmTfeQPaFnxw/eaI7ptkMuCzsVIzyD/uwoqNk2AIqcUJoRSsbeC3vZVOG6A/bVc
         Z7Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383898; x=1796988698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YnYFJIo5vQ0kGvcGfwMvf4YsSo5pcGbUzk/LWhfTJag=;
        b=aCp3RPZ1WYU9Of6DzC05iZLZjsZK1jrh871see2ZqyGjzUpujmOwGOrVyS6YiAgf8T
         afri5m1BCjaEz17zpQbpsQ4XY7yVtr8bj9vSdwj2PFqoXHxyclZaYblWN17tU+fxiKJM
         YYdJlH7oX9bA9gHnSKy3zExBinuYh6/c/OFne66RYYbm+18tlj9wBwRlIcvJDtAzFCJU
         1WhJvHmdZH7//EYXnfsFjj9QADfnxciXLHVdH426+6vi1cRL8PBYQd99XYdAATxpQ9i1
         xkiYTFfZv7SKMFdju0gKnjmctZQclp+OyC4HpSwJ6FT2YKxlT4daodiH+IiN5Ez9BnlT
         atsA==
X-Forwarded-Encrypted: i=1; AL+hErEHbObE9k4BG9nwGE5h+ktnpGKirw6Pn5HBx+mhegoErizD7rs75XPKaeiTgmGK7KdylffLTgyoXIKcu2s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d/mS+RQsNr9fda+T5kY1ge8Ek1fVW74vYBtFgoYR6hVK+SWcP
	FNM9Ez+IEDINuxBwWY3pBpiEIVlO+nW+uPjSfYbgUZwFcOf7no8TmzKIIulk8ITnoTEUU1cbY3V
	eICmrIhY+XfOt+XTI4V7pSVH8slrhpgwLLbiRS5xUz0pFX+mejZja73qCvVBAifPfcfk=
X-Gm-Gg: AZFdTZf0xcdUgL1rQK6FnQW/rfAONvsdh4lm1Noyo6mPkOFp2CiX4jvY/TCYjWHGPGk
	/ag1T2k6B9DqeradOpW9WFc/6wfwUOM5JeaWM5tqz6oQKM3WjNsQoEJnvKg9+4yNq4BDrxUUrdr
	X8E4os7AUR1Ok3A7AY7l2NCcdCwB91UaXxu2mHWE7l9AcLSWBIa88O53q6TenjtbR1uFNeFODJf
	aRFv0nmccBvBXaYwXptlrMjlT5DFI1OqcHSZqifrjrCf19/MgpAldOwpWqFFV+wOI3JtJAWKSbt
	rCgG2boqG0c7owdRvuDWhkOS/bFc9Z4Q4GvZZbs0w7VgO2DcRVDoWeDy8Q2i1/E81bB2gx7IT5B
	9+N/YOfJ62SoWBiY1B5day0H0Hg6jLDYSOtSby8reI81TlakHXxji1rrvE2IrQ77M
X-Received: by 2002:a05:620a:459e:b0:949:5c62:e77e with SMTP id af79cd13be357-94a827e24b0mr235841885a.14.1796383898063;
        Fri, 04 Dec 2026 03:31:38 -0800 (PST)
X-Received: by 2002:a05:620a:459e:b0:949:5c62:e77e with SMTP id af79cd13be357-94a827e24b0mr235837085a.14.1796383897451;
        Fri, 04 Dec 2026 03:31:37 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:36 -0800 (PST)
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
Subject: [PATCH v5 10/24] ASoC: qcom: audioreach: run VI module in calibration mode with per-speaker events
Date: Fri,  4 Dec 2026 11:30:46 +0000
Message-ID: <20261204113101.1141644-11-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: bMJtW2g1En8L40sVPeYEb0INUyNACZtV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX47BNxrMlwQnf
 fz9mCIaHpdp9pVxCLMfvUPMLeVqllZqJVs94tALZVjuwqJDcVcW2WmfYqDozpn+HBSsRMfup2sz
 DztqEJIIk3XsAE8Zwkh10nC9YkMOXz8=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12a49b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=O7Z6kjxyvqRgGoLCF3sA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX1oFMXeQeggVX
 1d7eSezTAqbVnpczv6FC/HGh00DhM06qGh2f92QoIvf1bDm4yqzhaeDmkO/68jwPLnmnTve/PRu
 XX3XxwjQNwiv2Q77R13EB/DAhhuBhQnsMvaLE8qIObSoBr9PUzpQGp+wsTVSPeJb0wenPrQ0ay5
 66JL02AJbjx7CbIVr6vqWgZsbC5LxTukrxYaLlz46Gw9Ig0gQ3HWcS6WD6crR1cux2Qr6ANdRy/
 fVcnVcYIRaevq+2HHYqxtD4rM8vSdCdd0/B9g/EhzGYajNPjy3418XN1vFftu0vF+Nv4Zct7RMe
 1wkcHFxps2QvywGWd4jNYdV1nPObRKGesrTqVJRs1MdhTHLb7Rh8vzPrUNoMOGkSaiOVtVt0cbq
 o+3szM5Ofen8yOY1HU0KO3R+rxwKKA1uNfnhHRZvkU5jN7u+XNzY3fWiR+n2l+hIkp/EaMosYzK
 v2poWtu2l56zhdAztew==
X-Proofpoint-GUID: bMJtW2g1En8L40sVPeYEb0INUyNACZtV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Put the speaker protection and VI modules in calibration mode, number
the V/I channel pairs consecutively (the VI capture packs one pair per
speaker without gaps), and support up to MAX_SP_VI_SPEAKERS (4) speakers
to cover laptops with four WSAs.

Register for EVENT_ID_VI_PER_SPKR_CALIBRATION on the VI module so each
speaker's state and measured resistance are reported on their own, and
dispatch the event from q6apm's graph callback into
audioreach_vi_calibration_event(). The initial handler just logs each
event at debug level; later patches add result caching and a userspace
trigger on top.

The module event registration is scoped to the graph: the DSP releases
it automatically when the graph is closed on stream close, so no explicit
unregister is needed on the driver side.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/codecs/wsa884x.c        | 20 +++----
 sound/soc/qcom/qdsp6/audioreach.c | 90 ++++++++++++++++++++++++-------
 sound/soc/qcom/qdsp6/audioreach.h | 57 ++++++++++++++++++++
 sound/soc/qcom/qdsp6/q6apm.c      | 26 +++++++++
 4 files changed, 165 insertions(+), 28 deletions(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index e5813ed139b3..d0a00aced220 100644
--- a/sound/soc/codecs/wsa884x.c
+++ b/sound/soc/codecs/wsa884x.c
@@ -1933,10 +1933,6 @@ static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
 
 	guard(mutex)(&wsa884x->sp_lock);
 
-	/* OTP trims read back as zero until the codec is initialised. */
-	if (!wsa884x->hw_init)
-		return -EAGAIN;
-
 	if (wsa884x->pa_on) {
 		/*
 		 * Reading temperature is possible only when Power Amplifier is
@@ -2071,7 +2067,15 @@ static int wsa884x_tz_get_temp(struct thermal_zone_device *tz, int *temp_mdeg)
 	long mdeg;
 	int ret;
 
-	/* -EAGAIN means no reading yet; don't make the core poll the zone. */
+	/*
+	 * OTP trims read back as zero until the codec is initialised. Report
+	 * no reading rather than -EAGAIN, which makes the core poll the zone.
+	 */
+	if (!wsa884x->hw_init) {
+		*temp_mdeg = THERMAL_TEMP_INVALID;
+		return 0;
+	}
+
 	ret = wsa884x_get_temp(wsa884x, &mdeg);
 	if (ret == -EAGAIN) {
 		*temp_mdeg = THERMAL_TEMP_INVALID;
@@ -2084,10 +2088,6 @@ static int wsa884x_tz_get_temp(struct thermal_zone_device *tz, int *temp_mdeg)
 	return 0;
 }
 
-static const struct thermal_zone_params wsa884x_tzp = {
-	.no_hwmon = true,
-};
-
 static struct thermal_zone_device_ops wsa884x_tz_ops = {
 	.get_temp = wsa884x_tz_get_temp,
 };
@@ -2246,7 +2246,7 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 		tz = thermal_tripless_zone_device_register(tz_name,
 							   wsa884x,
 							   &wsa884x_tz_ops,
-							   &wsa884x_tzp);
+							   NULL);
 		if (IS_ERR(tz)) {
 			dev_warn(dev,
 				 "thermal zone '%s' registration failed (%ld); SP T0 kcontrol will read 0 for this codec\n",
diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index f66d3ff68a44..c7444f8598c8 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1436,6 +1436,22 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
 	return q6apm_send_cmd_sync(graph->apm, pkt, 0);
 }
 
+void audioreach_vi_calibration_event(struct device *dev,
+				     const struct event_id_vi_per_spkr_calibration *cali,
+				     u32 num_ch)
+{
+	unsigned int i;
+
+	/* A payload with no entries gives no new information */
+	if (!num_ch)
+		return;
+
+	/* Raised every frame; keep the per-event log at debug level */
+	for (i = 0; i < num_ch; i++)
+		dev_dbg(dev, "VI calibration channel %u: state %u\n",
+			i, cali->cali_param[i].state);
+}
+
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
 					 const struct audioreach_module *module,
 					 uint32_t operation_mode)
@@ -1444,6 +1460,35 @@ static int audioreach_speaker_protection(struct q6apm_graph *graph,
 					 operation_mode);
 }
 
+static int audioreach_register_events(struct q6apm_graph *graph,
+				      const struct audioreach_module *module)
+{
+	struct apm_module_register_events *payload;
+	struct gpr_pkt *pkt;
+	int rc, payload_size;
+	void *p;
+
+	/* No event config payload, the packet is zeroed on allocation */
+	payload_size = ALIGN(sizeof(struct apm_module_register_events), 8);
+	pkt = audioreach_alloc_cmd_pkt(payload_size, APM_CMD_REGISTER_MODULE_EVENTS,
+				       0, graph->port->id, module->instance_id);
+	if (IS_ERR(pkt))
+		return PTR_ERR(pkt);
+
+	p = (void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE;
+
+	payload = p;
+	payload->module_instance_id = module->instance_id;
+	payload->event_id = EVENT_ID_VI_PER_SPKR_CALIBRATION;
+	payload->is_register = 1;
+
+	rc = audioreach_graph_send_cmd_sync(graph, pkt, 0);
+
+	kfree(pkt);
+
+	return rc;
+}
+
 static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
 					    const struct audioreach_module_config *mcfg)
@@ -1454,18 +1499,30 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	struct apm_module_sp_vi_ex_mode_cfg *ex_cfg;
 	int op_sz, cm_sz, ex_sz;
 	struct apm_module_param_data *param_data;
-	int rc, i, payload_size, j;
+	int rc, i, j, payload_size;
 	struct gpr_pkt *pkt;
+	u32 num_speakers;
 	void *p;
 
-	if (num_channels > 2) {
+	if (num_channels > MAX_SP_VI_SPEAKERS) {
 		dev_err(graph->dev, "Error: Invalid channels (%d)!\n", num_channels);
 		return -EINVAL;
 	}
 
-	op_sz = APM_SP_VI_OP_MODE_CFG_PSIZE(num_channels);
+	/* One 32-bit V/I word per speaker, so channels == speakers */
+	num_speakers = num_channels;
+	if (!num_speakers) {
+		dev_err(graph->dev, "Error: VI needs at least one channel\n");
+		return -EINVAL;
+	}
+
+	rc = audioreach_register_events(graph, module);
+	if (rc)
+		return rc;
+
+	op_sz = APM_SP_VI_OP_MODE_CFG_PSIZE(num_speakers);
 	/* Channel mapping for Isense and Vsense, thus twice number of speakers. */
-	cm_sz = APM_SP_VI_CH_MAP_CFG_PSIZE(num_channels * 2);
+	cm_sz = APM_SP_VI_CH_MAP_CFG_PSIZE(num_speakers * 2);
 	ex_sz = APM_SP_VI_EX_MODE_CFG_PSIZE;
 
 	payload_size = op_sz + cm_sz + ex_sz;
@@ -1483,8 +1540,9 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	param_data->param_id = PARAM_ID_SP_VI_OP_MODE_CFG;
 	param_data->param_size = op_sz - APM_MODULE_PARAM_DATA_SIZE;
 
-	op_cfg->cfg.num_channels = num_channels;
-	op_cfg->cfg.operation_mode = PARAM_ID_SP_VI_OP_MODE_NORMAL;
+	/* The DSP calls this field num_speakers for the VI module */
+	op_cfg->cfg.num_channels = num_speakers;
+	op_cfg->cfg.operation_mode = PARAM_ID_SP_VI_OP_MODE_CALIBRATION;
 	p += op_sz;
 
 	cm_cfg = p;
@@ -1494,20 +1552,15 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	param_data->param_id = PARAM_ID_SP_VI_CHANNEL_MAP_CFG;
 	param_data->param_size = cm_sz - APM_MODULE_PARAM_DATA_SIZE;
 
-	cm_cfg->cfg.num_channels = num_channels * 2;
-	/* Convert the physical mapping to a logical mapping of the channels */
-	for (i = 0, j = 0; i < PCM_MAX_NUM_CHANNEL && j < num_channels; i++) {
+	cm_cfg->cfg.num_channels = num_speakers * 2;
+	/* Number the V/I pairs consecutively, the capture has no gaps */
+	for (i = 0, j = 0; i < PCM_MAX_NUM_CHANNEL && j < num_speakers; i++) {
 		if (!mcfg->channel_map[i])
 			continue;
-		/*
-		 * Map speakers into Vsense and then Isense of each channel.
-		 * E.g. for PCM_CHANNEL_FL and PCM_CHANNEL_FR to:
-		 * [1, 2, 3, 4]
-		 */
-		cm_cfg->cfg.channel_mapping[2 * j] = (mcfg->channel_map[i] - 1) * 2 + 1;
-		cm_cfg->cfg.channel_mapping[2 * j + 1] = (mcfg->channel_map[i] - 1) * 2 + 2;
 
-		++j;
+		cm_cfg->cfg.channel_mapping[2 * j] = 2 * j + 1;
+		cm_cfg->cfg.channel_mapping[2 * j + 1] = 2 * j + 2;
+		j++;
 	}
 
 	p += cm_sz;
@@ -1581,7 +1634,7 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
 		rc = audioreach_speaker_protection(graph, module,
-						   PARAM_ID_SP_OP_MODE_NORMAL);
+						   PARAM_ID_SP_OP_MODE_CALIBRATION);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
@@ -1590,6 +1643,7 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		rc = audioreach_speaker_protection_vi(graph, module, cfg);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
+
 		break;
 	case MODULE_ID_AUDIO_IF_SOURCE:
 	case MODULE_ID_AUDIO_IF_SINK:
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index ea8679e41488..062727d09612 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -697,6 +697,8 @@ struct param_id_sp_op_mode {
 
 /* Speaker Protection VI */
 
+#define MAX_SP_VI_SPEAKERS			4
+
 #define PARAM_ID_SP_VI_OP_MODE_CFG		0x080011f4
 #define PARAM_ID_SP_VI_OP_MODE_NORMAL		0
 #define PARAM_ID_SP_VI_OP_MODE_CALIBRATION	1
@@ -721,6 +723,58 @@ struct param_id_sp_vi_channel_map_cfg {
 	uint32_t channel_mapping[];
 } __packed;
 
+/* VI per-speaker calibration event, raised every frame in calibration mode */
+#define EVENT_ID_VI_PER_SPKR_CALIBRATION	0x08001511
+
+/**
+ * enum vi_calibration_state - Calibration state of one speaker
+ * @VI_CALIBRATION_STATE_INCORRECT_OP_MODE: Not in calibration operation mode
+ * @VI_CALIBRATION_STATE_INACTIVE: Port not started
+ * @VI_CALIBRATION_STATE_WARMUP: Warming up
+ * @VI_CALIBRATION_STATE_INPROGRESS: Calibration running
+ * @VI_CALIBRATION_STATE_SUCCESS: R0/T0 within range
+ * @VI_CALIBRATION_STATE_FAILED: R0/T0 out of range
+ * @VI_CALIBRATION_STATE_WAIT_FOR_VI: Waiting for the V/I level to rise
+ * @VI_CALIBRATION_STATE_VI_WAIT_TIMED_OUT: Gave up waiting for the V/I level
+ * @VI_CALIBRATION_STATE_LOW_VI: V/I level fell below the threshold mid-run
+ *
+ * Reported by struct vi_per_spkr_calib_param.state. The DSP chooses these
+ * values, so they are fixed and must not be renumbered.
+ */
+enum vi_calibration_state {
+	VI_CALIBRATION_STATE_INCORRECT_OP_MODE	= 0,
+	VI_CALIBRATION_STATE_INACTIVE		= 1,
+	VI_CALIBRATION_STATE_WARMUP		= 2,
+	VI_CALIBRATION_STATE_INPROGRESS		= 3,
+	VI_CALIBRATION_STATE_SUCCESS		= 4,
+	VI_CALIBRATION_STATE_FAILED		= 5,
+	VI_CALIBRATION_STATE_WAIT_FOR_VI	= 6,
+	VI_CALIBRATION_STATE_VI_WAIT_TIMED_OUT	= 7,
+	VI_CALIBRATION_STATE_LOW_VI		= 8,
+};
+
+/**
+ * struct vi_per_spkr_calib_param - Per-speaker calibration result
+ * @state: Calibration state of this speaker.
+ * @r0_cali_q24: Measured DC resistance in ohms, Q24. Filled in regardless of
+ *		 @state, so it is meaningful for both VI_CALIBRATION_STATE_SUCCESS
+ *		 and VI_CALIBRATION_STATE_FAILED.
+ */
+struct vi_per_spkr_calib_param {
+	uint32_t state;
+	int32_t r0_cali_q24;
+} __packed;
+
+/**
+ * struct event_id_vi_per_spkr_calibration - Per-speaker VI calibration result
+ * @num_ch: Number of speakers the result covers.
+ * @cali_param: Per-speaker calibration state and measured resistance.
+ */
+struct event_id_vi_per_spkr_calibration {
+	uint32_t num_ch;
+	struct vi_per_spkr_calib_param cali_param[];
+} __packed;
+
 #define PARAM_ID_SAL_OUTPUT_CFG			0x08001016
 struct param_id_sal_output_config {
 	uint32_t bits_per_sample;
@@ -1059,6 +1113,9 @@ int audioreach_gain_set_vol_ctrl(struct q6apm *apm,
 int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      const struct audioreach_module *module,
 			      uint32_t param_id, uint32_t param_val);
+void audioreach_vi_calibration_event(struct device *dev,
+				     const struct event_id_vi_per_spkr_calibration *cali,
+				     u32 num_ch);
 int audioreach_compr_set_param(struct q6apm_graph *graph,
 			       const struct audioreach_module_config *mcfg);
 int audioreach_setup_push_pull(struct q6apm_graph *graph, phys_addr_t bphys,
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 968fb7898aa4..c410e2f6e6a3 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -562,6 +562,29 @@ int q6apm_get_hw_pointer(struct q6apm_graph *graph, int dir)
 }
 EXPORT_SYMBOL_GPL(q6apm_get_hw_pointer);
 
+static void q6apm_vi_calibration_event(struct device *dev,
+				       const struct apm_module_event *event,
+				       int payload_size)
+{
+	const struct event_id_vi_per_spkr_calibration *cali;
+	u32 num_ch;
+
+	if (payload_size < 0 || payload_size < (int)(sizeof(*event) + sizeof(*cali))) {
+		dev_err(dev, "VI calibration event truncated (%d bytes)\n",
+			payload_size);
+		return;
+	}
+
+	cali = (const struct event_id_vi_per_spkr_calibration *)(event + 1);
+
+	/* Bound the array by the received payload, not by num_ch alone */
+	num_ch = (payload_size - sizeof(*event) - sizeof(*cali)) / sizeof(cali->cali_param[0]);
+	num_ch = min_t(u32, cali->num_ch, num_ch);
+	num_ch = min_t(u32, num_ch, MAX_SP_VI_SPEAKERS);
+
+	audioreach_vi_calibration_event(dev, cali, num_ch);
+}
+
 static int graph_callback(const struct gpr_resp_pkt *data, void *priv, int op)
 {
 	struct data_cmd_rsp_rd_sh_mem_ep_data_buffer_done_v2 *rd_done;
@@ -585,6 +608,9 @@ static int graph_callback(const struct gpr_resp_pkt *data, void *priv, int op)
 			client_event = APM_CLIENT_EVENT_WATERMARK_EVENT;
 			graph->cb(client_event, hdr->token, data->payload, graph->priv);
 			break;
+		case EVENT_ID_VI_PER_SPKR_CALIBRATION:
+			q6apm_vi_calibration_event(dev, event, data->payload_size);
+			break;
 		}
 
 		break;
-- 
2.53.0

