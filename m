Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912484;
	b=sZsEnnDfEhR3PMzpmq0AEVJ622wl9Fdi+zP+5LetcbZsuK7TVY6+2TEgxbonPDDdubbH
	 3bEWTxxGsJaS02Gd/5GvGysIA2Jd+K2veky7cJHft5CH8FP692ApP7CeYMVOhbsLDCNKv
	 n5bMPgpo8RASLzerhw3svX1pkc0kXxsXju1s5Me+oBCYnSKlS5I2z5u/nde+RLK4zGh0K
	 X7bFsFCr+cZ9ux3m5rSFcDGwpfnrODsiZ0Va4o/DT7RIfRx6e49Owpivk8w6Om93W/QbF
	 EdSL9faOpg6yWQ76R3Rohe0I81fiWUe3ptEBuoo90qIJNOBd+TBWqJffiCl7k8ZGaVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=;
	b=vrA7/Ze4IWiWuBeMTbH+VSIbi/luHuDhGfEm3zeFzSFF0fYO3TINpAORIcQliig6PA5W
	 a5sn2dsA4Fz//vBzRZOxD5hbdTvhAmb8PjvFy58EXdWqcaMqNc+rZ25TAy8RZTszHHj00
	 trBDVLZNBA2IxeQ1L6AdvecHO28QL6oaXT6H3PAeRDwIibBFSX+36Y38Dygrsqu/v6v29
	 ErahPUn7zeiERT5Roya6YcXhqmxRatMcKxsr4WyJkSgXyU6sSsongrxsSwcKjwCIlYJ7e
	 x8w7pePQQYIqcqM9HMIDFm1y740fvsKpSu6YenBy7/OgGfVkhJTMU4IsfVjWSSd9MsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMLLpjdN;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BA0606A338
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17BA0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMLLpjdN
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so3975805e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912482; x=1797517282; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=;
        b=VMLLpjdN1gjeMG+jOr/obupijte/Et88SZ9RJA39iKWCJKzCRHf+ya79ih0v7+C+ze
         crjYlTc2QXE+Uf/CiQtQr6vXqRiFLEphfgrIpiuUmVoGiPsI8cie80MAYBQE67OZ50Vr
         UnYC/4lBVf9u65axr+wnGHwUy5sT1LndeYbQOWJPnKWA8PThF+IW2SoSxzjbX+6g0MjE
         vTVcRo9LXJTI0M0mGBgXiXeFcew31oB1aY/rAEBGh9FUqfYAtg2/EKAUjDlOo1IlkP2U
         xmQv8zdUxXMoGHl4ZwugkUk5ltk/vOwx741GZppf1JuzRd4quaDtqzHg+pnFkn7mKz6c
         No/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912482; x=1797517282;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=;
        b=1sEZbbFosjuqJE2WlwIepSYi8VP9IdKYAq9tCqKwBu/d1NLolMRH6h/XvzPgbM9ltP
         +/HRvcatLENjxxh5rg14GXnzoVzdKVcDIRjNXnue6XsuWDV2jOETol7ZeoyqmWC/NVXD
         I9NuCQ8vStigT/BQq2PdH8Ah7s5vdCT1AruR+zUWkI3XXBjh9u69mINXPPVcT2bQVTmr
         WtggKVs8hGVcbd1zcAEEyWAuMSm5GQ4SKJju6clY5um1pvY9uPKbGhGyL8E+dEW/HJPc
         JcaJcZJE62DUB1Agr0CjUXiF86UJcHlf3EbnDbifHzme5T25v8OTZS6kRNopHndA9E+/
         mrZA==
X-Forwarded-Encrypted: i=1; AL+hErFb9PAd43Jg7rNV/ZzlgkgMoN69iyLsajcS2IdTNIAL9dyuD0VY6PaLPyf7HpViLrkzd2HVqpBe+x+Ys18=@vger.kernel.org
X-Gm-Message-State: APuU4Z/x07DWl7EG+7mQ/8BnB6GBf539qHDGHiMkkiqo+5zxIM5cOvGy
	ul813mB2HLpuvlMO9Ie6klM8AuCu8gS/yxhRINwNzaoxozM3AX9zh3oN
X-Gm-Gg: AZFdTZcvwF7BAFLv43Hhr/Y17kVLZIxQBGeeenRJHlo1NTUu2bfYoGXhzVG+fn3yjZL
	5yXPX+aWylugC7CuVi+YBB/RZQp1FR+ZzCxLN2N0vDxhtkp8BEl2uBKZBFCuvb+fIEG6m/t1ZPP
	GBK2Qg1PvDgUUZ5QwBMf2sNv4EFU+wDEh+ToaLkjpLytD6m/T63cCbXpfsw8FICt8T7/qymbOM7
	8vO+j1iApwzOsjwtb6J0yWw9SxBBYgXgowmVRh4PoIJG8scHvwFd6bNIp5O+ZPk950PqNsJbbsr
	TDw8qbGQfwpEGcOkqznhficEimImvZ8i8fkxxTMymAPOz/oKjdynHhDYKDv8/lh0lcummNPaYEO
	WLefDZmssns6rBglIiOw0ER5uv3Y6iyFGwoYjc1fzUN07phhHv0HftTRB5WM7Sbswk6fJ9oidcv
	oabJ/D/JDrRlEzyVnFGWgvjLm4u+TNGuLmcm02swas4MFppTy3GgWCwXrnNkNwyzqQgOsLbwgQx
	uQ9HiCZDZRVOv5vE5jmpL3i+XL94b9VadAhLqi9SPWFvrHa22NE47xfAvVvbnIjCUvB3rU8EFvl
	5HUnQ65payfJ7lr1UzZaA5/bMR1NwQszKJ0YVQN9Zj0SOULxXwjZ7eq49PgQK3E5W8cYgwv+hfU
	P
X-Received: by 2002:a05:600c:19c8:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bc0ed2802emr120093225e9.9.1796912482434;
        Thu, 10 Dec 2026 06:21:22 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:21 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:42 +0000
Subject: [PATCH v5 02/10] dt-bindings: arm-smmu: Add Halliday SMMU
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
Message-Id: <20261210-halliday-dts-v5-2-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1185;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=qI1ANHLFSThX6wk6K4wL5yRvpsI7T5zO0ukUGRlM6/8=;
 b=XD+2EFeW2/yrHC52MI9/zGDhIyPvQ48/Ucj+bpbvy2Yh6nulGkGxN8FTSfgk+0MLUBF5GITIv
 spUZUHs5iGgBlVhLcjh40xoU5qf8iRGDMBYgTMnoGoGt23Nn8ONkzL0
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the SMMU-500 on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..925afa8cca8d 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -37,6 +37,7 @@ properties:
           - enum:
               - qcom,eliza-smmu-500
               - qcom,glymur-smmu-500
+              - qcom,halliday-smmu-500
               - qcom,hawi-smmu-500
               - qcom,ipq9650-smmu-500
               - qcom,kaanapali-smmu-500
@@ -629,6 +630,7 @@ allOf:
             - enum:
                 - qcom,eliza-smmu-500
                 - qcom,glymur-smmu-500
+                - qcom,halliday-smmu-500
                 - qcom,hawi-smmu-500
                 - qcom,ipq9650-smmu-500
                 - qcom,kaanapali-smmu-500

-- 
2.56.1

