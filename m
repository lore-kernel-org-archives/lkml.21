Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426713;
	b=AjqzzXPgQN6q0fWyt8Sv7mcFQwcvI4LmuY2D9ChYqA1VjjeZx3l2u1TdCaM8X3C6Kdl8
	 bhKjPBU6+w5/aw/8f+nn415FIJKjwhdtez2eZN0lPyFQxt1Pu2egj28OjYxG99mQjimTu
	 Gk63nd1qDLJGAsJhI/yR9GJ8n1wNO0W1fjj7QEVcKh4Xyfr17oBddFK44FdOgqfLGqlXM
	 YETPwHV2/2eRBpxnVVi3yzfBt4ygO6Eux7HxPldrbmsttahOcgWPA1d+aa1ToXpICetLz
	 LMOqMBEvvZJ8GKgs5CY/i9ZKXoW/MxH6dz/GDXlQXvEgqtVinWoR15O9uZcSwCZRtug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bLIU+61B2vTmWw3kprDqg4NmU/8vMagjXRzmEFpdNfU=;
	b=MBWqbKCB7TCX6FGvb1Z9tIWd+SJVzWB/MLefNlkkHzCyqqBOS+wwIJ3KeZ/Z0iTe+fk4
	 Io4WTRyFMBS6AvNVj66nMu/yFKDyYqZiH8tpLlCTofPNAJPtv2lrMm4xTceVs5MvLQuzC
	 OtDJkOyKs9dlljWGxXJgulx+pPdKL210smwwCPKFXQheaRcd1jhshJGt4/uMNd8b1mWYY
	 Up6efs8pBsowIMogHAahY9b3McFWrtI3oWVr4pxfabyIhe6FJpJuVpaWjy6BXzC6Hxytt
	 ApZFaZLy7axQmui58bKt9wWheebj+FUSQ4FJsuS4fEMpXjJpVPYRQHiOF/oAs66klNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQf+Kjzc;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B774D606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B774D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQf+Kjzc
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b30cbfa628so10028457b3.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796426712; x=1797031512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLIU+61B2vTmWw3kprDqg4NmU/8vMagjXRzmEFpdNfU=;
        b=YQf+KjzcKWJOFQ0mUYG7rZtQy7D80uiLwwMqX8xX7UMZeF7X+xGGBW/THw1GIhhuGa
         /wkm78HASemdOlyGJv8UZbMdVSKNoTJv709vDxXNrxMMXKWgALj9qmUkoVzaPJ487jlG
         IhNkXSVH5I7URoJKIQdzbvj4/EeZ2MCrZgSfMTFrueTyf39Ynwl69QqlrypAKqaVaL2G
         hI/Ww1BSJ1GMHWWEo4c6fltXS4uNQy8fFuNaV13WYn1XxhMaFqpZK39jjB5wzmVYN18D
         Y6cea9zQXuOokJPzsnr+qFVqKn4lTAY7BjUqM9J9o7K6LaH+Ji5O/BHeYxLR+YEVIE5H
         UgqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426712; x=1797031512;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLIU+61B2vTmWw3kprDqg4NmU/8vMagjXRzmEFpdNfU=;
        b=NOMHpaaUttqtDi5mtNPjjKviq6TBOuNGcVDZfhmDSIQSonXwaj2jlZOGgWUc99lORP
         //LzPEkE08x1/sq/i2QZuJeRdOGzsH8RofrISjFFb1Bb2t39aHIEUMyViMrqccnOzZW5
         RbiD0+xOqjsI/qSubDgWHbDg6zR2cviT45hGzsuDxfc+SZd+CzUfxeICzdVQv6u0u6p3
         q13FMuLG/I97BB5f5y72gqf5+oUTJjB31A0aHDAHmBRIRAE4T+otx64nLZJGBXXhaSEv
         T81Ltspj9U0QB7nB1msPa1JK89z8hghGMy4IzG4rHQ9kZAp3zjTdWeu0tjgBitah61jI
         C3MA==
X-Forwarded-Encrypted: i=1; AL+hErGD2NKZLd6icwQO/Qkr5R+4oV92U1RktrB2NA8rQc1x94QNaHwpYKC13Xjka054Jtx45cVlAB7NTXomqrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpDXgV6CA/LKPsVgip679VfS3tFbCDE/3m7L7hZ1PudRmWWn98
	irPPcKxzxq19e7LbmMBUI+n0cbl4z+4dxDMH6uIAmf4ahN3I0A4WMpok
X-Gm-Gg: AZFdTZd4rOsSznYUdmqFzO3U8uBk2lIyIbMKyUN29xNpzhpKQ6d5/mBLG1sWZp++Lyt
	0d6zuDfkmEYAEveb9+yspZV6IYl7pUI/qf8fXlOeiSIz+4Jd3MvlbFqFOGNiJ2MJVGicUdPnRQ7
	ZpXEE6Kk+dxJe7n+OpN5YlBg5FMhCUXN/rVOowucrQh9qrYVOiN9joFnlWYe403r3qt7vskBgcB
	Y4t0FM3btXAK0gLXxixqn+szzY5z7MgwGi2zGCyZ4DIIixCNuLqNjvq/0As1Ak2xAx9tL4jl3U5
	p3nlyQdIHs53foZPMOfEXLxXtZjBZ4mO1iq5Ojw0SC/xA+u4zqRtGFJIbHXWMJG9jrRQbEHUtc1
	JrgM1HLnCKmsfd+rbG0WMEenuFjxYOqPEGYn08RjWw2ot3lYfM5EPGQk9fOufIldCxSrZb+u9ZE
	NaSHmFtYeHj1OOmaWw1MbvWBH8SFnX75o0NbJ8fdUjX9dyx3OZhgdu69CXYLznEw4WmdJlSweF0
	8UDCBNMP4R7mQ7TO+Eq9xT3QJy7K/KVKiYXoSlkp0eedEEfRRyqIIZTKjsm9DuYtA4D+RsRsG5/
	8+nLMqLIfpR12u1TfODu7/RlJCC0FUtI/n7BgJOirXNZCQb7CIKFTyv/VfnJrpKy0Ff+EMPymC1
	xqE7NhV8T7MqGozUd58Bx46w7n9co+EQd57mxUO/xic3LdR8MxdBWShnx2Mqo0YD6FzaqgpQAv5
	+45D4WsyvO
X-Received: by 2002:a05:690c:e3d1:b0:8b3:4b5d:b26f with SMTP id 00721157ae682-8b660da0ef6mr19256367b3.50.1796426711653;
        Fri, 04 Dec 2026 15:25:11 -0800 (PST)
Received: from ogremagi-omarchy.lan (108-252-173-47.lightspeed.hstntx.sbcglobal.net. [108.252.173.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6608668f9sm16216937b3.9.2026.12.04.15.25.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:25:11 -0800 (PST)
From: Nick Myers <nickbmyers217@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nick Myers <nickbmyers217@gmail.com>
Subject: [PATCH] platform/x86: hp-wmi: Add HP HyperX OMEN 16-ap1xxx (8F21)
Date: Fri,  4 Dec 2026 17:23:57 -0600
Message-ID: <20261204232357.694549-1-nickbmyers217@gmail.com>
X-Mailer: git-send-email 2.56.0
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

The HP HyperX OMEN Gaming Laptop 16-ap1xxx (DMI board 8F21, AMD Ryzen 9
8940HX + NVIDIA GeForce RTX 5060 Laptop GPU, BIOS F.04) is missing from
hp_wmi_feature_boards[], so platform_profile is not exposed and the EC
stays in its default balanced power limit.

Reading EC offset 0x95 via ec_sys confirms it reflects the OMEN v1
thermal profile (0x30 in balanced, 0x31 in performance), matching its
sibling board 8F1C. Add board 8F21 to hp_wmi_feature_boards[] using
omen_v1_legacy_board_params.

Tested on an HP HyperX OMEN Gaming Laptop 16-ap1xxx (board 8F21, kernel
7.2.15): after loading the patched hp-wmi module, platform_profile
exposes low-power, balanced, and performance profiles, fan RPM reporting
and pwm1_enable controls work without kernel errors, and switching to
performance unlocks GPU dynamic boost above the 80W base limit
(observed up to 113W limit and ~95W sustained draw at 2535 MHz).

Signed-off-by: Nick Myers <nickbmyers217@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 16cfac5..b86f6b8 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -377,6 +377,10 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8F1C") },
 		.driver_data = (void *)&omen_v1_legacy_board_params,
 	},
+	{
+		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8F21") },
+		.driver_data = (void *)&omen_v1_legacy_board_params,
+	},
 	{},
 };
 
-- 
2.56.0

