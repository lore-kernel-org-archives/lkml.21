Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737559;
	b=CVNYZxxOBm9LpKSKuq6k4nQhZ/ltgoN4wt7X+EWfP5lLI3G9Tyb1/nZIoJ+L3kHZcmJR
	 FtvHT8/gjiINnJxf0l2cBPxeff+Gyqbqv8nrK+61d2wW8FqVxkfWVOmkqFWCiZiPEiib2
	 dEnAHfi0qhjV2RjpsD6uxiet2U4hV8zQ1f4hdvZsgAwnK2tr/Ok0jF5F6m7HF1WhD2KdV
	 aZzgZp9kkfRXlDp3AusC6wJmUWi0FaYFAk7ytmv+hZq/rKnkB9IUdMEJJ666ywsrQPuRl
	 G8ucfvdZ49YNkVzPDQ9g2CBHuZ2JnyE56EAZdBOTkW2f6JsHMPXKis1vRWWtoz4gH2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737559;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bIOE68+ZjGnuXEUIswEJ/FAmyk++OeavXjAjceaXBfY=;
	b=oBrJVkJEGVXMuxTk2FSlBppNJ0H5euMQBY5o0gPD74ZSHsPjxB/b5PgsEFHZlKLowXKA
	 7vSwOb0jh65Box/Hr/Xqwe3XS9PWX5/81Oa9quyk1Pge6jZqfI5S9y7vZVX/XMW2Uw9W+
	 w5acERNr/6eT3HEgyKywXEzAaTqFGI8tBTHZGbPS/qOkl9SJtYuvVo8q/u2xS+x48Oure
	 vq9Q0NehiOVJFJGXlsGLkPILg59r1Jk6vmrwCo1VcF3d2QtDnoXqQ2ycGZRVKBxBG77yK
	 bEYkY5Yb3qAKsDOOAEKyOPC+qeaFWK2eBcVokhHdCdq+kNdAhwevWsbvYkVKzoByZPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HSjaR6lw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ST+HpE2g;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983A0606A684
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 983A0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HSjaR6lw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ST+HpE2g
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DB5sZ2434427
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 13:45:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bIOE68+ZjGn
	uXEUIswEJ/FAmyk++OeavXjAjceaXBfY=; b=HSjaR6lwYp+1DGDmMQo7ug4IPEf
	5vajTpGHntvRfOn6Ao7bvxvT7+M0SKUHnccgF/DzR5obLUKvn0mSne/MGa6DctGi
	XF3pgvirIoMpcSUp525qIISmNXCloX7z3/vxOBWAgcnYrYImj2JAqPGD0wxmuhSD
	T1MjhN2/13witHYMhDsW/QIz2XRxVRXGxTUUImLzjpa14Gsb537q7uLj66qptcwq
	GC5OEPFIAIqC0JEFoIOiSZDaOJd3TfZ/v0zw3cky6Kp+8uOLwLs6uOvLT+19IbaV
	EZtpu7V2+YO5V2ffhjdZR1YdF1oMTRDcY6pnLv8BMGRgrKAl3ZX2kC7NCpA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3es532-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:45:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949dc497896so495272685a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796737557; x=1797342357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bIOE68+ZjGnuXEUIswEJ/FAmyk++OeavXjAjceaXBfY=;
        b=ST+HpE2gQhyX5IZZyDd73PUpKuqeZyBWA7kSxieG4tN13cNZ0ERMPmN2LSYA0kwBx8
         XScMvj5axo4LthPU1yNtVH0gpMHj8neAvDYxhTB/VP6+GopoZTiakVaE8FIZe0TalAjI
         vUq/IBNg8Q72EJOqt5CzTchoX3Z3XuqD93a1yeghtS2OJB9hiJqK5lSmD9vyYky5c/82
         5tsapJR58IwYinuuHWv4KggDUYs1D8Y4iFQzgZFIlyRQ3YvrR70VV2CSUAh0fO4+b3Xw
         i/96W767T72BcRfAz0uZvuIqvKhWJBkXZloVEeL2LIqctQMwmKl8MCqC+vipuQJx5o7e
         PDrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737557; x=1797342357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bIOE68+ZjGnuXEUIswEJ/FAmyk++OeavXjAjceaXBfY=;
        b=FuMPmZNReEaV6X4fiLzbibt10bs5gHY/9TH2PQo/rza+ExzjINMQ9eiMWdXABMuvKv
         MY/wTUASJgnhatrvoYtRTg+MSxhQQae7NtYIibtDnWxcmi3NkRdJu3+bzXykYGmYQzjQ
         /dRehjfZfwuYS4lszmuId+c4WhP9JCNJDG26Pmb0N/RMJSXK9OYknrFgsAwZJcoP8nfC
         ON7D1MPQc2giwqTlRwmsriHsuvCfPhUDaVX/tIaEFYsDJgogNXqbKPWSfp7uG9Kg78Ny
         K76/js42vFw4nnH8g8YH/ThX6ynLXz5SsL08Y1R0xRLcLZHzwjT1Oa9mQ6TxFqzPDadu
         3zmA==
X-Forwarded-Encrypted: i=1; AL+hErFmWbKPxAAsAKoTkah/DV4LIekH1SXyJcTQpyv7Yl7tRzO0TRfTpAx9cmEWMHSZ+RtsEc7nCFiVjdW2Kos=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nkW1A/ipu9PuiD3i43/hVzTRXCn418VMjr1U667d26GYiZrZO
	ATcN1ABdDnRyJo/v3m41RAtmWU+D4FBLgJVA4SgFLXUE/kjw56tB5MuvXuGc58VgleVQSq0xW7T
	t2qGWnDFPKS6NS2naiRl7OfdwG70J6+HX2dZkewTvEIwITFpD5HkXn1O0WLkhDqiSvBc=
X-Gm-Gg: AZFdTZdm2dhLnFbKpik7p74oNC4PQvNV7ixEuC5UQtxB6FMXGa5pSysc+OyF5BVv7tw
	jE2wSujxJiH+SP7tY7BcdGSotmUB49Y49b4lZRUerDFdNOwHO3g2EhOBFIgxv8n2lCcdfnOPw61
	iGHdNu5fF64T/Vb3CbKh3nK50Cl7xmQ18GNwhsWTvWtxtGT1JVnsQQydOf0lBt+MYOfQYCy3e7K
	/B0FpB/wtMi0veooxJ5z7Z8aPMhrkvysIRBQuULTeHxrkhFlXq3tisWsSbiZayTvu9jtAohTXtb
	01y7nUwBRMWG/mkvl08EJbGgKJSA36aCgPNFzLF9sVpYMSrJI9JJ4hdXptvIjBlRuSAVVRYrDeg
	T2D0HTTM1m/a6f/ddaLeWoECAEsBtRdhz9gJLHN7Z5sAJXgFcR8hHcijx/YxnZxOd
X-Received: by 2002:a05:620a:404a:b0:94a:42a8:da01 with SMTP id af79cd13be357-94a827939b4mr2135201585a.24.1796737556637;
        Tue, 08 Dec 2026 05:45:56 -0800 (PST)
X-Received: by 2002:a05:620a:404a:b0:94a:42a8:da01 with SMTP id af79cd13be357-94a827939b4mr2135197285a.24.1796737556094;
        Tue, 08 Dec 2026 05:45:56 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bff5cesm75134285e9.14.2026.12.08.05.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:45:55 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>,
        Charles Keepax <ckeepax@opensource.cirrus.com>,
        Vinod Koul <vkoul@kernel.org>
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>,
        Jaroslav Kysela <perex@perex.cz>, Liam Girdwood <lgirdwood@gmail.com>,
        Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Sanyog Kale <sanyog.r.kale@intel.com>, Takashi Iwai <tiwai@suse.com>,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v2 2/2] ASoC: SDCA: class_function: mark PDM data-port terminals
Date: Tue,  8 Dec 2026 13:45:43 +0000
Message-ID: <20261208134543.76920-3-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: wGTUSzz6sM69PwJ1e0Z8h8d5DEWtZiLq
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b180a15 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=w1d2syhTAAAA:8
 a=EUspDBNiAAAA:8 a=0o_WhHQcJ6e7tPDH-2wA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfXwqQBeLr2VwQH
 qKDyQOJZ/KxtZ9nEk4tC5d6PHn9t9Q+m7OkqYcH1ZtMy99mmEB+V2mSv0bx1cfB0nas2KYZc+8b
 EVLJPkp6s96+Q6KIgTeENdKlt72qU2M=
X-Proofpoint-ORIG-GUID: wGTUSzz6sM69PwJ1e0Z8h8d5DEWtZiLq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX5WPCWfvyToBB
 JC0EpM+rAoiZVih/MJcdCX/TFwB6jZNnRmDbbc8S2xgjTMGJyDoUFInlw7HO1IOyNUrIxTxpkbe
 Yym6FCQf1a5k4ERut0nENuXilfstI+G067U3AZsHBEY19oIAZeJANMrZhr/HDPSaIijrU8RkyXg
 l+WuPsZp07hQ8BOSrpZQlO9Qva1r110yX9FSxrG37vF+KDPmnfdd79Cnfja8DmXnaqQUJfMd5Am
 coMEfZlV29w3gWY9LueOc+TfaQ93frY0ncbtR2VMCE2BCheGLiMpkGubqQt23Msv7Metn4Ksliw
 qM552k3icivWWquenzB+TVThZsHI3TpjInIHj+OtKaBIYDc4dyHGREDH1PFhimNFL0P+wxNuHtb
 RylzCisQ+FEk93QspqE/dFWBYZKkC41ddFm/2JrnUms9vEiKqOAUVpOn8UvrVvaFvLc9npSiCbr
 LOHrLOB8KVEiEGCFp9A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080047

snd_sdw_params_to_config() leaves sconfig.type at SDW_STREAM_PCM,
which is wrong when the DAI is routed to a PDM data-port terminal.

Set sconfig.type to SDW_STREAM_PDM for PDM terminals so the SoundWire
core sees the right type and does not enforce bps match against the
PCM-container-width value stamped by the helper.

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/sdca/sdca_class_function.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/sdca/sdca_class_function.c b/sound/soc/sdca/sdca_class_function.c
index 1f0b5954a948..2483ecca7469 100644
--- a/sound/soc/sdca/sdca_class_function.c
+++ b/sound/soc/sdca/sdca_class_function.c
@@ -143,6 +143,9 @@ static int class_function_sdw_add_peripheral(struct snd_pcm_substream *substream
 
 	snd_sdw_params_to_config(substream, params, &sconfig, &pconfig);
 
+	if (sdca_asoc_dai_is_pdm(drv->function, dai))
+		sconfig.type = SDW_STREAM_PDM;
+
 	/*
 	 * FIXME: As also noted in sdca_asoc_get_port(), currently only
 	 * a single unshared port is supported for each DAI.
-- 
2.53.0

