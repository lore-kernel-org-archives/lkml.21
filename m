Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090988;
	b=ilHxJitRy+7pm7Zs3nTgestuOr/oYKJ9nwEF/dUXjbEdI0+LNHcc88g8xQzAg1IoJcwu
	 b/ld8g+eYmQPfNkRqNHOUmndyyUO8snyO/ID1rIoB7gBja8XwchSgvp6yi1wGKTtnwL5L
	 XuVqEV4v3BUrzkZUdXrrCv/CnRv2t2OlM520yRE2DVWGyowijzrJ8g6w83/z0awevKQ8j
	 B4bRvGcE4+ZZWpJTA3aiExjf28sujkUNukV4RfZZ6/mFzCMA/xhTla2yWayuuQvNj2qRF
	 V5CLW1MzedHbr9hco76RPTzT2com0gRqysvCUkWY0b7duK/Mi7ekcCcPX5YrqhUrZtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IOTIOJQ/uJhKGMrDyrovIujS5/50cZoR95Naa1hlk8I=;
	b=MhhlhyQzLsHqoVzxNSuco+4bWrmeqC6Sf4ccQJAiCc0/KIqgKz7rmoX7gZeYcvJCL3bq
	 U+J+Os6W3yBnTRqhv+L1HQmA4m9dZL1y2OD+JeLEnEB5ZQY0BwQ+rd1Nxi3sMluUpL4r4
	 3x2SlT0eeIM529lYzXkOnIJckn5lWR4jSSao/l/x24MKbXUuRCWyjek5rG7ZLxCmvgAs1
	 N6Lx9jUWRGu2Yd/v2oAM/soZgTTY6sGnbvDk+p9X8hWqJXyK06Shzoe/fPsZHgVCXKjMg
	 WfrMJ8+BPN08LC91UQGGnhKBruG0A/rDpJQ105GGPe3OOQ2f6UGrmIyuS9xcOiKqjfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Od7xaogW;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803DF606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 803DF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Od7xaogW
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cc758830601so8067579a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090988; x=1796695788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IOTIOJQ/uJhKGMrDyrovIujS5/50cZoR95Naa1hlk8I=;
        b=Od7xaogW4n2RIhfrWhPoMkGbQMID1lnvLXxErdcIL4/4g9eob1oo3e9D3bZ6Pthxmm
         nmO9awFSQnYXkfdQqQOE8bSS8kS4yZzUYCo2zowQnUIBf8aw8zSr4vk3Re3cSwgftwPz
         UY1r7XJFblmdaJ1QiFvznYGtp/j0BglCuVZlwWCm8VYCE4z+/XEsvWxQa3dSjnvd1BFR
         xyA2sUUiIqwHOU7vUnr+cD0HXp0ALDdUZjBfp2XXLc4n7ZzFIm2dmzz4mW2yfQTu3wbB
         ocq2CsXZIOWAX4ES7H7N02CraDBCzTpc8cJCFRSTP2ElY5RgX3+zAl70yTWF9MEEOvMa
         wKtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090988; x=1796695788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IOTIOJQ/uJhKGMrDyrovIujS5/50cZoR95Naa1hlk8I=;
        b=SfIBx6yiFJHlv9C+WJaVIEf2DSZMidgVUoVarommDvIRhIuHd/ys1LbtsCZM50xVjZ
         F5STHl0F35vsRFs8ah7Po0IiOnkP0GpLxyahYBr/3pRdvXS/+pGeewqvvCpKondkHreE
         X+e66lQHdt8NvL+u3aVJGweI8GdZtdJhAcxCnPTZD3SV2xwZuVfRpV4hyK+IY86MZEb6
         J2y3Wt1XEmZZ9MYv7lL01WHBjKnWmABSoqA0FIid7eYQghF/QDegzVXE3+r6e5FX46Eo
         z1En03AENsi2LgOVlMwMa54Zh3tLwzWmDNPY8LW+fPouOAeIE2CL/Vnmxd9Xlh/O3VHu
         uvGA==
X-Gm-Message-State: APuU4Z9Bqf+S0UzdHeeOxXxMJ3rF3yHM1fU5nUjKxavUNOTL26OoHC5T
	sGzBCPRUvxmtrwBBDTFH42UCri8bdaDb+YS0Z7QOpy0Pwd58QHSPDhKC
X-Gm-Gg: AZFdTZffvTO5KPJlWrKtAxyd94+C+JnqhboQ+vetiQ+QkZXmYwaIvfW0sJa+6GAaBwe
	O+F1U4gtKIngHQJsfkuDr06PXwuCl+R6JqQ2U+mGPIvBAOmHJbGGsG8Z6tBzwsxJc/kQogLrSEb
	wxPovz+VGQ5JWVcLp82lV0VwXgM4Exqk9i9wGLSVZgEo/pwfCH88hepun4/XUKUDr4syzFQmmP4
	B4OsMWR737QkGqwkSJrgFlhG5ny9XEUv05X9Kfd/3QQKSLJOThu4ZAMA1zvwCehuvFLMU0LuS43
	Ca+5tax5qvp/2RaOKryWl+E6qsmK6Tb5gC21dhXrYF56qHV/WDW6peU1TLBUrW5cVfMA3q7siCN
	WxxDyA8VpV3QBAPm7R4RSzC1cbhJ5gw7iVdmTnmCPdLTxRJZLEH+hkE7kKlg8Mja6vRct2q6yfJ
	zW2CxktROdi3gzGJomwRwxNz2uMt5ErEiuNcKppuaYfD583zKwNIH+yfZMSt3UNF8u60/NxC912
	SrhFJ6hgX84izcac55ERgaIVMaoTGe+fUmEnGnorkvtJEeXHE5U3dRqOO0TnNOsVLmkmzFI8CeA
	sRJGV/Np1fk40PM16q3Zurh6Tlu5KQtdy+RxHqZP1iWEG8xZTTaP+9iCGzgdqW4SBZ7+pHfqQMm
	Dc3Z+DAEpkmX9RhBnyWYEN81Jnm041sdjWTAiTlToQvN6UlfvrMiPaiDKoYxSTcxOhcmEDxXX27
	ihT7NOohlMz4s=
X-Received: by 2002:a17:90b:4a47:b0:3a8:9d0d:ca50 with SMTP id 98e67ed59e1d1-3b41c8fe84amr37879667a91.10.1796090987710;
        Mon, 30 Nov 2026 18:09:47 -0800 (PST)
Received: from sanjays-pc.govzhome.govindz.co.nz ([139.180.95.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a34asm54705463a91.3.2026.11.30.18.09.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:09:47 -0800 (PST)
From: Sanjay Govind <sanjay.govind9@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Sanjay Govind <sanjay.govind9@gmail.com>
Subject: [PATCH 0/4] HID: sony: add support for new CRKD and RedOctane Games instruments
Date: Tue,  1 Dec 2026 15:09:19 +1300
Message-ID: <20261201020922.3552247-2-sanjay.govind9@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add support for the 2026 CRKD Gibson SG and RedOctane Games Gibson
Kramer guitars, the RedOctane Games Stage Tour drum kit, and the PDP and
MadCatz Rock Band 4 PS4 drum kits.

Rock Band 4 drum kits report a velocity for each pad and cymbal. As in
hid-wiimote, these are reported on the hat axes, so the D-pad of these
drum kits is reported as BTN_DPAD_* instead. Existing instruments are
not affected.

The guitars and the Stage Tour drum kit were tested in both their PS4
and PS5 modes. The PDP and MadCatz drum kits connect over Bluetooth and
were not tested, as I don't have them.

This series is based on top of "[PATCH 0/2] HID: sony: fix RB4 PS5
guitar battery handling":
https://lore.kernel.org/linux-input/20261201020704.3545243-1-sanjay.govind9@gmail.com/
Only patch 4 depends on it.

Sanjay Govind (4):
  HID: sony: add IDs for the 2026 CRKD Gibson SG and Gibson Kramer
    guitars
  HID: sony: add support for the Stage Tour drum kit
  HID: sony: add support for the PDP and MadCatz Rock Band 4 PS4 drums
  HID: sony: report the battery of Rock Band 4 PS5 drums

 drivers/hid/hid-ids.h    |  12 +++
 drivers/hid/hid-quirks.c |  10 +++
 drivers/hid/hid-sony.c   | 184 +++++++++++++++++++++++++++++++++------
 3 files changed, 177 insertions(+), 29 deletions(-)


base-commit: 720806515cb6921ab05caaa6f470f7054b56385e
prerequisite-patch-id: 78a115ec515d2af27a1c66a4a2a6bb57460f2f5c
prerequisite-patch-id: acc666175320e698e0b990d2b90926936d57cf98
-- 
2.56.1

