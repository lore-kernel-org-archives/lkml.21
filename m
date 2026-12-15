Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374344;
	b=IVNaDT6Gv3uKOTrkv+kthM8XtCBfvFRlId8Z/wzNYTeyj2HD8R209Qx1pkE+YfWLe+hl
	 jvxs7Ci14jB65aUINE86/9mOvnhTM40H9BdgqK1YyhhncYziC4230OjQlkgy8/FzP9Ioz
	 Opz6ZasrbjiNjEGg3W8NRDKlDUIbi8VjYs8HbdWH5qf9OIW6HbCZt9yRaHJ0RMYhNhUn7
	 Y8ug6knSogIActrs/Aw4hk99x9FZhbejKTssGy4Ne5v/B2kr6R/7l243jJuBxu7sGQBwt
	 mOGZ3lUXFeai1xWAcEPeZOD1fCMf0qkX2OCGl3xhFyt2iPjPbd/vuhuvik2xeOBTU1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
	b=HhKQo4A55+sZBywSUskXsnzqONBwW+QsmXwlIUGkLH1GgfI1PbpQSByuYrZs7zQkDukq
	 dMb95QRqPwNE5b0KEanFHuNZbr/u/5ttoE3EcwR9ATnuBDTViabi0A73eXXitIj1SarZb
	 enVvpqrC02zX/4h99RDP/Kw1rfX9ojsap2hr4Oku0LOGc3oQtGv1Z6JeF/ExmGAklA1gn
	 BKgGUtuvQC9BJ5zniZ0lVF0pMZHnh6BmPeRMKtJzDArsYM+3wIfdlrTU1kwOaFYlxUoph
	 ryu+Boxv3tzh2AhkDaE2nKs+9+AzwE76gOoFuYOt0J0yYWDwfTd/tSePKnpwVqC+yJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQFFsZZT;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E201F606A686
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E201F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQFFsZZT
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so13254235e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:39:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374342; x=1797979142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=tQFFsZZTY3aYr4/MkRqYKsYZzjI8pijOIiRNDe10bTI4ronTpm2aZc+xZVlupoPPOa
         fliMiJqzjrh9npoS8jxt1fZS3NIsrHaybNAqXXgWkmaGBjTYmR8g4tu3VUvYcka7hLCg
         Ey4WH5npZfFgMBeNdnHEd6Ipeh5TeCTRt+WyJ/KYj1r8PShX04/dKfshn52s+bqsOKv3
         8u2rDYRIcsnL7TjHfvot1grftweRWMN/8yAyRADE0rONX7JL2X13ZNKZCQb4Uu7zZr9/
         X5pbK2X/yqNAhdiTx1cD1fHC2mxQEn62oSySoI5DeSNVgY7oqo6xGHG+qpOFOI7tSjsi
         9G6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374342; x=1797979142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=nETJUinDow5/mVEJVPWSfMEnha8FL56WAEhgCcahE3BmZutBNIh0wthPjrj++b9+ZR
         bcDywNXWW3hYKzEqXfWQqfOjcImMY6rShz7J8LGbGeAPhN9Inar4RSWUT4pIOeVQv4hB
         8C3rZNVPLIXMFLPRjqxWce36LD7VZpPG7LvyTqbboM1wl2GA3S93laoVi0QU9o4t0eon
         CwhDSouC+zyeMWV7BUmM2CiAh7auKGmjLNWou69UU24FIhE24AmeOxB4HvcydNEPyiuu
         iowcdb573wnnEDad7OetDyWFUNS/jbtXFPp5WrD7+wVDNvZMCbRGcGMdcq86ydSuSJEY
         YOHA==
X-Forwarded-Encrypted: i=1; AL+hErFoAGLD0cP8vH8205Ln6SDKGksNrpOj/EbVc3chVFY+ll4Q42veGossVhNRS0TnStfPI8y31F2BRZEWFVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwyGtPoehgJe2SJ6s1erxDGK24c0uEDW3nkCL1OhRap7P0N7HT
	4ptVu8nfv0+ihf+6yf/tFwh73s/ek0hNc835Z4yw/O0+IzVniYUAtbYc
X-Gm-Gg: AZFdTZfVl4t8TjAWESIT8kZ0VbRVT+zaDm2vDUwcy+Kt1p73g9AOjvVFLgut3+q5/YC
	mS5aQCVLbNsx57jgwpcAeqSr8Uhc8e/h1DH9PEl4hExl8+xWex75uvMurZRHaZ/nD7t4B7mfZPt
	YYyHJP2lLdSdAPqqqFzf0A656t5uMnmvynZRqg/GQEnfhtgdq+FluTE2W7onRD9MN8u0zXptl/H
	OwQEZRCaECTKxxyhy3pCfjHIZ2eKOBVQGrvfxWlrBUEKw5OieTCiKKH6cHkN2sDvx+7VDdQ3ay7
	dtGTVuqP4uA3WYAs+Uq21xCqygm3FV1A3L/6BoWbDL921prg7pyHQ3pmGKyMp2Jl1+WjUSOejqO
	MX5sAQ4J0N0RNxibUVlhArCuRtKr4rQYC/kOaVZtnftgCRnCF46OTXq9lu/dJqLdzTCvdmUdZiv
	17iBvYp+DoLQxziTKsqYXnlaatr7fT628w8hUaL/k9Ire81P1kipzHvJh5km5B7iDJ2cKMH1evc
	W8akWDEaADwt7Ao+ziNbXJXE1ST2ME28iA7MM1+lE+LW7fFIdPaJlT25OdA3rHfe8Cz359jMBUY
	r4OOg4jRhz50gAsQD9YKI3ZguLp1caadYPxelDMnZ/uCN2RN
X-Received: by 2002:a05:600c:1390:b0:4bd:8de7:2121 with SMTP id 5b1f17b1804b1-4bd936cbeb4mr6556085e9.30.1797374342281;
        Tue, 15 Dec 2026 14:39:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm83803215e9.11.2026.12.15.14.39.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:01 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-pm@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 2/3] dt-bindings: power: brcm,bcm-pmb: Add BCM47622
Date: Tue, 15 Dec 2026 23:38:55 +0100
Message-ID: <20261215223856.177803-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223856.177803-1-wafgo01@gmail.com>
References: <20261215223856.177803-1-wafgo01@gmail.com>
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

The BCM47622 has a PMB controller with a different access path.
Add its compatible and IDs for the two WLAN power domains.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/power/brcm,bcm-pmb.yaml       | 11 +++++++++++
 include/dt-bindings/soc/bcm-pmb.h                     |  2 ++
 2 files changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml b/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
index f8e7ddbd2705..25bf6dc2631f 100644
--- a/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
+++ b/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
@@ -16,6 +16,7 @@ properties:
   compatible:
     enum:
       - brcm,bcm4908-pmb
+      - brcm,bcm47622-pmb
       - brcm,bcm63138-pmb
 
   reg:
@@ -34,6 +35,16 @@ required:
   - reg
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: brcm,bcm47622-pmb
+    then:
+      properties:
+        big-endian: false
+
 additionalProperties: false
 
 examples:
diff --git a/include/dt-bindings/soc/bcm-pmb.h b/include/dt-bindings/soc/bcm-pmb.h
index 385884468007..dc21b84f89bf 100644
--- a/include/dt-bindings/soc/bcm-pmb.h
+++ b/include/dt-bindings/soc/bcm-pmb.h
@@ -8,5 +8,7 @@
 #define BCM_PMB_PCIE2				0x03
 #define BCM_PMB_HOST_USB			0x04
 #define BCM_PMB_SATA				0x05
+#define BCM_PMB_WLAN0				0x06
+#define BCM_PMB_WLAN1				0x07
 
 #endif
-- 
2.56.1

