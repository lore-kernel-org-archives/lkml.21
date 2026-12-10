Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886631;
	b=DBRpYGZ5VJUbViCS+zHwRO6zQkr35fGQeke1mCDw3gzT8K12IHOYfs8fSx3HO/E4H5Ji
	 2NiGCRyIYFTbAFrOqgJYbsKdHOcVnu4Utw4WOEhkv4HGETqF6IMAChHPgiOPhubiKUWYj
	 IcubTm8jYsTbHWbuiFNXkjWbyCSJJx+CKJz4p4NY0NDdXMVUIrLYaZYRC7ZEDXAvhYNp+
	 7lGhHwzEcOEYxESBuZy4RPXdT1lQ27ScFX+OikJ/v8erycnQFqLWx1Pw9KKY8Nt3CMndz
	 La3G8HrXKOmUB2ZVbgHRjDkvg8lYL6kH1JPcOBuvC0MXLpOyV3fBkh69Y8JKAeAG5NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=rA/9ZW6tYf8CFX0u7qXOPgtYlzJw+l/Kq4b69ounW8s=;
	b=Fbr6ZgyZ0Quf6b6T1gPyL/3EwLppy0gwP+ALqHz50orNwmbbhl8bxwPvRhLdaOdoQzXX
	 Y3HG/Mknqm4Msz+ctI9WmYkdiTAyMeMAI809GTzto67sn38rEr6s1x0Fg3imwdwlYKed2
	 ZUYGfB8yI0dBw3/AaXI/RphLPKp09MBCz/phJ5R9bHuWR7qaFZWx2Vt7jvn6/u52Dtbfi
	 q1zF1gUnwGZfhschV+B9J3pR1pDAMWorwkh8UgJVY5uhXyIslBb5NHdUoupreo9Yl87Ty
	 Jx1vhfb24VsSZUINin34Gy7DcK9JuxqhbSGHEMkrgBousNtwXubvi/Gzv2nb2sUQu7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4SeqJfm;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B38606A339
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B38606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4SeqJfm
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso863169a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 23:10:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886630; x=1797491430; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rA/9ZW6tYf8CFX0u7qXOPgtYlzJw+l/Kq4b69ounW8s=;
        b=s4SeqJfm66SKxAK5cLuhPEZKE0msEkOHtb/vfBv6oyzc5S6lmlgEIQw1NNFjO6eDlV
         D+RcjE9iJ2US4gU79bn76sxZIQu7QUE60xslxKXtThYmeoym4hHtS4Je1H21bhnY9LA1
         S+682rKP/+H0Wb9p2vAl4m/uxlYarHfs3vC4pryXXemkrLhM+TX7QnLhVHV0QcUXB9FS
         4WYZKBAtinWUpTG0lDdjryem/LlV4t876gTW94hxky1lcm/6fTkJFUzhKv3QU5KcBVJR
         DuZALi78W2P6VRSySbfePMqQ1M29xi6BA3mYWeZfSOWQa1ObfESpyR5HVimQc4TsCYcP
         7Tvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886630; x=1797491430;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rA/9ZW6tYf8CFX0u7qXOPgtYlzJw+l/Kq4b69ounW8s=;
        b=Fiz8j2Ez5cuOXno4y8x/+PUJusg2wk/0EYYfTZCnG+DsaP8t6/0DDkwTe/pvqFt782
         r9MmgFImkoew3nUUq5m7c3qKct/0P7P9C0AhXOdMRymE1GKSkFmuwrF+aZKjaCxsJMVg
         Ubyxl1dmV8xfOkU2phYwgfBM/Qh/rvIPjkqs83Jzn8Kp3fXAGiM7OTFUpEM6dqLSrS6w
         eyIExlYsH/pnKkBFU6HJxKc4AGFkrIRvfUf9r+Bcg+CDy6Pfq2+BAGeeNYryG9wxKjaV
         9gYgIBhLzy4Esl7dAE50t4nzOadZL9Fp7lATK7v00GM3WdRbHXO5JqYD80pFdVsPOkqJ
         h2mw==
X-Forwarded-Encrypted: i=1; AL+hErFurrYuaLtT1zfwbgbHNfLwttVMpGppgoKhbX24L8+rig6SJrrKoD7oPyKxlabSiffFUaJzWuk364AjOGM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uVPhqu72IZ6ablfXGoUW36Nh85/7b1tHB10Alp0/0XOK2Gtvc
	U7glmIAB9HUkcH14Tf6lHejJlVUTcwQCaADqVocEvCfEONFkR2TdJgfd
X-Gm-Gg: AZFdTZdGiRwigEwKEE57EPAXKg8bL7Xzgl37/Pamc3ezWsLRXudMxI5qxvrNROmscVS
	x8uwLVLOIB9w7xDmE0TyvFESYxR/KplZYm1Mjn9RUhwhUMpc+EAWkNEi0QxCrV9htJ+cjy5A64w
	sgNEGMPuti3H6Br7Wmi2J9kTf+CEWn16hjjmlW9J2dOcQ0f2+TTsp7QwF1o7vFE6ypmZL5xstgr
	eV+t48tCQnLqxJGFPx3ySt1mn58S8CX75Ty8p7MTagJsOyQ7/RjDncoP5MNMyVcsuUkR6YkV5qg
	Ao4fe7jTYFh6WK/x4WccVkITwH3ggt+cJeULTEVXH34/CPQJh7vCyLESPMb9lyYZXxLGPUQpda4
	3x1QB7tNmiTsVIfcd8w6UxwFpVk3HHXwkqGktI+5UDI2rt37//nyylWoqwnt7iiQO/ql+lR0aoB
	2ocfhJEKVKvuOKZbiBkJ5RcJ8S7oC2arM3jR/GCdZJBwSDjkPMDGAItx4GjyPfstvYNpbCOnYEA
	4dQ2P8va2V777YqVvFC2S3U46TPYFSr1L1TfJLJJCT7KLfmDaYzo1cEH8ICkN3p02X7ZaDxGafh
	5b5P4B0AKVbmn4zW/0JS5W9Z7xfFt7oXV8zc6+FBYREKEi+fwK6VH4I+mSwtsEnQf+QQFPlQgRN
	S7+M/tO6HZttZOfutxEcRyFrqpQYaFWIBw7mD6q6cuvHcthz6tU+DT6Y=
X-Received: by 2002:a05:6a21:e01a:b0:414:2b47:9f88 with SMTP id adf61e73a8af0-41c5c7b695amr5340898637.27.1796886630188;
        Wed, 09 Dec 2026 23:10:30 -0800 (PST)
Received: from [169.254.3.1] ([143.248.188.96])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174704b59sm2952878a12.14.2026.12.09.23.10.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:10:29 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Subject: [PATCH net-next v6 0/2] rust: net: phy: pass &Device to callbacks
 without exclusive access
Date: Thu, 10 Dec 2026 16:10:20 +0900
Message-Id: <20261210-exp-phy-rs-maybelocked-v6-0-9906ef758ec7@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAFxQGmsC/4XPSW7DMAwF0KsEWleFZkVd9R5FFhroWG08QHING
 4HvHtld1EhhdEmQfPy8owwpQkZvpztKMMYcu7YU6uWEfG3bK+AYSo0YYYpSSjBMPe7rGaeMGzs
 7uHX+CwIOwUtjDIfKWVSW+wRVnDb4A7Uw4BamAV1+OvnbfYIfVnedrWMeujRvGUa6bfx3bqSYY
 E4Y994QKcG8Xxsbb6++a7YjI9sz4pBhhaHGihCUPDvlnhm+Z/QhwwsjgJ651Vwpq58ZsWOYOmT
 EmkZVxlLinNR/npK/DCPHaWRhgrDeaqc00GrPLMvyADuNH8z0AQAA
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
Changes in v6:
- Change read() and write() back to `&mut self`, since C45 access goes
  through `phy_device->drv`, which `match_phy_device` cannot rely on
  (FUJITA, netdev AI review, Sashiko)
  https://lore.kernel.org/r/20261210.143843.900962606479825664.tomo@flapping.org
- Name genphy_suspend() as the method that deadlocks in `read_mmd` and
  `write_mmd`, and say that `mdio.dev` is valid in the SAFETY comments of
  the `&Device` callbacks (netdev AI review)
  https://lore.kernel.org/r/179683164889.3148.6648887731312234838@kernel.org
- Retitle patch 1, since genphy_suspend() is now the only method it
  moves to `&self`
- Link to v5: https://lore.kernel.org/r/20261207-exp-phy-rs-maybelocked-v5-0-d4aca7b67e1f@gmail.com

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

To: FUJITA Tomonori <fujita.tomonori@gmail.com>
To: Trevor Gross <tmgross@umich.edu>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Willem de Bruijn <willemb@google.com>
To: Simon Horman <horms@kernel.org>
To: Miguel Ojeda <ojeda@kernel.org>
To: Boqun Feng <boqun@kernel.org>
To: Gary Guo <gary@garyguo.net>
To: Björn Roy Baron <bjorn3_gh@protonmail.com>
To: Benno Lossin <lossin@kernel.org>
To: Andreas Hindborg <a.hindborg@kernel.org>
To: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>
To: Daniel Almeida <daniel.almeida@collabora.com>
To: Tamir Duberstein <tamird@kernel.org>
To: Alexandre Courbot <acourbot@nvidia.com>
To: Onur Özkan <work@onurozkan.dev>
To: Andrew Lunn <andrew@lunn.ch>
To: Heiner Kallweit <hkallweit1@gmail.com>
To: Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org
Cc: rust-for-linux@vger.kernel.org

---
SeungJong Ha (2):
      rust: net: phy: make &mut Device mean exclusive access
      rust: net: phy: pass &Device to suspend, read_mmd and write_mmd

 drivers/net/phy/ax88796b_rust.rs |   4 +-
 rust/kernel/net/phy.rs           | 170 ++++++++++++++++++++++-----------------
 2 files changed, 100 insertions(+), 74 deletions(-)
---
base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
change-id: 20261110-exp-phy-rs-maybelocked-ddc59993efba

Best regards,
--  
SeungJong Ha <engineer.jjhama@gmail.com>

