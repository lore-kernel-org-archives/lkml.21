Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947087;
	b=caYk5yVobKZGuC+gMm8R1hAzpTNy0CIoOdV6dyl+nX0K2nQ1l8jBkamAms+gpR5YlsNe
	 q61Z/67raZjMQUorX9ZgjiN7DkByr3wg+VwhIMyuVW4WO7sBdKdUKnfLDu7B+JedvlAmu
	 PJJCHyFyhFu7fOYOGXYicvKmafWrRj98sOabeLvFVDhnCXiOJI56LkqkSpWg5ztluNVuC
	 OXaMiA8FTkyNTbojHza8yrAQTNWOz2vjrT3rAOCN2OZ0qaqDIK9q6IoNp2mbxWYaBGS5O
	 22ju0qxEtAM8gh6ZK1BECtOBZHehA5qG8wOzRsai8sU47qZBwkjHOWRg5el9zu12YsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
	b=ToAuW4eZGLOOLUCcTogdfJ/19XnyQOjxjhEWggB7kO0P5lXQl4sbNACHBEsNcghcKE9o
	 wfLQVrIL8pNb2Om9gOFpMKhW4YPc8pO2yhhsaerMPaRAb3F50j7Zep65GML+rUCZFgwhR
	 YeC21Rgkg6LknL6s5WahMu76jB6wrVGs5PUdcMzB3I6+ZAWzwbpSjQzjZy4fXixZHf7UW
	 azgOpK41jKjUKhDrCiGe+/Amgh+BnNZLJvC3NUbSWQ1gof7Scor73t0aetWZkZQrr52Fh
	 2leYCnMAKdgvU1x7hkOOLHRVKcCMpLV0bzklctaFRp0AUhK2qp3NjDG+M8FVeliZ/5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmmSfMuu;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19C860A2628
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E19C860A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmmSfMuu
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso502823f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947085; x=1798551885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=NmmSfMuuppWb4LbyXJzllV8dITHs7FgVLHp/WAtpOXU1/VDKHusDZ3MO/FsX4cPPIE
         oZbeTiIBQNs/GBKuojg5wfdoHP64Ogmr+JOIHL4IBwXHNhgxTBhaUn971a+dcN9zAbjb
         MsDt93PRzxW2hSbii9MMUNan4YIECgkWtyYEpTUh+lDsKTNSg6f+ZmRcZ/PYNk4lJpYp
         O/SRJv5WWaPzGuK7v1BlzICNZcIaxqYEHeaVCkVsZ4kg1mDIrILf64sO+n1MxQ6keobf
         PdeGCeKxapT1IGsBOdvA2T4/7T49YOMGgsKctKYmW+21KfFaR4iVARYHA1Ddp7KxjbDx
         GJkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947085; x=1798551885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=V1fjquFNFjWfPuOQMdvV6MirOpT4vSSjKR31D7qr9gJwguca5KDBQj5NNLs2elBGo7
         oEBIYn01zcIJ+/8ctTkKhJyU7wRY6wQsLfRrVJOKNzCOmhwe9DwAKKMEzq3JtYt7BByh
         Xd5baEoMHHlfrBu7mgqoNyOIzOw4SkW7XaKPXT2zH8cvSUzYvW+PZAjmLLdDEdA6dZyJ
         Q/GqNrT8Mx41yOmPo5rw55Nfxuw2JCBaBRcrqwQ58knvQOtR7Nyy6sxzgcMFu5LHLGQH
         Fr12WsKPcTSwC8ZpjfIUioA2g6LRWQ7QdL8Q7ZqLxkROxjWpOFMI94i8TvHnP7jLpcoL
         FReA==
X-Gm-Message-State: AB4q+uE6cNarriZKSvCX/ePUHTfFcH4bXJV5OazcACOnLdrcOpFXhW9w
	sFNrJtup64c7xLCwxGbZt6qZQxmqjeZdcUK9gn3dzMxSOdw30wzXnJBRWWcfMj2B
X-Gm-Gg: AZFdTZd+EomN3i31aKGMNovIQLFuBn1H7PxCO1KzSjCVLJnu3NmEXy5ftGZhceAvfxZ
	5pPFC8ozjZl6tEgC0OETaarOIXHOiIFwUkjLdXVJ5XK5Na/+QOZp3Me4cgc20Wukn4UyAEjtqTF
	W/Tzl3IEIDNzM3NjTaiSMpf9zy8x79wzvs1QvIzV93+/YWnP1OqVzqCNQDgQpBvA2UGEm69rtmz
	Zklo8Iypd316+yaNANDRkg9+Cmdi17cFS+Roy1sXjI3ORzsMNdqlQZrnCWcNdCGpxDXGu5D+ct9
	xW7DtmGgiM7u4MeurZAp19Dci9UdvPdWnyst244KgIVFfO8yiyQUdXGTyQolin4L624Iwb/UlOQ
	VYAo4Efquv+xVT9B0pu0bJ+UV3SKYmwfy0cG7dWQ8KTGb6c4Htt47lfuQGckxNPG+iVg9Mn4xto
	sSg8IbTjoDDcbwQgHUsxMMpEvUtYY1I7WKIJ7SRMTDFlbuqUblqyuPvbowWthItQJUkTv5BEBIB
	pjUS1glmb+9u0ybO6h3V8vQDxRHlKTO6fRhcSw1ba0DBWhKgCzPuzpZCfVz+INY+U14Wo5W1BHE
	DBnO0uAkNbyzwN77PqbsitXiHYZkTOz/rMdOTbEQtDP4rtNdbj9iiO2+MkbwLwnx5QedY5TH1pS
	I5guABrEkoWZ1K5PkZinW
X-Received: by 2002:a05:6000:26ca:b0:4ef:a2fa:44ec with SMTP id ffacd0b85a97d-4f00e0e0c94mr4074012f8f.39.1797947085342;
        Tue, 22 Dec 2026 05:44:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:44 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v13 01/05] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Tue, 22 Dec 2026 14:44:39 +0100
Message-Id: <20261222134443.120120-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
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

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..e5d093dad 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,19 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      required:
+        - sram-supply
+    else:
+      properties:
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.39.5

