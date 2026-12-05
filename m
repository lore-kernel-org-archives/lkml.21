Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491375;
	b=s/x70AIwE7ZVgI9MeK5/T76QyYQcSEmQs1dttiuzJ4gKnUYAMrhBj3F5e10S9DJQGxhZ
	 a947EgIkLPPkIsKxwfCWftpBqhet5cdcX7a73ECFVLplxl9H46rYJebkxpghzVnppjdxv
	 4OCDCwOrslY04+/i9eYHDv/AQatccHSV7vr0MBNIgJKoY51eQ2p6Zie4atCaTd0kLsF/X
	 r5E2D8jbXeEZeG8I1OlHMSnVJPS6BTRC+3gTzufBjdOC8isD21AomocTwEyveH0Tc32ml
	 BYF6kSaHQw9H1lxC9NNaWNsa/NZk79JEszEIEcBOh05Br/1Kg9OaaNozW2aq68lViKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sMeMzEf7xkuSpWsnUVAXUmg9Tsbi9qlCNNlK1EdMteM=;
	b=FOkF7Ts0gR2nb7Z1ps52i9uwKFSDuSGVD8TWlBoH/NlEOm/cVw4QPEWsbLX0A88lp162
	 fOY5U9fG5ajZFsTaaTuX6/JuFcnPA7ivN+TbC0jQQVJ2+Xf96Ygrdl9Sx9RVaXEkiCGfW
	 lgo6LhWIim3PpBb+YjppLKpWiCB1nvhMYv4FusFPZVFcIj3Gu4bA70T8TbayK5lDjp5Sq
	 YYZn0pIq27U+TsihsUZfrY1ntlpIGsTkg8vfl/rd04pEsT+LYTdKgswBjDmB5S9SPCilN
	 XAPVvF1pQikbH+CcryE1GZ+tV4gM8eGQ63tCLQLtznYzWopaHU2EUZbtiVBFYgmWi1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FOc/jDvu";
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CCE606A335
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56CCE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FOc/jDvu
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a07078200fso1118415b3a.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491374; x=1797096174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sMeMzEf7xkuSpWsnUVAXUmg9Tsbi9qlCNNlK1EdMteM=;
        b=FOc/jDvuPIpbhMSdPjpyNeV2w7RLk2wAfnbKX3dR19KU2UvQQXIHWOOA/MOtuuhBx4
         P61A0H2eLCd3jeNL9O7f6S6CVD1i4GIsDetolN2z1rwXFEhNwEH6X/4bswG7h4JaDN0R
         S4N3ZyUYWRbYiya6AV7+RMZztXa5rT9Q+ndZVU+4CECdI88yE+wKm0aV85P7VMfzngB6
         /adli4PETyfyqHK5DdFVRrErK5sC117jiq9JTyEK5+ZnZRvMRmbMaId634pZ6bY2Ukap
         YILRtaJ7tNsfN9fvg0S/hhlryOWjlEKCCjNK220qBj40uay+HIL4Xg9KYkTH5jIECRgg
         qPeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491374; x=1797096174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sMeMzEf7xkuSpWsnUVAXUmg9Tsbi9qlCNNlK1EdMteM=;
        b=bNCvA9FgPVPhlEL8pxLLKBB+S2aknpa6wOv+mgI32Yjdm8nbXYKA+NJlcRA8GOuble
         XYlJ16VSGo4D+mB+DiP/vJaYUyt+TsreV8V4uURZ7tzikUOc/P0MgXgZ5ushMmrtufXJ
         EQsQSCLE56j+Ey84nLGsOnAqwq93kS49dxExO5QWoc5grxRp0XLFxv6nUw5yH+ZA6eAt
         jC85HdD5MISP6Xr0sJKSyghHFIZGH43WylpK8qA2VfW2eQ5Sx7DSw8aQNQdWiWIEgyFU
         /4q8dQnokzJX/TRqCMebSTOQm57SRLZTJyTFu1tiY+/XXhpfIsNVBSuYpYmhcIyNn4U/
         +Dww==
X-Forwarded-Encrypted: i=1; AL+hErFtrIoPMCBqjcfZ2VgxgqdGt+OWaf3gRe02aaRxcjCWqayPM8pjS3oN53zHS9iFO2LTdx/SN/jcsbFg97U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1KmHSv/8YiNvrRJORh4pbKyXMEoLMwEzspnmKSbWHclLaGYk+
	eBCs3hYqEfKEuirS+aUmX1l04HNsjTMs5nu5/D6R3VEEAKnGwadMJuU/
X-Gm-Gg: AZFdTZeEATM4ZjFzgiHTLXT9Plo8lFyxD7Ta42nnv02lppDj0NTX1E/g/iUDPCF1xjv
	UvXyBEVqZmnZBBsU/reRbq0A8wUZIyJOEldrk0aZNWnma+jGkEjeLjXbSPOSMaKrync73i0LfRO
	iSz9tH+vznsRBS3TZdxhnCz1zjadgxYAX/FSdXysvTbMFmr4m7stbs1bw7o6G3x1HhrIk6pqiF8
	rDA3MEjDDTRQ7u3gQ9WB+eUkSxUc0cNiYjKTutTyNxVQE145vzMtH4U5GlY+3/HHDYjSP2aOqJF
	gaKyazvi7/0bdD56I97iSX66XgQKumyv86BTUTjY37UBjPIuhhtz03ewd2pxh0tQtSz/ylOyE5V
	PTz4dC/kbfovY7m2o4i1wcJm/5SxurKLjgyqrHHwpqwbKhOgQwGR/OTYyRAV86VIEsMqTIHb6aO
	q9FOWMLRop6A7xK9frMO87p9nN8b7r/yXcTlSi/WC2ARQ+sw7cxcNoksEhnGQRRhh+qHvAAYZTb
	mHkVRji2fjSEUf+/hBRZAqKBK+L7u5QtiiLmNmyBQJ4pB1+3RZS+0MkUntu5QVkjbZFvWU4Agzc
	bqoTIvPxfmZvf7aKityhog8xsEKN6r74bG+qKoftRGp1VGyzr5Hk5ELsCLQut+hoIj5w2j1BcFa
	jv+wF2cbcx7clOdvN5fwWWna3rdOY/ABnfzE6ry8PeQiK
X-Received: by 2002:a17:90b:1d45:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b5e054c21emr5171119a91.4.1796491373749;
        Sat, 05 Dec 2026 09:22:53 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:53 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 07/13] net: ethernet: mtk_eth_soc: use BIT_ULL() for the required clocks
Date: Sun,  6 Dec 2026 01:21:46 +0800
Message-ID: <20261205172152.3142989-8-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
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

Prepare for RT3883, which requires the fe clock.

required_clks is a u64, but mtk_probe() tests it with BIT().
With fe (11) required, along with top_netsys_warp_sel (43),
the probe fails.

Use BIT_ULL().

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 4099d7c426..83a829bfa0 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -5266,7 +5266,7 @@ static int mtk_probe(struct platform_device *pdev)
 				err = -EPROBE_DEFER;
 				goto err_wed_exit;
 			}
-			if (eth->soc->required_clks & BIT(i)) {
+			if (eth->soc->required_clks & BIT_ULL(i)) {
 				dev_err(&pdev->dev, "clock %s not found\n",
 					mtk_clks_source_name[i]);
 				err = -EINVAL;
-- 
2.53.0

