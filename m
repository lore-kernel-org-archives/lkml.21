Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993605;
	b=5Lqh7Kw7X2tqC4YjVO0PLygALs/Y5h5jlzImf/ZQasdSllTJiEzppXbd3Va6guchv7bU
	 A1dpeb0FgTcs0axSLhku0QWuskFdXKh9auvu7WgBevkRq4jLx9xLSlhcbUqhtDYkkffMW
	 ZMHUAYSpkdtX9NkT5bgJNKuGNXmNjmSNnrJX7Cxa48hZFcGflmsUOCG4kMzpwgZsclG+Y
	 jWsoVlNeWZjOavVEt50cEiaQF8xrY0su/Lu2y+1f5xnhfL3esEfLotQADu2uZ4opkP/ul
	 OCW3Rp2T/cmUU1II/rKlh4Q1x7vqLvuX6b4+nuafexSMHyqsbebrO8WcsR5ctaxYbgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=;
	b=FUa2+bGTVzX/jRiY8ZhTbiXYLNYFUi6Rn5RJTfQoZU8dAFcV5KdyBSOYWgGbuLpSjvgJ
	 yQyBB1sD3zWRhvIo0CUXslOp/BZvk1P3/HulVni4E4unooBv/AqAe0Gp/GATW9UbOuTd9
	 Vk1q0GD7xfqEkHPMAe/fCcin5Uo0If0jUpL9jQUys8djSH+J7yoGnQOVL/0UJoeegqwYy
	 VxFXyCQ3sRbWzQ/GGEzyYlLymSDvz4qkhr34r7FnMYyTTxtbTz1+J4t5fSBYkjbuNUytz
	 HTk3TsVIRoMhLEE9A7Mh9VNW9+3CGH8DtJYjq/gdrUfNspdo25tzQkyS8NCWdBXNnIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1YEwzXi;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662B4606A6BA
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 662B4606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1YEwzXi
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-497614c95f0so5493173f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795993604; x=1796598404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=;
        b=u1YEwzXiTb9jJenenbpVlw+jlclFYkj/IHTJl47PZdVSr2pM7rzVc/KWAsfOO1aYcE
         55kRcyRXZhXeNyRwH6Fa3iaOumaNnXgsKDQrIx7iKzmKTwwjWW9lnmwJA8s+22p5Blq4
         PKzgl9DY4pynR74OYCHMl2cT0Ddw8C8q8lv4QupMsmEucY92csgZvI/D4Oq8oedlqtap
         j5goS/GpnGg/d/MjqqXeIwcfOVD/hZ4ljqKokRidri4xbT2C9GIP4cXpDogET2wWKXfB
         mXBCmlh6l6NiNJNN/+EtowGEOFbfHaFLzZnPQ81ftXxTuIZjxK/Yeb7WAWrrM1fY2x/z
         rtAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795993604; x=1796598404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=;
        b=N0r3/ggDJiTwzycX9E5nLrS/IdtC1xC8jovCenDHRFzJGQEiB1Yaf6971nzs95n04x
         0S9gx0pxdcktCgqricxWfI3XF57Pe5P2jBH/M6HcWIUC1+lkGpf/ehoVT4weUroEpKPM
         1apxna6nwb/HxyVx+wyFckGv9sXoRg17v55uFuBzkg3TTz45MydFRd3bBgdPw57cX8PM
         uFiPq96sXkMU8GKAdGZrYIdR/XMo9NEmp+KuAs+12r6m3s6Ry908ehSVjnwToPTAHNXs
         Rh8/GNXMCz7CoMO2WJ6xFs6BXokcy9FS3jZ5dJ/Zj4fFA0WEFUuJwpeLYsDbVKXSREOu
         ZJ+A==
X-Forwarded-Encrypted: i=1; AL+hErE8IJqjSlaGcUeEKA+PTSr7ENH8HGNtc6UBjJ2SxLNUJFAx5v/TX2XQZzqYKakzxphkePBo1CR/dbbwduo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZptfUy9nwpVAgyWlSwsNnRW1xga+6yrpWBNHWNl90IsUCtzL3
	zoo7PMvXHxBRiIfROQTtbo1dfAnh4h/WDWQah8QUKipoLaZjKtNq6NU6
X-Gm-Gg: AZFdTZfdMKitwKbGV6Bq4vaEYZG9n2wdg3bP4+/Z7O/9bSs9v7uIlru42U8Gdwvfh/K
	55ZJezN7EV75z63ANqP6KIlf/R5pCGtOVGVK4MMrHVu/ZON2E2qjSyFSLnQeMLdaXy1m+KX8hjV
	uPKpStsb6tzUesW4HrXsv4RN4fgwwlWzAeOyOqrXq8Ptx2XXAFgvWP+BQWy6czNbNRgJua/7YZQ
	Nrbj77/aY4ciPwLgrN0y0+Gp/IqY+yFt2vDMRYz05nrGADXK1LusiF+4YnYknlq+Pgp3m3Mbs0B
	quhRfuSDTOvcXWsSzq72VCCma8PjA3JHgLSs2Z5ix62dIHyrskmh0gCk54CR1ihcB2qN7ZFt19Q
	X6gLFXdFzA3P179bqrOaehlKkHDNOce7bmxDDw+g69LmqXlv8iPrg9cx0tPlY4pWevpNdXz5NOo
	zEXrGX8tiswRXHEGkYl+YeC8u+e8ne+b6+2gwvXXQaV6sk/R6QGxG0Fp9YX/UIH+2jeSOKAcTmQ
	HT2m0FIpHsIjV0ULLwpOtMcRmzgXGS3hbOv6acWNiPSgxwXbDZ/A1+LV0ySS4/ykBfz5yq9cl50
	RvoTCvpTOZStQOaApC+8rHm9Ab/ldfUCjhKVKsz3SpdcTdN67wKs38x7xQnEKbix1cfLYuSlxab
	7zJpJW9c24xo+a6v7tA==
X-Received: by 2002:a05:6000:4024:b0:491:f150:caa7 with SMTP id ffacd0b85a97d-4abb5eac4fdmr64069584f8f.54.1795993603832;
        Sun, 29 Nov 2026 15:06:43 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm58448894f8f.56.2026.11.29.15.06.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:06:43 -0800 (PST)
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
Subject: [PATCH net-next v23 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Mon, 30 Nov 2026 00:05:41 +0100
Message-ID: <20261129230558.612526-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261129230558.612526-1-ansuelsmth@gmail.com>
References: <20261129230558.612526-1-ansuelsmth@gmail.com>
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
index 68d5736ca3cc..835f789b49d8 100644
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

