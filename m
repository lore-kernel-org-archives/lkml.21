Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128737;
	b=JiWU0fhDy3WKlAyJd9+uzFGXOm4vdHdM6kpozK5V0OJq/jyt0FhMFGw+QQHcXj9GtOjF
	 SZ6zc3L0zaCjQhmxPSGwFjbQsP8rwn+XRBH4r6XMc/JNneK7gbWFeUTInjyfGufWMJylm
	 TiesIxxTlIop+o9C6sUWLkmJwk5WEoaRYCCsn6sdhaMihho72UvzuMtrGTODzv4xRfK4u
	 3Maa3cdI/v+O/8HYAEF0Mf/hI3SJkHq6IXEnD/VrsWLLOR+4O24XKqcv8zGiYVqoc53JO
	 Lq1QlJebh4Stc84fNZPbZep4b71NFLwG71CIhcAqpeNuHzXYdnUX89+F3YlhPtBpsuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
	b=nQePdcookLBEtDwwHEkoVzdLNKctXEGBtFOuu5w5aghn/RwIY+BB0+aS0LYsewsE/rN1
	 uztkhQ/QOQoaP6D467aGWxi/HvwHgjDgkl4SeJIQG37Cr56mt/6uBWsQyXwdqmYnkfQM/
	 o0qcKTSWxHPyp03umtYll7sMAZwxCdUf+eAP9SlEH/pbWfuavHt1IExlqBfIVpbQja+4l
	 iA++AVzVDFHLFu6uVFgWAKc0hUXlKjdEZUE40l2AWGPdUSlqpwws80wRWnWH9HPWJ1KJa
	 u4GOCjzwuguQYNTFPYZy2B8dITREKQmY5w5plQfua5R/o4Qk7uUAYnr9BZLQ6P5jucQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H35hgXox;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5D7606A684
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A5D7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H35hgXox
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c336eab8so9087915eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128736; x=1796733536; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=H35hgXoxoqCyT9zyIXZ2U3ghxSKyWDNFxR48TAbNY3gtu+JxJS4Ow41yjhPvM4PE8V
         Ia81MGGW5tJ7MWueU5mGgHsmkFJqMZZ9l7SlbMrllzCc7Q90TxScjZnmohliMPRtTlVT
         vxLbVJu+crGQQFQl/FM1nvXABGiwt8ENZ3Qnbm3ajIuGGJ1j/JHGK+h/gAvxjpFfWcTM
         ceaH14zuLX+aW2PWqg7ZlSQ3AOnzfoUqmMxKmm0zsW5M9rlGlQA6sI1DL3mVFp59Onia
         JK7Ooe+HLMpE8kUu3yFesKTjaUKyPm2smJpSjepIJMK6wVK+2sz7V3vgxwLnM/r0t4uy
         2nTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128736; x=1796733536;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=xfCRrIOz33OAxgbmXTmM5v5WjEPmTbus/heO+ZAwKt6q7b5SpGna4tdI78eBEQWTpB
         EVyBXVIzbXkn8BrlBdZP4wU+fBx56kxpV/FfFVAr6v99LA04ww8fGQL6gD/IrPzu9wb/
         YYThnzzmNbRcMNkRtYw1LUwCW1ga44rGfi82mTTtBvZZPQPhtgK8ZVw5P9Lc3E9/jKAI
         3raQqXG27F9Rj5z3M/jsEvAO5JzY8pw5uYxYVnoFTo/LfCeSGwaUepULeh3pvNcdb0gq
         I9nYdYc7ixuEVWEoez0LgjyzDPWcXf1HgGV6ipYpxISEdmdUgv7LLFjrBdCMdofKmz3e
         jEOw==
X-Forwarded-Encrypted: i=1; AL+hErE5aF4ZcQIcdUy7P4hB+5VKap2jJEfvKRW2nVLnj9vJAwcKlRnog4vIDsXXXDJlIfnxgm1Cex9UgOqLsMc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZJdhFCuzvDzds11pYj1sFA3EwU55QF8k0UrpYZBLwU14/CWzl
	btzSOIGDXmn9lTDjaj6yoZxWxuM6//CCYOwOk4CJ1SLmedYcBfuAjg4B
X-Gm-Gg: AZFdTZetG7Zn2p5nBjhoYkZPjUGm5e0NOv893g16U4qyogc6ooe+2sE1hd0yf0RqZtM
	iotr1+PVLOyiV55Ucqai4HyrQtY0oUAa9dydiYOZuzVJoHyXmsFi+m6se4b+rhaixqThLx++oTG
	4zrizHPUwMVyvs6ygdXtNo0Q4oBBU0TBpBBLcNrV/Bcq28c3VUgigkM/bxPgUBv5ZuDQsf8135h
	uLudEOqWNLgnAWxmLLBhcq0s2P2F2ktVh70oNG8A1+prQSIqtTo/rLKEXIt7VExEs0Sm+oaDN1u
	pwIJ6uDbimtsbPqVPrH2EbJGSEbNBYqE46J25zsK41EmkX0VUh1ccSUanlEXQPynC891BjTirgc
	q3kaHTNpuX1wwBRdlhwklvOX4+KP8SBbTocGNWvyftNJMQmYfrVYxRyKdUpdA7l+8ZyfazsN/m2
	oE57HHgMtsAu65fo3EOnr1sDUerQsmP5/0St6MAQ+9yHaMtC3pyhpYiz0sqtmSkg9IRV4fN0yNn
	VwUhHw/DLx4FjsD6uipPs7muvcuZIkw3Rl6ckQ+yW+e+z9Njfc9zfMB1yZevnygho0iwTLox9JU
	Ee6uCs5fRNEEKYJxCHh10bJTJW113hLBOw8MY3cAlSd/3AqX5k6Hur8PUQFmZYSSa4OfaPIy5Ig
	9p67d8PU=
X-Received: by 2002:a05:7300:d589:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-3869ff18213mr33476035eec.4.1796128736444;
        Tue, 01 Dec 2026 04:38:56 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.38.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:38:56 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:56 +0000
Subject: [PATCH v16 4/8] dt-bindings: thermal: lmh: Document SM7250 LMh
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
Message-Id: <20261201-sm7250-v16-4-ff2a373e16d3@gmail.com>
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
In-Reply-To: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=791;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=VBYR2sSJ7gPSfZ1zDIlxykyMXb9GohC2X09rRKZ3wIw=;
 b=iTaxikAA4zrZVKlrv0ckxnUhERlvh8AtEaz767wp+qg1UYRmfqZrK8yaWqgtlzn3S0V6cU0W1
 7O5Zj/b0FkxDba2jNEhL5dlH5B3EVoIMX3JoqoVeGMRenm70JeEyobb
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the LMh compatible for Qualcomm SM7250 SoC.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-lmh.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
index ce72347e2..e1d5cb871 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
@@ -21,6 +21,7 @@ properties:
       - enum:
           - qcom,sc8180x-lmh
           - qcom,sdm845-lmh
+          - qcom,sm7250-lmh
           - qcom,sm8150-lmh
       - items:
           - const: qcom,sdm670-lmh

-- 
2.43.0

