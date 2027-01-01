Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809930;
	b=rnTLXEORi0jYV10eFERjqM++2SD8a4mpHH5QKHCKd7pVtuEO/bcSKjTul0PtcmcldWA3
	 58tJksiJ7fe6GBa8OdoGzAOJO9v4/NQcw3zzg8sKu+sQTA3MTgedU5ZMXGutpUMGv2cI3
	 pOVGBmWAAuP0eLixD0tUDbysKDNohnWAPRpchGc56qmGJuuhlS48vcnXO6eVREiNQqfcE
	 qcv00gTbxNUpuNXhcoadb9NVZ10Mn29Wdm5yEpAJYEXtwRwGlBRDMcl2ePiE0/OrsqXWj
	 GkiQ/PxJN4YzZXjvw3OnAsSBOwZTzLpjYt1GWoIom1xCr5mmOHYqDejNLDgSqQYH/Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5wKxtEatOuhRaRvT0BZiYIMTy+8VoLU+uSt/u6LVDeE=;
	b=BzqN1IGNuIqbdEJFE955JVe9woa9MLCNRx+byBmK24iD3F5oNvUd3Or7CoDjmBlfqCt2
	 4WMoF+gZo5zPLA1RaoAKHLIpccZiLvrgjI8DSML5/wkkvyOpfFmHYZwfP0HYZVakL5eIQ
	 t8rss2wFIx9qcYEx8eQiD47th8PeDadkd6TGWI+c/fhWz4NjVLdxqsFHCV0fk5yp8fw3X
	 5D1M6eJHu/FnY2TVydgv3oUyS662aGhDk6bbTSiwpoe/iT1O/fSI/pMIbLKt5wsJfTAcE
	 RZzrVTBnMQGN0+dVnD7rH/T1EnaCpV94Fxl5/T/JQXEX/BFto/HLhjmJBtDaYYrIazw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UMCjtFiL;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC274606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 13:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC274606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UMCjtFiL
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so5722235f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 05:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798809928; x=1799414728; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5wKxtEatOuhRaRvT0BZiYIMTy+8VoLU+uSt/u6LVDeE=;
        b=UMCjtFiLwR2Pb+E/mzvkJ4zV+afdlaBgw2487wzlz+ekrcdSlxg21sXmQC40BzWsvi
         jdysfCtOvQAIe7GoAenZDTI82MxFMGZPXtwu+evXwwFmDljh60CqHObRoGQVEpet9/0Y
         Tt6jnOGzkqzxYY9ATt+heMZF8fEF18MrNk+FkbGWuVKX1lCTzlbhXYBfosFK5G2q6Q/j
         95lj+gqQJCqIC80ozEYHOntiNkHPFRLt67gcjlRULiyb1LWbL5ZGO0Sglrla0bQnZc78
         g/q4vi6rRh2uEubBkOucMhVv9occJ/NZJiabtEkISubpS2D1cNZ9E+WB78/N955lssXB
         wmQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798809928; x=1799414728;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5wKxtEatOuhRaRvT0BZiYIMTy+8VoLU+uSt/u6LVDeE=;
        b=e+sIaSf9uAK4I5apFXegOk0e236QfwuzY2H65BXRsB5Vy5QUqdkmwxUMW2Stff49QD
         SKTXMqFfq3M93D6bds3LHjv2m3aPJhQKKgvFBZw7Ew+neiiSnS/R7zoiMkZQe0ZuZ6AA
         U4osWoYa5SQP0rQ0XMfL9bTAAComsWeq50/U78uCr9+NjbiIumbR0AUuZsyR7IlS7Bx6
         tyKwDi24YuB78YSUwJPMzwaAizhWPwlblFKDoLn/4yUyXJFuSrk14eE10Xi4tiqBhwak
         2YpLn+wbhbWbG60Gk9lP2/kuR/WMNE83Asis3Zo83iHXNvQJBneAzqSW06mXWcQ42VBS
         TEGQ==
X-Forwarded-Encrypted: i=1; AL+hErHOKcJE+UMM3uWdceDfgcSjtitTcSze7VSgFA8v6p7JJm4weHIhCU2b+htipqwArkC/gumTmbn3C3pE+HA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtan6YejkdyEaNq5bg0YvBNzK2AxS/4Eww7yzk59lPgor4dex9
	/tc47IT85da7xTsDOsHdigEG/2yCWYtGrTuwD3XR1V5aDalrVAp+Zo0X4aCnqw==
X-Gm-Gg: AZFdTZfXKQBbiN55PWFdEUtZa82bWCoAZsPQHp6ks0Ls5ZDs06TBCxtGKWpM4RZzfzb
	QFNCZOvHXvQ0fht7yZja7PESotBVqRfgN9359ywQLFi8iOqsmi7vvt33NUBxjH+ZFDKTUtEMevI
	pW1Q5z5wAyx3gmN1CNVidt1EjISxMThz/jRSIWPFVuTP/7hV5QeKqFF0cX6UJCo3H8zvtMbuGb8
	EH0QX0M1mB7VSepJSFWYA15z4005hIxZoUJjjlFNT0RvQVhjwVMw4Xl75igTQoPJpjP48BA8M+9
	C71VE5t2d/hXHvv7sqAENIDt0y2YOIaPiq9fzs+Tl4+51xuhGR7sOqvHSQCGper/wN7OWal99ZB
	PUWKdtVImopYBSuZRGHK1SmM4iQCtuktuZzTrkyRheQwwaeGFqLocelkvGGYAvVGMwUOzvQ0AOt
	MCQIXzKpJdrWDZgn1jwVTint0CMmw1emFdXUtOS3jDvcut0i5sDF1r++6fplFLh5bu5xbfulEA/
	UzOhB2eF98ZSmLH8ORDagFmJZKE9lyBBKTS+S6FK6iAZIFXgnszEl8UYyR9tmPbmxHxYMWMsnJo
	dIPbBAG970q9TSwCYymdhyDg6sFwBsndlo9MeguafefuSM7ak7WmSkdKmSeVx04xNTEhceX/P5V
	aWYJKU2hzT306/IBpcNqUUw==
X-Received: by 2002:a05:6000:1868:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4effe8ba48fmr52037904f8f.9.1798809928102;
        Fri, 01 Jan 2027 05:25:28 -0800 (PST)
Received: from ideapad-amd-linux ([178.99.251.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm59104780f8f.55.2027.01.01.05.25.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:25:27 -0800 (PST)
From: Jacopo Labardi <jacopolabardi@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH bluetooth-next v2 0/2] Bluetooth: eSCO retry exhaustion and optional 12 ms setup
Date: Fri,  1 Jan 2027 14:23:38 +0100
Message-ID: <20270101132340.340272-1-jacopolabardi@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Hi,

The v1 RFC assumed the exhaustion fix had already been applied.
That made it fail to apply on its own in CI. This revision groups
both changes on bluetooth-next so they can be tested in order.
There are no functional changes since v1.

Patch 1 fixes a timeout with standard settings and can be taken
independently. It is the bluetooth-next counterpart of the fix
already sent for bluetooth. Please take it only once.

Patch 2 asks for feedback on an opt-in SOL_SCO preference. Should
userspace be able to request this initial setup, and is SOL_SCO
the right place? The ordinary fallback table stays available.

I reran the virtual controller tests on the existing test images.
All 79 cases passed with patch 1 and all 112 with both patches.
The physical measurements in patch 2 refer to the earlier prototype.

v1 fix:
https://lore.kernel.org/linux-bluetooth/20261231094322.145804-1-jacopolabardi@gmail.com/
v1 RFC:
https://lore.kernel.org/linux-bluetooth/20261231094340.146050-1-jacopolabardi@gmail.com/

Thanks,
Jacopo

Jacopo Labardi (2):
  Bluetooth: hci_conn: Stop retrying exhausted eSCO settings
  Bluetooth: SCO: Allow a 12 ms first attempt for transparent eSCO

 include/net/bluetooth/hci_core.h |  3 ++-
 include/net/bluetooth/sco.h      |  5 ++++
 net/bluetooth/hci_conn.c         | 46 ++++++++++++++++++++++++++++----
 net/bluetooth/sco.c              | 39 ++++++++++++++++++++++++++-
 4 files changed, 86 insertions(+), 7 deletions(-)


base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
