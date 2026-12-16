Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458744;
	b=42v2AkBc2m27AUWy1Ea/pxq6AaISEcePaG/XnbQuyDWCyeiXtmiZFG+vWgR5lIvP588n
	 XThlBUjcRuPF3W5va0rexINTpkQd2PpikJgV8NChbLUF4f3FneS3fhpXHS9uZVXtm5z8r
	 xcYMDcs2nh+weIOAjRfX2ocxbc9hdHkzkPH6JR6WNEjaaL3ngk6gyoptK/eO1YG98Vpmx
	 QxMWROnCh0I2/DSOxA5WCKqQMdanbOcl5TV6Tame7vFOGN3EMk5vVH/kDJFi83z2bxK03
	 1AzAIdSe/ZGkWc8fB1TUkP4G0L3wVqvTfqfTkgZnpHmmdiur/dqVF/GFSqO9idF5Xkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4bYdZc2m44gUs+SHL1nDCwT6MFrysFssCX5wA16n6AY=;
	b=ocOh4S9r+gDO+MfBsClKnvvCQO5AaXEFPsbv6SjOCkPiqwkExLgIgLG6LcVLYC+WlBbM
	 B+Vh2tcNL0Z33ZSuVRMTNdFbhdhQMXJKPln0K/IoM365MrNfNGOFboatJyzTqb5VeGbRQ
	 SLu5Xs4gb1XZJ8ZymgkAwliYc/5aGq2iH012lF2Aj9t86oW0DVc7iob3pmIotE0swa5qg
	 fi5X7/D56Zv2G+l+3yWtNVEIvtW2nHmvJJ7JNXR/mr6szIVckH32rJVt3FLp9E2IwxVBE
	 G2wrecy225FDbSkvZr5YvK947TufXA6ivJdfGleu3+YA3hsUQObS+ugOWJnzFPVgXZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0iRdQimO;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24557606A332
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24557606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0iRdQimO
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c527383d51eso25054366b.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458742; x=1798063542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4bYdZc2m44gUs+SHL1nDCwT6MFrysFssCX5wA16n6AY=;
        b=0iRdQimO1qGXIJXbPXR7ZMnD+N9MN2GvxvE4DEOrL+dc29NOzO1ABCLXQXSYSxcofT
         WxsmWUZbSRm7cLMYnM9xX1eMgxTE5DrQLzbsJvGtsSqonAh8p+pu25H+lC0n0ZTER3Qw
         AewFgxyCVS3mN8Bo4bXbyEsqVKPTz/+zV5sH8hfYmJ3WTAxnqkQRk/9Rnz90Avqz9TuV
         3nYozVlQyouQHmE0cBx4TTuQJrsw7a8YOrAdzR3EjYSMzzMSxu8pEYxBY4abKbJB5Lgq
         /uXoT2XImqfmdIQw/2VTVDiuImO8UTsRqvysis0wxbJgmNWC7AJc3qs68ItXHd+dKJq+
         lYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458742; x=1798063542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4bYdZc2m44gUs+SHL1nDCwT6MFrysFssCX5wA16n6AY=;
        b=DXi8AoSsGNqQP+vwfYQ1V0N60TykvSmDZRpuwJm1Zh7uFhCizgKmE/Sx0vMvxFLz2W
         WyAjltdWn47KF9uRDl2oUZutSzrS+cq+eSX7v/xst3Dwk/t0MXIlgc1TcD/+Yn1SB0CQ
         TGesZLwAkF9SeiBZwwS+yhRd+tnwsWX97sy24KTA8qM7IODB82a36qmEJLxbIaWdborV
         Vehl1ZMaLG49ZRuxOPp5dFNlhiJQlsmKmnwtbCkeEZH3yQUSRyNkAruYoDrjz3j7/nEI
         u4vFEueHigv6dYrPoSMZuWLkfftIBkHJ657vQbCDwSrfJysfjXbK+XTShpRYumIfoCcL
         v1xQ==
X-Forwarded-Encrypted: i=1; AL+hErE0xfFdBt3P6pXH55AxnDphf5cQYJ3E9Rb6b44AM7Tql/dxxBI2vFb6WI+jvxgW0MILlqwOajp5cuSuqq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ0iP0cjjzNJPK7NemT5uWet1VR119kF0P7WOZpGUH513SAOYg
	oFFzDbQzxboPBN2/XUTS/UDGh5fUX+2/YVLCLYqCg/LuEPiuQZOjmxn1
X-Gm-Gg: AZFdTZe5804omJW9FNmtBBrpTDpWruKvNiDNeraWYPwYtiXYlMvzMsXNF/gA/NFS0QR
	q0V/uPr1G5WXOOaiCPq06Ki6xJkyHI2HSVg6cIFHSUmWIYdV8Qe83wBrQVTYNERhKwg17DyPVfA
	+9tk35In+pJGHMEeNsq1OXqQFStUY5YcCK3zDmMP+VYLqiWhWydVDAE1PZ21LQ+VO/UOU/LRAM6
	8aM9Hoex1S2feidx7tGzJkSUE5o7PTAYMxqxOoWFaMmiRw2QDfEABZvvwwsvjGxjtswHt0K98LQ
	shSzEW/NlgAtVnKa8v4m6Rpo4pmSyw9oEoVDW++1b70cciSW/wMKuxF+LF7kRYM8WbHOySWdAhj
	WH/lpC74SI1hrgBeQYQNOBiKxKzFxEVp66b6vFMShNwXrOwOL27rl7lHp4EpKVPXlOHdoFv2cpy
	B5r+sSsNUDRYX0QF5qabhYfnnx6ghXxgtgSLtXFaArv5aYv3O6askAYJzvppCVPRd42wsUn1YNp
	y9mKl6wA7fSgBWqrorrYO3jlC8c8oyyn5fYSQNGQr8yywO1PXoKhvCZ3Mmy/6VaMDtVejivkXwN
	//irRvciOUQSjhsR3yl44mzGvPt1LmgLsfq6yOjEJXzrKxQ=
X-Received: by 2002:a17:907:e4ce:b0:c55:5ed1:4583 with SMTP id a640c23a62f3a-c56915cdd45mr81754066b.7.1797458742471;
        Wed, 16 Dec 2026 14:05:42 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm2161545a12.17.2026.12.16.14.05.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:05:42 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v3 1/4] dt-bindings: net: dsa: brcm,b53: Add reset-gpios
Date: Wed, 16 Dec 2026 23:05:33 +0100
Message-ID: <20261216220536.320251-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220536.320251-1-wafgo01@gmail.com>
References: <20261216220536.320251-1-wafgo01@gmail.com>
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

Some boards wire the switch reset to a SoC GPIO, for example the
BCM53134 on ASUS RT-AX56U. Allow to describe it.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
index fbab3a1a8d3e..4526c7e5bdca 100644
--- a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
@@ -72,6 +72,10 @@ properties:
       which contains phy control registers
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  reset-gpios:
+    description: GPIO to reset the switch
+    maxItems: 1
+
 required:
   - compatible
   - reg
-- 
2.56.1

