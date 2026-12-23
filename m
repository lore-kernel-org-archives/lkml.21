Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798015917;
	b=WQSS0qhOLELN/VG3NJT2Q8RiQZ653234Wcx2tjOIcW7ry1e6KF6Mi8iQy+ipqpF4TjbB
	 J+Ea8lQd7Q0qyobD6r06CuQfurWYXYhHv0b/AjUKMM3VCTIjUkZ6rLCFZARqpFmt08k8J
	 WAtbomLqEmaHPqVX5Zks8gW21Y+ZYmVL7p0mmZoC74mRp3iPnXn6E0FnF9jHG4CRfevon
	 alRKBmIob5O0oDrlTtBMUDCklhpp5ThXusBfFP4Si1vk7x+lRuhwOcsf+CwEZF8OsNqt6
	 tBlAGg5ID8m5Zbob6HZYxKsOK4+dIZ++5dgifpoBC4pjeuTKUbmVPf7jMyZsd/57P6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015917;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Mf9NsnhLzpXv1dzQVJz6mfRWK21ZZMZkgBkjhrUmZYs=;
	b=k5THltlDg9w0hXpEv2s2QaZ/stCA+skQFU/F5480PzOuCcc3ogssT37iisN15sDapA5E
	 mB3iUFc98RIOQXKwodSiDbqWt55xNTpljGiK3OkKBWjIrhKxsLQawr6mK2ZSca6fPk6wg
	 9n4nLDySJ0+kWhWpXEdy1PGxPgYjnlr8lJVgjV9SVgXuBjQyJ/e6+Wsr7ZgUegvWxD0Zk
	 N9rEcc92LutqzC1lgaKRuppR2uPaqt+zC6PN8iTyo2/2duRHQ1BAyAChaMqOLGzbtI5kl
	 mz19leNmHM51rELNFI/K348sKgR2Gkc2Jg31EHvpVwc6mNb5zkLaCys+r085ggc0D7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9hQx69M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C1D606A333;
	Wed, 23 Dec 2026 08:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9hQx69M
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798015916;
	b=F+WgMIhwHsG12uRjFXXGC1JQl8IzkybjGeljtdUZRgu7yhtCgHlsmO6P0ckR1HzqSEOk
	 N0SpLyEG1RSlvD+XLRFIQlYneu5tlRM8OC14Od/SGiUmt9dZ5YnYnwcISLKYY3UcZdy+y
	 dk9YpRGyYHAGmvXAiVrNR+1Z+lJCgL2Ktfpf0A0gzPtYLJJSPXZ9Zq7LSfj6SUzCL4G/9
	 mgb8mtC8BAAjWpCpVdyFD5XZ4qN5sQa3s3GVd8WyhCodX6woKfcKvQVjjzddMl6Ycan9R
	 gJifnJ4t31PbBQbt/dIzm2Aw2+P2I+SMrnt5QqfSwUAFZK+IBnb6OTQhAC9829A78PQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798015916;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Mf9NsnhLzpXv1dzQVJz6mfRWK21ZZMZkgBkjhrUmZYs=;
	b=hwbkea4RY4v3PJ08xl4r9gP9KjKVpqLVfYKOBAbATzUheQDnYg4+k7jKV/eX7f+gQVVF
	 lpnXUqCK40O0HHKF8KgOVrmDFa/0O7QIYSJ3uHqlKQrkUlh24NAxDVZfadNGdYqvIjGoC
	 PSZ2qoy9F0xJFbEAHh69t1De+YF2sGKzi3b3eMtoTckkCSc30QF9L1OR5lsiuSMEkKb55
	 IzB5xCUJ7fQIscqV7jiXarIG07MfPQ91Y9AbfCgzThQ2HyECNied2e9zqUFzeQui+ePiA
	 OCvn2QsZnADK98kZxNkGwUsjKXXwy7xth1WOFc1rcD49ZS51s1XBUtEevjmNpAHSqGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1FFB61F000D9;
	Wed, 23 Dec 2026 08:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015916;
	bh=Mf9NsnhLzpXv1dzQVJz6mfRWK21ZZMZkgBkjhrUmZYs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=c9hQx69MSUTpHH7WA804AuX6nFJHznJofvyHMljJwOnw+29SIVRmnsZvCp4V6kOys
	 NaQ5qD1TC9Uw8akGczkuxgqxuHI5KHVYp60q7w/a+LaP9it/H6hJ1wSObROMLCWOJ3
	 sgLfLNvt4ZV7TvkbU/bSK2sxsZLmewpNnm2Y32guXLewfq6YgCR9ttD5D+ZKqDsTvI
	 8wn8nG3QDJfkF5jclF13iImfjpZe9JhlI05JZzYtyBea95RIff05hN+6lJT1GBo/E9
	 DEfluuv/acYGFYWTphq1J4D3M4ikI/MVisSPqqEUhcEQWiHF+TZq95tUJXqSJTaWeC
	 dh1t5pEXtj8Ww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 719BE56EAA;
	Wed, 23 Dec 2026 08:51:55 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH net 0/3] net: ethernet: mtk_eth_soc: balance PPE resource
 lifetimes
Date: Wed, 23 Dec 2026 08:51:49 +0000
Message-Id: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWPzW7DIBCEX8XiXFr+gp2oqvoeVQ4LLAltsV3AU
 aUo714g6XFnZ2e+vZKMKWAmh+FKEl5CDstcB/40kDWhD79990FmLOR4F/NmPtGWKhNSFXuG+YQ
 0uCYIJjQXgtFYvui6Iu0JFHfKMzZ57RRrNwYyUpNgtud2FcuoBXtpfixnepG0G2qQJPfOhD9bZ
 SsPmr62S4yhVFa9Ew6A8UlNdg/GGS6V96P0FkCYyXm/R63GFhUxZ+i0h+H1ASs7bCuuvy1bsv/
 UlYNR7hgHL1Fzpt5PEcL3cy1+I8fb7Q95gDS1PQEAAA==
X-Change-ID: 20261220-mtk-ppe-fixes-e54f008f6d40
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>, Elad Yifee <eladwf@gmail.com>
Cc: netdev@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798015914; l=2657;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=VXlOuDlBHs1QcRpgMhMq+3MPi7vZSmXlj4PoQ/4GuJg=;
 b=3ELjbeWp2gkWYCVZ9TNtdyl7Srj+qs/IRB4vT+4ZBBNBfcfQoipuCnhqrcXcCMcBm8BdGeT3d
 +EKXEnXz19KAnBKWKD1fi2AQVLYYyLZZ+xWtwmWVcZP2CtYr0qm/odh
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com

The per-PPE L2 tables, per-device flow cookie table and per-PPE
debugfs directories have different lifetimes. Check creation of the
L2 table, set up the cookie table only once, and remove debugfs
entries and L2 tables after detaching net devices.

This series is based on the eight Ethernet resource fixes in [1].
In particular, its removal path requires the coordinated MAC teardown.
Apply [1] first, then these three patches.

[1] https://lore.kernel.org/r/20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com

These changes use the existing PPE initialization and probe unwind
paths. They are independent of MT7620 support. Testing with a single
PPE does not exercise a second or third PPE or allocation failure.

On a WE826-T2 using a local MT7620 development stack I checked
two removal and rebind cycles with the conduit up and down.
The PPE debugfs directory disappeared and returned in each cycle.
This does not measure memory reclamation.

The rebased series builds with W=1 for ARM64, MIPS and x86
allmodconfig and allyesconfig, including a MIPS configuration
without DSA. Sparse produced the same diagnostics as the
Ethernet prerequisite without these patches.

OpenAI Codex (GPT-6) assisted with the changes and tests.

---
Gleb Pesin (3):
      net: ethernet: mtk_eth_soc: check PPE L2 table initialization
      net: ethernet: mtk_eth_soc: manage the flow cookie table once per device
      net: ethernet: mtk_eth_soc: release PPE tables and debugfs on removal

 drivers/net/ethernet/mediatek/mtk_eth_soc.c     |  1 +
 drivers/net/ethernet/mediatek/mtk_ppe.c         |  5 ++++-
 drivers/net/ethernet/mediatek/mtk_ppe.h         |  2 +-
 drivers/net/ethernet/mediatek/mtk_ppe_debugfs.c |  6 ++++--
 drivers/net/ethernet/mediatek/mtk_ppe_offload.c | 18 ++++++++++++++++--
 5 files changed, 26 insertions(+), 6 deletions(-)
---
base-commit: 1652daa01848c9abdb134ff73fcaa2b8dff9e647
change-id: 20261220-mtk-ppe-fixes-e54f008f6d40
prerequisite-message-id: <20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com>
prerequisite-patch-id: 60b1cfe6e8d6b8310738161dda140daa6d257569
prerequisite-patch-id: 952386c6573211e8455cbd75d14fab5e5b780da3
prerequisite-patch-id: aab1d459aa66eb138fc2f8beb79a212e5ecd105e
prerequisite-patch-id: 8e9a7242c0095ecacf028219b3fd3313a9ce84fb
prerequisite-patch-id: 8a608d45ec97f1a7f7f9f2c0d25b10415646ceaa
prerequisite-patch-id: 366364084050f0905e4d7c324dfa3420403e6ccf
prerequisite-patch-id: 1ef168b50b2e7d1c0858a72b06134d398c2fda52
prerequisite-patch-id: 459c6468db44184e1a654c88528e5dc481c2a037

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


