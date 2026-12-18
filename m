Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601216;
	b=SgTRCd7/zy0uIWSLj7o+EmqYvBcIB5ekoq4NrJ9+xk1Ee5pen8+EIr4kfroNNm2ynEpW
	 e66X1d0OcAkwuhRcWWFnafAm12jPLFqaD5T50qbgCZu1aFXYrUiZQ8od3cVBUniWtOZAJ
	 v0A0M3YDVVzL9lal6Qb7ZabmPLfI5iHEjMB3QdsAhW80wgukoZtpaa1qDDNWlLuq5zpyS
	 ALOKKC1WLBLiQaMIkVsLayWMSorb4hFHgzHj4G6hLO5KRDOrs65WE+qdwL6/oLssd0LeH
	 B4mjXPzQsUnJQR7Sb+9O22qfH4R/RJQ5srQgtKJEvEKiB0ZF02YElhj32da9a00+QSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Vr/Uyi0bRW7/WCbnhFREU82y4aVJ9tZP10TI52ZEImg=;
	b=lkspC7efDfJovnOQ9MnbSwi7yAlifBnv0sboEBbT5/JJtLjqiI2T9a1/IffOLnFsts3h
	 +ZjjwnekKI0CC/KoEboiNOwQBiMMnc3PxQHzqJL4W1r44aCBUwvFycT7xtQMUDvc6zRcg
	 /NU0g0/3yJeyPhk5U6/GLkfPhFiqzYXjdrOfBLsj9I6f/caovNsbVS3JEitGkbnhCjuSi
	 S1LYo8+/qoRyJKQiCCLVwc0+B17J6g35ds3ALFMAw2pKRh8WLaYbrkqZWHzDq2Skz2z5I
	 iBNBGe9wB9diEeFhJTqcEqzXnm9ojbHK+z9tEp6hT48vuQuD/k88M41FSi64UHmq63Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdXycqPp;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58266606A695
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58266606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdXycqPp
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c530a7692bcso284177466b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601215; x=1798206015; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vr/Uyi0bRW7/WCbnhFREU82y4aVJ9tZP10TI52ZEImg=;
        b=IdXycqPpKuYKEK2l0Jiqgqc56mkc5O/H14mnqY0Ayf6S2h4nBAA+pe+9MZhiBzl/8G
         639lSKeGiJ6miENBi6grKwgnvprjFsntVXaz/iVJSJAnRM4RbMaa38bRLSqQ3t7mkCIV
         1Dyq6OM50vUvjZ++WBq485EGZ/zmUTVK+5V/RYajalqlemEvveRyscomT00UL//VwK9k
         YUBf3Xbta1HQ2gIMa1/JQcueFMFP9zLaIPELaYWqisin9W9bbHyZT6c0yc5FHTtNod6A
         ImhL5ReD0LdV28wTl5WyduyGgO7q7vM0VjSsut8rz+/Ou4kdmUjNeObcHiBJb60UOH/M
         mWyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601215; x=1798206015;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vr/Uyi0bRW7/WCbnhFREU82y4aVJ9tZP10TI52ZEImg=;
        b=d+HVzjW2OiKojYj6V6BhQf825v2Mkr5SMMiNGCVNMu5tSfa/ABoM0yXr15TSTwvoW5
         ffOiWMk1JkwhOcWUED2PVZzzPIbp6X0df8FOQR/5z5Nbw38/z4Gt9LmiL7zpnzyvaAlu
         QiqnJYf4+XCI2nGdJmEsBxQLDN567RqWgaaYgpQWwXtLzKT98kjj3zxiX5j+N62ljlvA
         ZuDjPEV4PK4SjDpElyYRG09QBECqQSgLmv4B/iMtY98Bct2DITWjBVmr1s7/iGHQIWCM
         YnTsXH5Nu+ZYvNr11BbOZ7l8xXVo+2VZbn++oeEvFWIcUAnO4LYnsyDBub5QfU+iJ8Wx
         GV/A==
X-Forwarded-Encrypted: i=1; AL+hErFjZwKwzBBVJ/E9EzjFuAmF4lEh+Ea2ms7bHJq4eEOS8sMUns2GB7Aq6I1n4HnlkwYW6T0dblqSHy+aX4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3KNX/K9jCma60szhi5suOar5+BGjZf8fA3Mh5HfTsKPnEQMet
	Xtw6CTcwR0GLwZ93KYx/hXi1Avxe/1T/9cPhSeYvC6Io/Ow9peNIE4fa
X-Gm-Gg: AZFdTZflYDyXo8D1gFFkqbZc38ivQ9ONdbKUiqDbRhh22u91yWAogHmgXEH8sp8qKEo
	x1+QDpdrSEgch0EwBlLnGbp7QzAIpdGlYFUfiqeNcGwlREcCbSUsjrygK7c5m6/951crKgm1d9H
	4j0va4HjDvKb/91ETcYqx4ihzaZCaTAO6tXH+Y07CQfZ6yhPIxYh/4AePTMW9E4J8D+z1MdItLw
	gv6wrko+61s4Wlhd1Z6uSelqkuAo1GeFiAQlqMyzNDazVOJX+GXMVeoDxAiCfxDvH/mvd1CX+qZ
	Ep6dCBqi9qRL03yE1HB1I1DR+uRfJXswlvwHJOzayCOiQcdsnv4WrMkRPCkn/tEI30jDuXurVYG
	qUI+hjuH/YC+nE/KqNrYC73DLFAs1oTtKL2T2VKKHuwBrAaiKCRbIxoXxnnxdcHKcifWFGzZfFl
	pbZTVO6DznOuKfE3J+NU6XhuQKIL/qnFBMqkpZ2oODOFmju4cp/t6vymuNkLApvT/5bZtuayZnE
	IcRy7TgUffXfIxZTg2W4z8R9UwEPBqDvBXLFf865ISQqqkzFm80EKu+MrZZHTbjOOmCskOT4ylx
	pQOfuE5BnI4jYP1rEvtiLP+/YHZbvvSSdggWoajM4Jcg/MTbtnmjRPvGXXKZFxAp
X-Received: by 2002:a17:907:968d:b0:c59:8ea9:91ec with SMTP id a640c23a62f3a-c598ea9926amr30766166b.29.1797601214631;
        Fri, 18 Dec 2026 05:40:14 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm262451866b.57.2026.12.18.05.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:40:14 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 18 Dec 2026 15:40:06 +0200
Subject: [PATCH v2 1/2] dt-bindings: dma: qcom-gpi: add SC7180 GPI DMA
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
Message-Id: <20261218-sc7180-gpi-dma-v2-1-60700ae295c5@gmail.com>
References: <20261218-sc7180-gpi-dma-v2-0-60700ae295c5@gmail.com>
In-Reply-To: <20261218-sc7180-gpi-dma-v2-0-60700ae295c5@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erikas Bitovtas <xerikasxx@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2

From: Erikas Bitovtas <xerikasxx@gmail.com>

Document the device tree compatible for the SC7180 GPI DMA controller.

Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/dma/qcom,gpi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
index dc7bdf7c4201..01766475d1b5 100644
--- a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
+++ b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
@@ -36,6 +36,7 @@ properties:
               - qcom,qdu1000-gpi-dma
               - qcom,sa8775p-gpi-dma
               - qcom,sar2130p-gpi-dma
+              - qcom,sc7180-gpi-dma
               - qcom,sc7280-gpi-dma
               - qcom,sc8280xp-gpi-dma
               - qcom,sdx75-gpi-dma

-- 
2.56.1

