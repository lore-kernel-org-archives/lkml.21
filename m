Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966240;
	b=j3RVDj/atd28jIkM896M3I/flD8CD5qDIDUcMb0ttaY9uljALtYPyqQF1nMWzW7XFWtY
	 4BZQxbeJ35WGpPbGnM/vJGeaQe2NH95m4jAx0AXi6dWse47gdFTT5GPwy5abWZXC/DENu
	 p+jWSYm7MgAxLNetxjJA6+2Ldx5petxocXdD9kIwVtdHyJgeA+L5uPKQGdoQ914zOZWwE
	 pCaZkKj9pAd0nyvSzdZVoWnOSwJh8sMa7wsycNxFlEGZUBQt6sQEs2fIKrvqH9MdFa9gW
	 ha4VpL+A2v/LRSSGhzLLwo++6ALSm2rtpbQmS0zy9Vl+smxD6baCqS4mAJNarOaECgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sp3MH6EWDXtq0y348Q1szVbo21pHW5gDQKayfaSIs1o=;
	b=k7dHUeHwfz5EAHmA1VXY0byn7SU5No8QULosQhWZaeidFN9VqSMG0mVRHOxOMbDWAFFa
	 q9YCoaAGBmJyCq0CSi5/7SWvttIIoA+jTvqF8u090px9nLlPWjoBysoYQsz4Ic9zyeOjj
	 9IPsIqeLN4EpLug+wVA75bCtWnRTgrMTRTQn8yuc+wmvGhXxNwm6sucVRlF0fO6KgtuFB
	 7twfAYOcQB8hNrNgeZOOQ8bjBv5fiu/FT7keofzuehBU9QSduHWKqNUKCD0kOVFZFWY8Z
	 FXlgG5bW1vbGGX9nKn928tg/Pd9cqbauK+bw5WNxc6PaBqrBgOlshT6VUJ5Y8JT8Xgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L73b13mW;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CAA606A683
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19CAA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L73b13mW
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso637401a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797966238; x=1798571038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sp3MH6EWDXtq0y348Q1szVbo21pHW5gDQKayfaSIs1o=;
        b=L73b13mWDNYoABGEtmOMoLkvriYHnVeA0/OB1DNOrm9UjbuzeO1LnghbLquNQS2DRc
         5nu4OGhe8RE/erYtNSuTzbX2A45S2bOMSPvdvSflJp+tH8bUVHo76BXPRgQrTQVcToMj
         HdCnjZRji8V9jWBODbwSycuIdhIC2qnXPmuP6xL1BDdyr4Lai30d7PpWwu+aJqcmQcRo
         2d/zZpd9X+kxINclxcS4B+sBi6FXBeXs6W7uAEOfLymjysVQ464NR5BJG9PrHcT8oKMf
         lzvkaQD7FTOhDe6U5vJr2jXPJhuKRVUPqswmdwcpGD8Hc/UBzTcWkW2ErIdErmv7rN7B
         FbNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966238; x=1798571038;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sp3MH6EWDXtq0y348Q1szVbo21pHW5gDQKayfaSIs1o=;
        b=JQMR4ueoZ9dX6pSSflPQz3bSW6GjMEE8Vh9+V5PYQlR/r47uNYUPi/JSITZ66uKOj/
         XUQ/hKl7j3tVcohgKm9RzwSl504YT3dvJgqiNUpT8MpDgIEqb/yDuhfa0kP6/duJvvsU
         b9dsbHN30kJh4Ve95u4z6MJHAn/1GXYPDW/1Ho7e6zn7da+567YnFXNTvxjtl6FAIx1H
         vk+Q+I9TPbRTt5Ey15eeewaigsoSjOBtOJ64+Xez65kNvw2LvqKm5swCR6Sh+Bdjb1PW
         xX41mF62FlNYz0GcBWW2HOwHvjXmwRXhGUu7Qb3//TpyaY5zNhBM1/b0JT/0dRJ22PoT
         mPIw==
X-Forwarded-Encrypted: i=1; AL+hErG8NljawfHHXn4Ak7Ergzu8g003ayPf14AvoX1cNDjjCDdGu8CSMkiQQ3cBoqSKpm5KlGCBBRtKZ9l0TI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe7mXN5tobT+4yNQ6pjadLC8ZSbT1hJX9xoo96V8UZDoCs+LXO
	o/M9SOG1yHOA1U+LD2yh6EP4QYlbViHVCm27r1f3bdMa/mTe0xQqJY3bVH5VpvpuQg==
X-Gm-Gg: AZFdTZcgcY6A/neizTF2MnxFSRL86SrWnKnsgRfp1bGhiObLM7eY7G0/T8ga2u0LSWa
	GqW3w4OrZDcXiteS3p5mjWPs0uwEQEwHw+5MdNqBHZ/SqU/mzpBmSfeWlImMh6SlRIMDFp984pj
	5MZrjICdGu6rGdBZxkAy0XAAr7cxQK6jAmQErWmEJn41PVFnUiq0BIc0lHHFkMG2D++q8UPM2r1
	JuNwoMSjMevnBjHuTnF4P27Y4POLBLVkN/WU0E7SKNdy8yiAwDjuEFE7JsewmAMBh6PRxkpv3MA
	s1YL0ApMHLSgGEjurj9xPYQConHKKp4FxPOl4BzfkNJFXT7X+0MHqU1ASTg1jcBErDX29cLGQ0/
	yxuPDeTmfk+LCDSNZ27ex255d7K1/Avlt9o7OYZTbc+mPDxX62QWI+qMh8AIAZz+X8/+ks39w8m
	If/3+qiKb6G6aA9NZFUY/YIg0xp8+6VWozRu33uBdF4kwEjFDplQ58t2Ydln6X0lWkSJ8W1pCL6
	YOLf4DEPQYJ1FGL3QS+lNKgW9ipYJOtCwwOuo0HcbRAgo8rpc3EuZ0O2rEbwLha4I/pAwjkl/ve
	ujdXdEb0w9B1tJUh0YWypmr+EJ+bB5D39WlKpmJNpUxFEaFRfJDAqyB1EDEPFjjNvE6WiGxuoxG
	Xk5ijjy6I8jFXc9PWKwXxtjDn81Bzg7XvSlwhhj7E6Q+QTVvY4xFsgFjSZXll9vbq64H/ARrWvl
	BTOuj78TwGuST+9tvx8MxIyzBTF9x7GffCaPdYjWQHSDcatJ+QAOe7t/GbyLzvr8MfdyobSnf9o
	qBSA0ibV/STSy6rayf17wXPeFAngaPafMmK0RsdVZUCuNNA3ArgjDsiFesfQzu7fxXOU1YLHM2e
	tFzMidZmHITxd9RFDZplXjh5oB00F89o
X-Received: by 2002:a05:6402:2747:b0:6d2:95aa:b92 with SMTP id 4fb4d7f45d1cf-6d2fa0cb51dmr1787104a12.0.1797966238486;
        Tue, 22 Dec 2026 11:03:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d38d442503sm612168a12.17.2026.12.22.11.03.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:03:57 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Robert Marko <robert.marko@sartura.hr>,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] dt-bindings: net: qcom,qca807x: fix the tx-drive-strength type
Date: Tue, 22 Dec 2026 20:03:55 +0100
Message-ID: <20261222190355.3200152-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

dt-schema defines every property with the -milliwatt suffix as a
uint32-array. The uint32 reference in this binding contradicts that, and
dtbs_check rejects every PHY package that sets the property, for example
on the 8devices Jalapeno and the other IPQ4019 boards:

  ethernet-phy-package@0 (qcom,qca8075-package):
  qcom,tx-drive-strength-milliwatt: 300 is not of type 'array'

Drop the reference, the type comes from the suffix.

Fixes: dd87eaa13787 ("dt-bindings: net: Document Qcom QCA807x PHY package")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
dtbs_check on qcom-ipq4018-jalapeno.dtb and qcom-ipq4019-ap.dk04.1-c1.dtb
reports the property once each without this patch and not at all with it.

I used Claude (Anthropic) to help write these patches.

 Documentation/devicetree/bindings/net/qcom,qca807x.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/qcom,qca807x.yaml b/Documentation/devicetree/bindings/net/qcom,qca807x.yaml
index 7290024024f52..7d96c7c05f539 100644
--- a/Documentation/devicetree/bindings/net/qcom,qca807x.yaml
+++ b/Documentation/devicetree/bindings/net/qcom,qca807x.yaml
@@ -59,7 +59,6 @@ properties:
 
   qcom,tx-drive-strength-milliwatt:
     description: set the TX Amplifier value in mv.
-    $ref: /schemas/types.yaml#/definitions/uint32
     enum: [140, 160, 180, 200, 220,
            240, 260, 280, 300, 320,
            400, 500, 600]

base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
-- 
2.53.0

