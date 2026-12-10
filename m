Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911501;
	b=3B84vy7Zx0h9V084LH4McVEg6/NURESDBqkKaTN9AYEF6a+nCwUMEC6ms8Cv0bHEH26o
	 AtnNdwC9pvwtHEA9pjWdijogDpi6Gc9Jt2gwOIDFmLlUE/CVsIMOrEpaAyJPu8AMGgCHQ
	 hQ2WMFHDKY1GUL8h9QTdBSa5utVq7CAgBOKOirSzOspyl/axgpfGlHExNCZxQcWZ4KDKT
	 Qn74l5YkQ2u/WcQ2wf9rUaWUtL35CoPzmU4SfGENzekEdsI5No0dwwZbYEr177Bc83zC1
	 7ftM2I1y+GuNRRu6awvXNTO+hb3HXafn1DitinXvPmjpHdUqVBtvPmxID00CoBfeyCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=;
	b=g521kraR0/V8xSfxGXYrKav+pzWLzj/xBmze8mDHT2Kxw7MvWvpllMiTn1zl3QVJSr8A
	 VrFb43kWI8AveZZaGEEprlXLpkkH3dwrGvMsrARQz37NhtIV6kYIC40sJllEzAyhTm2ZD
	 Hle3dTyMDSKdEmy9rfd8DUfjvUx7DlIassCNipZ7rROIeDGKGFCLqDiQkZd0uWdf9NCEL
	 htqBCz3lZxHdDng0UC4sNL8SI4oXFudR1JgCb64kxF1vLaVlYIxJ5EFgLBCkfoiSQcag5
	 M/gTlI+nkw+Hg4hlsL3oaUjebXDgDFYYxEBhfe9gwGOdr8G9R8SGOCdb6XS3p3kRKrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMOBIMhq;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3C460A6F43
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D3C460A6F43
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMOBIMhq
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso16950785e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911499; x=1797516299; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=;
        b=nMOBIMhqBgYheQnSH5fZP7qsu2A/DdIP71L7oQ8U6q+b3ar9vE4IVZJyjJqvNzwU73
         tYubP1sX+/sFTJ2Z0KK2vQ4RsmYc1Bz4qw2/VO6ZkUgp1WE5tZS7GjlrYAVk1uYiuMli
         eCju9Y7apOLwABi0f6z/ugCe6YMZkCRJezC0vVlqWgSabUO48CENOUsRDTHsIrmKOf75
         Y8peHsIMicGLPXGi5SUSRaaeupErj3JhZgLuJRKO8EH8YjsrIsL8ultdxqCwp7GUvKuL
         FgopctClojXV6WzICKsnNMaACWkLktGtdxSwOFBUn1B9FOa94NcXtH/yNyyNEgzwr2Z/
         9C/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911499; x=1797516299;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=;
        b=XECqZbF6+yzIrUxmngRaxCFmLqIpXFYdGNtcbCwkTuy8ycyo874FlNdJ6PF1NeSqCC
         U8W9H/kuH3zjhxed5bj3AbtTGaayMQbYeeKQxcJnmrYdRV81uByyFFQlosyW8AcTS+iY
         +h9D4C0sN+NzMu0S4gNZPreG/dWLpFy0YnSI+8FzfBLjGliL1M84azAw54SFAp6rpA3R
         nbDEDHsMET716SKbdeAPePZ0zBN6TiJKNIRjRVbs0jUizsX/5T/VduGIlO26x1bjCPG5
         QHrYZP/1G3aemfdk7IC+6NcY+4fnR0QTmtodlzf0Me6t/PbysgyDY+WqCZeiw86SJnya
         jWvA==
X-Forwarded-Encrypted: i=1; AL+hErGcp6t3OZrEVUgCA5SgoQCuLT3osa3mVWaxGPBX9BCIHvjQl+D6c0roZmYaM5REnHmt8wib30SHpS5AHGo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WdeBHZ1yeU/XK3X7VdIcOiocfG2L8BnfFqrKCVnz56b0Rb3ne
	uxVWdWJC40gjeX5QfcKuUC6Pc/4JvqKn/dSI8MmOQDi63QhyjLbr8rkW
X-Gm-Gg: AZFdTZcJtcF2PREJr6vqG6QEXkM6CqUEsPQfWDI1c0O5yO4E7xaV4l4SxlF5Evb4CVr
	y8X39OWfe2rmX+UU8FjO1BiCcL2MN/An1y5Szb/jma5lm/masPynuXg+mNEhdZVIj+Oo3lnibiL
	VasyX5a/NqOD2K2MIpEv4dZF44ccZU3G16/EQoa6nzJIaPsj6YetBpeUO5EjHSQ3npf6/6uRk6M
	BAzh8OuiMyG4fCXwmAgy5n77oCw03kj5fbuodU3+YNQhml1ZmAv+m5WTbYTK+FOEXU5GmiTPvN6
	iHNnXO21ypnJE81QAtEYD6w+YHthNp00mTabT9pIxntWKct46Oogoj/QIgVgclta9isznyL/lNZ
	2DBFh0Br1jU2FbtR2+ZcWd6+m+twbIPL/IklT76Ob0C2JnZh8d20RvQ2ONKkCIJ4v4D06U3ZGV3
	eLUeItBdXUj9uohguljMNeVij4uTPsH3E9muxGkdcM8VnXSgq7mzvtfaweViEZZKnOkLPY38VHL
	JqUe/AtEYTEAIK8z8+yWvMHsxMqaSCIOAMZOe+E/adKs26vB42ER8RbakbY7ZWs2LXDIYGdKbyP
	omDPN1kp8Aga0kY6D+Ht+7odEXHFYJtEgVYAIupbyJc60xQbkpcpUIJV7bx4jl0+v+g6U00Lnn2
	S8WdsQo1kf+pNMtDrQ5etMjy/4rCW1MavEA==
X-Received: by 2002:a05:600c:3484:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bc0ed66388mr105375255e9.34.1796911499525;
        Thu, 10 Dec 2026 06:04:59 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:04:59 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:28 +0100
Subject: [PATCH net-next v26 11/15] MAINTAINERS: add myself as PCS
 subsystem maintainer
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-phylink-generic-pcs-v26-11-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=811; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=Lai1Opcjizn0t8tg0I2ZYtSD3gBQdfePE6nt09KJo40=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFxI4U1qu2X9TR5zzweDXq8wyovai2AlxIOl
 9vRP0/hXliJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxcQAKCRCsAB0Jrb/q
 1+xtB/4/ufnPk0y76D1Pwo4pZMVbwFwbbtm5X6dyriRgRYCknFq+U8hvPKIVt3xg+YdONAuLt22
 KbTQ8baO3ccN1XFccO5zs1dDFE/r8mFTQzgeW6CB2NToZhxTQGYH0iiPuduFEz+ah8Z/9cP64xs
 VPXckqwHIZrFUcQdRP3F7MEI5A2RDIUEjkkSrV+NXYZSE/ED7KHXlHdQey607Jqv7898wGt/xuh
 3hAhwlkErbM62RfUvvW68qKnrsy09GiOrC4ecuGR2G1b7oW3wApqh0ttEpBwNh//3lfANK4XJDZ
 4LaDayKqpDt5XcXbRv0kQzPMpAeJtXIeypfiAwsGSmxzqdh/
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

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

