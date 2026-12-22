Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956349;
	b=1Bt/rd4ePQYeMbte0jMp65xoYw6JZL0fyQCzlQ+PzLqpYlBtmuEp0z9OTz5L2bLz+sTx
	 UHIb5GBoAhTcdh/oi3gXQ1cNfIlJq1d61FTF5UxuUuG5sAgKohcd5ISlprqCWEulFwCyg
	 mXBycelVUrJSOw4PGeFYT4rFMp/rEFW1y7sdV1D9dGOzssj2Y9Sr4he7BmOvM1C1vpv9n
	 eETDmavR4B+DmSRhGL0GIzgciIInJJpovPEUCmQyVY+2R74lZhMR9swfc0EMwj/PBW4f7
	 zgxN9dRduUHELr3b+Ao+JW9VEJ5C4/pYURAVvaOEnG9kiGCSLcjGbVvTzI/Oa3umaMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=;
	b=jj9GJUs3RE0rEKYlgTVshUkcENBdfvMYOW8c93ZJQEOsvJNowLC+20AHXhZeD7TEOXFQ
	 B9dE3sr/MQL7ZGp8jLutkNo6GhQzklRRLf/Jm9z1SaLdn+YcuFSMPaVsiWB2UKlWtwavB
	 8CgA5yurC+FZoXEpolRVYgevbeb3shFEXNNJs72T107mRGNlsdo0p0TeOSUneXN2hpc6f
	 a6+WGea6fpansVWhsFtZXpMC/txaMlwd41hZksZ8Jpv63LYO7QNPzFPwgqbvKAOETIfb+
	 oDpsdkZRGlgGE9tS7Y3hV/ZDzuPaaEBE3QnZhAEBT7IVAhhHZyTHCDd9Lj2dY6sKOwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVYNqlrd;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CBB606A6A3
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3CBB606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVYNqlrd
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so786727f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956347; x=1798561147; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=;
        b=RVYNqlrdwOk4HlUZOgb/CyLPaps9ayATtnkLR12lXNvyz2YlMRkQJ32S9g/vQ2srQX
         tQD1UgjBBvNiY1UhxvF6u81cmyBJOn/TMxgILVSqwVqdQFz9i4QYDHICYe4y/dbNZQj3
         yKGCHIMo4EiV2gYzpZAAfpy9JbGpEs7hc688rKt7ChgqLaHGIYUpKDsb9ZnFpHgH+voT
         +SQbOg7U68cYgHfMRf5o39ZOZckBUui6XQXDcpRHPsOGRrYPV//4B+VPw3/FWbypvueW
         6OmN0Pvc8WuaEOXs0cS1oKnaT2okqr5eJDfm+g00jDtOgaNfHSqCjz4YC5uzL/MngF/J
         8ozw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956347; x=1798561147;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=;
        b=DH85bJOz1e+cnaqhSBDT7gQDo7FfdgB9eTd/IdWOupO11TUE1kM1AX3Ec//0qzHwGj
         lK8o5hMPDY1WVYATGv34eKIbG5zB5g85rJq0xOytjtjo2hIpDki+TbhOqhw9QzF+9h72
         HaIiVN+gPJarAGxRKZSbgkDwx8nTPOT0QrKtm+0i0/9MR1roBRvlWIs32L8fqU/gX22P
         u0QI3KS6ZaLot0sSHLa0/d2CaFmNvPdzofbvSm5bkuNpGx93XBF+gWA8tBc6Jkj/YWn1
         mvrBnkKaz8QlOM31yAbnGdD/KnPXeos2wMlsCFm8fMVWyRLSYff9mq0x71LMnTdOY2E+
         yW4g==
X-Forwarded-Encrypted: i=1; AL+hErG+LPW3Izzk4OW4Qc9Xw7po9bAeay/iZMCqSwjcWT2yLJ+//Cw/YN7NQLCCB7sxuUhL1HXmCO6Msf6p8y8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIGic0ixL9Wu7XSytfS+BZxSYqfqzkCp+dm+7EZkbR6kaOq87z
	PVBpm6nHCACOWqqQFCsyoTP1QCDC62QiV4gyOzAzYAPKBEjqDqjDysDH
X-Gm-Gg: AZFdTZefO4ekMT5FA0du+AIFjk5xUn/I1R2dAhkC6XzkCvmCfX7RsTK8aeW+dIEQPuC
	PW6/RaczKDGNDbdGXEFAZUty8yYZw5ATHzYU91dJvUKyJxKqrbAVY7668FueeXg8IFdhTaZXN91
	TbEMir9HgTpnyYKK0h759Ap4n94XXreim09wsZPIbdWThJZ+lpft4d15vt4yf4F9xSEV1kjjaNm
	2vubcHrPzLKgsRotZcD/WX/8j6obcpjrB48HCmM+a9PWxe7YTQ0K5n7ZKLVE6/VvQOij2+hJUP1
	3DZyXbtS3e/QGPP7f1yK4b9dec7BJc1//gnWCVvnC3Axy6kxL0MaHdG9HqsSJ8QCMVrbWJmXg1Z
	xUjCG6GSJEi1KQLRVfTagfyJNMogEPqHHBvpAr8LES/sGGWF9jyhtx1ydXh8q8T0NcXhxJxJciU
	GuvptNXPxJB6W3PD5f2v+AGQZwn1Kzd5HLY8n/58NjZSAZKdh66aBzYiaqkiQiWQknYgzj+jEPE
	Npaalqx21ixGd6IS3X+lyUbwDQTXqk4Ior/0PCCqHGk61u4XjQ4vf+MckvrP1Gzvlwa7zm4oU3p
	eMcRB/4ijh/eM4ST1frtzi7bwOXOB3bnpCYmSGggIdWXSFBTQnC1yqMYRsPbzSsSFg74A0949wT
	S7TgISlSNdjkUGez4Ov87EH9On1x6oVCBQVhey/WlFMZw3A==
X-Received: by 2002:adf:e00e:0:10b0:4ef:959d:e83f with SMTP id ffacd0b85a97d-4f00def1505mr3603482f8f.42.1797956347009;
        Tue, 22 Dec 2026 08:19:07 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:19:06 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:07 +0100
Subject: [PATCH net-next v27 11/15] MAINTAINERS: add myself as PCS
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
Message-Id: <20261222-phylink-generic-pcs-v27-11-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
In-Reply-To: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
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
 h=from:subject:message-id; bh=Gz4VjfubrQj+bDC+uHyu/RU0LJYjTfo704Peg5Cy7Bc=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLCONKBfgyhYAt5+zut5i7WbU1nHmHOQRUVe
 3iwTe0afhGJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwgAKCRCsAB0Jrb/q
 18SIB/oDlowPdgRxnmEoTnpGaWrBUkhLN/BQVYMzrHEpxmIHBS4UoeQM8XrYfu+g0EcMDUIEish
 nkkZUrurZqdxuGgsUFpQ8oX379riwr1JDaD1bAqO2jAkvgbbquw4sTAg3eF18cXAYZZvC5GI9bO
 BIzYo6FsnBU1QLv2M0Tt8vLeo3LUvUD8+7m3v5R/aUNrCF1EvVobLtLdpoKowbfl3bjPgb8H0Kf
 MwjN+d8PHVVywiSFvE5YXe03X+wZSkXM7ya/MD66FvmeWn0+TNf0nvzmikuef+DgDtcvVHjEFtG
 4PR1nlPwR/lAZw3MCRq/M7M4tLFm/DA80S6cy5yUFgqJq5nw
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index aefdb00f6a61..0e0e1dbf5c3a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10038,6 +10038,15 @@ F:	include/uapi/linux/if_bridge.h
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

