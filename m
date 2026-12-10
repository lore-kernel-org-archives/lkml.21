Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796918407;
	b=Gmr4pvmZ2SfCrcwbKMu7eklAfUIEVEzQJJJQjODoLJAUyqgKvLqcYddR5x9DV6GapYv5
	 eJue2mXZpaAfSWPplhp1k14an3Ds2ABtcaPvW5daiqcME7SsqVDZW/EpqVCdiDKs6BX3n
	 XYmYR7JnFI2uj9vur+A2RmlDJ2mSvcYXD9xwEubfUMDRaXpLapMv/Iy4L/0V5w1qmoB+T
	 DgxGZy4i0qxCpFxJu1D8SylLiLUqvrDwikXIEOau8aE9fPNk4qDUbNbUHIV1/Cz2xvM3U
	 25WjMB4qZwBL5vrbaEro5rJPts5XHVHi5Q/S+DyWLJ6nWotNd7slNd8IRK9K8kLZT+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918407;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M3em/F4uGSu4W+IWZGxUNKVTRDfeK3y+QfJIzTUKiAw=;
	b=ALOcS+V6Ybukn1IJhMz16AIMe3FRgWTTyGSAPBIISKXBMG9rvevh1LenQUockxwZwYxO
	 Zq6RgsWgWZMGvu5XIQ+HaHTzPpCcpwY6zx81IVhHksg5BALoS3+taHZnRNZo5HoSzCBTo
	 woUrkSst8tLrtZVPmWigH8HfcdoksBTn1GP4TmsDynW2VGO3IaecKsbEFiwcQpkvH30MK
	 kIaCZpXfpChvmt8+nilqlnOxiWriNJH4tyssiXXh6cx+XrX+O4hKPhJhTYDBSk1yn8acb
	 rrwl9pcC1su1iCG+BoDbsId2YSgPDc6vvQT5Z4L77iSOC8jsB7oh8LBRX+KTWSvlb2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmjP+LL2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907CC606A32E;
	Thu, 10 Dec 2026 16:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmjP+LL2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796918407;
	b=KDF5kiyvFITL40U8lel9D2kreUEyvVEdm4hAS5ynAOOf7TXi+RHRDAUHfciVUzvrWjxE
	 HK2QLXESXoTrL6IZCs1eJMOt9BymHloQycIVnTq13/O/iEaW64z1MBMYfbXs/PlCmV6St
	 qEPFznhc3rQcBlWGTPTLzeYN74vihQOElZPK4takorwdBxBH0CHYnNpAKVPnk2sRz1fYt
	 N4ZX4NU5N4WjpN+h/Z9WrOVDS/UAfUbxheWmvQtHbZThLKmqswDJrqnOA6fA+3+Ekbqow
	 wSNPRBeB5dthd4UOXS/BwsnmzKJLHXEnDjV4kQqCfaAgunzQrNCC9Wf7fSs+uzeMBNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796918407;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M3em/F4uGSu4W+IWZGxUNKVTRDfeK3y+QfJIzTUKiAw=;
	b=P/wzIi6eSv00lpcpgTU6nNQXzIhE8C8h5HxU12uNzv3+A/n1G0qEzVsrcPMZHBNllC84
	 a15DrsobtgY+twqC53vgbIrLxCjBrLJoN3MQJDjNiWk1evRVjl77mi6l2pLcTv0gzuRT8
	 yOgDsv1qhTY82GckHYv6JWy09r38fp7+x1xCQiwlB6rIikoK7jmwx1erNQC7mqT6O9/yg
	 kXEFnumOSPFGUsLuudRy2taZnxq73jaUVz9pxq297rIyPVanR8YvXCJJNfaSutO0SvTku
	 1larvk3r8DYZNmXesWegHkwhMeNRS/7h7q6HHdlWNAjNuCRpYRgAQPVZ3Yfx+YDkkfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DDCBB1F00A11;
	Thu, 10 Dec 2026 16:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918407;
	bh=M3em/F4uGSu4W+IWZGxUNKVTRDfeK3y+QfJIzTUKiAw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XmjP+LL2iKW+1Al+y4RW+y6H+CKFxF/SRWCdGYaIHGbqbwt15psYMPXJkUxI6ylFe
	 LFysW+HArdS8T71SO5y9Cjn/uDBTCQrR17VoGT6WegbDnMFWe/5McbzGrSao/VpZUo
	 FP5dlx+D95RK/X7wvuGpaLKg9N3gDVtyHOjfxxcpE6PR/eG1H3b+Q2NlBCkz1T3cKr
	 YXCnXxxww+12qANCQ7ULRC29j8Xjv6TiESSvuere+a1xsZrxLmoeCVC67OP0ouE1og
	 0TT66idf2vgBBVZdx6SBIdZQuQnCSLN5xc7kzZgqm3Sw1YYwFnjeYUYR14XiZ5WgU1
	 98SZAeg4M8w0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 64FA75216B;
	Thu, 10 Dec 2026 16:00:05 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 16:00:05 +0000
Subject: [PATCH RFC net-next v3 1/3] dt-bindings: net: mediatek,net: add
 the MT7620 frame engine
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-mt7620-ethernet-rfc-20261208-v3-1-f9325975190a@gmail.com>
References: <20261210-mt7620-ethernet-rfc-20261208-v3-0-f9325975190a@gmail.com>
In-Reply-To: <20261210-mt7620-ethernet-rfc-20261208-v3-0-f9325975190a@gmail.com>
To: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Russell King <linux@armlinux.org.uk>
Cc: devicetree@vger.kernel.org, Ho Jie Feng <hjf3108@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796918404; l=2945;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=6v7BhAQJDkXu/v3k35CglhvpeDgLD4/iWpS7SzylbDI=;
 b=QmB8fsCE7o1MEoCVES/lHXxxjGu2d1zITVwXavlZXPWxRx2+l22Ng/weqHOWUNnqPtkEYZ4tT
 VwMHMMffcPGALgJQ4lVQ6gZPqtrMhPTBm4RvuLYI6IkfgCVEF67rTeL
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

The MT7620A/N frame engine has a single internal MAC in front of the
integrated switch, one FE clock, one FE reset and one interrupt. It has
no ethsys syscon, and its MDIO bus belongs to the switch.

Add the compatible and describe these resources. The single clock and
the single reset are allowed for MT7620 only. The constraints for the
other compatibles are unchanged, and they still require
mediatek,ethsys.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 .../devicetree/bindings/net/mediatek,net.yaml      | 55 ++++++++++++++++++++--
 1 file changed, 52 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 6bbd83c6aaf7..856922178d19 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -19,6 +19,7 @@ properties:
     enum:
       - mediatek,mt2701-eth
       - mediatek,mt7623-eth
+      - mediatek,mt7620-eth
       - mediatek,mt7621-eth
       - mediatek,mt7622-eth
       - mediatek,mt7629-eth
@@ -31,11 +32,11 @@ properties:
     maxItems: 1
 
   clocks:
-    minItems: 2
+    minItems: 1
     maxItems: 24
 
   clock-names:
-    minItems: 2
+    minItems: 1
     maxItems: 24
 
   interrupts:
@@ -58,9 +59,11 @@ properties:
     maxItems: 1
 
   resets:
+    minItems: 1
     maxItems: 3
 
   reset-names:
+    minItems: 1
     items:
       - const: fe
       - const: gmac
@@ -137,6 +140,53 @@ properties:
 
 allOf:
   - $ref: ethernet-controller.yaml#
+  - if:
+      properties:
+        compatible:
+          const: mediatek,mt7620-eth
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          items:
+            - const: fe
+        resets:
+          maxItems: 1
+        reset-names:
+          maxItems: 1
+        interrupts:
+          maxItems: 1
+        interrupt-names:
+          maxItems: 1
+        power-domains: false
+        cci-control-port: false
+        mediatek,ethsys: false
+        mediatek,hifsys: false
+        mediatek,infracfg: false
+        mediatek,sgmiisys: false
+        mediatek,wed: false
+        mediatek,wed-pcie: false
+        mdio-bus: false
+        sram: false
+        mac@1: false
+        mac@2: false
+      required:
+        - resets
+        - reset-names
+        - mac@0
+    else:
+      properties:
+        clocks:
+          minItems: 2
+        clock-names:
+          minItems: 2
+        resets:
+          minItems: 3
+        reset-names:
+          minItems: 3
+      required:
+        - mediatek,ethsys
   - if:
       properties:
         compatible:
@@ -473,7 +523,6 @@ required:
   - interrupts
   - clocks
   - clock-names
-  - mediatek,ethsys
 
 unevaluatedProperties: false
 

-- 
2.53.0


