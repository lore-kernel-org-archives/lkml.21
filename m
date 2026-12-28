Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469529;
	b=R/ZZU1HMxT4YzfesPVBUzIkfmK3M3cIlPwDInrB3Hk/AaO2h5Yl6iE9ClQbBOgF//yxw
	 JrnecgRPIeT5WTLAett0snC9IQY9Yd9Qg77A6WdUCpiJvO3fnc2+otGSzzxP7FbcAD3t3
	 7s0013609696nHb4lLPoWCgIN+dsQqAUwiTxn7oYycEwIGS1REEbjfAAO7bKqEvimVG1v
	 KxuiPW7BkKUZDmlAsF2t328ehgu1Q3m9BjihjVxgB64OlkTwLFh9NydvbhViqEvbmAHFL
	 RZ8W9D21pnU3IRBNJ6DkpQY7e8u47kCbAs9wyAZ8Cn4v211XGz8NTuXTAl7OsVFOz9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3SGOOQrxruvJukR5IJtYNzNZnBdAdp3MABO42EINNHw=;
	b=pl+PkWbVhvJOk2OJ27IhRkBDbej+X2583QI1M9kzFadZe9YLJmvzOdghMMYAEcLFVuAn
	 LqmCPaMGMakbxjYYc+b6Z78iBVn2Sh4Qd9dSmPG2EmbywBKsvMwRZRF2PTiSVk8V4HCrh
	 rQnqvz1Bt5ZGxZJA1lLxTzfgU3jBhddqdgI9WcGKDCbc10a9/WfxYrJ9j44bUx0wqajIV
	 j0HOJeO0CwPEHdv2+T1F9Y6btcOKJdNT0V50Q1lpCM6+jtM/7CBxV/XbVVdBRGBSLMZHt
	 GfnQl1CUQVoLG1qftrnAZcd6CloTXF/5WO8d7MOzwEaEVINByNvPZYAmwbGyhFUC99Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rZH9LXNa;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D346606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D346606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rZH9LXNa
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso45227185e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469528; x=1799074328; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3SGOOQrxruvJukR5IJtYNzNZnBdAdp3MABO42EINNHw=;
        b=rZH9LXNak44eC+dwjKT9dntzwa6nlU4IOYksgjujJ1sd5F0kP87F0wH45NU98D2fmV
         rBYqd8d7CNnW2ZkArhPouL9DQtsG1SCYkIIapxrFS1tc8FTxNkJOdQM16FbinArE9ej1
         hW2tfX8HUba27ZXmavYCpqkbTj+ZwvsKhG85vbWo1Z1cQPR1tmZl6kR//AxFPcBCdXmY
         +ELa7b7tuyqBv8ic7oOR5ULUqYArdmLSl/VJHphBHX4HsAsu+uuDfDwvEEo9Pf8e0ZNi
         1f/pbtAcGUh/VAFs+6ZLAW2G/7J9Kgo+mbWaau1MexEIg8mQYJfEgYZDxg2QXE9DSClv
         eYsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469528; x=1799074328;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3SGOOQrxruvJukR5IJtYNzNZnBdAdp3MABO42EINNHw=;
        b=u2H8keRvg1hsu7ksRBTvc1ngZijbU6e4QkIZ70EcrYawH35Ssjca+VeEjJz0jg7Gx0
         5ia0/1muaOGHS5b9zulImScbs7eZ4pBQuQ6xjaPlSoIBqprok0Wlo13dZdcCFsl/h2sQ
         alIiJ0BzAJFgeECNSgwNIiwWIEui5j/Y1fJXfj12RK82aA6HXYJrovJLO4RSvHRdxrDr
         IJXP+uO/i98f3M9dFfY9ChTvhYEw58JO/7q69UASLfHg+8xjoRYnApS1WLMXD0EIIkz1
         gk4rRTM66qDErluX+HhAk7XpxezZwPaimgyL9fuwvTm6gCd6IWTo5F+R9EpCCvW2X/jW
         ewKQ==
X-Forwarded-Encrypted: i=1; AL+hErHvQH6UV2AjgYblxrOx6J3j2NN2civNU3LPqHiwQSpyk67hnkJWmGJZqfSP10Yx67yXFelfKguQSox9/mo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/+CXuM/EuayMwAlP6EK02fdQj2KprxKgXqHUyaobaXRlR9Fdb
	LbT8uOoE4Vxtj8crJQ0MFNh3ai+SaTwYEB/odoXRNRYAhEmqzmpT5no5rL69eBNl27E=
X-Gm-Gg: AZFdTZfbexjdRUOusGM515g/Xm089ArPE0PrTJPMpVM66YCI2VZbmipwnotyuNywu8f
	kkf1tJnK0jqj7xkLdLEliyaaZD9ZlyAraE0a3g6RUKWg9/KPdiUAyFkxd1O27wvb8H8O2EVxmVz
	OWy8E9nWWDEUI5B0oHOnXVw7IjNRNib5fhgmirPI9bO1iiL7HlDYFwlZzNiBcG7n4NCXpwYhyVN
	WMJsIBNQn9i/3GFB3wFxkH8Ln5fCX+JkBlCzC7S8ZTANAvmnyx+H8s1z5DuXtpiA1rmuADtggRv
	bzdGWox26jga2z5Af9AT311M+FDimXiIKZvruEpwwQiUaVH4TykkNy0yQtH273N/G/ul/tESIpA
	tT8m1bAcCX4o5skD4q538PKBh6TH3KIfh4+WyFjEs/QKPCE5hjXWRxyB+rMyhx+Xq20VKrcuErs
	w0+jTG0cSO30hJakjlNaMMyMHHNy5tlqj8rWd2URAKLJMiBa2GQx4Bgdtfz2Cq2ifhJ095cJwOZ
	L1SvBJJNu4UafoA/mBSPy9jUsk0bKM1ffawNtoc7Xn2xqlWGT9FIq7r+yW+sZsHSt5CboZ5Q3Os
	daMzarC4sgCgYDkfJBLEHQ7uzwyuy3pnOvc1kQMWxEe8AJX/GrizfcIHv+mN
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdcf8b5e12mr302025975e9.17.1798469527632;
        Mon, 28 Dec 2026 06:52:07 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:07 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:49 +0100
Subject: [PATCH 1/7] ASoC: dt-bindings: qcom,q6dsp-lpass-ports: Add PCM
 port and clock IDs
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qdsp6-pcm-v1-1-27884c52e380@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
In-Reply-To: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
To: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

Add DAI IDs for the primary through senary PCM interfaces supported by
Q6AFE. Each interface has separate RX and TX ports, similar to MI2S and
TDM. The binding already defines bit clock IDs for the first five PCM
interfaces. Add IDs for the internal and external bit clocks of the senary
interface so DT consumers can request them as well.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h b/include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h
index e6c792d9312f..c690941125d2 100644
--- a/include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h
+++ b/include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h
@@ -208,6 +208,18 @@
 #define AIF_TDM_TX_11		202
 #define AIF_TDM_RX_12		203
 #define AIF_TDM_TX_12		204
+#define PRIMARY_PCM_RX		205
+#define PRIMARY_PCM_TX		206
+#define SECONDARY_PCM_RX	207
+#define SECONDARY_PCM_TX	208
+#define TERTIARY_PCM_RX		209
+#define TERTIARY_PCM_TX		210
+#define QUATERNARY_PCM_RX	211
+#define QUATERNARY_PCM_TX	212
+#define QUINARY_PCM_RX		213
+#define QUINARY_PCM_TX		214
+#define SENARY_PCM_RX		215
+#define SENARY_PCM_TX		216
 
 #define LPASS_CLK_ID_PRI_MI2S_IBIT	1
 #define LPASS_CLK_ID_PRI_MI2S_EBIT	2
@@ -318,6 +330,9 @@
 #define LPASS_CLK_ID_VA_QAIF_IF0_IBIT	97
 #define LPASS_CLK_ID_VA_QAIF_IF0_EBIT	98
 
+#define LPASS_CLK_ID_SEN_PCM_IBIT	99
+#define LPASS_CLK_ID_SEN_PCM_EBIT	100
+
 #define LPASS_HW_AVTIMER_VOTE		101
 #define LPASS_HW_MACRO_VOTE		102
 #define LPASS_HW_DCODEC_VOTE		103

-- 
2.56.1

