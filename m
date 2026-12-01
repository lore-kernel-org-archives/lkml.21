Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129314;
	b=O/OESTkYO7m+omVJOEcG+Sj7zDmny8I+QsHZYzEmsuWMTtwXCGcPsBONR2FSZ1v4+eEl
	 48lfGRrz/Qck51fkNkoJosz02Jh5N+oC9w+M2i8M0MvvzBlJz3DRIsvFUUBDX6nPfmRf0
	 6ez8bfIw+Dno0w3K7Rd1a4rnLBt0sDN8jD3fxdexUNrQyAGBnalqw13jNWsafaIAXfFqO
	 8WScjDjFC4GgZNVxdJNDifeODJLaK4kGT1j8O52ufmQ+raEhNND0+/tb4L77IZPwcVBCR
	 A9GyYVL5OrwCdEsoyN3i18z/leQaN/PRsbBGjAKvf6Txeo8DrmzLJYl36kMZKb3VXyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KPql1Y/uLjub4qUnzQs7ehqll5Axn1wQ8vxULh/MEYU=;
	b=lry7HJOA6TpL6p7Q6b0ky6qQO2oDnCBKA9HFd8Z0tTZd7LSNUzpQXuE4ZQ21CsiMMA2d
	 YdpQmBW95gWu0LQ3CV+m96Fb9c7zwGQ0rtHSKFIhcJQPt5oQ+cpzu+L+hJKYvA+2qcsyO
	 JS74xtCepB9iFAA81XNg99bkIHHzw7Jn8ymoT8WZNLUn0jT/zTdsAWa5FJkbh21dUA/1m
	 JToLi0jcwQ4wg3w5/HTIm3kq9oxt2hzhc3rmlfz1eTLlXzZ35qRzffpwcDzGWEoR2uHgU
	 aotLUcSEzBt1qpPTXFT8K5tZS//TtYoUbtHN4DNkbJ6e0TbtKbIva48duMvVEAHTDgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EKRVxCXG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FOSLRFh0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6011606BBDC
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6011606BBDC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EKRVxCXG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FOSLRFh0
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ7km3856882
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:48:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KPql1Y/uLju
	b4qUnzQs7ehqll5Axn1wQ8vxULh/MEYU=; b=EKRVxCXG3FXY7vnzvNGcb1UKfNw
	CdFjrO3ZoKrVKjBzc2vofEaDKgup03dj1NquaI83PnQDj43QUQhzFzTfRI8HM94r
	ZKhbCbFWpyF4QN/UssIXDUs/YL0KJ6/2E8EPsEk01vVd47kdyTvIiTMt7ElSpr76
	Zex2EGCK4djprIRMOvsotc6v0ggf2I6aSoWp6dMWDhqtb00sN3NexuRve++bSgAO
	3StN4x4CCRIVIiwnQVHnqcXJZ5xhJ9KAYzWJC2x11Gfcptgy6co5jXCh6/Pb6aLw
	6iZGJxmkNYqEh5bbZlW2qiQSrHkuz4Gd8adGSgQg4E5VUCAYuCF9r+y24ww==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng14mf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:48:32 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-947a607ec40so1200632485a.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129312; x=1796734112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPql1Y/uLjub4qUnzQs7ehqll5Axn1wQ8vxULh/MEYU=;
        b=FOSLRFh0vuOC6FozK8QR/lruVqClLCcuq+rNw8S5cV886vqAnmwjOCpVqT/8Up/f5p
         qiPllVbfPj0KKm4fpI8X9yXPPpO1AY2FREGxACY+GnlsW5WMckllFdXlvK9QBerFPmTy
         YD94jVynUQBSbH/5oiIW0KzeiqxD3VNrODTnpcoHGDkiThSYU+ZdKZMNAw7+mAnie67e
         FhQRCeg8t1pybnVjcM24/b3a9Nd/3533R4S3tMOxdPDoLzqYsii18zwCnO4UQBvLlv2J
         eJikkBa7hDWIwkUx5bVf/GIR0fUGHYwrKD/MjdzpyLGFDJOsjMWND7f/ExVawLxXao+t
         laaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129312; x=1796734112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KPql1Y/uLjub4qUnzQs7ehqll5Axn1wQ8vxULh/MEYU=;
        b=JBCsUy+FQYgpFHvl+llO1nHYFXMQYVNpiH98UojMYtMaM+W1eNjncSEZm3Z38nOZix
         jqegmaE5aBRAnOifXHbFcsmp8V6Db4mSNvvDDgt6TXE9+tvjctxGo0GkZ4QI0gjDX1mb
         PEZGSoKetN6XI3GLZZIMR7xPlyVZj1SxjD0XE5wsDYVW7s+xZ5QVlmdN5q2tKMijzwcg
         vpJnVRKB35mCeFFLMDg3OdSCsb1jSnXn1M8a9MifgrIpgZX0ULzYzTEqu/j8MbNEXCG1
         ZK3PZx6cCj+HqsSNP3nEfKzB4/IoqRBYVTYKx+r+sCqkThcdpllQjAPM7XMECSwDkAgQ
         9ILQ==
X-Forwarded-Encrypted: i=1; AL+hErHnrBxnvkLZX7eItKc1DnjVqhtwgB7flduX31pelEzPEmjuVLbmAjEGs61hQXgXUViWO3xQzoYuG+MXi/g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MxCsAYpYTFUNcfoaoqZ01K3hkfIgkkK/UuVSTxjYvnniB4esV
	5LRJbaVcr3Mt9uTWr9GYw7pwwBDccV1v26dEoMfHQ4HRI8jTrt37wlZuGO/yLwxTN4uo2ITs4M6
	AX28FbDlnjxkmGTDvod4J3WxW7S27ax0vJSnTdzc4UJvjwoipPTJKQmnWtPATgYx6XEI=
X-Gm-Gg: AZFdTZdLOPiCvCaXQuO1eLfElsu0vSHdqY303WWnPrXq4hj3x2RP93YHRcKF4FUcHPr
	bXeWRwoH2i9I9YC4WQge2sd6sTNk2G1Ctq8bRPG/Hf7/zxQmh8Dz4Sd588T9tT+mV0V0mXQ834o
	hlOJm5rCUKZatn1oadhhgJbbpqRPhzC9WOq7f9QBoRB0pH1GZiPmZg+Q7K0XyVLOqyVDvJWdVag
	CSB/6LNJWmaKlIHxoimzzdxZyb1J4B9gKj1xWKpJhO9+VMrBNB0vP6MdPzhIvgCOcoKQpqJ33AQ
	ciJ0weAIeQ0dFBqZhn/E6s+k1V3eo6Rh2B8Z6rnI6VgnJZg8rR0Rr47HjKYOguKyCej1oEbMXk2
	tG/1lDK0+I5jTuOBBmhgZ8sEuA2SLm7O+f5Z0HbCcyNTTOIZxGAfNWv/FqBzwmra/
X-Received: by 2002:a05:620a:46ac:b0:944:3c5:ffd8 with SMTP id af79cd13be357-949ba9f610emr7440085885a.35.1796129311851;
        Tue, 01 Dec 2026 04:48:31 -0800 (PST)
X-Received: by 2002:a05:620a:46ac:b0:944:3c5:ffd8 with SMTP id af79cd13be357-949ba9f610emr7440079085a.35.1796129311281;
        Tue, 01 Dec 2026 04:48:31 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:30 -0800 (PST)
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
Subject: [PATCH v4 17/24] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
Date: Tue,  1 Dec 2026 12:47:46 +0000
Message-ID: <20261201124753.196748-18-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: Uq00D20u8X9BRnEBlHQvH3EhJMfd_Pm8
X-Proofpoint-GUID: Uq00D20u8X9BRnEBlHQvH3EhJMfd_Pm8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX4GB7tHirOpCi
 9g13aUdjbe1FGB40Q+eoo2Isr+GV1uG/uiwVuCTlxOUvnDaO2cOgb3GiZyh5OWKvbWTimVm5Dx7
 DxzPSj7GgoOoeUfk9nwwbd1IZNN0RXmMciSyzNlDSHjHHGiruaux0efnML+JksQb8jpDJkyoTN6
 TfZL0jxzW+0yHJWrwetadrz1KD5sFISpIH8UKEmAM0BMk/0NMr6KGnhNCHuPcsMX18d0/UKLXBF
 6mlKQROMxljaNidHyPXasFc+gGa2fOXCbMCKaIdAOL0TaKdVcNZD/DLNTQycyDogqeGO9UUd0Cb
 mP45gzJkC2qCvWwHqkXrqd+Opcb1I8tgqIkWHjC0DJiHlr4lmFbMw9tQbfj+r6Wc5KaP/fohhi4
 qBWoBQlFJZFtH+3sTTV0cksvZzaFaVaU2T9M1WQrZWyNe5uDBTEoBoe8qczEE80wnJ10DFKds2I
 S6q/dmF/JweKFMVzw/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX9vIfrMhef/LF
 FZS29xbzz1pn36zlgSF7wHnSpt84EHWRrMkpAETBBWes61eHIk4OjHf5EL4S7TxfixvtVnijAyV
 AAxYKyDpCnGsTxY+E0MvYLUiWMD+y00=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec220 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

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
index 2c1ff8e65b67..42e542f30591 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2058,12 +2058,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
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

