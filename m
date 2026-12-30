Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619062;
	b=IpE7UvZcRpxtjFyUsI74v+jm/i03LcQgmLqDHOBsiucoipWiF3IdV9eBTojXt8AJGRi+
	 j7jO+fjJhi1K7lH3kAzREQ7RlsWqbdG5EpQJ7gixAM8iZe5flA0AicXa8zv57xgBJTgD+
	 DxCy4EfV1C1213FzkxEFHZdu61BtRLhoFloGorovFueOVaJfPvAiER1qqAarI09w8WOMR
	 LkwrtzuyNfTQ/YmLLeLql39xZt4LcU/MIC+SZ5vyTVk8VP43FaXx6AVf8YIB/w47L389r
	 VHPEdUJlT2Tj+3vYRF+N16ZhZgM7uEzcS0lED96AFOFwqr62yLNgofLFkmOeY4xu9lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TiZUb+9gSaPwDVofYUIfWhSTqoRFYBM/g0lkI9VBdys=;
	b=ifMthnHQFrcQjhPakkAgS1d2mQyuy1V70asxsTeVywZ84b4DvQ/+krhmRX//pvL5JziX
	 rWLAhfZauGoJ0MMMWBi+sjCCGASFUrGqozNcZuWX2pkFEgZoz2LiyBFjlmocg3QPSuIvR
	 SPNVPUK51XnUe6pbtr2QMDmGa+1L/ga9zPsqUPCmbGVzsj7aZXtYYfK0FwkmV7xKGnVVK
	 fqfPLNYF5uxdfGp3qWE6uLY/HhLfFuaU1I+ckxmdnY+0SaESK/evkkScaXxRvcAUxGvR3
	 Gst5TxZemHy9k7sJ7org5CCIZwV38yByWgjuh4LXwsqnaLoI8/ndhAqpItZzgEyceWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fbX1/8H6";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A85606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A85606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbX1/8H6
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so38144355ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619061; x=1799223861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TiZUb+9gSaPwDVofYUIfWhSTqoRFYBM/g0lkI9VBdys=;
        b=fbX1/8H66Uzhm3XjlxN8gfCcjNLdAa/s1xgKeahlJuV3ZZzEyTG56TveTxeXajXpma
         UCzZTP44RJv+yMkmELCO4gDk2MfZPJGJ5cdvuvE7l+QeQSprn4t5r9LXSFaoFRmIebFf
         B7P6NaNpA+WFoZsKLnXT8UoYrRkLzUDjURmLVwI+ukg6RoTtwUyx80+7QxkRWdjKK7I1
         gBVc99ROX4S/MepNm+JPIuHpcZwziybmJA2NESrculWiSP94yEd8AsdvxeURSSp0ZM3U
         GZAjatYAOhFGdDhMCzx/LasLMsnNLN44SRFSuv+Oq8CdN21b1qz/ZuCsPIcu0cbh1RGm
         eCWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619061; x=1799223861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TiZUb+9gSaPwDVofYUIfWhSTqoRFYBM/g0lkI9VBdys=;
        b=X7FN5wnKuzicAEue9qGqZqc5rMpksnR4cNZV59ZB6dt2Ni36jNHoKX7+RIxUFy0BHF
         zIFQyewxfJjZ0A5CcB3N0Ihav/wel2H/EcNobU2DP/s48CVYsLqheoa/EbP61EORbHrA
         NvHe0fYbiRkIP+ohykUNy0TNoBqRacukPA4LOUs5d6LVuFEB7LVYc6Sgoze9hzz+UVja
         dQLxDWjLeHzWZqW6rcc+HK8EVmHJMJ/TFA2UzbrjJ84ZT8uDe1yLkBhElmke0ZvGeh66
         3g0XEwfXd1mr4FBbaqWJL9R5hk6mEMExMuN8TvOMNhb8Mgmg6HdnYtPWBenefMWbpMQy
         xuyw==
X-Forwarded-Encrypted: i=1; AL+hErFwCi74NvdufMObYdeHpeC6ZLraMKvgBgV9kt6NKT/Mb1H0YxO3z4CyQW9MVf9psfmEJWqftTBBUVF4acA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYsgfRd7Bw/uCUk82LWFTRmFqb+ENh3M5VM1g8kOgsWI31mBZz
	HOloAGv0ztfJxTx7fME+n7SVrZv/et0c6OTeBeHOes4+m4RBabsV6ve5
X-Gm-Gg: AZFdTZd/LK5qIi270IURFqpS7ZvPNKEL1KATEfxmY4jMeHQVYoTMbaUDf+F5y+NmT3s
	2ZYH50aVFFVqV5dV4JpZuFUIlMQAr3RmGmTGOO+deJuZ4ZHnwkfuomSuuTzvmBCkJQ8I9p23uUf
	PYg/sDTPk52EdBJJ+SYdWyGcHJ0gja8wbw3hLGDYZk8R+Urguqb6LWgvJdgQgPfZBhBtUOHULdb
	5WgvKIdmiLi0i1YFKQUvwbe9PLu2RQoexutICHT2HT3JxOr/EWa/XTIG/4bvt1LbKA2zusbaqgP
	F7KMtcvcBGMjXRAEA0DlY5m/WDklSSFAlKzvwmDBtjRNxCoAmstGBxMcHOLdT4jfwdHCnlfw6es
	Z84S7A0xx+EhkqHrg5CVBtbPCUamPIZZhpcHf3JKM0h2pp7wOyrRCRu7RTJrmuRF4FQ+hPhK9Ap
	5uuxEX+IaLb00ksuTAUVjeYjqaWEAIGUJYdrBwsymITZOtSCle8KAxg2Lf0NGeYhbk+Kj2ORE/a
	F+B1A9Il74QvSJyEEq3/VLklRTNkn7TZu0WCyl6tRd+K6KfqF5fxdAlmmJCu/w6wVBOsmQvUpjV
	aQ9an0gUXspMoPs/5I9eZdkUab22IEmGNyFU2wINU3P6v9xk7tohN84HssYGrtaDm4xY0JukF4X
	SVmys8WPSQLCFlp2fOAFoSw==
X-Received: by 2002:a17:902:ec81:b0:2f7:5b57:b34e with SMTP id d9443c01a7336-2f77225aca7mr149012945ad.33.1798619060794;
        Wed, 30 Dec 2026 00:24:20 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:20 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 01/12] dt-bindings: iio: accel: bosch,bmi088: fix interrupt trigger type
Date: Wed, 30 Dec 2026 16:23:22 +0800
Message-ID: <20261230082334.1664618-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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

The BMI088 accelerometer sets the interrupt pin polarity via the LVL
bit in INT1_IO_CONF and INT2_IO_CONF.  An active-high output produces a
rising edge on the host side and an active-low output produces a
falling edge, so the interrupt is edge-triggered; the Bosch
BST-MIS-AN006 application note also recommends edge-triggered
interrupts on the host MCU.

The binding described the interrupts as level-triggered and used
IRQ_TYPE_LEVEL_LOW in the example, which does not match the hardware
behavior.  Update the interrupt description and example to
edge-triggered interrupts, and document that without interrupt-names
the first interrupt is assumed to be INT1 and the second INT2.  There
are no in-tree users of this binding.

Fixes: 14aae60174db ("dt-bindings: iio: accel: Add bmi088 accelerometer bindings")
Link: https://www.bosch-sensortec.com/media/boschsensortec/downloads/application_notes_1/bst-mis-an006.pdf
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/iio/accel/bosch,bmi088.yaml        | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml b/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
index 3cb82576d758..13f6e3a08073 100644
--- a/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
+++ b/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
@@ -32,8 +32,11 @@ properties:
     minItems: 1
     maxItems: 2
     description: |
-      Type should be either IRQ_TYPE_LEVEL_HIGH or IRQ_TYPE_LEVEL_LOW.
+      Should be configured with type IRQ_TYPE_EDGE_RISING or
+      IRQ_TYPE_EDGE_FALLING.
       Two configurable interrupt lines exist.
+      Without interrupt-names, the first interrupt is assumed to be INT1
+      and the second (if present) INT2.
 
   interrupt-names:
     description: Specify which interrupt line is in use.
@@ -64,7 +67,7 @@ examples:
         reg = <1>;
         spi-max-frequency = <10000000>;
         interrupt-parent = <&gpio6>;
-        interrupts = <19 IRQ_TYPE_LEVEL_LOW>;
+        interrupts = <19 IRQ_TYPE_EDGE_RISING>;
         interrupt-names = "INT2";
       };
     };
-- 
2.56.1

