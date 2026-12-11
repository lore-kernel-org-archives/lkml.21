Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007757;
	b=QXBLchHaHn26AkDpO7IOHLYDme9dCc9jcFPXibnjRVWQ/RVf7WrV3gE4okZMGDZF6kvl
	 07yuhHxA13w9OD+5s071R14xrIN0bWjXuMEJQFQO9RoxHFJYk1eDztQ+lNqKUXw+dana/
	 ojPv5CZz7ghNudsD+e9AheoRmDZ+WgOH+ldVuQYwgNkjFL+eg3pOT8lAnbkUPETqJNdCy
	 86COgnsPuxZEsW1zr/p5QHoYlnNDNl8TA0ooKJJLLlA6aMsDTDWX77yOwtBnxmwEu1cCP
	 C6+7szeuD2wRmT6foRQCluy1hGr1PlJriQM4nL4aEICjwrjOFeJKkh7ouqWCsGQSA+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=bsjLwMgUFm7DA7msXcN5PE1IwwCZ8Ce0MZGbRRzdYQo=;
	b=lVqikKg9qukVak+JEfF5YW5fwRmqfExkjhDHjZO1ZajW5hPPKMSqnYLOfkD4DaOYtG4v
	 kP19HDtJUNlQ2zsJj5B44FC5n789ViQGW7mabSU0hYzByyrETbg78S272cdu5k5Pnl+2U
	 ZoUm7C6LJlsCyNH9sIMcoLSSHxrgje/RWiCg3+NqPXZj52Ve59D+i2kog09dJmyRMcJYM
	 S0BJ/Vjtt9Yzf2MOp0QKCIQCaaGsu+byRVirncYKn/QfvVHBXlueuIdO+sfiOrRhtopzu
	 yrXw3dybIndCuSVnSK8QR4Hn7TOmMZTHIS+OJljOh0X81IAElsKiiTBYIJsHZRrcbdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvsVulEE;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D969606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D969606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvsVulEE
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-717080a2d50so1483405eaf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007755; x=1797612555; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bsjLwMgUFm7DA7msXcN5PE1IwwCZ8Ce0MZGbRRzdYQo=;
        b=SvsVulEEDls4BPSJkQl3B957I2UAlIlBtUWdFfhI9+zQDI9qTjTLvYNXlxhZpF7Km/
         KJAzf2SITImixHZz/+TM3X1zaG3v21Bv2IQDfqgvRDF31sgH+wH8eFQN/3zVAqx8WGHK
         Dow91Cv2iWbOLMwOyaKWxtFLdArTUrhdCjRU3OFKuq8TU4qTJz3Tl68+ovQgtp4eRnSp
         xrVeRwk65+eIpNc/IwJAIx9Bn++T0gtkaCrFjIPg6kwpLAS7qe0LNecpg1IA37LNrhxj
         mQbNyXgizuu5Nrv+w3lX2zB/XOqyiHr6DWXQMR75Uxf+iM6yhhRBQG8Bzplp12x5ldSx
         1BbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007755; x=1797612555;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bsjLwMgUFm7DA7msXcN5PE1IwwCZ8Ce0MZGbRRzdYQo=;
        b=1VF4CLH0xJIJ5QTA5KO9Nbu+E+ZiOi84xo+Ww8Hxv3f/gzji2pQG/SdJvJUPHZOtQg
         iaupqBLhTCDhVH5hQAJjz2g3iSbVpnVZHAUyvZFW4MARVb8MfGrl7zE72RH5vn0CLFHr
         xJfvnvIGo8e9mnO9OMxJItjgtDN/f2ugsF9gzGe8XjGWeBAeFAW3U18MbTbNdkr0xQni
         k/Ifdw2mSF3djqd5bDayWBWwGeMOkTD6upfJWGMsuujC/UpqZxMUCWIdcnnhEhL0GGoN
         VaIhyWzxy3kcpG1l9ZJl/6lDExrYxvOisu0k4VhJJyqgC9Cr6X8pVC/DJSvYbg2mLKuB
         kCmA==
X-Forwarded-Encrypted: i=1; AL+hErHbCUs+p3GMb6xhiWD8lVGJsZsNVv6qJznBMBeo6Pg8C+f9qyfIfMa++4JCgD403IppWKoGk40Cvr7pDv0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mkexXa+1AOqQGDt8yjKe9/sBEYZsy5DkTNneg6CFq/NQh915P
	OPad2KHxddaQ3TgOCnzS+DwhYFvlsFbSLXAh5BqQJcP33fGwzdN/zApc
X-Gm-Gg: AZFdTZeZVOX+Z7JTHrujeCBEwWgoqeRQgGYcNLdNT9CMKIubtNeDyp6TZ2ihRL/bzRl
	aoXZ3UjXLfkpl7+iqgAdwzQaIo1uxIGynBOMkYBhQcjYPZ/Xw0r2aVzakYlr7fAc/UZfNcC+Yng
	Dn1Pddh4tg6tO5uBO2II9DIDKXMrqgPVE0wn7Bz+BiP/lzA5FxdtGbMWe28ePcQeLTur5DpQbDI
	x1XA6CrXJFQfckPIf0pkmcwaeQDFnSxOf3JtpTitzeHndREXh6mCm6RH8LnXn4OhcrK52y+0M5D
	r3V6TAk06vRfoTidXCJ4metVzYrffGtNHaOMxAEaufiRfcgsPNlRO4D3zRHZMnvE46d/3CtXkyp
	B/VCKs7wC8AEo91NxhJ4pNBLPQjT48ECMV8mNg65n1cJ7mzF1zt4rDbYImKlZ2hlzFLwytCHJ31
	d8bldQy84enDZUrBURAMSmBQZu8kp3qA0ffYwYGFc9gB2/klrA5uz+Oc9mUSrjZYreVxPthRspw
	LNeijnPNkm2DSQpHj0J5b0TieHxz7uNZpMacEPfWZCG+zb1M3Ok16feI/MTiJaFad8VsWH2NACb
	5bijmmm6UEEA+9L9wYQ2rYhrHJ2YNW6H1+RszUsKV0r9Fj7sXVQoWy39pGhtQ9AKV2lY1Rt1Vx5
	/wIYzgu/QNffzyjIXKIl7THjS3+pZ/4jEyMr/HG1L7NGfelvhn0IOGEtfHqzVQHjvnUPwj4hI/G
	e6qfmf5x0cPFaMVgopYlB/lbi9GDvac3Fd85H3a3fB3zqmxs+KJ2hq1Q6XRrQ4ZgbQF1GujkNm6
	Mc=
X-Received: by 2002:a05:6820:f011:b0:71b:ce33:c0aa with SMTP id 006d021491bc7-71c4cc26fe6mr2343855eaf.0.1797007755307;
        Fri, 11 Dec 2026 08:49:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507906eesm2331352eaf.7.2026.12.11.08.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:49:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net-next v7 0/3] net: phy: report ACx00 receive statistics
Date: Thu, 10 Dec 2026 17:17:54 -0700
Message-Id: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33QzU7EIBAH8FfZcBaFMgXWk+9hPPAx3WJsuynYd
 LPpu0urxqYmJFyGmfnln7mTiGPASJ5PdzLiFGIY+lyohxNxrekvSIPPNalYJTmrgMZP24VEjZs
 Zo9f2RmMyKdKJU6+FbpQCANQk719HbMK82a+kx0R7nBN5++5k5h1dWul11pqI1I6md+369Tv91
 JnQr/02xDSMty3mxDfxJ1FdSJRfjiU8SI4gvWUvlwx+PLqh23JM1Z+UqZJUZUk4baQEYMrxoyT
 20rkkCcpoY50UlXK1RThKsJO4KEmQpbOWVhswXKt/meq9VLxTnSX0mhvV1CCUOEpyL8mSJLOkG
 8RGo5LO13tpWZYv0mI4bHACAAA=
X-Change-ID: 20261024-submit-acx00-phy-stats-v1-d838f77444e8
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

This series exposes the AC200 and AC300 receive counters through
ethtool's phydev group. They show whether traffic reaches the PHY even
when the MAC driver sees no packets.

On these PHYs, RxFrames includes good frames and frames with a CRC
error. RxErrors counts the latter; RxOctets includes bytes from both.
A 64-byte frame with a bad FCS therefore adds one frame, one error
and 64 bytes. The driver samples the three hardware counters
independently. Other PHYs may exclude errored traffic from their frame
or byte counts; the ethtool documentation now explains that overlap.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v7:
- Map RxFrames, RxErrors and RxOctets directly to the three ACx00
  counters, as in v1. Read each independently so a changing CRC count
  cannot prevent a frame sample.
- Document that PHY frame and byte counters may include errored traffic.
- Propagate errors when establishing the initial statistics baseline.
- Bound counter deltas by the maximum receive rate at 100 Mb/s and keep
  the last accepted baseline across implausible samples.
- Rebase onto current net-next.
- Link to v6: https://patch.msgid.link/20261116-submit-acx00-phy-stats-v1-v6-0-8feef8e76cd5@gmail.com

Changes in v6:
- Define the existing rx_bytes field to include bytes in frames with
  errors, and use it instead of adding rx_bytes_total.
- Collect Andrew's Reviewed-by for the PHY group-name correction.
- Rebase onto current net-next.
- Link to v5: https://patch.msgid.link/20261115-submit-acx00-phy-stats-v1-v5-0-ed81a7f54373@gmail.com

Changes in v5:
- Split the existing PHY statistics group-name documentation correction
  into a separate patch, following Andrew's review.
- Narrow the generic statistics addition to the inclusive receive-byte
  counter.
- Derive successful packets from a coherent packet/CRC pair and report
  them through the existing rx_packets field.
- Keep collecting CRC errors and inclusive bytes when sustained errors
  prevent a coherent pair, with separate baselines and sampling times.
- Skip invalid or unstable byte samples without discarding usable frame
  samples, retaining the measured byte modulus and sampling-gap limit.
- Rebase onto current net-next.
- Link to v4: https://patch.msgid.link/20261113-submit-acx00-phy-stats-v1-v4-0-986b8a4a1871@gmail.com

Changes in v4:
- Invalidate the ACx00 baseline before accessing counters in soft_reset,
  since phylib may already have reset the hardware before the callback.
- Start a new collection interval on resume and after gaps of at least
  320 seconds, including system sleep, preserving collected totals without
  interpreting unobserved traffic modulo the hardware counter width.
- Clarify that the byte modulus and frame-byte boundaries were measured
  on both AC200 and AC300.
- Specify matching frame-byte boundaries for both PHY byte counters and
  explain that phydev corrects the documented name of the existing group.
- Mark the DP83TG720 conversion as unsuitable for automatic stable
  selection without the new receive-total API.
- Rebase onto current net-next.
- Link to v3: https://patch.msgid.link/20261109-submit-acx00-phy-stats-v1-v3-0-fbc6327c5be4@gmail.com

Changes in v3:
- Add generic PHY receive-total packet and byte counters in a preparatory
  patch, retaining the existing successful-traffic counters and their IDs.
- Report ACx00 packet and byte totals through the new fields, leaving
  successful-only counters unset.
- Convert DP83TG720's inclusive RX packet count to the new total field.
- Bound coherent-counter sampling to three attempts and skip unstable
  snapshots without making phylib take the link down.
- Reject out-of-range byte samples before updating the hardware baseline
  or accumulated totals, retaining MDIO and page-restoration errors.
- Rebase onto current net-next.
- Link to v2: https://patch.msgid.link/20261102-submit-acx00-phy-stats-v1-v2-1-3c8a664407c1@gmail.com

Changes in v2:
- Rebase onto current net-next and repost after the merge window.
- No functional changes.
- Link to v1: https://patch.msgid.link/20261025-submit-acx00-phy-stats-v1-v1-1-d3d461e46db0@gmail.com

---
James Hilliard (3):
      docs: networking: correct the PHY statistics group name
      ethtool: document PHY-dependent receive counter coverage
      net: phy: acx00: report receive statistics

 Documentation/networking/ethtool-netlink.rst |   7 +-
 drivers/net/phy/xpowers/acx00.c              | 212 ++++++++++++++++++++++++++-
 include/linux/ethtool.h                      |   6 +-
 3 files changed, 218 insertions(+), 7 deletions(-)
---
base-commit: 71a58f7ebc7cdd7a9aa4de60749280058e1044a7
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261024-submit-acx00-phy-stats-v1-d838f77444e8

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

