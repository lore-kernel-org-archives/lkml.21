Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601199;
	b=1PZYGPisPZPpM12Xtx2wba/57HNC3tJ27ybcx9ECYcU3oFiv0xFqeUAoqc+C9dTO+wVd
	 7x2BGgErPbJ9aFwsa0WxUF84gc9ROkJFz2pg8RywGsbEAcJaa3JLilPzyvOqERscpDacW
	 XMTNd34ty6Ppg0N5Mjt1bHnSHhlxVG3BbtHOQ8XYI0m4ZCTntKfJ5uO35qaV2OHKRp9Qs
	 fkqIayTkiHdDGiUuHiCGtWsaephZ5rb4CT7DE+rZ2Ec13VwbrGKwIG7XuHY6XBMcSYJy9
	 lgzOJp/pGJIBdOXfdBqEYjzMWZx9mO6LIW5WjlsV7lpoVOLHGvC/WiX4iSM8eoMJBTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=sT9ufp+luUpzlnjGdpsBpxc5fkEKfkwHuj8E/ib85aM=;
	b=4hdZwkBF7Xv9TMIg1K2QbuY/8xFZJGdIydT0eAGxHJJHefB9pShpYOw/B6TbQqDf7NGG
	 VU5ICrE0L9Hx220+Ya0hZKCWU8SR8MHPl6weFTZ4Wv/9fQQWnVFUt+NCwtQm9sQMC7Miu
	 zQL8A2SHeYFQWS1a2hRLX6pPPjgFWzzttTWnplICFn73Nq8Eg4v46c+tnNXPiBhVY6+Dm
	 gl6Ws+6oHqm5vwCMo7zli6fuVkcV8VjCxd9XtleIXJ2tB+4/vPmuMlKDftMKs6x9T2zf3
	 inbp1QAOB/1HwsAGgU6gorusVpZOzQItuu+Up8rKhMv6Krr5QWWwmd+AbMgpHcfS9fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIftMCBA;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B236606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B236606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIftMCBA
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so1611476b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796601198; x=1797205998; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sT9ufp+luUpzlnjGdpsBpxc5fkEKfkwHuj8E/ib85aM=;
        b=tIftMCBA1TudwVEzhmyhtDEYp59Hh9edSo2BUG3eYyBwt2CBm4RngKxbXtZZEEOsym
         wJRHcrgqxAzN/f5XzXeCkE3DHMNBRIYvwZNRWT/QStHGaZg2dgj55hqRXph9eTYMtzWn
         cFrCaYWyEiyvNbSJPoT9w4F9RrQoATMbDtM8pHRjEsEZQJcqrtK/okfGUXkyUVuQ7Pv7
         zvMMO9oQVkJoicFpECIzsyDixOrxyy2Z49ZbaNe9X1Vf4c8qSJBqQh0rFh1brIy2bFIW
         kI2zThipZfW6enItgsiYbSfEnGYfE01oQti0gViu4Nsjm5/QDg3/CMLvHNEM2EyQ8S4+
         HVfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796601198; x=1797205998;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sT9ufp+luUpzlnjGdpsBpxc5fkEKfkwHuj8E/ib85aM=;
        b=YaD1d/b8VGZ9pbvNPEXuMuulZnxREfYw6yqRYEDAmlCGk+SljVIZS6Ih2JePiYcOxe
         APEFaFGa4QaPwi9I6jvF+wcXZJTEtumWnn/TO7hu4dcOYxvBhqeIDV4Dk1Vd0nX+ywwk
         naQ74uED4pwinFbIONE7SGd6cQgYMfpNOCGMzn3xGhbho7x5TiaU60JccvWraZ+KHOgx
         5EnZHZNdWsLLc1d0DFYwvq8LL9z1iO/WwEvLzqYUWJPd0hPom4tuPkgJifIJIgOVY2LK
         5EvFDlZ5/WJORLRT8yFudUa/TCGPKVhkZhl8FwKcB/5WaSGIvkO1nTEuayYAue5VQv/0
         SBiQ==
X-Forwarded-Encrypted: i=1; AL+hErFaR6gL2keAPr3fPtC34opfYtZx5WRRGwXQIbi4n3hbR8tB+5hLPq+ToAKrCqJ5JRiTw0CkH0PW3sIxyT0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8norzZPDART3ztuftLRbhH6yJnqBP+1Tmi+Y3gxlxWWmt3QoX+
	36r0cvWfuMaj7rId91ktuNt1YOMvVlcQRcMhCbsLREIiSbWSW0014Ryv
X-Gm-Gg: AZFdTZfDeAI4HCYS8bM3pfj7vr2DF+tRUIw9OSTfoB1gEeeKGyRdNaze6A6nah04WHZ
	9nUTQUeDar4weNDveALmz1Tc6ZuiCCMSg9azrCaTa8snxjIGRIuinLM3f8RiKCWUL0lSvm7zj65
	Xp3DfbPE2fFxQ/sDa0jn/fZqxiFsztULjRpcKfVjWxWVY4rD+B9lA4aIK50+2qzRSiwYmTR6ggr
	oO9ABy3IOTL4VTzZpz4Mt72wp3Gcv1265y3M1xEg9bdoGaPKG9u31ZFnJcSy0qlG+bHfAV/rNFw
	2nKJzsKDvK8e6Pgc7yvFTvzAi53AztZFt59a7ECr5dznzBWUxXxD/fPWtq0KIxiGFX8nq4ib7+t
	kjh4LQbAEGElwrEet9h09t7xB1vTWPezbrRv0oiF2sxh0vKflcqu2uu5EAG1g0LxVTiElyWndgx
	h/WE5onnp695QRYmdyshsVFdWh8ul85DtUHrTF386SbLInCxAWTevavTriBd/AR5UVoCs/Y8Jwl
	8iCOqo8zi4jgE6oV7zPsAZJXntFTzIhljp55k7U6jgZ7ANPanyZdKAwNEZpfbzhqneXMcczHCP2
	tLOtG/isMcimZ2d8SGNUWOuoUPj/oBtP8SxjW7vyV4JZ65GbP2kr7PGOvgjUpeOFySBK4Kw6Nep
	h5QUTFkw/OMuAtS39DGy+PO0WCJOO40/CAANuPSZqQ2wBLF4g456WP+xFhrVRKKj1XsBuIThJ/W
	f1gl+9+F3tkOU=
X-Received: by 2002:a05:6a00:2ea5:b0:8e0:d2ac:6ed1 with SMTP id d2e1a72fcca58-8e0d2ac7518mr3001742b3a.19.1796601197851;
        Sun, 06 Dec 2026 15:53:17 -0800 (PST)
Received: from SeungJong-Mac-mini.local ([210.117.237.143])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e861dsm4727576b3a.9.2026.12.06.15.53.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:53:17 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Subject: [PATCH net-next v5 0/2] rust: net: phy: pass &Device to callbacks
 without exclusive access
Date: Mon, 07 Dec 2026 08:52:56 +0900
Message-Id: <20261207-exp-phy-rs-maybelocked-v5-0-d4aca7b67e1f@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAFj1FWsC/4XPyY7CMAwG4FdBOZNR9hJOvAfikMWlGeiipFStU
 N990s6lg1TN0bL/z/YbJYgBEjof3ijCEFJom1zI4wG5yjR3wMHnGjHCFKWUYBg73FUTjgnXZrL
 wbN0DPPbeSa01h9IalMNdhDKMK3xFDfS4gbFHt99OetlvcP3iLrNVSH0bp/WGga6J/9YNFBPMC
 ePOaSIl6Mu9NuH55dp6XTKwLSN2GZYZqo3wXsmTVfaT4Vum2GV4ZgTQEzcFV8oUn4zYMEztMmK
 5RpXaUGKtLP48Nc/zDzLPvSOtAQAA
X-Change-ID: 20261110-exp-phy-rs-maybelocked-ddc59993efba
To: FUJITA Tomonori <fujita.tomonori@gmail.com>, 
 Trevor Gross <tmgross@umich.edu>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, SeungJong Ha <engineer.jjhama@gmail.com>
X-Mailer: b4 0.15.2

The Rust PHY abstraction gives every driver callback a `&mut Device` and
says that PHYLIB holds `phy_device->lock`, but phy_suspend() calls
`suspend` without it, also right after the state machine drops the
lock, and read_mmd and write_mmd run with the MDIO bus lock held
instead. This was found while auditing the SAFETY comments of Rust
abstractions against their C callers, and confirmed with Clang's
context analysis [1].

As FUJITA suggested on v3, the series uses `&Device` and `&mut Device`
for this instead of new context types. Patch 1 makes `&mut Device` mean
exclusive access to the state that `phy_device->lock` protects, fits the
method receivers to that, and documents when the `&mut Device` callbacks
run without the lock. Patch 2 passes a `&Device` to suspend, read_mmd
and write_mmd. The generated code of ax88796b_rust and qt2025 does not
change.

The audit, the patches and their changelogs were done with an AI coding
assistant (Claude Code, Claude Opus 5.5) and reviewed line by line by
me. Compile-tested only.

[1] https://docs.kernel.org/dev-tools/context-analysis.html

---
Changes in v5:
- Add that `phy_device->drv` points to a valid `phy_driver` to the
  `&mut Device` invariant, the from_raw_mut() safety requirements and
  the SAFETY comments of its callers, and refer to it from read_paged()
  (FUJITA)
  https://lore.kernel.org/r/20261130.184633.1152374256389299845.tomo@flapping.org
- Say that `Device` methods taking the MDIO bus lock deadlock in
  `read_mmd` and `write_mmd`, instead of naming read() and write()
  (FUJITA, netdev AI review)
  https://lore.kernel.org/r/20261130.185431.878720321458571811.tomo@flapping.org
- Link to v4: https://lore.kernel.org/r/20261126-exp-phy-rs-maybelocked-v4-0-16f9a10bb579@gmail.com

Changes in v4:
- Use `&Device` and `&mut Device` instead of the `Locked` and
  `MaybeLocked` context types (FUJITA)
- Keep `read_mmd`, `write_mmd` and `match_phy_device`. Pass `&Device` to
  `read_mmd` and `write_mmd`, and document that read() and write()
  deadlock there (FUJITA)
- Make read(), write() and genphy_suspend() take `&self`.
  `match_phy_device` can access registers as C implementations do,
  while read_paged() stays `&mut self`
- Make the getters of the state that `phy_device->lock` protects take
  `&mut self`
- Name the fields that `phy_device->lock` protects in the `Device`
  documentation
- Say that the phy_mii_ioctl() path is outside the guarantee (Andrew,
  FUJITA)
- Link to v3: https://lore.kernel.org/r/20261117-exp-phy-rs-maybelocked-v3-0-4e183a7366a7@gmail.com

Changes in v3:
- Give `suspend` the `MaybeLocked` context, and make `genphy_suspend()`
  available in both contexts (netdev AI review)
- Move `soft_reset` and `genphy_soft_reset()` back to `Locked`, since
  `genphy_soft_reset()` in `MaybeLocked` could race with lock holders
  in `suspend`, and document phy_mii_ioctl() as an existing PHYLIB race
  instead (netdev AI review)
- Drop `match_phy_device` as well (netdev AI review)
- Fix the `get_features`, `soft_reset`, `read_status` and `resume`
  SAFETY comments, and name the context at each `from_raw()` call
- List the exceptions in the `Locked` documentation, including MAC
  drivers that call phy_init_hw() or phy_read_status() directly
- Link to v2: https://lore.kernel.org/r/20261115-exp-phy-rs-maybelocked-v2-0-8fa7897a0352@gmail.com

Changes in v2:
- Keep `&mut self` on the moved methods, so that `match_phy_device` does
  not gain register access (netdev AI review)
- Give only `soft_reset` the `MaybeLocked` context
- Drop `read_mmd` and `write_mmd` instead of leaving them `Locked`
- Document how PHYLIB calls the `Locked` callbacks, and fix the
  `from_raw()`, `phy_id()` and `genphy_soft_reset()` SAFETY comments
- Link to v1: https://lore.kernel.org/r/20261110-exp-phy-rs-maybelocked-v1-0-3023cc9055e9@gmail.com

---
SeungJong Ha (2):
      rust: net: phy: take &self in methods that do not need phy_device->lock
      rust: net: phy: pass &Device to suspend, read_mmd and write_mmd

 drivers/net/phy/ax88796b_rust.rs |   4 +-
 rust/kernel/net/phy.rs           | 175 ++++++++++++++++++++++-----------------
 rust/kernel/net/phy/reg.rs       |  12 +--
 3 files changed, 108 insertions(+), 83 deletions(-)
---
base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
change-id: 20261110-exp-phy-rs-maybelocked-ddc59993efba

Best regards,
--  
SeungJong Ha <engineer.jjhama@gmail.com>

