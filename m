Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620376;
	b=Qpoe61KJW7WoYJPwZPyqxDJKthPJGJUo8yPBYCrrSkEnREpy0ziZ6PHZJO+eCdVw3L29
	 QZ6e1e+LNjLtttJ6vdRAEbojN73EOxeltCV22yx+mHoC0D8EktUzDO/1y22QVkTrupWIW
	 rr8aNu8MiagheB4hR4Io3BfZQuK/rfLhgzJAZtTFhEJBh8r2rVgfFQ6GioU+z5URuX+dF
	 sqwTg6tHlgDnmZweNboSE/RpohzBu/ed+qRq1c5LSRCWe/iRjPQXTCuq9cF33K6bTHKiC
	 Lhf5d0U7V/Ag2q1ZfTyviAqnK3Mwc+pSZ4a3b3LX8brySAdvdgyvPbIBWQRzfA/WBMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620376;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IN0XLpWz/d89dm5SZvVfbqenjzubuqnHcXDomuU2UNE=;
	b=XRRLpD7+v0i9JCu0ezHcL52Kx9DYcHDzDvQmKxUxN6zciKofbYoSCS2jU9VeElQRVZRN
	 +RMt0GAYdqhRbG/9QXj93CUWqQ3vPAYZ4FwTcBt+FA1kxR6HJPstPzt17nDvyixHbs7eQ
	 Pu3I6eUpHc1p9lqzQs7zjMZ1pfHmTnaQ+w17aOfHAXXmZBe7UkWc5CCAxQiM5KUgxBZSq
	 FJTFbvylrp+p8J8ZbAdfRMdPJzn/jNVicU+w/JVi+UV1hBssN6yMcgT8rHUPf7gyPI+xN
	 YMv0tqCVAzrkZxQnYaH+J5ZTWya84MHGv6r4ep8BhP5l5Fr1UaVrP8q1tCC67vadqMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A48C606A69C;
	Wed, 30 Dec 2026 08:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A48C606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 76AD2200C7;
	Wed, 30 Dec 2026 08:46:06 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	ChiYuan Huang <cy_huang@richtek.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	ChiaEn Wu <chiaen_wu@richtek.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 1/2] dt-bindings: mfd: mediatek: Make the MT6370 indicator optional
Date: Wed, 30 Dec 2026 10:44:38 +0200
Message-ID: <393d7461b7cdc2d3d85d5c48e870bc937ab79643.1798619643.git.erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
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

The Volla Phone and Volla Phone X use the MT6370 flashlight outputs
but have no LEDs connected to the indicator outputs. Requiring an
indicator node makes both device trees fail validation.

Allow boards to omit the indicator node. Keep the existing constraints
on the node when present and leave the flashlight requirement intact.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/mfd/mediatek,mt6370.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/mediatek,mt6370.yaml b/Documentation/devicetree/bindings/mfd/mediatek,mt6370.yaml
index c9574b243046..abd498876f14 100644
--- a/Documentation/devicetree/bindings/mfd/mediatek,mt6370.yaml
+++ b/Documentation/devicetree/bindings/mfd/mediatek,mt6370.yaml
@@ -104,7 +104,6 @@ required:
   - regulators
   - adc
   - backlight
-  - indicator
   - tcpc
   - charger
   - flashlight
