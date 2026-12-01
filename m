Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099167;
	b=PpEqjsEosxnovZxJ/CKkJeejpE976RxGPsB+GYv8hUN3vuQBwbzopzguGlCGyBhhURfF
	 tvVEeuIDLzKfQnjB46+JQ70WSjFPSYNV0bzyb+Dz+xw8oa0uNrF2KjjtSsC4vB+P8qT6p
	 rxEkFeQo0eKm1OgB4h7LRkvGCItAeLZ3tI3Cd7bf94jzjlp8OooMR66KYzV+51wy5Ee2d
	 3/l9amUWPscnPehPWPRfrsyiUVebEbVhT3ioQNyhYUCaDbTF+gqJEklM4koTXyibzMwsL
	 8KC4KMHyur7YoYo/y0VuYVRNL/9NxqBIIR8R2g3ND9Ml6wcasgl2ADh9myQTx5P6mEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=32m8v/xGB1FbmEZ73bD/8oJoQC9xlsiJpFEkCvnRiCs=;
	b=cSqXIUEoB3kHquSlTHdeGilHj7ckmbXH8gkwqblyc6Butt6oX6gQtjOXwN+9w0M2fnlT
	 qLs/Xe+OShnizkz47XU6gocaFc7eRsqlSOVtA0bomC8L+LdV0J2exPCyTjiIeVht0IZeG
	 97IxJ/z/mwqPiBZr2A4/QOtzwFtzTnfPeDAz4XBMK31r0MpFBqPM01TQ1FDWNe28EkuZg
	 JJuLC2kVKc0b3nNf7x/+rbfPJPDDNklIMMF7CTmj6C7Dgoy+Mgar4PI7ysmRSLVMHy0LC
	 SYrRKXcjW+HOMAeti6Wrp6YpbopicRt67OOXt6ENXSIBbWcO+KU0LbzWBkCid2yH3Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=null-ptr.net;
	spf=pass smtp.mailfrom=null-ptr.net;
	dkim=pass header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=G6q8QOQL;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0718C606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0718C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=null-ptr.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=null-ptr.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=G6q8QOQL
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so4375011a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=null-ptr.net; s=google; t=1796099166; x=1796703966; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :cc:to:from:subject:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=32m8v/xGB1FbmEZ73bD/8oJoQC9xlsiJpFEkCvnRiCs=;
        b=G6q8QOQLgtIEcElJKRF/9uwlvmSjsp4IN+zwakgKh9kW1bp1OxTjRYsbu0B1wbbddT
         05aH/ZWEDlLqCyD9vEObbSxbCJ85bMf20ra2MbykTs32KeezxWBzxmLLKRsFuscMjj2E
         qsPZgo/9luhS0dKZ7qC5Af1yj2yx/De2XKtwWRgGL+RNNdaWE+59fk0g4j/ZY6EcSL9J
         ABu9CziGXFO8WLOJg/4Vmb3IUrOunC8pRucKiy/C/0Mn/LaO+0Gy7l5hkQVimIxIz2QX
         x7omdMLWztpviOMz1QL0Gwtf0ms0SkmaUqDAyyYvn5Z94x4UbS+J10ZwIMw80K2VSguD
         zAaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099166; x=1796703966;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :cc:to:from:subject:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=32m8v/xGB1FbmEZ73bD/8oJoQC9xlsiJpFEkCvnRiCs=;
        b=bYHU3lr/YLjSGL69YdjyTqxy8qKzha6zLxEZEz1U+ODZ+GUtVmAcPUYaYF/5oTbzUc
         230XyJhcTUThV5bKJmUZ0yn79ZqbVIvwtBuZJ5SjJ9ibZeckSCgabkRgoFn3oJFcvmQf
         Wsj+w3OzuKQGaiXGh5+8Jj9TmtEvpmNnwk+ZOBxvLSzYcXOauoSICD3kCRpwhVfd3ey+
         lm1MGQ6gJu+a6aq4TsicDanrl1wRTmloYbvM5AH7zroNl5j/2YwvE24SAY5lAyfDfu4O
         1UGKV+dx7l30SdCmMOEHo9gEKjoi5C+lM6LE81GJoN1WlcZwEluIseDuH4rSt02mNaKN
         qBZA==
X-Forwarded-Encrypted: i=1; AL+hErHRf+FH25ANxzONBjhOjB9Bq5LEgtSwoemV9F1EQdIfcH3Ek4fZmbqq6D+ezxShdVL2e6zTiI32qAl5JXc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rUHskgCKj1pf0C+C/5XZPFQA3EGfmu6bxCNlQJdj0ZWOH6ybk
	eCCiAxPy13mZOOE2tx1KLpN1iWB0s8YAsbVJeU7c96v+ZB6dcTvFhHNjwPFOGq7NRzbOLfXMwBX
	WTfiT0vE=
X-Gm-Gg: AZFdTZdM+fMXGOqx7GqypJs+qn1Lv+egX4yJE3NAkqGvKR+C9rgDMGNaU3N/d5ylVlI
	ZOU1PF3CQ9MF+VSLQmzrQB0UCQ8yXBP20hJhXoWUNcZEHExs2Dhd5y3ImDBq8acdiECcSw0j0rE
	TASUk7TjVeN/RZV0iv5oxNc5lAyyu43SQVDr17m/KHuQP9PYSv5RGE/Y5GdukwF9jWwFYCzxcv+
	+VYQxnovE+vVJexkJRO6qAvUNm1zozn1+5YgorgftrquqIh0QA5Eohy1a2vZiTAAp4zu029Jjkm
	25YtnZaA5zID2ZYk1L1NdVRthHl9wHYX7gdpQMz6StUlUHJxWnRsXNhFfAnq/P6dX53jSYBsW2q
	NlkMlNR39Tso3eYLU84VMv+6jN63UEcv5z2Thepo8fh59XjlKTlw9GqbHOCnwa4IOCzG52OZJRI
	CU8VksQqeoQkx07hiRKN6QSh6PegXq8P4oOge/q6G24URtTYEACZBrqIU7IB1voJUWA7LsBZJoB
	8U2G2wQN3WtkgQunS24RWdfF29abprtHz2KzgcFKFIhncv6bahPlkjWfrbVwzvNbASyrLZSV6dr
	ZKj3JjGyMY8lveTsDFzVLXxfq5YWTNerP2b2/+TigkPS0toc+YAEhS1ss8A7+jBTT7NO9kGE7lC
	LFMWE74NGwg9ENEBb
X-Received: by 2002:a17:90b:17d1:b0:3a8:a98c:ea07 with SMTP id 98e67ed59e1d1-3b41c8e1735mr31830529a91.13.1796099166207;
        Mon, 30 Nov 2026 20:26:06 -0800 (PST)
Received: from ?IPv6:2601:601:600:2b0:23b9:73f7:5a72:1c44? ([2601:601:600:2b0:23b9:73f7:5a72:1c44])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b56bb13205sm11978104a91.14.2026.11.30.20.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:26:05 -0800 (PST)
Message-ID: <e3be928630ea2c4f8b97c744cc1ae9380087252f.camel@null-ptr.net>
Subject: [PATCH] clk: rockchip: pass the mux mask, not its width, for table
 muxes
From: Dustin Lundquist <dustin@null-ptr.net>
To: Heiko Stuebner <heiko@sntech.de>, Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet
	 <jbrunet+clk@baylibre.com>, Jagan Teki <jagan@edgeble.ai>, Elaine Zhang
	 <zhangqing@rock-chips.com>, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 30 Nov 2026 20:26:05 -0800
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

rockchip_clk_register_branches() passes the mux width to
clk_register_mux_table(), whose argument is a mask. A 2-bit table mux
therefore gets mask 0b10, and because Rockchip muxes use HIWORD write
enables, bit 0 of the field is never written.

The only MUXTBL user is RV1126's rgmii_mode_clk (CRU_GMAC_CON[3:2],
table { 2, 3, 0, 1 }). Selecting the /5 parent for 100 Mbit/s RGMII
writes 0b11, which lands as 0b10, the /50 parent. The clock framework
reports 25 MHz while the MAC's TX clock runs at 2.5 MHz, so at
100 Mbit/s the link comes up and receives, but nothing sent arrives.
1000 Mbit/s (0b00) and 10 Mbit/s (0b10) are unaffected.

Pass BIT(width) - 1, as clk_register_mux() does.

Tested on a GL.iNet Comet (RV1126, RTL8211F): with the fix,
CRU_GMAC_CON reads 0xc at 100 Mbit/s, and traffic passes at 1000, 100
and 10 Mbit/s, full and half duplex. Before, it read 0x8 and nothing
was transmitted at 100 Mbit/s.

Fixes: 30d8b7d43c84 ("clk: rockchip: Add MUXTBL variant")
Cc: stable@vger.kernel.org
Assisted-by: Claude Opus 5.5
Signed-off-by: Dustin Lundquist <dustin@null-ptr.net>
---
 drivers/clk/rockchip/clk.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/rockchip/clk.c b/drivers/clk/rockchip/clk.c
index 10df21178ba4..19f737722ab1 100644
--- a/drivers/clk/rockchip/clk.c
+++ b/drivers/clk/rockchip/clk.c
@@ -546,7 +546,8 @@ void rockchip_clk_register_branches(struct rockchip_clk=
_provider *ctx,
 					list->parent_names, list->num_parents,
 					flags,
 					ctx->reg_base + list->muxdiv_offset,
-					list->mux_shift, list->mux_width,
+					list->mux_shift,
+					BIT(list->mux_width) - 1,
 					list->mux_flags, list->mux_table,
 					&ctx->lock);
 			else
--=20
2.47.3
