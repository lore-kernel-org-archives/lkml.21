Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161114;
	b=WwP6aSJCeYZ99YqWnMgqbuOmBOJcnYRWKzOl2HrMTW3TNmdpy6L91ZpldT96rSO7yDmO
	 ZqK+kDOuJxCIx9zxEvlAAdVtFuwXP1n70dU9YOtLh70RBJ3QPbtK7PG7zB3SdxlBgYZEB
	 b/ipbHGJKHfhYMADxRBYAHFoGIWsEAtXc2oGFbRVpByvtJNcMFNTDbgJlKqFs4bKmvn1b
	 WzYAmDs/fuY7u3noW5aLTXsXNW+z5AaG8pT9NGqer3PLkVQLxMAsCbIH9PNwt463sxrzX
	 RUGZ+mg+AawOsyEbHPuYyZ4DxDsjafbtskhvnoKmR4fjV16uL12ed01eMLVSMIOFEkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161114;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
	b=rcOPWZicRiEOl/pVjr+vfvQmkCz376spioqioe2hetELB0SaknUFroZJKQUAPGq9A0IL
	 GK4mLWSRK/b0peb3QMTysU2IwYRcdylrFK4ErmEyWbHcTBj6wElO4FSTwx0MsyAseAzxG
	 L9pi2e/zGZAMTANj4CrUwUK1q77Hh+df6w/QMBsgSRctGmy4wt4z56Ibx0S6yBA2uhbrv
	 7w0cSO8l73QfX9Xwwgz4EtQF5To85/yRlEl5QlJcYYqkEWwIGVuSohbANfH3/AYJi5TUA
	 VVNroAVMd/yzrkkcQJ612lJPROA9/awF4G+W1EGv09buZri2Wi19KibMgQZr/FvT7Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF647606A339
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF647606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1808302f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:25:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161112; x=1797765912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
        b=Yw2EeW+hxYsWVAiiV3yVKQiBvugC4lmyd+DWsS5IsMEddcC9JzlLRyDEO1AWJ4A00J
         LN+1NlCyvaevjDTiAvMRXl9IYCVoRQJOooFfAdfpWvBjXZECf67xtIouVKrGBTyTGPj+
         h4S4WipdbJ27xbE5fLY9R+GAMzjfZUsoZUbdmUXauN0cQKzxa/P8juNvYlBErrZtlARt
         vADTRC17Hmvg+Oy1Fh+LaXnO+Gii2tXVmV1h92hvDSiPB1zRF8ae8mAgGRUzM45wkn2r
         sYn/MEG234Bc7w2cQzN2aScUjxwo7JtoxqhHOjwsmmv6LNAYKJCTbAxQW+etqVB84x6t
         ri0A==
X-Forwarded-Encrypted: i=1; AL+hErFQPZRW0Y0QUcI3vh5Mvaew2/NBa8szDodYfwdUGILvoGWjCn3WsH7GlhfVJCtoUeBO7xrgONciI4Hd02E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqdUlwzzXNf4zBp0gpupOqwF9xPsQwn3LwtqltkUUetuRSKqog
	1xUQaqCtMJH1+1TMYH9JCapgJjIsgJmyMVmEB4prZtHqdbLPfjP6ctsy
X-Gm-Gg: AZFdTZcqARbB4+Ma/k69JgtzfTksz9mDbzU70hNJVHGy/eRmzMh01gy8YXXIb74Er7h
	jPXunKMjT+joIlP91ehlYggBLlrdfVChGn27asNAe8wM1YmmNk50yunbL0cqIXizrbNhAeFofku
	J8V5p0HmUYRu6Pyw8Aomy4hrg2WJ9zV7MwOW3dCltfJ0a4P0GNnKgNk0bsEz8KlHtrrm+osCK7y
	UI2thU8uQ9AwCBpJTWz1jxag8kg52kOGgieEEzpj8i8hJGdBsBcng8NFec8VruexI6pXLdZFpt+
	S/sCiD06BqnM6hC/XCQhakQ1PRvlm+DO2oUWlxk3Pv0UrKHc2sR0Quq/b8hj8wUfRbSBCJ529GL
	ynsHIs6bR80pR8CDafqIewdUahz3sxyRhZZJBpd0MK1ym85NJfINVS2DVCUh2kZ+t1oy98Tg0LP
	yw+OIoWOcZ0n9uSxirsRfsjfO8I/0xKRCmYSntUZ+ERXUfvy1u7dbqk0zNgrQLTLTijnh3rrGuh
	rlAzjNm3G6qDozXdzfdAa5yzZZVmkfwZhGq4uYwJX0YxDr9Fe73H4jkrEwOzKMLSZ7K6RkTWzk1
	VLNjfA3r/6o6siwEmm5CXHGRLm1JQ+Bx5ncGsPmybszLSjjl8dBC9az6a9jcmKehFe4DyrWmplR
	vYpfCN/9MPLKQysxjKqApVQ5z
X-Received: by 2002:a05:6000:2006:b0:48e:6419:ddf2 with SMTP id ffacd0b85a97d-4e5582402bcmr5342098f8f.17.1797161112129;
        Sun, 13 Dec 2026 03:25:12 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:11 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 01/10] dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
Date: Sun, 13 Dec 2026 11:25:00 +0000
Message-ID: <20261213112510.961141-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

The Amlogic T7 carries the G12A USB 2 PHY with different tuning values,
so it needs its own compatible.

On the T7 each port also has a small block of control registers that
take the port out of reset and select host mode. They are per port and
sit outside the PHY register range, so the T7 PHY takes them as a second
register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,g12a-usb2-phy.yaml   | 53 ++++++++++++++-----
 1 file changed, 40 insertions(+), 13 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
index 54058d2e6053..d80821ab8eab 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
@@ -16,9 +16,13 @@ properties:
       - amlogic,g12a-usb2-phy
       - amlogic,a1-usb2-phy
       - amlogic,s4-usb2-phy
+      - amlogic,t7-usb2-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: port control registers
 
   clocks:
     maxItems: 1
@@ -54,18 +58,31 @@ required:
   - reset-names
   - "#phy-cells"
 
-if:
-  properties:
-    compatible:
-      enum:
-        - amlogic,meson-a1-usb-ctrl
-
-then:
-  properties:
-    power-domains:
-      maxItems: 1
-  required:
-    - power-domains
+allOf:
+  - if:
+      properties:
+        compatible:
+          enum:
+            - amlogic,meson-a1-usb-ctrl
+    then:
+      properties:
+        power-domains:
+          maxItems: 1
+      required:
+        - power-domains
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb2-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
 
 additionalProperties: false
 
@@ -80,3 +97,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <0>;
     };
+  - |
+    phy@3c000 {
+          compatible = "amlogic,t7-usb2-phy";
+          reg = <0x3c000 0x2000>, <0x3a000 0x20>;
+          clocks = <&xtal>;
+          clock-names = "xtal";
+          resets = <&phy_reset>;
+          reset-names = "phy";
+          #phy-cells = <0>;
+    };
-- 
2.56.1

