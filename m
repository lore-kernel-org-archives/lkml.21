Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067995;
	b=SoxIY24wM9HPAo5S23e2M6xwdhwUxtbJwmhAAtA/ZIkU/D+p5m6UqcXX9Rays9FGlomy
	 p+yzKsd1Zd7ZJhKPAlMFpBOJhH+VQxiwnrnAbrdUsPlSwr0heerhbnLl5J9Jp7gEsrXpu
	 ce6/63mxqy81WSTZ8dmvANha23l+15CAifydkDR6zKgkA7oyVXa6LuSuWCFkMdQ/NK4/N
	 4KtCBz6Ct4vWb7fMjmCeyoW13v7xxyP8cScOQztCO+KonA0RwsyiIfShWD7grHF0T8Yl+
	 Rqni5YfH+Lj0YnExky2qwDGjALQSlFRzB+DxmN4Ww6u1z7L73ABFdls6HiCHG+NRbXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x9Hsyg085US7IQDHKeyqOpNsecFJSNyBYRXWjqxWc9w=;
	b=gZIt/BK44ktSEbjU6i3Qer7r68Zj6UK3uNsLSy9p7LkeNxaKWAAkV5fWy2a8IMGFSM+Z
	 dM/xFQLnGjzQvyBXY+EFsb0JpkeVOEfwS8NMqujQj3dCEdp+5Kc8IP/HOcgmKz5n5MC5M
	 rGbJFD8ilq5tz6jdtnUb//7KyfqzPbZ2WrHi3yehO7lc3rKrvnhT6rQjo6+5SyJ/UxCbI
	 x8YWhiC+KRtNZMGMbr8g17cDRi5+yl58BG7Lod3OLuVtKAuLKe6PN/KqH0dACe7dOxFbK
	 1KX+ARzKNiJMVjIMyQ2Iij1W1qM9VtGH87B/g8U3e9c0ZvMRmlUHGKBE06S85zogThQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ab6Eldof;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F73606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F73606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ab6Eldof
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efce28383aso1450960f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798067993; x=1798672793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x9Hsyg085US7IQDHKeyqOpNsecFJSNyBYRXWjqxWc9w=;
        b=ab6Eldof4qoAQhallAt5ntpdXIdGA7Nqnob21RDQRkweGS/trIxTCkso4mfKcCflYr
         5rh/ncaMTUabio9dqVLr1FBP+XFUIfQAqrWI61pkz/4CL+YO3YtpFKlCB4MBhx7vi337
         OASkbZMIGilyOVx2rBImcJMl+V2QzBk+PuPasnEv1zZnrMfH/eL+vkSVGQFAk8T7bmTj
         PB8Zx1Cn9esCJl7IOGjCXe/3FDwnURPnm5jDGn/WtyfAGWowV5Dm+J3Y3LH5yOxPNj8E
         mwK2/S8+8Ku2MxjD1iMkM5RLk40Hn0YfUeWEzmokUUoIC/PqmWio9bN6Q4C8HBcsnV+/
         Jt8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798067993; x=1798672793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x9Hsyg085US7IQDHKeyqOpNsecFJSNyBYRXWjqxWc9w=;
        b=N402DCTEC7lec1TPeNzewSCms7YjYxH3At0ZmQErW1DGDb9pATIS1m5ftSlHxFQzBZ
         jqeMNpwasmeNodZXAxaej2OgBe75Qk/5KJA/VL3MoipSoSp+yTLdHwjPCChpBHmNqdtJ
         G5TFe+08dLPHnFGiOJeUa+hMtCeAGiUnrAtqVTuyAjC05MMg0Q7CdfRvSj7BXA8CxGwP
         kpLEPSYjmrAM5KTs5c3u1Gxrc6PTxKXOdciGtilxNrzFiObBSOM4RC/DeFvVuOQPzzaI
         56lxd97zY8cIedx6Y0v8vem5d8C6u9XBgXhJUWAB7G7ejd57R98CxKDEdb3ORnTnNjo/
         KTEg==
X-Forwarded-Encrypted: i=1; AL+hErEbqoaxYKo1zA2p4CD880AJ0BojtONCHiMLNh+y56ETdUk5cbbWvSK6gol2tgc4KeMQr/lOG6aREQL/vJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUy2eK4jFGEitc/BuUzCsBbvUlwdYrgtLMG/JxaKXwW31thyps
	MYiWOK95OsnG8EAt+9ieyFmnTiVEnVjOQqei19wWWo8ilLbzpyyjoPnV
X-Gm-Gg: AZFdTZfbie9On8jifzkaFEPFPDV1XSwczWwAwNgw0ox2jU4crxIfozZhbCM/mepJoS9
	lQCbDCpP5qI/EoRi3h1q0NSiJxQvCsvXqkDmefT+uypTY8Uw83pJSYZy47hSBgmmbGibHf23tyT
	8HLyR/K1X99i4x+RGOHyqcyzkaphAl2iNvXgsohXjSPZ5hLGcvYWd4pinl5PeZpoqyqv3QnGs+L
	4M0rdJwOsAdCiUXrzYnqQ+a8DTLK192n9B7Q4Ac8AJItwgb23BjpcsxDa+oTNxLPSkPJemL98Tr
	YkKxFq6QyfO3jY0QttpF28cG5rYJmDQ0dpOu5Uhnm46itTlYNkl8L6KV0PtEQHfPKaVFNCIWLhB
	VHzHqfIxA6kQf3oNtP9TpK0hfsiO65WSv+I4mwAvxbhP6loQ4HQN0b3Hs/JGwKOsjdbfEQvuXyV
	lpKyv2+jxlyLkoQ4BNI0qQxVf/9CJUSwExKvrVJlv1uHKc7mW1hESt5j2W7mRJtK3YIZ6zExoRX
	NmiFEAm0+sxLm1Z02bg9LSdz5vagFyWvCWATV55Tsvtf/cL/Zuu4KS81v3hToe/blhr8BWnjsGq
	2Ds98XV+/gCjwvmxFLd5z/6m8pgjCyyv6WipddYlehS0dRRo2Wq8Hw4v/lcY1f18r82DzKcfuo3
	xajbGh9PHi40PKRVDMdOrO6fQ2FUIpuyGAuU=
X-Received: by 2002:a05:6000:420e:b0:4f1:5058:e5bc with SMTP id ffacd0b85a97d-4f15058e850mr209061f8f.47.1798067993236;
        Wed, 23 Dec 2026 15:19:53 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm33882911f8f.57.2026.12.23.15.19.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:19:52 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/3] platform/x86: x86-android-tablets: Yoga Book haptics and audio
Date: Thu, 24 Dec 2026 00:19:42 +0100
Message-ID: <20261223231945.1332841-1-mauriziocasciano7@gmail.com>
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

This series supersedes v3. Please review this version.
https://lore.kernel.org/r/20260829225729.395270-1-mauriziocasciano7@gmail.com/

Provide the missing DRV2604 properties, TS3A227E I2C client and
RT5677 GPIO mappings for the Lenovo Yoga Book YB1-X91F/L.

Changes since v3

- In patch 2, match the switch reference to the codec's nominal
  2.7 V and increase insertion debounce from 90 to 1000 ms.
  This delays jack reporting. Button debounce is unchanged.
- Patches 1 and 3 have no code changes. Move the original Codex
  attribution into the commit messages.

I tested on the X91L with the companion ASoC v3 changes on Linux
7.4. After a cold boot, the switch reported a microphone on both
slow JBL insertions and after replacing a Blukar with the JBL
during s2idle. One play/pause press after resume produced one
press and release. No extra keys appeared in this run.

This small sample does not rule out intermittent failures.
Spurious volume events during unplug at shorter delays remain
a separate issue. I did not test the X91F or microphone capture.

Base commit eab8db4c8fd6cf14372469c2103d80e13bb2327b

With Best Regards,
Maurizio Casciano
