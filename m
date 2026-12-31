Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706538;
	b=aW9hFGMPhCSYZKFDnTLTK1wFkMieaJydtZmDDgjELWISfH9csRLgP6/EDR+z23ifvuAm
	 6ArMov4AB4FQRHe266te4WxXE/LBlQ90aNJHxAdzUvW7nQ9yd30YU4W73FOG9ZsDvrqfn
	 +IYiQdcQ6nJsYtjHm6w5Oldb1qwXOfiDrxuEYXM+cezSBtM4m75rvZN+7GMPJuy0OJqpk
	 o1B9IWyh2iUQG2xXVmYauVWkNsrpTZsg3xqKlzKcxGgJLLqt/FUH8sFzTSAXH/xsXaz/C
	 fWbgWWY8AGLBSo2cytA0MBAVMlLcZliMydv8Sxspb0qyNuhqg+hSLsTVYupkisFYuIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9DSBSqLIXK3cSx9r1kkkjQN3ue+Cfhz5rZBF8DEVmXI=;
	b=T8B0QQVF43nHIPnrr99Sf5pkNL17gVySIcIJZWt0eTzWUl49KiihFqdXkSIpAvCFD8hy
	 jim419M8LGCKOIWVeTJLS5e4zMxqVg6lVM7oUM00nOEGHL7SnRHr+2ICwNr0zOw6+lNIL
	 jvYJ7NSOiySfz6LXoiaBn5jBLw7dBYeEdOekYOVFuA/32k36P/1Sjm0dFdFNdqPoFhy+O
	 NbXFu7qwhTqTru7rel2cjx86d6wJNsAcSU4pB5NxdEbnAiQvdQja9yv+pyUDBNM22YuK0
	 m5lYHViM7Wnbh+sQ01rQpP8d4tR20ODRaqVLJDBTpP9gTeAZTDPUoA85McICDZ2ME1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ax65SGE;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FCF606A689
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17FCF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ax65SGE
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f5a104417eso62394045ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706536; x=1799311336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9DSBSqLIXK3cSx9r1kkkjQN3ue+Cfhz5rZBF8DEVmXI=;
        b=0Ax65SGEeSI18JaXUR1VJAb2XwqjjyFFuD4Xyoel2+jrW7aUHVPLtQqSGuhOSZLniW
         FceqO2//uC+hYF5iYlAnn0aCKa0fHQkcFTsGh4V1N2ZNt2I5/VXwROGwrzWpuHW10mxR
         l4dBPdS1QQrYAwUBPyUo18BMiuOrsVEOq44aXsH0hZJQUj3SQSWP8TY4jvY31U2LXb9+
         0MvPArQPQD27DFo4QpIjt8UX7P6oK+xjoeH9kK6BvUIfbrpaCgJkeqt1LVUloYs+PSmC
         DBxUjMW1AZ6eWUu8eg/G2gYEH6t7kVBo73g6mnfdh88T7U0f+TGdnS5qAchcH57Yc98R
         3ykw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706536; x=1799311336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9DSBSqLIXK3cSx9r1kkkjQN3ue+Cfhz5rZBF8DEVmXI=;
        b=tTSwc7dM2LXFZQvElR/MD0HU21ygHjUF9Y0ga8w0T8JGjaml+NHc3TFwV1hylCa2ek
         qNd0vDFdf4ZDRI7fwlmrLV0PEsLzCzXVHZ4zQaibea1B+aPj/vKOdqEX22FyGcvTofca
         hKQ8FuPWHKdGPesCtyAronllwCs+IiYRNBYLY6X22nMq9CZ5Mmqjx4QfsoOUhUB9l0vt
         oqH/ZNMjv+4PALrNiMeHBa3xEP/PX1NLZcpATNOs529Oh0vtOzt9mWZIK0sW9txrEhHY
         VQkjxmd1VAmgmjD53SiGfuzEk5sQw52fAiQexiOe11BvzxwQ50wX46piY5kr4HzU7uPb
         qWHg==
X-Forwarded-Encrypted: i=1; AL+hErFqvRZPvp/vpB7+yUyioN0eSBwmf02wpeRpmhJ0ezbWLmGX0Qq2JDDaTcUbKZW17klwBEy2lcc6FNliRFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeNxK4MjnfbYTbkSS9hN4Mi60t/araV+V1HqnR2SG+tYUfSnIy
	fm2hkWkSBVarRmDWQ2ohcKl1uTwpzF3zuuhSR9HX4iPwgU68Z8nIQPc0
X-Gm-Gg: AZFdTZffzvs+QVqJk/4Y5DMSDh6SRZOGKYeqonNQlOfZgNwKNZJsoolRxaLI58M1K7B
	wUBr118FDLLL2B3YuA657Ewoklg2XEt34bh+WL44YNocSRjGOmC9XjXDKMC77pvDz2IH1irAe57
	7ijPbHr0GH+904Gs6mZc4uTYfDi19Far/QM7MeOvbFyd38uFA+uA3AjjLBEWvuozlz64aFbnG94
	/gNMqkea3cdg3ZHTLTZ3GMutqHVK3eLnHcSAUJFgadylWUq6zTwjcXc13sBhtl765AodONvPeQs
	e2mS61Va7hIAsCeXTKU4umbD58QKgbHszdod9n6kZhwCmOYYGj9VX98lkTbVbH3/G9XD7lSBjWG
	j1ecEKxXqFIzUDyN6PuMcdAdAUZwc4MY8O9BOH7/ZeSMVpugPl3ulb5hQNnb058+ICWkzI2BNic
	PQDPffJwbqfR3H5s3UiG+VLGQG5/CqyoKr9CfHT+AXozi1tF3hYhbh2J1A1LQFPhrPNKgV8Ay3Q
	+j80ucUoyRzjpkQUDYkpHBdIWS47Vfk6AkhdY4ore+AtkAjgVloeV6hMSia5iT14PpJwqBl9fff
	DUsCwF2fd1Qc2633e2oJ2nmg7aG3vAuzQq+nMuAAwFjzjFvgP/J+SbJ4Hzph9rgEtD0=
X-Received: by 2002:a17:902:e549:b0:2f7:1c79:bc6e with SMTP id d9443c01a7336-2f7659eba86mr179247055ad.37.1798706536317;
        Thu, 31 Dec 2026 00:42:16 -0800 (PST)
Received: from SuWin11.localdomain ([171.248.118.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm216706415ad.35.2026.12.31.00.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:42:16 -0800 (PST)
From: Duc Viet Le <levietduc0712@gmail.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Marek Vasut <marek.vasut@mailbox.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v1 1/2] dt-bindings: soc: renesas: Describe the MFIS write protection lock
Date: Thu, 31 Dec 2026 15:41:54 +0700
Message-Id: <20261231084155.39401-2-levietduc0712@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231084155.39401-1-levietduc0712@gmail.com>
References: <20261231084155.39401-1-levietduc0712@gmail.com>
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

The AP and real-time cores on R-Car V4H share a write authorization
register. Serializing updates requires all participants to agree on
one lock in the MFIS bank.

Describe that lock by its hardware index on the provider. Releasing
any MFIS lock also needs authorization. Advertising independent
locks to other consumers would allow them to change the selected
target while another core is writing a doorbell.

Keep the existing hardware lock provider binding when the platform
does not reserve a lock for this purpose.

ChatGPT and Codex were used as development assistants for technical
research, implementation refinement, and code review.

Signed-off-by: Duc Viet Le <levietduc0712@gmail.com>
---
 .../soc/renesas/renesas,r8a78000-mfis.yaml    | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/soc/renesas/renesas,r8a78000-mfis.yaml b/Documentation/devicetree/bindings/soc/renesas/renesas,r8a78000-mfis.yaml
index 72b9fa67d..5406ab814 100644
--- a/Documentation/devicetree/bindings/soc/renesas/renesas,r8a78000-mfis.yaml
+++ b/Documentation/devicetree/bindings/soc/renesas/renesas,r8a78000-mfis.yaml
@@ -59,7 +59,29 @@ properties:
       of the SoC. The second cell may specify flags as described in the file
       <dt-bindings/soc/renesas,r8a78000-mfis.h>.
 
+  renesas,write-protect-lock:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    maximum: 63
+    description:
+      Index of the MFIS hardware lock reserved by the platform for all
+      writes authorized through the same MFISWACNTR register. All writers
+      must use this lock, including when acknowledging a doorbell.
+      Releasing any lock in the bank also uses MFISWACNTR, so the bank
+      cannot provide independent locks to other clients in this mode.
+
 allOf:
+  - if:
+      required:
+        - renesas,write-protect-lock
+    then:
+      properties:
+        compatible:
+          const: renesas,r8a779g0-mfis
+        "#hwlock-cells": false
+    else:
+      required:
+        - "#hwlock-cells"
+
   - if:
       properties:
         compatible:
@@ -124,7 +146,6 @@ required:
   - reg-names
   - interrupts
   - interrupt-names
-  - "#hwlock-cells"
   - "#mbox-cells"
 
 additionalProperties: false
-- 
2.34.1

