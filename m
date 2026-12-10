Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909003;
	b=zxzGHk60z4CotCbG2R3gi2kUyfQvShQ28fWCNAc3qwsP0i35zVdVqVSF9l7zKkWMynMt
	 o4g4XXADK6A8tyTABImtcdJRBEkaYjopLPVUYgefRATE0PNqh7jNMEFZpA/N6XFJjjvpB
	 picCpyVpd7ULzrAK2hlImoIc3HDXO0ns1oKz/f+aoI+Tk0HDQvfOlPFlmDJ7TsT6L3u/Q
	 idyAnoiLLlURg62J4/j7FEP2M1OW217k0bnD3b26XWaHbqiK2AD13SrySh5i5glvL664z
	 ERg4+Xh4I3jeNK6wtCJB6KvBIawMEqad5KzCM6MhIxO+qDHqdTunyYK8SWJAJDxg99A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ioy9XAGBfsmUHk/Zq52ngdOJhPlsOTnSGtAIIzTQsK4=;
	b=4oQLXR59QOJReh/BJ54sxolyhUAbltwbu7VxTsUNcgq+tGzqOaNwX6KY5HrZrJvJcPHK
	 EAASqz8jOVQNiOFEYCX7DoIQwlwIyhYwsMxRNHe4w6O9sYxlECfxNEd+OqvPqEHywCn5p
	 cNQJPqlUEdsllcXwcHNhpKZl5tMnFMJdOWYc4/63eqDmafGVqYKJoqVxtRxcYYjZaLY1J
	 0HDE9vE6Sx82TlUHml78FwB8POhvvshrbjoWRRu6AIRFKzShqJc4cokUy/0nFlXzelnVf
	 tpYprMWmd28x3JLsE8gWyu4RYLDEvTyJoqPpXT6hFYmgsCVPmiFM4QejiyDDTiqtgng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iufOQQZw;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 661D5606A338
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 661D5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iufOQQZw
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso16024645e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796909002; x=1797513802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ioy9XAGBfsmUHk/Zq52ngdOJhPlsOTnSGtAIIzTQsK4=;
        b=iufOQQZwXBeGEJxoFRJidW7QYdZJcBybUBp4BCtMMd+W4L0OBm1yzVFd2I9wI3rHTl
         T4h/7xODMulJ6mYbZAZkMDcGVOjixXiRXpwEO55sCNuPu9LVZBFbDchUXauazUXwsJEH
         Leq30LF8gs8P1m6SJloyugO6OqXG3PTgc2vl1AKEHabNL7IGMlQUGS7lydyNDKdOoZFg
         gaV00k08P6H9p+RMrqriIhsk/lYeVicevqPh3th/3WQct92rcCLQCPyD31X+iQqVpDd6
         sbCiPqdHLwRV1n6rffTnFvOCUN/8NE4KCmu4m5l168EBNe+NE/Agkcy7GSO+d/WXZuRN
         3FGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909002; x=1797513802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ioy9XAGBfsmUHk/Zq52ngdOJhPlsOTnSGtAIIzTQsK4=;
        b=OPaEf2i47L9XFcHGdcolSBW8B8tVAc5mObxsN7P7dBKFvbf+xvky0lUaMPrrmFGXlt
         h99sixKKoP8H6qQM6jSbFKERyaCa2oATLlfAode7xMwfeKqkzYKnsEdx/K/sWQD4wd/p
         SbofebmYFc5cnhiSJ1EnBZ/C/T+jXrGPCAH5OWF63EQeGzZKeHRb6ZPviCk1tqU48HD+
         mNOV3yW1XzdRbfDitUZhVrClOBbXgHs5FHKVwR0Xo0HU3GTa92maV33CkZVw6fMXobdo
         zDZLdSWzhVpF3OdHBgHIgbGtYa0/RHz4DMGKkZkEsYzeC1GTznaPkJ+HcP96G5+2PDkF
         Wjdg==
X-Forwarded-Encrypted: i=1; AL+hErFPEqyCb6GXQ5E2326lNZXcwYKYiPyxPG2jBgON3ZPAWVpcyi9D9T/WJrvgwK1lq1Tfej2/99iojBgR2Ns=@vger.kernel.org
X-Gm-Message-State: APuU4Z+X8drf2qeP0aJg0Tns8qbiUQ6dr+JEd8O5p+MTUifHgFBLNoB2
	shathhGT8cC6iZlCJQdMqJ18285Dk5ZD74eEwTUx0tyDRqSri1/XoGGl
X-Gm-Gg: AZFdTZdTLC6K+JmHEME1fhY40LZzwub3Tgkc2qIctTq/z8mWyOAL5fv+VtgECIS1+Gn
	lQCwtRWxEJvs1W3DZnemLrFXuaZEbU51vskzgn4ZoF2/MHwcMnCxQnzYRrsQm7qk3d+JuiDuAjj
	2ppRvH2XPup4ItFgActmhGlAZVVMQHgZKPqFtkYI8chFmAETkB/5JFbTJ4h9gaRbVFjiqr+rZl8
	MvCBapJKIgnBGQEldqG3znhP8oBXyy/PYNt/dhTLdIwUVjMYEBYqMS7GNdg0ylIMHjjcwlbofSz
	sKeyTV0o7WinKgG81CAILklNFMy6Edoinwp+UebFMGQ0rlAHPduDfNJ0ao/XIEnP5/61h6ShdNd
	wewk3zPxCTAST6ujrD5mIX2Q0WKPVi8232p0s7B0MxTl7W0W7LLhnSAtg97aVTd32mhoTCLczAt
	JkFmyY7bgHuJB7WyCbnoHbcWnY7wp6qWq2Xc2Ba1BAKsyUiG7eNf6wpfT8Yzfi1mS9UGbeGMqrV
	R8Ys1BZyqq3wnAnNSOOgoLij39ejBzKtjb3Xnj0mzdOUMb+p2MoauI1NNvmt+XpZ9bQmXT0y4aV
	gAVyEftNnQzs5AdatNVp3t08sO7xwoNvj/8=
X-Received: by 2002:a05:600c:83c3:b0:4bc:22df:90b4 with SMTP id 5b1f17b1804b1-4bc22df928bmr22069605e9.20.1796909001760;
        Thu, 10 Dec 2026 05:23:21 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551bbsm58157695e9.2.2026.12.10.05.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:23:21 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 3/3] ASoC: dt-bindings: nau8810: List compatible and reg first in the example
Date: Thu, 10 Dec 2026 14:23:17 +0100
Message-ID: <20261210132317.3605139-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210132317.3605139-1-mehmet.fide@gmail.com>
References: <20261210132317.3605139-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Use the usual property order in the example, as Sashiko pointed out.

Fixes: 39fc148050c7 ("ASoC: dt-bindings: nau8810: Add MCLK clock")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml b/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
index 285dc08ab289..570fb4f496cf 100644
--- a/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
+++ b/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
@@ -44,8 +44,8 @@ examples:
         #size-cells = <0>;
 
         codec@1a {
-            #sound-dai-cells = <0>;
             compatible = "nuvoton,nau8810";
             reg = <0x1a>;
+            #sound-dai-cells = <0>;
         };
     };
-- 
2.56.0

