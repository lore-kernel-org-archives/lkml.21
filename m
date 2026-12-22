Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966238;
	b=nq88ZZ+f3A2UUcsWGaJSqZ7FBz6dM1jqkkQLKiratsYpp8f7aP8jcFEkDFNyDRDYOCpx
	 1I8eei7zP7PlrMyi0SqlAZWHayYUX3CVwHdErJkJ/Pn1NquS7eVegA9zvm18wmopUohg1
	 EEgyBtOYwo9vCuNYh3Hsoyxf8h4nJgiJlHoSBzXbIcTk8WCRk4BoTsmzpfZc6H02dVi20
	 dEShos68iIQf5qm698drgS5fV/F1PzYDn3xZTEH/qskVfISGb8CYGdRTb+c6JFJwwi/lx
	 Tc2OdHWQbnC+NxgYBioKDWOMPESQGzlDYjU06Um/bkuolc6XqVmL+is5QqzMRUxH9ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jQi+ahgN3+shNXF2mMFgrL+xCbdEC0RS9WL0nDu+DbU=;
	b=YzNnGyWi74pv4yiJrA5dVXkH/RnL4FFiYxbyJrnm0nunbqmCqpTGDtLawGCNxhEEyKEv
	 lQCy6smHnBcJ3N+tpLOXOP+K4m/2syduKvfxhEKRNcdZGaJ0phkUlRQCs454QrmgNKfy8
	 J12yNu/ILKhkOVRNAfHZ2ZUulvOIO/3Avx6v01MR+5Z59lHFKcJmCb9w9FLL8omzc1I2x
	 jsSS3xRe0CWTtSWzMuxhs0MyaOaE6N37ZHEKENV6f8zT0/hG3+0O/etmCN8rjI24oNybL
	 sYWRdr2g2dakdmIMB/ZQkrrbTAmfan5SoCnS2/hPXI72BqSUuUDOtgQbii2UFoLDQHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="G/UOy1mo";
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA88D606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA88D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=G/UOy1mo
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so1455019a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797966236; x=1798571036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQi+ahgN3+shNXF2mMFgrL+xCbdEC0RS9WL0nDu+DbU=;
        b=G/UOy1moiIfuJqeIa1IOX/ynnzfczZb/oBnptIrN1GUDeDTIcuERGETkwTwe5x+5mv
         wnDtPfwFxfcdK5YBP/t4oqoMVtpS6qk6gwoIaIwkZtBKFTyEL6kStcAepYmVZtVJLLq4
         WelMQuT8LXwWKyi5N8pHHUnq2Ucdm1XTDzx4gCC1XEX68+LZVGw92upVdiGFGl98OlLd
         WbV7GiKQdxlk56pPKoE57d7H2NnvcAJHrFq1eu5m6Dwlku5nu86GWZ7HnpjAE6WXxa/I
         VnVZ0TO/dlkAdX/f6HG/WVE5aZ/zM4TFR6mf1esDPxLdujHP/S+j2UhGdSKqI9ZhBTKW
         6FBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966236; x=1798571036;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQi+ahgN3+shNXF2mMFgrL+xCbdEC0RS9WL0nDu+DbU=;
        b=dtk8eplcyIyh/XjGqjyeP5xLmwMIg4kWLVEgeERzrQurqeP/pjUk05YXBsbCvtFlZz
         6fbXttAqhwq2t/boI/bYi+1YCeKwj428eSQRjAwOcnk/idHFspdccmryZsxn9PHl328t
         opHdqQYn0UoQGyGnyhBV8NcFLsYslgITNPZPuSo/uTtXb55wQwY/yf46mFCOJQVv2rwl
         zNK4eFXU5kBk+qkwbReVsV8a+TvCZugn+LjqB7akZCeaG6hdMG1zrWyYNngedmBTjEec
         Qpofn4SMv+vntCnUyNmwhpSgnnskf8oV1BFvSgJ/E0eYQAW7x9gR53rXUZrQesxtSRP6
         Iw7Q==
X-Forwarded-Encrypted: i=1; AL+hErGM/VEPekTDzTcY0MwR8KswiDe69+ZPl7ev+s2KOdxKXSidhtiQxlhiUWnCCNxBDrxiEnTdaY897HqCD5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBdycNaeSVibOIXhNl5K4IV7xCZLBi4Jmko0PWt2f1aAM5FW4e
	L31+lSQweKf6S6RC89H6X7vShGsux0iVI2RAt9vhmq/yLm110sZdsgaupTNA5T8osQ==
X-Gm-Gg: AZFdTZfKORGGsW+/SpkznIbkgzvb2DAUoT8EVkh9vBPYL2i4sIA7tDH2K0qtUjrUDpR
	EuIvNfimO3kCVsj5gCNC47zgQA4YXuPIz3FxDGZzO7a6TAh0dryinCsUaSim4cGYaR/iZWrVD+M
	0I+Q69Xb0GQqQQQuqi1w8jLY+icuZ3Sc81VqxSMDsCxOYMfzKkG2+3tfaGjWsABR9c6Wp5ybkK9
	Uh1wjdz7qocPe/dEc4mGxZ2K/5BhaONqkLiKWrzkD3+DRDDHfNsq5k9y11HaPxD2K/bUNi+pWwn
	8zJWzUQLhzFEVqx56HJIteOjraxkK6Rb+RrYbATp1AnzDoqVOqm0g0bHk+EEWMRp2/CeLB5irYp
	oNIAmN/TA9Zq7VE6yodwkUuTWOpRu2LjptFWATRTsKBa0GmUflpgsxaOzVU2f+YX+umlSW2GImv
	OElBYkFQ9ysineesVU6KBNWIdIsOiiu4+uMYFWw5eKZln2Q6g2CV7v59hPS719LLhtYF6Asxppi
	nvtTz9xPvoXv0HYU+Xf0pBIqLNPAeTjqYqlr90ExcdCEikih3Qsk7ywQUuwSaoS85q4XoW1pykm
	3GISzjdmt+uIybvrr7jMCU6K6Yg46n2uqWIXPcxjH7aWW6282dz4cNqq2w8QhhLWFcONk5r+EFd
	2WN0LrcQXOO3aff7f2ul4FbA0LY8XG8OYsAf2Keml07No6SEKWSCT0kmTG9u1Q/h8kVL8Z9wL9o
	n1Lg6yG185A+ZQ9HdKIAWAA/q8cZ7Yjzsqzc1WBNKKJk19XkNhMGE97o5yfDPO9shRXoYA4gbYh
	APBruraOuIQng4DzeEcwPM+xK/fjI5A4xpBG18YCy0e6P5tOy0kGqsBElj7C3uCfpYlSsdqee8O
	1iBf7Af3JauUmKR54uEmXIQTIF4a/8w=
X-Received: by 2002:a05:6402:4287:b0:6c8:7d56:a0dd with SMTP id 4fb4d7f45d1cf-6d2ff8cab24mr1820622a12.19.1797966235533;
        Tue, 22 Dec 2026 11:03:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm966197a12.12.2026.12.22.11.03.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:03:55 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: leds: Allow the mac80211 assoc, radio and tpt triggers
Date: Tue, 22 Dec 2026 20:03:52 +0100
Message-ID: <20261222190352.3196531-1-julius@bairaktaris.de>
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

mac80211 registers an assoc, a radio and a tpt trigger for each PHY next
to rx and tx, but the binding accepts only the last two. dtbs_check
rejects phy0tpt and phy1tpt on the ALFA Network AP120C-AC, phy0tpt on
the Check Point L-50 and phy0assoc on the BeagleBone Blue.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
dtbs_check on these three boards reports the triggers four times without
this patch and not at all with it.

I used Claude (Anthropic) to help write these patches.

 Documentation/devicetree/bindings/leds/common.yaml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/leds/common.yaml b/Documentation/devicetree/bindings/leds/common.yaml
index 2502e6f221f85..0234af45f86eb 100644
--- a/Documentation/devicetree/bindings/leds/common.yaml
+++ b/Documentation/devicetree/bindings/leds/common.yaml
@@ -146,8 +146,8 @@ properties:
       - pattern: "^hci[0-9]+-power$"
         # LED is triggered by SD/MMC activity
       - pattern: "^mmc[0-9]+$"
-        # LED is triggered by WLAN activity
-      - pattern: "^phy[0-9]+(rx|tx)$"
+        # LED is triggered by WLAN activity, association or radio state
+      - pattern: "^phy[0-9]+(assoc|radio|rx|tpt|tx)$"
 
   led-pattern:
     description: |

base-commit: 811324a0480318c72c662f66b2f895998ded4be7
-- 
2.53.0

