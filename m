Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584226;
	b=l5GSiHBZfW3xKwUaVlE/GSmGPq8avozuQlmflqgGqxcwbDLsz5X+sNu8LaVFJaPNV3Xv
	 lyLE+PvdfrVvy3AhXqZiy0ImdYfVzzn4Lyr/7loIgY8kwBMx7E5N2BQQ5pQjalDcgXjOT
	 Y671mIfOvJdlliRl0zfPYAvw7PQ1g1sM6DHkDFxBNZL98JlN5tu/tL6KsogbRXPhOlrah
	 ASqJasJ+0Mq+lF2bZcW5uFxe2sL6CEL5/CXE478HUnEdGiOTKUL4hepKOKq7+vVbGinpc
	 38xLzhuhkrUN3HGDSYDcJQL4/XYu9+M/kiBtsOse88PUXK2kbh8rVhC5dGe6UdjLz/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RAZ+DjsZOJtJKpfJH3Y2T9TiE2cE8LotXUOBpS27dYI=;
	b=LXS/UNmQT3a6WnA6BXWqi8Gd/jVHizza8+sSzLLHihKKtNlpNJC1ghT3WqfnwCisAa/O
	 aCi6BPx/2nmF7AsYGmST8/IZLvh8U8HtC3/ccpcaI7Fs9RrIzhwYvQ3684dXaSnYb+rCA
	 1A1PiXPo8ArAbKTbSC9mKEs9aBpUSc6sVmVugFYte2A3Z8E5vmGYDWVAlX4VvyN7dpKAT
	 LAvwktQ7taejpSToH3WPszv0njWPhZ4CsakXXLgCcoObFb1zFEypmz6hd4CZWkhUxTQ33
	 /5NL8CzqPOjS/NFqvBOxaXlel4FXTjMHZ5qOyUH37kjgyC2WCFrZbO5A3n7oUW7BxXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=LySqBaz2;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6EB60A5BC3
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB6EB60A5BC3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=LySqBaz2
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso709915a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584225; x=1798189025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RAZ+DjsZOJtJKpfJH3Y2T9TiE2cE8LotXUOBpS27dYI=;
        b=LySqBaz25+DhHyI4/bybjcbXetN1pdnhWiAUpZhmNmU2x1AOOvbiqxQGfg4MGaEexc
         Loz1Qimwt/+u/FwzoiDOx/VAJMLo5zH7OXMbtmcq4qoB/pci+modl7ndhCaX8UFZwqcK
         AHr1hT1cZZmuZGm4A2O7G40rtFJwQz8omXtjvJETktkgaje4aB48fQS/kPLWlKS0u63I
         yJY3GA2XQj/ChFO47sgjG+OxEUgyNmR7kVeblHNPPQRuehz9JV3F4+UPl+UGTNKK9ZAf
         rKchAOxFb8EweQ4V8tvmj30x9BkA227LXwENvczIsbATvKTniI+edLSlDzKLhTW6w1/H
         /zew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584225; x=1798189025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RAZ+DjsZOJtJKpfJH3Y2T9TiE2cE8LotXUOBpS27dYI=;
        b=u/1vwQpDSvvkE1elGKM/AZfDqhggV5BR+2Xt742cbFeM21hGam+U21m0z0G840TykL
         vTW5VbPHo022+DUmS9nZChEAcx7p/ilHe3ezfPf50lkbSf8wmCyALMnPZ/s1OzQKTFy3
         GXcbeDM1AzrK3jrElebtACGCMn29DbvHhKwo92PhiZytz5A857tNbA+f0QA3kuOESlEP
         h9wWoDlkC3Q3IEhxpULbvqgPbb9bbaapeR0nqL9Qsrk6DZHdm73sHk404n4i4Mf4q/DY
         ny+fB/4kaWTyjPWVWzw8gA4j7GuzNsGVm/qm5XcxEbUSKughvpnlZGrwl2mmWVDeH31b
         55zQ==
X-Forwarded-Encrypted: i=1; AL+hErFodJb/F6zG5VPYDXHoQPiWx5DNZl9a7Jhc8Lzec6xERC4bEsvQLMdZyZn0q/V5fYK5L0hQIfzgdJjy8Ho=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8qEBI+q38Pfw8fNgeHEuJwnQNpM7qeU9dh4l5dPw1NlQ8wDzn
	TsEIeEp44E0lV+tUqa0Pctdrdc6tL/GI8qoBPXI7RVXa4T79+qkRdF/zZ+yvp3cL0So=
X-Gm-Gg: AZFdTZeLQmx+2GXMB30wDOLBaDpuRSpJoY6JSdmDmJHNQNpRkxS9Zvnc47qwN8ZTI81
	LeKX0PcwTCDdMzEqBTkjZOHTFM8VAieEvFwVlEcpwC9jXBWkcKhfehrX12VZuSefthzgATeOYAu
	Dh7WbxOx5idkN9Fc9wTSzWIj1+8hkpHT7oKKROxGgJo7GMe6Yb0hv5AT6PVZgn2+WcQfWkFh7Nd
	vAMAm1iOR7poVeClsRkEkpdjdGPlhgecd6NNJm9NN4fURDadJof1Or9jgj2W8OKWvTJ9VjyQP9J
	uSQISNV/Xs8KBaE8YOOnvmRSlbg6WRHEhsUTugvYcIVr56i0ObFphmQAlvRMS9UOQc9ve9TUrsw
	l6SgmVH99o9oX8+zy9EDZozFJiTSlY0WO8q0Ynr5hJSdyanisXWDK9dLKrGgBRo+acGgorJnKjx
	ex9tY4AcfF48XBYNjYcm1LuQibRkM878pW7dEbaYR8QUtfMmGPMaCQ+fcjwh4V5DbaO2YR0zsDi
	IabBEoDoswxoQZ84uUJJ886DKDeZkU6UVPxIvBlFAJhtobubHBixrkpgCLU6jkRNYipKPPJv/5t
	/owpy9F3yVfD104UU8F8A7s8ecIZ4ramm4+oWDsPdcVlkzhJW96drSFizc8JdXhnPrBMaOeXmI4
	44eQsHY5zXZmUuVcJou3mRmHZAO3nrsnbcpqZ95KJi4vAEpWvrY0gmgME
X-Received: by 2002:a05:6a21:3b90:b0:41c:d451:a05c with SMTP id adf61e73a8af0-429e2d01ce4mr5090938637.0.1797584225373;
        Fri, 18 Dec 2026 00:57:05 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 11/13] net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
Date: Fri, 18 Dec 2026 08:56:54 +0000
Message-ID: <20261218085656.3904602-12-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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

ftgmac100_probe() initializes priv->tx_pause, priv->rx_pause, and
priv->aneg_pause to true, and ftgmac100_open() configures pause frames
and speed/duplex before starting NC-SI and calling phy_start(). Because
ncsi_phy_status set .pause = 0 and NC-SI probe did not call
phy_support_asym_pause(), the fixed PHY state machine immediately saw
rx_pause/tx_pause change from true to false in ftgmac100_adjust_link(),
disabling flow control and triggering a spurious full MAC/SCU reset
during NC-SI initialization, while reporting flow control off in
ethtool.

Set .pause = 1 in ncsi_phy_status and call phy_support_asym_pause() on
the NC-SI fixed PHY to match the driver's default pause configuration.

Fixes: e24a6c874601 ("net: ftgmac100: Get link speed and duplex for NC-SI")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index d6a116fac5e70..33a8fd47cb086 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -68,7 +68,7 @@ static struct fixed_phy_status ncsi_phy_status = {
 	.link = 1,
 	.speed = SPEED_100,
 	.duplex = DUPLEX_FULL,
-	.pause = 0,
+	.pause = 1,
 	.asym_pause = 0
 };
 
@@ -1955,6 +1955,8 @@ static int ftgmac100_probe_ncsi(struct net_device *netdev,
 		goto err_register_phy;
 	}
 
+	phy_support_asym_pause(phydev);
+
 	return 0;
 err_register_phy:
 	fixed_phy_unregister(phydev);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

