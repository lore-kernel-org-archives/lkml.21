Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755888;
	b=5AqNrkG8iF9ASP7GvnWyEqtd8V9Svy2/JO0clSrIL8Ekpz4BrdH5a/W0IfDHPl4OtLVo
	 ma/jlYSeVzocSSuLAxV8aq4re+FtOwgsZXmlxVeyNd18HV9OOnUVRAIGDr1feY7dIKsmv
	 eN/SGAZ6N7I7kaPra4QCPjJCFf6q5j421K+TG4b1l7/njkOSDdKZ1d5pHWcmobbNLsYSB
	 lnb4LSbGtgQfp5b7psj7EMywYeXU8soj59hh/YUEpqHE/kGfAHeTPoOmdvqO361pMuavH
	 pwgUwrOwNDPZkvK5E+fqc5izWfAsneMg2WS1TNCXId0UegzrkkhNYsPcwRFW3NH473g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
	b=VZIKTSHF1pJgWLd4kWABOK+07x6G8g0IYK+dw9F9PILbQQhIz+hY6g8+1XOGCjjZ4zK7
	 ygkccxcGkt71NMfmJONliq4zpQ35rVywZ1Q4S1VELoPa21SDArYhO7PCTl6hOjbiLO9oI
	 tjxVLNlc/RNrFyCGOmP8tyaFYUWlP/jKizb+f7W0tVu7uS96CGPVQkmOahFcMqbiiqfY7
	 IIMvLMQ13JeLmKU03IKgA3WKkaDQqdg80Px77R235VAqUfrKZhEJN5GUc2xaPaRX+LcQ2
	 TnFooRbPrGOgF9pPt8/Inhy0vjzYa8dyqpWU5M4HA3BGGDIJVQPeBk4JzllqvpUEilw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=dQzjR4P4;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C55160A262B
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C55160A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=dQzjR4P4
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f721f49a7eso797705ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755887; x=1798360687; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
        b=dQzjR4P4ZLqlb5RotXdVZx6BlQuX+S2a5zQ/RXaLSD6U+NUZZyrAkBLxNuMAOH7VCG
         q18DcsjiRh+bvdUIA4WTjBAR/FWl/NZj+4Yjlot6XD0cdSPCY9uAHtkXc0toyvT46Vkf
         MYSjmdze4P9uq2MrjIKbJYbfbWxg9c2cPv2YDoOSoRzQSFu+wEUjeR7khEzVy6yzWxW9
         oWSQ5x/RWm1vrO6eipDkwe7HFLoYKoWQdSF94Nep29WKpiS981nNmaoTC8JB1PUoSDWs
         hbCA0XaDetUGYrCq0UzCyV3BDMdxT2JynW0seU1VVrwY6RMY9JKCe5VHoFbvoB6BJ3fE
         HWaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755887; x=1798360687;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
        b=NsTt17SO8sSqXxeCQH0Ya39nmV+qopTJVe9rajIcMHRvRMEtEgeTFRFcfa5GecT0Yh
         49702DuM12ltiMGf7uzHNATA53GKCkB1QvQUqKh7EMoCTSiscVSshcTrStRqmR9ylHN4
         p3suBedygsNHIPBNUUZaB0zNVJ6vbj76LxEh75+5EVSHE4U4PojTFMxFTPTuZ9v1Dt1o
         lhedq7JEw1Usx1JLY9137CYmFT58TJrpWoQFhedyBgceJ4SZ1MWCLBk85GMWbgaB1BrY
         Ak9OZAYTXlwzYBPcXuSB3yUFW8pDoPkF6VHO9wNj7kxhxrk9Ettl9+CYwFIAE21HResb
         0iog==
X-Forwarded-Encrypted: i=1; AL+hErFhKEU/lslFZNpS9nd2GAJ4FbYExXfT+ApcaHvj7zgX9fBtLquiKjKFXeHSDe2HbSPL63zDPBqaFeqMeI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEc6VNhgFDZ5UOtZ8TdrSUB+68AACZ5Z92RmHD403iXq0dT+NS9
	6X5ALok/d0/L3tjCW4IEtpXkaRQI/IZdJssoOJ1hAtAAwj3nh4AAy8Ms5Uli89jLc/0=
X-Gm-Gg: AZFdTZftJD8am4bs4ESBBFR1tM3a9gq9qHUU+lDbeEtMKXcAhUBbSlA+R2N/JngLGKj
	c52DPDEOSMV+6FZmWVDSe8Veb+rd3wC6BOZ02uTG4tNH6ZMxypjT2DLFZGg+r4NK4KhucN15dXf
	tMZKfD/swZ0xqi0xI4ZUfoS4Td+yGbwFvFfikLps0mpG7YgUbbYlg++3j2FRbnFjJKxZ9IM9olc
	qC0AnCMc+j02ca2JfKQon5EQAqOKIyN25pj1kn5xppZT2xUANj0w5tlTyXQh3n3t4UU6EUvDsvI
	g4e7Bqp0BELqLqamPbIVgX1I0DwAtr1K9MX5JY+YqngfSXDFDMNNFpinM0dIbU5qj7lz12zaFt3
	CVzJV8gxAFPBlXF5XSahT7UQIi4evjSLNilY38gEiO43ldNohbmdsk/HsP2OvSdRiMEgqhF3y0E
	sLVFx7wCW7tgR29LOwH6eawz2430b7QiqdAL513PY1b33by9M6NKe49sdZIw0sBkSxFJzWkBmOO
	A3qIeG12n5gYlWq0if2sA8kscxsqNGEbwerI9G6nm6iEuz2Pl/spVGikOFr3HzQeYg62O9zWqjM
	PZeXoOI3mNu1bcj7LnXw/wIrggWyXKZRz+9AIAo0IGFQxig3s9Nvv9KwpnScmwttIpAk8y7XLIl
	50Yr+IvHCGDdIRawt1EEtGml1OTxxBEXMhbo=
X-Received: by 2002:a17:902:ce8b:b0:2f5:8a21:742d with SMTP id d9443c01a7336-2f58d21f4c3mr34274215ad.64.1797755887500;
        Sun, 20 Dec 2026 00:38:07 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:07 -0800 (PST)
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
Subject: [PATCH net v3 07/11] net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
Date: Sun, 20 Dec 2026 08:37:58 +0000
Message-ID: <20261220083800.1-8-william@wkennington.com>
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

ftgmac100_tx_buf_avail() reserves one sentinel slot, so an empty TX
ring has at most (tx_q_entries - 1) available descriptors. Both
ftgmac100_hard_start_xmit() and ftgmac100_tx_complete() require at
least TX_THRESHOLD (MAX_SKB_FRAGS + 1) available descriptors to keep
or wake the TX queue.

When CONFIG_MAX_SKB_FRAGS is configured to 31..45 (TX_THRESHOLD =
32..46), setting tx_pending to MIN_TX_QUEUE_ENTRIES (32) via ethtool -G
leaves TX_THRESHOLD >= tx_pending, so the first transmit stops the TX
queue and ftgmac100_tx_complete() can never wake it again.

Reject ering->tx_pending <= TX_THRESHOLD with -EINVAL in
ftgmac100_set_ringparam().

Fixes: 3948b05950fd ("net: introduce a config option to tweak MAX_SKB_FRAGS")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index dde3ebe055627..0801fade5ec29 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1194,6 +1194,7 @@ ftgmac100_set_ringparam(struct net_device *netdev,
 	    ering->tx_pending > MAX_TX_QUEUE_ENTRIES ||
 	    ering->rx_pending < MIN_RX_QUEUE_ENTRIES ||
 	    ering->tx_pending < MIN_TX_QUEUE_ENTRIES ||
+	    ering->tx_pending <= TX_THRESHOLD ||
 	    !is_power_of_2(ering->rx_pending) ||
 	    !is_power_of_2(ering->tx_pending))
 		return -EINVAL;
-- 
2.98.0.rc2.307.g244b56dba8-goog

