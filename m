Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663722;
	b=RgNk01ZnoDnJBlcxFsgN8Hy3MYIP6oeWRylBp3Bh7bcpeNFmMqXbh5JZOqmkVDnJsR+G
	 fQ8sgG2qFhOrorN8NE+QAhAYlCI557wH9oYK6IVQf2HKQjJ5UyHeePGpewQPLwA4LghKT
	 veXRPLYvsOO+GNCQFDzVs098kpEu6OzLXYq0iMTm7cl7UzsZaKmiLWh/gM3EFM3k20LuW
	 zwP1fl96DBtymwe7zqakLiwR8TDpH0bblLN6WCujqUn2FrSEkR0YbAHNE12d9gIlEd2ED
	 PsoN/JUXzdmOlcn/uVMldMH3rvrXNoj2sX7lvsXuRkbFddrMtUSevNqbV3VoflLhHRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VJVK29lYXDdfy63ymq7ucWrC8Db7wwtrA8a45xm5pVA=;
	b=Aap1YsZvWih25meuTS7rzgpCWrfzS4jkaaNlH/Si27mvLMPx+GQGluyEzp2ts4i1vHQ3
	 dUJ9bomJAEbLN0mUF9QHC/FTXCjxZ9xY7DPQxLwAzJheYmiUq3iHZCfRN4Zd2xHymY9eL
	 y66CT/aLBvM2+jLnIvssEKmSkmEF97x2cI+q4CzcbCBqL9Tayv6ynZPfK6DH8XLz5vCuN
	 gMeO6wVmsJXHROYNPPZ9w0ViyXnUBJlZj4xm4t7ydWeqsALKib55OyEBoH6KOQZtbZbQ3
	 u5uJQ9wWNmREmJYMO4bSJrNBJu0kEUbxzqXYnvT7UrLGSzlpLYJFI/RG/x0Uehzhekg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ICZHphr8;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8916860A5BDC
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8916860A5BDC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ICZHphr8
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f045b921caso15234285ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663720; x=1798268520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJVK29lYXDdfy63ymq7ucWrC8Db7wwtrA8a45xm5pVA=;
        b=ICZHphr8fG/BcbucoNeIHh9tUwLFLznWHFSaUwoSHXTX5rFf5XpeplUd/FMJzBP6DB
         1FuHJRRZWIRYJf4SCw8z2YTtzcSxCsvOvr4pAEXXKyUyKvKp1O4lULS4BuWHjSqJ485W
         N8kQAFoRjXCI8o9paqXKEZpqRqH8MRTNVQ5/51rh+i7MhBXrhCHbwZlLctiBkkS72oIR
         6shpwbudJ/F9EaILHyCwhmPKgSYTr0G0ufIiavFEE1AIuPtUhGHs29H+IfHhH88Tvvhs
         rQkVGxA+Lkc8o6GVw/MWs5FyvXLMp1hCiqBHxbBfzE99cFgMVYVxGPgiGO7q5uUlkUhX
         lFdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663720; x=1798268520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VJVK29lYXDdfy63ymq7ucWrC8Db7wwtrA8a45xm5pVA=;
        b=cYCm/iS6+1Av8Oc0FwVgEbGZM+vi5xeW+v+C9q/AoObARE1iPQJzkPE96GLl9Uj3fA
         MVsiaiaHQZ+I82d/qGw7Pt4HBniUSBCyHTJps4zmUsOKgRDGyB0yMT0RXAmQJzsfQC2F
         APA5p/vI9IIfCzATPEfvXwMHLhluCUFJgdEAz8Bhvo1HPU3rsSFinGbzCyIJWTvcgrnc
         XLEAEneaBSCGf0L6bA0xcx1/vtIaYOyDzt4RSkcjgioHf+tRlhcZbPdgD03pJncZo70F
         cXiZ3eGNPGHwTAyPhrUy8vNWRjFb6G65cE67j/rtuohAK3dwTOgjnYEbQ1qrtlP8rjOy
         T+lw==
X-Forwarded-Encrypted: i=1; AL+hErEiPW/2PBs2/vqXDagwolS9Lqf02qfGUZ+gmvTIZw6aTHSWLaXqzBUyOk2vEvRTJa7LxdA9p++JUt1xoXI=@vger.kernel.org
X-Gm-Message-State: AB4q+uENtUdbmKchYCxx/emzvE2nysvS8gSDWagSq0a+7kuO19Zkupbl
	YA1LV8RGcMeF5BLSNf/SdUTMRHXEbRYGso2UT7SgxjL3Qt2RDh1GQxSnSZ4aaFR5gb8=
X-Gm-Gg: AZFdTZfsMzxtNr0rbV/sA2Pil2qEaf3CH5xnkd7k/w1uwYh6ChF6lX9SH+LcB91dHh7
	u2yDQBro2VpqM488H4hh7IfYZupg+fD9hA0BzRfJ6zejm/RB/8VhS7rsrV4+HWizDaLiZlWlPIb
	3x0XvaOIasSLYHIkW9esXajBoC6HoxyeSKR6pweZe2qN7aYXAucsnD0qXM4EdBTaUpPoR9Wq8MZ
	FbiK7dNMxu3gfIy2oPn2qjzxZM53z3o+HazkJK3e6Ey98srMKq4cclBNmo2Z2P5yyLE/jGd/+Qx
	XbmSmEO4qLr9kmMhplzZoNIAjQ3W5MJl0T5bWiSqYfq7dnxpTc0YzcEtE2mv836hItROr9MOirF
	DbaDvJCVWbbmcOB7wU7OtRzUQQZOret95Uwr0hVLTT+sFlMJ18jdo6Hlt2a/YnK1XhQ/G75OQ04
	/zYaGSuxDPxuUQlSZCMgaKOdqxYXNrt3FiNyQQr0EDNY+rFBP6URAGAHimUEhgvc8NJoqNqfudq
	DyGiHlDjGYwHZXWRdK0tfS3gho5GDy06LJoRYtMZ5BX7BJeBFX73+WOhs5gBEs2xo00KPEC3vc0
	1UR72sxAftDWK6tdgIuhyWa6MfvvDnrCzU5vRTZAvnoiRhnD4qiEx8V+NcrGxeS1pap/iBjjadN
	xs/pqhvklYMwNX/qo0e3xZzq6nR+MPESM5c/B
X-Received: by 2002:a17:903:1a08:b0:2f5:47c4:7f84 with SMTP id d9443c01a7336-2f58ccbd1cdmr7797965ad.34.1797663719925;
        Fri, 18 Dec 2026 23:01:59 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:59 -0800 (PST)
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
Subject: [PATCH net v2 11/13] net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
Date: Sat, 19 Dec 2026 07:01:45 +0000
Message-ID: <20261219070147.2228631-12-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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
priv->aneg_pause to true, and ftgmac100_open() programs FCR flow
control before starting NC-SI and calling phy_start(). Commit
e24a6c874601 ("net: ftgmac100: Get link speed and duplex for NC-SI")
attached a fixed PHY (ncsi_phy_status) with .pause = 0
and .asym_pause = 0 without calling phy_support_sym_pause(). Because
swphy only sets LPA_PAUSE_CAP when state->pause is 1, the fixed PHY
state machine immediately resolved phydev->pause = 0 in
ftgmac100_adjust_link(), disabling flow control and triggering a
spurious full MAC/SCU reset during NC-SI startup.

Set .pause = 1 in ncsi_phy_status (keeping .asym_pause = 0) and call
phy_support_sym_pause() on the NC-SI fixed PHY so fixed-link fake
autoneg resolves symmetric pause matching the driver defaults without a
spurious reset. Asymmetric pause can still be configured directly in
FCR via ethtool -A <dev> autoneg off rx <on|off> tx <on|off>.

Fixes: e24a6c874601 ("net: ftgmac100: Get link speed and duplex for NC-SI")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Changes in v2:
- Switched phy_support_asym_pause(phydev) to
  phy_support_sym_pause(phydev) to match .pause = 1, .asym_pause = 0.
- Clarified swphy fake-autoneg resolution and ethtool -A asymmetric
  pause control in the commit message.

 drivers/net/ethernet/faraday/ftgmac100.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index a11839fde1b7e..6e2ba3dc637ce 100644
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
 
@@ -1947,6 +1947,8 @@ static int ftgmac100_probe_ncsi(struct net_device *netdev,
 		goto err_register_phy;
 	}
 
+	phy_support_sym_pause(phydev);
+
 	return 0;
 err_register_phy:
 	fixed_phy_unregister(phydev);
-- 
2.98.0.rc2.307.g244b56dba8-goog

