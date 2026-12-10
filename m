Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906117;
	b=n2Ha0IozXBBY534qD0d1+kdEyZLaalzdbLXwTEdNJ/PK1t8W9jxm02iiwisv5q+Ms+B7
	 lPFr3PBj3a2mJD2F0JVLe7dhEWiAyvovjOST8cxczSsUXllLT+an6wWBuvGB97fSlbywc
	 IF4ih61TfWcagdCpS38W5ZCcSRb1ibqQzeTjlZmznGqgQpixIl06u0OvYNifszqFOmTfX
	 jtfQcFQjRufTTZw205+xBbuX7+elI4CY9QkMqCfg+gAQRItyFq8z3KMW4OY/jB/3LciiQ
	 7ElxHGa1uJa68rvZ97/dQClEOF+6vb/x89i5mAYlQahK+TXbP/1URGK+hHgtSJ28nAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
	b=pHP5tAuGdW0s3wd8sxfqGmjGY2OciNq1fMziUp00d6zUA5MRq5pAUP4eXYOO6hki9tDH
	 sfwLJSV/KOMy2GZdXy+ffHGyPmspXW6nU75wwUW/TtKjVkSGrU4NbqHCvabikDG2dcuWV
	 65OuFsiVnwBsojN6fOM6l/0gIsMaLriE0fWtVbLeN0Bsa9ta7alAXzFfwyVYK46cvqMsS
	 G0YItKsRstWzHFvM022cTPqius0TWJIN39F3L5AFb2ojnHJgXygSiBaz8snGKPsU5M7tY
	 qcYk1FPLHx+4KTzKuLF+XINud3i7KAyS7NIjOgLUpphyl0qEtmubFSTtl33t37qYy7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TycuAUg5;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D920060A262C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D920060A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TycuAUg5
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491846221ffso1951037f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906115; x=1797510915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
        b=TycuAUg5Zc/RPMJJa3OntZzeQRzTtmcqMxqgM1cJ6LCBjEPQohTW8hvNEnloi/hFs8
         XIRC0jasjdqQ8j4cOe3g4FUo/B8mat4+VAYMfQWd0M77Qk+xxUu90ly6C1gAmjoIu73k
         FjCQMd5P8PAcDy4NywWHxuwgzDxa2vR9hWJ89BDlryrfjk7Asu841aHMMbh1Ho6D4EiT
         MKmxZYXITEgqh5l7i4CD5Iki4YgutJKIM5HV9NnrhAHI5hsHI3hxIt+KPTdCzWr0YMBr
         Ad35T0coOnIlzvCyVOuNdMPaqeWNpql8EHKwrxdeYm16FW5sCynVdNLlkFQ2OQKVEXS7
         leZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906115; x=1797510915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
        b=GX5jCpNugQaoQadmavPqBNE2VMZuibqlZjT+6jtw5HKTtIOxBQm8kvNuAT1ezcM+p+
         I3GAn7M4upGc60cXc1Hyv8eNkJ3AAryS4+srF2CPd/+tKlgQg92d4UrO5FyJPCwQqUnS
         V/kVh4qEvC9WQtYqZqSXpSw96ov7IKnUB60idB2XECyjCyUwNQ/L+G2vxC5OSWR4GQyb
         DUCtPsH7oVTXqVbmiW2/XtbiLtwrjXVcWi2DKqJR9L2CGJwwz2QTrtkN1pySI+8U3JBt
         MSsf3q3JCMldKarK3weu8pfQyGFVkkjqc40gqP7m4q5ndV8S8XtGB8FoVw0lLSJScoQr
         9DnQ==
X-Forwarded-Encrypted: i=1; AL+hErHAQx677szXxcZqaoeBJMyWcjimAkP/9WOoSYo71Aq4NNYtLiuczudQ5/SQ2FWYZq5L0MhSPuOy01XaHn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjKSdw56cp1gQBaGJI7N3dnDQrkgyceYI4KCFoEenWX7XGYH2p
	sXpCCw68Rv7K7YykjbxG8zYGWbVmZw+ruPiIkAehl6plOn8TqYyON4JH
X-Gm-Gg: AZFdTZdc18Kk70uPK7zxW90tnyNZT6NKmkraSbpH8UmHgsEVUTZYEjURRzEG0rSJ+zY
	M+ChAl4V9mJfPEl6ExfpJT9ITOiLyzUCqRAUO1D8OgD7ueEdf5V7PsjiQhG684Lb4AozdUSaCm6
	JSdKk/L9ifSJ1o8qYXe2PB7PuytdXoccdl70rVQ1hWvHmMH/FJnoxi4EqwFfku9Ua5Xecip/Q8r
	VBrvhG8mxq7LJBCFBYKjFWq4XTYVBPZg/LtKVOb2GeSHt9gvJ2MtfDoDDkZroQHiNpLGbbpSCfW
	9/LzDm2Xw3AJ/Qim8QOrkhdJGgL0Ph6tH8narMfW5S1wrCDDV0Za0KbaFr1w2lyDneUfl0xKCr+
	/ubbyUhYoVYEakOYy4P3biuKPryRdwC6hXXlTUfVGcmKXQCnPmmLsQx+5WwtxGxHtX90wBigtuI
	VcK7Uy99GJ8fsDACyJNmFymV7CSFYKGvZU+fluTtWwwjqxbil6z4WVFTmQ89Tyq2mr1/IFbE2hy
	/x+ksJhI6lV1Uc63kGnPt70Pp4rFjVtTBmiDmkEPISgdnjswadDorNFSsbta4poFZijfK0JqhAP
	8Dtt+WF6k0NngmedhnMxmuZBAxkIc3z+gZxkQnjtW8/tNySgx22rjtxHbzXOR0t4XPN3loUMus3
	a/W1to2a+FXHVy8f/R5QHMZO1c3SbLTa1DQ==
X-Received: by 2002:a05:6000:2586:b0:4dd:f59c:d5af with SMTP id ffacd0b85a97d-4e04cd878a3mr9913558f8f.48.1796906115067;
        Thu, 10 Dec 2026 04:35:15 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:14 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH RESEND net-next v25 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Thu, 10 Dec 2026 13:34:38 +0100
Message-ID: <20261210123444.1105789-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210123444.1105789-1-ansuelsmth@gmail.com>
References: <20261210123444.1105789-1-ansuelsmth@gmail.com>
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

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..ee75f6acc2a8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10036,6 +10036,15 @@ F:	include/uapi/linux/if_bridge.h
 F:	include/linux/netfilter_bridge/
 F:	net/bridge/
 
+ETHERNET PCS SUBSYSTEM
+M:	Christian Marangi <ansuelsmth@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/networking/pcs.rst
+F:	drivers/net/pcs/pcs.c
+F:	include/linux/pcs/pcs-provider.h
+F:	include/linux/pcs/pcs.h
+
 ETHERNET PHY LIBRARY
 M:	Andrew Lunn <andrew@lunn.ch>
 M:	Heiner Kallweit <hkallweit1@gmail.com>
-- 
2.55.0

