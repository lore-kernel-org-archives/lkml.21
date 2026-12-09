Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844436;
	b=LyX9Migsup7kblhMumTm/rjuIMa1SagkZDWhHNSv/EGiQto6ojyKroFE0tW63plVChKn
	 eblG2sllEZuv8o7GfeVBD/fwmlKcLQ7N/9BWVQUvEMvegGVpSk+vylYbRIMl99e8+mFUD
	 Bgz5XfxeDnpaVCz4mUJ2lxWwQ/wAK+PSmfGf1FggNE9OkSu67Jv7fppHsRMOpM0oz8E4L
	 c3ewJzJX2h7wdswA+NS/O+RUublfb82S69uWn8rqP96DdS+sFC29FNOvh2CR7jeCEnF0j
	 zoSI/aL+oGM9/Zuh54PIWVioZef1Y9mSoCoJHr17XWNtRmwPwp3jFRz4r6R4pdI87Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
	b=ylTDRk6hv6Su2ejQgDes7oGg79xBugLuLnl2m6lWy2QwVlRjYENsHjbNlpBtwVKQt45E
	 EU23Blpkv+9zAZsZJC9AcVJWkuwEryACdppYKMHzspGSuV/sxxSiCa6m6IQDIqvNIRvm/
	 MvX1js7otP8eYM6SQvyXEmu2Yo81jpEexMmoLN6kSiwNGlOCZssDDwewfU0WXcddKhf4r
	 W6z0JnKIDZfIDFgkybY41cn28Vms9+I/Q9lZaIT+C2ktBo6LCI57wPuLMcOitvh2mABBT
	 B1+JMUW7USSIwILylx+cBHSpgt7EfwGEZLtB6IiMuCw3saSdX8c+VzdGGMTn0RuS+4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IBREDLlF;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F91B60A5BCE
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F91B60A5BCE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IBREDLlF
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso762502f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844435; x=1797449235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=IBREDLlFwbZn/smaTneNRBgw2fFVaDDZgili6rvybTkRLKlJOPSgIjEfGc275Ispk9
         SEzf1H6+g7wdN1AfoG8Y1tVhjef120Zf8iFV7UWxqBa7uRPvr0ehaDwyrRiLCt/BtU5Z
         Dgq5wsMITuOkfRwclW36N1y/WfMdYa1YQD77uHzIjTXuW4U1g7P4qXRxxVEfZPMb3fjq
         ZdM4F1t1nH8iqUfG8KRY8CT0mKDkjs6ACGrv5dG/34Qlq+7pYUVVffT1ZvpfRmXE+aey
         DV9IVO3YWvmuTswWYmNNKAVZjA8I/c6ZGwO/lt9/5+8lzfVI64lPqJQNQ4Hi8OdhffYo
         /VIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844435; x=1797449235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=btAM95X1y/lwxMSRyPHEqRluLQLfyORW6pVRoEcQ1EFSo3+oG1aRCj+cNwP9rqv6G8
         d2ZIg+I0X9VW1OctBPkZDDwJl649pJnO4qa+M5DPCqTpaUWR9w/9TY8ckQTjtaG0YiGa
         sJLxB/ok0J9LqfepWrGR3DLEHUyecBp+peho7NnaK5WBaccKDNRA17k/BMmn01keuSLd
         iQbZNPwUOHPdm+P3DR5hsdS0gtSw4cN55UCR1rKOr/fNVUB30NVparUyqtogxHJcUulj
         sxANRrfflC9kfZox/xREYykEm+qSQV6quO+iESB3/EZiDXfciGYOqDQvx6tNoSHMmUW5
         74oQ==
X-Forwarded-Encrypted: i=1; AL+hErGp6fWDBPQTVOa8XdYle/5asSUQEp13YveKfr3h6kBLrtPVNUwrv7RN7N6wOu/waSECUaP0ZWQuvtZQM2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE9LF17qWlm1GvD45iMEah2/rHz/b5NNjnjjIO1Omn/CPZzm7l
	QNQT7V+sA6/QtLTEc/9Wb0+T/KNPJD/rwOJF5UsXe6sqVsV7HnvTLBM3
X-Gm-Gg: AZFdTZfWNSiwIodhnwCGrcunQLD0qN3IfuQNndApeXFvAAdB2KU2CCg8mNtz/93W0Ch
	Hrx6fOfXOvssrl5ZRNYi3Bu3pkOCvdszNy4OIMYBxRhJhvZZCeN8XsZ0PtiENGP4Y/Wlj7tdmb4
	GCYIUS75k7pdQONVGp35WNazekpChNAlsy0m0aRvCY4RUl+QEC+FU8mmtFQ6dcvmE6KCxHHZvRb
	4iIxcVh0tMOkJEVtMFrCg92mV2Pvu1hvJ/dU0RC89jETM6MoBTpcrUiQH7oIJC2vUbRhCnq7T80
	tnt3lMJqalUnp3RTVnZHR/c0i454pBNK5UXiziT1K4vxXI3ROfwnZXCXqn8iwOo1X4kb2SAXztj
	5HDlNmErUyYQj/94BsaAyQ1sg6PHjJgj/HnVrETYPIpqmmR/I8b+zOnGBjQYW5EATrZ4GZaucUJ
	H0WlqUr/R1MgxbSjYbFhtu3IGBJk5sN0vRIcmh34fcECqPHPvLxbx7smEaMiSic/0xKgqI3Qv9S
	daWK5D4CoHFZthaPr4jUNBlyGn9Rc/3rFtGptaoqSvBGWkaF4eRYMXlBU2WNq72bxF6w2egEJw6
	3WqB8OO5fJyTFAu+MNtN8bMHYKmEWSYmA6J9oRyBcYYLhN7TOr9SAkuDvIip3d1g2wqh5PK4Sw6
	fEXEClOv6B0l/TfZKJtQK9If/7xF0sK6E0A==
X-Received: by 2002:a5d:5888:0:b0:4c3:c220:c1a0 with SMTP id ffacd0b85a97d-4e04daef9fbmr6651195f8f.56.1796844434990;
        Wed, 09 Dec 2026 11:27:14 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:14 -0800 (PST)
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
Subject: [PATCH net-next v25 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Wed,  9 Dec 2026 20:26:35 +0100
Message-ID: <20261209192644.816952-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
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
index bfa5a7248973..a642823993c3 100644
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

