Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129318;
	b=Qk4AlAl3dgipUCc3WAC/0jepba49u9IQFvgToQjL6I0UAW1fKUmLqCcZaZpJaocMpM5Z
	 5CHW4U9LW+vSOgj70u0NLHUdG56KZNX2b+tezQFCXSevbCYlnZM/vF0w6Ncd4BFxTM1d4
	 kcAse5kWW4zQdY6c5ASOuy3LvYcTtFpnyGNk3INSdVcYTk86tLkaGtPEynofPAOSGNGul
	 kzyvK612tLHyGujFdI8k1as7qflIM+hYpj40dtYpVJ4pVAy5RN8JjtzZiGWkKkQx8E3yd
	 cJ4XkMNepAUIWde8zgVfDh8euOxW7FpGCqq6eNCyZwhdfsvpoN9ikHeJ/GzsusNo11Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=F+L21FTarZ4H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=;
	b=VfGTgjPUWNStCg10+9S7EjpzYHVa4yeBqFxY8L3xiLx/rwc4XrSUcJSeoQ10Jf9SxsxL
	 xfz+V4GDKNzHbOM8Sw2sk95COVzDz/Hd+1YIn/RnKprr1eDIlLu0Nwfk1zZbRTesHd4UI
	 6h0KskLidT87047UCmJbkXyLWPmOp5u9PX62siOxZnbFa8k4WKKYo0M8PmV/X66b9SgV7
	 52y/RBedUZoRZstCLKcXlPRtTXX3enpSU6MesZx6iMoQRNx6p7eAeMB1lbHgLismFcoYn
	 /0BeFEJcFkrhraWAHsn75lkjG80Z0OjHlrFCtqfTzP95F4Ma2vKvL12sOj/fk5x0cCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="h6JEY/3b";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BfgLexnB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D78606CB98
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D78606CB98
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h6JEY/3b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BfgLexnB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ7YH1722707
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:48:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=F+L21FTarZ4
	H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=; b=h6JEY/3buUS44Ngdgw5VSCSb4Ao
	oEB6TOSXPAcnd+xRirXzv19PK7wajkvjFcn89R5CVDkWNiLQmWfwc/XA7FNktDs4
	ig5xknN/5/ZQGlD0iaxoV3dhlHOxkmmJfWKgOMiZhu22ulE7WfXG3MUx/aF8eWNi
	uybdp/oI8ZDxxPNe3izZ1knmysHfITTMgIKdTGafnFneMg8b/8ruUDHHtUTUtuaf
	GNi40OXAdFf2CodbAaMYX1u5CFACGdwrx8hx1pHxPHfZd7+SIc4ZB1MpyotpcYEF
	V1GkFzIwgnw+KogBePuAJxEzy5UNuUuVXE1ZCrzcj1zHjj6oyojkOlN02Iw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhfrx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:48:37 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-934963b2bc0so2007575285a.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129316; x=1796734116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+L21FTarZ4H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=;
        b=BfgLexnBdPMr1hmi5pKakBDhs9FTK2gyO9YyOBmE2CNy1zFq1xEdEANnLBf8ZlA13c
         tqOc+BmKZsb7VPFrEJ/zEVe1X068iih5Cbg7Q/AReDeuVdozm1JzA36inNd927add4cy
         whbYL2JBujyMnCEWCbT+39a+AZeVOvkWgERNvzX28Oi7xRd8pkBFRM9UZd8EM9Q0NQFT
         fCZNk7zrf0gGITHDvJon6xroBB08Ov8eH03BbYP8ou3Icu2kYDsfvQz/cw6mqjagW2cK
         d/k6cZgYLHoS6yQ8MTwwh4bIG2oGftWanH/ub/rrp3gG7B3fSbkz1jU75ToklOAp3gsA
         QEVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129316; x=1796734116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F+L21FTarZ4H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=;
        b=dxA51xBhLn3DHrh900IV4kmRXRvjHZRWFiv0A28zir2YurtMcQSq/qXc8ar6Jp2zwW
         zJIllTZuvoZKzelmvnF5cLeLmDrg0T1tZdPNty36JC4/ZfE+Lawsb7DCi3/0M72l8+TY
         V+T7gaDVdODvrfDiG9Gh5pxG3YL1xGUNT9SrNTzSSTXw1gf8Oy0TMJgu2J3jgxyadxhQ
         t36HMYh8OfkH1s8jqs0G3MI+TXmRO5vuAwXHQMp6RV3uOd2DZB5O6r6iUOGaz6ZaiewS
         FZqlIpcdx04kjOmo3MF+bMdpA+UyShRP8q8tK3c/ss3BJlRbbi5p6gycqTEb74Zdqtm9
         PUhA==
X-Forwarded-Encrypted: i=1; AL+hErGDLkkzIKKX6N+AnsQFlXxuGhJa9fidBPJDUs+WUNq7Ym5gPLIAewpD3eTNF+Br/TTH7BmhLrQHHCBIano=@vger.kernel.org
X-Gm-Message-State: APuU4Z94U3WptaTXxlrGA+XFOaMrH7Z7ze1T1yKyld48hkt5cUnhjveN
	s58PlOrKr/IaL91nqF1GqcHOfb9/1XuWedTFzv8GxQ1nPCJ9GZAIlkLdrpEtb0rNZrDPl0Zk1iB
	ZKyuoNt1EzirRZTXx5HJuwW5h3z32OHEXhyLeJcjUOyTak4pLtLH8arrQMqSmig5mBDc=
X-Gm-Gg: AZFdTZem6Nj6eEyTSrFAqnY43B6x2RwHO6pp7cP4mAlgYJ0b/UrGGr+syeE+VsPHdr3
	ykMgaGcKMrCyXLD1ez59WZrT11brL7HWm/nmaLl60VsIDQqzBZc7WzOsGpLYq5T3oPnqvC4jSqd
	RYTdUWEcaaxY7mJJrSY6qHdcSi5UFXW0jkt7Bv5f724PVKrDpPogC38AAnGL6ghiML5c0IEGIYN
	x8LHHWpNU0h2CDg+ilz0XwombxMvZ1HGI1H5bcIkGfNNU57II6VG8+CZ27yRIhGa+q2+JWPskgN
	IWO+TVW5xYKY/hRQ2zkMEH6iqFD+T0xKr6qXRdy33A4lyiXBNnLp1w8gVPRXDs/orwBoe8TUfeC
	BIgUpFR3XiMwWgZUTu/psDQ5iBk9lQUsvWK4l/lagF13nvwX7DPkow0KW6EbMLyCg
X-Received: by 2002:a05:620a:bc7:b0:93e:c12c:4402 with SMTP id af79cd13be357-949bac8ad54mr7223442285a.79.1796129316388;
        Tue, 01 Dec 2026 04:48:36 -0800 (PST)
X-Received: by 2002:a05:620a:bc7:b0:93e:c12c:4402 with SMTP id af79cd13be357-949bac8ad54mr7223435285a.79.1796129315810;
        Tue, 01 Dec 2026 04:48:35 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:35 -0800 (PST)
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
Subject: [PATCH v4 20/24] ASoC: qcom: x1e80100: carry WSA VI feedback on the WSA Playback BE link
Date: Tue,  1 Dec 2026 12:47:49 +0000
Message-ID: <20261201124753.196748-21-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: FTAHGIlKyhVRZAT-9YY4Srk572jIn79E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX66uEHiOxJv+d
 OwhDPqVussG/2CqUWXFKow5b9EYpFgGBZE2lb39aq+WkPCVXQpRqcM84Mm7nbWGb+a/sYv8t74J
 V8zSmOldj4UAVsjx6/RrVjrJZrPjqiatJviFNhRITWWuavkntOtNGjfBz7rDJVLFuxBTxV3GvDy
 XE+y+RuJe89iWIGY01D7BkCoxJtxo4XVXscV0wYZN7uwxKPGquUDX+lyYczpRGPoD+W88R3qbvz
 XxWzduHDLXzT3PYxa2njdJLjeom8Yy/D/BEFahclMqfArMF09hpxTgnTTNvhoNI+DOZRCjTOx6Q
 6vOLuD9/334nM61tE/pJ2cpXuII9jmrPv7g0/L8j5ivgxWOzkFXUvqEPDu/68m2KSwWCyeoVRM4
 jZf8Ir6G1zErEEj3wAloRefloM7p1L50cyu88uXEYD2fFlFw4u1TQ5pPnLEcgTyNZNZ2OoCWVQB
 1CWFVJ3aVXDSY5mIS/A==
X-Proofpoint-ORIG-GUID: FTAHGIlKyhVRZAT-9YY4Srk572jIn79E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX8Ss14JdyWKUV
 3L7xflmexvAy7OGD60D9ggYQEQYEoq7aO+40zu6uck8oGZYriYdE76Iafema3nldJVg69A3qHkM
 mdVXHPF1450Q3XwulKEe7YRZWp0Eb/o=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec225 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=XkUP1P5AsvUOVAuvPJUA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

Speaker protection needs the WSA V/I sense capture running whenever the
speakers play.

Set multi_direction_codecs on the WSA Playback link so it can carry the
VI codec DAIs, with a params fixup for their 8 kHz, 32-bit format. The
core's capture stream events for such links power the VI widgets.
Nothing changes until the DT adds the VI DAIs to the link.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/x1e80100.c | 50 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index c927672eaede..3262fa39ceb9 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -6,6 +6,7 @@
 #include <linux/platform_device.h>
 #include <linux/soundwire/sdw.h>
 #include <sound/pcm.h>
+#include <sound/pcm_params.h>
 #include <sound/jack.h>
 #include <sound/soc.h>
 #include <sound/soc-dapm.h>
@@ -85,6 +86,28 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 	data->jack_setup = false;
 }
 
+/* VI codec DAIs on the WSA playback link run at 8 kHz, 2 ch, S32_LE */
+static int x1e80100_wsa_vi_params_fixup(struct snd_soc_pcm_runtime *rtd,
+					struct snd_pcm_hw_params *params,
+					int stream)
+{
+	struct snd_interval *rate =
+		hw_param_interval(params, SNDRV_PCM_HW_PARAM_RATE);
+	struct snd_interval *channels =
+		hw_param_interval(params, SNDRV_PCM_HW_PARAM_CHANNELS);
+	struct snd_mask *fmt =
+		hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT);
+
+	if (stream != SNDRV_PCM_STREAM_CAPTURE)
+		return 0;
+
+	rate->min = rate->max = 8000;
+	channels->min = channels->max = 2;
+	snd_mask_none(fmt);
+	snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S32_LE);
+	return 0;
+}
+
 static int x1e80100_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 				     struct snd_pcm_hw_params *params)
 {
@@ -181,6 +204,20 @@ static const struct snd_soc_ops x1e80100_be_ops = {
 	.prepare = x1e80100_snd_prepare,
 };
 
+/* True if any codec DAI on this link has a capture stream (i.e. VI feedback). */
+static bool x1e80100_link_has_vi_codec(struct snd_soc_dai_link *link)
+{
+	int i;
+
+	for (i = 0; i < link->num_codecs; i++) {
+		const char *name = link->codecs[i].dai_name;
+
+		if (name && !strcmp(name, "VI"))
+			return true;
+	}
+	return false;
+}
+
 static void x1e80100_add_be_ops(struct snd_soc_card *card)
 {
 	struct snd_soc_dai_link *link;
@@ -193,6 +230,19 @@ static void x1e80100_add_be_ops(struct snd_soc_card *card)
 			link->be_hw_params_fixup = x1e80100_be_hw_params_fixup;
 			link->ops = &x1e80100_be_ops;
 		}
+
+		/*
+		 * The WSA playback link also carries the VI codec DAIs when
+		 * the DT wires them in. Only advertise multi_direction_codecs
+		 * then, so stock setups without VI feedback do not pay the
+		 * extra TX startup/prepare path.
+		 */
+		if (link->id == WSA_CODEC_DMA_RX_0 &&
+		    x1e80100_link_has_vi_codec(link)) {
+			link->multi_direction_codecs = 1;
+			link->multi_direction_params_fixup =
+				x1e80100_wsa_vi_params_fixup;
+		}
 	}
 }
 
-- 
2.53.0

