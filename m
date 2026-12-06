Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524251;
	b=EmPhXth9RIBBv48UIlnVos5ea2U2rBwJrGdqm0veJXdi1u7T9gffZtsJrF/TZuJY9ACu
	 q0Ws/4M9kUfKMIHUP0EnHcGt5Po+axjXBo6XMZXBP99SLmd9Ku/10Lsnk7mNKjOeHqspf
	 /YnYFb2+H+Lrj0GTfIdPokpU/MI/vgO5gwE1v4OCnob7esiVVROcjTSPDPNMIYSgsv+pV
	 LWJaqyDLBhYpDpfDCp5fIk+M3H1KcK2jo0wERYgebJHVqcPckJ/VmQjq+p/GUXzsHtiln
	 ocUKYrDApytbd4cBoRZbhZ0AcY86YdFvujyuaR0Du1fulxcCsqX4qs1AtGlXrgOrF5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j4SIxs+yQqpYJnoEGQH2fDJsR22U0oy7VS3Lyi793Ck=;
	b=XkmvrwylTax7QdcC0PQYccuWaZKn2MA3jk2JsfDCaXW9+U68xTjNqrm1gp/SIYnjeVz/
	 PQIDzo6ZVO+RHlx7KCEe2Toqpq34XISKRgzD055iG8HyF7mPfj2/FQttpWEpJ5hCVUiTR
	 StDsQ0NaYFLZk59tqO1c6+hU1opQE1SMJ3rarUPGe1kbxp6dsGHD/nC+12pw5EEXcsxcj
	 Ip8+2tOaddgemAO7zTx+fZGmg1DHG84p2g1l8h95+mwo48gEi0PNX3crGhWy16Tp9Xqx0
	 l4eunnldXA8Dj/a1ctHbeTw+Y7/42z2LO/CcmDQDk9axU/fnAovM8ner9VcilffaXxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sRmG/pzQ";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62B8606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E62B8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRmG/pzQ
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so1434197b3a.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796524250; x=1797129050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4SIxs+yQqpYJnoEGQH2fDJsR22U0oy7VS3Lyi793Ck=;
        b=sRmG/pzQ1BAh5FNW9Blfx0F4pQ+Oe8HEhFDBoyN4CrSDH4ejVHLxSSOffNf9aI1Wkl
         RU7Yv53/BjfslT1ZIVX22An8uV6/dCamtsoBSXKCUUOtGxAKMTdp8UVCXBS19MIuxstF
         vNhL0C6UuQQ4ZGURAvgpZ83tEp1hGlWwniWoCXVgNnj/tZiEqcrnh8FUnBjEZnkvTiLx
         Dm5/MSKn+ABK7gZjBDtEw58hRi/iTPPphcc/36Uoppd2JitJuP+SnQ0Z5khuzfcuv+iK
         S7HvaTLxY+wMcMzh1G4aETBB4jGpiHgvTHuow2qZW3zUoLLDrAFS+plRtRqBHh2s23+z
         df+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796524250; x=1797129050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j4SIxs+yQqpYJnoEGQH2fDJsR22U0oy7VS3Lyi793Ck=;
        b=lBS4BPTbd5jSD1pZVrwFKyvqKRllqTsBF3vGkCQ6XLbVUDSnLKH6Kup2ravwZaC6X4
         5LLu6oWfbpSAtLTk32ENzIDuWRTr/tVSCqZP9kBuP/jYAAZ7WXBNwdr307JEfpG8hhtG
         3MJpWz+DkUDZz4agfo9Kawcko5MguYFjIt2YPjzpXN21TJSv0F7XvQnqxYJiuqvOZd44
         ZG8yDjubSRgyRPUgDeQiOc1hg3EUscSJlWR9T30bQKPyNyuYBqLELLTNtXkoX7Qw7Ycc
         +XsyeaslCK/gMWJmrJudHkhz/pg4UFhLJ6tKHNF9wpHmNdXhnNMQHQGGqc8UZI85AeZW
         9+Yw==
X-Forwarded-Encrypted: i=1; AL+hErH7naYhhwsQxVvPJ3rbqsbIN+G03LvFI0S+Zy5FTr/XKMf6vNWkx+nq72zsU32sC4ffdnPh4uCC3l3V97Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9X5RsF3W0thgxBEuIwkb+WSnHdUKVg2F+Z4Uy3U21lg7bN6tmJ
	cA3XcXegLDyyFLKGUr6tfh3KPA4Uvt31rWjNjtyiJXKnojGGXlstx8Xm
X-Gm-Gg: AZFdTZcLBAgiRGgt6/3odvzWIDU+ffyl0mHlgSFF/NCuOYcXNNDjg3k4bpZNnbhBBI1
	tcBpNRqRNdvUhGr4P9uto+NK+bxkizXXHhsouPFJO539gNxE4CmCBc2iV2s0eoCRKHdCXHv0Yx1
	Zr9UnFOd7EDMtoTOwbdvz2dQ7H7Rl72M5TJpnf0o/IYOBIAIIQHTBTH1KmKJJBfJ3difUSjWgZQ
	dKtWGg5ZQRu0+mdZ3doiK32OPBBb9y8xkbb9LeRVbGgEFsKTJF7Ppmp8fR1eNc/U/Pml8mwa1Gg
	OOiByTXd9qyz+/aQaKSstnIvqpbmk3PTKGi8CL1J+et+BtMgSzgm8bTlY2Qh75wXgySrZL793Bz
	wF8laoOL/vp/4pS+qHodFnV48MHhKWhJdNYWVSKpQ5pg3YzhDik/ZYnUlGtIO54iZXegu95Q/L8
	H6Pke3940KUDTWno3ky5nMLyAJLNe9e/DQp7+QvruEr2UIpwp8vTNIt80v0QpDJbGN8ywfd3ugq
	XCSq/7It3hB4MsjPaACLrzYa2FAgy8lTH7I+fsGHD2WdgUF6flpfT/v420EdbM7DfRX4+V91zxI
	dd735zptO7h8w1uLv1UeQujGehzBRM5RXXWjbFMxRPEjs9JsfN+Lm7RHaAF0fWsP7nEUvOBAU8V
	jSA==
X-Received: by 2002:a05:6a00:1389:b0:8bb:1b05:dd39 with SMTP id d2e1a72fcca58-8de2c85ef51mr6479179b3a.11.1796524250341;
        Sat, 05 Dec 2026 18:30:50 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm3911247b3a.23.2026.12.05.18.30.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:30:48 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Drew Fustini <drew@beagleboard.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v3 1/2] dt-bindings: pinctrl: starfive,jh7100: Require pins or pinmux
Date: Sun,  6 Dec 2026 10:30:34 +0800
Message-ID: <20261206023035.36598-2-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206023035.36598-1-zhiqizhangg@gmail.com>
References: <20261206023035.36598-1-zhiqizhangg@gmail.com>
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

Each JH7100 pin group is documented as using either "pins" or
"pinmux", but the schema only described that rule in prose.

Encode the rule with oneOf so binding validation rejects groups that
provide both properties or neither property.

Fixes: 7431b391df95 ("dt-bindings: pinctrl: Add StarFive JH7100 bindings")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 .../bindings/pinctrl/starfive,jh7100-pinctrl.yaml           | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml
index 3f14eab01c..f70e2e5fbd 100644
--- a/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml
@@ -154,6 +154,12 @@ patternProperties:
             description: enable strong pull-up.
             type: boolean
 
+        oneOf:
+          - required:
+              - pins
+          - required:
+              - pinmux
+
         additionalProperties: false
 
     additionalProperties: false
-- 
2.54.0 (Apple Git-157)

