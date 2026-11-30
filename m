Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073828;
	b=kuSY+LOEnXTc0xweDhzgSkB2iFxZHJI0jmjTjBQwb/kdnO0dUtEBaEeIExDSry8hC3hY
	 dzdkr12EWarG2kZVdCZSABICgFrxxi0fRMNwMoUelHFum2Tqgy2+f7G4RA0TBTrSyq9hL
	 pN57cHk7v44w2cnd3g7NeIABME548plu+43j2ncEROle9u+WKY+X90XkVtU1/A2qM2k9a
	 zO5YamkQp9SbJqE95QzSg3wsc02eP1Mlcvn6GkkVMRfyCIxdeqthXUA587SPwPM5CvemN
	 n57MOl2CKVDOijBsnzrti50Kkoq/jW1uAlgL6xKJwAu6bkhWmA/0KJZQi5tbO0c+7CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F+L21FTarZ4H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=;
	b=sYO83q2m75kHmNzOmnhs6PLpTQWw+wOeI131tMwWC+PtOcReXsi3RLN48rw5KmlVntIJ
	 w7ltI6mbhyB4MEoG+MHGKypgSmsXPnuCua/5H9WmhlPfmkKwXHWgD6qTyI+68I9de6z6A
	 y1JS73DV52o215lrY/TZNQi/rvQ4LZoqvV5GWm0FN64PTo5JndKwnMjFJlxY7bP6FdJ1O
	 rxdSW3fOsvoEg3qsehoAGChfX0HhQy8ZByZscMEyknfksASdEX9yrctUMBx7UCFyjwhWK
	 l6F8ZuwkAFGUktRh1ImH2IaD2Kpe256sQamyQW6mXSnU/msQqz6CuIq45EOKp3GzVPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TZ4bFOLo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VH6C0dtj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65566606A69E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65566606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TZ4bFOLo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VH6C0dtj
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQMNw3467878
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=F+L21FTarZ4
	H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=; b=TZ4bFOLowxWy94xZ5UWCamJta5t
	t7VLc9bnxsnAN7PeHgo6xZ7K/twIsZNYwYfhzOMREJZKiyBCzP1/7aRUS0j9Axry
	lZXbBtwvu0aBSnsmMpHm0JUEpK8TIh4fVz5GbEwdr4pC9Cu3RSm1eXM9LKXD+gu2
	PS7fsFL1pByecw3kjoCAr5OJeq65JhQ1QFKCJXB8McMavTWdXhc9KNHp9qVagmNr
	X1mXZPpDASUdw7eMGl2tN8mpqDBya8T+w1o1+ZPXOHxYmkeEQdlVF81JhpFDyOKf
	AmKG5Qt7q8f1j5Wkx2i3e5ISlvclyXdteF018ZK/B+2W/e/9yQkUTis8Y1Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgrbnc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:47 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so2091193485a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073827; x=1796678627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+L21FTarZ4H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=;
        b=VH6C0dtjHaX5MWAVcuPVhTCXIfXWfMloJEE6CuTmWeR7LHQz++no0x4wSf6ZfI54dO
         64yRVu5Qa+1uYvdbQgJ6LjW5LjUptdXcLkDqveh7S0dGBKaCtJpbKbvMwucFeR+9TlZJ
         cIhzJoscHMG0Nz1mQoFNb1q0ajtGtf1qKzwlBTeIAqshLkieSTDfVnerCu2VctkKLWdU
         xb5NywIwyAuONB0xVcWufgEQaRifH6psVs67XZhIrwwQxTze/2xlHHA6tkC3W3s8F+gE
         DgjMbep0LRHnKydBhHqfKE+SlL2eCWdYiPDPUI4j+cwv2AAuoAJdxEg8j7MvLD0jYvb1
         XB+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073827; x=1796678627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F+L21FTarZ4H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=;
        b=ahGpmbgqa0FdkZE2b4hBBUyomP2LAMX6Da9QTqDwusq9OIktR2hQcXYYkdjSg/IhsQ
         DUYr1H5EHjvjffdycfzJyWFDDS6XItziL11CYYqKZY2rPx/EvlT6j86mQJ51X01ZWIbt
         i6NOQK4CoAXh8Z34peIPBNyBLOwdW0Wl3zq+1zt0plsdq9Jy/iFKZ2FjALmWLHQx81MK
         LO513hsHvlsoYV4qKO0T6h/6tkeIM17ML8hYBJoFwzCpWZj7HjZSqrwuEpEhRfyrctWI
         zQFuBotpACH/0AlPEp2YY948RLBQe+JHeWPqPDdw0Pr8Xp5XdmuG686ovSZGrvo91qdi
         HCzQ==
X-Forwarded-Encrypted: i=1; AL+hErFGjCerN4GTlf5atibcQiJQSpS3iG7o5Mpa3cN4WHaWaCT9VT/SZ8y0Bjf4iYhJNJ9tYOmr+9VEM5eAfCE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ox9bfE8odm0tw7Plu9UCDPaalhoO16ekFZ9p0Pn1mlh7x8P5j
	26Rlmij2jGGLCIu40eHYgY0j32QeILGl2PONpgYm5bP9B1r3YYgzQzQGr7qrpAxDYUmTSjGbFuH
	HV/Ou5v1bDyaVvljai5LY0JdEOQOoP/vkBRLF/4lHEOl/m4hiRStVUog+ndhm+d6q9bM=
X-Gm-Gg: AZFdTZeux2a9poQkYqp8lUJ/fG+Xq3d/jnGXNrS8JvWMOfHoP5pEQMgX7b/cM4zEO3K
	8XCQvj/ct5UL/5slkSb5f+NL5GQ9jq84HtGwNUz2/UKC+7CyXVIXMjCjCDO8dyDPL/U3tk4+tiK
	fAjUeeAt8+5ZXuM4Puer5IIGAW4kYyM6r5+kEgf0jLuyLs4fE4Iq8gIYgEIfu+hIVIH+zVKCp9W
	/8u28eddXTBMHROK8hnFlPuWCQOBWlH10AUWOxijV/HcA0DknVA75Gw849WnYhj0XYxienEknFl
	mI2NpggFsAj6yI3YcFZ6jcoVUCapRSzfBdEuznaJ9by4vruXI4qU9iTGF6Vzn39yAV9Gp1xenpa
	FWoX7I9LeabL8Dq3Gp7RV1cF/gicNWmU3nX8QOWpdEkLE8TaqBUp5FwT2dwCRVSqw
X-Received: by 2002:a05:620a:448e:b0:949:7774:9824 with SMTP id af79cd13be357-949ba8481dbmr6057223085a.9.1796073826589;
        Mon, 30 Nov 2026 13:23:46 -0800 (PST)
X-Received: by 2002:a05:620a:448e:b0:949:7774:9824 with SMTP id af79cd13be357-949ba8481dbmr6057217485a.9.1796073826089;
        Mon, 30 Nov 2026 13:23:46 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:45 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 20/24] ASoC: qcom: x1e80100: carry WSA VI feedback on the WSA Playback BE link
Date: Mon, 30 Nov 2026 21:22:54 +0000
Message-ID: <20261130212258.7376-21-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXzlCYYFG7jZZe
 Tl3wWbnzcyWm12yMQ09VTXGrxvxJvyq9s1aPtwN7j41ugpL8XJNqHACgzvEA9SWWrSbHhXuUeW9
 BAnELuE6O3Eul+aUAnt8JuVNV6PW6fgX2LqWMESL4d6I2EWQT9axXNVsB9IM0xxoqjhy1vaM9DK
 +AipGPZgwyndfHtjVztEjyi8J5qZxYx6+hLb/xXNrNymMDpgHRAUMhN/beNZp6GuIHCjvGtxOsT
 BpRnMAm3acMSvZuTmgZ12kbVUlfXurHSEDkdD+HX6nhchDb2Tz6ScDveT/GtpYkhyY7Dtdm7Fdg
 CmAxdAJe7sK1GM5Izmlq9ZXBuzTFV2opHmTAp5IWQvNfkrmgukDeZU99MmHBS2Wazxv+V0XkGtS
 LPAbH+1aUIQQ4TtwTWj4ZuVCMB3H0IvwmMpVOYYEKASDTgsXkuQfEirleUOsGCmGAfmOt2MMRV/
 oaOTm+yfe5ge+tOxPFQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX87CP5+bT6gFW
 ++jKqMa+d9gdXoe5AmgtBEmYIrheK5rSzfhnGZLng7AEIiFWE7uEzvx/FsuEWBt/DaNbkJVGOID
 rfFJtIHhLZ/mfeWLw4cR3U1Q5dzh7hg=
X-Proofpoint-GUID: GopmAZqXjuJEJyHjBSVyf95N1Q8RvxfA
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0de963 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=XkUP1P5AsvUOVAuvPJUA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: GopmAZqXjuJEJyHjBSVyf95N1Q8RvxfA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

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

