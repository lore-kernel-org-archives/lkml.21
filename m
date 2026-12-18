Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609021;
	b=V3R1iVrAHpjxj9jNT8eA28gtV/5yiUD2ognLedwQnuOosw83BOjk8OtZYqDm6iVDUqCz
	 yZ+NeGTNfjIbFx1WOfqMdV/ku6lNFAD766ybzyNYcfu+q0jZpGoYqUgAWLeN9yLWCosxZ
	 oJpr8Tc4l4TtUyD7wUpXjqUzROh0E+QTeER9N66137PqNUmTVTJ4f1NOQQjpmEG0S0xwU
	 zicqzITI8/stf15s0mTszVsEjrip7X+k9sdquNxPLNXUjBZ3xrS8FKu/s4PytLEkF+Wnp
	 fohx8q0yBS0Q8Q16Fe4Fw5rKj7HoFSDXU4D6Bnz3FbfwoV73cUBiSV2yuMzZjbXYV+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XFnbBrLOg6vyViIIHi3m/XmiLF4ydU5lKndiyKbac+Q=;
	b=Lsp/LDRj9MRuLzDtGJkuOmJdTsioWeuIV3RVlZULzMcDEg+Y5GiB9tyewczLkAgvt31R
	 Bv7cHP6XjWTKmT5IMcZ/jrh1b3jD7wZwRs1jDAvuhXsVtLppouyFvGq7/mFj9dYThQJ8U
	 w1KydOprr04Im5scI+LPn+lVIAlETL3GoHefCLlsUM4pLyJSl2F+h+wPnFJOmXl6ZnHyu
	 XvVqj06jo++vU4Q3/0Rkt2QEiJkrqQh1kj1MP+0e+nEa20Tw5OzYAFFbEhLQ4h6yufS9z
	 teS9MRXnbHwsFUuG9fR2YjbOsQbGhnNl1ItOG1cC2BpNYXaFZjC6hKDyKFg7VVFpU0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pqdCi8Js;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9181D606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9181D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pqdCi8Js
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2419886a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797609019; x=1798213819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFnbBrLOg6vyViIIHi3m/XmiLF4ydU5lKndiyKbac+Q=;
        b=pqdCi8JskcshE8Zs2vScOIFDjFpTYLhmMVbFug/Zs6TzeEqqsplwame/BAF/dDPoYX
         uW9jwqKQI+uqyvHJyMq3eKqr9o//3xH/OzI4W5qill5kzBfxl4Kl6haCcvCX3DzsVIjc
         wYGmYprJc0IGNjQMg1PJ37dLbrPKHJn/gkAStur4Cqq1NClZQJcsn/YuqTN7hFPY7kUY
         4oCuKh3RZTiOXQ+9ghmgEX0VPeVqAtjAu5estl6wY/uZ9p2a5htjH6IrJdzOQM460hGt
         LTSwHruR+7S8PR43DSLAqZE/pjMzuOMv1eXrB44EwgBTYG0nmmrLrAPooRq/K/XjQS74
         dl8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609019; x=1798213819;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFnbBrLOg6vyViIIHi3m/XmiLF4ydU5lKndiyKbac+Q=;
        b=sIUQ2VmENMJg4i+SL2xJ8Mp7OBoOxnKs/AHplSZWyLRKoJLNCpRsb2PHTSs4EN17NH
         X4Pn18sJG624bgoDyskodZgRjiW5N+BtAh5BewPUrvpgNKPBKvMQjSq8BpL/5ftSKiD9
         5LW7UDLF1uzlihsP4UQwTr954uQ1QAyGZ3QjoOS8cXayeemqzq+xTBN51f7xo+UyR+LM
         Od5E1+3RTEaf8vVBUA6j734Nw7dNI+JGBNLIfgOOHfPChqdOwO092cVwMe4oaZdzStiG
         DlNsHF8seefgnXpupZtH4u3oD+JoICyoOM7BkUth09S8SXLp+PpB9fqQIDBsdMLIWq7U
         7qyw==
X-Forwarded-Encrypted: i=1; AL+hErFJp/WbDWzntANYhGogj4mcrSSM/FSEzDiAjCPLJzwRpcBixJvzK24HwyTAcjIWO85gLEyesvC3Mq6jP/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6KvhSe+JoqVsRsOJUxX4pHRJXgsNGjkVx+kRV3Y6TYeJ3Yc7W
	a0q61jvE2jIWNGKz8IevDlmhNnJDRWV2l3Dd3FSJ+bD19TXB86kp5+JZbA4jlAtRgQ==
X-Gm-Gg: AZFdTZdf7rIPOg8ETawWwUbtso/iCwLc0yBGNPUDC/a06eMftYwtFu0avOqEr4iRh0u
	UbXIC+6LIch25gspAuWrQSqP1eHajtGPiMNbz+2mPjmeXB8ad7wHwVKQ9R4L/J0QZe30lm3+W70
	8YfD0Pqx9lU/2RFdvBzvxDXAYmTOfeD7JXL3zFImbwhlK3Kiyi/ZQNhrv5w1KW5xP9lJ/BuOvDj
	st/INorwj33je9jgjmp/pTbaaUHjF9cStOE4rC1dextZyyK8iDEWL+GJysVD9ItZWtkpLsbylWp
	4ayrLgakVCHkgwzbeHTw0zZOlBOOpLq48oKA0kgIw+qbKiX0p6D0x/EnHs/0VmnZVNRCVAbN30k
	Nvpa5PtbLpEkN0UiZBUQUonAPjFad87NmyTZfEgt2WOhA3d4hOXvE8CQprf7CeOXpPZd+WfMPQO
	BnnXfLgp5asmvHPYKgf0i8MY20lJGI211ePyp3n6n0QEwlqO/oNgrTXjfd9qZgy9krD2bVwBFTT
	U4kvu2niVXvCkPz8J/1aNG0x/MpUJcvPTsZsrRMUvBa3ovpHvu8/E0iCxYVHuHP2xoyn7BVk13q
	UWxNNeAYWkiasXwRXSQ4PZ8OKu6YHn4B0a34PZ0XQnRgLvMd8TmnkyUyvozDCWMleyp3XbMcqYZ
	yTLpjCQ5SN4DYsI6d/VmzlLZhsXKnEv0NZZ2Rl/Z7B2Ub5YAONuySXYVcgHI3H3j20UIFEUef9t
	s9f/9U5Fn0lgUC9HQBqQ2/u5Gg+XgxEQbbB4fbIsRLo6Z4xnVQUY6bXBS6KpPbrq3rSFu3Vvex5
	pRg42Tp9TFCSRtDsDAwJ1kLqZojXAkRtrQMLrjG+gNKUigoi06iiP/ndZevEnxuHIi6yQ0OlXh7
	fno4n1xXr2KSoiHZrL4UbEkhvRzhay1WgIw=
X-Received: by 2002:a05:6402:50cf:b0:6ba:128d:24c with SMTP id 4fb4d7f45d1cf-6ccb0239747mr1723195a12.34.1797609018812;
        Fri, 18 Dec 2026 07:50:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fe82325asm3317506a12.13.2026.12.18.07.50.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:50:18 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] hv_netvsc: fall back to one queue when a sub channel fails to open
Date: Fri, 18 Dec 2026 16:50:16 +0100
Message-ID: <20261218155018.993217-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

When a netvsc sub channel fails to open, for example when its order-8
ring buffer allocation fails in a guest with fragmented memory,
rndis_set_subchannel() treats it as open and the next MTU change, down
or channel change hangs in netvsc_wait_until_empty() with RTNL held.
WSL 2 users hit this when the host changes the MTU of the guest NIC
(https://github.com/microsoft/WSL/issues/41622).

Patch 2 records which sub channels opened and falls back to one queue
otherwise. Patch 1 makes the channel count and the NAPIs added for it
agree wherever the count is lowered, which the fallback relies on.

Tested in a Hyper-V guest (WSL 2, 16 vCPUs) on the WSL 6.18.58.1 kernel
with both patches applied to its hv_netvsc, using fail_page_alloc limited
to vmbus_alloc_ring() during an MTU change: 6 of 15 sub channel rings
failing (3 runs) and all 15 failing (3 runs). In each run the device fell
back to one queue with every RSS indirection entry at 0, only the primary
channel kept a ring, ethtool -L combined 16 worked right away, and
ethtool -L combined 1 then left one RX and one TX queue; no warnings.
With v1, the same 6-of-15 case left 10 channels with a ring
behind one RX queue, an indirection table for 16 queues, a channel
maximum of 1, and 16 RX and TX queues after ethtool -L combined 1
(3 runs).

v2:
- New patch 1: delete the NAPIs of the channels that a lower channel
  count drops, and fill the indirection table once the count is final
  (Sashiko: NAPIs above the granted count never deleted).
- Record which sub channels opened in netvsc_sc_open() instead of reading
  the vmbus channel state (Sashiko: use-after-free in
  rndis_subchannel_opened(), false match on the primary channel).
- When a sub channel opened, set the device up again with one channel,
  which closes the sub channels that opened, keeps the host's channel
  maximum for ethtool -L and gives an indirection table for one queue
  (Sashiko: ethtool -L cannot raise the count, stale indirection table,
  opened sub channels left open).
- Set the real queue counts to 1 whenever the device ends up with one
  channel.
- Rebased onto net 3e1ea6f1406f.

v1: https://lore.kernel.org/netdev/20261114220358.5429-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (2):
  hv_netvsc: delete the NAPIs of the channels a lower count drops
  hv_netvsc: fall back to one queue when a sub channel fails to open

 drivers/net/hyperv/hyperv_net.h   |  5 ++
 drivers/net/hyperv/netvsc.c       | 54 ++++++++++++++-----
 drivers/net/hyperv/netvsc_drv.c   | 88 +++++++++++++++++++++++++++----
 drivers/net/hyperv/rndis_filter.c | 49 +++++++++++++----
 4 files changed, 164 insertions(+), 32 deletions(-)


base-commit: 3e1ea6f1406fba17c026b3acbd5998edcb7c7240
-- 
2.53.0

