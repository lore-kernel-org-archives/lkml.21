Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798587489;
	b=cL+uG+xhiaKSWvV3g8TPb1dAGJbgVUt6RtLTxr0R9sOnbOEL5sNItA69BqEt/OJfuf+q
	 ELWouWp2vStwQ2UppA2mNyvHi8MMfYz444wDg/fFevKjYTeMN4ie0n1kvyNo9ATQSIvLy
	 ifY1VRP2wO2GQIV5eyIcpUbE9qSglO5AVeHO/SftjpNmLGPW8D3UKnB2HLhTDfWEFeyGU
	 PYiyYvIy+IkcVWVoB/qXIJEijA7TqvKWN+6ZFZVlrxbI9jv67sMVUw4RHbv17/ks/wjfd
	 wEvVAuoeFu8ibKOHfCB4YN4q7WyUUjIGOwThzN+YGvwqSMDjzlX3wnZkdDXUCmVBVeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
	b=x1UOMwV//g0jCnIoJ+NkZzbojroLOJoqLJqmwEnuO7sJNvLoASLb4vFSu3q6C5M3AaxL
	 gFY20PLzLn7ADRvkXTqslKBLToGvd3D0aX2bX7pOmqdMv5AmPwx4vHKj9MifnJxCI7xi4
	 WDz+t6AqnYdVAbOhGNjPD+NHGHYzJW/raOCBmqnkaltXP284x3xvPvgSFzC+8GeZuQtji
	 /NtafLkR+sMAKN+owahOCp8NT7JqHEyoYy0lFz95duhYf4QlonIxGm/9CRqN4oBvZAnrS
	 KkTRlAEp4kFt7MN6oQrJufug9y/3jGOrlJdCHdFASUwRWCY3xcX6Y/pfX8fmhWbNDMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryvxUbkQ;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF24606A689
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DF24606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryvxUbkQ
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3c9b204179cso21112941fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798587486; x=1799192286; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
        b=ryvxUbkQQ9epIGXI8NEgGt2Qnr8pemkNRSxEQ43255JQwtGnABseNOIdvJkCtn17Jh
         EtWoAWM960m56WUHn+qP3YoS2U3mNX826ghCPTBWW9mUcHb3HV46pT3FrokdaUaOlFUi
         puiKPDYOTs3jbIw/XG88u6uIstHNdSrlyX9SMhDI5ctGWysOiqkEtfj7rtLZecPeThkM
         Vw10D1/SdZFSejyzY0n9nlpjZ8typcqCxrhrjmCUCVyUHX3UVUP8f1w69BmlfIg9idDL
         Ly7m5qpdA0p5P9Yk6yjO1Zm8QvlmIeUGnxPo1bNld6APHQY7XiJrr+oQ8Ydaw+NU0v5d
         ia7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798587486; x=1799192286;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
        b=F9BMu7f+uraqO4flUpVDSQkL5XDHdCv5muPEjsVUGRoVMft6toBjRMEwf+We4IIZMZ
         GO7mxkeuBLbmCN4rlttBraWIVnaLJ+8NEljKcoHrC862cAZXhCc4Y22xR08+Bok1q+1r
         1CmxchS8N2Pq5eI9CRVmrzuMT1kTku/mU9YxI7G1LYiZdiNRoKkbSR4AjNbGaHsv3ohO
         NevfDCxXk14bMjO9avVSHkGFwwKxHdCcU7lKJXMUDFZau3bjSCq5dR+TrG9iYvoId6iF
         caQGI9La25XGM05jLF25nofZXI3EiytSAwQ+rGSHT1nbPtObLQkL76oaDU8J+28atRZ9
         F5dg==
X-Forwarded-Encrypted: i=1; AL+hErFTAZjKI0oIRYvTzeAwGzKizoPK08/ECWuR3h4IaZ2ztbHMiXJe4U6ktkddHvtCojc5h3WuUWYEjf75LCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4zwFno5JCutVaLcIsg04EcGWseMJkI3iSQCmwdnmhBYs4FwnB
	xhH5N5cnkzn+QE3UDHRP8twaWrxvDlb+U5SNVxqC08ShkLU2hJqV9qM=
X-Gm-Gg: AZFdTZcaElM5G2VvrJcLbnmhg+lMZrG6qcj3OUn5qhapUs/9Yzhpy1tmNPCPNW21IgQ
	/dYDlZpCsAFSg4rusfyPHru+x3IAIdElxnH5os6h1RMlZEsI6WGF9EIlTxZEOR8o/baELKpoXiL
	Cfp8uaO1NmhRWW6Yo7UYzRMnjJRJCgG6JLVG5KLxQ9sJJXnlRHZvS6+MCuE8g9hNd2iZzg1WiuS
	vlsKuMYX1StyIPweX/JUmq2QDjcJa24z951y1+cD8qVkutZ/+/oUHWdrPcho1mFTd6r6UJ4zf5P
	frAyT7Jumo34GZGb5EWrOuGg20sPEU4U/2HSD747ldXaR4UDhNwJPTeeTb5oO0Xmfgk2Yfpfn6e
	+2D7nQ98vUyfLTpT9qrwN1DwUjCHRLWsyszg54+PoFRvp196oDBX0gsKUfmEUCkZInbr7vFThOc
	ftwsauMtsSy3v/Z3GUrvVP1fNfUm6UO/LgF5dqqyrHsCv03oSpC4Zz9mo6EDwb0SwMY/imqhX3Q
	ypYmJSIHPBCNtwV54NhN8DMYRJatsBqDKCRaTv7KY/qFW/pPvyS9vOQnO7/yAAf9OM164Zim+Mc
	MpVsYUNdUodtDFBgD0xU01k1nVtdmKI0rLyfkFlbp2Ngr90V3gRQgA==
X-Received: by 2002:a2e:9a09:0:b0:3ab:40b1:c4a4 with SMTP id 38308e7fff4ca-3c1eff08f1bmr47833191fa.14.1798587486147;
        Tue, 29 Dec 2026 15:38:06 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c1e531bf5dsm54758591fa.4.2026.12.29.15.38.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:38:04 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Wed, 30 Dec 2026 01:37:00 +0200
Subject: [PATCH v4 1/2] dt-bindings: arm: qcom: Add Samsung Galaxy M52 5G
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
Message-Id: <20261230-m52xq-dts-v4-1-2ed9f7066ec3@gmail.com>
References: <20261230-m52xq-dts-v4-0-2ed9f7066ec3@gmail.com>
In-Reply-To: <20261230-m52xq-dts-v4-0-2ed9f7066ec3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: Asdlerto Korry <korryasdlerto@gmail.com>, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0

Document the Samsung Galaxy M52 5G (samsung,m52xq) smartphone, which is
based on the Qualcomm SM7325 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000..dc2852bde 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1167,6 +1167,7 @@ properties:
           - enum:
               - motorola,dubai
               - nothing,spacewar
+              - samsung,m52xq
               - xiaomi,lisa
               - xiaomi,taoyao
           - const: qcom,sm7325

-- 
2.53.0

