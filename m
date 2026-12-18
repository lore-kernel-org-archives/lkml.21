Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611161;
	b=qfF1DlugTJ0DJ+2v8o0YmSlhsXtZK7DLpUzDtFjryiu65ik9wSIb72v2tgf1GTIIF2f4
	 4iEwyKxp7c9lH/0R/ysL1A4Unm1809g3WbHyf2NDvg8aCiLAHXRoiedHqIA62tcPyvrCU
	 xT1fyvJXua7HFVKqAj+ytXKGRr5YA3NYUM2f6T829iqgby6r9g3c8LVInnixZ2UyYFz+f
	 yLjN0phVKjOAmm9W+IQmy1JgE7vvUAQoy2R0UUzSEJCJ1J+2HQvEUpZpP7HfmENkXEG7D
	 /A+gqGFtlyY0B/DJ+yuseG6XjnHAPJ3HrNWSDXMi4Bq17X7PG6+1/j2WkHnAiXl/Bkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=swFoEBmo21Dnw5wdrAOvD8ETJhZ0unpH27fSxQ3BOPE=;
	b=xV3NCCnSQ5HU65i76KG1BuFGE3x9LZokSkC03QfiyyoSiHlzzicieMGHtjugXyUWEwfz
	 GCAHaS8mlQ4CO6eaw9+bwDKPVXnxZ80IaJZnQfulxCJ6CbDH6FtD7/9xpeECHdhN/L4ai
	 14Q7Jg496Vni0nrzLfviP9KO7f8FI6S3BcIecDrGyA9COiFA5gh2CaAKPD3dedY2r79RX
	 ZNFnFcsHqP1hmN1h+vPfkoeLQzdQ27ltKT1JB+otUf/NeXV8lhgvggWO11bVk5lecDWgL
	 kFwH1XFv47Vjf7XDW2YTiFczEzvDh8k1ow4fNPPUfKxWF2EfZo/NQN58eTl9bDeF4Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u2xp52p8;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C5D606A698
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10C5D606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u2xp52p8
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b02426c82cso19967191fa.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611156; x=1798215956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swFoEBmo21Dnw5wdrAOvD8ETJhZ0unpH27fSxQ3BOPE=;
        b=u2xp52p8eaoInUt6JkchxU8B6QbUiu+T6eHX3cXYSu7U9depPxE2uF6mJ718gIwF+z
         PnawB4XBxf/9sToFgZGTnFEWf2Ymkw365VaO4AAVN2ek8FdwznXm2UBnEUhn7W4cF5oU
         +P8ENw/RGDMr2EnFvZyoLG4URt5xWZin4tP/FbhBXDZMo0w8ziMvKZWpkiMdi25EB+8L
         MChMym/PJZxQWlqRe4jEp8yxlM2Bq/R8Q2r7op2I/PxZcS9k34Aph1BicFO2xZL0dwWX
         OYWOP0uf5q7vOJ4xaksMmTyHbw2qaZvH5rN17wrDtx6+7/kSDVWTRucN/W9z0DgVEzcX
         +/uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611156; x=1798215956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=swFoEBmo21Dnw5wdrAOvD8ETJhZ0unpH27fSxQ3BOPE=;
        b=GDFqyIajqe6IrXNpJySTXEUuHTpp+MyEBuCFMwPQldqi6HBKXKCnvmBW0mvhSPlT4M
         oeINmOEJM+ZxAupDt98kg596IztYGvvhb48IHBldp9dCQn9sSLMS+qCibUr38vvoG4M3
         RGeZvHRrH80l/Ys3GtyHasCXsPQkQXKzJZ3GFwgVX1p9WN5tjSScz2hMDCBmfPStBvJG
         ex7sRr9dGqteONf5DsTXZDmyhbNh/CrYz2QlTsdge8M+pVy1heh8BY+fn5hpAqDeLbK6
         XJ04usZ8JOprZOCkPnmW7Czks4k6EVDL4QGur8ATSqVRmQVqROv/7J5on9J+IuJtcNng
         aPmg==
X-Forwarded-Encrypted: i=1; AL+hErFiWn0N+pTIWjEsydA1T0ETPH5spFr4JFA+VrrN1XGim8dxRRslPwdhdecO8sxJPg5rpnlog5PkA7lKTAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0tu5jzNRD/s0m3hzta0I0k64SPiZz5T4hpkpuZIGcdQzG1YNs
	0UjH7Y9sSKiFtkAUfajmEm8Vmnla8g3t42ky+lzNduzH29Flm6AhtD+r
X-Gm-Gg: AZFdTZc7kEsRNVbiEsXw2QRe9FNlmd9h/tGN7MnIM3lZEKwOoY+Xy3ZRJf5jfR0JBBD
	MHMhD14wP0DAr1hWfGYO82h1dB4WNynRlt7zwPFmWGByQNYU6p9nv2pyYNvX+9UBlOqUe94eH2N
	YHvuoI6crdVYL9MXppEHTCbKL26AMdbpV0tPtA7TZ8mRiNiZDxWw3vwUlIjW1a1XQOc7A+51brk
	yTeevTJUqGDvZ0d5Np4V5/uc1d8lIePfwoCCNOdWQCs0MOevhNS/uOgRrAOG8FIrPzO8yOlyCx7
	Kt4K0OeEw6iV3AvNLRtcc0bePYXPcwPmTG8VH7rrNIxHsN7S2DmZbDn+27MbNNB/P7DKJWxetr1
	D2urEW1KEi0Rq+Ec5kgTBJ4+ew2oq2hVhM0z+DtNaJQw09N0DXHM266uYjm7mf7edkGEKn9yFy9
	JFxbqjOY3EOHFJbo0cSQN2mNdMg8f1k6K9K5zm1ZTQSg4X5EDdaafrzIFWL0KkZrZFA3ois2wiz
	9MOgshkUWuhGejWvR2Iy7bxUWDA5dyCTxsu9vaftmJAru8TYcIfA+sIvJYkK2MlsYgFjWdXVZRC
	56R4hu1EDdya8CbMisIgw3LlDrKKHCyxkzkU2CK8ca0ft89ohIeC29AT3pIzq+8E4848lnIguLg
	LjZ25fT56FdW+LEeyQjClwxt0nBJ7GtGKfvvC6zwk8t8NEMGrM1tZ
X-Received: by 2002:a05:651c:a392:10b0:3ad:6e95:50d6 with SMTP id 38308e7fff4ca-3bba60e4e1emr9555051fa.15.1797611156141;
        Fri, 18 Dec 2026 08:25:56 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:54 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v12 08/13] dt-bindings: display: tegra: Document Tegra20 RGB port
Date: Fri, 18 Dec 2026 18:25:02 +0200
Message-ID: <20261218162507.144870-9-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document the single port used for the RGB output link. This property is
already used in device trees, but was not documented.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dc.yaml  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
index a42bf7ed37a28..77ed36ae881f8 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -98,6 +98,20 @@ properties:
         $ref: /schemas/types.yaml#/definitions/phandle
         description: phandle of a display panel
 
+      port:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: video port for RGB output
+
+        properties:
+          endpoint:
+            $ref: /schemas/graph.yaml#/$defs/endpoint-base
+            unevaluatedProperties: false
+
+            properties:
+              bus-width:
+                enum: [ 16, 18, 24 ]
+
 allOf:
   - if:
       properties:
-- 
2.53.0

