Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274805;
	b=jchLa5CcXWrPpk4stDn6LloC7Ve3hle3fmKobIXhuHqC7YP7FAkcXOMNFhPkOqPA0Dsu
	 C3erT3vYAzNR7NI049m4BYuCqLJWPuRXstC8MvXqQUydOatU1LD56v3dzOmQK8LxeP3Gl
	 56gVe6TbLjX8WkuwUrX9w4kqcK08DkoPg3QacywxFWrG668JSZrnDclvvvQnaErNBRYGY
	 r3krSUtZ2ve5FZ8bsIRXynkvOzdBweWyzJc0LxMFs0n5qmguvGAUA1sUcm6W5ls+UzZet
	 q4wvo8dEKaNcaOEoi1PAd/uDtPtNU0nuRmllnKKACOeP/A9lUdfdh6unTGB/rDM8cgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vlh0FxonJ9NC1KxVBdm0r3FtTYlJgYJSsvSEmzgIcfM=;
	b=GoUAYpyMy30lRWRmYz6LlA1RVQyKxjwFn8UotsJKc+6gh3ELePEkDHEKN+Rbb+lMKwLV
	 G5PipuI+tXQORPxB7ZZ0x5dsgxieXcbiPyHRnNRnWPo3nTU6BL2JY6G3cdzCBbDrgOuOE
	 EkqOT+Sum0ba76/B4aiUrJE9st93J1ZeXIQUhbDFhO+yjoS+3G8pg/ebdmCS9bZXPM+Uf
	 /bu+xm/awyTNtLmF5UBxDelW2JstCNYSbqd5Y6kALvauJWAalHDAa6K28cgpsYEsZRYYF
	 IBtoZXXSoqVKIV5qEiig7hnKYnFRUi/8iIkAwVQEgKAIjXLwBt3fNogsK52WHJOkhPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZCH+OHy;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4848606A321
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4848606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZCH+OHy
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f15e363f36so518050f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798274803; x=1798879603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vlh0FxonJ9NC1KxVBdm0r3FtTYlJgYJSsvSEmzgIcfM=;
        b=fZCH+OHyWIjlia1N0KhXRTqDPoNYgOFZqW7QyfTcD7EPsRyl3JMRpSC7B4ILnNri0G
         ohRsCQje8aSO1ioaoXq9R+PKz73RnP43+yKZ0lTil0pviB7eW5zyFBjUBR81RYqCDHwa
         Nnu10W+JE+S9p6hYgczNGeZP5JWsdsybMQHejyAXNOyAC8kXSo9bWcABp1mfFVbIZxo5
         JZCG2RoedHvIXyC2gKN7Tx0VcF6CDgIhh6o8HUwJM3bvoRtmzsJR9dTZ6GhMWq4TtHyV
         EouBTWS1Hcf4/tW2jOHUrRu9d3fwFD677EgF98nC04HtnCsUFYdWj36fsFJg/Tmhbo8N
         RVGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274803; x=1798879603;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vlh0FxonJ9NC1KxVBdm0r3FtTYlJgYJSsvSEmzgIcfM=;
        b=kMzhgXddzgoRQUyluW9kD3UIGWg3DTYmzv85+C+sI8fuB0a3ZJAaXoyoWAET7kNktP
         L8lSkkIpud3iEb3L7Q5OdMEBYNUWCZyvE+LAS+B5mVoSzgEezZFAa+7ZSKCrvJ2FePdK
         eoIf77+jFQM78k7KzXfiLAg4Dp+q3Z98xED+h5RcX5knJTgiosUqHg2aqTHHRoKVCbex
         DOxuiMK2i2YgBi5hSh9YVYc1mnS3g1Q7HsgwuqeTHYVzyRQFMtdX5+50CmiaoPdGSyp3
         fbP5E0/muTr2k3OjAawylFVyph/Oe8XFmDyu9fYjSku7iSNBy/Sdov9b3z4Q9zY0HatW
         YuLA==
X-Forwarded-Encrypted: i=1; AL+hErHrejqiasoyhOSYsXqzAuCH5YCR75eutrHut9o7mWCU0DacObC4HJj6CXox8zxRQsPdOjmyXwZkWWaxTa8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb6gj0DXPn5vRSGI9diph/u3NtOvpEalV5c4zqq/beoDKW23n3
	l99mmBzJHy2kysDLYPXNmhy5YzdqECnU3j2t+3NMhArQ//t5ivblsujt
X-Gm-Gg: AZFdTZfOKTvOHef+k82Kv0kEC5DBlR8gAke9KU/XvPAmQDqXhZYWWtp/z/bTErER7Tv
	lnIAx9pILPf2+gHsHOoQ/ka3fn2zH+ohWDuvwqXUoKuGVJUmjiRVazu/ys+bEoTgurYPxVs/2Gc
	3J33/dNmUpnyBO4SkCAJTdJ4eTdxfXpKDQh6+vHYt+2KCkkT7S/wIIS6QaABif9CMNgJ3xWtk1S
	zdvXWeCakENHOaKkosjsD/7UJrjDCr1xKzsqRLR9cC5fq8hcuJT2v02PP7N1BkaELd6AyvBL9HB
	hzY5IWP5rUsNEttuyZNdsAdKUjvw55vlhOP3G2v80h4tHH6vy7LfINRf3iQe9QqqA3lvw3gBFZk
	KJ0vexg8vOa91phPnGgDAM0KEYSFfjheeFaVi58VmJIElxAXFJ9v7EOQRI0Qi3z1PDqP4rGA4iY
	lzcKGNgyx3CiGkbRYnHrFFxAC2u2KVQi02T3lqQvVtLw0yxtGyRX2QMtKZhongGRudDGcey8sPk
	qW3I9/FzeXaY0aP1BZK0Zt9hvpbF9yhBFerV0Hk5pkewh8GwhkY3LSinwnRn6jfit7JNN0Na1sX
	P1kaylXmOY1WXejDfp5axja9nbjCK1qQJ2eWB13w2wq8hC4dr7XdwPRZjOfsVaSQ65tTcM/n
X-Received: by 2002:a05:6000:3104:b0:4f1:44bf:fa8e with SMTP id ffacd0b85a97d-4f144bffce3mr15470451f8f.18.1798274803073;
        Sat, 26 Dec 2026 00:46:43 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm43877926f8f.58.2026.12.26.00.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:46:42 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 0/2] ARM: allwinner: t113s: Add CPU frequency scaling
Date: Sat, 26 Dec 2026 09:46:37 +0100
Message-ID: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The T113-S3 dtsi has CPU cooling maps but no OPP table, so cpufreq
does not run. This series adds the OPP table.

The first patch prepares the clock driver. It has no notifiers for the
Cortex-A7 cpux clock: cpufreq would change PLL_CPUX while the CPUs run
from it. The patch moves cpux to PLL_PERI(1X) during the change and
locks the PLL again, as the T113 user manual asks. The OPP table must
not be applied without it.

Changes in v3:
- clk: the D1 and D1s already change PLL_CPUX today. Fix the commit
  message and add the Fixes tag [Sashiko]
- dts: the T113-S3 boards in mainline all use 0.88 V, fix the commit
  message
- No code changes.

The Sashiko review of v2 had two more remarks on the first patch. I
left both as they are, because all the sunxi-ng drivers with these
notifiers work the same way:
- the return value of the notifier registration is not checked.
- the clocks are available before the notifiers are registered.

Changes in v2:
- New patch "clk: sunxi-ng: d1: reparent CPUX during PLL changes".
  The Sashiko review of v1 found the missing notifiers.
- "ARM: dts: allwinner: t113s: Add CPU OPP table" is unchanged.

Both patches were tested together on a T113-S3 board at a fixed
0.9 V: 1 hour with the maximum frequency changed at random every
5 to 55 ms between the five OPPs (30020 changes), with md5sum and
gzip checksum loops on both cores. No errors. Not tested on a D1.

Link to v2: https://lore.kernel.org/all/20261219171015.1332043-1-angelo.compagnucci@gmail.com/
Link to v1: https://lore.kernel.org/all/20261218194924.2943690-1-angelo.compagnucci@gmail.com/

Angelo Compagnucci (2):
  clk: sunxi-ng: d1: reparent CPUX during PLL changes
  ARM: dts: allwinner: t113s: Add CPU OPP table

 arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi | 37 ++++++++++++++++++++
 drivers/clk/sunxi-ng/ccu-sun20i-d1.c         | 23 +++++++++++-
 2 files changed, 59 insertions(+), 1 deletion(-)


base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
-- 
2.53.0

