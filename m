Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383897;
	b=L9dXM5rQvenqEGETbbvvg0Gfqmo7PNRDW/pqXlhE+7Oq2TqPuxkUfBJHNmQDEPwoeWip
	 sP+S8/1oi+DV1JGQi0OwBRSwooYUZWnvBUfBYVQI2FsCk29B+Njh33Sg7lyUcHZ/IcedB
	 +LyWWkaeaW5Oq+qFRUEzbUnyZfAuh7wOjKNucj1Hb0zDnuDVVA65PKKLCgozGKM/dn0Nd
	 6IPvTVpIPPrFzt7AB1gbYkBzNFBixfSjn7fVxkvr/i2BjSmUQ83E6fjXrZ5m0Z7n6UOWk
	 CF7sa39uppWa68vHXbCuq4RkSdS4qj4dM88rd79ThvlKkZqHHXfYXwvBA9joBbCi/HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qOMPDqhbroLMB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=;
	b=Agrjv2XVYRxGGg2hvK64aD/JcckHOWaO+oKdUiBBRBu0LzgnONI3Em8MNTs5MQbgnMTK
	 GnX+xDoNQHuizjZ7Ten2WxnUiFBEFa1fq6WDi5ztv520kLJd5ubRlQWENTPMK1X/Dcwc2
	 ZPQ7XERuCRCPBVFBb1wLHftzL/7YsOBycJDL1nfCGrrJSiKB94L4E41UVfLd7tJFdUL3/
	 9WAhF6YKUKvbDuYGXDCu05bFmN/VVoZ7L+RjCj3MfMb7yRvBAmFWaCZkNAIyzi2wtTag2
	 LvNrR7eVNbFgH4pqgZ4QGMqfr/RbrHbpjw7vdq2H0KamEmWW7TL9iQ2sb17pkbr8gcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQC+Zfjg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqld1q55;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A17606A698
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A17606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQC+Zfjg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqld1q55
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BICTX2861518
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 11:31:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qOMPDqhbroL
	MB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=; b=QQC+ZfjgiICwck8iXuolUuRAlE4
	EWlX3TXLLkujSVr/jtGlMpFpVliOkQmGADsYgYBXHNj++o+VJ3NBeFnjNY1fSLRV
	IZwJQS2oxQ+63hh2fxL4U4839Q5NL4K/PaVG88UghbhSPqmhgZq2+5SHMuLWaPKK
	oAJmX1CTIxltXvzRcummemovpL0q2m6zdHZQr5IkDj+x1KsMzqgELtN8DPAzaqSQ
	jWWUuu67e3J/wz7v4Bi4dUWV6ZEF0Z4xAn20Ml7ehSMKORIPpe9iKuvXpdsXG2G+
	mBwGncGAY9U+pgZy25Rlq+IbYLm7ov+pmaN+GyOUQ1gpv2TSd9AysoUvUWQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qh4rr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:31:35 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949dc497896so87968685a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383895; x=1796988695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOMPDqhbroLMB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=;
        b=eqld1q55uZJ22TBEX41M4Z7s2WfrTYFjCInip7tw0L88GXNzUMlMB0Plbw4U+d8BEx
         oo/olB4/6dI1yOVG9gw6u6KvbRG0MqmNsDY/N0TtBNxxzLoDt0YnnpIjygL00TOQiD6G
         D2JBEVi/UYeMO07ccmbbty5PmQC6h2t/woULC7ff8B4MooU/b7I++bhkhej2B8XERzrf
         tQ40wSaqzTKcKZTutsa6eqno6cbYqiP8NsApQP86ppmgJi2j3/KPjS0sL6+ERk8H/9Pc
         JQp/IJhVx5kPwgfNWVZTt15Rj0zpEKzC9dq4prvMW52+/VREnKmbMR2KvYyxx6bedVfR
         VEJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383895; x=1796988695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qOMPDqhbroLMB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=;
        b=niOkEjYaq+MBNmmDAOZjn0S/pE9AsJ7e/tiYGK7fNrA2KEcy14vW1aU1lVk0Wg91WD
         HgwyuRDL5Ud8+C+R4WiTyevmNOuwUwh8ghywJs/YC7HaKmA8ndlEGsWyS7SmONSbAGmu
         WJWdEEyeRHLheSvNZDKNOf4V9GLN4ir2Mijuc2XThtyuJwjvqbB+8To0lSLHReUxlSyV
         C303itX6iZaCtgA3UdYClP6nV9UnaOIL/UapjyZIbRImqPJkYrxfUO+rNHZQIClyJcJB
         lgq5du+Ov+fk+NxXi40/wvzqHusZ8wO784Tbmw37DYYydnIn1vGjXCDvhBEIxVVYqOYh
         SdTg==
X-Forwarded-Encrypted: i=1; AL+hErGuI9cl1ZdQ5D/nAszKngtpMCX5dEus6Kdjn2rmdz0rr97qW5Rvynko7jaJTRL8w8JbDKzgs29fc5GusfU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oVZH2bX2X1jvgR7rr323miN++1u7CY86HKZo4lglCxQcSkB4+
	Z4eNczNxQkuKpA+kvo1W7SjMQ9+I1AQWS3BxOnSgH9iay8GH4ytbvkEnBWYhWo4+ESlLrbOAOGW
	FjCXj+3RwGZr+lb4D8qbnTFWcW3xtxIUBNIZhZpM9tYgzzmJIOjHJdfweZ1fq8jw/svE=
X-Gm-Gg: AZFdTZcgEJSWjGRj98GDPrXY4bMv6rq1k6yyOCqZ4fzN3BC3LDKvEtD+aM5FwVfp/lI
	oi6YpkkGM+eyWhrSCIik6/6DNX98Ga5mVgJ9A1swF1oXPLS7kIpVNIyb7KjYap+NkJZd73txHDG
	f2v1DSH37mhf3efsav328zxtGSSySSPfBc/tJie+0EBITGgO/0Gvu6Zh3zcdQAowqLlePTLsGra
	1vHOkJh3iDHf2R7B4TDW9G4I6XT6ywzN5RdJPhyILgL0CU+6keW4/vUmav2FRWa4JT/Skp2jG5r
	A6JzCEY+o12bUACkDypqGg4yw7JovfIOUB3Z/XXtLZ3LBMjnqiiA8ZAinvVUMggUxo8sNShJXx9
	E8AzR85LLE7yeIVk6HONCKX6sSxjW4cSs56dNyg2IBqDeaTZqcLOPUepzEJ6KS2bX
X-Received: by 2002:a05:620a:1b8a:b0:94a:adc:835b with SMTP id af79cd13be357-94a82f1398fmr212511285a.83.1796383894772;
        Fri, 04 Dec 2026 03:31:34 -0800 (PST)
X-Received: by 2002:a05:620a:1b8a:b0:94a:adc:835b with SMTP id af79cd13be357-94a82f1398fmr212505985a.83.1796383894289;
        Fri, 04 Dec 2026 03:31:34 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:33 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>
Subject: [PATCH v5 08/24] ASoC: codecs: wsa884x: register the die temperature as a thermal zone
Date: Fri,  4 Dec 2026 11:30:44 +0000
Message-ID: <20261204113101.1141644-9-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b12a497 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=tVp_3sND4Aq6qzMKA7wA:9
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXy7EMAdZixbRs
 MPswNpPGnV9MQuzv3TpN2uCg3q+qGMEM2R/y5yZuSBwkPYQ8NJJ4WrXHTv3Swqy0gfZtSziJm+E
 JcTRqwqgXNQeCDWjoTLTc4MSngxJJ+U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXx9vEjV7RCP4u
 xMqy5+RE3/n4zG6OzfN3STGh/YIqeZkq55DTmiEQui2W//Us+G1nU6EZd1Em0ur5TixnzIXdt3E
 8txh5vTvdmZS1RwH6LGCsNsBReReWzzrf9/53dIT+FQu8j9cOHPpElrdVElLcBH6zgAlFAFp6J7
 6xoPuGAYjsv0tCtuzAkz31tWpgUq3MxKduuENReWOURGxJntmAvd0xdGQUKxB932fs9RPXQNizI
 3KJDigRUcOf+RmOxsZRN4vMivpnx/kxEeVQaDrFP5rf9mtJ5OAOADYzMOmegW1c59D+MkFFqDBa
 Ny3pe17UgCdmkWUcgi1gWK40+tAugKpogaORBXS7KQnDqCGTiOJXmm9pC+zkQZHdnye7MNITnvk
 TSX3VlURuB2DL5dNG6tMttR0AvrQDr0jWJDZabaFfA03zPH+oBHIcwQNksGGPUn9g+RPYDk2pcz
 +QG9zB2tKN7i6UkYiPQ==
X-Proofpoint-GUID: Bewbrf55QEWVEfKFqgr9JO7beCnjuvsM
X-Proofpoint-ORIG-GUID: Bewbrf55QEWVEfKFqgr9JO7beCnjuvsM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

Speaker protection pairs each speaker's calibrated resistance with the
amplifier die temperature (T0) at the time, but an in-kernel user has
no way to read that temperature.

Register a tripless thermal zone over the existing temperature read,
named "wsa-<bus id>-<unique id>" so a user holding the codec's device
can find it with thermal_zone_get_zone_by_name(). Until the codec is
initialised, and while the PA is on with nothing cached yet, return
-EAGAIN to hwmon and no valid temperature to the thermal zone, instead
of a plausible looking zero. -EAGAIN would make the thermal core re-read
the zone every 250 ms and keep the codec awake.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261124071812.oiRgQnHg-lkp@intel.com/
---
 sound/soc/codecs/wsa884x.c | 82 ++++++++++++++++++++++++++++++++++----
 1 file changed, 74 insertions(+), 8 deletions(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index abf9d88ec7a8..e5813ed139b3 100644
--- a/sound/soc/codecs/wsa884x.c
+++ b/sound/soc/codecs/wsa884x.c
@@ -23,6 +23,7 @@
 #include <linux/soundwire/sdw_type.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
+#include <linux/thermal.h>
 #include <sound/soc-dapm.h>
 #include <sound/soc.h>
 #include <sound/tlv.h>
@@ -1779,21 +1780,19 @@ static int wsa884x_vi_hw_params(struct snd_pcm_substream *substream,
 				struct snd_soc_dai *dai)
 {
 	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
-	unsigned int num_ports = 0;
 
+	if (!wsa884x->port_enable[WSA884X_PORT_VISENSE])
+		return 0;
+
+	wsa884x->vi_port_config = wsa884x_pconfig[WSA884X_PORT_VISENSE];
 	wsa884x->vi_sconfig.frame_rate = params_rate(params);
 	wsa884x->vi_sconfig.ch_count = 2;
 	wsa884x->vi_sconfig.bps = 1;
 	wsa884x->vi_sconfig.type = SDW_STREAM_PDM;
 	wsa884x->vi_sconfig.direction = SDW_DATA_DIR_TX;
 
-	if (wsa884x->port_enable[WSA884X_PORT_VISENSE]) {
-		wsa884x->vi_port_config = wsa884x_pconfig[WSA884X_PORT_VISENSE];
-		num_ports = 1;
-	}
-
 	return sdw_stream_add_slave(wsa884x->slave, &wsa884x->vi_sconfig,
-				    &wsa884x->vi_port_config, num_ports,
+				    &wsa884x->vi_port_config, 1,
 				    wsa884x->vi_sruntime);
 }
 
@@ -1934,11 +1933,17 @@ static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
 
 	guard(mutex)(&wsa884x->sp_lock);
 
+	/* OTP trims read back as zero until the codec is initialised. */
+	if (!wsa884x->hw_init)
+		return -EAGAIN;
+
 	if (wsa884x->pa_on) {
 		/*
 		 * Reading temperature is possible only when Power Amplifier is
-		 * off. Report last cached data.
+		 * off. Report last cached data if we have one, -EAGAIN otherwise.
 		 */
+		if (!wsa884x->temperature)
+			return -EAGAIN;
 		*temp = wsa884x->temperature * 1000;
 		return 0;
 	}
@@ -2060,6 +2065,38 @@ static const struct hwmon_chip_info wsa884x_hwmon_chip_info = {
 	.info	= wsa884x_hwmon_info,
 };
 
+static int wsa884x_tz_get_temp(struct thermal_zone_device *tz, int *temp_mdeg)
+{
+	struct wsa884x_priv *wsa884x = thermal_zone_device_priv(tz);
+	long mdeg;
+	int ret;
+
+	/* -EAGAIN means no reading yet; don't make the core poll the zone. */
+	ret = wsa884x_get_temp(wsa884x, &mdeg);
+	if (ret == -EAGAIN) {
+		*temp_mdeg = THERMAL_TEMP_INVALID;
+		return 0;
+	}
+	if (ret)
+		return ret;
+
+	*temp_mdeg = (int)mdeg;
+	return 0;
+}
+
+static const struct thermal_zone_params wsa884x_tzp = {
+	.no_hwmon = true,
+};
+
+static struct thermal_zone_device_ops wsa884x_tz_ops = {
+	.get_temp = wsa884x_tz_get_temp,
+};
+
+static void wsa884x_tz_unregister(void *data)
+{
+	thermal_zone_device_unregister(data);
+}
+
 static void wsa884x_reset_powerdown(void *data)
 {
 	struct wsa884x_priv *wsa884x = data;
@@ -2196,6 +2233,35 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 	if (ret)
 		return ret;
 
+	if (IS_REACHABLE(CONFIG_THERMAL)) {
+		char tz_name[THERMAL_NAME_LENGTH];
+		struct thermal_zone_device *tz;
+
+		/*
+		 * Register after runtime PM is enabled, as the zone is read
+		 * right away. dev_name() is too long for a zone name.
+		 */
+		scnprintf(tz_name, sizeof(tz_name), "wsa-%d-%u",
+			  pdev->bus->id, pdev->id.unique_id);
+		tz = thermal_tripless_zone_device_register(tz_name,
+							   wsa884x,
+							   &wsa884x_tz_ops,
+							   &wsa884x_tzp);
+		if (IS_ERR(tz)) {
+			dev_warn(dev,
+				 "thermal zone '%s' registration failed (%ld); SP T0 kcontrol will read 0 for this codec\n",
+				 tz_name, PTR_ERR(tz));
+		} else {
+			ret = devm_add_action_or_reset(dev,
+						       wsa884x_tz_unregister,
+						       tz);
+			if (ret)
+				return ret;
+
+			thermal_zone_device_enable(tz);
+		}
+	}
+
 	return devm_snd_soc_register_component(dev,
 					       &wsa884x_component_drv,
 					       wsa884x_dais,
-- 
2.53.0

