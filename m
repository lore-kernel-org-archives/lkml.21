Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843914;
	b=5q8iSh59OYJrNNFr5eMvz2oul4Gg08p8EqcHVdXYmuyWxU+Auu4td8NSyrRuy8juHqF8
	 96i/751B7zZOyH0WsnJ9Gql8FQi2n47Plx70xMjBZXvq5/ELC0kE3D899gsMNJIUOGDfM
	 I0rvi0boMPgAs/81HLSytzmYC5gOkwjJh0XyAXvktVfqxlPuwrmfv9h9++0JCT7YSkYr8
	 h37TFk8gAJE+FvZVPdW99jP6r2FfKJh49nnZpob4Tw49lpolUHmPTgx9OnXlgeOTiMnSN
	 kA6L5sz85hRdxldgdR/qTirchBw0Ks02/s6tUP7xCjbGMByOveP/rhmjpNDOlF1Y+zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ZYBL2IXkWio5cJHgTC5sZSbBBEKMH6Ii6yg09DLnlmU=;
	b=vS/q07bMbbJ4bZE+t3oZqde6iGqmJFJUilAdtBKPQZgySgWe518mtq/cATrxXQk43Uez
	 raIqjA0qwQrdl9umGjJ6hmmFIYWIgl2nNtq0PXIZGEdF1E56KKJhBc+bBnhjCqEmv/PS4
	 WjO4TuFramEceTWNCK6nMmeQdmMKvY81q6uLCXvftr8enGpBhVKHVtmLGr3OXKXD88nbN
	 UcaV8CubOZAPEd4DKyGJi6dtNs6rb0NnjvhigbPh7yJ52DBlGIYjl6MVmzjLBec5qJDkA
	 Q3fN7gHmbllZGqeeYZDPAkUzNGHxjPku5esDB5pqIipRerggVQMF4cujlQKnV8fCUjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/5PzPhS";
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5CC606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D5CC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/5PzPhS
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso943658e87.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843912; x=1797448712; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZYBL2IXkWio5cJHgTC5sZSbBBEKMH6Ii6yg09DLnlmU=;
        b=s/5PzPhS5J+1YInX4erPQm1guKXOKqNvh8xLxpoEKcQCKsohcBn/8i8bj7fvx8xRDx
         TvezSJLX5Y+piPWMUUH50xhF+G697mamX/FioW/NfVsvBjwmseVzWoXZnhlLxe70Y77x
         nuV+tHrV2Vm826VcrfV55GvBmr16uAl0/ynIu7ymA5yQn12lJHreAvGqlHbqzDJOkpMx
         OjPx4zKjiipShOtn+WtVPdP4zJD+UpFMktXDowOMWnAMyntDIWQ30Gc/LAZtzYmFoZqb
         cJqDI7ix8JYt6BdJk21As8yQwpRmC+r+z2r/jsDKydV/gdGGW6W/sdu+vJnp9eO3mxHK
         Pqvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843912; x=1797448712;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYBL2IXkWio5cJHgTC5sZSbBBEKMH6Ii6yg09DLnlmU=;
        b=YFQTrpaXQRtFbEhGxNlzWfh5shMV4fN9afh7fKBfcAY5TsV+f+GAaPJhO9ApQrnusV
         D1TQQvP0+o+10U1tuHLjQs0/X6kJIlg+8GgEs02uNLoIzNAmlznKFEgoEnHODb6LOOX+
         +2ecsP7AcNTo8FuTGw+UPv1nSOuvWa/2HjjJKHm+TvbHFyA5t6ad7B2QwCdJeYzGN1eG
         X7EpZ79Bor5ngBl0+sdi3o0F3cYj9eX+Dl1XACIyhS8lIjEsweGEKDBetdxww5FpN5kg
         tSnyCZH1JRS/dqAjO+LUBnClVHq/2BnSGZE152q0yZKRmY/c13mzDlUvEp7JzG/YIeCQ
         2jOw==
X-Forwarded-Encrypted: i=1; AL+hErH9fPhrLXTp8xnOPEeolmRZJN4fjG0mu75Fyyc6qCcXvs1/OpTbTagk+NkfCQwkr3Qwdphpa6d45CCE4SQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/qjil3ROE02DMgxeAIOH9osH0R7kaTBQ9zoWshJoD1bMbmr4g
	v7B7uZifbBLy4PA58u2CeeTx7/0eYhP6O9n8+8RSVdF2JXbrT9eytPtF
X-Gm-Gg: AZFdTZc23zLpRX0tYeVuG1myCnLpEJ4J4UY6Guy9qfvhjSwPVbRSKRTTw/vlNoxZmQQ
	h8fDH49AN5LxKdFWstDHVr53yTBOlUs39pdnsn0kBogzzWYdZ+ztPHB/slFVVK2ADoKwVwt+0Pe
	3tfjgeAHE66wPIIm+owCiBKaPnw9IbbGkhcA3l9ecqzStyJbXqGAR1EDhcR/oUvAkLdQFoJbTw+
	iy0FI03SLjZl8KkrWIRgi/WV4Q3mPV+EOnrsnBBD+SKS9Hrk5tONhKxFpkQGAbD/DzNW2VKzTT6
	tyCQLaASxJsC+Pnmjhgysrrwih+wbj1dhMQhNxeCsBzKJKcHvMTzp5I+VKSz7C3ubdeG41ouxiP
	2IkTUpqUZA4aDhRkRBZsxgvKlN0XKH89XWzsqCNkJL9vsi53XLOls4ZspiJQD3psTUlqA1Gug/+
	MuQ0QlPV85wSkEQpeRPxe8OkWiGtz8kecIvyTydJCGONpRdzQJp2kXKuz4lWS/ieOoob/ymtIRF
	OmzPb2uD+NtYJffNgraIErZM7b8OWaDePbW91I0KPzbmrCgFaPmfcTkUbdiDHVPwoUsus3OBZ0I
	pRJFAi6mdYdvPNVBR3Ekdc5JHG544kH8Nd0jPoVcBhLjTaGY9cUSu/g=
X-Received: by 2002:a05:6512:6ca:b0:5bf:b996:d8ee with SMTP id 2adb3069b0e04-5c3b4b7290bmr928641e87.47.1796843912522;
        Wed, 09 Dec 2026 11:18:32 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45e287bsm720460e87.54.2026.12.09.11.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:31 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 01/10] dt-bindings: vendor-prefixes: Add Securifi
Message-ID: <20261209-cs75xx-platform-v10-1-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Securifi Ltd. makes the Almond series of touchscreen Wi-Fi routers.
Add a vendor prefix for it.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..f1f764ddb741 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1499,6 +1499,8 @@ patternProperties:
     description: SDMC Technology Co., Ltd
   "^seagate,.*":
     description: Seagate Technology PLC
+  "^securifi,.*":
+    description: Securifi Ltd.
   "^seeed,.*":
     description: Seeed Technology Co., Ltd
   "^seirobotics,.*":
