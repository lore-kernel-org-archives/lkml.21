Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643656;
	b=0XrCp8U785ipvWC+wRfmy+uLrCVwR4sGhAkd+gBNJktAw4SXAMK3qZOsoLgGAmzgmRE+
	 0bjvDOWXaY4up1ptjHyYsmbr3MQ06743EwbpUGXyq5VMw7z+qNmHgHFPUCSBVMV1/Um7+
	 tPYV+Bbb1CFVMobrDW6v+9Q0RNPHhYIdMzONYytdnG5Wfy4KMq4JlAFZtfRI1NCGWUquu
	 6ck0bJ3t1e6JMCTJt1WCy8ntmdqxkY0ercU6aDZkvWOJCadxSZt4pmpHEewtnrNzbwtd2
	 7MU9MJua9ZrdYiMEx0mcJ1fyQ9X4rDZHOSYqUdTjQ9ig/e3hzHUaIOegUU73oWrvnbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BG9teHsRS5FcXJvEIc8idLwvV7djZDkpVryhMVFB0hw=;
	b=uWbLb2+lEREpwNQqC83e8tnRuQ/7G82+nFgalNpqZivw1vPeUwg7zfERBmNfGj/gKxc0
	 Yg9AKE+WKwOIwDXvyV7lC0H+xt1Ynfp6jaIM4oTsBTZMIegfHiOg70H/zR2w7owOqaxfg
	 vucFdv0MXTpo5ZuJ0llrZfQ3a4XSrJraYyzzHfnGJFgUnRy6GexV7BEdaEHa6mUoRChQn
	 bHesZWVfAMhcVp6P4NssruiDJDt6jt8lkhCog57/ACh1MRY7Y9KGkzKH6PO+izo4PLi2V
	 GJFWYRUuaIyuOCHXmnOwP1XFppfqvJMzFNCqiw2D1YTVKL9a36xOmdQ/CTAwax9zvQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fAOEtJ/Y";
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 084C8606A33D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 084C8606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fAOEtJ/Y
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so512831b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643655; x=1797248455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BG9teHsRS5FcXJvEIc8idLwvV7djZDkpVryhMVFB0hw=;
        b=fAOEtJ/YCXYot8+MXqfglQ24KMBHPCu82NYwZs76GDbE8wJe0j0YC3ShMXhqWZZM8d
         /bYvoX4t8kz9CUnzCbvAxR4weDW7C1EJGrDs6S5DBibIC78f13owyqT6nPbXjnLZ/BJp
         cpLjgdbQad6Q1g5WGt7mGofZr6oUn3N+Cz7ftOCJAMl1BEfZDYad7w/gEmmCSUl70dDC
         elDJwpW7UnzWv/6bDBHCfsi3+VIGCVkytsXDUuHKUSB1A4Uh31y4uGFBXwYms9fonWab
         5R94SmEQTiYEekhuN3VT80j93fXo82qChnCImTKTWrci9XBMOw+wh9hatf1qSCEVimCa
         1NVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643655; x=1797248455;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BG9teHsRS5FcXJvEIc8idLwvV7djZDkpVryhMVFB0hw=;
        b=miNAlTlVFWTaAcIUluCHbMF0q4SHXDPB5/7M0lm373CCuFXnY0zRWM1KOzColRoSgP
         omwWJYRhh1+vm61+qAxQlBdqY4QQAR+G45WYvhmiQqnmlXVumr0CCs3sVPr9jNWI+4XO
         VL1TDVOxgMDEC8OIX1Z1UD46s6Q1dXVMWIX23cw2Gcoyv4H2ujNUd5g7Iw2QhzYEyndZ
         J5LVaR2VFS5sI+n7mzotnSq4sHJoXfudYtDadytHX8+bG2VkdF9zQ+Wm9JiV0Setnc9f
         HG6cckp/LgwHA7hCeMFC97kLREt3UPtzWiAKHuzklH6+4o9hTd+PbRhL24ETlOT64dJZ
         DBVQ==
X-Forwarded-Encrypted: i=1; AL+hErF4lfqbwjyUlx21cwztJrUQZNxmenDAJ1xoF8kZcGsm5bjvEwvyTm3NKgs90TFXndYahxMgThpzHFkQQt0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMfzGuCcrUwu5ZTcowKr7bccfACjwNKP+FiMo8wRnhwds4uTVg
	8MJ/LR407lNWUjkFO82OGKrxUPU8x2qekJpxJdHhnQpaFDH4myLSKHa4
X-Gm-Gg: AZFdTZdD/xNCQ8TRqk0CHVb0CGwrpFyf+FOG9fth7WWEEY8PDrDJH/124HXPWkEdVmq
	sxy0fFS3lCCjUs4Cq8ymuyutqHgeFBZLM752cGhlDkJCbexwjJ86yhdymBMGZtyvF7vH5ox9MaR
	Jz9gsFY3a9cOVe6kDmWJMBv0KGVJzvJG9eciUqoYzWYg+cCJjPhfTf1iKeTYBtRYMBu4krO/O2r
	VG9E6GNZs8nRCYE6hg/tPu5bdqFz+QtRYv8OpuSXoYdC9a6RsUIJVk0hqN7G5zK4GouQIX/i18v
	+buHcMD4f/K60UFH1OJ9hgOy7/Kghn41NeNNvP925HFHm5N8Ixf7IjlOQ9fEA+cGNYKVhYti6KX
	hTLiCMtHjKTWVktdh9NpYfE5n1XuqUn/58Mpc7PEtOwvuEreV+9uhGIlP9uuOtuaSDvsZyv4wne
	es0T1+jewD/zTs8y5ABoL9h0RkD8Uu/7hKXRmFXOi2Vc5ksS59Pt5tfWajkYiErIuWXaIe/KRQO
	4mthA5gCKQRghA9mXW9SsYfJN4vIgMEDnX/LTgBPx+lKXgo42tYUtILz6bpo11qIIttAV0wdj8D
	F5Zv18g5tRGSibDTuFVojAIvpRhXX4VsA4D4x7t4sC9+SF3guE2tAgoNYTCaffYmgjtBPLhJGpG
	Z1nlrhlS6y2WY4mr/58638ZPViSWHqS0+StxjTURJcpl4
X-Received: by 2002:a17:90b:134f:b0:3b4:2eb:d9cf with SMTP id 98e67ed59e1d1-3b5e063da1emr8547471a91.19.1796643655221;
        Mon, 07 Dec 2026 03:40:55 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.40.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:40:54 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	u.kleine-koenig@baylibre.com,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kees Cook <kees+treewide@kernel.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/9] ASoC: codecs: Use devm_pm_runtime_enable() for SoundWire codecs
Date: Mon,  7 Dec 2026 18:40:30 +0700
Message-ID: <20261207114039.491528-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Use devm_pm_runtime_enable() to handle runtime PM cleanup
automatically in SoundWire codec drivers, allowing their
remove callbacks to be removed.

Also remove redundant devm cleanup in rt766-sdca.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (9):
  ASoC: codecs: max98373-sdw: Use devm_pm_runtime_enable()
  ASoC: codecs: rt1308-sdw: Use devm_pm_runtime_enable()
  ASoC: codecs: rt1316-sdw: Use devm_pm_runtime_enable()
  ASoC: codecs: rt1318-sdw: Use devm_pm_runtime_enable()
  ASoC: codecs: rt712-sdca-dmic: Use devm_pm_runtime_enable()
  ASoC: codecs: rt715-sdca: Use devm_pm_runtime_enable()
  ASoC: codecs: rt715: Use devm_pm_runtime_enable()
  ASoC: codecs: rt766-sdca: Use devm_pm_runtime_enable()
  ASoC: codecs: rt766-sdca: Remove redundant devm cleanup

 sound/soc/codecs/max98373-sdw.c    | 12 ++---------
 sound/soc/codecs/rt1308-sdw.c      | 12 ++---------
 sound/soc/codecs/rt1316-sdw.c      | 12 ++---------
 sound/soc/codecs/rt1318-sdw.c      | 12 ++---------
 sound/soc/codecs/rt712-sdca-dmic.c | 11 ++--------
 sound/soc/codecs/rt715-sdca-sdw.c  |  6 ------
 sound/soc/codecs/rt715-sdca.c      |  5 ++---
 sound/soc/codecs/rt715-sdw.c       |  6 ------
 sound/soc/codecs/rt715.c           |  6 ++----
 sound/soc/codecs/rt766-sdca-sdw.c  |  6 ------
 sound/soc/codecs/rt766-sdca.c      | 34 ++++++++++--------------------
 11 files changed, 25 insertions(+), 97 deletions(-)

-- 
2.43.0

