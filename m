Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742124;
	b=PY6985KhfBzUm7XsRe7I+V7zybffbfB7w91plLNgXEF4EOmkf36ZqC+8qq+2RrmC9/uS
	 NT5KPB6pK9Mi34/OcGwEVvxLiat3ML18H5D/rCX3/+qjQKH/JRAsYIgIobzPrWfWQ1lDb
	 ZZq3J2pXdMf0JHVNR6j7WuwdjYSdjpldsn+mOSnOPFGpHtmECw1irx9kOvpT75hFhdhnE
	 MCCCsZI8udJ5+ydR6CqE3yeyGcYjkElIc43q5ofeihgr7YLwmQvQ4iiuZyyCR+5QJvdee
	 1FFlB7irRWGswRDpwzCZXKYfe+81JNHM9ZQ914XWYVkHDyFnwrp5BDzkyFQS5C5zESw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HhvsUqNaMIHQCyqdXTIjdMBdVvxVZ1AVYtpiV1/OJoE=;
	b=FR7NTRNRiJ5axCsOTLY1IUHgZDWSJfoCZwG/ABJsxFRpSi+EA34zCxOMbetm+ySWbl9D
	 yXtbW3ZXI24SGyOwosi9W+YIWF8bxfyWCUuQ08GxAS9juvkBgjErpU6HhsYeFmdAY+i1t
	 aHvvddHiwkGUNjIhyC7QhJcn4rTD7qyHlGiPPo5yUOInbZDW8QMdnoHwmwwhZ9SSuvVlP
	 wnf0m+DBUFjvAaM6addfftU4jrzbFe+MrpHw2lR8InIo59IizbsHS+JyNL8I5vVNdFUOY
	 7271HbqvZ8E0JtIbvj90tM0iZ7Vu5Eyyx1r3Y14pXFJbGGPdiuQQzKiRRKoDl/jcZag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wnIrENeo;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE4D606A68E
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE4D606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wnIrENeo
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so2980475b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742123; x=1797346923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HhvsUqNaMIHQCyqdXTIjdMBdVvxVZ1AVYtpiV1/OJoE=;
        b=wnIrENeocjP+M+xcCMDWseaDzHXAc1LeEIV3BdqtTIXfrGZWsJpt6wTRmmmOJ6XQBf
         P/5oxK6KlACJn+b0bmTgF7mOWpT1kMZUjB7CP1osWCGJfG9FNVkSaceBbrd9ZywlHFCY
         73QehGPsX/H1uZqQsbIIuSm8W8qC353YhL9MeHjPjIG4uv/I+WBnEAhrB1nkXQLqr2Jj
         A0Y2oR7ZJViuHLq06kX+S9R/LVAEJqnGb0LfZX6AJQNYg/eTJvRcJnyX7hd4clecGsqf
         KyFOpGrdO9KpUzEFhw6r1fnnSHoVw/26j1FU4kQFmoRkXBHMePvKaOzaOn1q3YSOFPZ6
         hctA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742123; x=1797346923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HhvsUqNaMIHQCyqdXTIjdMBdVvxVZ1AVYtpiV1/OJoE=;
        b=JarXtR0lBnVSjm5YEifBqRHefeaCCc6io5QhlCFjIKD+stIb2KB+gKI3/d2RsNeXIq
         x3rkYYh/do72u3W0nFaRxELuY3oQcLcVhCcW/V0eMQtTAbRJwLmbIizGLfGev7QN4fIV
         3hf40N4L8KZkMWCz7gIkCoIpEtKiP3dQVMKjMVvk0zaIEDBHFQMK8a0qCSZ9pxrODheV
         tcG8FllUyccGDsOhvGluWs2/8gVS2iquToj3mjgGhs7lMaK6mnFlp/gaLEaH1+gMTpzI
         hsgY/P5/5DLVuuM1VPMOvSnlGcQj+AEP6L1NK7hR04tvCry0vHxYPxs/jepZvDaqyir5
         JR6A==
X-Forwarded-Encrypted: i=1; AL+hErGr5YWhvx1CwGws/DFNWwvATCnJmCE6kcdAKQoouu7SR3RxMzR+/hFaq1X7kO1AVB+0QZJB4THjZnON1U8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LYYTy/vMD/6YsZ1H7wefgEQ/iH9DLCKLnQ0lBDpabuKuw836E
	uIGDDmF9DemH4VsX+x+mIDuZ1yg9QJFUClzJBriokgulfjwu0Mk1v3mA
X-Gm-Gg: AZFdTZf7CuOggcDEbZPs6hz+kHkjuBQKl4wW+FSk3cjgd3udkJWmAPMfhn4sveUsW0i
	TIQgHbFRm90SJ7d1oGtr9bOuU68o2ZSLsM8g5RV7qg9h3yhPqDbQsLgUvMLKnxAKR3qAtgljP50
	fQ1CXzMhixxKKXlUSxWzrsQU6EmQYhLojMy17ZFz2+1tYmknUDHgnFphmUQWV9G5N93eiLR0FpU
	PFAiK6XNuDaXHCOGlxo24QpzaRY3g7Ck4JP/BhW+F04Vl8YBKMEnoUdTZHjsnWiFbmJOMno8IZ3
	ymQLoVesRW9ZnfWyicyfq6bwJP1JZap72XbRPb7y8J7q6mLkGTam9pdk4/uk8kBzbdNTkv+39c+
	np5SpVZ4Z1FxluavvnBtTK0iRnD4glyDm6asVK4uu1Wn3mHWgEPpj8Bg2TMaPhAxxcCTLcfix4Z
	qdcCRQdK76A05q5x5fRnidQg3cf2/trVhfKgnXCEqS3+6w4CbhYM+KO2nQzmNELQJ4zpnN4nS2n
	eo4n5wKiLkgfg3avk26hjR7WCo59gNLD2zOwz62ZdIuhK9PBHHy/1nwGSWLqMdM3emrrwcGgoxF
	2eqDudkMafnETynlsemcNzHMOpnrGShNIPbMlanJrD8oC5SWnY5Ws9Qf3W7vWnULjYIwfiJOCFU
	ck0AAuueF3SsQp1Wywk6a5hp6dDkT8+UHdGDnZlc=
X-Received: by 2002:a05:6a00:44ce:b0:8bb:b7c1:aaf6 with SMTP id d2e1a72fcca58-8de2cb4c036mr14161382b3a.12.1796742122933;
        Tue, 08 Dec 2026 07:02:02 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.01.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:02 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 2/8] dt-bindings: mfd: bq25703a: Add Southchip SC8886S
Date: Tue,  8 Dec 2026 23:01:40 +0800
Message-ID: <20261208150146.591931-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

The SC8886S shares the TI BQ25703A register map. Add its
southchip,sc8886s compatible and document its 3.00-24.00 V OTG voltage
range, which is wider than the BQ25703A's, with a separate const
condition so each part constrains its own properties.

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/mfd/ti,bq25703a.yaml  | 31 +++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
index 607873e270b4..2324cbe81040 100644
--- a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
+++ b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - southchip,sc8886s
           - ti,bq25703a
           - ti,bq25792
       - items:
@@ -61,10 +62,10 @@ properties:
             maximum: 6350000
           regulator-min-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           regulator-max-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           enable-gpios:
             description:
               The BQ25703 may require both a register write and a GPIO
@@ -79,6 +80,32 @@ properties:
 
 allOf:
   - $ref: /schemas/power/supply/power-supply.yaml#
+  - if:
+      properties:
+        compatible:
+          const: southchip,sc8886s
+    then:
+      properties:
+        input-current-limit-microamp:
+          minimum: 50000
+          maximum: 6400000
+          default: 3300000
+        regulators:
+          properties:
+            vbus:
+              properties:
+                regulator-min-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-max-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-min-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
+                regulator-max-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
   - if:
       properties:
         compatible:
