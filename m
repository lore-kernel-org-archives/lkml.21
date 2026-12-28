Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443964;
	b=vI8jFSZxEzSFhWI00ntAaF1kUIhlD47IxVBfthdwGn0Dx+ufHDS/60TnnyOJweWYPKbS
	 1RjThEA89ROy6zSDbepxnJnTwFIW0Cg2p02mcpUsqa7ZEv+jyrd8iLapkWJuMez2/6Zvl
	 Da9SBXYlWN8vCGjK95eWA0hfWQgbOc0o/rLuFILmyUvlUgm4v+Gm3fWC4nwxGN9YI+jxZ
	 Wur6qju8cqe2O0BgH2iZDM14Gt4wAVnMeC9yOWTd7CJOvG9x3zpdVB6RhEFkj6j9SMZid
	 4g9XdOfCXApBCrS4XmOlqOyUQJ2XDra4j1xbzDzSFVlFuIM1l2dlo6v+VkP5x1JZJuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=P1xNxbTIZdPoQv8AFomhQTV1OzsZHJzv7Ib9ao8TO/w=;
	b=tvf2dQpQWx43pUufUtHe/ufY7yv/VVL52CDIiFYPMhpixQvLVSggWAaUA05ed1OUunsr
	 Xc7GGNSKUtd/5XVpnwylp//DOyRrEAzeMCGddLi2E6iK0pNbICP2yK3Ci40k+lQbzUfiq
	 3sj30XUWYPiN+fcR/M920QK/oTt6WIy2kkgF97BNFshM6SoNqW44E25jBvTcqzTKFihi9
	 /Vq7RiGooJvgZTsWMn3d4DKlNd+1Zaid8BwTTW11As4Glo10eATuNZ2iLwSoQqkj2vHMz
	 ifr1jsGLyC9nAAEgGIGU/ulJpN91nsCOI8aWa/PzzYhqylmqhoSifnHXQlZDi/yyjfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQICF5zy;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19979606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19979606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQICF5zy
Received: by mail-pj2-f6.google.com with SMTP id 98e67ed59e1d1-3bca033a6aaso109634a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:46:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798443963; x=1799048763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P1xNxbTIZdPoQv8AFomhQTV1OzsZHJzv7Ib9ao8TO/w=;
        b=ZQICF5zyPdx/aXk0aFVV/W5tSggy1gK9FrnNCpV/1gDLm+r0CnOt/w+zeABC73/juh
         vkV2IYPWj7eTsaqj5GaWAHD0/nNeFukR6BceK0TD96OvjcACo7wcrX7OSxrjnpFSdZ8f
         hlKinPLskesuOJ6gNivX3vRf/SXq+NbWEihiPgpjiruI52QeTM9rf6dS+XYSL5FciFMX
         d/+O69Xkm4AvSaXel3Sp+PEd3fhqvNi4SNxLly/OQoL8C/W/KQgpJ/19Gg5RJhoKfBjJ
         L3R9/hcon3QVAAMk0m7oGot9xX07D0O0HI0kXyP2hI9I96uOPbIOuaOYzEih0UdnChLZ
         3mQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443963; x=1799048763;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P1xNxbTIZdPoQv8AFomhQTV1OzsZHJzv7Ib9ao8TO/w=;
        b=vFeC5Yep2VazyAUBHamKe1X7aPQ9F7rAfVmWD21RP8Z1cmtgm16cQ2f+9WD8lCf4d5
         s8wRn1tUtslW7e3NEOGt3LFP5WSUlXYMD8Qo/EwAWxa/OjJkP+lY0BCynjoupUidfVWN
         ObZbSwwyVmhjRdPHrlM0Zy7YCKLJ88PSS2MDYsk5z/AjcdqqPUvrKREXTDX5r92u0Qfb
         Kd3RHZqZNaF7iYKt0EbIkKeuGXyqAI71R5o+d3QWLfnji9c220Oue7P58S5+N/BUw7oY
         exDUucN3eRLT1o75fQc2VvifvcnWZErRxS6/q778Yi9VfuknMnXtyHFiA5GG+9XD79Ne
         3Ogw==
X-Gm-Message-State: AB4q+uENklL+fF0GvF9NpYleoyTb0lvQNrBLByS1pwOxSvAUF60eNscw
	iygw5I3IW8e5dc7WQJbcNhU3/AkX14lzgKztj0+TMqgoPgFaQRRLC1bW
X-Gm-Gg: AZFdTZfVU5Jtqhh6aKUnI9xf5vR6SbwfBIk1FzH4nITIQ78KcMv1LLo6CtoEGKYsg8n
	emJUyPR48zLtc2rC0h8At+YX8k56kccqqEi3KuV9Pfjwr/OZe9Sd9dbcZz1USPoXu7wRnLYf3K4
	r4XBna3IlPI9+7uWPmrjST4718H9wlGPBAx9BX80YHmsqLjxHABXCxuke+x2OPcLz/dOHwaswwX
	EnIougk/RygmgZMqN0C1+OXwGyKcXrrIGoODHxrFzHvjxsrbkHuYxRaZh8OlhJoYfwzOieFN+K2
	9RKiSgtS2qRa40y2PyMO31KXsm9w5/Ovkmj4UuhUGkwUbnydJP94FZw50H6u4TXSGjppGgqfuS+
	STze7dPQvjRJfUBxyHT5oLxiCwxRRLbPdIUanBbJ54Tbznif/XWkSkNo6gOf558w7hE3/WacFQa
	wWtWJZ0FHxSPNa95uVIUHmSaUQaOsML3Mo7hkyqRf+9t/BSAe5KCCrXyZ5YL2eNyhaawnOu6Wqw
	9aAarGlz4SFWMAU293huoLK0l4XsDw12tnOpKfico98LYR/cMrZsbPcUT6+q19oDAALvGGJ/fZn
	fGYVNAPoP/9A/twuxRylr2zEMoONUnslTankwtODR6yYKoCT7FAIzZ7XIw==
X-Received: by 2002:a17:90b:2804:b0:3bb:e342:9753 with SMTP id 98e67ed59e1d1-3bbe3429b84mr12014206a91.33.1798443963406;
        Sun, 27 Dec 2026 23:46:03 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm43311161a91.10.2026.12.27.23.45.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:46:03 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Subject: [PATCH v1 0/3] auxdisplay: hd44780: handle runtime font and line changes
Date: Mon, 28 Dec 2026 13:15:43 +0530
Message-ID: <20261228074547.81959-1-ankitkhushwaha.linux@gmail.com>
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

Charlcd framework let user space to change the font and number of lines at
runtime. For HD44780 these bits are changed by function set instruction,
but according to datasheet function set can't be changed after
initialization (unless the interface data length changes),
and changing the function set gives grabage output to display.

also lcd->height kept its value from probe, and not updated if font or
number of line is changed, so a newline could move to a row that did not
match the new line mode.

This patch series fixes the above issues by

- init the display once again after mode is changed.
- updates lcd->height to match the new line mode

Tested on beaglebone black with jhd162a 16X2 display (HD44780 compatible)
in 4-bit gpio. I couldn't found a way to run the latest kernel on
beaglebone black. So i used the
Kernel: (github.com/beagleboard/linux, tag v6.6.20-ti-arm32-r3)
with latest mainline (v7.4.0) auxdisplay code,
with some minor tweaks such as updating the remove function signature
and including `linux/mod_devicetable.h` header.
I have checked the hd44780_common_{fontsize,lines} function have not
changed between kernel versions.

I have not tested on a mainline kernel.

Ankit Khushwaha (3):
  auxdisplay: hd44780: use helper function in
    hd44780_common_init_display()
  auxdisplay: hd44780: reinitialize display on font and line changes
  auxdisplay: hd44780: update lcd->height on font and line change

 drivers/auxdisplay/hd44780.c        |   1 +
 drivers/auxdisplay/hd44780_common.c | 106 +++++++++++++++++-----------
 drivers/auxdisplay/hd44780_common.h |   1 +
 3 files changed, 67 insertions(+), 41 deletions(-)

--
2.56.1

