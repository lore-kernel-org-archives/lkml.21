Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442645;
	b=bV5V93rpS4Ulw+T/VLwEwscprGEJtlj67EjtFq3LeELS+f1hgpaTsKGHXpmqn0F97/tu
	 YRcN4mZaBjBDqZPXQVRG8ICxh4veR92DnRSssTGoVYYJpRQ6ZTSxeNNC3WDGgEyMajycF
	 6YFqgeDcJq1KwxvLSJZdn2PlCnTxMoOTf3ILAZkdnl6y+ZD5Vq1ifW0DU2+4upkCoYnZo
	 4NUHZeKGvAtdYOJvvCtdQbAO77BxNDWYShFworuaCP0JK77j22ds05c0PbAk7XQN1/o5c
	 u3VOdVGxvpJjVPYbSULpVkkTDkitjI5LoUAFK00b6wIrc+sqtgLCGvoL0fO5nr5iYJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=;
	b=kYVstkUs6W+oOeMm7Ni6GJynlVv7BF8iR/VbO7bZ7p2z1PG6QjbUgOB9AWGKm6t8pfVB
	 oZiAg8eVpOGcu7ERZrzk+er2u+hFSxX+ySyiCDwoH0w1bAVQGMyDgmrJnkyZkXeK30OPf
	 wWbXmWllfoRaTLwHV/2QldWyUzw4OWE1TTUJRlG1hIGyhvTDUUkVocztQix1bYzzjqUoT
	 z7MZmHr1535RT6LAlFBxenrcTunPyujpe49t04+erPfMKppmM5t7sYCmE8lfF21WzGMKU
	 TMp6wvZ2u6/Z2Wn0xjvwcILLEMgAEyuo7il6l5I5rWfa8vWrcMcVWekSW1gxMtgtmiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l33U7WSI;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F504606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F504606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l33U7WSI
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-170135e43c7so2935136c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442643; x=1798047443; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=;
        b=l33U7WSIewEeZ/fRYDwQiphuZIugCVncT5PrcPXLbBlOoabLbfrSxMuevsOxVWqTZY
         uTx/xlWqzGZAKvbXgKrArEwYOAlW+/eiKlfnFjt83tKLmrfnSUmm5017U6Mf9l3OMyqU
         FQ/3TMQ6M/c4YxVELSLNtcEmmAlRjJbt8boFlMc3pp/QU22UGRGAaljdZp+U28a4ySnF
         o5fS0JVI+yw8YfaEi5Oe+6dU5Ws8amn7d/Reaj5cBF8B4NJVyfSB5NDaaGE1HH4Gvj/z
         EMNzlB5k1Yz9BNLCJSmyhkLOTtY74buAgTcKF79TL4R6x80fgC00MJ34sDEtKE6TP70q
         oezw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442643; x=1798047443;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=;
        b=Cu+6ZbSAALgDw/EAT/d77efDi7Eie4EZp+szuFvPrKHrd+bCNgC/MXxLywhJKC+/ZQ
         VgHqpfUOf/VEdYkJYxUiIJCyoTEGEV6LQ0xL7biFZ21cdy5iZ3Thq+LDySssgEC5HT0F
         3xEeftKzNteqz/bgePGpTqXSgvyMJ5Mshe/eOHOmWbAOiZHWBxlpo6uc2BAxlznXM2TA
         23glhi611E4ESnBJNI9yKxtKHVo8EJf4R4EbR7n4uOoP0vnDcivdbkpP5DpAtFqfRJr6
         eQ9JwIu3as0MWcHdJf7DwKGtUZoxaGg8dsY5E9LQhvvLfgQ2/hvJETPSkHd8OvLxAyG7
         JAqw==
X-Forwarded-Encrypted: i=1; AL+hErEVWpChJM8UkPDQcem6ky5/3wHyZiGtmYvnM/L33W8JEMnFxNP1OvkhnTtU7i8iqfQgHOkRVNcxA6k5Is0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFV0HSd4rfaYxrObATb7xJK83LS4gLfVnaxIkFN54aFvxdbUnb6
	inQncnYvbqS9HagmQJ+sF4tneS329+xAENuoSqnzV26Til7YuLbTpNl/kITcPxxO
X-Gm-Gg: AZFdTZdQcEGZNHc0GfShqMe6tVgKHV7Xwl/Ngplg+UMtfQORPmLFISLru9rU20XGdiK
	Yv3qIj5tlaaUq9QulYCHA1nN1InOm51t2HJfJ5llYfCyLf9PVRa7rEJ25hSJZPe1H2zxPXDnK/9
	V4YWTxe7jLmKvV+Wnd5H3liVHo4JwkCaH7XQIjWmWkLzGDp09mqn1IC+iCXU9tfXQFyqTQvHqvQ
	azGMdxxnu9by9cxOTAqov6I/l565Jxsv7YkM20w1DO4cqBuiLujAkkPbMBuByBOpFKfyE48dojJ
	kLubxaGQTNWDdcZH4buEOWzOop66CyEToM3X1Mo0rLCX6Q3l6QkIxtHqkkykWfjinDVf1O6Duyb
	Yk6EkquKZPuWpiLMYWNPmlNQ38TJbw0I5YA/TcUe03//EjxIqC2I/Zs0Y37TiL4bH8CiwJ1gNay
	SDm0uGypYj0sQMlRXtVKAveR2Q7rWL6j4BwXxuhIV+wfWTDkcwqerZ9jiKlVdtvxRQYLYkJemQU
	nibovs4jn1s7Mmgr9xOrqpzWYPCcKQG7MEHypfmgpy69RWS4o6xrFZhKYBId86XeU6s7+2I3oaG
	MUbyvhREdFrUTHC8EUkwtsO0u+YUoEHto6qL/N8bd92H/FU9wKPt3Qz+5vkyU86cHCvndiJohFO
	phSse/2RZurPkEu6KuF6EIGTsrhIMYQ==
X-Received: by 2002:a05:7023:d21c:10b0:1b7:71dc:8d7c with SMTP id a92af1059eb24-1b8e7ed6bcbmr3166324c88.1.1797442642914;
        Wed, 16 Dec 2026 09:37:22 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:22 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Subject: [PATCH 0/3] pinctrl: mediatek: mt7981: Fix wm_aice group names
Date: Thu, 17 Dec 2026 02:37:18 +0900
Message-Id: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3dwSc0sLQ93yXN3EzORUXRPzpOS0FAsDy8TkZCWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgBQZix1cgAAAA==
X-Change-ID: 20261217-mt7981-wm-aice-47bcfd809acc
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1053;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=5Ph5XaWLCIm6TYAILaoKBagnyyad6YrnZyYi8y8hoAY=;
 b=/88hVqp3EUEkEuqiVnklsE7VX63+FsZmRYpIw3ZXVw0mDaAtBUMVn8yLIRly3lTEyVHLi5+Fb
 nQsEopaV7bfA9osT5Vja6SakptMDyM2KYm0UG6y1MBiM9Ete+QQDEm4
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=

The wm_aice1 and wm_aice2 pin groups of MT7981 cannot be used. The
binding and the driver's function list both use names that do not exist.
Fix both, and correct a typo in the pin table of the binding.

Patch 2/3 can be applied independently of the binding patches.

Tested with dt_binding_check and a compile test, not on hardware.
Prepared with the help of Claude Code.

Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
Minase Ray (3):
      dt-bindings: pinctrl: mediatek,mt7981: Fix names of wm_aice groups
      pinctrl: mediatek: mt7981: Fix names of wm_aice groups
      dt-bindings: pinctrl: mediatek,mt7981: Fix pins of wa_aice3 group

 .../devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml          | 4 ++--
 drivers/pinctrl/mediatek/pinctrl-mt7981.c                             | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261217-mt7981-wm-aice-47bcfd809acc

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>

