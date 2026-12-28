Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469532;
	b=pJykiOEorcdWQGhjBXC9dkgS6/aHAVuQlpNZXHdnoyaf6EIiPIj+h3Zb61kp+w+UJ1Nk
	 D/akhSXCYGShp2o6VboEsomTtooNaJsI9j2r0gtWIk81L2XMV5Jle4LUp66GxJUTCGX3Y
	 pmMGAVgqWz8Nnp4wyyB3itY7APwFye82qqCDf0Wz9v0MynH9hXVUsCp2pDkMsIsQl1h2B
	 6YQaSl0cUjYFaD6acx9VhtIbkHZfpt35ED+Rv+qM2jhQ3FQWc83o8AKmFsZwsas8XR9/7
	 qRWpQA3qQebea1m10xbS/JgsRLM5lQsIv8lBwaGlb5YubOR2H8QRUyzatghEvatyLcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XneSdOOsYZX2u+EzRSxlbVf6x9xihoY5avq9f14HblU=;
	b=qlIcqthbbQ7dvCrUGDoTrnsUcmI5xKxkPqRi0uy5VFhpuFl9JwCHBaGr0Wre1t4eE7yj
	 g0CxJk0/5cXFfOadWY40U6+rKLGyE/zV/STcQ15i+EAeKtk0Go+fYyCEuMaig8PxRxgU2
	 n+NDrb2vgArqRR/1kaS1Sdu+VwjkxZYJ/tP8l02gFow+23rZc+B8xVf7I7k+zn+SjSR4f
	 lTTlvWM/a4NSmXJVgMvfTWzgNCX4DVj7OpLkz2i/nHv5rPqKSShbmBdLNbNvpK3cT5ldo
	 L/+O3yzd9WCk4bqsOagRZTmr1WSaA5HW45/cmhOYB37rTO7chnd0Kz2HXf80lcqzpGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="yL/pbCB6";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D204C606A6A6
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D204C606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yL/pbCB6
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so42238895e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469530; x=1799074330; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XneSdOOsYZX2u+EzRSxlbVf6x9xihoY5avq9f14HblU=;
        b=yL/pbCB6wR2WO2DXlukPNTjZxOiQzKT26IX6LBePZfGoTukAt3rzkRQr3xp6TP7fJq
         qZ9o8aemOItfyNYAKcRkAfPodoS1Nr8UU1MxXSNSANdjkWnWPcVFuo54ZM5PEmjJBKx0
         mpPRmrClZOwSa86B58up1Pi5y0miAsMgSfIE75kyZ9YWQtDdzDuAJWTrRBjG/JE3N2Jd
         DJaekO4gkWisQ5IczQjzHTwuqPgPpmg6ymuHem9UZnJNhF7XXAC+F+hcRMKzbdWI8MmE
         xAv3Du1PpYTOrqniysMqHyLVFNGAuR5XF+lz8UI8Q5iGQC5HFDGKDb3hvC/qw1wHescB
         VLmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469530; x=1799074330;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XneSdOOsYZX2u+EzRSxlbVf6x9xihoY5avq9f14HblU=;
        b=M3FitbRWXMZbS45TsuYerAM3PSj34CYBxFIB9o+Cdc1VCj8hdNzU6TawzJmC+2Bhgb
         mJYqzEgSm9dTgw8ukr1GXSpcbreAGq+rm7bUay8qXU/ZqJ6YTJCTQ8LmiWNnq7LFKXOR
         JvdgyOBJv23u1z23KQX81ze6nB7p0MZZ01hzxj+Osswk+exF9DATV7eGVRivOC9Xa/9x
         jyh9pDYqYCp8/wzduvqRD9TcyuKYw4M7lh1/B7dWaCQ85K81I86y5NaZrq3GJTMPDFS/
         6+47mkGkDkGiVbxNmC7EMnVgq+n87Oxycv3iqhJe5VGxM2bn1DAP6PLgSlYzV/ciFggP
         xDuQ==
X-Forwarded-Encrypted: i=1; AL+hErFXfGg4y8Jp1uM7ZJmfvgHGX72Mu8DoGWIoMOaAMWxkYrIK8wel/z3M2493DstSyoae5r2X8+HuLuTZKAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uECzcZHw7OSeahBdCLXdGJ+QZBKAkoV/l3dh7jCBrIbvPfC4jkB
	YD4yi4xyfxKkFWH90DYz+Cwu2J1TP3OI0jSdedbz1PwM0+lukxQ1Mh/aQhRRWr1FL9M=
X-Gm-Gg: AZFdTZcRnKOPPLIesXMeGfoQafdQGpeOP3q/7P3xkgWVlAdZnTTrPiBb2kifT4D/eO1
	QBf7E+NYil6z3sog5wSe910Cp8LjjFyUqAhYOhQkXtihVPYMw0C+tZMz/YiRdR3zJGuU5LVDtqg
	m3V4neTiSoFcpNJ5oV+/tWup64VbBftoDgAqSmYW6QxKz0ZTJ2Gn2JuLKTh+H/Dl+d+mLtwafmD
	JYpheqkKRspWwc3bR9zmXFoC8arT0xZxtpYNzFs7/Yw++jHPYh0mEGJrtgZyjsTp84wR8k5qwkS
	ggN8Oo/qqZNxe7+OQzdIpajvphCFd9luO4Vgc0RgFAWxzrGaTKNPtMptxTjYjMt3PC7GQNmMaOw
	fw8JkR3uLoLayx099RAOjPWZU9p4Va7LgDBuB7mh+cVI/5oRsrjmKxXQ9Uq+lxW9tIWtJ7V5uhs
	NtyxVnXwRM0MX1f5ctpn89j8T8myndLyiq3WMFy7qtwqGSZOyvMXaO1LKV/tqAIXN8E7ZDQinTE
	z5U99BIOBCxPKAbyYpBUBT0Dv7xl6eQeGPgIPPUPEcAnhqELIsTCoo0SKCp66JmlT0EciIEqiba
	QCnzSuKDuhIU4DsPnUwAIGZ4d5z1AtRK4V39ZWEUwfzLQPZmlnvmA+DAdmne
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id 5b1f17b1804b1-4bdd20f7cf6mr290149725e9.4.1798469530270;
        Mon, 28 Dec 2026 06:52:10 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:09 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:51 +0100
Subject: [PATCH 3/7] ASoC: qcom: qdsp6: q6afe-clocks: Add senary PCM bit
 clocks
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
Message-Id: <20261228-qdsp6-pcm-v1-3-27884c52e380@linaro.org>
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

Register the internal and external bit clocks for the senary PCM
interface so consumers can request them through the common clock
framework, similar to the other five PCM interfaces.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 sound/soc/qcom/qdsp6/q6afe-clocks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/q6afe-clocks.c b/sound/soc/qcom/qdsp6/q6afe-clocks.c
index 84b9018c36ba..666b3a0d778d 100644
--- a/sound/soc/qcom/qdsp6/q6afe-clocks.c
+++ b/sound/soc/qcom/qdsp6/q6afe-clocks.c
@@ -54,6 +54,8 @@ static const struct q6dsp_clk_init q6afe_clks[] = {
 	Q6AFE_CLK(LPASS_CLK_ID_QUIN_PCM_IBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_QUIN_PCM_EBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_QUI_PCM_OSR),
+	Q6AFE_CLK(LPASS_CLK_ID_SEN_PCM_IBIT),
+	Q6AFE_CLK(LPASS_CLK_ID_SEN_PCM_EBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_PRI_TDM_IBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_PRI_TDM_EBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_SEC_TDM_IBIT),

-- 
2.56.1

