Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997534;
	b=xga+ZXc3OEa/tChLkC5QsNR0v1fXSDPOIAz5YZoGdHwwXIB126EsVZbiADOxP6KCcXMO
	 16CkCaL4b/5DL0jyDF7m18azIsrfKZetcmkozJhhCWUHGWQsmZXyq6jyyeIqxUr2gB6Er
	 eU9dMGvajJ7AMEKnJbyVAXHCtVjqti9ej9G/blDrWRRxRoAVbT6F64N/1wxTsv2ycoO/T
	 cyf/DRuNl5R4K5MNUlMjCu+c9CbL1YaCtNrlJFFUte7S3Q03g4R5+gJv1HCQC7OUeBkdd
	 2heDCUvhe/WknsBkYAUfuYARARCGsDwai2I9aYQseVsgajR7gxMVa0/GPMmKj6kM7jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+rQJPCkn9nxI9T9N4XHQUnDmwxg08o2uFo2bcLt2VFc=;
	b=BUnyYm6isxNAzJH1X2QT4vZi4FuXDCeHAVLCJUXlN3mFZQhS1pT93F8QJb2u4midU6mG
	 ORhunKKzp50upALLg4DouSj0sSdp14dsSUTRs4hCqtSZxHTr2YRlvmNVk8v5jNm6HzlHi
	 vyEKVp2ZWef092RiAaGe8auKgdrr+j7wfYXxfn1nNPnW2nRDk4ydDTXLaV7UZKY8BzcZz
	 cKRwOkFaGZDENmb+qRZnYyBERW7z/N57upLarr/B3o89buWIsU3R+RPVxDt2zZ0qApA9G
	 O46eayrKVqOrXHXkktzses71ZUot+D08+butBB+tZg6KLQxzD94y5vhCkjipEIsZV/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmA2k2bu;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCD2606A689
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CCD2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmA2k2bu
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so8465535e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997533; x=1797602333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rQJPCkn9nxI9T9N4XHQUnDmwxg08o2uFo2bcLt2VFc=;
        b=zmA2k2bu8fpj3QA5Pwu+imcrupYRz8b9zO9VFb4k1DB2PmxvzkwlCvn6iXYBrDXBWW
         HS8JU3W1rIYbVUnMJenABLVWcrMRsi0dOSU/ZOdDuThCmYxz33nFvXuj12clo2n/OiBZ
         QESLa7mDE+Ktzqa4jmqD9/DX/wPrOkEJeMTwySm8NskDTfwjnEizMXYn/Vlv1/AI9bM6
         ZLAnhz9MxC55yprJWnq58LMV7RXoI4OJ9uqDGzwuL7nxLAWVbzbfgkWtp5QPaD+nKGDX
         AmMqJ7EbWO5a0y7Mm90cRl7CT/9PsOCAtjji0m2cLKHBN/ne+JvQhrNgYIt88IajQU7o
         t/2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997533; x=1797602333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rQJPCkn9nxI9T9N4XHQUnDmwxg08o2uFo2bcLt2VFc=;
        b=sWxCH4nGcMKBIRCY17bRjWzbgVKIega5GsqlVQEyKG0Pen2DU7yeZx/ih3KnZ9oeRt
         Pus0wmRclGffHCl75hzlkw3ppe7QqkYnefS9SpSV4vHxWdWBZtYPmmJdbF/mLtns50WR
         bv0r24wrkmxkTPjcfa2bFlrvpK81xpJTOrCSe78dsdloZe+HMjYcbR9lN1woS40UM3dM
         PAMaNdx+POx7l7ANBw6pJ7d2UVIcE+nQTKjs4eNrxF1tIbuQaFw1lI5cWxFHOuQ8cY6a
         kL6nvJoAbwevfqON2MdTNKeZCG4Jwmko9thEgAcV4bLhKm/ROIPjY8sj1cGTTV7F3Grm
         4wUg==
X-Forwarded-Encrypted: i=1; AL+hErGoanlczmn+jtgFHhx5q5Bh/1VWaYZ2ksLnp3rD/iu+GVDz8lH1iG+P5Y3IFCc9FdKX9q2JdezZ6j9+uXg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+a5KNuJR3ItDZkxlvpMbsFYCwTzyWRTiMm+5JR3K16qeSVYHw0
	ah4IZ+ZRD2DJtGWMH3dF0hJZlTXKK1MRk0H14t/0is/AQ3Uc5PtVEJOx
X-Gm-Gg: AZFdTZf1n08Ayb+itZ5PMOFB/iV3Np3TytHXNU+5O3B6VM12zZENLTX1DeW7xQ/e6dB
	Au4unDRTL3p6w/jkT76jO6DQ9ai0TEfR+zM5+1+EYyAZXM7VdxtgqQ7h/aojK+Ukkor6xyCYCw2
	HNh4yiK5B+JdXjghzX8CPB4vGfuXDiUw/Rb9gzv9HgF4mGfJEQG/aDxKp4V0yIJdioHfLwM2PNO
	mZX+j2oPS7X2hboV0fSHZwZTC3hEUNwEa7DABg6zqj8MRFr0dEQT7DTwQcgRHkqpgxyzD7fOIbl
	Tzr86Rcpv1DEmCQY/4+0ah9XlawJyxcD6DQtDkstyleLhSqbsra4czMNreyXOX9rxEwi+PnIFcw
	2Ezxy6xk39ybBKdHKXfC8/Ulkwf+78SfCjnRAlFP2oCz7mJvlf0pbp9IVFonpvLiH0jaa0pJgzt
	CYhEWTaO9ZGQgUzySmde9tEia4UZye4Bk6NDqQEavHP6wRD3c0I1JtOSbIrVvIkDglTmawZONWA
	gI9v62vc5VcMprCWnlfeH+xQp6jK4eOWwiahh1P7aLjifb3ukWUnAEznMqauZVR9yvKzgIlATpt
	panxrgk3EIt/azYebhfiAJC8vlmpT17jm2Ab4ao/BpC12Xb8jM4=
X-Received: by 2002:a05:600c:548d:b0:4bb:f744:73d5 with SMTP id 5b1f17b1804b1-4bc27a20102mr51804225e9.18.1796997532854;
        Fri, 11 Dec 2026 05:58:52 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:52 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 7/9] ARM: dts: sigmastar: v7: Move the reboot node
Date: Fri, 11 Dec 2026 14:58:35 +0100
Message-ID: <20261211135837.1216279-8-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

The reboot node is currently inside of soc and that makes
the dt validation stuff complain that it wants some properties
that don't exist for reboot which is just some glue and not
a real device.

Move the node out of soc to fix the warnings.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-v7.dtsi | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi b/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
index 3eeafd8c71212..db661e189eec4 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
@@ -73,6 +73,13 @@ xtal_div2: xtal_div2 {
 		};
 	};
 
+	reboot {
+		compatible = "syscon-reboot";
+		regmap = <&pmsleep>;
+		offset = <0xb8>;
+		mask = <0x79>;
+	};
+
 	soc: soc {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -105,13 +112,6 @@ pmsleep: syscon@1c00 {
 				reg = <0x1c00 0x100>;
 			};
 
-			reboot {
-				compatible = "syscon-reboot";
-				regmap = <&pmsleep>;
-				offset = <0xb8>;
-				mask = <0x79>;
-			};
-
 			rtc@2400 {
 				compatible = "mstar,msc313-rtc";
 				reg = <0x2400 0x40>;
-- 
2.53.0

