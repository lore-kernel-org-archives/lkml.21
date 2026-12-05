Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472916;
	b=wh8wzxos7xkJSUHS4M7CBRSJgMC7nGdrmq/nDcC9uXIEdTUE0tsiAZiw0Zk/+Wevlkgk
	 W9VQAP7JgKldbjkGVjhgMrhU2pOIw7IE4g4xq9otLOkwCF901ud1wUUSBvqoYnOqo+AWk
	 IFpzAteUgZCuHUPbRLYsG3WMnoSRfQVMxFuuf/E9lXu9hiEzQ0Tu9J0dfkFEe/XXS9l90
	 9p0KNkRRUy520vBSCp2QHhNvNE638Eb9XuYUMM8X+bkG9dd7Qz2HzbnBBTqViUNR3vMbs
	 Dwuzj1FUml+DaYcIy+qaFBBiDKCJwTC7KXarUpeQityQ0Sfm3guj5zScRjTpiaXJNsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d5h20Jz65kf3ag8HEPfLO1Ob/0JSbhx/iF5iqsZRPhg=;
	b=MUq0RnTk/h7rhdj2EDtF/XKjug54PgUqX0jFEf5BKBxfa2NQeyX/rznfjLH2EIQZXnvj
	 2eNcRsutvajEc9FblEZP60FxX6TBwMzNrhMZlSreIzNi9o33zc1AwopDkiE9lRtXCVejr
	 PHe3xtJqtNWYVyx3C6aIg3nLX6k5oDKhbVHR3NRP2scDI85vJv18HJn4SX8s9cmxR+5Gd
	 0V4WHl5mZ0+cSjAmhyXjwkniruKYLX7hFiYBK9cr9Z3heP2rOmkTpEozwDausW0r/egiL
	 rUcVpvQJw/mQbgOjJqJzpjwa5kN0Rjfl5a9xPKXUHKgdJWGzfCbX7Dpkbpq190IBJfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scEkfK5x;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34813606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 12:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34813606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scEkfK5x
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cddac941ed1so812107a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 04:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472915; x=1797077715; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d5h20Jz65kf3ag8HEPfLO1Ob/0JSbhx/iF5iqsZRPhg=;
        b=scEkfK5xdS3S79a9VBmjaLMFhFssalIy7xsXI+8mJ5HJKr59rOdfZzMCVbFiPFMr5K
         RKgWVPH0u1RtgQq44KOmimVrLFrsCoi8UmOWyUJCYUolpPVg7WvxZs0My0WSDbKCjjbY
         HYhaHAp6uG9RPWZLPB18uJ4v6XU5CKG0s4d6aUoCW33hGNfqIzFneRjmWYqPe3KpIVUd
         JLbJqiaOxyNOymhvoLZi+8XvA997yOs+f9RcGnByzqfPcm0VOfXy/ZaHL2KmWd4cHKeK
         zVSdVqdHPbiN7dRv0i+oqCmsXrXIs4k+2CnE0EztPx2rje6RTOW4zKM9IvYc1nXpfqiM
         SmMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472915; x=1797077715;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d5h20Jz65kf3ag8HEPfLO1Ob/0JSbhx/iF5iqsZRPhg=;
        b=Ug0NDG8Xipe86g65UrlwI0TSAM14/VjFQUDRX+N2C9MTb/xgOfnYb+eAXm53EHTSVV
         Xe4hj0qr9+/1koZqGF5RFzbiNS1Vvx+LylstAgQKE8Md9JKZfShjV0+myPmIZr2iih5B
         uBHbq399CO7Xj5NpCE4UXGFhus2dNV4GX8FJBMVN1XYEPsL4crMMh7xPvPXDUhNa4rsu
         M0jNdkT747v2HJNMclL102dp4ApzEgHTqocY3HjQ5AidBXxtmD/faIfrAk90jyYWEJsT
         0GMa+Xos7OOI7o7NSpbjradTXnJ39Bhgb79GCbe2x6v75gAg4vxiLEj5YOrSfc2idKpM
         K9eA==
X-Forwarded-Encrypted: i=1; AL+hErFFiER5ZSChcPxxLD/AxQoyhTdHwcjuLGPgbL9o6dU3eJrQQELE79LCpbCaliANHNw3zCNI1iNzKcFCfOY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TQ02OtCNn0OGdtoNAuP3yiTVrW86wcE2v/yWFzlw+ypuuEahe
	4XpzkLHGks1vMXMFzxR3cvKiVawJGhXqKQVUVKtlwqygBWZePfQ8vCbS
X-Gm-Gg: AZFdTZfX3hUYKOA6792mVUS8rQsG6zGgdGv54e6JUkj9n8/xX1AEkz3b+WLYvrGmHgE
	ri9a1o+/VP/hQG7L7YhsiOCUSJgRCijo1JxtFi69oy/jtZtM0mmQeUSO8T75xMrGuZ3W/wRWjVH
	zCxivbK2w91Bko2gMyXtY1QZHAv7HW3TA53ziU7MoesT8jeMMetV/zLChpPdjc6GFEMEA88R6r6
	qJBXm/KIluc6gu9L3ji7oLOWmsPaEeEtDaLIs3pjUz8g0jNH1gvaMut4jNLNpAPfDSHmuiib957
	xB/c9h5LpXaw+FnOFUHI38hEo46GqgdXdui3O29FDOTrYB3cFDgojWXLaWX/P7LDMY91LXAbaoV
	2lhprGQ/+jSm9+kJ5HLOKWRk7NzF1ARDJNAwlVMnHXhrrUvl3BxnD5GWo1FdWrGhfJj5iqTepxx
	9U3xn8PnX34EWxD5W+o243m11w1+tPA3e9sd0gRyqAIVmmstdM8Paqm9IGmy1Jpei9NMUWW+sFn
	24DaflsWl5yLo8q/wKSWgs85NeXNjKti4LGmwaXSDj8hKI2bnaj3mk9ZLdL4KO6iSUxOWbjZ0ZH
	I+nOEXG0oJmyZRn1psFd15T4VUcyOwoLZhpF3Fs=
X-Received: by 2002:a05:6a20:431a:b0:3fb:a69:848c with SMTP id adf61e73a8af0-41562919195mr5188344637.63.1796472915474;
        Sat, 05 Dec 2026 04:15:15 -0800 (PST)
Received: from arch.localdomain ([152.175.35.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm2769609a12.26.2026.12.05.04.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:15:14 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Sat,  5 Dec 2026 20:15:04 +0800
Message-ID: <20261205121507.52434-1-jerrysteve1101@gmail.com>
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

This series adds support for the BeikeYun P1, an RK3328 based set-top
box from Shenzhen Meibeike Technology Co., Ltd.

The first two patches add the Meibeike vendor prefix and the board
compatible string, the last one adds a device tree based on unifreq's
out-of-tree Linux v6.18 tree, reworked to follow mainline bindings and
conventions.

Jun Yan (3):
  dt-bindings: vendor-prefixes: Add Meibeike
  dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
  arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1

 .../devicetree/bindings/arm/rockchip.yaml     |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 257 ++++++++++++++++++
 3 files changed, 264 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts

