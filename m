Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115814;
	b=t+AcvMY/EnsARZrnsztZwSCIoSZGXQ3q+G5Oop9EdDGSkhsOv1OQlVZGrlelMvB6G9yB
	 z4XNXJtAfUKEdztcJ5mM2quqqHNft+aoOLLm8CBTZf7tnJHVTyJzFbthsR27qEv9JbYAc
	 s+nJLZsvj3GnMLrU/0z6W7bbpbplprk99FiGmjkXXmnNR5PeW372g+ev53+Ciu+nsqXs8
	 DX7fICIipgNB8GXmo5N49u8k9evlHJdz1RlB3KAvRQEsXrMCeSm0GkvECjmpmzYodnCM/
	 elkTN3ZFB2473HDXftbr8vRbvOfEpcUX7GPGnkM0QQMJOzn5oq/CvlFRq8lTiJfanpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=48VZ04a08PWfLnMTPT/BI7JAgnKJ0+B4WJ+fBQPDefw=;
	b=IugkKmqF9SzJ/zy+R+S1kWiRc2Ze3W6fF2wQpLDnYgY+2ElP9j9N4ofoV21a6c9M/jcg
	 ohscHO8+bjOjFaYjwG/FWxyAttva9+7pd7zSd4DZDFSq/kkvRi+o6pPwkaUl2PJhdMjwW
	 SmuVO6nDRqJDHM8gx/0sjTW9YE2DI3WzLIgSTs1t0xTvqaTmosSny3YNQ1sQpHKTqkTm+
	 amd6ED5LTHbE39LtqwatPuNYYx06MKyhTrMua0VRS8eMZeZi2/oX0nRpk7nfxlqwRyoNq
	 7CTG/o4eqxOkzBzBxNsZmjAGrzrzuOdiWgnhUZFkUa9fSj6qDCz0sXJ0gL/2dhTlDcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVc3+5c1;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C43C606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C43C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVc3+5c1
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so11833655e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797115813; x=1797720613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48VZ04a08PWfLnMTPT/BI7JAgnKJ0+B4WJ+fBQPDefw=;
        b=oVc3+5c1cAQrJjZGcfa+s16d+pkGHJ6QjZmWJv7f+Db40USY+XCQ+RkzU99GrNn8jt
         TEr+Kr+k7zOHEIpiKSiDgPrtm49vilg4MIaC66T8/Xe94BTn58MZiHPACNnfwLICpcBo
         iOrQaK4pMKhXa7ETg00uIAPguhxzFoXDgC0rJATky52nVhG5pFK38xfIm8c7HaWCQAYp
         KqEb8L4VqVgw4CpditE3XEz12iMl73mUlJwbfqCnSga5fyr/VUez/rG21K2wpsN24gg+
         dvSZqY0XxDmZkeL6xCqtj2F71BcXAbz6JRmvNAIW6ueza0cFbu6rHRmGBdpRJNo8J9fs
         WETg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797115813; x=1797720613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=48VZ04a08PWfLnMTPT/BI7JAgnKJ0+B4WJ+fBQPDefw=;
        b=N9rBqWBD59bTDY7lQlUwWbQOOrG4NOgdACVoY5njmAucWOicAr5dVxJ3i0JYHeVUk3
         WGnKUqI6X2hfpD6MYeqAEx8ueVtAiBzD0tQgs3QVwhQq/Fq3O2xuU8KlzDunVtXnB4r3
         u3h4utrRYOBYnXBLP7v1WA26R/Kal5Fn2s88M+fsS16AP3sAxRufgu1LbqU5A+nn9Xnu
         2fzcMYkuuFIuyqDPtzD/BAfh9HoWumPnnUX4B1vM0HfsC+D5ohd9fg5c/nAjEi1dbb/V
         wy+8za+4SGsmJhLGpDIhI0ZPtKp0FKBNpJZtYt/Pw1KtCdTv/g5Pz3bVyW/jd35+m7mR
         9qmQ==
X-Forwarded-Encrypted: i=1; AL+hErG+rseltufKlxStf/PhgN5CNtKyjLhZmT1n2jRHyUzwNyhCFFdqhxx+7LLW6aglcji4r21AGAEJfoa6S6c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ixEQP1tLpNENz/DVHdeT7C858InFUzqW9/dZcMTdnQvlf3BT/
	1jDilfjNpkCLBRayCFER2H5eY4K8JsqPcleByFscyZ8Nu0RMxWEk+SrS
X-Gm-Gg: AZFdTZeR9TMxV7QkTQ76JpGyyh+N1pFkE1IvGwc71/FSWSoCxviCofZV3y3OpEKig4D
	6OINviib1WrRjZC2kpYLgPQIOUQjcNIvnbP7D5LfrLkboTCOX00M2XNio80AHY9geNWggswn2ec
	JLcIWR61CHmGQ347aQOgKpbWdspPLmUqpyobwLJcp2Doe/LLjhsXJSGgmJNrRWtrKO2zstuEqKk
	EgJ9FCwt9oVTxzpU7xm/wpRsgEw0eYZuFH/K1NqUZN3DVRgfPV+u/F/RWVAKkgXV7DyyQB0vdf5
	Qojs8oQ+hMsomuwIXx1ptEfzxy5QhfsWoBLTa1aEYMjScoaKEJgrXtiYweANsESb1axyhVJdxo5
	uIz/fYlbgtBeqyoBd/C4JvnkRxxjyySzW1PdZ6XLVS6RpuJcL5Ew6G2OL8wbhCo/naiDQrF8vuA
	jVitJ+E/69Jn9IbKBGLVpIIrNBpe0YG3SQcLgSVHwVYu3Fdy32g19rWCb+RHoH81Ey/xCpOuN7M
	xyI5SZsxAJMx07OzoJRP91dJG1jnmBMplPAe323ZCyMSdBSAiEDg2JycW9AN7AryNl+YypLlVqL
	YePVqrkuyCBrstkf8GtNkYpvCqkI2PD1DiI+cUh6m2oku5UUWNE6AqUWmgp0CP0X8hloeqjgx6D
	U
X-Received: by 2002:a05:600c:4594:b0:4bc:1aec:987d with SMTP id 5b1f17b1804b1-4bc31c39515mr72635485e9.14.1797115812823;
        Sat, 12 Dec 2026 14:50:12 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm164040165e9.15.2026.12.12.14.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:50:12 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: javierm@redhat.com,
	devarsht@ti.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Dalian Good Display Co., Ltd.
Date: Sat, 12 Dec 2026 22:48:13 +0000
Message-ID: <20261212224815.548589-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212224815.548589-1-pmazzini@gmail.com>
References: <20261212224815.548589-1-pmazzini@gmail.com>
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

Good Display makes e-paper display modules.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 71c4fecc30a3..c0f19ab85915 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -698,6 +698,8 @@ patternProperties:
     description: GOcontroll Modular Embedded Electronics B.V.
   "^goldelico,.*":
     description: Golden Delicious Computers GmbH & Co. KG
+  "^gooddisplay,.*":
+    description: Dalian Good Display Co., Ltd.
   "^goodix,.*":
     description: Shenzhen Huiding Technology Co., Ltd.
   "^google,.*":
-- 
2.53.1

