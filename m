Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383907;
	b=OL44AMHF/1fCtY10RJI00mM5ElWNql6VMFd4yDAR7JZ/mXU27Udam6fOmveBRbqHpVBo
	 9RJBdjibq5+Vx32CaLyUm6SyY5HxDLN3R+Z36iGiUcWDqDA1nj0tnom+LNYPAx/Sidjk/
	 P3ooOlJSnvXqYbzr3HW8SziVg/BfKt0oAm6EnZ35LzbRYQkCTGOaqzYxQwBvciaAcBVQ3
	 V5Sfz/uizlImDeB6bbPA+2Z/ZhyG2qCgZKDQY9HIABojGQGs3wh6VE0MM1NNBxYtLyehD
	 pkq5b1xgPrUi2f/UcEaNvTX0VqS33eSDmBk3SpykFRS2+pi7XThhYaFbKfC87ZT/4YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2BsnskbOJs/edmjJFGtW2vIbXy5ZNKeYY+5+NLsFL0A=;
	b=XHM8zAOc1glFeXB55+awoZceUdVdeLBF/9r5U/ut3r4j+T+C5vEJLQOHs4ZkOY7ebhkD
	 Q9DWlqCJ2P1IRwdwC57l7Heaqe0esQu3EJ4bxdcNbZm1pMTjU98mpMElii2XlHBGT6KKW
	 5JsnUbSt91HAOHIZsX4fNaz0a6lG4gfkfWwbc1REtjg3n0uPZqRQFCphJJ+3IckAShhvj
	 pJNYecXji4b1muKDvNCANXMbCYOFVjGohq4nnn5/vO+F2egUjD04QnPpdyo+VH0u1rg6t
	 cpfjjPnKPxlFa0IjWT85UCSrE3XIeJrIYGl+ToWndieQzI6UIeZHy0waczheUtPxMZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Jq/1k5JS";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fTEth/Ay";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5299F606A693
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5299F606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jq/1k5JS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fTEth/Ay
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIeW42471583
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 11:31:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=2BsnskbOJs/
	edmjJFGtW2vIbXy5ZNKeYY+5+NLsFL0A=; b=Jq/1k5JSoOFd7SOmywBp+zyzQVt
	rCu89En/2k8PD1M9/kLH2IudPAv0JZjlbu+32X4ubhIvHJG28xpHJaR3cCuzX7NN
	kUs8YxhVDF8JcfC9S5igVH4w2dPfcmNfjuvOve0v7Fyu3w2Az41nRgt6Ifz+XlcD
	sfI6YcWa3tkgr/AVMnd0U6k1hrzjCtEGaWFpvJ88/Oqjhp5UJ+AFzv/FevvkObZd
	AN9XSjQSCU76vRDA8cKGS6j3Whr49kybm2iJMXMLBn8WqemMiLYxpG046EGh8Iuw
	oz5HVZYS+PYe6K8CfDJNMRKyrOHOEEot97PSuB7nfJDlb5oA0zA4qjT9NBQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs484-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:31:46 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2d60dcf2aso485387137.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383906; x=1796988706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2BsnskbOJs/edmjJFGtW2vIbXy5ZNKeYY+5+NLsFL0A=;
        b=fTEth/AyaY3MCWFDitj/+9aykkMAHNBMUkPASX0B5yr0fQwbWT7fuNh4t7piUaf2OZ
         gTjxLkoayXBo/Shp474gtGtse8RUHoJ8od7Fb7ffjlUo/Ixk2q6avwwOtJ0bRb3JqRs/
         O85tBjhuc3s149k0YAVR2Mx22wxI0yDw0htf4YxARvjbaaNpi0yYYutFhiqZ9z3ZpPRs
         dRm//ETRo/mqsW7VBG2H9Tm5Rb3rSbsizjYzaq536DeWZeRtvWqK0Civ7JGuSsJLMFOH
         rmD3+DyISeq0cxUZzdR53k8gqliOAUmP1lcPZZy02cYbxqisWTj/YBvqh/kTrM7n2pYS
         6/sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383906; x=1796988706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2BsnskbOJs/edmjJFGtW2vIbXy5ZNKeYY+5+NLsFL0A=;
        b=TXybFKxMnTcmvkf4iL7eEjtGeOgVmd6n/Qt/KMDQAT2/BuQh3oUJJTjTqzNLLChMjW
         SABMSB0idoM4p6d4OH0zmDMkYH6ylxDQxUhyo0V2kIl5ZWzhi83M7rEtNbXcL92Xs2kF
         gt142bMKijLb9coCi6Sc3Ad0b1o+OZr89nm8HLwIqgvYIeBjOmU3l/pYX3JErnuXf9nS
         El7+7A/h5viDthYsE/6Qg3g5xt//PMnevLZKSedzdLrl0YudEy+0PjPwVMm70Dxp970A
         O3BOogZRSzOHVoNV5b3AjhT8NpADKbeox2A+cyhKPKQ5jiXWOR6/8Lm0DK09QeNRZM4g
         VaFg==
X-Forwarded-Encrypted: i=1; AL+hErGX6JBTAsDmf+EZqDxT6cgFDHI/qwQXI6TFSCGCCeZE8N6hVyJRrHAKlI881/M23vRePTQlfqyeSXyBWFk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DqCy2eoh+feHmIVXmXoXY8X0/kPgMUjORM1cKC03pEhIH5i5X
	L3qPKzqPjpmmlx6EVlDR/7AvksGi10RrPV75cxL5xzMoRm2jNFB4r6S+g4fxtCx37uVtF8M6+Tb
	vo9eM1vuknkxdJV453LNRU73i5s3t1Cy/EnSbChA6DQzjdwrQxNPUoR2zLvAgSpV2lBw=
X-Gm-Gg: AZFdTZdE5OVbW2QL/8EwvHJ5SEZQximvaIx6TclnJMmuzHrwORZja64+TzKaTF+i2zV
	Iz7CoPBhF48StPU9aj+RoKWlGrTzL4tEFVzLyODMvhnNBNcDPA2X+i9GbAVUSPATjpNHa9jEGqA
	HHe8q28t7Vcy5++6z47/wjxy8fRt4/V/oJb95KqrVE2u2azaNbMvQ3RaFwPZHEaQs3U4NFbx3xH
	yqPRGVIW+Y5HSQ/Aas8OYYXC7qDezUua+uT+1b6XvZAXvbkVAbb4s+3cpciFRgVat7AsfC8Domd
	5dkMwKO7mujDRGiNQYYqvs0rPiOOUP7YtDwrIwtsbJomv8jIx7uPn9yYDj7OR9E8TzGYgxUwwTt
	7r6bNdKjvnWl/OogybSvt7EqJF3eSidbqvC54vIYK+bxSGuvyMFODIEE3q/eGjtV3
X-Received: by 2002:a05:6102:e07:b0:7ba:9a61:23eb with SMTP id ada2fe7eead31-7daec8b8073mr1194234137.37.1796383905627;
        Fri, 04 Dec 2026 03:31:45 -0800 (PST)
X-Received: by 2002:a05:6102:e07:b0:7ba:9a61:23eb with SMTP id ada2fe7eead31-7daec8b8073mr1194204137.37.1796383905107;
        Fri, 04 Dec 2026 03:31:45 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:44 -0800 (PST)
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
Subject: [PATCH v5 15/24] ASoC: qcom: audioreach: send static cfg blobs to speaker protection modules
Date: Fri,  4 Dec 2026 11:30:51 +0000
Message-ID: <20261204113101.1141644-16-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12a4a2 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=OAJap1ZGhMVArrtS6vMA:9 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: P2Au0_opkkJpPge2Jkx4e77_SiKWSrli
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXyOV/V2Y78cAR
 qpOWqL0zMo54XCC6tb29LPFGW+VkffaZbr/KjDKZ5NAlI3zwPt2cw9gE1yIBMsXwAohxf49pE3A
 Tvgzp66UTRJ9PxZBC3t9vdOoL8GyYJ+ENhWSkDk+HQPNertn7xEu0WhkCY2Nki+db9kCALF+fME
 sBaKmER5Q6cknqFZO7vDePG5UdJ5dY1cg32EBAZSeIwZRxeb6mCTpqKlw97xlP/NEBqL0NCo+bl
 f9p9W/27ulh8HW4UbeYQ3uK/j/uhcL3i6CXSmXpacszzkGaelk4sXnxou0sQr6EhTz0zu1feKHF
 lLgr8uQ0JW3TDzpoPi4enDc0wjF93LzhYjJDMnErya3Va/TjyvrV4WXTz4dl7T9ND6vpJiuRscd
 Gz1fMcztV/g1R45+uU8eazcxx3HzbgLScOj2BGgnRi6QS8faL+xVunH4pIlc035RFiGipeRwCYC
 mQw3PqErN3KCUeXHhKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX3r2+hZNllPGR
 EGtc9U9rQ+FI2cux3VfLHOMvv5TjS5lwKtY2WtBb3kMf95zBIDT2kWs7ipUWk/17ys/qWcn+C4U
 GXCMuOKioLofc1PJis7bYKCu9ICpDp4=
X-Proofpoint-GUID: P2Au0_opkkJpPge2Jkx4e77_SiKWSrli
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection modules need tuning parameters from the topology
cfg blob, which is never sent to the DSP.

Send it once the module is configured, in small SET_CFG commands split
on parameter boundaries, with each payload padded to 8 bytes as the DSP
expects. Every record is checked against the end of the blob, and a
malformed blob is rejected. A blob not laid out as parameter records is
sent whole.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 139 ++++++++++++++++++++++++++++++
 1 file changed, 139 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 3555c97c2000..fd803d6ceccd 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1929,6 +1929,141 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	return rc;
 }
 
+/* Keep each SET_CFG small; a larger single parameter is sent on its own */
+#define AR_SP_CFG_MAX_CHUNK_BYTES	512
+
+static int audioreach_speaker_protection_send_chunk(struct q6apm_graph *graph,
+						    const char *tag,
+						    const void *data, int size,
+						    int chunk_idx)
+{
+	int rc;
+
+	struct gpr_pkt *pkt __free(kfree) = audioreach_alloc_apm_cmd_pkt(size, APM_CMD_SET_CFG, 0);
+	if (IS_ERR(pkt))
+		return PTR_ERR(pkt);
+
+	memcpy((void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE, data, size);
+
+	rc = q6apm_send_cmd_sync(graph->apm, pkt, 0);
+	if (rc)
+		dev_err(graph->dev, "%s cfg blob: chunk %d (%d bytes) failed: %d\n",
+			tag, chunk_idx, size, rc);
+	else
+		dev_dbg(graph->dev, "%s cfg blob: chunk %d (%d bytes) sent\n",
+			tag, chunk_idx, size);
+
+	return rc;
+}
+
+/*
+ * Walk the parameter records of a cfg blob. Each starts with the module's
+ * instance id and a param_size, followed by its payload and optional zero
+ * padding; a parameter smaller than a word may come without a payload word.
+ * Each record is checked against the end of the blob. With @dst, the records
+ * are copied there with their payload padded to 8 bytes, as the DSP expects.
+ * Returns the packed size, or -EINVAL if the blob is malformed.
+ */
+static int audioreach_sp_cfg_walk(const u32 *word, u32 num_words, u32 iid,
+				  u32 first, u32 *next, u8 *dst, u32 max_bytes)
+{
+	u32 pos = first, bytes = 0;
+
+	while (pos < num_words) {
+		u32 param_size, payload_words, avail, rec_bytes;
+
+		if (word[pos] != iid || num_words - pos < 4)
+			return -EINVAL;
+
+		param_size = word[pos + 2];
+		avail = (num_words - pos - 4) * sizeof(u32);
+		if (param_size < sizeof(u32) && avail && word[pos + 4] == iid) {
+			payload_words = 0;
+		} else {
+			if (param_size > avail)
+				return -EINVAL;
+			payload_words = DIV_ROUND_UP(param_size, sizeof(u32));
+		}
+
+		rec_bytes = APM_MODULE_PARAM_DATA_SIZE + ALIGN(param_size, 8);
+		if (bytes && bytes + rec_bytes > max_bytes)
+			break;
+
+		if (dst) {
+			memcpy(dst + bytes, &word[pos], APM_MODULE_PARAM_DATA_SIZE);
+			memset(dst + bytes + APM_MODULE_PARAM_DATA_SIZE, 0,
+			       rec_bytes - APM_MODULE_PARAM_DATA_SIZE);
+			memcpy(dst + bytes + APM_MODULE_PARAM_DATA_SIZE, &word[pos + 4],
+			       min(param_size, payload_words * (u32)sizeof(u32)));
+		}
+		bytes += rec_bytes;
+
+		pos += 4 + payload_words;
+		while (pos < num_words && !word[pos])
+			pos++;
+	}
+
+	if (next)
+		*next = pos;
+	return bytes;
+}
+
+static int audioreach_speaker_protection_send_static_cfg(struct q6apm_graph *graph,
+							 const struct audioreach_module *module,
+							 const char *tag)
+{
+	u32 size, num_words, pos = 0;
+	const u32 *word;
+	int total, rc = 0, chunk = 0;
+
+	if (!module->data || !module->data->size)
+		return 0;
+
+	size = le32_to_cpu(module->data->size);
+	word = (const u32 *)module->data->data;
+	num_words = size / sizeof(u32);
+
+	/* Not laid out as parameter records, so send it as the topology built it */
+	if (size % sizeof(u32) || !num_words || word[0] != module->instance_id)
+		return audioreach_speaker_protection_send_chunk(graph, tag, word, size, 0);
+
+	total = audioreach_sp_cfg_walk(word, num_words, module->instance_id, 0,
+				       NULL, NULL, U32_MAX);
+	if (total < 0) {
+		dev_err(graph->dev, "%s cfg blob is malformed\n", tag);
+		return total;
+	}
+
+	u8 *packed __free(kfree) = kmalloc(total, GFP_KERNEL);
+	if (!packed)
+		return -ENOMEM;
+
+	while (pos < num_words && !rc) {
+		int bytes = audioreach_sp_cfg_walk(word, num_words, module->instance_id,
+						   pos, &pos, packed,
+						   AR_SP_CFG_MAX_CHUNK_BYTES);
+		if (bytes <= 0)
+			return bytes ? bytes : -EINVAL;
+
+		rc = audioreach_speaker_protection_send_chunk(graph, tag, packed, bytes,
+							      chunk++);
+	}
+
+	return rc;
+}
+
+static int audioreach_speaker_protection_static_cfg(struct q6apm_graph *graph,
+						    const struct audioreach_module *module)
+{
+	return audioreach_speaker_protection_send_static_cfg(graph, module, "SP");
+}
+
+static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph,
+						       const struct audioreach_module *module)
+{
+	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
@@ -1982,6 +2117,8 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
 		rc = audioreach_speaker_protection(graph, module);
+		if (!rc)
+			rc = audioreach_speaker_protection_static_cfg(graph, module);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
@@ -1989,6 +2126,8 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 	case MODULE_ID_SPEAKER_PROTECTION_VI:
 		rc = audioreach_speaker_protection_vi(graph, module, cfg,
 						      READ_ONCE(sp_operation_mode));
+		if (!rc)
+			rc = audioreach_speaker_protection_vi_static_cfg(graph, module);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
-- 
2.53.0

