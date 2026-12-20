Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797788742;
	b=IMJZMM54mxeiMmvIt8mb8M5h4qdSRXwb9zt5qKglwRLxSOrxP47Wihzt9eHS2jsUw5w0
	 c9F9wqO7TgGb8+qu7hyTVJ/VnpioxSudAvBZDNJlQhFQTgquuC2vzlMztQHvXN4XsSH+i
	 UtTxcsW3UP8Otq4UXJ+qhyy8a3ftONLtfOKYdfNYNON0X6sYNqIhoGSDnATMFkOmi3dUj
	 Tsukqz+q9TU25P93gStrVp4BaA6hx4pfYsxyavGHQvDj2ITltVRuQQIBzmp5faPGoOPpO
	 nfutPmn6AThxWUSE97DAdm2LQr2Qqwvx12Xi1W9lwe/Baez5V4J+I0KHriOZWMSfJjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zwE1qBvcSTJYhDc1gM8gPLlw90l5KjFTeYyGtEUvCXE=;
	b=zwokrTHSm4COUysH6JacY6EwjbDJaT4T6towT6PfPGeuty/L6igkd7PM+JGR7F99Zmie
	 lMgoA+HMiiQFcWxly9b/CqvU/juUBiedEFzkm4cfjTZ2hv5kUuddYruURA/EFzoRF5LDJ
	 hw+Jp13va9CMf4MpfM/XeYcyyxncQyzCvrB7YabuzPRXhY8nuAswcWLa7cMppKCZRwqC6
	 eK5lSlPf9u+nfPZ3ugKrLBM+bESzHHwMkT9mu50T57iYEB+HdeLW3b6Kz7ILjpVrcXqg8
	 IKlj1BTPfhYgXpN5oZQlBraEYFxV1jQWS9ZVgaf4wrVpfgoN0WgGZnpKfyJkyYmol+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F/LucLfg";
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCE1606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDCE1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F/LucLfg
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5ee36376a0dso2151825e0c.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797788741; x=1798393541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zwE1qBvcSTJYhDc1gM8gPLlw90l5KjFTeYyGtEUvCXE=;
        b=F/LucLfgOPS4OjJ6sgxInJKAAjFbBui8xxFePmiH2lZL8xpVKVYtU3zG8FW+ocMTGk
         +Ncqfik4VG3jLetmcMe4lx8dVfdXJ/Dz49jtMh1U5ptyOX1/xxj8A9XWF0KkMolO1r+e
         AEGspu6YadCh8oErj8keEQbpEpyKeDwobMJGLZM5gaDyirfUwEvHuNXLiAZhTt/kmtC8
         qneFJ7ZKTFNUsT0lvdQhrIpDxQ5+khM1ex+asqBylT9SfD3c63BU1/TMXoYEkSelSuiK
         CxTNP6wVjLSOE44bDj7u0N0LOLNTjzv54xnG1J4SQLlNcngmMGB0mm7M1nutvFFvgGwW
         cdHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797788741; x=1798393541;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zwE1qBvcSTJYhDc1gM8gPLlw90l5KjFTeYyGtEUvCXE=;
        b=rAPgNef/pURKQQI/tpo60KFxcMYkIekhHP1sXieRjsYTb1d+2DYlmzrxQrvDeuZIfE
         nP5Rs9oAQpjK3up7Tn7jtTuUXh/dx1aWp7lcwIuaqmIJ0oqePjLDnzNiLYsKV621BVhl
         g6P+lYHNfYexDOzY8FjyuAt6HyPM0ZH2u8CSUhFP+HB0a3iQbBDgjQ+bQioNXHM04EcT
         /leY/XZj01xThpBvOAQmHc03LD9AWEAnkXBQLoZouJ913Jf/oUTNMNHLFZoVQy8xm681
         DdSfR9MCnL3NQwB+n4zeKEW3HEDaDLHmkyA/Vh1Shgt/benTRxQdsigUQ+TLyyUyVarM
         7Ylg==
X-Forwarded-Encrypted: i=1; AL+hErE1VAiQFoearsUuQ7MfWoSX9m/6ktrJqwr9MXGrZlmRJHdCdO+ZFJ6DSmY+saBdihgFdbpik2LpsZ8ov2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKbtke7KWsAKJL3qdTk/qo3x7sAEGBdKXSmUhPvQYKHconMVsR
	qa6aOhyh1ZitXIPojz+CI1/1VIdkPkjOTQdev9rXhRq92CZRHL4iBwVu
X-Gm-Gg: AZFdTZc0B54178NYFwx26RhhRG6aYDrlaalPzC5Rvs2nDC0bu5foUgtSGpH3toQydTz
	KGaflnmjmzcDdeKGX3Qe2GV34M0giZHggZ1D8oayAFWLRQUTDA+jKkXk3Al/cXBneRz+mvki/+Y
	UBlpaTje/nvUX2kv25ToMYLmr0TX/DADfeep8B/GlBcTdmnUYPlHZMkM3xWacjGQJFgGK6A0TwP
	n1pLqgx3igfJrycQ7/qlK6TmigQBugXzG7HZ2w8UiUtRJxzX+Riv2fdPwFyVLOLstpgvQ2oOCvS
	ci8+oxzBiDjMRwPh3pYtzabAO9nGNWF0l8brcLCPyaRkNGi5xPwFWY0SEO3Almt+FZIUGSVSVEQ
	T5b7qwda+AT17uQFk6XNWuYJ98sUiRhV4hmFaeCtrbptrARyoA5N4npRv3LzbdwWE8l+A7yGiVk
	c7g170ZHLv7MCQf1+J5aoS5W41RjnrLYMj43um7OuwyJDi+nlZjC3qJUBlbrqNYfMDZZspbkkVN
	greJM7nTu7GhhHetRHRCs5QRTkohdWupGy+wXeok1Grua8NYWbpLdPB/krefA/oNUY7j0FFBb9d
	wZCab6mJCoqNPoocrZROYyGI1LEWq3OEmK1WbCsXTnsqmCTrCKsG/AY7ibBtJnkijVywSuy+d7+
	vFfJrSuP09xhrj2yOkvtOB+9YPnmIiAuGFeogl81E7+PriyB18WgOycKleyxbe9AqN/wv3mwS5l
	MpPsh8AJI2Jz45JmKPpgUGBw==
X-Received: by 2002:a05:6122:4b16:b0:5f0:464f:32d3 with SMTP id 71dfb90a1353d-5f1d8955864mr1758778e0c.11.1797788740772;
        Sun, 20 Dec 2026 09:45:40 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d901270esm1261935e0c.5.2026.12.20.09.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:45:40 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: andrew@lunn.ch
Cc: gregory.clement@bootlin.com,
	sebastian.hesselbarth@gmail.com,
	linux@armlinux.org.uk,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] ARM: kirkwood: check ioremap() return value and unmap cpu_config
Date: Sun, 20 Dec 2026 17:44:56 +0000
Message-ID: <20261220174456.32815-1-davemadmaxxx@gmail.com>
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

Hi Andrew,

Thanks for the review and the context. Fair point -- if this mapping
fails at this stage the system is in bad shape anyway, and it has
worked fine for 17 years. No need to take this one.

Best regards,
David
