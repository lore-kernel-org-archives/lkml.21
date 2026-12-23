Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019816;
	b=aURCepps6XyW1OsAhSFntJH2D6/ZQUA32xYj8uj39apQQJ7F/Y4WacwH1jeSHQLb8GuO
	 iVdUyU1vGSHXvl94PmvBmoI+0vrEVVc9o91IDcnCLl++faGg6ZOuSDtpXmQGCr8VNwe2K
	 eYc0VAh7WTaM6s0NsNdLXyglSrjKQqWJtMao6rkmas+hKZ1ycUFol3FckR4B6O8y1mfGe
	 sbYeQ4zjN+xotmrxa7SszJGdZNnS7lpI51ot8NaXQsGeGUeT/GDU+TH217EcfCiA5W0Ta
	 JcLf5kttEOC50cRsOihl/FgAtqOFMNfQSXU09GlRjAWKo7PFP/qRurnCpPmnkPG1Bdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aUO3DX3SQWnZlg+YRk5O1PLW6WEkNs0GJAYFy6VJHUM=;
	b=eOtLk4XKiyie2DnhQfERyA9l4ss0VpNIJniigDYnXlCYDa0b7nNooQLWfTEUHlC3yh/W
	 Aro3WT/g0AdsxgpVGgmSQVA3Hu5njuaXzuqRhJ84aqHkjZmsux0jytCmVXgvdjDEcUbdG
	 jeNId5/fcd+UywAj6TEkr1f91xHnucJK9heO6/RY6TYqRAkBJGKF/Di1rIoXLK7eYONPl
	 +roDRFGFPQXgIlMaPwtddmJV5EAziu8bh4Fv7Aq9NrkSSxWsSMu6w9E/X3rkO+3TMFwHS
	 0Nqn1mixc+Ft5f/+eD3fU11o0eTTl1b/pL776eY8uq8QTiDG7QquaXFWqURqjOyqUlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7q54ZbC;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8203606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8203606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7q54ZbC
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce3f051738eso1114173a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019815; x=1798624615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUO3DX3SQWnZlg+YRk5O1PLW6WEkNs0GJAYFy6VJHUM=;
        b=p7q54ZbC9z10yMZdXslMj43mKaeNgvyO3YAViOs4a0Eze7Y3jLtFBQtHLwDdIUPyzI
         cdMZiyUN6EUcdU9cN8sXbR6W/Sdry67yum3slMmJ77hg9+dnu9fSGKJ/jlYLxyDXYbqV
         myrWAb8PxyCRDXP1KElnUutD4ilSl+ZZOnb37W1e7k3WdWmcmh0xuo+XalgHZhxKYxTD
         BYIHQg5FQngBxOKJqN29bSd+3BbA7eUtY+s/CdyOBDvfcCWJZmrahgQJmTXokYNSDVWC
         LgywTgJytpREYbvJn/ITyi/Du9RhkVhMid5NY5WoFCaP8fLlpLgm/jkaSKIz5bXN7Hpx
         ELQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019815; x=1798624615;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUO3DX3SQWnZlg+YRk5O1PLW6WEkNs0GJAYFy6VJHUM=;
        b=cwEqQFWpG3x+BvjQCs16jXFMUwq35KoCU7fdklK3MKioBp9UH5yoKZBbOk5WjL/EoH
         anuuzSk9ZsjXW4hNIIG/jArEQf/F3wI+P8D40p/3VjTj1NStkio0F6FTFGFKpU4rVspV
         Dtbsd7cKmdPEe9YFQR6gNnBE3IEp94P3qEVkzBqPPtratZWqLxgM6KrSOS4768pp5LYb
         2kzYpHtq23aSKpF5BjjMyj8Fa2ovH1GpCdWUovcF2CiQmslWj1iznjDliRIrCHF4oRoj
         1D4mrBDJZdt+pXHHslztvvaAZP39ODxwxaq0Y+2ab1n9XGrqMvlHAEQhei+j20T+kt/R
         zGhw==
X-Forwarded-Encrypted: i=1; AL+hErG16NjdEL5YWqD6y4tY8DPijQzGbkLm8KgJwOted0KnTTeShunNKr8KY4xbxGpLntt6HSskNqXO3Cgj21I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZJ4D5jp5WNmlURDeM1FqHy2BUPyIRMdURBiLLcg1KjkbWx7Hj
	PTzCcXIe8YvZ8ioWV6gN7X1kH8/65KxjAUuur5Y8wXTnrBlcT20S015F
X-Gm-Gg: AZFdTZf4mX9AI8VdkitcBD2HIbxfU69FCE4I7s8T7xEEdU/x1pV7T/5v8eXd8zyEvTM
	2DFrmtdF2bu0g+HtvoaLHvD8bwCR0B2x/XURc27MN0Gk41vDNbgMHUIEytxOiZC6xe2norgWbYw
	PR8X2JSGITQzpPQ0Nw0vxL7xmR7PbRgSWSI19OKobozhFRpelfy41QMA/WMtwtmF/uEF9zY4k8k
	bTyhz0Pa49c2hHEoXkRvZY9Zo3PP7Bnn8mKI/KZ9Qg2/l1oSAEtcMWtTqZ/qGpUXrlAWEHwWrpe
	tlABosnq74evQyOmyyHqouVksy0OjkCqu71C3e+RTcJySA6deQ6dOsTaB0gCN1gZHWgo/v0Waz9
	uVAodOr0eqPuqIQ9peYtZGtMUVC1GDGvP3uBQ3MK6WTXZT3K9Bh5d8BxLsVrddk++R3oE8mqWrN
	gQRg4fBnT6B6tkIYDYojvMk6qVvkv7DACtJ6x6Oyz3ccNeJ+/GF6ySLwefKfbWiqPf4iNbiemIB
	5pH910lbo1W3Iy1LbbQiJSKiwiUS6ZiaFBGt1NftSsJv6RBdCYelMiZwcUejENa+MV+uIFmkvY9
	eRSIS0IicdaXWsTXa9Gmztf3smA0PUCPUOibIzHHKIhUMoAEtE6g9IC4eYt0StM=
X-Received: by 2002:a17:90b:588d:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bbbb5bf91emr4518964a91.30.1798019815030;
        Wed, 23 Dec 2026 01:56:55 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm10315005b3a.5.2026.12.23.01.56.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:56:54 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	linux-watchdog@vger.kernel.org (open list:WATCHDOG DEVICE DRIVERS),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	linux-mediatek@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	Akari Tsuyukusa <akkun11.open@gmail.com>
Subject: [PATCH 0/2] watchdog: mediatek: Fix MT7629 TOPRGU resets
Date: Wed, 23 Dec 2026 18:55:27 +0900
Message-ID: <20261223095529.953352-1-akkun11.open@gmail.com>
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

Patch series [1] added support for the MT7629 TOPRGU reset controller,
which made it incompatible with the mediatek,mt6589-wdt fallback
compatible string.
Additionally, it appears that the DTS patch [2] from that series was
not applied.

Following the same approach as [3], this series fixes the compatible
string in dt-bindings and dts, and adds `#reset-cells = <1>;` to dts.

[1] [PATCH 0/3] Add MT7629 TOPRGU reset support
https://lore.kernel.org/all/20260926-b4-mt7629-toprgu-v1-0-c124bf9ac273@gmail.com/

[2] [PATCH 3/3] ARM: dts: mediatek: expose the MT7629 TOPRGU reset controller
https://lore.kernel.org/all/20260926-b4-mt7629-toprgu-v1-3-c124bf9ac273@gmail.com/

[3] [PATCH 0/3] watchdog: mediatek: fix mt6797
https://lore.kernel.org/all/20261110-6797-wdt-v1-0-7f07755b6074@protonmail.com/

Akari Tsuyukusa (2):
  dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629 compatible
  arm: dts: mediatek: mt7629: Drop MT6589 wdt fallback and add
    reset-cells

 .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml      | 6 ++++--
 arch/arm/boot/dts/mediatek/mt7629.dtsi                      | 4 ++--
 2 files changed, 6 insertions(+), 4 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.56.1

