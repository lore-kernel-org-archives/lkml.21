Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689417;
	b=Te2DqHKAkDM/TAKwT2ahdTjOS94iZlmbFLt/CWaNUxM+l/hJrZpBzdgleN3doZgKCb5h
	 TN8wGD1d2H4dUByNuJ0eIFdPEMuZO8j63bP6lf1evrHfdjAxGcbbVDHI7Dc27+Y6GtjIe
	 FKS9NXasRQuOouCtnMj5cjsj1yDu86A3APpmNHKMsMw1/Y4isUMmerfDWvty+giUXHWBY
	 +/HjDNLVoVDTJDuzbToflLvrHgujmqeHzdQhB13g/De1SDlWNSXZKELgl7pyzhdG0+2QA
	 KhGU3OnGG/GT8+WGcquSPx6Y/5XhGezGg1IUSPEMFuIS/cA7M/LQzuvOB/8nHeOkj5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689417;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=bhnlXi91bBU1C4AjhOhN9Mt0gIivyaJH6qMKVBB6EJc=;
	b=CLEEXyv7Wwd7MXF0vzdjJKECVulJP8RXj5hgpV1Qn7nPwpQVQm8ZycN7pDixNIieE7Os
	 YsWs87Old6lr6m57sU8+dszZbXKUUwHvhUiWzbb5L1ttukWsLETbNSe+KghfGWy9qL4PK
	 nhgIlERHBWZN3pBu5HNWLsv3lxjJIBGftYewIoW1RKYYN84pBpmze/5T6UMGhwER7sY7V
	 T0K0hZNJEogbR4Di46OVNv6MegB941MGmMpy/KFTrZF14x9hZuAfnYqGXKgclFbbT4I0C
	 6f3m9Z3vBCOVuvxCM1al2Wt8ltjK+h3GEiN1lfxB1dKHS6Vgo/j6pAklQWl98vkADgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EBB606A693
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20EBB606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94a440c3a02so353293585a.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:23:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689416; x=1797294216;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhnlXi91bBU1C4AjhOhN9Mt0gIivyaJH6qMKVBB6EJc=;
        b=VFjhxpDNayp/tTS8gA0av4aZQpk+6BsFUBV3TefFz0FlNixqoHz67wHOyN+n8rDJws
         jesXb1UiDk51FVaG1f572OmCZhH4gYz9Orixm75oBwES+vQ0koju9VPox7j/RsYnhM+F
         is5YMSA/SaRoOX5gnhNOI2B04XWK8BsVxIts3D4QUyqBFuL78kIjk225RZF5JPjm0bot
         eDAzjm2a4LlsvXpb/nGlPhE6juaKyrDBJC/iBOVVG60umBEU8QFdTAkFDjkXn6YZJjRi
         rbRyMFR2IzX+Pd6zaPgBR8RuHzP46wVpFrG9fZW7PXY7kINRFjYKaJS/K2zzvYxang04
         oLGA==
X-Forwarded-Encrypted: i=1; AL+hErEd6T6BSzX0hngJ1ESK2nW6MToVnMLs1YCq9wxFL4vF3Bozy+fa5jgCkWF5LzDLmqqefPE69MCXyYuwE20=@vger.kernel.org
X-Gm-Message-State: APuU4Z83heAw8+knW2TTuokULb3X1zZDwYaGKUSwDdkLbNIrrOi6kcy3
	wDwgQPprD3mxu6u5S/OUqdbQp1MRVkcFt3cceGSNKtYayTTXmUZEN52m
X-Gm-Gg: AZFdTZfvuOyzOX8pXII8F2YDiwe0rXZ3I1E198kwVgo5nyLdE668Erjz/8u6OLm6d4/
	p+V2kLvotogpKGJxdrE9iftB6OsFMr8MhRMU2FlTaM+z6yiDGqwQT0kmXPn+YqiPFiiDXsYb45l
	0fQtq7I/wbGRJlGPeZrO5482bdWVEgyzoVmWxGbNYiNg7vki+G1hYRQ/9okmYLsUDtev926oTPT
	TKYLX1bW+HGQ1FlxQ6nz/47LROtK+0x6O0PWIyER5twqJqy87+0gZ6IzD+xuoRVM7OuDg0r88Wb
	+r/gUoUpK5zHCVW9hIyRDNweBr8awRZKlsuiyUvH2sgE0ScrCDUely7cWopJs8ZAs1Chkrcegud
	w3icLqGHdPAYSnWmn5CI57AAHO/elR2kzV4xv4SDxNuW14A1y2AldRcch0eOz/vGB+2sDFuhwMg
	srTbxaoqzMgW8bBLUsFKRqVK6Nb/yyAOobpFcpsrXn3LC1RK62HHhqFBLXAczNosdCIXdEfVuqw
	bCTUgD8V8udBJYPtGPVcCScfGaRQ3k+hKp0CgCZS6NBhZnh02DZ3kk1Qa6QHINf8RGmjp1eVxJ6
	FCCQm97ccFga9xlgwwlY6YMaKDapbd4ELYX58fV//EnjA6EFnlHUsdiym+vHq+KN/G83U7VpsDj
	ZLNz5rGUQQ+7wqzaK7EhEb0lRv42zaElyJ4pAAfZayFNBObInsFDKJnzzk6JxT2dp5eVL3wLMcS
	64Ec9Lhrfowest2QJQ4rfEX2Cdxxf8bvrC4mEmk6O6Hj1a
X-Received: by 2002:a05:620a:46a1:b0:94a:70bf:23a4 with SMTP id af79cd13be357-94a82807145mr1801123485a.50.1796689416216;
        Mon, 07 Dec 2026 16:23:36 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4b93efsm1046287685a.20.2026.12.07.16.23.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:23:35 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 07 Dec 2026 19:23:23 -0500
Subject: [PATCH iwl-next v3 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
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
Message-Id: <20261207-e1000-phylink-v3-4-c9976c2047b7@telaak.dev>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
In-Reply-To: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The MAC has no LPI support. phylink only disables EEE in a PHY when the
MAC implements the LPI operations, so the PHY keeps its default EEE
advertisement. With EEE negotiated, an RTL8211E blinks its link LED about
once a second while the link idles, and a link LED offloaded to the PHY
no longer shows the link state.

Implement the LPI operations with no LPI capabilities, so that phylink
disables EEE in the PHY. With them, phylink also tells the PHY when it
attaches to keep its receive clock running in LPI, as
eee_rx_clk_stop_enable stays false.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index 7a23cc77e230..6c8b47f04a32 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -1076,10 +1076,26 @@ static void e1000_mac_link_up(struct phylink_config *config,
 	mutex_unlock(&adapter->phylink_lock);
 }
 
+/* The MAC has no LPI. LPI operations with no LPI capabilities tell
+ * phylink so, and it disables EEE in the PHY.
+ */
+static void e1000_mac_disable_tx_lpi(struct phylink_config *config)
+{
+}
+
+static int e1000_mac_enable_tx_lpi(struct phylink_config *config, u32 timer,
+				   bool tx_clk_stop)
+{
+	/* Never called: no LPI capabilities */
+	return 0;
+}
+
 static const struct phylink_mac_ops e1000_phylink_mac_ops = {
 	.mac_config = e1000_mac_config,
 	.mac_link_down = e1000_mac_link_down,
 	.mac_link_up = e1000_mac_link_up,
+	.mac_disable_tx_lpi = e1000_mac_disable_tx_lpi,
+	.mac_enable_tx_lpi = e1000_mac_enable_tx_lpi,
 };
 
 /**

-- 
Git-155)

