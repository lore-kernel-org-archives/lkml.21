Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078436;
	b=SE9fI71j0eLvAf4jCLFPhTkSAY9ocIGgs84LhbIlFjTEqgAE7S/as1nBR2Cwle1IypXh
	 GZQEbdJtb7v59K7Gt+3ztpLmdUn73qOpi5LANEcxfVt34kh/8i3sejh6f9q9bBCDBGrNt
	 sQcQ61DJ4hMpjtpImRgqlMmkS7+grkaPLOECEjEjtUXvKuYBd1Jr5ers67crihrYw82j9
	 4zmqTJJLZ4jSspbWrC37Tue8wXIFILxAHtl4ZQhzUxmZvPGEahXMB9joEhOL3eBb0L0Is
	 I2eiPG1dvB3gvxwC4NqEZ6ouv9FG6t6iOkxYU3I/iTtA4AdsMsNOJt7T4dD+sa2rCpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ef623tSo4X6H0rnDBcJVrJp/9tWX2ptSRHwmcDp7nZ0=;
	b=FMTMhOVsShaFYuv22n8H9V16CkT/bfHK51l5d/oP8wKptIekQVQa9lqFjQKnlxs7e+PJ
	 UIBtj2ancqmqXsrC94CWKmq1yJBAh5/NfOciXzHGYNbTLPYUOncsFW5IDD1SYmW5mzk5m
	 NVTFSOxJcTXRfkUzEIhJXVNTS6dFjTTAcLDbfMz44+vNrf5R4gE0jTx/2K3T/9jXud6GR
	 IcppbPcL0Qwy4Mu9hy9WAtLJfR0yMbgTYSQiazBcGB6JIybioEgpMT8PZJc/ZSbbqHjp4
	 bsXsJxQJh6izB+aRlR77qdxBHdAGsRtxAm8ZSZkHhQIB/zxh6dJqgJH65GM//Y23q2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ny30Y8Im;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXgv2bS8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C67D0606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C67D0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ny30Y8Im;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXgv2bS8
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQCE84082978
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:40:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ef623tSo4X6
	H0rnDBcJVrJp/9tWX2ptSRHwmcDp7nZ0=; b=Ny30Y8ImajJnmCMied8asSoEok+
	zSOsw8uyg04c9Jf4HMr7pLq3u4H9ycx2VMjWD/qRMNJw7Tthzk0u88x7J35QWRnn
	wIBaMmC/wzwS6zLmetg5egeJ3pdoASQ4DUD8N9A41UuFF5WUQogy097IBJLLR2dV
	MBumbFYt9ifPN+a2IwZftIwO9LJbrSdfNdsA6NAYv3ZGdTF7eHkqZOc2dGweceyt
	6D5ia3URrvXEvUTLQWRW52SR+2xMV41wOpfg/h+bpzWGVgUhB1ilLScvAsmD3Nk0
	tBSbABW14YHyMOUZTm4QXEZbPrWLo9dAcrMe1DL9OK3bRy652fYzOSXfPMw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98udagub-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:40:35 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94970ad532bso1006873985a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796078434; x=1796683234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ef623tSo4X6H0rnDBcJVrJp/9tWX2ptSRHwmcDp7nZ0=;
        b=XXgv2bS8mevxCJ2MdCneZ2W9TeoXP97oFO320qy//BduodXTkyzaDU/xZK6DsE/ayU
         6oJq06qm4qXNGJ1N+7vm8OOb2ujc2PDQnGBUMVr0uNVEs2thZSrDkjdAE/n8fuSMtE5g
         Ili1DdZEjPGfDXRY08kxjExjKhTLU3N1RvS/NSjXGCvSwnNNmLRw2RmleG/lJT2olteE
         NrMCy1bMm9nkG4wr+BDiQfFopEGoeIndSWqtoWlzmMfzzHhhcs5xMD+5Wy062YKJp3uG
         NuMmwgjLJ4937Dt41q0iSQsjTgl6+SWYNaw1SsDevIPDFZMzfqA2Uzu9jMTy3JHZFZ2u
         o4DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078434; x=1796683234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ef623tSo4X6H0rnDBcJVrJp/9tWX2ptSRHwmcDp7nZ0=;
        b=qr3e7d7ci7g8EHf0hHNfL664P5JOl0d6M1BJyT9S1633pS08QeBCcnwOmwTfSZVktL
         2dyItIe6RiHFOng2tW/RHl0SLitridX8Z/r9r0jfuDW0RXh6zj0DCgju2rDoZli5iZSi
         pgLRYd1jquxVpyV4MCbYzZjkWdBhOC0pcsQQ0PIrF4vceQSCLR0FE1bXfiH+atYeAWF8
         +4UkIhGsC8s/N5DUo8EDIGG2dbzkxP5b0si31ap5uZCPuCwdAsgsA2WyNhTco+1JntZF
         cODYAZ+3dIieSN/AbxW354kWaG9uya27Kmtuhru7WRqr5LlqOHkTann0UbOvZG3d/Cr5
         R/5Q==
X-Forwarded-Encrypted: i=1; AL+hErFcTLXWLM6DO3264dIiwA1rz5mkiMrNpbT//0YPNKNzB+nTztvWCCiZ8jcLwx+cthSB++B9mxduhde54Vw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+K2IaCaXIa5zUphZf0JzWXLlehftLRVl6TMd/ZXggzEzwcENVC
	u9RkbJrRkH664pyNJnh0WvO8FhZFMl+z4A2wYN+K1o2oaUBsE96cA3snUhlJK/Kj9odWRwhqEhK
	n0j54wlJEcsEGlqRVJ/MDwSaso7oiD+0utyNNuDpACU6m14C9HJ0cz4qxWsyJtvPHNPY=
X-Gm-Gg: AZFdTZdszW9QaqYugSXqokInuxo4qZ2ZAu3kH1tFyP30KHh+vWoAc9eBbWyMVMdOheL
	JCS/QXxXbta5fVqwercp1cKpOalYBd2IxAi57giiAuTkmqN4CeUp60PXIPq3TppmqOPYXwkTdx3
	oYkbKRn8WjdVkdh2jhGTZffi3hbN5MMB0KSY36DZo5dCoeBJKCB74hNeOTZisaQnVynPJTboMfl
	NvxGt8gy0hoXvj/rlU2jZgyj05JKWJef2HP2T36WCsr49ldbFwiQkC1QxeLPW6bjbMxWGmrky4+
	AiXrXdCNEB4wZz6lhCOod8hqaOVN4XnZBmB/KJ1G7ZsAxbxchEccHjQMYOZobRzZh1+izSpaYpb
	FjpA5efbQ662LdURGTN5k75FqZutCzZznXxqktDEZAtTb0JXz4z9O7dCFe3/F6NTW
X-Received: by 2002:a05:620a:2844:b0:943:b019:f011 with SMTP id af79cd13be357-949ba9b3e47mr6860205885a.28.1796078433978;
        Mon, 30 Nov 2026 14:40:33 -0800 (PST)
X-Received: by 2002:a05:620a:2844:b0:943:b019:f011 with SMTP id af79cd13be357-949ba9b3e47mr6860199985a.28.1796078433420;
        Mon, 30 Nov 2026 14:40:33 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm66697503f8f.1.2026.11.30.14.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:40:32 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Sanyog Kale <sanyog.r.kale@intel.com>, Mark Brown <broonie@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/2] ASoC: qcom: sdw: use multi-direction stream lifecycle for prepare/hw_free
Date: Mon, 30 Nov 2026 22:40:18 +0000
Message-ID: <20261130224018.20359-3-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfX02ZRQBDW1Hvp
 KPiOlJPiEZOghQf88yoVq9+aV7daBOmZAHCarETzuHFP/CHkoyX1WrLvWFLAOPFtws9RkS/gcV3
 xiKaT7ZPwO8Eapu7mC4xgEyn/oWqxEA=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0dfb63 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=_esJVPoJreZ_Vt4M-eoA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfXyLXn3qPZJT7t
 Ntb+L7g4jrsT6NNmZqGAjrW8R/P5MgjqlJ3HEqO4LQGZZH8RojLTBR0oTQzpq8nfMZnwdjAKgSi
 cyBbvYxXz2UMlLsKzNDXzfRbh44G4kwoUrg28Zn1shou18dQjxM58HmMUf7NJfaid5zIBcrMo96
 kkg/uF7NDo4ZQ0Gq/qRYfP39ipjPmw3fzvLrWXbOcFV0yXLj4IpXWQaLqWfvgwjF1yHiVXIjhGh
 Kj/ZB3q1xRdhq5XL+iDjLBtwxOPqTPYquDdCOJ5emQ6ZXCyQw9+K5CNRIZFOnaepC7vBe38lbU2
 ywEEa/J6UHzdaCROesXRo8D2NBZLIOWbFNIxELsvk42JNyyDA9acqn8Kld2giSF7sCx7RU4T4Kn
 6ybgtrGgAqpAppayiTxUPfp2oV2fQ4l2evtRPQkAGkL8EBbr3/cCkj2eqsRIXXk0+qMGfgaPVkF
 XuAdFTaZX5i8Z5lnVWw==
X-Proofpoint-GUID: ciOcBiRgraryfvMi8MXOAIvKNS8vvBRK
X-Proofpoint-ORIG-GUID: ciOcBiRgraryfvMi8MXOAIvKNS8vvBRK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300091

Replace the open-coded per-direction handling with the multi-direction
stream lifecycle API. Single-direction and multi_direction_codecs
dai_links go through the same path, and the hand-rolled rollback is
gone.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/sdw.c | 113 ++++++++++++++++++++++++-------------------
 1 file changed, 62 insertions(+), 51 deletions(-)

diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
index 82f1c47a788c..1ddb6c3fbc0a 100644
--- a/sound/soc/qcom/sdw.c
+++ b/sound/soc/qcom/sdw.c
@@ -203,26 +203,50 @@ int qcom_snd_sdw_startup(struct snd_pcm_substream *substream)
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_startup);
 
-/* Prepare+enable the SDW stream for one direction. */
-static int qcom_snd_sdw_prepare_dir(struct snd_soc_pcm_runtime *rtd, int dir)
+/*
+ * Build a multi-stream covering every direction runtime that this
+ * dai_link uses.  For a conventional single-direction link the multi-stream
+ * holds one stream; for a multi_direction_codecs link it holds both
+ * directions.  The lifecycle (prepare/enable/disable/deprepare) is
+ * driven through the multi-stream API in all cases.
+ */
+static struct sdw_multi_direction_stream *
+qcom_snd_sdw_build_multi_direction_stream(struct snd_soc_pcm_runtime *rtd, int dir)
 {
-	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *sr;
+	struct sdw_multi_direction_stream *md;
 	int ret;
 
-	sruntime = sdw_find_dir_stream(rtd, dir);
-	if (!sruntime)
-		return 0;
+	md = sdw_multi_direction_stream_alloc(rtd->dai_link->name);
+	if (!md)
+		return ERR_PTR(-ENOMEM);
 
-	ret = sdw_prepare_stream(sruntime);
-	if (ret)
-		return ret;
+	sr = sdw_find_dir_stream(rtd, dir);
+	if (sr) {
+		ret = sdw_multi_direction_stream_add(md, sr);
+		if (ret)
+			goto err;
+	}
 
-	ret = sdw_enable_stream(sruntime);
-	if (ret) {
-		sdw_deprepare_stream(sruntime);
-		return ret;
+	if (rtd->dai_link->multi_direction_codecs) {
+		sr = sdw_find_dir_stream(rtd, dir ^ 1);
+		/* Skip if no slave registered at hw_params (e.g. VI off) */
+		if (sr && sr->state != SDW_STREAM_ALLOCATED) {
+			ret = sdw_multi_direction_stream_add(md, sr);
+			if (ret)
+				goto err;
+		}
 	}
-	return 0;
+
+	if (!md->num_streams) {
+		sdw_multi_direction_stream_release(md);
+		return NULL;
+	}
+
+	return md;
+err:
+	sdw_multi_direction_stream_release(md);
+	return ERR_PTR(ret);
 }
 
 int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
@@ -230,6 +254,7 @@ int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	struct sdw_multi_direction_stream *md;
 	int ret;
 
 	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
@@ -245,32 +270,24 @@ int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
 	 * accumulated resulting in Click/Pop Noise
 	 * PA enable/mute are handled as part of codec DAPM and digital mute.
 	 */
-	ret = qcom_snd_sdw_prepare_dir(rtd, substream->stream);
-	if (ret)
-		return ret;
-
-	if (rtd->dai_link->multi_direction_codecs) {
-		struct sdw_stream_runtime *sr_opp =
-			sdw_find_dir_stream(rtd, substream->stream ^ 1);
+	md = qcom_snd_sdw_build_multi_direction_stream(rtd, substream->stream);
+	if (IS_ERR(md))
+		return PTR_ERR(md);
+	if (!md)
+		return 0;
 
-		/* Skip if no slave registered at hw_params (e.g. VI off) */
-		if (sr_opp && sr_opp->state != SDW_STREAM_ALLOCATED) {
-			ret = qcom_snd_sdw_prepare_dir(rtd,
-						       substream->stream ^ 1);
-			if (ret) {
-				struct sdw_stream_runtime *sr =
-					sdw_find_dir_stream(rtd, substream->stream);
-				if (sr) {
-					sdw_disable_stream(sr);
-					sdw_deprepare_stream(sr);
-				}
-				return ret;
-			}
-		}
-	}
+	ret = sdw_prepare_multi_direction_stream(md);
+	if (ret)
+		goto out;
 
-	*stream_prepared = true;
-	return 0;
+	ret = sdw_enable_multi_direction_stream(md);
+	if (ret)
+		sdw_deprepare_multi_direction_stream(md);
+	else
+		*stream_prepared = true;
+out:
+	sdw_multi_direction_stream_release(md);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_prepare);
 
@@ -310,7 +327,7 @@ int qcom_snd_sdw_hw_free(struct snd_pcm_substream *substream, bool *stream_prepa
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
-	struct sdw_stream_runtime *sr;
+	struct sdw_multi_direction_stream *md;
 
 	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
 		return 0;
@@ -318,19 +335,13 @@ int qcom_snd_sdw_hw_free(struct snd_pcm_substream *substream, bool *stream_prepa
 	if (!*stream_prepared)
 		return 0;
 
-	sr = sdw_find_dir_stream(rtd, substream->stream);
-	if (sr) {
-		sdw_disable_stream(sr);
-		sdw_deprepare_stream(sr);
-	}
+	md = qcom_snd_sdw_build_multi_direction_stream(rtd, substream->stream);
+	if (IS_ERR_OR_NULL(md))
+		return 0;
 
-	if (rtd->dai_link->multi_direction_codecs) {
-		sr = sdw_find_dir_stream(rtd, substream->stream ^ 1);
-		if (sr && sr->state != SDW_STREAM_ALLOCATED) {
-			sdw_disable_stream(sr);
-			sdw_deprepare_stream(sr);
-		}
-	}
+	sdw_disable_multi_direction_stream(md);
+	sdw_deprepare_multi_direction_stream(md);
+	sdw_multi_direction_stream_release(md);
 
 	*stream_prepared = false;
 	return 0;
-- 
2.53.0

