Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912491;
	b=uRlD+36ptyLEMursosSYvuNLG50JtQBL3lS1HEOewIE0FfN0sR+6koWktd1vbn0ls/1u
	 jyuLQ4qqSs+E3O/6/wU7LvunlgM8NEdAPeZuKjylW4Hl1P0qbE1ewU3MIReH0EMIVysbb
	 HIZGIo7qcnfxmo9gdREx1UFtlZqSfRv1ty5B6EgXqb1Bl/9FUZt7HIMslTDwC1z/oson0
	 OfbFStZocCmkm98GHVfjwF0M8EIXAkRA2SytGpYiWf4VUEZfWQ1Y1TEuzjJ/k7z/45c5X
	 aN1EqG7mQns9wzpXljb1BJNZ4hkW8Sy1BEkIZkxuVMKkzEyQApV35ADlE0Hk8G4I7tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
	b=2qXko5lGuJtf4nOJytba+cq/fKSqCg3m2o0Vmk5g2GoeZBOERKNMOLcHYhvH200vGNpC
	 EUddrWiaqAR33FfVTCa9ZK3qwVCEoRGB24q/F5D3Pt3f9E28ay2kUL3cvWfAwyYcChL7w
	 3nA3sYlOT3GTfkRtf/NKPiXzAYjCrLGe6pH5dWoA2yMf/y0XTJKNQ8E1i4N47didbOYR+
	 VZWHfCeLeBxusdflJaTHda1cBq+XCzclnYPBfLBul5mpTTEwPPlHglcuVF4Ntg+7adj4z
	 5wV1XUwm36txzE4ad6OU4jVCesDN/FtUim0Y/HdMa7hqYw9LkiUL/eV/CFJbtSO3N9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujUDTfA6;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D3D606A6A0
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D3D606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujUDTfA6
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso17141905e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912490; x=1797517290; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
        b=ujUDTfA69pdC0wCqswyi4PrsZ3dXV6jb3r40eiyDbeYQcAiRyeYaj95Vt4fv9sBdb+
         mZ5OT/LL2ZWcQ+5r8oUzys3AJu4R0erKyjRbdk7BLh9xFn0qzI5AsOSdLLGLJ1i4FL0h
         aiCVFUJOb8oAkRPhIs0Zve+/NcwBRqZfdjHM0y2DpsRdcODzLdG+VyKndUFCfZwOCBms
         tNO8sNRV/C5sZAKV6Rsc5u3JMTVLvryMpjRty4jCSPiEQrmViqK0Os3JY/QUd440vgrE
         bfC0A8AnJvSrP6H5UKOYTcWS5uL9lW2yR6em42eBgEgqsO4jaw5nxx0VDqmz1MVzila5
         Df7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912490; x=1797517290;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
        b=Hx7KLQHBkDn0uKjza83RyzM5P8LsyzZua6FkydwLk6MMWzqkkN87NBVuszV3qwtvZZ
         IBtd6C3s+OJEEaRXYWWo2NmaH2P9HV1y6fOpusL6lUX9110Vt0P8ILCjmqHdDBg8wfU0
         8L4xGvTlhF7SONWcSMK/PFR4dmb6oDy8OPnvmtMdVXWbCcLmROD7OconVCmnwoOfwDDn
         RaljvJRWq6u1BTq6xeXrpySuHxbBWrDv7CdDlF93iyZKfs2cT4bRbpPe5Zsb0NSZ5fAT
         EgnpSKyhr3m4FZAoB1ZzIe65AsVkayWHjAVGIHIqzJvf+yEp5SH0eB0O8CSC7hp2ytn+
         WiGg==
X-Forwarded-Encrypted: i=1; AL+hErFinWBzmOVfUhuna65IqoHN7AEyXmRPvk0BRWfZqN7E+3AuHToQhCi+aFbN6mARUC0OtOv3ViNEDp4hO9w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vGL+9A/wcrdu2lCZBLz6hWsihn/+umx18Nv57XSFHHe2wB5Fe
	WeKzgrF1b/Iug+hsssxS4fzrnekX0Hgw3l2UcsKhQVySxKuir8BiD6h7
X-Gm-Gg: AZFdTZccHN1y1ScFqwhnEbm5N2c+83NzK7aJOpyLu4I2Xev3d0CKnr5VEvf54zqe31O
	HVZaEmZ0noFTeqxwlvoqJrMc5I1Fd9rBWdio3wgJWw6njO+unJWpycl195UXLV93MRRKmsh3Qql
	C9hgY8rN0D/3WO5Sx+VeqM6lHLMPeuMNUPDh9Sx+dHONfFBeMWt/camRjhnb1TEJeazH8dfkM+c
	fBTvfmk1kEcra8EW6lqzBjn+Rx+8RaDcEHt/BwWyqXSJx9Ef+bm7UHKQdflc6yrvGLKC61Sr40i
	4/y8fFNtBcTsMtx4KwWadTuxhU5khvN3WphZ5NuvvMwfdDqi5iB+owK9UFWveddGcEZzMNVDWWB
	PJnZDknfuhwHIA3BNC2dCaCRkpuAMolBotd+oWc3YOysHEJcwV3cPSFuKRgrliFz11vyBupzpwc
	aBHcd1tUpBry00XpzOa/hayHquF/7EyBtwYPxGlhcu3ZFvQsIJHSaU820UzSRWNIwtl0Loc7qDA
	XFYLG64/IK+qpZFp0/DzrEdKheyLQS86JYMFY/IRtFU1q5SBAQQ+0w+pdSqeyn9slk+ZGb3K0WF
	vp/CA+jhFBU9siBMXjMPrxZPz0iR4jeeIOrRlDTqNrMNRFzEyS1fdyPZlFYYUB1sZAwxHWV5T9V
	k
X-Received: by 2002:a05:600c:64c7:b0:4bc:2368:13b8 with SMTP id 5b1f17b1804b1-4bc236841c1mr18000115e9.29.1796912489804;
        Thu, 10 Dec 2026 06:21:29 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:29 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:44 +0000
Subject: [PATCH v5 04/10] dt-bindings: phy: qcom,usb-snps-femto-v2: Add
 Halliday HS PHY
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
Message-Id: <20261210-halliday-dts-v5-4-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=961;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=nq2I76WtSoyzNXWSnUp5g1XlpOyHpW4jDegy1F7Qxn8=;
 b=eHYWjTX+KUiaqBeoRH7P+Z+dHoc4SlCalMmJsRHT0wgN+4gLJkUgduvs3fAxRWQkDbPA5bk2T
 SJXMlmXhE/6DbBI1YAb/ZrlSenYwhugRyxPvtCclFlxdn1W8adADULo
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Synopsys femto USB high-speed PHY on the Qualcomm Halliday
SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
index db00f5a99d80..0832f7c6ccac 100644
--- a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
@@ -24,6 +24,7 @@ properties:
           - const: qcom,usb-snps-hs-5nm-phy
       - items:
           - enum:
+              - qcom,halliday-usb-hs-phy
               - qcom,qcs8300-usb-hs-phy
               - qcom,qdu1000-usb-hs-phy
               - qcom,sc7280-usb-hs-phy

-- 
2.56.1

