Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124129;
	b=MROPQpz/2NG0dV7MKwZCt69wUCAICOcA0tUs/8JFZa/6pT1q4Gy7wP57mpUjfMqbinMZ
	 gyAl6AQRBZmMKpI2t8L2eu5zdC48CHzhDmfsHCv+BTXYrx60mi+Hj3rZItzH4y1OcVe8z
	 x/73b585vdqVDbaciiY2WhaCW0J/OcA2x6htCJa5+YcfYXll1oGbtSY7VKSgwDb4B6wiF
	 yeWxtwfdLztO5szY3/p6L7Gk4fT3ef5XA8bit0UyKym/TVS/7Jc6jv+s3AMZGgGKvO+49
	 DCCq+q9fAHt/J4B/o5Mh33Haq7I8KDDa0Udxv05kdWcccuAGy4vi1vyWxBUkCCwRZfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wg4A2VAF1qfHKMNe/jD352vqPzqYlq3AUli63qPx00U=;
	b=AKUGf/5T/El+unwFXGcaBa8ee0L/lj4CfTPzzStJPxGyyTUbnJGR5I4hJpWwxORw4M8X
	 unvKxnfvktyZqYhrR+mJ9gqm8aV2YI0eVfOL8OZvfj9dRddSPibbJ/ALbQRZWNeIfqWD2
	 w/wjr1NAvxb+WGo/YpXt4eiR+VJAnOtu8eGQhsiL74wm0xA9WLHELc17lVlcvxsPGG+p7
	 wz6OSpmOmSd+jKgDKgpfLYus+Hz8mKv9HirwK6gp5aLRydiz4i+FFECmnLLTLsLWU8XsS
	 nVLQ/qRskppEHmSiDyVB0aw2U/nUiNXF/gXmeCgiK1q3lts3VJyPewu1FW1yaRTF+Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHiGXXAw;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E5D0606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E5D0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHiGXXAw
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so100904555e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124127; x=1796728927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wg4A2VAF1qfHKMNe/jD352vqPzqYlq3AUli63qPx00U=;
        b=pHiGXXAwHvqei5CaTTUIXq4ijRPzwV44V2aLv8QDNFFSIPUB0NGaChUVW9gFz8qVr4
         yJEHPGmTJfSNM/E8vI5UWgVZlNOPyPKhz78qu1NsvXEBfK2C/wnz1u1hG1STdGu0bbZj
         P9rljsA7S7myNAS1aQH26hIBeZsLH8TFIbHJ8dt9rjFtMme9WQESSyCZMhuAs94YuMEJ
         xB9RZtfgkFmuP0rfWz8lJOjhsww53JjwrALgYjbhDA7wJ5dM7H8lSWm37DfPejcAjU8i
         +uS15h7hulH8Lmn77GUw5JoYb40c3MSqWY9iKbm7BexyorTw1qVn4P84TkGxdvn6tzAT
         GVlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124127; x=1796728927;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wg4A2VAF1qfHKMNe/jD352vqPzqYlq3AUli63qPx00U=;
        b=ufLqMMMES9EOYbpG8vzYY2QowjOyMr641DWuF5NNmYtFI55syc4zMqUNcKtCLBNpAK
         NOThTQyaFzB6Da6eX0wKfhyY8xPIr519mBx/87NLmxn7N6P3HCfCuhxEG7OgxlvT6tbw
         eJAMlKAZ8WFS/LeMG3lqrGFo4FFQQa1n3ualL2VWh7rjmrt77aBKUb1KsNCetZufKV/1
         0FsKL9OUnSoibVnFChj982b3G3YqPM12uDKQwdZAzWlRtYMwYXA4t/tIo/CdjQVEw6Fk
         pdszN7bnnVvyPmDn8cwQQtLgzkQH2vgIpVZErfEBwRqzt75UPfnSmbVz8MjZ/eggqwZ0
         9A/g==
X-Forwarded-Encrypted: i=1; AL+hErGGM7DXBDPHcdrhBB/m2MOHGWdXC9fjOciQzxmOHXPUM5Kx02N/Hr6EK8YR0Xyvf3SXUNF7MD9nJqELQNQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3TTorawCnhxn7b1z7ghJipaebRKSEbcFv9XPcTOgAAlvXjz+A
	7tf/aXGTMXofigvfVzphqHWU6Uc7W/uAMIALzZ59xTpjD4kcjURr8zA+
X-Gm-Gg: AZFdTZePnqmF4GMpXKwE1L6piQMeNRWO6XND2firmpX4v2/FbxR2VH0r/ZwSr/qhXsS
	GmaywPbadtesoL7SwaKpdM7W5rkK01KNdtyZW8O0TEa2GmyVCuOKC4MaRqTDhhZrA2ENuhaR3dW
	v/TwdLqRqlrCoGTSOpPe5PVdW5cZhpatj/y7Ig86MpD+ycQuuIz6lg7gH3YPYbUmKSu/a/fZllR
	+J7r1zbYurBQ+t9dH9ly4r5FhyANBN7MgwKXpe00IqkHVXFXZ7r5C34tyJyxeed42ArPNT7Coer
	7RnGOCalLjde2/9VK6E+XqAIQ0Cl3H1XI+q4qjjDlrf/Z/r8UBazWzsIDSR7ZPCNpmGz3dy2u34
	/C23WLZznGcM8TQi85qcHJ8IxG/AoP/dSjJo80naX6ydTMto4DTbrOcGRHfavEZjl+DOYbHrJV7
	mChgr+3A+AZP9mC9mNFfkvCxufIxGej7fnL9qMLETRr9GWnuCtWNkcxD9nNyyhFt7P7z16uhbKl
	jbsuG8FHN6YrWTJs+A6zhOZLlvzz2kIHBVyvNk2CnKXx2jgZJPttQiAs/tM//+DMUQy7dTOxdB9
	0R1gmk0ao7cG+ay2yUFCd4VIH0KZxsXnrOaerHtab1KQxms=
X-Received: by 2002:a05:600c:4e02:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bb88811c82mr694942795e9.12.1796124126739;
        Tue, 01 Dec 2026 03:22:06 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm72545503f8f.8.2026.12.01.03.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:06 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ye Zhang <ye.zhang@rock-chips.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>
Subject: [PATCH] pinctrl: rockchip: Check the error of the pmu syscon lookup
Date: Tue,  1 Dec 2026 11:33:49 +0000
Message-ID: <20261201113351.342509-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The syscon_regmap_lookup_by_phandle_optional() function returns NULL
only when the property is missing (-ENODEV). On other errors it
returns an error pointer. Before commit dbd2317d7b9f ("pinctrl:
rockchip: Add rk3506 pinctrl support") the probe returned the error
of the "rockchip,pmu" lookup. Now it stores the error pointer in
info->regmap_pmu. The pin configuration code then uses an error
pointer as a regmap, which leads to an oops.

The lookup may fail with a correct device tree too: it returns
-EPROBE_DEFER when the hwspinlock of the syscon or the driver which
registers its regmap is not probed yet. Return the error from the
probe, so that it is retried.

Fixes: dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
Suggested-by: Bjorn Helgaas <bhelgaas@google.com>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---

It's one of three related changes, but for different trees.
See https://lore.kernel.org/linux-pci/20261127101915.1348807-1-a.s.protopopov@gmail.com/

This is based on the for-next branch of
git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git
and applies to its fixes branch too.

 drivers/pinctrl/pinctrl-rockchip.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-rockchip.c b/drivers/pinctrl/pinctrl-rockchip.c
index cad602fa41ae..76e6ce2d52bc 100644
--- a/drivers/pinctrl/pinctrl-rockchip.c
+++ b/drivers/pinctrl/pinctrl-rockchip.c
@@ -5022,6 +5022,9 @@ static int rockchip_pinctrl_probe(struct platform_device *pdev)
 
 	/* try to find the optional reference to the pmu syscon */
 	info->regmap_pmu = syscon_regmap_lookup_by_phandle_optional(np, "rockchip,pmu");
+	if (IS_ERR(info->regmap_pmu))
+		return dev_err_probe(dev, PTR_ERR(info->regmap_pmu),
+				     "failed to look up pmu syscon\n");
 
 	if (ctrl->type == RK3308) {
 		ret = rk3308_soc_data_init(info);

base-commit: 948b743d6ce070e3d6a31806b8aab4f151e69178
