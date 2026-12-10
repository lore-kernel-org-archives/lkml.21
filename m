Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912498;
	b=G0B0DdwnVDnZRgYuAM7gmS6kG3E0QwWkWJ+J83VkdXIazMnSIliwMF0AoZQxDJJF0dp3
	 3LS1tokiRXCWdoHQzOn/07BJQGLLlHyhNxP9nNYum+kNZcTYA9J08x8mcu+Tw2rGzOFx7
	 wGuUeTsqtWVxA8dj3A1mfxaYog4arr739y1cQPKu+uhBRAQtYp0sVA1GcIwQyT1XGXL2H
	 1Qk1TZWbAZJjHx0uMyymeHBvB6d4OLT+mlM4o0dWnhf4GX+5cyjuHpVzl3biuTMbHVK4q
	 cZv0csTPXb6V3RaM8UVd7liDidrBaNRR1fpdbBAlQs3tiCOSs02YGvQC/5psT/Huwzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
	b=eR4wLyfWNzF5Ajs93KQKOxIkaLnxVFr2EGEoL1xcSKZ13LPkKku1PCMQTkibpQc9e7Ld
	 lCmFwhWjHBw26A81ORmT74DIqGI2/kUSYqd3I1myzyvOkhCEB2saZC5raUUBrxzxCJoBv
	 VVZ3Kt5AMLDReQM+VXafRJgBuCOBxZt00gfqbCp89RZ8Xmy3yF6MuYVP3aql7PvMzqXP8
	 EiIABjHpVv4SYrnMc1TLAAck9QC8OQpVC17iH+uVZKMr5U7Q5I23K7n9t84DPZg9NQU97
	 WR4h0RvL9XNvM4p8Txc77Xq7Dnh8BVNzId3AP0ur6qmICR7e9ojIT8YZsDtm4iraA+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+QjHNyo;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8DB606A338
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A8DB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+QjHNyo
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so6779255e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912497; x=1797517297; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
        b=C+QjHNyoXam4LYs0FO2Zz+LZircCytaTaE2eqRtWcWWDe6UGePyWLmrjiZIutbP4/Q
         95gaxWcDIAFJa+o62GGMlHPlhUYtKZfpvPUghUvBsR0RC81s2lP2M0DBIDdK6hzsYf94
         QEt9ffc5qhkV6A2rsuZO4mu8KXf3+lqMEhGHeaj0u1nnFzlNfLqJP2VrE0OZZ2L9Xs+z
         3hRDnEVgrazomrMzF9EN8SzrVtRxlZDWb7Y5oAJeaEOiUj3FOwJmF4z6S6kXxlGuys5R
         hj1z6afLZFJG7wulFd46CjhuCQEdxWcAN2TZ3TP4y6jf1SOsVC9Yf6fInokeSfQL3aa3
         zEHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912497; x=1797517297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
        b=BfzOokiKyZUGcqNcjBnqeLgWzonr9Z7PVB5Ap3O9wMAEyDEHg5JuE4LDICSp1lMxzr
         Ro2olqt+PbX264+rTXxdDUo1njzP6SVoXg4nCeN5n9nxrt0fHwrLS8OCXY0bzxDyiBJs
         ZGfGpfPdHa5mZFzxXWknw+xykQktb7sx1fDMmb1q1ctFq8aKmqSkBFi4g1BZWTn88TOC
         hWdDVXmC/A13qY5lUcwrP+VpH9yHeZYxXas8/EBZWJJ4/hrk+fc+1w1HyR1DPRGp+3x3
         UzOuK3CylOhdSKNckGi/qZVP2dOeX8fXlFXwUeEcnYpK13I+CunhfqGBucOyA5pv1Cfv
         VLdA==
X-Forwarded-Encrypted: i=1; AL+hErF+vycqDETycz+o7v6kn7O07xrz/S5XIg8/7X/a4iUPdsCPXPHVAwdSrqftMITdGIJsT4nNaZveX1G2+9g=@vger.kernel.org
X-Gm-Message-State: APuU4Z//SuL/jaSLs4a2JhNz4r4kuiuy2rK/CiEGjk/Sxpnxs8heb32y
	ngXnRUjuyCjsFrShmDtll5Ih0fFmoSk5qzt71YgDCvsHPH4fKcPXW7+o
X-Gm-Gg: AZFdTZcDUH/DSmy2scwXApHJfTsPsHdiR7ayavU03d9i0IJdYwFJrvHxWp0ecaMFQp4
	OY2IoWXp2Q0KS2BoAT3YJDtv0S8oGl+RsU+XEKDSTJInwMhkRTHO8T7lzFUupzlV3Q8NcMH6OEA
	0Lmz7EToUSqTm/MBpnlXIYSCVhgvDNUpQpuviX0sNOsioZWJuVgcbPi2TafvGVHgGiyXTK/3ROv
	bfIfnoBnd834awhz1ar2myHgGSEWCX67Ti/09pD6Sa35xdQAK9ky67fHwaV5ptByyfdvK5M+a4T
	ZKbCrOl03poM9NNLuEUgj9HRn5zO6KQRD/szU0eF271EhfGjZJ7WHPTqspxX97aC5yVstIrZFxP
	HKGTaCO6BBcYd+co5mauEvayigRDFh4R8tHJTrsw/Sf+AuDzYUbLfhf26yv+LDVDZPjrWo1ask0
	8N9wXZBPBeN7VZwFsjimd8ZjQXUeLLy7Nw0k3ZtR+4jz0Fs+L7l2qrsrtkO5Qz4eEYHcVTdf55y
	yWYRoRY0G4G4Tv3Y5W9yjw7+CAz3YgqCBT/Kumo+pvTUx4RYIfnQeIhCqIIUIehCaWDYK5coWhC
	v+d5vubPMksewWupxLuLxLxlDDwsiQtfVGT1cmRqbVcf2HAUd/hHGMGyWJYqRT9N3BO69xpDPTA
	tc+zUg8lDg3c3bKE+UGpxjA==
X-Received: by 2002:a05:600c:8107:b0:4bb:aa4f:c022 with SMTP id 5b1f17b1804b1-4bc0eccb770mr115312895e9.2.1796912496658;
        Thu, 10 Dec 2026 06:21:36 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:36 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:46 +0000
Subject: [PATCH v5 06/10] dt-bindings: crypto: qcom,inline-crypto-engine:
 Add Halliday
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
Message-Id: <20261210-halliday-dts-v5-6-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1025;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Gx6+oorRYQxdJ88+wpQwCGVo7rFRDE93IJC+jVTJI3c=;
 b=vHyrGsk8Xs5lXX4jMu9nh5UixIweBLHnMc7a5tiyvLVlsp/HQWXzPE+Xg5c0XnR2vmx9cttVU
 EQnauaOZ+8kB8pyGeG1XUdUJooBllDvU0xQYYE6QdPLUS2OdrrkToME
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Inline Crypto Engine on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 51068bfc7af6..233edc9afcd5 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -15,6 +15,7 @@ properties:
       - enum:
           - qcom,eliza-inline-crypto-engine
           - qcom,glymur-inline-crypto-engine
+          - qcom,halliday-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine
           - qcom,ipq5210-inline-crypto-engine
           - qcom,ipq5424-inline-crypto-engine

-- 
2.56.1

