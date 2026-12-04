Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399607;
	b=PM26fUlqkFxvj7q3RxjDOohYJ7P6FuFxwbEOSn8BjNZzpPFNiZu7SHR6qZNPPiv6kAtg
	 uvJ36pUCr14v2G8GOVNt7Goswj2RURzOPJcxpO15Yf7ExI1jcLZI/+1XJYvLHq6GX8oFO
	 efYwBedfuuUxuYQZ+nsOkchRKvqQ8SMBJNcznQOCE9QaFMvOG/0nw/ncsej/B+dCwH57e
	 RBSfbVs6FrCMIxkZIFxadzW86K0qSXmLVNYuRH5qxelkJERVCiuj+LNW5mrtOV8Rb4B0I
	 b9Tmf14yWWv3zj8tSBOPiT8Ie6qSGc4SxPZdP0P7XsenYPmMxZyL/gfBMHsGSwFD1Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dT5O1aTP7y+UEk5Txhdx2U0R/E/+SkNIQi3fwJ0KY4U=;
	b=M2/SU2cnvzvRDIeySh7Tu5k268FP19DHMjjSPyvIzW7c511Mz0cs2Vkom4oSRDNj4vFC
	 NyjwAmp+aV8fM58a3gdmsssXV6NxTP5jyKXnsg6uu79HrDT9Iw7hv6Adl5jgmSq3/TXzi
	 LEwg3SDVRt75nrTirbWCCXbsNliJmGAm9W6iKwPst4zMbHHP6FudZyb5V+B+5oYwrGE+y
	 Bg9LnjMwdaysuJWaGF8Z0UAiZyvPQs8ecPczKHdYr9HEiwjWEQBFPoFrFe1DlW784wLo/
	 9pDm4YLFAaEuicFft55qbg1c4UWNaZwa43At8yrYA738v7hBob+dqbutZxT8ScOqDuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FpSsnwcv;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11833606A33A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11833606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FpSsnwcv
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so667637f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399606; x=1797004406; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dT5O1aTP7y+UEk5Txhdx2U0R/E/+SkNIQi3fwJ0KY4U=;
        b=FpSsnwcvSVTTQS5VvT4fDxkzyuhAjfGvC3nR41cTv1Jm46QilWHrYogHLBX8n4f+Fl
         qq1dwy8SgThjgOWtGRsXOkEjZnEc6PDKwxFX6XSLfS8LRRKGwtR1NZ9hp8W3ROCFMqNL
         yJILAsVHYqLN5h2TzXS0OgIWRw1D0aB76J/3Vc7aWTs/PeeJO8eVQhX7w6gun9WL5z3G
         r3z0ITbTby8RdBZsU1uRBXhVAh2XtZsyF3enyuuKFJBfcwreET/YSYwwqCvE512eFkHd
         wsLQsBwkLU81ZrVn8YY2si71LD80/Mu3gUCLeAenNu+BveRsXCGl4zDcNNySqdl+22Ss
         Mpgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399606; x=1797004406;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dT5O1aTP7y+UEk5Txhdx2U0R/E/+SkNIQi3fwJ0KY4U=;
        b=pJ6x068ttNTcKHeD8gKPz2S2tt096ENAWEjnJzCivmsh1Wwia0mHhPg5RQWUKAEhwH
         62qbmJduVF7amRxM/mongUb26/HDEVWEApRVZcF+J6Ogg9I/MSKB2I3gsHyxTV+FZ4UR
         FBB+6G0SLVeBK5VX7GupYyn6EeiMql9eL5pjcolhzkravt/SKI8fVLMns9IlhdWbfj0U
         rDAj45Giw4YCaqQy1id9OoiQeJ3WnqYAFqZYS6usa697Jq9AKN7zB2j4Wd92itKkEVIu
         Z3TxyYyJb9zCzQ4xIWrxbtKbT+8G5yWvYc8J5bx5+9mGx9y44u/absK+4CFULI+2wGoi
         DpTw==
X-Forwarded-Encrypted: i=1; AL+hErFUn4+A1l/zd6POj30LeJix0fEDRZuS7OJYY2cTG4Lb3z5XvYdCBpYDwR9lQSUr5yfrOC1bGTd2AsQuBJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFU54IKxtAVaIjEzFnJfAKE1QyBrtwvjv+30BPPkjGV5zlFQI/d
	JARl+jsXIssRQAd/B5v1dQYUKoTw9CFXPA6ycQLqQhEklCH3nLke1LeKl9QPaAyLBwk=
X-Gm-Gg: AZFdTZej84fuosn0CUdRW89f+izjUC9CHF2gY2nxnT3r/qdkCoJ6nB5WBmD7qSDwspL
	WMhu8T/UVDUSQ5QiEwJ0s+NXacvokDo1l5UoL2ANjEIyHyHiWdJ4lgT0JVjwOx41Q56Qu2XHTP+
	4B1VDkDOMRi53qv1UGMmHqqVFWHW38yMYdUXSrh1DNzHPJwmJg8fxvCwJzYjmEb7+hiaCdKV0CY
	7V1vvUlO+riGxvJqCPUAuX09+txoTzZ41f0IHwEtXAsWZWtjIij4j8sWfJjYvufGp92g1FiIJ/2
	M/Oxam4PNHUIBAMq1eAvElwUzateMzUFPHNnEZbGOa5k83XoeOeNq+aU59gCC89RhdpwR0W7Q9R
	EOapwjaihc1XWDAlnkc25KPO/vulhn7B3QVqlvS509+hOhlkeaLqDdEksn77+makIbcSoyC4Qwc
	tqGVp75oFcUXMucZJdKyUQTxcU2+q3BvuR0X3QthHhuFRmqNNxJeFUPoez2x1y8fWAmqzrWzqsJ
	UTfFLiQ8svbAfnluXcETpVBFLIykus6YKUhGpYIlv17qWDSw+kHgs5pnLnUdrbcNk262P24htJM
	HFqxJqeHf+UkBD84SeSvTKE0hQuYicS1CCW4wlbigKLWvpmN8A==
X-Received: by 2002:a05:6000:490e:b0:4a7:a52f:a2be with SMTP id ffacd0b85a97d-4d1e7b82966mr5129538f8f.13.1796399605472;
        Fri, 04 Dec 2026 07:53:25 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:25 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:11 +0100
Subject: [PATCH v3 03/19] ASoC: dt-bindings: qcom,lpass: add Senary &
 Septenary MI2S ids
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
Message-Id: <20261204-topic-sm8650-el2-v3-3-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=835;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=S1jOKNPM6OuRwRE4KMhJTDw8tIGEj6mviJPAhQU3KOE=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHqobK2kmOTuVO7QNp3idWw0ciJvDVpiLoysQ05
 KavmxcaJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh6gAKCRB33NvayMhJ0VB1EA
 CuYOF05YKSzjfTGPkrwd1bYoroYA7HYihGxmRaybftlsHsM4irGkFkY97jklbB0e2Yl418VpMOB0Se
 DFiWzUFAPqwrz0PhnfkpRmMk4uQATYoRIpiDCx2mGaxhuGatg+lH8EUCrNGe+/4H1EO/jCChzT+FYU
 JUgXC6xaOnM0hJPCdRegx4xnbBUnuy5pOTZiBZgZY8Zk0hpU8u6/yl/pAb/Sdk6kk4SvXX1rnF3SuT
 rXXHa1uLKXIcISWe11JrWYRSXTy2KzAM/d3zubjszvIWfGwR1+Diy6eVqv1qtnwx6nUN+krsepL3cw
 SGOp6xKdLrjAFtEqoygLmlyDFZ58kzu4IBlt+TRYVy53OKubUG6XwH7kdfdbnnSFQTyLzDEjmNmQR/
 T+DPxj34N5r62IIeZzHtpHE45VEhCiCJ39FfbUr24dBealRA8I9uvIC8zHBWCq0vTZjhC707U+tOng
 EV8fSi+RFNDEaYL9+VPiYQIW0WryNI4wgN5GTirRks4uNETA2WmU8oGzrGKYdYBKKUp/+Tac2gFcHW
 /VsDvZm9EYWJE0vNIYv2WmVcfhR7RzFypJ8FDq/Xj9xEui1H29X3sffRAdd9ENimPx4zlRT+HaqPkR
 RXt8Dn0SOdv6zq3ZeH2scwyWndxkVmd1LQFDV0yAhMKgxNa1VjvjT//zL/Ig==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Some SoCs like SM8650 have Senary & Septenary MI2S interfaces, which can't
be referenced by the LPASS CPU DAI ids.

Add the MI2S_SENARY & MI2S_SEPTENARY DAI ids.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 include/dt-bindings/sound/qcom,lpass.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/dt-bindings/sound/qcom,lpass.h b/include/dt-bindings/sound/qcom,lpass.h
index a9404c3b8884..22f5e1fcc8a6 100644
--- a/include/dt-bindings/sound/qcom,lpass.h
+++ b/include/dt-bindings/sound/qcom,lpass.h
@@ -41,6 +41,9 @@
 #define LPASS_CDC_DMA_VA_TX7 32
 #define LPASS_CDC_DMA_VA_TX8 33
 
+#define MI2S_SENARY	34
+#define MI2S_SEPTENARY	35
+
 #define LPASS_MCLK0	0
 
 #endif /* __DT_QCOM_LPASS_H */

-- 
2.34.1

