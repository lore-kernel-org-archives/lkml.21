Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408253;
	b=F4P3Ap3533nNtjIMvPr3bQMRUsoUMXxJ8rYGeyOtb0ETykM9fJs+VPWBRdJbpEH+DAGJ
	 GD07T/k8qSgJP7ebz8fZJNxVGosS9I2C+/Xo4TTSOScBkQuB9xUlhhWwch5qSFHPkZAj5
	 iP1r96dku/YNQxwvsSYNDWWYVZeqlQNRyOYYvhnNA6bzGSPCWJ7TdnM596xLyY1keayb2
	 a1RdOOKeahPwfaGheEWDFGB+htmbXnaM6f5/DSKOWGCEB4ZIcfDDDMExc3Ucs437ONnNq
	 T28yFjXRzMYz8MiWt6EeDbjQl5K31aXzQuN15va6RilKVYt5PQtuXXuy6Qy94SgglyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408253;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bRkTMard21b7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=;
	b=Cy1nNoLRrt6j0N2645Lx3jeE4U/3vEJH7ak/G9RCTf7ztXrLdBEvdn87ZQTLkq7gKM5G
	 fLfnsMqNtej8TjnmAWF088YmBuuJkP/Q6UzoGu4dMaFBi72+LyItQxonoSY/ZolOPDVhp
	 3EAD3D1yM49eICb9fwIpz/tL5g95QpHUUoB2nBq7ZWU0E7hXk+7bNSck4weNziiN738fI
	 r/iCw1qpJWfZL2lBq8RJKmshyBJpsK9dj80JjLs7unmbznqHKDPUefkabx3BZeNZGqV4m
	 ZyMgFkvYWq66Ai87HZoefGJl15/jPQVB9tIZMZIT01rDIhcFkNr+HbpGGgjD5dZl8xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Sce9ULv/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwtPH6FO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDC360A5BDD
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDDC360A5BDD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sce9ULv/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwtPH6FO
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7schc2095458
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bRkTMard21b
	7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=; b=Sce9ULv/vOS1Ot5tZx+G+RI4Q9C
	pjpDf6xsWHVnv6xkGdnRbvbGnMEx1fbygDFeaKZsMpNq2mb5sRsDj38us86Q69HB
	vG5Eq5r2aQkHdQ0VcbLhuS2paU1gblCxKZRQl5FCcoZrO2plClYx4yFzCauCzq1V
	cYKjRcJdc54LeZN0+5DYlLm4ZA3wNHWQd613ifG2O7bESueMOUeA9yPJaGo3DyCA
	imD2GGSddKT5+yWzmt5r7iPhOUdbkBui9rLcis1HiGBbN2nHHQ96tnuy6G2IBdDk
	3/MpM/j9vVOOqAl96xY4ib6y7Jdw5Ec/BPTerNdb/CDFsHb3AOOttNTH5Ig==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4bb6t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:12 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc06b9ca9eso195355137.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408251; x=1798013051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRkTMard21b7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=;
        b=LwtPH6FOijswDCKtBwKscesIaMWE94if5og7FZ58bDpiudW8tvoXJtWI63p4Pa+b4y
         wQlqnCoUkxNDw8dQ0NXlyZ5J0fCnQ6tUlxtFzECdHJuOlYUcGi0OUdB4gi2zJPZOsI2+
         3mlMlc1Fz2jmP5yg5gbnwhAPImXpznEKdNfoC5yYU7N2M1uLaDA5MIqjk4Kzd80kEEEu
         p0IeMiq0V622F6zFX/LmbjVx0Uq14MQpxGFYdUSo+MJok0k4ymHzPkDUeyKGeYYdjjO3
         it+RCRxZnl47WYMKOGkx9yxZ9EdMJPq7ZkpxqNsjH6iNTZqR88+xE4zH4GpmK97hbB/M
         lJqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408251; x=1798013051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bRkTMard21b7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=;
        b=D1WJox7gpBS6GHypWhEPwQAt3Q6Ajtz2Git/wwv8LjigTsSwmVEjq0mW/i4Yv8pBzD
         KHULXhhBXi4sxoVlPMMiKlZnzNbkcOlnRh2NIHj8dsZLr61ybSbnIHZ1fEfXrUAo8Hkk
         48A6OfP9ZTfK41WX8kqyyLcBZPe6Qs59jGE/AKvT2bloo5tnv0iK3NwrL373MMgdcnMf
         /QTY+Roqj7/IyRET/pqUsSgYp/01tFgTemTWtX0LEC74pywRB9wkqBpasDN1/l9VvsSw
         +tHYEcBP4XoYCfFkZIza3kZ3IY7A/U7+e4XQj6k0Y9e8kpXYUTPunp+y0Nu/npnzKqim
         aW8A==
X-Forwarded-Encrypted: i=1; AL+hErEuDheyGoEErY//9P1wCeBVcUhep9z5O8nY+UGdqr/9KKzj4COXACeAhC0FLoSOh191AdVm2bHteuNQaH8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDpU/t7QwQxwpPY2A9oogYaDJcHkXOMwmuCKSvwCm0Ws3EukrW
	bLFzI9sXm2r2/nzBEMixmAy24Skh8AJ8eyQdXHOpinGSCOJAsRpzqe1BB48SbWoGGsj6IRw+mcn
	X5tGjF9PB144lERjHEaxFUIG6Yqcb9WeUPUmpmK0RMZ8E2cYMmYFaXhJwrDtgMcqRBgI=
X-Gm-Gg: AZFdTZcMmEVGJZZnhfpg+2Jjigxmf+ZqmyhRPH/r3Pb/nGLDIDoWjX15tI0WrQUjMwv
	43hXaxU9sQXgedBM1DN92XiAn8kIpH+q8+9dGHbjehMwpEuUsSTcKSkNOnYo21aozLWKYzWOe1o
	FaiYwnjdfTmqISNEJx8DNSfOgCpzxr0sZFek9tyLxLnX1VTAt7SdNr2o9LoMn++9Xvlrf96EBqK
	qJzbG/x0NAA/N2Nit1DeOjrNkMlwxpnA8OEtY9twncVJksF8B+Rq/Z/U0JR8WkuRpzq31z8p66I
	IpG6eGLL5FiUUxjiMpx5DHLiZCICAzVPPMB2lGkmPiWU4uqdk9pB4NgcyhllMPjkceOWMMU0b5l
	jCGaGwoUr4Wot2Cs/t3jgY9XSJgIf/D4rGAc0xk+uRYj1HyMu2Mq7KY1hOj+Tz5KbNSCOxoTtRp
	0=
X-Received: by 2002:a05:6102:2c0f:b0:7db:75dc:714c with SMTP id ada2fe7eead31-7dbd25a3607mr426494137.23.1797408250969;
        Wed, 16 Dec 2026 00:04:10 -0800 (PST)
X-Received: by 2002:a05:6102:2c0f:b0:7db:75dc:714c with SMTP id ada2fe7eead31-7dbd25a3607mr426466137.23.1797408250502;
        Wed, 16 Dec 2026 00:04:10 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:09 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 18/25] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
Date: Wed, 16 Dec 2026 08:03:16 +0000
Message-ID: <20261216080323.19893-19-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX8y/bKXacwDOk
 eCrhwv20Drafe9mxjI2TBaNt3KVGgOU+XQaqzbFPFzEQN5v8W9oD5qvxNAYJ+tPpMYVCaX2S76r
 Q5BM1fY/BD6YKAkDGrM0k2XvvH1ve2U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX/lnvb+qZxU15
 sdDlQl3IGe6+KNtErIEhzhFJm2CSaos2HTpRGFsxMc7Kfu8FsIoVmm8CXbDBMDJyPdegLRMB0P0
 CFkRMMTyORBS/DnKEvGNEiSwNPI6otN/wPU6RV5SbWMxLoUt9FDqpvUXdrzg9aP3o6Fqqz94bmu
 oYdRoIHhRjbrApyB6A9cUdzIMlN847sl1thQrmwDId6tp1SVVH+Gyaaow3mZlgOZZQ1p3Bvvmhq
 uJ94kN47V4LKanMkRqlu3d+Z4s+MZBJGRYRORbGWVg0cG9ABgRhw49onXOrxuV7rZS20YPGUuUt
 cBqR5mKvNrsJTkJRzQ28OcFy2kUzfAnyj+SKkwMs5v6Lfhu5uzouARkYZUA9gBY/VOldRGMe92x
 jPZ4CDG/vlOAKvKFcvKhbHB3fWNBxos9+mO0Sdii272BoTJcUTh+lDDKYyrAoMyp1hbMwhgBEyx
 f8443AU+7VwQvKzwk0g==
X-Proofpoint-ORIG-GUID: tE_UNQhgkHsuLFpL-hLbOabibbyFSCKF
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b2245fc cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: tE_UNQhgkHsuLFpL-hLbOabibbyFSCKF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

With multi_direction_codecs the speaker protection VI subgraph is
opened with the playback stream's parameters, but the VI module and its
codec DMA source always run at 8 kHz and 32 bits.

Use those for the VI module and the codec DMA source in its subgraph,
and keep the channel count, which follows the number of speakers.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 19cbb6098fe3..ce6e807079af 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2162,12 +2162,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
 	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
 }
 
+static bool audioreach_sg_contains_sp_vi(const struct audioreach_sub_graph *sg)
+{
+	const struct audioreach_container *c;
+	const struct audioreach_module *m;
+
+	if (!sg)
+		return false;
+
+	list_for_each_entry(c, &sg->container_list, node)
+		list_for_each_entry(m, &c->modules_list, node)
+			if (m->module_id == MODULE_ID_SPEAKER_PROTECTION_VI)
+				return true;
+
+	return false;
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
 {
+	struct audioreach_module_config sp_vi_cfg;
 	int rc;
 
+	/* The VI module and its codec DMA source always run at 8 kHz, S32_LE */
+	if (module->module_id == MODULE_ID_SPEAKER_PROTECTION_VI ||
+	    (module->module_id == MODULE_ID_CODEC_DMA_SOURCE &&
+	     audioreach_sg_contains_sp_vi(module->container ?
+					  module->container->sub_graph : NULL))) {
+		sp_vi_cfg = *cfg;
+		sp_vi_cfg.sample_rate = 8000;
+		sp_vi_cfg.bit_width = 32;
+		sp_vi_cfg.bits_per_sample = 32;
+		cfg = &sp_vi_cfg;
+	}
+
 	switch (module->module_id) {
 	case MODULE_ID_DATA_LOGGING:
 		rc = audioreach_module_enable(graph, module, true);
-- 
2.53.0

