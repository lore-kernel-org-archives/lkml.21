Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468518;
	b=kqyGUt8pid1IuvikQmJG9hlFXn0Z3rW9qU6u6NMbmHzKcy25FLEEhl0Zv9OybT5OfO/4
	 Y1yDDz22LU/TVqojZGKvMxt/vxeVJqirIb4tYQtLdHm53xsTF7hgGF/vd1Rd4bvjnrbiJ
	 m9GYPSotBIE+tYpjafqD5QqxG6Kj+yYnbC/knN6Q/DSA1qnCdd3uKrnR4ZmsO/laKLRiO
	 hEjDIVdkIboFVw1R0JpEglXICD5TF+p2GrGu5B7XSjWefVqRmEGeAt+t++uP+Pbc99itO
	 CfKvaSnTz06C/GWLq/p9ZM3GRZI4uz9t1xDpAxIYiqVX7Zv3P0AKGH2el0Mw3arn+uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CK8U/VpLqg8ylk1gfrzhwb4Dp88o6zttnNEf/O0pr6g=;
	b=fzMT/vndn7V9VDjaQ9YO6fdpHi8YiuvOs/CZJL/A++mEMvsSNpJQy5TJu0AOEK0ti7YZ
	 jn3kb116qey3o2jBzaLJN4t8RtaRQ2x6S61OQPYxxDzy0MhEkxhhsflXTuu+laDSikQL4
	 hAe+yEuIsy4+7xdEE+VfqHdRMKIGSnzqJmYGwrUEJ8GkxpEyIDovpBNQ1XSV4vfSFrzHg
	 50GgUWk5bBJMBUXW/ohL7RV3UvPZnEWK+HQS5YFCPKqsPoe+SlDkgW+D1Wkh36XW/EFt5
	 zvMikPUvSapj9JzLqURsDvmkAH/Wt5NoFv9QqgCVg+XMh9al02OKT/hBKMbYuYbe9AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Qr9zMZhY;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD04606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD04606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Qr9zMZhY
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5a4df40fd7so171075966b.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798468516; x=1799073316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CK8U/VpLqg8ylk1gfrzhwb4Dp88o6zttnNEf/O0pr6g=;
        b=Qr9zMZhYV0UDaTRCiuveWL72IeVU9v5uQETI5cSErqy0QOrU9m0knxeGHIyjrlPptW
         tI6rvR6GEDFX9H8gwKt6BYBKTKcZabg8upKjH/cC3M/7iIs3oCi+tvjVs439ORgM/G+r
         cFvw4k0FxO169eVwBQnTNERnomBQXjam9AKLPcCEi2LbrSbPWC45nk+MAZ7gCHLaD9jE
         szi/ThV7bcpI7kXpzZvKoNqZFf8K1MsHUKeYQCc4UHznoU+4J7RBxk6T25dbViS1m9s4
         TF14+0SkvMFEf9i2fT4NMnju2tjh5+evvYTQZg0sWK79cGMUZGs7KAmUA2vw51/3aQRL
         WMJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468516; x=1799073316;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CK8U/VpLqg8ylk1gfrzhwb4Dp88o6zttnNEf/O0pr6g=;
        b=JjQ2bTxfxRIdlbmFUKCAnhMWr8aJB0uHansSFCR6igyxvoPRYEBFIuhUGk4Vp/IH1p
         ggYCYIPv6bmSsgbjWKRr25vuZciskdPuZFatZ92IzGr5jOpYwXDOWz72NZOZoP/81XIU
         Zou3YiqB9ZPzKxGcSxz58qL75aE30zT6x1NruZ+yRN/I+Nu6UpCLnbT/oBCHv0n30bIc
         +roSxWo2plKDxMYFKXD4s+phaLhBsn+viovV9D5SQGFRVr69/w05+uXltI2p8T1Vv4jK
         aTPjr/XPvG3inFIj4cwT4ZcZkwXb3V6TuOZnQefjFfdMXmB82hehLwgoO9XwWpFDAR1/
         N0jw==
X-Forwarded-Encrypted: i=1; AL+hErHpf/QGsEQ971QKgrbIiA2VCHGQKv7BQTSmoS8LXbT5Pcol+RlTMaZ2GuAMhUqeIZlvLHVE+BIujjtLqfo=@vger.kernel.org
X-Gm-Message-State: AB4q+uELivZAy6SAcWyrHiced+lOaY2ymx3EbdP/Xbhv01wGcReL7opq
	AdZdPkzPAgTyfKAZ0567ZlzJTKqV1bRXSptMT9ccKvxKeoBeWqXSfh+V/YihP3MdlQ==
X-Gm-Gg: AZFdTZcLMlyLATYZ8dtYUvGZ8d3DDaXkY2/b4r06OgR4cVtNPcAmNq73ipvYE8SBGLv
	asN80wZI8heQq5fBwfqCqkvTcdaRuJQ9Ac72uKdnGkHN4myUUj8eQU8qgvZJ1hW9gNW/Qzo6I8C
	ALBhvDWat5U5aQ3M81LbPpv0+VF79W8B+ZOAlKyib/8yi8JYNMehYRGqfOQno0TEPsVoa3HRTDd
	jTabJt3wo72Az9y9Dgluf69VUqF2tfdIK0OiAezqMvTW5ka3OJqj3e8NtrZ3dJi4qmDHmzvmNbe
	KC0lSlzQJotrWfH1NSN2QtNF8UWb9PkR1i8NlFESVKXVfgYO90iPSW7jriD7lDyssnkZhCjFc6a
	HOsxsfE4QEwTrx13fh7XNtJ4uQ1LD17lr+ivHQ6fpjKXe+2sAYFy8gIQHbgxewnRzi4LwZgLIc8
	1t9OxGpPf+viAIqxWYRp8fpv6xFrWvTgdizvayl1OTYaEy1LJ5pnrspV3wUvkEObOoDhQSLF++i
	PktGUlfGnVjgScrceGI8YsVLygKF6jeFO8QJaFaxSWw1JyfS45gcIC+SK1HCHVoeVBPs1P0hvGN
	0Y7dkRgWrREPxtRFP0OA1gpMYSxYCgaXgD+i0RFM573yVTv+umXpjE2fYhIg1nG3NW6LkhNqcHq
	ZcG5hJZXuaYHw4/JiJMY0np6O4YBoquDrbKOqZlp3xRxp7sDaKtR0Q6rmYCF/Le7URn3o/wlGMU
	3es1dcURdpFmq7lx143lX7gTSzVcTqBA0yVwCZgEF5GvKV2aUg4L6TkaUn4A/Ped40Y0PnxXOZS
	4lT5ETTko+JPG9BqdGbMknjJbBBfqDEHnntrUTRbZFUIyrtx+QL2X4q/wLTE5O2AxM0pCI4+Mnh
	pFfGon7j5Avvia0Cm4TQchwjDWgqIURJ3yxSWDlRHw2KiS3mIF+LxjAMZDetU8U=
X-Received: by 2002:a17:907:b40c:b0:c50:4a70:b7f5 with SMTP id a640c23a62f3a-c59ea801c67mr1302592566b.17.1798468516505;
        Mon, 28 Dec 2026 06:35:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376e8sm790879266b.58.2026.12.28.06.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:35:16 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Luiz Angelo Daros de Luca <luizluca@gmail.com>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] dt-bindings: net: dsa: realtek: require the mdio node on MDIO switches
Date: Mon, 28 Dec 2026 15:35:14 +0100
Message-ID: <4f7a5e450a6191302547c1118cf10e5a645cb217.1798035621.git.julius@bairaktaris.de>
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

The driver registers the bus of the internal PHYs from the mdio node of the
switch and fails to probe without it ("no MDIO bus node"). Since the commit
below it does this for a switch behind MDIO too, but the binding still
forbids the node there. dtbs_check rejects the Radxa E54C for having it:

  rk3582-radxa-e54c.dtb: ethernet-switch@29 (realtek,rtl8365mb): False
  schema does not allow {'#address-cells': 1, '#size-cells': 0,
  'ethernet-phy@0': [...]

Require the node on both interfaces and add it to the MDIO example.

I found this with dtbs_check on OpenWrt's boards with such a switch. With
the change dtbs_check of the E54C is clean and dt_binding_check passes.

Fixes: bba140a566ed ("net: dsa: realtek: use the same mii bus driver for both interfaces")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---

Notes:
    I used Claude (Anthropic) to help write these patches.

 .../devicetree/bindings/net/dsa/realtek.yaml  | 45 +++++++++++++++++--
 1 file changed, 41 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/realtek.yaml b/Documentation/devicetree/bindings/net/dsa/realtek.yaml
index b7bb60af623ca..70f5d9f051071 100644
--- a/Documentation/devicetree/bindings/net/dsa/realtek.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/realtek.yaml
@@ -150,26 +150,23 @@ then:
     required:
       - mdc-gpios
       - mdio-gpios
-      - mdio
 
   properties:
     mdc-gpios: false
     mdio-gpios: false
-    mdio: false
 
 else:
   required:
     - mdc-gpios
     - mdio-gpios
-    - mdio
 
 required:
   - compatible
+  - mdio
 
     #  - mdc-gpios
     #  - mdio-gpios
     #  - reset-gpios
-    #  - mdio
 
 unevaluatedProperties: false
 
@@ -384,26 +381,31 @@ examples:
                             ethernet-port@0 {
                                     reg = <0>;
                                     label = "lan4";
+                                    phy-handle = <&swphy0>;
                             };
 
                             ethernet-port@1 {
                                     reg = <1>;
                                     label = "lan3";
+                                    phy-handle = <&swphy1>;
                             };
 
                             ethernet-port@2 {
                                     reg = <2>;
                                     label = "lan2";
+                                    phy-handle = <&swphy2>;
                             };
 
                             ethernet-port@3 {
                                     reg = <3>;
                                     label = "lan1";
+                                    phy-handle = <&swphy3>;
                             };
 
                             ethernet-port@4 {
                                     reg = <4>;
                                     label = "wan";
+                                    phy-handle = <&swphy4>;
                             };
 
                             ethernet-port@7 {
@@ -419,5 +421,40 @@ examples:
                                     };
                             };
                     };
+
+                    mdio {
+                            #address-cells = <1>;
+                            #size-cells = <0>;
+
+                            swphy0: ethernet-phy@0 {
+                                    reg = <0>;
+                                    interrupt-parent = <&switch_intc3>;
+                                    interrupts = <0>;
+                            };
+
+                            swphy1: ethernet-phy@1 {
+                                    reg = <1>;
+                                    interrupt-parent = <&switch_intc3>;
+                                    interrupts = <1>;
+                            };
+
+                            swphy2: ethernet-phy@2 {
+                                    reg = <2>;
+                                    interrupt-parent = <&switch_intc3>;
+                                    interrupts = <2>;
+                            };
+
+                            swphy3: ethernet-phy@3 {
+                                    reg = <3>;
+                                    interrupt-parent = <&switch_intc3>;
+                                    interrupts = <3>;
+                            };
+
+                            swphy4: ethernet-phy@4 {
+                                    reg = <4>;
+                                    interrupt-parent = <&switch_intc3>;
+                                    interrupts = <4>;
+                            };
+                    };
             };
       };

base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.53.0

