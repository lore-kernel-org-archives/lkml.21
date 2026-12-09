Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811867;
	b=pTBzBQ40A5YJ9ScbVvkq9PSdLVHk0F6/Ptu+oh1TSRF6Ahp64b+vzRiD6AKB+VuqXOeU
	 CptbVYDSPCSYMaOx4k3MMMp/GYNZoJQ4BZE/+VoRk5nwN+LlALF4lSqvtr2grLptg6h+n
	 04xDSBx1ijGQz2bYxyQzf7Nh+yQTdSA5YiHXm8auLqC//gx9rE3IIrGWPP5ElezN2RxDH
	 zWkuH5FJ46w9AoMBMsEgBIpI5RwUQ4Y9bSmSsd8D57X0xvAL+NsCnAAOAWH6TbhpNR0zr
	 9YOfzSEhWNLGf7bFFTLjY9Tg6okJRawxv3xbfRoGKMIQz9Ob0BqA4tM1dEWAvTAIkzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6WwSWICk0NhysDMhOMUaTsw3ndnX/z5GgV+UDzclT+M=;
	b=YjNsuk7TTt4oFGjpwXjOtibtuy5LDCbSxu5IuaSacWLAA27A/Dtq3knjMBdG9A77wG3S
	 2Op2NdmqyZ/zO20eZIKOvybyaaRG2SugUo26jNn2n3XZbBWHMTzlUFVgHXP9nvQeTU5ek
	 jqHS0GJIYUL7OdBd1ATqRNrkzKHTYcmjv3iqw1YCjhjpAXChJc9gAq+84e4nA+kDIv/8n
	 FtWJum6m9JLdERHZuGuS0vgNmyw3fr+sS1eL6OTlOyje7R8xUaYtNFPsjO8/sb1CPAiqK
	 dlWTkIexxmMX1lueRohKlnzA7a4zP0aIOvf+Ncv6zCe2086hchycpxT0rHe2k2oT8Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nj0Tiew2;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA97606A6A7
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEA97606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nj0Tiew2
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4aa5833c263so680060f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811865; x=1797416665; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6WwSWICk0NhysDMhOMUaTsw3ndnX/z5GgV+UDzclT+M=;
        b=nj0Tiew2FpTHwOEBfcbCFaxuQiSFToOLBHSBcrHMBiH8AyHFX6lDk6UILUCJ6uWQ3V
         pEiTqeX6r1CgpcGxWKq6MQtcYBZ4nPNHdhfyP+yM3kb1TMCxUqE2ZB33BIQP63JCJJaE
         fdjIj8sT6wF4ubjSsuVnt9RlzpN6Sbk/QUWRSKEB3HKho2h3Hp5ECvg/hQfSkrio+GtF
         AvRN/I5wB6lqQMu62LJq2SFeGaZh5M/eMmy3QzrzTEiKLmm8J2pAnnsXnPHOWIQy6Ilf
         W1pZZsr9FHkRAI1ONvRxbTOE4POH7a+igbICXU7mAD9y2fIY3OLHKpGosngC1ylbA/2i
         Fy6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811865; x=1797416665;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6WwSWICk0NhysDMhOMUaTsw3ndnX/z5GgV+UDzclT+M=;
        b=ios90UOZMvOex60inCLAMW+XOiAXVkZSei3IGQANDb//mGbqto2g4zu0bjpcBTk6IY
         ccm7LnGzNOcVUdbkHwTuaUhSpMjEqHux/Eskt2/rBkrwzeqxuW8RB7GyXtGbsKDX2OH6
         WxYyk5PX8P0S9KQLYv+IUOBg8GFLVJtCUwq9nqR+ES4W6BIEi5aNsp181yyARXtXEFGe
         6dTqEFvoiUPVQ2y9SjZS8QASmsjmwvm3oFDxgAkLpRM9Ey/6CuW4vDKgJaU0VkIDNDZX
         9d6LC/pScsVoNcErNdTKT3LVz5+aFzwchjdq/MmEXRhkegf9NBU7UJwY2cM5vEyp0HOf
         cOVQ==
X-Forwarded-Encrypted: i=1; AL+hErEfPQmaJ15JoAU73IG6/egFZAy4iLmuI2JLfy0JFz2K3JqoGuNPYw7l2o273bT9vzJlcIholWI+vXFWQuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR6wrxmuXpHo1W5GQa8nSqJYZX+jwQeYPbvmBpOGqLq1qXeHpv
	FZVQKIGzDnUPMBdUhutlF57DXQfeOrbq9FNHvAaNPq/1tGRJOG7h8gzh
X-Gm-Gg: AZFdTZdQUcgPBzIw2dVQ2DfujYIY0RdoFa050MOkkR/VxGIiaRO4u22YqlqQeA/MZ/P
	J77p3NIfyFsCh7SBvh/XfaYmKDnLgTyqP4uOV8K7I6dflk+mhSSVLoKzMC8RJR5/Qq+0K7qS0jy
	TkHD5pitdEb+7vVq3KOtHPJJvJufcf4kQhMf3fLKYDXRzW3ZmLkpNS0sQjPq2QSZwfBujJCS5P5
	7LRoXpzkCwtDOAfZj1eqGfxOY0HL33E22vnpnRxGqNpCjKzwFKdp4UE3gDgxK6UA9Gs7A4swsMk
	+zoC7Y7EX3ziATTC3YrR4skDJ2WIsl1jJ/WsB7xez/lA692gmuxDzpRpxwct295yf3WB7i/a/C7
	4rJLVYR4s8lk0zaeMEqcrimluLaT2MAlz1kVHhZbixAW7Dt7uCRgFsWH6r3QCSGcm8xUZksDim5
	m/8ppRExaFdynpQZTIJ4Q2toyAHNPBGkcxN5B+FoTmaecDP3fG6VPkMxPiBO1UHgb+QevBRa5cn
	GGk2N9TVwuAoSe5sYwUlBwKY1aj0ClcPhF42Ypyc6uIDRpOiwb77tL2JoZfxChSMO1XAcyuqCIa
	+pBaqmLxeoMNnWe+5gz+iJF89lU00MoW7+Ce3MTYSSKWTfnIKclWsu7MZyaFLRw2sePL+sZGwOW
	kqkdan7KX2Q1hrwgou9Gq0PELsHdLAQ==
X-Received: by 2002:adf:ed4a:0:b0:48c:67d6:a87a with SMTP id ffacd0b85a97d-4e04940bc45mr3559407f8f.32.1796811864978;
        Wed, 09 Dec 2026 02:24:24 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:24 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:18 +0100
Subject: [PATCH v4 3/8] of: property: fw_devlink: Report unsupported
 supplier linking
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
Message-Id: <20261209-fw-devlink-nexus-ready-v4-3-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
To: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: "Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, 
 Frank Li <Frank.li@oss.nxp.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Geert Uytterhoeven <geert@linux-m68k.org>, 
 Leonardo Costa <leonardo.costa@toradex.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

OF supplier linking is deliberately disabled on OLPC and Intel CE4100
systems. The add_links operation currently returns zero on these systems,
so callers cannot distinguish unsupported linking from success.

Return -EOPNOTSUPP when supplier linking is unsupported. This allows OF
unit tests to skip link assertions on these systems without exposing the
private platform-support predicate.

The driver core ignores the add_links return value and marks the fwnode
as processed regardless, so its link creation and retry behavior remain
unchanged.

Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
 drivers/of/property.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 3237361704d6..34609b8339a4 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1714,7 +1714,7 @@ static int of_fwnode_add_links(struct fwnode_handle *fwnode)
 	struct device_node *con_np = to_of_node(fwnode);
 
 	if (!of_is_fwnode_add_links_supported())
-		return 0;
+		return -EOPNOTSUPP;
 
 	if (!con_np)
 		return -EINVAL;

-- 
2.43.0

