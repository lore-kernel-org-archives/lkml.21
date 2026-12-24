Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133897;
	b=cqwq8DEcDAQURukm5XxEBmiJdETCKyGtflYgcYowPWoyE0Dk1H9JXzcQrf1V5WPtPdPX
	 iyFRU/aDhp9PgagYBsYHSRnK9MBbf5vF4tDtIMi3xYh0b/QfHVpwcOctfFQ4h503QEl83
	 Plkrs7M4gvKgIh/34ISVuYssFFMmUWwuRrei0UTmfLlELifbbbuzc//nndvyDWeX84cwb
	 P/KhFJkzzKMSWo/juDDUCkur2TIbUtTQ02xfGEPl1YbznJFzfYltL4Sp9ZVXPymCGhHgb
	 VJ/7zlptgGilxTtqV160ULUaPcsh6iupds+D4v0cV1s+yxTuJNKArD2bdisU/oq9Ymw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=s47TgodlgAoGhi27jgd2poUq5fKs9+yUV7yTbUVBZ9s=;
	b=TmdaRcmHWo2Le9GBMYzT28XEgBXAUhqTX9vKfWGBLub++Cc/T5ZT83Odvg14VDQ3A7HP
	 WgXnhat54fc66iVga8afvvTKMUVqHkvTZd447ikqCr9fTxox98E85nu0CPck+lgYYFIQO
	 xuPcl8fKosdyLKlML8Mfgb2NIXQVNOx/Z4FKFIr9bzu9rPF38hhFDzd5PMkZxsxnBxT9G
	 LTpwxh9l0qNa8AFYQxj6YxpSTDqBgHpikYJto8UNMhJeBVVhm724f0bk9toCaFadePk/P
	 zK+51b6x3+I/x5qv/IDV8RjWvKX6/6VBC7g6Ppf5nt3Ermzn1U2E5gEDxGDihYb+JMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGVa2tCG;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 151BD606A321
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 151BD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGVa2tCG
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2134566c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133896; x=1798738696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s47TgodlgAoGhi27jgd2poUq5fKs9+yUV7yTbUVBZ9s=;
        b=YGVa2tCG4Ni2lOwPI6rDXOUrvOdncAFAALAOtyNqixyHS+9yey2zKtF8QMbkpl8luU
         b3kpQ1Bl+Sijf+VckTz7a/MyxGNxUeOFo0iClrPll8kzVlto4gxeV8EG0u0BplhHKZIY
         op3DcKUBwyuAVkcEGdmjgGEYg5MGIU81/okDYR4L7YovdM84Xles5IeYyYe3Dj6dnOIi
         uHlX3brYwTEB/c1olk3QrPd+VP/96H4Ka2QXwr3I5xsXtI/glcnM4ats9udKJuZRK9+E
         zjul4Brhz84z7VhjXabPk+0g/VgWI+boWEGa5WLlJXo/LNOMV7+VBWpSmCmXqEh7sPTl
         IQfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133896; x=1798738696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s47TgodlgAoGhi27jgd2poUq5fKs9+yUV7yTbUVBZ9s=;
        b=GZtKkbuosqvMA/XYZZ+wVtWeoqc1sOEEZruXqAF/u0oge6Hdx6RPKyQn1MrM7bToD6
         PXaiM7uukJEQLB4VEsEhOzmSlFeuoIlWqBr1us5fWIdyDsXl0G1phwmnDdYbYfrymAE7
         G7xr2bEVQ3I61klFOQYSxQ8+wJ9VnN97pVB7GpAaDqVfL/GNPOuGYSM8SyDpxCZrc2i6
         qEE3kEzCBvjhnK44gOw/QeCuJAZ/rQsT3mA/7ayRWzcLRA2Af3cdQ5noHGwPsO1GEfAQ
         20REjRp63yzgagPefx6wFy4OhqvNsbGtDm8OeJ42fizt/PjjuPGM9wQ7/thE2s4VtKXR
         7S2w==
X-Forwarded-Encrypted: i=1; AL+hErG8ogthYxZ9cI+vtOrR/mgthUGFW5UBuQMyPPP0VzfutEiUWUTkAILlSvYM4BoXy7gqBsO2GnrHKW0icuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9W4v/bozc5GTXRCqTgRVD2Tv0bZoAkhnNrz+ygk/vl7aB7TCv
	+UPc9ELEZzooqK8kyGrUGX+FYb7dSZYaY0/srwxWI9F3WMc7j+mgfgUx
X-Gm-Gg: AZFdTZeJ62WiOrKuUvKadUEPGqjSdUPoE7R3K/H1xgiiQGu8bx2lKmgutOO+4qxV4kb
	GsYeQHoCGCg2FtVjnyhWtz6i54OhQM1FL1sn8ZFLFxiWc0+zrKKH2O39pz1jNvX8zDjxD49AT41
	G/5ZC6i+cuTLneZuewdSOOoUJirHo+SIcAOAA/y6YAyvXLkE2qx9mO/TnjLagbubltR11Z/MgqQ
	TNO2YRNpWcnCDsTadginuCHcD7rjbQcbvtmWtRiNlFKltq29cQht/mOUTFHI153S5TBCNYr9hu3
	t1c2ntk8qvsSJMFyd+kBeivfWTF9sIe67scCx4HMfrXr0R2kWJbN539dewoP/XJaR4ThrHgeshx
	w+wlD6cxgFQP18FN2t7RNOgyPGhiUmePEfVMOwDTcI0svuyXJwiDCOZIzZtx10BrSDAgjWqU04a
	10N7R3iJOjm/Ip0NO0/yEH+QQ91bAXDn88QSAuFzpBkot7xOc0PfhYDiCN5M/Ih1NPTa6seNKok
	OvatS1VI/OF1/ZamebsA741IgUczl8mJbgHtIdHQ6r4DU//vR4SVNlknbsGiZfmA57FN38clt+6
	lkIP4nKI1yq/iVBRdBdiOjNrEyflq2JlOMd8+WjwlyfwaBM0r7POSjlWmvep
X-Received: by 2002:a05:7023:e4f:10b0:1c7:1da0:9928 with SMTP id a92af1059eb24-1c9b89494f1mr8356129c88.21.1798133896143;
        Thu, 24 Dec 2026 09:38:16 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:15 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:56 -0300
Subject: [PATCH 1/4] dt-bindings: iommu: arm,smmu: Allow interconnects on
 non-Adreno SDM630 SMMUs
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
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-1-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=1544;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=udpQj7HdhFOCCvNitOvoqoCcuUX2LmaFbvHTU6RoHfs=;
 b=iUtqWxLHc7zfU+O6/AkTkKdXHGx+UoIqqv9y4zTihqWl8aveeqd1SIE2Xm8U7G5V+KrdavO+/
 SQuiSd8MolgD3ctyIkqfLRWJen8Vz8JubIX5YnLZfneYqdhpHnyeFLG
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The MMSS SMMU of SDM630 and SDM660 sits behind the multimedia NoC and
needs that NoC's bus clock. The CPU reaches the SMMU's registers through
the same NoC.

Allow the interconnects property on SDM630's SMMUs, except on the Adreno
one, to describe that path.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 .../devicetree/bindings/iommu/arm,smmu.yaml          | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index e486d369c760..b964fe92af95 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -670,15 +670,21 @@ allOf:
         clocks: false
 
   - if:
-      allOf:
+      anyOf:
+        - allOf:
+            - properties:
+                compatible:
+                  contains:
+                    const: qcom,smmu-500
+            - properties:
+                compatible:
+                  contains:
+                    const: qcom,adreno-smmu
         - properties:
             compatible:
-              contains:
-                const: qcom,smmu-500
-        - properties:
-            compatible:
-              contains:
-                const: qcom,adreno-smmu
+              items:
+                - const: qcom,sdm630-smmu-v2
+                - const: qcom,smmu-v2
     then:
       properties:
         interconnects:

-- 
2.56.1

