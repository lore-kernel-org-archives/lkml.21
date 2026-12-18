Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611290;
	b=ybDVunOaCKvW8D9lI6bVaIC+s9p0+BW972sJNqKQtLzRAIEnIH3Al68W0Igo9z790AKp
	 PnJhyaLEb3OkUAY2yVGtdgdfPZCfXPMOeB6zyOVtRtt4ADbPkIP00U0cSGYcJyBHaYVvY
	 M7r4Vj4rsEpgnfYtkt/6Q7YqvbW3vJD4DG5yT2eTFj/ro1n6dnarmdq6nmh+tjPz4LjfV
	 D1LYH3p0DAqmfGqpslX5s934kEjIgtBSZu1W4fn2+yZpRvVfwBhpsFNJHGxvbd08ETq5M
	 JzDKXvvnK859+tiwjc9uC2N/3Py3shqjMW0GRiGj+KlX6GM1iqcZv+g3vTqh92nYhgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611290;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VZLhKZ+rxXgnCLHHfaYJ8/6TnKRqj8jZ3JOsp9xUGHE=;
	b=LcKwB1/HStpqn/uig8M/7AV+HNRZB1KkHZqVQiOFNqHoEMLzhXPQ96q/ADR5LYQvCoKs
	 wFpnWEWDyEGzZbQkOqduL8g/RZVy4Weufct+WnGGLUgu3q4pp8/yqYaIQcRtltV/Md0jO
	 4dPFEHJZ0OFyTQBM9YnJUtK2LciYbhiXWt9LZNKco860yuclo1Cqdbk7nUzVEvhv5cSG/
	 sxAB7PAJas2GatkbqaQxTvEA7l6tSvYuxXAZ2jhrKbKAf8tfLqpV/D6CJqYas9KKwq2ua
	 QKeGrueTYG8OuvPKYlMx6kkh/Z5UHP3Jq7d/NhpxCWCHar2a2J+c6oP36INuOpwxWjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7610606A680;
	Fri, 18 Dec 2026 16:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7610606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xeZ6G-0000000045r-37CX;
	Fri, 18 Dec 2026 16:28:03 +0000
Date: Fri, 18 Dec 2026 16:27:59 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: dormancygrace@gmail.com
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Joris Vaisvila <joey@tinyisr.com>, Felix Fietkau <nbd@nbd.name>,
	Ahmed Naseef <naseefkm@gmail.com>
Subject: Re: [PATCH net-next v7] net: phy: mediatek: support the MT7620
 embedded PHYs
Message-ID: <ayVfD8McndngyXNe@makrotopia.org>
References: <20261218-mt7620-fe-phy-v7-1-0321d629b44c@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-mt7620-fe-phy-v7-1-0321d629b44c@gmail.com>

On Fri, Dec 18, 2026 at 04:21:26PM +0000, Gleb Pesin via B4 Relay wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
> 
> The five Fast Ethernet PHYs in MT7620 share analog registers at
> PHY address 1. Several tuning values differ between the MT7620A
> and MT7620N packages. Select them using the Ralink SoC bus ID.
> 
> The switch sets GPC1.PHY_BASE to zero before resetting the PHYs,
> so MDIO addresses 0 through 4 select the per-port tuning values.
> 
> Serialize phy_package_init_once() and the shared tuning with the
> package lock. The helper sets its flag before the register writes,
> so a concurrent probe could otherwise start a port too early.
> Keep the result in the package so that all probes sharing it see
> the same MDIO error. Hold the bus lock across page selection,
> tuning and page restoration. Program the per-port registers in
> config_init() on each initialization.
> 
> Share the page accessors and module with MT7628. Keep its exact ID
> match and initialization sequence. MT7620 has a separate model ID.
> 
> The tuning values come from the Ralink initialization sequence used
> by OpenWrt's gsw_mt7620.c (John Crispin, Felix Fietkau and Michael Lee).
> 
> Sashiko flagged the probe race in v6. I reproduced it in a host
> test with two threads and stubbed MDIO operations. Pausing the
> first probe before it locked the bus let the second succeed before
> any shared writes. With this change, the second probe waited and
> got the same result even when I injected an MDIO error.
> 
> OpenAI Codex (GPT-6) assisted with the implementation, tests and
> changelog.
> 
> Link: https://lore.kernel.org/r/af1e2928-07e2-4963-a326-8254076cd265@lunn.ch
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>

Reviewed-by: Daniel Golle <daniel@makrotopia.org>
