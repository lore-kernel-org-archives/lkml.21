Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405752;
	b=miKL9AooVdridaCa2e02khy4z8L4DWqzB3KNGK4qZpO3lTq7J0OfvmkE0WGWAq99WAhl
	 CIwkBMXE34aLWCCu/duTmBgU6WFFU3m5dLmcJZP7a9GE2FqG37bmwO2kq8KPiB5E8Bo0S
	 hPNZE4MUL5Cz4HqR7ZRU/ECcdfwUPsEr6lhbmSsmOC04p6NmtQR0DvoTG3yqO/HpESJrI
	 MVdyXZXh/iQmSqJNGWAia3GybvUfLsZ80zrSLb6BI7pvqE0ZL5lwigp+R+yRpMkspQ+VM
	 Qz8e6LnvFudKzV68HzWYsGEDcyLODT1DtwrO6o0PZVvr+wsMk9H11RkXsZ5VRhs4jCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405752;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=eeedDOnk6WK0VsOr9RoKA/b0Iwg6MOKkzfXko0UhrnU=;
	b=x634KouDEig4Gl0mOkIxJXm7OGl2wrT64GT2QY35gomiUeBKK+UynL7/Yt+8T3BU+n63
	 +4lIctkFERUuD+R9olULITYccRJ/QmiHzUazxfaOMapjulo2pCJiC6VPhJoMwUMb3UvnB
	 XAfxfqkGrv0zKrX+n2T9M41W9oQ1Xw5tx6iGp7Ck8KF6nsKSlGeKA7wi6JZ4emHQtPgSP
	 nyi6+djnPHvbmoplqooy3U3RgmD8EIzgAdONSdGFN8IogRhhfOavoWFsRkHJ2pqEBQxNH
	 kMO8h0pAhTTv79Op6CThNF3MudmVr1Fm4ATt2tOadmwirGiWPnOJKQ4YNyd06SP7Z2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81EA606A688
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81EA606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921df7e7f36so19260036d6.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:22:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405751; x=1798010551;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeedDOnk6WK0VsOr9RoKA/b0Iwg6MOKkzfXko0UhrnU=;
        b=ycL43miKdO26Ix8xGwlPWkIbP71N3USXfAFy/wxdafYTGwB0J3gWVXNJLj8xkHw7dw
         wqaJWnGQK8TwaNR8y5WO6TkLOiAuKiAGBA9QdJ/5Te1P9JuinaHsEalsF7ohfuLEoGS2
         NkvPjIgyjtPKmJAmuMObgYcNfiFkZR/Bn2y12Ngnvp2z2iY3dgwfrRyukIuA3WiYeymW
         5mhrxFPbkis1+dBGyxYls8Mlk4OYOxP0ZfD8BZJtpYYt6Hyaji2pL/yOFOcxtVYy7bWq
         TP2cPP8TrBcG26uRbof8mgCTf6H6OCNtrKVg35agOz5Xafec88GEV41zucCenpg9Fct9
         fdfA==
X-Forwarded-Encrypted: i=1; AL+hErEv4e2vr3rlw9/qNgyiE9JV3yknXcfPa2fFUcH1IVBT1W6ZSS8oCo7KBcE1hT4XvR4kN/jEBRVjTlzi95w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+0WcY57WtY3pIRRc/trhfk5id2X70oA+dvQEBu2mdEwj7SZEN
	dRCLk+ZJjTuW5rTBIrI4CONdcrVBQuG72oKvMoB7VPurpLhNeA17R7D1
X-Gm-Gg: AZFdTZfWHRwzwWc+zTthRMYUgP7WS/ZsJUQzLO4F+fg8BiG0Ew0m5dCoO/MQbpMLedC
	KJ7qFTulRfW47zuBngv0gb97EIX2aLwcTXcQQOJWM3/EdNCRgdNACn7TgON//eSP8hZiBdtl+2a
	UMshbm33rEFfuuiSyttJ48btWoRK5ksQag4TvTJHWxUyDcQqGkQeqBzz644+QvmG5lRp7xuBvW9
	qwAzCDSfv1T6q3PfbZe5Mkq4dboXzs7Xr+Tt6tcqWhfq9zvGEpQKMgVuomkQx53fZg7QDiCzvC4
	aewFRU45oMQy8qeVL1jNeLNYIPiIj9giDTAFSNLGHKR24SACWozUiQ5wA4lxb6u7Lgu5FtHq7YT
	0BpmGUvLUs/O9f9ZqmVBdGiUjbwjG87NlwH0SpCip73KfXlyjmqY1S6NIT2R9rZAmeHErGaMwpe
	b7D4NexntbqMyzxM8417yN6iR9+1z/6qbSs3RQepj6qrWNc/XFfKOsKZRmCDObd6lV4ocI1qstm
	0OG2fSh470Z7Oci/A5YC+TK0I/neTBu+XKwqoK+euU9jOK8d6V/29pouaPGmYUJpntIbp6h5soI
	PyYi7TyJ9ZguZ/OiOJ1F+d3tM/yF8OBYCwcgGF2Tip8Q4d0af05gUsHX5FsuMVgJJu9ibswyAq7
	ztRtzCi7IKFMdDBnZ+Lnsi5/19VekmjWYtY59cdJT7fKWmz54whIYgPxugIeTKa/+2v27gSUKKz
	/k8CMU9TUL7+bSS6Je6pAR9158I9eHAiebGYWC8QKMXBWlPQ==
X-Received: by 2002:a05:6214:451c:b0:921:227e:e2d7 with SMTP id 6a1803df08f44-924358a0480mr29904776d6.43.1797405750822;
        Tue, 15 Dec 2026 23:22:30 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581e516sm12852896d6.27.2026.12.15.23.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:22:30 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Wed, 16 Dec 2026 02:22:24 -0500
Subject: [PATCH iwl-next v5 4/4] e1000: disable EEE on a CE4100 PHY under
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
Message-Id: <20261216-e1000-phylink-v5-4-61d881e9e2c7@telaak.dev>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
In-Reply-To: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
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
index e593a3a7ff7f7..bc80a5484ff98 100644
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

