Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755890;
	b=JK/9Wp69fyogdavQWOAa5ceScXgzICVh/mXZZilEr/peLLAYEEL65VsqhE9xMJSeEUMJ
	 deAUKgEqlEVYOeroFXxK02KVteQrbb0UwUnlwTUisMTHf3HVoDUComGE4B1nfdK2vkrND
	 xHbiBHhtQPr7klk1rG4wCpEPEMxcismO/VCSVowhjspz9I8+gMKkS8AnyYIzAhWP2kxXL
	 4c6j7U+PWuIaLHfLsIRj3DM30cFKma05IXaBd7dS87F7rDJQZ1RzbZw+csIEuBiTl0Y3r
	 3NVipQRJWSTX7n5xFshYafOJuwBDHlhSBw81qJeU2eZnp8WslHUlo4gwHvbYt8+fWxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5g4iwe6ZGQRg5lwIanemLFNdzqbm9ecVJl2crw+yaPA=;
	b=bZ8nJsdVu6F64PphRi5JerRaPf7IHoaDRa+jGFwMpx0Z+K1DL5BmNCa2SZmT3uO+y9ly
	 rtlvYgNGqjJ81sxIriwv1mwPBlBvt7pktU0m/TeRouMb81TZJ7fwgCEP0GlBMU3tMwrNZ
	 lfCsHI0ON8IElpBfxNDW3E/CleYVumcb/6FLDW3PQ2gtj4JvxZaNdW1cvdJWeFIqWX8ki
	 +xh6bV/mxO57xYxSXhvoDgiLsVusqMRqjWfpdvOmwAs1pcc0cYOBvSO3wSBF6EEP4n0pI
	 H/Fp8XjR6OssclGsphKTBiQLOnztYplrJXC9lIupazWcgXPi3aj9Lq+Q9qHjo6lNGTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=urwrSK0a;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A636606A693
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A636606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=urwrSK0a
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f715bcb8fcso2023735ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755890; x=1798360690; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5g4iwe6ZGQRg5lwIanemLFNdzqbm9ecVJl2crw+yaPA=;
        b=urwrSK0a4k3SgAyHc5g9/6YlITLhK+Je3VclD1lE32SK0fGLD8Lq9DEjTeQwpJ7W/H
         docP88KHBfSDcrYtDxU8ACYMXZt/VIFv/MZJXf1E753Dx+jUf4P7EUi05skvSGcABGcM
         8TISUKYm17Qo7zbotGQlHVYbozN/Y4XPfIDUo0pZg3fnERO/j/zPvP8bw1G7+e95V5SG
         4Ic6RSUSnp/k6yaTTH96O+RbW7zT9xtQ3rtqhrQdFc24yPxR6bJ6MXiNkzOduSpyOrRK
         EWGpZ2kGOGEe6kIJhgr0VQGWZlDwTyHV+KAmiDJAf+UY3msIRXl2kZfrt9YHnlAWFxRo
         0zvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755890; x=1798360690;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5g4iwe6ZGQRg5lwIanemLFNdzqbm9ecVJl2crw+yaPA=;
        b=BeZDYV5kdzWxMUGzmXbAjLh6jY/qUrKy80XCxQ3YFVkbhXpw7y9kn+xSj/g3DWSu1T
         on0b0VdvtsGufLM9IR7hXW29Dt0xKXorut0j3VIzBWs6CPFIBueTj3Mgh4XISuobrow8
         t/zXAjhdG3RIFnEFBmZ+HcHgbDt+M/u3Mzhp2bYs9q87F8udsjAqiEc1ZrL17j/eW66e
         v8c4SFG/AhoGQGknQCbvmBaVfcxnbEnNFEDAKDsqMUPwX5ZMrosQR3nuOmOqTzayFRcF
         AmaVdP0JLwpAp97iFt86juoN2aaGiqU0Q8I0NED7N6XH5r+iuS4gq/szkYqV0EMahmfK
         vmjQ==
X-Forwarded-Encrypted: i=1; AL+hErGqOF8jiobuCI4YF5fpo7zwUE45ROMAAb0yu4tr9KZfaYLfE8FptH0ZgNrYpGU3V1jqUUiP7DbtbkeSqn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFshDODib37BHouPR3kjDIar6Stad3BLQ1uAs3x8+LxN9s8qvVr
	7A88+L+C/hbrHL+KAEbb0tAnNxpDkG3J0+JQdzgSPKijqCGqbYbrFHx+8ZlINq3PL5M=
X-Gm-Gg: AZFdTZcLelz7VfU7/Y2ahpNFX7I/pql+7aLkpJGv5ou3QJiWxz0EQkWNtfuIwp7t5v8
	0Kne4IkgCZ8rLRhx2rXdLXAKQor5UfQL/JqXlSegPAM9obq9iogMzfxMONuXAiGKNfRyso5Kq54
	nAH5fzdfhN3oSZtGI9edkhPsUSBmoHIHQ7h03WkYvzHsZLUrSsRLE/fTQVikKPZ+fWDwmbmfr96
	spRmZkB9SXEYeOXjLs5IsYD3LLmVYOP3oHKuHrr3tRnnbcr8Wn9POe0DAMG+VjgyaLy0S4m58OF
	y7STFAeCUO5OuH4yncdnppW6v9qHjRpLArX62oAebeZcF9f6V0i4ZLKGmqfDnEFd94Wc3tBU4Dv
	RYOy4YYxVh0Cttt3pfYpvkxdJ917wcrz62sMzQG6MGxmpyXebAG+MOKc/hhK/ywHic5CJu54dfu
	ZTmIjIdtgrI6tXDhx/AkyzY9zwxxrbryCOHo2Gzi2NRBZ2o/Ti2MBFtIzCb+/pwUj7oLniy56Gg
	vT6U5UQ4kisahTHgv0FgFL+dArI3JGYAlDQIyQby/9OfS3HjVJTtFABToj9qofEQ+KS5DyLIQ9U
	CoYG+1eOt4rKSox062Hhfa+3VRUqbWthpCx5QrAy+LHDzvIlkLeCEnWlV7q4wHQ5LoX7DPskHl4
	EHXuDandKtR7iCScveL1mMi7KzwZZKbccaJQ=
X-Received: by 2002:a17:902:e883:b0:2f6:a2:e62e with SMTP id d9443c01a7336-2f600a2e738mr18706705ad.6.1797755889921;
        Sun, 20 Dec 2026 00:38:09 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:09 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 10/11] net: ftgmac100: Guard optional reset control and phydev dereference
Date: Sun, 20 Dec 2026 08:38:01 +0000
Message-ID: <20261220083800.1-11-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ftgmac100_reset_and_config_mac() slept 10-20 ms and called
reset_control_assert()/deassert() even when optional priv->rst was
NULL, dereferenced priv->netdev->phydev without a NULL check, and
would pulse the external reset control even when the MAC hosts an
embedded MDIO bus sharing the MAC reset domain (Aspeed AST2400/AST2500).

Guard the reset control block with priv->rst, !priv->mii_bus, and
priv->netdev->phydev so platforms without a MAC reset line or with
embedded MDIO skip the reset pulse safely.

Fixes: af350ee72e9d ("net: ftgmac100: Add optional reset control for RMII mode on Aspeed SoCs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 565bda9328146..b0c74b3392a7f 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -164,8 +164,13 @@ static int ftgmac100_reset_and_config_mac(struct ftgmac100 *priv)
 {
 	u32 maccr = 0;
 
-	/* Aspeed RMII needs SCU reset to clear status */
-	if (priv->is_aspeed && priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {
+	/* Aspeed RMII needs SCU reset to clear status; skip when no reset
+	 * line exists or when this MAC hosts an embedded MDIO bus sharing
+	 * the MAC reset domain.
+	 */
+	if (priv->is_aspeed && priv->rst && !priv->mii_bus &&
+	    priv->netdev->phydev &&
+	    priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {
 		int err;
 
 		err = reset_control_assert(priv->rst);
-- 
2.98.0.rc2.307.g244b56dba8-goog

