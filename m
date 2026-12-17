Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477941;
	b=emE5BmQr0aSmZWRoMEHV2F3h0KsluK6x4RfHCkIdNC3eJZ/zCx84PAgwheQwom907lTo
	 ZI0ojeBJAmhECW1ynmwGtOLMC2hJ9raOsyrqnB0WW9wYMi8cDkCzhWydoYtaqx/DUZWO9
	 ZDP0hWJXPjdmKJSA3f5Tqti30sKf+vo9kXVXf7NBI8PCu5ZuhJPwgWHZJXnIgy1AJZ3er
	 1lGAg4i3O/bpjIIZwNxWYTSB5ERKotGC2pJSzmnd5I1BPeJh+fz8+NBBJtEvgBEEyUJC0
	 2oIn9hkAzaGMYjSmfTjpSFmUdJ1KImXxLnIuBfBiohYKIZRtEhTZpEqgBGzJdbv8FtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=txuv4i1H97XoOqvl6iD5nFIzQ1WZIygw/1RuH5ZpG9s=;
	b=tUWpzBNzgCsl+J4ro7IYdyWtBwBTbVBeAUzlRz6/2jCf1vwlPMyLRtnQuDNqHvkjfB3e
	 Aa9iqiUzjsogLm3Is997FP7GLI6KU/H1Z/hZoearO5Y3DSaOc7RTmf7JmSe57p6NMuoXI
	 v7Lj+CaYU94VqLFOo9oJsB2f0+wjw84QuhOHcs3pAOisUk6A98x1wZwK1FBk6KvvqHhrA
	 Tuvga7fYVcM5IobCKOj6DMzdL6Pwy8xjKadJL3qMQbTzSR5ECIhIgWO4+Ptmd1tcbfDH4
	 gkl2bDm8RaKQbdUZpGCn39bYbUpiONhs6GUSYICo6ouvhXbVMucSazMbxGcckVIcdGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PFSPkxzg;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5BB606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5BB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PFSPkxzg
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9243bd38af6so6176746d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797477940; x=1798082740; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=txuv4i1H97XoOqvl6iD5nFIzQ1WZIygw/1RuH5ZpG9s=;
        b=PFSPkxzgd57ElwX/XCpfoycETB2pimx8L6ZQLzDWcMNFoj5hYXdFgU/ni4f99zzAUY
         zJWm7M9AqBP3H2jSF9hK6L+0cMFLH2UzhnC85GAy6NZXqqJhmEb/Gg+twtULFCdMZ47B
         Ql8n3nfTwVUaUPMo+5A8BEEJGh5ikBU4NvfHAmYH/BXkr9FmnKQnVUeiAx5DdHXBsFjc
         kd1EvK+DkvCOiew4gPMWuImfNWVmJuzrfuv9MQWaT0gnnmNqVjGFejILvJYd9Mi3mvVy
         11x4b1nI+xVPhfnkZBkRhmfQprlUHGWYPSk71oEwd7glhpU5KL6wGVU0JyMg26wA5ADd
         KmBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477940; x=1798082740;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=txuv4i1H97XoOqvl6iD5nFIzQ1WZIygw/1RuH5ZpG9s=;
        b=D8seqLBCrwxpzTAjKlo4FkNPNTV62wxgXd3lXcJLQCrhUnqbj+ixfT/nbwmQhW5UgD
         3TLqZ3O0WKtiQAHhJRDD4EFlrVv6Vks9rQXA+jEdbOdiEpbxL4j2EOqs7HFkIVXyvNFa
         AIoDhdIQErYYFrHb1e5G7/ERy4pXtpIL4+C/XvxzXOz1ClldbJGsHIdGJgfHfsNWgQpL
         7J8vW8rDgjEI0pE24lC6g/UEpWb4H+I4RJ+7LB0B02otahQC+Xtn7Yxj+wC3mouU9ZvL
         U+mKL1QoYNxZHIKTFARV5L+5S/joNwT5uDQPvFYMGYIyp9JMbpk3li9F65aik+4VlL1p
         ANEQ==
X-Forwarded-Encrypted: i=1; AL+hErFvBmYCj0xnFJOtVwm9ZJlr/WNmeGhAses8kpwZYUXH+KR03xOQNNgnrE3/ZFrw1bgz/g8WPlnFmF/wX8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzPq9wmxFV/gy8BwQFKCHbXZWyx/RyolYLmpu23fJ6/VPkrxoh
	8Maf604Pezb/mFc75XolR0SDUjx/+6Xc2c0G2ks8KTpJk13kUqThmUr1z3lTfVdtbxy9ujMXPnB
	fgpA5F0Xl8w==
X-Received: from qvbek2.prod.google.com ([2002:ad4:5982:0:b0:924:2bd9:733e])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:a8cf:10b0:560:20a9:723f
 with SMTP id d75a77b69052e-56050b51219mr4005071cf.73.1797477939680; Wed, 16
 Dec 2026 19:25:39 -0800 (PST)
Date: Wed, 16 Dec 2026 22:25:39 -0500
In-Reply-To: <20261214152855.68066-1-dev-josejavier.rodriguez@duagon.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214152855.68066-1-dev-josejavier.rodriguez@duagon.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217032539.783190-1-willemb@google.com>
Subject: Re: [net-next v3 0/7] net: z87: add MEN 16Z087 ethernet driver
From: Willem de Bruijn <willemb@google.com>
To: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
Cc: netdev@vger.kernel.org, dev-Felipe.Jensen@duagon.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, mohsin.bashr@gmail.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 16:28:48 +0100, Jose Javier Rodriguez Barbarin wrote:
> This series adds a driver for the MEN 16Z087 ethernet IP core, found in
> FPGAs exposed to the host through the MEN Chameleon Bus (MCB).
>
> The MAC is based on the OpenCores ethernet design and connects to an
> external PHY over MII. It supports 10/100 Mbps in full duplex, and in
> half duplex when the IP core is configured for it. PHY and link
> management is handled by phylink. The MAC address is read from the
> board EEPROM through a bit-banged I2C adapter.
>
> The driver is split into several patches to ease review. The files are
> not built until the last patch, which adds the Kconfig and Makefile
> entries.
>
> Tested on duagon F614N and F218 boards over MII, using the DP83822 and
> the Generic PHY drivers respectively.
>
> Thanks to Andrew Lunn for the helpful and constructive review of v1.
>
> LED support has been dropped since v1. I plan to describe the LEDs
> using software nodes, which needs some changes in phylib that I am
> working on separately.
>
> Changes in v3:
> - Drop RFC tag
> - Split the driver into smaller patches
> - Fix several error messages (swapped arguments, missing newlines)
> - Fix GPL-2.0-only on all files
> - Link to v2: https://lore.kernel.org/netdev/20261210135423.51961-1-dev-josejavier.rodriguez@duagon.com/
>
> Changes in v2:
> - Reduce driver verbosity to a single line on probe
> - Remove the supported board dependency
> - Move PHY management from phylib to phylink
> - Remove PHY register dumps to dmesg
> - Remove PHY specific accesses from the driver
> - Remove unneeded memory barriers
> - Remove unneeded defensive code
> - Drop LED support
> - Link to v1: https://lore.kernel.org/netdev/20261201154009.83819-1-dev-josejavier.rodriguez@duagon.com/
>
> Regards,
>
> Jose Javier Rodriguez Barbarin (7):
>   net: z87: add the driver header
>   net: z87: add register and buffer descriptor definitions
>   net: z87: add hardware access helpers
>   net: z87: read the MAC address from EEPROM over I2C
>   net: z87: add PHY support using phylink
>   net: z87: add ethtool support
>   net: z87: introduce the MEN Z87 ethernet driver
>
>  MAINTAINERS                                   |    9 +
>  drivers/net/ethernet/Kconfig                  |    1 +
>  drivers/net/ethernet/Makefile                 |    1 +
>  drivers/net/ethernet/men/Kconfig              |   34 +
>  drivers/net/ethernet/men/Makefile             |    6 +
>  drivers/net/ethernet/men/z87/Makefile         |    8 +
>  .../net/ethernet/men/z87/men_z87_ethtool.c    |   63 +
>  drivers/net/ethernet/men/z87/men_z87_hw.h     |  217 +++
>  drivers/net/ethernet/men/z87/men_z87_i2c.c    |  233 ++++
>  drivers/net/ethernet/men/z87/men_z87_i2c.h    |   17 +
>  drivers/net/ethernet/men/z87/men_z87_main.c   | 1231 +++++++++++++++++
>  drivers/net/ethernet/men/z87/men_z87_main.h   |  108 ++
>  drivers/net/ethernet/men/z87/men_z87_phy.c    |  229 +++
>  drivers/net/ethernet/men/z87/men_z87_phy.h    |   17 +
>  drivers/net/ethernet/men/z87/men_z87_regs.h   |   94 ++
>  15 files changed, 2268 insertions(+)
>  create mode 100644 drivers/net/ethernet/men/Kconfig
>  create mode 100644 drivers/net/ethernet/men/Makefile
>  create mode 100644 drivers/net/ethernet/men/z87/Makefile
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_ethtool.c
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_hw.h
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_i2c.c
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_i2c.h
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_main.c
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_main.h
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_phy.c
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_phy.h
>  create mode 100644 drivers/net/ethernet/men/z87/men_z87_regs.h

This series fails the NIPA source_inline check by adding the inline
keyword in .c source files. Netdev prefers leaving inlining decisions in
.c files to the compiler unless there is a specific, justified reason.
Please remove unnecessary inline keywords from .c files and resend as
v4.

  patch 7/7: https://netdev-ctrl.bots.linux.dev/logs/build/1243122/15089561/source_inline/summary

-- 
pw-bot: cr
