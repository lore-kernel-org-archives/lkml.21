Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047626;
	b=CNpYyCsMzHRoowbX7KJluixF2o9QkbR5FLcSzHhm6TSMdP3AlzBlm83EoGsI5zadC65q
	 3ex50dum8YF1MT4I7mB5KgA7Aa8HBmdtsNQ/NgCUo4Q6qzYqCEmv+Vi8tlo7KL8l70KcV
	 MRq1kDfx8k9Vn55wO5rxOmSx2TtTj0/WAxMBfmS8wSUx1lx06Gq2At6VPqHvvzA7iIJiI
	 2yEhnX4yumhn8+MPgonQAvpGxy7iOn1/I/OTaZnKazeSF6qS9y2d43vmvJi8fMTJAUIql
	 ED/WjgXPtnl+RFHrMRNJ7M1lwFvdc/BrxeZOoqrE53xLedzyXMVzIejciqmFz6Wsgsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BjsiJOl9XKznaOUBFzBYuZSQK7BFpIDJjJCWHQEFtAQ=;
	b=DIE0G7USvGmZKwO9oFxJkQhOt912mwGIxB+jgq3V/Ah9yv9zZkt5pTHG60yLbiBpycW0
	 zA/LGVxjVWZofoLp103P7DG3Tncz/CF0KDrm/BMYRKADTbiTZObV4IPSEtHDB0TXWBmZj
	 1YHeVoVo4+Xp7LAhcnwMk0cVeGZ3QUIvgngNyCjuUWOMsATPoqNNfLu0TnRDjqg6ucPXD
	 K7gsPWu9lkkOPXfv4kXq4FpFwnN+4tVkPiF/5A96NGSOaHVjpc9vv1E7IHc3EAJTWKR0d
	 HBGsG/B+3utiURmtzuvacjlsFJ528S96udaf/nNHqk7GQy2gZT4x6BHPMx7xJa60q4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tuf06n/Z";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33CA606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E33CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tuf06n/Z
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso921925ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047624; x=1797652424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BjsiJOl9XKznaOUBFzBYuZSQK7BFpIDJjJCWHQEFtAQ=;
        b=tuf06n/ZMYHt0HDSD1D4r7Q2K+yra/Y0Rq4u3Ee7x4yApCNo0lMJOCkslv5holhzVI
         XwJVluPTjL5EDdqCL83lnnAtxGPM09DcW0xYaYZSBfwN65PUO4onDOozxMAT5WE3nUTM
         ekKVHV/FRWGu9fnTuAjEHvOY6T37cjjELLS95eaCkED+kOYaSoY5GyOvsetm+2CTTDZc
         MBqxKWnJUfmPQMEoHHKGFRwYrCiyoLyFktB+Ehq/wHCjAKsjs4KzCbAqGbr1xA9EoDox
         WTV3DlxMt3KHB2B6OctRPffBguC2hHxL/UgvhkXKc9jBqzAywIDHE5+X/rGnZw7/qhaD
         0gSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047624; x=1797652424;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BjsiJOl9XKznaOUBFzBYuZSQK7BFpIDJjJCWHQEFtAQ=;
        b=VB4gS8WJ+HMAq5T7M2ldLyJRNUyE+IjSMgq+H+rFvQJxF8qm/bJRbTVW+lhnuc/HC8
         jTzyQbB62QurPa32L/vk4+RenQT0geZEvZnp4ZEL4G5XU1cqdN9VccjaVwP1LbPLsEq8
         o4exfO6UCiHsfqWtw/3cNUs2KQ+ENBij3QU6DunLwdPfeOXL1cTsrp2+DZ7pcMzM4fY6
         4++/ZufzIlFcVBKpGtHe4CYLkCiQRAcdyN8M2YTEZGyVnAVZPZ5Aqk6euzNkShsW+Igg
         2xajx1p1qYvUSNqyXtrVGaKtr3rYHIly9t1kgWVHTcop8kzVVT3bHt2/jdmoqsDjH9tx
         UYLg==
X-Forwarded-Encrypted: i=1; AL+hErEZEBhdIZrkrd0w8xxc9jVqYarm1XwQ4OheqeTAq73WGhBaYbYMUWn0WTmo8iybxetKDP8tbH6uA7LjuXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP7aXT0OdGtAteqZPdmBq8O97rror9cxplvrx4kzr/7Ww6MhOu
	KHyIBEiuiVuzPZc0TWsqF41pZdGDnvbqpSxasfrYW0njb7SfS+6XAlg7
X-Gm-Gg: AZFdTZfk8pLPcOx4usP4YiOmzApONO6ed7Y69GVbg8TpFOx99fyJ1w0hic3ycTnBzTb
	nS4p2hskL41a4WKw5Z2BPgzFj9O49nI1J+DwsuwGmL1DfQWtKyc3LNpZMq4cMPKmuP8MXM2mfGT
	8dTYZD7bS6bhA/S/wg6hpeuLvgTpRHRgOpBkzO+BPrJFS7rb8xNVUI8LubmK6rgV2JWCGv71kJw
	p+ZcJ4TgL/Sp7atc5nG3gau3XdBcYO2262INKDE307+wo6lZcqZyTxW8AylDL4oZntpccXQJ7db
	ir/8M8RiNKvv7YKhsg0WrzRdZXaZdeihOvEL5Qf7EgT5dtxDF69aIZyUbRokN/BXJsyZIQaOaTn
	+hIV/i0IxEr+hzNfvn1NPrQI3KDMYicz2lWjAl00CLvnPUf6JvhXXbNDRY41O5akc1LlVRTQ/rp
	tzHqE4xXclfhXA2oOFKP8DVdkBa79FSorgFQOCZHmJFHlGd9TlnbIctldel8oBxoB14czf2/HUJ
	dl3+sCyZT+mHI5jb2/zECmWrEWLtB8+YHhmKkyWVnJlkJhAcMRba8qIGe3nDRbnQrcJhi+fQJDb
	68CWuZ+hN56btJlVilxyQeRF7l+4KQPqLX3iOp5nGL91Yo77tmzNgeOFQpZA9q5v
X-Received: by 2002:a17:903:1aab:b0:2ed:3eeb:b0db with SMTP id d9443c01a7336-2f49f5798a3mr4774935ad.17.1797047624153;
        Fri, 11 Dec 2026 19:53:44 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:53:43 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Hynwoong Kim <khw0178.kim@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Shaik Ameer Basha <shaik.ameer@samsung.com>,
	Sungchun Kang <sungchun.kang@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>
Subject: [PATCH 0/4] media: exynos-gsc: fix selection handling and validation bugs
Date: Sat, 12 Dec 2026 12:53:19 +0900
Message-ID: <20261212035339.4046385-1-nirvanahyj@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Young-Jun Hong <nirvanah@nirvanahyj.com>

This series fixes three selection-related bugs and one buffer setup bug
in the Exynos GSC driver.

The most serious issue applies validated selection state to a different
frame than the one that was checked. As described in a separate Exynos
IOMMU RFC patch, this can allow the scaler to access memory past the
end of the destination buffer and trigger a SysMMU PAGE fault on
Exynos5422 systems.

The patches fix:

  - selection state being applied to a different frame than the one
    validated

  - G_SELECTION always returning -EINVAL for single-planar queues

  - S_SELECTION validating scaler ratios against the wrong frame,
    causing source crop limits to be checked against destination
    dimensions

  - S_SELECTION accepting and storing read-only targets

  - a vb2 WARN caused by REQBUFS before image dimensions are configured

Testing was performed on Exynos5422 using a 6.12.55-based kernel.
The 7.4-rc1 series has been build-tested.

  - a selection test program (5 cases): all passed
  - CAPTURE crop/compose compliance tests: passed
  - vb2 WARN from REQBUFS-before-S_FMT: no longer reproduced
  - IOMMU faults: 0
  - GStreamer conversion tests: unchanged (5/9 passed)

v4l2-compliance 1.22.1 results:

  - failures without streaming: 9/46
  - failures with streaming (-s): 10/55

Compared with the driver before this series (with only an earlier
local fix for the frame selection), this series:

  - fixes S_SELECTION failures (formats.cpp:1489)
  - exposes OUTPUT crop/compose failures because G_SELECTION now works
    correctly; these failures are caused by the separate issue that the
    default OUTPUT format has zero width and height after open()
  - changes REQBUFS-before-S_FMT from a WARN to -EINVAL; the related
    reqbufs and expbuf compliance failures remain

The following known failures are unchanged by this series:

  - control event subscription
  - format description string mismatch ("Y/UV 4:2:2" vs
    "Y/CbCr 4:2:2")
  - default format width/height of zero after open()
  - ENUM_FMT handling for buftype 9
  - TRY_FMT(G_FMT) != G_FMT

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Young-Jun Hong (4):
  media: exynos-gsc: update the frame the selection was validated for
  media: exynos-gsc: use the single-planar selection types
  media: exynos-gsc: reject the read-only selection targets
  media: exynos-gsc: refuse buffers before a size is set

 .../platform/samsung/exynos-gsc/gsc-m2m.c     | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

-- 
2.47.3

