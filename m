Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888958;
	b=xqyNx3WXV1hq0kEndXIa466WZzMDQHMCnxl2zIZZEgZni/eqDO8ngnY2gRJgBRJpygVQ
	 5/Uzm/WZFBV3IwW0spnwly5FlXtmYJXIWNBabtmFgeAHpdZvYurIzIucuC6HHcjonsV5f
	 v8KdcY+Lm7kMvHVkzPI5i5S2sDU7cq21QL76ZyfHg4otcEBsj+7V+TKPI+dJ5kwzi6u8O
	 ruXpSdNoC44Wkl3zNIVcGC0pC4TC1fPVjkv0lEf29gYPWWihErfXkIHeX99HRQyLa72Qj
	 qbo8woYoEWnG/kQ569XdoANjJgjqg32vE+A8YtAeP4fRenDgZxcgaJsv5AqEKfsXOkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d0hAM78VIOArMLNqKi0c4t8gqUYqbtXGmoXsA2nr01U=;
	b=zz8Hh/1wQmre2z3/NDqlW4/AVLOrDK2yjNUJHjU9uZa51tutLw809WW8qJ+5HBIxyw3i
	 9eZXe2ZnKnN5q2b57+hvSYbxHaN8uRYbYvugJtrx5BhsUfgJL0pfrjE4v0iAxa/lIzpFh
	 5lijsRNQ3LEiR90VOCojUZlOzAhaMdRKxHZZv283B6H/5odIIsGxEYZsiaKO+iyOXfvAh
	 qcmvaUAmSNotkFqU9tm3eybvRNJ5BnpZIushnVpNMLcSshJQxPBkexOgm0Du4+LuusvxU
	 3Vzge0Lgd+IFRXl7l5vM74QaChlfaOO8R3Fif1YVKUyox/UaQvh3NVx4k20bAPXTjoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDKBDO7z;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5267B606A68B
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5267B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDKBDO7z
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so62764925e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 03:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798888957; x=1799493757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0hAM78VIOArMLNqKi0c4t8gqUYqbtXGmoXsA2nr01U=;
        b=cDKBDO7z48epG+HFgErbY6T+PNWxpcodaUFtkdlhmZRN2ElojgqYK9KoCGh5LK3zbq
         4joCapUSXjPGirOpquyeKgdEIAU0O7JMBlihO+akZS4BAoQ3oD9TqvOFrBsHaphKexlx
         mT+7QTEBfXp3z+ABkAou0RKXEteq2JFMxlISY9u2BkSvH9jxe7jQPLf8K/Zb2luJCvOF
         j8N0jg9hZtd5SoYp4YHD33QqeptyYXoU5STn0pwG/oMbMpP4XzKsByebXPVxO6TFLA28
         fVC9wyx9IedrMmCuHva7ZN+pLDEvSMYePka52PBvZ7XdGHRFYwpPTcZX1GS5ODq0qrkP
         e/oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798888957; x=1799493757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d0hAM78VIOArMLNqKi0c4t8gqUYqbtXGmoXsA2nr01U=;
        b=vTe5Ldb13hePLWwJW0Kjxb3BtnzRF4s6+s6ynTLU9ijFVODYjWDnFkqEhDIMUvqkzK
         TJc/mUGz4qYHgCqZsQlohBhfwG3IiYhBxnct4dYNvruKRy0BnNNbc7JyEKLyh8WUht3y
         UaBNwa6DkPObaAtr6z3CeAH/KW8IoAeg05/mKaMNIQKjpk3T34n1is2PbMvD+Ytqk1zM
         SaNOpbz0iNcgjP/Pvx0wbO3MvwN7Hq1xEvXPWcVDGgy/l15awg7EOJZ+djLSEnzLnA5Y
         JvSqVP7cD5jyWqRgbrrG1aRyEoetbVJ/brxfnaUS5ciHPl7HoKnEmsJTZSGiXEDAraqW
         S08w==
X-Forwarded-Encrypted: i=1; AL+hErHpv11EFWiMKtHVBuc7qlok7cy8GaSMtdPsxEr8BHXg7d1nird4eq1jmSnW43uMxaPeMoFeBgYz6V0hUME=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbaSbKkRGJ5P1/AZEvv/rexhoWiXWO3w6YI8TdEcoEpWGHLXP9
	ucLWYMbK+pLmL/9h+VhLakrO8Z5s77Kkj23kwt/1FPgkY265V7hQoy8K
X-Gm-Gg: AZFdTZf4pBwZlOhr9ItaRCbYFD5mMpcl+qctO4EyPzT+YfQ4TgcSdFbjZjFEztnumyJ
	NuUm16rVCJZvym+yJMaoGZ8yzI17j2b379CUKUJmGIQbTXYXigq0590qL/OH8QjsHULeyqVQ9GY
	a46vNlA/sro/UZznk9ChJbUtdpajAYWB0fato8z/BL7CVJlQYBpCjW+2jSehahorIJ++W0SlWSu
	0XpmfkEF8UKDUGbtqByzGkg0wX37qUNHGVY3iqZZjDEq1awNa5U9+xe0T6gYxo5GJpRNX8cVVw4
	1bxAcXFlGWufOT7xjxdceSHd8hoMb2DIQyHAl5NgD04a+FQ3zGuAgKBGCzxDHqTJ7/wr142oi/q
	Z97Mytg9OpVSX+h17CReT66/paBBEqPv9wYIFqdq5/KKA+evd3sKAXQlLMtO0KxBA2eCStU/iIB
	HQ27nhl2EuO1B3BGSnrvHXBJHowmaWzZEM2tNDl+C2sw4x7HXwquLqU8lahklKevhCwUImeiKyv
	xYBjlyFYYnc4xqw+ttmC/+GQHJV4u7MQxT/A53dxciTkuSjsQE4KLvHkuMyV9/OoRSHpVy3CSK7
	54CnsEZ9GiTCJey0Ru7KQqQJPAINTYUMiIl2A1Sv9wYA
X-Received: by 2002:a05:600c:8b17:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bdcf88fadamr566435435e9.4.1798888956598;
        Sat, 02 Jan 2027 03:22:36 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1350394675e9.2.2027.01.02.03.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:22:36 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Junjie Cao <junjie.cao@linux.dev>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abel Vesa <abelvesa@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: display: panel: novatek,nt36532: Add Xiaomi Pad 6 panel
Date: Sat,  2 Jan 2027 11:22:19 +0000
Message-ID: <20270102112221.5509-2-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102112221.5509-1-illania22@gmail.com>
References: <20270102112221.5509-1-illania22@gmail.com>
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

Add the xiaomi,pipa-nt36532 compatible for the Xiaomi Pad 6 panel. The
panel uses an NT36532 controller and requires two additional 1.3 V analog
supplies, dvddbuck and dvddldo, besides vddio.

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 .../bindings/display/panel/novatek,nt36532.yaml  | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml
index c1ab793dd..4e56707e2 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml
@@ -14,12 +14,22 @@ description: |
 
 allOf:
   - $ref: panel-common-dual.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: xiaomi,pipa-nt36532
+    then:
+      required:
+        - dvddbuck-supply
+        - dvddldo-supply
 
 properties:
   compatible:
     items:
       - enum:
           - csot,ppc100hb1-1
+          - xiaomi,pipa-nt36532
       - const: novatek,nt36532
 
   reg:
@@ -32,6 +42,12 @@ properties:
   vddio-supply:
     description: regulator that supplies the I/O voltage
 
+  dvddbuck-supply:
+    description: regulator that supplies the 1.3V analogue buck rail
+
+  dvddldo-supply:
+    description: regulator that supplies the 1.3V analogue LDO rail
+
   ports: true
 
 required:
-- 
2.98.0

