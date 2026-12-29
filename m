Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575821;
	b=dfubdI4Kh921trmYh0QViYHAoTJPsgL96pDZI7ECxCPOPc53hM8NcVVTHqaVMtE9/ibY
	 wF7wXOrb1cqHnbQKzETxXpgUR2yYVqbC/oSG46mRwLtmwnaL5qRLEmvgLS+fEZ+12dK5e
	 VdPkZHb+ueAQ6CA8nYR+1klgSKqmyTDB44cDyqGi1ccmbLveZcvHTfkoMgtPcEK9ZCDqf
	 Ws4v7ItKHtU0BNBJaj8+3DYXNpTqrkY3XsZuA3rbPRb2M34CKSy6ACZ+25+xWYkKQx5YY
	 5o+bA6FlvU7adq/2VpQYiG8iCOm/mlFCfFlC0XCcBWjtDyoYqsNIHkxIlEy2jTgmUJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=;
	b=csgfhYmJJiH+OReC75vRqEefsEmbE/G8aYbyn/H/9Dm2x0IcD4zFmCjctt2VwmTaVUwC
	 0p9u4NEa5rhqDskwilPyBF+NLncUe7aWgL9QpfREs+nuq5dwyovNtiO1Slp6sYm+97x2X
	 VZ6h1Uq8pyWcUnkJj+psOQRvPZU7zjWrr33nlsWruyPrkfESKwhE6Rg82wFzhmHjIGNvB
	 3ZBfTx7gMn44UOfS0sqMIGIe7SMw3SOOj8OW9qGGjNYVeL2cXzUgsRwPli6hy+u2ehF3+
	 yVqD81iSJQ6QIzQVpRQ2TptLHZdRe9sHVN0L6DNfGfrY/IQ/VK6/IaPY7Cmq124dyXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVc7WLWK;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45EC60A2618
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E45EC60A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVc7WLWK
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56074c14164so77659831cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575820; x=1799180620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=;
        b=EVc7WLWKjW5YECWRRmZJ5BRy+bX37cENKZO6PHJmj4Y2a7nDwaAKe5sZtSwBNayH73
         cP6cJE811W0xo771TrjV28yr89MtdBvJoSWYi3+MMqTosL1EKy6RPfH7dwnbF5qeafMW
         n8BTD6KqrDrklbVcv15eawMdk6w1MZvY+q7bhLZWbHQsWAStjRyVoYgGZgQa0WJJNMzg
         2HwyK/Jr8s9BNBq1z6PLinLYjFZWX3LsrzNf994zUNVjvkzKzyni+tOLXkioGe0CRSTm
         UG7q7xo5R05of5QdH0k8OvAn2Y9CQ8Bk/4okvsOGxfiJE1m8+l5ZKmN4eBB4v5fv+Fk5
         Br6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575820; x=1799180620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=;
        b=IUOHuZGDrWngVIVAPx4JS6zZ7qb1PB6PpJ00YaFljGxGp6orXZlSA+XijNvQbTesbu
         izTOmFbIQPmwxW+k98wIxtBPMa08coG7NuF4lF7r9Brssx9vGN2QTMrMYIFg/AMUcZVE
         kO9qjGu0nP55yDEasLOkbhPT7erLn+ubtTS83cskX73UkEIhYkC/JE6lu/OxcDjOLYpG
         Jqq+Qi1rgTLwQo8TJKGAfCwy+HEYdBUdS1MXetuh2AFMIkS9t4VbQ0MlWtLnYS/zxljE
         Yd6wZLOTMEbGdIuWKy1YdDF/XPnjtgu0dCiIiQTrwv8KktTFLZkAurqkN3YXLG+PG4qZ
         1Wvg==
X-Forwarded-Encrypted: i=1; AL+hErGU1TKc+wROXuVzID4ujjQAJkoHj/WMLcKoeGpsqDUllIQsAIbHzDVCo/2O2L1JGUcZkNEUG5Cfz24wAkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjp2H/PAsSzByALE+Xq9pV9D88n6NFJY06RXujkEXpMWXkYFcr
	jiA0aGFf1u/G3WWC1WZQpKCg5snbtmck1JEq0TqsETfUzlk0vUvXLyqM
X-Gm-Gg: AZFdTZctjW30CJYPaMKjJTEfe7PygYWfJjFYcd7bXCXpO79aU8Aj+XiVvWXeVvtDg5X
	9i14YLdigiak/mJe86xAZSzRNTZU+9nENknFYLwnEggA6eHUM+XG2lu55EwFGRbL8OlyKkkG49b
	BBLTfOpYB6jqfqVgKxsAgRJywK97vm+kTkaj0lrskIuxElSJVISbmAbDLG6Ded057FS1S6TvlA1
	c8FtovKM6Eu5pqy64VZvp8L8hLA8lOvnSYOj99XPb+vy5l/FjJz2HHnI9Mo1+G5KNt1c5NC1PpG
	fvLMu882eekHIMMPSZ6QaUpqNZ1jEmPeTZI41wQfFABtTad9PK10B292huR2v6WGccKKUd0APoU
	b6ZP2I7HS6TZe9tnSrbOumiRz18OfytM2eukWVDKAClewFqyHQm5AbtFDmaIqjGHSiCWvOMXKeh
	a09IAU7fNibU8MXbvLhzsxWHO1Dx72E2GmrCIxUyDNnciECO2NgR4k1iOp7ph/Vm9jI4FUENI4z
	k+Sxzlkp0v5WLy/g21Xm3zs1WrUDruNkWJ7xhlbYgNqNFF6AZ2XMIZhWDHliY1Gyia8n9GHyrHH
	0xdzBTbax8r7vSip1wGhMsMuGBWdiwxZI6mN6+oy47miOaZKMr7RtchZM4VXR3Cs1g/VEN3Q4uQ
	hBsrYbWzIDWrjZo1u+dJ+EiQe7lD5PfoCDZ+g10YWFZYnJ4Tk1IEjlMGF/faOayAMHuYeFszWxd
	wpAX38Ow==
X-Received: by 2002:ac8:5d09:0:b0:560:7d48:a58b with SMTP id d75a77b69052e-5608f3d4bd3mr434538301cf.4.1798575819875;
        Tue, 29 Dec 2026 12:23:39 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:39 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 05/12] dt-bindings: arm: google: Add the Pixel 9 family
Date: Tue, 29 Dec 2026 15:19:48 -0500
Message-ID: <20261229201955.731569-6-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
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

Document the five Pixel 9 boards that use Google Tensor G4 (GS401). The
bootloader requires an empty ect node, as it does for the gs101 boards.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/arm/google.yaml       | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/google.yaml b/Documentation/devicetree/bindings/arm/google.yaml
index b5977e20f393..080790830e5f 100644
--- a/Documentation/devicetree/bindings/arm/google.yaml
+++ b/Documentation/devicetree/bindings/arm/google.yaml
@@ -13,9 +13,8 @@ description: |
   ARM platforms using SoCs designed by Google branded "Tensor" used in Pixel
   devices.
 
-  Currently upstream this is devices using gs101 SoC which is found in Pixel
-  6, Pixel 6 Pro and Pixel 6a and Laguna SoC canonically referred to as lga
-  found in Pixel 10, Pixel 10 Pro and Pixel 10 Pro XL.
+  The supported SoC families are gs101 (Tensor G1), gs401 (Tensor G4) and
+  lga, also known as Laguna (Tensor G5).
 
 properties:
   $nodename:
@@ -30,6 +29,19 @@ properties:
               - google,gs101-raven
           - const: google,gs101
 
+      # Google Tensor G4 AKA gs401 SoC and boards
+      - description:
+          Google Pixel 9, 9 Pro, 9 Pro XL, 9 Pro Fold, 9a (Tokay, Caiman,
+          Komodo, Comet, Tegu).
+        items:
+          - enum:
+              - google,gs401-caiman
+              - google,gs401-comet
+              - google,gs401-komodo
+              - google,gs401-tegu
+              - google,gs401-tokay
+          - const: google,gs401
+
       # Google Tensor G5 AKA lga (laguna) SoC and boards
       - description:
           Google Pixel 10, 10 Pro, 10 Pro XL (Frankel, Blazer,
@@ -53,7 +65,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: google,gs101
+            enum:
+              - google,gs101
+              - google,gs401
     then:
       required:
         - ect
-- 
2.98.0

