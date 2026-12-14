Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234429;
	b=Cw5Q30TG9OpzWqLd1lz7pj1nPMefO9LVcAsFWLOl8NoSxrzbc/u2acefzrateHDc4sy8
	 ajF2mPGH8Wd3/xbadgp/N3SCvS+NW5N2RSGJXc/8D1GftMGqWFjbNdgq1wAXS1lK4SKZc
	 /wT0f3oR9fKYmkFB5usngmrWLqhiemdjrmUTytqWzPYVr05Cfr6T3H9ETndlxO1CTzc1f
	 NEy58krFWvYgBdIo+FCrUAajEubZF+Wm+RiLOuSu0ak+KUEtxxr+w9oxI/awJLrNIhpJf
	 YTLKsl/d4IsqUwXqTtjzJCT7R0lLWCrAqdefeVBWtXv/lgBNfU0Ysh5pmEKWNtZXxIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cqaVX7a5vBOAV6aP9ELJ6itcztj7RIrLNccWo3YgYyM=;
	b=zc63gupMYSpwP59phzNZRjMk572V87GwHzW6qpSq3S6xBXASvLFigN75iTq2z3oggwh5
	 zmxkzGdoL+C6pNgf8Q50sVYfCyYeRuT/u5gD7Xswe0+xOV6x97K/eu6dgOFxjftIu3+LH
	 RGdPRCnRgd3XOf2PGyKw/e5aszVN9jCAo7j4e3klTqG3RQURrJBrtpu7w3D8Nk7m8Q4ou
	 3koA/aBBBse3FkQUDFadWmhkL2TP701T5F/TiRU2rf0h0hivlfzvzxPyRizjQC43525cc
	 xJo8Ba0NHWY8/FgXLxdvpug72JYlwk0/ww7G+Fpvo6Fvfsfk3/YdN5x53V0KyTdaNSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVPnKdFr;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E60B606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E60B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVPnKdFr
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so2057898f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234428; x=1797839228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cqaVX7a5vBOAV6aP9ELJ6itcztj7RIrLNccWo3YgYyM=;
        b=IVPnKdFrjiDHzYl/qdw8rA99zcsKX+OlU/OxgJC7N7zsEe9Nsvwn3qhczTUACliUdc
         OVz9lD0X6acJ1LgYO8j1AkDj2n1CKzPB8Cw2oa1N1G6SrMwLxr9mSKQPmKf1oeGbMQqG
         HRQCcGIvxGU6X1ERH9X61u5MrbQv8/RJyeosGccYB10m1AvGaP4nTNKnSwjq780mwdgd
         cwhflvud92MrzIy5Pz1B+3iBRpflAHyx+PvbqZLVpAMTBCHlzw1X5U4drM2Bm4L1n8Cn
         mSujjVmU6BqsLLx8vxP2PGAK+l5pW95jgo7SMLqeSNPn+jKcn1+nP31d6paEeyFOLZ/u
         +e7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234428; x=1797839228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cqaVX7a5vBOAV6aP9ELJ6itcztj7RIrLNccWo3YgYyM=;
        b=0e9dAD322Ey0PFaxc+TKQTxlnziOdN4Qiv3ejBfeunpTKg2XLrA3gxOfrQp2nllb4x
         ryrHdglTVwAN6nGIXmtDx5d8GcodleOLrRiPVAOF0q5gVXU/VuTGQAJy/RsLeegT+5rP
         AI4zrO8FaSb8JmJWHkodBCm2EMucCOce071uztdlPCiPuKrlFCDWzfzvn18Cib19FGnz
         e70mZCN8Osr1uKw5S5tARaHOIXF8BUlt7Xl5VyUgiT/o2jqH8ZxGpBtekkwaIHGCfWwN
         2ULivhlLQQa+M+snhnlV8MCcFG4+sfCDEcPO6FQHJMiX2OPQ5Q/wiF/i1D4N1+aTZQFP
         rpnw==
X-Forwarded-Encrypted: i=1; AL+hErETYoxOVJ6EuN6hQymev0LUu0D+raMEQX+th1gGHLymedeYretgchrl8FrOoB0ZmsK3OSoTVxVGdqKewtU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KDQeEBnU1X/61p7NVpFrqV9X5TURQfbp6LeA2amadtLNcqtuH
	SHHZVzPKyHf+Fql51LXYSDfukGRTON/Xx726F0M36XXp9ps4PfAxiPpB
X-Gm-Gg: AZFdTZdPTIuD813enABXMV7svjwUEPGWdXgf7aZZtgEiJJrD/AeqDzqxL/QiEsm3tBv
	i1Vk8evuS2FYHSR+HgnnCY/AUqWMLJZ9rmOTqAC6vrCdlnODheOM/sxHcaKgncps+PcWnmmvJD5
	0xwMHthPGiTP+kSxSZZcb6ZKqJANBNYLfPanq8OmdC4jxHdPFOAyeIzh3yTBGCc7SzK+chIZ8s7
	v10F8zHH9s0CQxm0Jw2FnbSP8vJhFJz/ff9l99z3LXs+c3nUxIIdX/zuinHJNuDHDkYLCZkq31X
	yDXhIL5uxy7QzaKG409Z3sByBmSSYqhp2Ul2Z/CtdpIWVXBlmhkxmL2gZGYJ9KcgSEJtaZbzNWE
	LpluLALdDLjE4LMOK/f+gHe5P8hi3gzA5Z8spw5HY532ACuxhXxfW+2gKbkb/oxxxax8bZzhpSX
	WJhWUVNtzxNks7MO3HYYxbWLpj4sxDLd7SNAoEnxgf3+Pgi2KDuT4rINu7xoKbydImEITKOKCzo
	g8f9q2lXTtBAcjhfFS2borgsn6wVLp0ErpQYr0nUJDuqG0D4DmblLbe3seYLtKCWXMsQ7jN+ZnF
	ecBxvDHGnNCXQhTodGa7vWVzrsyDsmIeUnl0CaA9zLlroLUjSNqIDWFWqOXQQ1whwJ1IRHg0jyc
	1CGoVwdwn5lmAX6ky4fO8i6OFC9I39EuYqWcL7VkBEbFHK8C0nDueZpfltFKPcfoEhq2Cr4x+yb
	kBIhmJVnuq6V+M/+3D
X-Received: by 2002:a05:600c:4e89:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bc368a6145mr93517895e9.28.1797234427681;
        Sun, 13 Dec 2026 23:47:07 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm220062245e9.15.2026.12.13.23.47.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:47:07 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	arnd@arndb.de,
	linux@armlinux.org.uk,
	robh@kernel.org,
	krzk@kernel.org
Subject: Re: [PATCH 09/24] gpio: Add ZTE ZX279128S GPIO driver
Date: Mon, 14 Dec 2026 07:47:06 +0000
Message-ID: <20261214074706.1277649-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAD++jL=TeOkPDq+xwGdUHdvJx31VtvGR9X53wJS0r0J9s2yLqw@mail.gmail.com>
References: <20261010130024.177503-1-ghahramani.navid@gmail.com> <20261010130024.177503-10-ghahramani.navid@gmail.com> <aV_PM_GzRW6aLmK6NF7ttw@gmail.com> <CAD++jL=TeOkPDq+xwGdUHdvJx31VtvGR9X53wJS0r0J9s2yLqw@mail.gmail.com>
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

Hi Linus, Stefan,

The interrupt registers of the old zx GPIO driver work on the
zx279128s. I tested it on my H3600 on v7.4-rc1, booted from RAM.

First by hand on all banks. With a level interrupt armed that matches
the current level of a line, its bit shows up in MIS at 0x30 and the
GIC sees the bank's interrupt pending. Banks 0 to 3 are GIC SPI 14 to
17, one interrupt per bank. Writing the bit to IC at 0x34 clears both.
Banks 4 and 5 read as zero and ignore writes, so they do not seem to
exist on this chip.

Then I ported the irq_chip part of gpio-zx.c onto the gpio-generic
based driver, as an immutable irq_chip with the interrupt optional in
the binding. With gpio-keys on interrupts instead of polling, the WPS
and LED buttons on bank 0 and the Wi-Fi button on bank 3 each gave one
press and one release event.

That will be in the GPIO series after the base series, so the next
version of the GPIO driver keeps gpio-generic and adds the interrupts
on top.

Best regards,
Navid
