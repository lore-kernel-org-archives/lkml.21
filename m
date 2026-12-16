Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408249;
	b=YjjPNSqfWcJfSdHtprr6oyOW0ar9rna6RTz7nbtOFA+KnkocJWdK1pN5YSsZHNT7v/kw
	 FV+ClFq9l0b9hKtIsHlF54jxv0ndlj8jwO9yS0pr1wVx6NLXcGPksztCrWYjvF1F99Ccs
	 t7l/Cv/xLaii6e8AjIvhO8Wnn7Q/s3a2S/3SCPoaKacjwMiOd/0+O2xVllZcdjcTC3eUv
	 RMhbKXub+hu7Sgl7ZwlLXQVZcHWMJQq1cvP2E5nHYDo858EtQrtUKn6+vrE2GyeFl+1Tx
	 Ou/M1ftJSaBZ6S55Eif5LJf/Gdu5FlsMJFWNbx3GvpK9cVEWAN+2KK7y6L98iuGI/sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408249;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6fDpFQWLZybYvkq6/BD8DIcWgn36TlLb9xBcD6ezUKQ=;
	b=ZRSp0eiyLJjI4dlPQEf2lUddsSw4rsT5GnpZCOuC6NO2tqWfXesyXAScffaZvn8Z2wGS
	 G+nQVg1Y0gX8DJiWKR5paB9ANb/EIx8H4pAapoaj9DfhR8+A3m7xyqRxqySz5r0tesRqc
	 VOya2K0BYkUi8AifNCTPyJ4ron39X1h7ERdi2LUVOZA64/HRm3r+FOLqytjVHETDWnN7Z
	 wZU9MPGvxYNQT24Emxo4YoCCRwwF06G1uVs4DmVm12jLtXO41nOGlRLR4nQEX6lyfV1Ui
	 ICdRx1f88I5xkdFj6OVOYWUDgt2WsO8M0s8w9EUr7ElCdIp9z/3RG1K6sbL/mR65Kpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DGed2UBH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PJj36njf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05107606A697
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05107606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DGed2UBH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PJj36njf
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG5rEnO105768
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6fDpFQWLZyb
	Yvkq6/BD8DIcWgn36TlLb9xBcD6ezUKQ=; b=DGed2UBHkZt/OOoJLS+vyJrvHO8
	p8IrmtnG9bhbc/xkaUpcXkQz/1EvWQPSHW+O4OMQ+WV76pEzTpvI/RKSQeyIFho5
	L0hMu5AI8VcjPFzf3MUhdJUC6pvM7lOYkr7LJzJPSFKDZXoBMeCDFAtCkLFfvlOz
	WtXm3HKXHdGiT78LHM6pZVNV9z0mZ2iSfEXDuTYRcmJjyouUzE/Vm6nYSQL1jvAm
	XPZS1imUGAtkhk+txBPJpLrXLB/5/jWd3WGvmYskUiUjWu3729OX+wPRcnWMY1kz
	3YXwKY1VMbZ3xwsrcAWEmtoE6ISdmpqj+FhmA8ArL2gJQAHJHlaskwebrgw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1rgum-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:06 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-990835cec5aso843259241.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:04:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408246; x=1798013046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fDpFQWLZybYvkq6/BD8DIcWgn36TlLb9xBcD6ezUKQ=;
        b=PJj36njfbjXR4ZrJVjoKb9Zm6Wjj3n+r5J48JZowCKGBZ073FaRlkuXiRSroorFP6U
         dQstb93/tycWFH6cH7se4ZE6oxKLZ4ivIaXJQ+ENVWs+7jLqarMXpawmBHC5sbtyLaYE
         fSVKhOrIqc4SO/t2iaGW4WrL1yt7hOx02uhhHaMU9AiB4wXN0xX1purdmzijxM4iiUiD
         Nsv8r+uEKT0gye9L1B2wKGYyt77Zhf57DRThJOk/NRhTzexHTUDnKE9uhBqbMsjxx2YB
         jrcWX/9DmasVsR/o6cdXlpbox9/zcZsrfcUZUq9ziCOOVaFGqPuTvUim2fhDn2yHNd8u
         dl7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408246; x=1798013046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6fDpFQWLZybYvkq6/BD8DIcWgn36TlLb9xBcD6ezUKQ=;
        b=L/2KSbwlcRo2SSOeysHwZVicilAn9Q1QP04z8L645KBiqGdeBX/GYhfBTyFudotqyi
         IIYh2OxGzS+uZ1prtmqvrEr48yPxyyVYVKjipvGlVwgiiBGdQsGYqPmj1ezShBQcuHcY
         2M38SREUBijaKFgb5vbuScBNLg42HaXQLx1q3v8e/xizZE45ZXHTVqY7ZrqIgRv0VYlP
         cDLsLAwjkLiGt2jsIG8GcwtzUaQSoAlrXsY5m8cKUhj+S3UTJmrGLaFt3b/atdRfcfvJ
         BDyZ4gvZXfSC//SmwUfjhxJnlH8nwZdd9krU5P5OsHfM7UF7Yh7lR0PQNpmWE5+AepLj
         xQWw==
X-Forwarded-Encrypted: i=1; AL+hErFJz+NHkpNx/FXW0tDM2P2hCGv3mhXHAtMazt2IcpvR0FGutQB3L11QNIRrPFPFj60vqYosJwtzBc9PUJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXJaZLy8uOoVV5xdLgW4pyYHY3PmjHh3VyUhuUKZQWKOrZGqfB
	9lQmTEXRkbIFhIzb/JvAA6fmTlDtlQ9B9/mt2fedX6p1K3AlSTzgMnOZTU+fLuQc+3Auaqqt+GX
	tl6/T3EHThl9hvVMNwD4oBHXvOaZAY+nXaYlKJJz5lzX88EP6bSVbj8SsyT4RHJEY6k4=
X-Gm-Gg: AZFdTZerMQfq8xs+0p9mUHh/5ptMgSMeUEnlklw1HIM0o3y5JCobAyRR05Dcaz6tDCr
	msVlHYGOEfW02PDv7zDOMgVG+6q9jAG7zHzh3ecY8hqtBd71IvHE069j4XPEdATmvPPNuitC0ZC
	TpUqomL8YKe2zkhZzjUidNg0B0arD4Cdd8kWPTVd9QEwdy3WMInk1xZ/w4qMqpj27CUOVJc2IF5
	GBa4aS5aaddyXnApMSVNNboY4zro5Jtf73d2hjIUxzdL4azfzs9PSgW3yV6PQTw3ue9m7DC6zHR
	Kk3dNKYfGPjjOLf6AYm4rsTtRUWHkBIGe/fP50mDYcX1Z23BR1kGReMvWVDY5vCcG7WvG9ZAEFM
	n9EB68vPuxYXzRHcrX0mYy195ogKtGX/cSXi9lUikOp2TTy2kMjQUqRBfX2j/NWZuDrAgnNOnmx
	M=
X-Received: by 2002:a05:6102:441f:b0:7cb:cfcf:3d01 with SMTP id ada2fe7eead31-7dbd2486cc8mr322890137.33.1797408246063;
        Wed, 16 Dec 2026 00:04:06 -0800 (PST)
X-Received: by 2002:a05:6102:441f:b0:7cb:cfcf:3d01 with SMTP id ada2fe7eead31-7dbd2486cc8mr322872137.33.1797408245555;
        Wed, 16 Dec 2026 00:04:05 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:04 -0800 (PST)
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
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 15/25] ASoC: qcom: audioreach: send cached R0/T0 to the VI module in normal mode
Date: Wed, 16 Dec 2026 08:03:13 +0000
Message-ID: <20261216080323.19893-16-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXwz3wqrFztoJa
 VGr5F1TpetVkhtwy2EIkNTqibLNJY6aDgOxEeo5TFKqy/mZofc3kE4ly4F+Yf5gCHWnnpbzHCCl
 sz2sU4EFN3i7Hf5c0W0sbAqg+AdUuiLJjBhRm2AeuTLSg8f3ZO0XlYMUaPc6mym8u6ITdZGo1Tk
 qZl7lPtet//EDrqXaNHn6RImWQIBuMyRdu1FB9eqovzF4BzAjo4KxDAXkfPWG1uKQtmYJ8jb7uy
 rMa5Wl7eV0QRzPdhMtwde5EUCZ08myYsMLSgShF5cfMPeCcbG0QARyoikNdgQYVF96N3Aosfi7Q
 AbJk3UUrUAMlwJpTuUxLjTD6qWQ7VJhPvfERZUgG+jFo76lkgM4X/YLOjVvA5k3WksnU4C54/U5
 5lqsqNB0a/bLb2yf6Zk6zr+07zeKCzkrkQr2DxbPI0atIQNxGcKn2Qgw9MF996eA6r5NvF25iA1
 1P36Qij9XUl76M4PQGA==
X-Proofpoint-ORIG-GUID: Ob6_53Szxki9Vy2mFuKabHYUcrLWBxlB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX6Y4bYFiBs7/2
 pywO8YqPukqx5LGpJrd0PR5iFonDE6HLnzDIcSq7CH72abYxAzeiaDCiW0Is++uW9po/TiJs07w
 HxOnHLLpdl9U4gpz6isET2kWuUriw2Q=
X-Proofpoint-GUID: Ob6_53Szxki9Vy2mFuKabHYUcrLWBxlB
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b2245f6 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=DQPIJUV9FfOCZasrw2UA:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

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
 sound/soc/qcom/qdsp6/audioreach.c | 176 ++++++++++++++++++++++++++++++
 sound/soc/qcom/qdsp6/audioreach.h |  21 ++++
 2 files changed, 197 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 42efa9a229e9..bce31501cb4b 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -37,6 +37,15 @@ struct sp_vi_r0_result {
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
@@ -287,6 +296,15 @@ struct apm_module_sp_vi_channel_map_cfg {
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
@@ -1607,6 +1625,86 @@ static int sp_vi_q24_to_int_frac(s32 val, int *frac)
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
@@ -1675,6 +1773,14 @@ void audioreach_vi_calibration_event(struct device *dev,
 				 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
 		}
 
+		/* Only a run where every speaker succeeded gives a usable R0/T0 set */
+		if (success) {
+			guard(mutex)(&sp_vi_r0t0_cfg_lock);
+			sp_vi_r0t0_cfg.num_ch = num_ch;
+			for (i = 0; i < num_ch; i++)
+				sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+		}
+
 		dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
 		finish = true;
 	}
@@ -1835,6 +1941,76 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	if (rc)
 		goto unwind_cal;
 
+	if (mode == PARAM_ID_SP_VI_OP_MODE_NORMAL) {
+		struct apm_module_sp_th_vi_r0t0_cfg *r0t0_cfg;
+		struct sp_vi_r0t0_cfg snapshot;
+		int r0t0_sz;
+
+		/*
+		 * Snapshot under the lock so the SET_CFG build + q6apm_send_cmd_sync()
+		 * below run without it held. The response arrives on the single-
+		 * threaded qcom_apr_rx workqueue, and the VI event handler running
+		 * on that same wq takes sp_vi_r0t0_cfg_lock -- holding it across
+		 * the send would deadlock.
+		 */
+		scoped_guard(mutex, &sp_vi_r0t0_cfg_lock)
+			snapshot = sp_vi_r0t0_cfg;
+
+		if (!snapshot.num_ch)
+			return 0;
+
+		if (snapshot.num_ch != num_speakers) {
+			dev_err(graph->dev,
+				"SP R0T0 is for %u speakers, graph has %u\n",
+				snapshot.num_ch, num_speakers);
+			return -EINVAL;
+		}
+
+		r0t0_sz = APM_SP_TH_VI_R0T0_CFG_PSIZE(snapshot.num_ch);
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
+		r0t0_cfg->cfg.num_ch = snapshot.num_ch;
+		for (i = 0; i < snapshot.num_ch; i++) {
+			r0t0_cfg->cfg.r0t0_cfg[i].r0_cali_q24 = snapshot.r0_cali_q24[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].t0_cali_q6 = snapshot.t0_cali_q6[i];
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
+			 snapshot.num_ch);
+		for (i = 0; i < snapshot.num_ch; i++) {
+			int r0_int, r0_frac;
+
+			r0_int = sp_vi_q24_to_int_frac(snapshot.r0_cali_q24[i], &r0_frac);
+			dev_info(graph->dev,
+				 "  SP ch%u: R0 %d.%03d ohms, T0 %d.%03d degC\n",
+				 i, r0_int, r0_frac,
+				 snapshot.t0_cali_q6[i] / 64,
+				 abs((snapshot.t0_cali_q6[i] % 64) * 1000 / 64));
+		}
+	}
+
 	return rc;
 
 unwind_cal:
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 9774c6edd421..3204244e8eb3 100644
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
 
@@ -1117,6 +1136,8 @@ int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      uint32_t param_id, uint32_t param_val);
 u32 audioreach_get_sp_operation_mode(void);
 int audioreach_trigger_sp_calibration(void);
+void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count);
+int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
-- 
2.53.0

