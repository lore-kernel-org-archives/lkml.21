Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737794;
	b=WSxAufOONEaJpsg4Rhb+2VAtHWoCaOuKUwutKYT5uOV98GUKnpEbcm+3Td1lZY9WhSuT
	 mDH+kO1PJ5qFYIuDNAq/NFg/eDSGWT2uOTKYp2nIbFvTuQT3sNqGfDUyIiza7q5uJEbUq
	 hZWxIJ/mNX56RXIft2aVGIP9edtE25/NazrFhVTWMaTp01OK5MrFXa8e2LAae3Gl+elvG
	 RhYLoHWZ0mcDHQG1tYoDbgO/FFEoLYtlGCfAjWfBSACb3AXKSgtnfbtAwsFycT5CF2oik
	 Qw0cM0iWgi9aqnjc3/4k9eokBR+TR1YKvqWbCLlMVaAC1yRI9RQ/l8PP5r7RqA+2I4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
	b=DF+uslrRaUZi6sBZlY77zTLm0e0ocaVVfO17HQylEnf8eXzN2LRSEHdnOXWuMe1bbZvB
	 Oi83jG2EHsDVJnj0DaGA2MEaWVbI0kCXt4BFEMh0MEXA+jiZbDfUQao5/krwtrUP1baSj
	 sywr9WfysvXA+jWrxONcqmjIeCF5OXeniZUzFnp9SeLdKKtO00WKhwIVV4X/VuebWhv2H
	 YekHHWnxaZHc5TpD3EVu77qvV8SGfeDb9ZkDHd/azDqCdxZ/hDPPCmg6KqqdVpHhmj0X2
	 hBrDj9nyWaRj5lza6HuqubLtaBxVqU24ObR6gI+DxE10nN3HXCIp2bovAZzvwQ6UGkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnYxVCHd;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12367606A699
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12367606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnYxVCHd
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so28621195e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737792; x=1797342592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=BnYxVCHdjByyLua/E5tVcuCZkvMI54ce0lyVEU6jqKOOr6Pe7CGWAI4Mg3I2N282xM
         169rKtqA+ZgQwCsw3SW7hNZI1yILlAOsJWjk7LR6WIO02LD+PNdpCdLLKr5PrVw3ITv6
         WZPsUrPhiwvq4XlZh5Rlvqy7Hng4V7/832jKUw534A2BlX4b2kXS/z+2OrDN38I0wgxF
         vHBUQrwhaOZixn1IdNp6kchb3+KSPlkpPUdDI9c+CQzvLXHOfqxIZnH2O4ROCnJ408yr
         8hXKINMbpJ5Gig3WeQZN0m7It/Dtk1Jh2MsDpC+52fjzXKQqFlm5aPwcUCXltPV7ZUzJ
         HiKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737792; x=1797342592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=2Bk8ulaf6rTWihPerjwgdauaqRjWMdYeznH54y4OnGxuu3s/tM4heZDet1XeoJHf6H
         hrxnRwr28s9foffzebpeWsUwU1EHxFcJNsEmtK27awBUdqykfNaU8btjOI3+sc6btHkA
         7lFGeDZEHrfRQgnaUWb/UX3pR+v+PF472/3qC1EyoTmd3ycMSHUxUEiqI1Sub1byO4fT
         uc0DPiNdfX4lgS8J9CLNgpoCMnnWrSDlF88jqTLk3vscbh1Knk8LnYGVbvdPmtbSMZfH
         Lw335Jr8kUHnpjOxTGylmTz6q0v79+cl0fRclGNGFIS8f1efsIpGgkQjW/WdiBXZpm5r
         yVxg==
X-Forwarded-Encrypted: i=1; AL+hErFx30tF+cslaaWNCmGr5xtsW8QXcq4iAjT/qBJp1DRu/bZV8mZVL8f+s5x/Kz0CqHcRzz+hxI0/aH0XITQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+P8iIOvveRvM9w+46+LFAJDL0E6VqfOtVQHraYpOg8cBtHdayE
	ZhrPITMPf7vx5V+kRuhuJpQRsjm8Wv0H6pP4dyQ0gPVVwnX7SFY8v86r
X-Gm-Gg: AZFdTZfaF14qK0+gv6aPa3YstimGtYDAM/IXQSICSbamzenKhTLUqeEWsK7lTDQv++b
	bQqNMV2mCYc7LyeDtnsNj34IKWmE4WDMv71NVcvwRFFN1dGGppENiLUraCrij5/P//a2qamnGKz
	MS+PutOIr7rGfEUUDH85SFnKz6HsZSdePvkfy4KELyl/7UZR8djATt+BOCAoDRNsH7B9HFNhr/r
	prqrEXDbjncANRQ4lQu3CoPKFioJcEdfxScet3H+5IdMs3WqdcDwxJvreDW/Nz0gbuy96WldAa0
	yvaGnKc9YgeuD3aB2JIhuPh5Y0H/Z283Ii7T+tpoTSJppweLSnzP8SXrZTt6rWSxQ43tkEYAerD
	1EADZyYcfcWB+cBJrWlWs3qKuyunrqCKZ4LvATOi6LuLShVywmRVgJhJrrkkl7G1aKDqhp6Ch2k
	S7F0Uw7FAH+G3s2s+3DoEWUNOauzNNL7eTMQdoY5XVaJDYjV+McDUdVcOVYn4es+6Q8waGwg+jo
	k4mVEA1ZhHg639nTo0/OvMEUzyvuiWBiXe8STlyFhdqhuhGYnBfPt1LgwaxE9xDoN9FZBJ50ixS
	eSYrSzeeLulxAl7nT6oC+6+i9gTMmRCqTyZEA+y+fHKbTEnWQsAE6HkNOWOXx/Hy4WAP+e7vxrB
	3JUlBixnm+O8j19OScQ==
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bbeb8ae760mr259866225e9.22.1796737792555;
        Tue, 08 Dec 2026 05:49:52 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:52 -0800 (PST)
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
Subject: [PATCH net-next v24 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Tue,  8 Dec 2026 14:49:05 +0100
Message-ID: <20261208134922.236684-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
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

