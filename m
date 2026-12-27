Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410921;
	b=gNpGpTX4Vh+w26yJGKUJISCq1RJIXwBreIndXhAKJlMNjYPFzwfH0JC7Sd1GgOzgyyJb
	 f9uRHd5TN0iJDd5XLQnUhWAhDq7REdG7/VPk91pPCMh7xLZD3DKCKMzaKOhMgAFX27LhF
	 ZDWQneV4Nnb5zUR1Tl+Of3MJO5dX/J1SGoXE2ORk3iG51jdFKLVBZGbFG1yw8xWaLy76l
	 0uXTa/5c+Gh+35ixwlCXxaPgkc+GiCLAP7bKOio64A5H5CKamJWNEd3EJ6CtI+hzvYOpr
	 PS2p/OuuRRnmxMxZ/X5Dq4TqcerKJfHbnbiurBKbNr+iAS+8VNaEAwdQ+3/t/9wdVCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PobFabNV+bObBPJFKA8WDG7rxe98MEz+R16/2ceafg4=;
	b=1y1DN9khmo1EbcURKye280JbxDB68E0Ar5rNR95JszSeSWk5Xk7VykpL3r6qWvJtacXI
	 NJajIykfsRiFJAE6xwUZLjXc64Y5h/Ho03kOgmM/Vbd49uzIZykUQKWfye3fBWFBomLgn
	 kfhGxLwONsKu3+PXjDRf1NAOKTpq1SAjX86Aij03k+hfDqtkO4vc2DzcztyA3da1/tQg1
	 om1IzO7Brreut7rdGdXq+9l5AEIB+ZRPIeT5cOpEHqc3UbY/NB6cTyNd7edvWgogwxC4V
	 ILFke1C1+lfkLUes3teRogpKflG7lIu4+2sEF1I4euPYGWIiGVpdH49/ww2OOSKk0tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAt9MoWW;
	arc=none smtp.remote-ip=74.125.225.133
Received: from mail-wm2-f5.google.com (mail-wm2-f5.google.com [74.125.225.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9D8606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 22:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F9D8606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAt9MoWW
Received: by mail-wm2-f5.google.com with SMTP id 5b1f17b1804b1-4bbb1caea72so18787945e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:35:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798410919; x=1799015719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PobFabNV+bObBPJFKA8WDG7rxe98MEz+R16/2ceafg4=;
        b=kAt9MoWWTXLp9t987RNjq60CxKnwWl1F5FhxS8R5jjHerC7eYEIj/lVMAZk2JhmBxF
         xj6+Jq/RB0eblpskkM+/t/1FleNmImWdFQ/7nX7TNAisjRiiruxTiB/WTnLW/Hbrj/ic
         sv6FR/6Ou7I64rfUmk2jVMTvIPtqckCcCrtXcPUD3QRaMAAFwegeV1aRjjc+lxGCXBXk
         8dTPFFchuPVN9tPralH3FDQjxypdMQHx7DXNJaDDqiKjKxGMmoUQhWjsxhZ9pCxwowDg
         YiaMYDUBSZEfySI5hSWL9xyOzezS/GHinVVbdUzEwoPkituBjHWFVXKu2SSJ9sMoXFeN
         8itw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798410919; x=1799015719;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PobFabNV+bObBPJFKA8WDG7rxe98MEz+R16/2ceafg4=;
        b=omJ7dgb3r6it5wu4GMJlnc75Vct7EYU+xBUDK0BVxa+rPiEZ0dMuaPb8fKTvnonDo8
         yukcJyH7c+rlTcq+cQbKsIzGwxPABgXr7+i1Uzoz9+ZcmNbMthHWf0eMSAzby+Mh1zkS
         oO7xRyq5qTzr6lmQl0os9wDhl1wFO2l7doTSO97ygk8uTLI7y3kb7JpDB51Azo/Z+mRp
         VK+C7axPKa9xo4edpjDey4HUt1fayz3oq0tOXub7lnhODtQxz0hSWGgVkdvLwXrZc6Qz
         weusMj/Ri06nG8LFIBRgwTRQ4DmV08uUXMsH6BnTJzGCD/kvJPbJHDYDG5pX+4qHdtQf
         lFag==
X-Forwarded-Encrypted: i=1; AL+hErHD7JHfFvQevDugmpk+PepH/SjkUlVmysKttgkdA+VYNS+byHOscZztiozWjqIAsSlhLJoyu0/bGeyRAxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE41IbPj8CbAr2VeKhlv/nO7wH5R15mo7/pxFl/jKdxKJ+TbFhg
	63yg5i84seWV+WUbj9dMQXT3REF2weLObfLRdvrq3l/bFxhbSz6jL2zb
X-Gm-Gg: AZFdTZf72rk43tD0wKTb4eFtNzjhwrc9bXKr7tFyUYgzw663HsCInNF80J67pwIYL85
	z5w/CLDJELmfwQCuhOFe1sAF/7KDjOeCb7tjZ8ERTLziPHI7tmEcQgvP4WrqiupFpqo4h2a7cve
	WoMTy3qzW2CJJ8xFxbQjAVA9R/iLbvz0ODBohCOEIanigVZNLgtk3Zu7yQjPzvrajQA8RCJUw/U
	1BY8rrfErF/Gup6Oe7nxPDVN+vs8ntDaeIGNIEyqEDkdKCysbnb0yHMtSWd9gXXmEkcT159pmuy
	lmILI6imqIhFUGXWnkoTo+aWNLCC7gw5gDiXnwt0ZJf+lgy4jtUhamIFWi7lSz83ShLMrvlDgZP
	nV3j94iouN7ktis7A+c5UyIYjWc9QoyEwmSwb05W9QrJSO553GGwk5MqXMhFV0SXQKsWMu+FYYH
	xxAZS2yaIKp9z/4PyRowNrdtxVpFQGMYf22gtThZ0UYmS+NmDy5k/uMXBRE2Pq4dgpEWSFvrF0n
	2v5uadHkssWQCk7KRb+9DgXeg7I0TounpVT4n+jVNrVSTUpqlobn372PBv46TyTIMcfYTAIumQd
	0g0XCmB0jqN+wYJ/nKCuzVOLQ3K0Erm7z4iDcbdmILJnvSkSXTp/pG75wq8z1ESR5CRYIPeT33q
	8GZ6pRrzJucw9sBTbJ4292ePd4CaOyvSQ
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id 5b1f17b1804b1-4bdcf80d0d7mr294650235e9.0.1798410918820;
        Sun, 27 Dec 2026 14:35:18 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm561511795e9.11.2026.12.27.14.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:35:18 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v2 0/3] ASoC: codecs: ES8389: fix unload, rebind and resume
Date: Mon, 28 Dec 2026 00:34:47 +0200
Message-ID: <20261227223450.3282818-1-alex092lap@gmail.com>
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

Three fixes for bugs seen on an Orange Pi 4 Pro (Allwinner A733):

  1. The codec stops answering at its I2C address after the sound card is
     removed, until power is cut.
  2. The core supplies are left enabled after each removal.
  3. Resume from suspend fails with -ENXIO.

The board needs A733 support that is not upstream yet, so they were tested
on a 7.4 kernel with that support added. That kernel also had a separate
fix for unbalanced MCLK disables in this driver, which is not part of this
series. On the sound tree's for-next they are build tested only, each patch
with W=1.

Changes in v2, from the reviews by Mark Brown and sashiko-bot:
  - 2/3: drop the register cache when the supplies go off, so that the
    next probe writes every value to the chip again. Without that,
    removing and adding only the sound card left the cache claiming values
    that the chip had lost, and writing them again was skipped. This was
    reproduced on the board and is gone with the change.
  - 2/3: add a mutex so that shutdown and removal cannot both power down.
  - All: remove the Co-Authored-By trailers.

v1: https://lore.kernel.org/r/20261227152631.2812750-1-alex092lap@gmail.com

An AI coding assistant (Claude) was asked to bring up and test sound on
the board. It found these bugs while doing that, wrote the fixes and the
changelogs, and ran the tests on the board.

Alexander Grec (3):
  ASoC: codecs: ES8389: keep the pin pulls on power-down
  ASoC: codecs: ES8389: release the supplies on removal
  ASoC: codecs: ES8389: write one register at a time

 sound/soc/codecs/es8389.c | 48 +++++++++++++++++++++++----------------
 1 file changed, 29 insertions(+), 19 deletions(-)


base-commit: eaaf7f79bea5c7341e435014631eea2bdba91ee1
-- 
2.56.1

