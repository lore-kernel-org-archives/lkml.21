Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749326;
	b=ARngGX3FE9CqG6pypGC2o7/aamkakr8U1EemJUQ+9xQLu5cJJe+tGJLpMroYIwMW58Lr
	 iPCJxXJ4jaGHCaKgYD9qK4lbTjMZ4U39/icnEB2Z7AqEfw6+FEq1lXF0Kl/S+lgH7y1E/
	 DR5pSHOpnsIDWK4LI6vyjNqMCzjmYPi6aaWt7DLXeu7z8QUk6zTdV1+LeZxChkiAgTJJC
	 5cmh5usl2vwctSyCjjUiVg0MMtsS3zOG/kSNHaartuI5H0QuzFvyiBQD0TKS830ucvfK6
	 UBwQzfgXdGn/qY3OPZ4dSJKVvbvcW9lydgh/XrfX+/Eh9GMaw50S98gjufuIpzExw2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=23dmWl1mFKzvmmCdNrF0J1JMHuPgOdxennWcnpegvq4=;
	b=xgwKBMJhguO5oEcwnEaFJ/2vB95l4vom+puYQW6JmYZYjw1ht9UNCPenoktOJ6ktc84o
	 WPlbtzPciBIKfESeUepEeO2MFGl+ZaHsbLQk1Rv0yPtlMr24X4p7xVV7LBMh0Jrirv5jh
	 aCBtvZyMsHUDXchmEICJiA1LvTPweY9MsfbNUf+8RZIcqYNWRnKG9jJs0l1CdpbgPOL61
	 feDleaewJMitrqmKwrHiRG9yom1ID2qvO0Hr+xcg0nnoJI+9ZZc8cjavZlR5QZ6GvC4U1
	 JMRh4tF1TfPvaKKfgK4UFQO1KRR5i+zJ8LEyPKBR54xPN6U/0PEcotT+E8XTzaOb+HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIIzA8Kb;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74300606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74300606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIIzA8Kb
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1337439c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749325; x=1797354125; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=23dmWl1mFKzvmmCdNrF0J1JMHuPgOdxennWcnpegvq4=;
        b=RIIzA8Kb79+PJL1PRF1radqwdEba5CwkVe2wiecumL5iX+aGs3JFKYlJ0bpVWnlZnd
         rVVWOYtx81Q1WLy08juj/a6X6y1lnqHI23nuzuaUzARolllwuiV6VbWzkHedlIuCvPOl
         lDnl3md/urhfhaoIxZgLcULVBQO3ZdTpqhVDnbSKW5jGAUNf7Zq45NWcMR3RK44LjZ1z
         NOoE/s9MSgaEuwqWd34SLViXFfH7X3lcSWQNqc9U3rKR2TtkSDSbn+bNG6flLTGdHfyq
         G9gxwQyQrJmWvLK4mP10OCw4QE6fk6yHpfP5vZgPBgvCLdEzlnzX1ClbVKk1irNviQnB
         R4CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749325; x=1797354125;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=23dmWl1mFKzvmmCdNrF0J1JMHuPgOdxennWcnpegvq4=;
        b=DHTmO72focnaUqaz4tHpIBVi2JH9wVu0dk2hcd7MScsoMAgjWSnXAxC6aW4XTPlEmV
         gQ3uWrrB+0+lYcmSA2YmVotVorWHQiWqCsRCk4CLlJhGoA3Em3EIexbtnx5g9bFzP08+
         uPLxxvpu+d7/fFA9JsxV9fgbt2NxoC9uprjYUSMC8bgfuBK0iIX4dH5Ws4OWG/VqQAmc
         GLGEDrhODpoP2o20ZvAsHLw+w33Ef1kSUgw6Zw2WKVg7EDD82V+3cXigr3MLEq2PSSDG
         7z4rVQWTR6ALlRWYviDKurC2bEaojxUHvbRyWdP5nLcI1oyhJFUfYU3+OwuRacdJQZ5a
         T7JQ==
X-Forwarded-Encrypted: i=1; AL+hErFEr3GZFjJ5JfyI74YcYv/4/cCyheD9IVPeAFWmwuzym5L6C0QAEaMSL6AdE3MUMnLucu/Q9DYxMxHA+N0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PO/EOhRvejp/rKVRPkn3ZZa9xK3UyP9JHL3X71WAQ+spamI8L
	bgzVgows+xFpD2O2xajQGeHrroDeaGwZr0nLS++KvaZFsCLkMTXYuv5h
X-Gm-Gg: AZFdTZfK4ccNcM7AI3AAmpzshnddgf2NluwisSf/pQixrtGseqfl8wuSGs3Iwi/Cxo0
	/curlq5yvFGjjB1hiFfGDKRex8xY45pwSjDESZez9MOeV1Xeh3pwR3vRPRCj9cNgmid+voxItq2
	uO5WigvKynDriNVXEt+Xjv1cvBchC6HSgMkcEQjldCjnUATd6Z5uc8cqwCDuqs/6TtEIAtXy1L2
	fp1TrSMJFMD+CywOTI1aYBWXQerDE0KV7PgotKZrviqO2dI5lSrk7AM+Pu/yuwapZUi0m1vMdXT
	SvWvxasZq4ObgM4kGJXLDhHf01DhyoCkA+sPDirHC4N8sIZfqILWGi9KGoRthk295BEOV960LOl
	XDfQmhxZmm/Fcu0X4v3YPgLe402Y5WvKchos3kaPGFK+4/bfBJYL06HZ2rBufEzoAIic6U4exDs
	U+mconqYgIigUHgBnxMaV7g7eSiSF5oDy0EcCIgE1wUZo5mluHlrrPrG7JitS/cNgJQGMV7j9Dw
	2j7HVNupBYAvJSqhY4/JK3Tloog6GK2eYC/rGZuM9FGZLxAjuIAWZKweQvns5YticBB5Cwsv7uv
	ZGcgidreDoOVpQHoObE7UvayWXXXVoAKp53uAzKvLVzujCfwMkm1xl3Lj5X4dONMKPM4ouj7jru
	aFFtB
X-Received: by 2002:a05:7022:b159:10b0:138:30b1:4c00 with SMTP id a92af1059eb24-1b5d705e185mr13498897c88.3.1796749325236;
        Tue, 08 Dec 2026 09:02:05 -0800 (PST)
Received: from [127.0.1.1] ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm42447117c88.10.2026.12.08.09.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:02:04 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Subject: [PATCH RESEND v2 0/4] mm/slub: two small cleanups and a small fix
Date: Wed, 09 Dec 2026 01:58:07 +0900
Message-Id: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3NPQvCMBCA4b9SbvYgvUL9mO3qoKM4xOSiByGVX
 FOKpf/d4Pgs77uCchZWODUrZJ5FZUwVtGvAvW16MYqvBjLUt2QOqLE80dnoSrQTo8qXFT1bj5m
 nkhP2bXDdsQsm7Alq5pM5yPJf3OE63IbLGR7b9gNu4pgyegAAAA==
X-Change-ID: 20261208-slub-calculate-sizes-dead-return-61fc393f0f72
To: Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, 
 David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Sang-Heon Jeon <ekffu200098@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796749321; l=1596;
 i=ekffu200098@gmail.com; s=20260723; h=from:subject:message-id;
 bh=j29PbVAJnHP6VfK+VeURV9qOQNhq65dYhJVOgZef2Cw=;
 b=ygZgWpfLq/HxEteIDmt2fl6Lps8pbK3RnG6M72T4Djw1uTlTNu4Ti15E2aSsDT6FlJtB6n6Ov
 gxm765dyas2CXEwEYQn5TfqHMEyvTrZRd/itXvVyC6dz2El77mBahVh
X-Developer-Key: i=ekffu200098@gmail.com; a=ed25519;
 pk=LAMITDi51RK/pAL8zOGzYEnuA92ed9a9bPklFCRuhf8=

Hello,

I don't know why Gmail blocked only the 3rd patch of v2 [2], and I
failed to resolve the problem. So I resend this revision with b4.

While reading the slab code, I found two small cleanups and a small fix.

Patch 1 removes the always-true check in calculate_sizes().

Patch 2 uses kmem_cache_alloc() in bootstrap() instead of
kmem_cache_zalloc().

Patch 3 copies only the requested size in kvrealloc() instead of
ksize(p) bytes.

Patch 4 adds a test case for patch 3.

These are *really* not urgent, so it is totally okay to respond after
the firefighting is over.

---
Changes from v1 [1]
- factor out realloc_orig_size() from __do_krealloc() and use it in
  kvrealloc() (patch 3)
- add unit test (patch 4)
- add reviewed-by tag by Jose to patch 1 and 2

[1] https://lore.kernel.org/all/20261201165256.1286791-1-ekffu200098@gmail.com/
[2] https://lore.kernel.org/all/20261207170310.2766044-1-ekffu200098@gmail.com/

---
Sang-Heon Jeon (4):
      mm/slub: remove always-true check in calculate_sizes()
      mm/slub: use kmem_cache_alloc() in bootstrap()
      mm/slub: copy only the requested size in kvrealloc()
      lib/tests/slub_kunit: add a test case for kvrealloc()

 lib/tests/slub_kunit.c | 27 +++++++++++++++++++++
 mm/slub.c              | 64 ++++++++++++++++++++++++++++++--------------------
 2 files changed, 65 insertions(+), 26 deletions(-)
---
base-commit: 0b0985aeb9979c5fa5c3b872cecdf97ed4ed2b3e
change-id: 20261208-slub-calculate-sizes-dead-return-61fc393f0f72

Best regards,
-- 
Sang-Heon Jeon <ekffu200098@gmail.com>

