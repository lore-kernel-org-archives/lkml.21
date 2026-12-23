Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798059158;
	b=fBxQfPTL/lLX+DHhMSzEZJHqs1EXkewFbEifXBVkoJ2FbN5zcltLIOJcr526MYWIEKP5
	 AVPK+GfkSLDYsrQFWGneb9bvX3FhjXUpQLfYVGVSsab4ujxB7D2ZFH8SZ1/B5j0DBaHO4
	 8C0qQ2MypmQjBL3E05PX+LCfQhTfeIJMktETu+aFNXAa1aZxsGmmEWvFbAutcoGCP1RZ+
	 8IY6MeT1Mni65JS9i2I31Fena7JXnXHh2zs7KEEQZlJsSXOXbzXgIOqsrrJ/B8xJ0o+TM
	 U4BKlZLYKsbXl65F3/jihConuHovljZZ+qHHn8/J3gSqgfE9yji75FDUn3qB9w24mQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+7vAIOq/RIvxlUoW109leLonqaomxN32QC13W7H9v8g=;
	b=rXBWE9nGyKgAAO1zcjRuzxHf02JTj59RzafkiirGYhwCjE8KBfcGXo9Nyze5quP5xzPB
	 kXl5fXYLAJu1V3uHpOQmv+3jNgABfwYytx63q2J3IvRhyZxlCCXf45Xcoth9oAcZDpYef
	 Igr4jFk+G/KHlSUbv580OhCw+BN/OySLaXp8y1idT/ExVzNFa5+Hb6MgX703iE57QuKul
	 tRQ3Bp3dGd7ojXZdcG/7K1mDY3IaZwnMf1WCBc7GYyhwpsoGMblWS/Udo2T7gv8OpI2Gt
	 +N2aM3Nuxlp8MSYET3diIZ8wJrgfH+71/v+W1Tnr2YIjRYHhP/K+xHa7uusr+QrdZBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yDhT3Y5D;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF20606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yDhT3Y5D
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ec860521d9so1823345f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798059156; x=1798663956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+7vAIOq/RIvxlUoW109leLonqaomxN32QC13W7H9v8g=;
        b=yDhT3Y5DA5aFvl4p8Sum5R5ihIDB6CZp/+3U/R7qFbTuaWF2hxk3Pe7Dy/NxKoQVqg
         wfJAkh6GBfurvnH6wynHkeT2d70EKQqxqbnVzPOQJh1N/tDVDw3P18hWZbPy+swfIAND
         6wNLOfWeyPXtwr5nZQtPuETIgKw7X04mPD0OhRAznfd4382f0CTyTUjqqanvetuqIgEM
         dGXoBFcwTgszO7KHVwAnQ2WCkLiQ3nCSQxWcwY60tbFRDos1vcQFZNaVa72N95RcuBLY
         kssRfNjGTB3BiFTDIab5VNMK9TREp6bLiynCsjNLqZso3mPHo91s+L2uF8tM+j3icMSi
         ya2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798059156; x=1798663956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+7vAIOq/RIvxlUoW109leLonqaomxN32QC13W7H9v8g=;
        b=GtRy+6s6mGLB2ZQBnYuS7JJNZ5qmNTvtGCue4dxl1M6RVHt4CZrtDyMRgNB64ioray
         9kaRKb6SlqcJ2JCtJvg0aSThEifgrU6y18f8D8KumLyOWGHBO5k4mbXzp9tcHjzbxsQi
         mV4YIpUvDZwNsyGJzeAw/8KSbChWkIRIvxqhy0G2HEbeIDbMQk65Pm+VpyB6xnktH0jT
         84LWyx1ARUR3LqFs00Q77LV6CZQMwdGNb60nkuIuTlulTMl4xEbKUikM38TQlZkyy4EY
         04HTm+ssGaXWuL4OEd3Ou+wNJA1mkG6TGND5AWaN4ojhBtECqJfP6711RL1yilbgbgum
         4KQQ==
X-Forwarded-Encrypted: i=1; AL+hErFVZnOJkbP3DKK4oVURTe694QwE5luWAGh3s/yWslXeABAZMoqNoOBcznV5FNOzzTbfMEFclGlz9c1w8Ns=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2lN+RJKH69bpGEOCgV/f6Mc93IYtRn2k5X75Ylv1hKFexwE5s
	yXp5WqJpxCv/QMDFGtZ9/vr21GZGgtNNXrWEPdbcgPwjgrOoVX8nX+hE
X-Gm-Gg: AZFdTZciDOuaITg6NQVgkXsKG227vGWFbEGsetoHtqnhmFF0Q0lh6FdSpROW8Ucv7Gx
	jZbAuGbxYOu5DNLiNl2Ij9Wg/Xbclqf/qLZ3CNVOQWHDCdjKYJzB6eC8ZA3APlSWjOMxpQAc5Tv
	KKFDvSI9KUcrM49fHmKlNt2iY53rdwr3rWYtxlVDOuBmvm/2ZAUcbcdjDVTS7X97rDIGi9vby59
	XLoHfHV6IluT1E/ZoINPP+7OPjiXRgupJQouwOFH3IlokAuX7WXzu3TYR36MuxIxcOnx1KaPq78
	Y1gYwyQTN6O9/sIixBZ4S/RgLdI+5ofzfBWJW8Y7M3kv3mxgViqR1peAjRXV1E7RMYQx3IAvF9O
	3svx9efBXbEqSYqxJ+tc8tt+k6RWO+Ticue0BBQ87gsBEdtMlO+E7UwHBV9ws7Tml2lOE1PX/Py
	Gv7g3u6MEk09sohg6CFG+AhHCD33i+oEwNFje8woLRAYpbL/F2PLuAkbd+qQuVHRLpdfNoPQoAC
	Dxa5Bfc4AIOpZwbKOJDdsxUlCoeET6JoWynYyWP4qHNOxxM15KLOfluHbYynFKIDDY4SD6AhmYr
	MNdN9TpZwQgTzHRMxbhE5sn9ICKoTm16gZGbw+OB1q002PLnwwO/BWFJ++uFFmUe2SzywCLy
X-Received: by 2002:a05:6000:40dc:b0:4ef:e4e8:324f with SMTP id ffacd0b85a97d-4f00dbfc82dmr12040296f8f.22.1798059156317;
        Wed, 23 Dec 2026 12:52:36 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm30726620f8f.21.2026.12.23.12.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:52:35 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>,
	David Lechner <david@lechnology.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 0/3] drm/mipi-dbi: Send the damaged areas separately
Date: Wed, 23 Dec 2026 21:52:30 +0100
Message-ID: <20261223205233.1381910-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223201438.1149639-1-angelo.compagnucci@gmail.com>
References: <20261223201438.1149639-1-angelo.compagnucci@gmail.com>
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

The MIPI DBI helpers send one rectangle around all the damage clips. On
a slow SPI bus this is expensive: two small changes at two corners send
the whole screen. Patch 3 sends the clips separately when this is
cheaper.

Patch 1 fixes an old bug of ili9486 with updates of 16 pixels or less,
which are more frequent with patch 3. Patch 2 moves the CPU access out of
the copy, so that several clips need only one.

Tested on 7.4-rc7 with an ILI9486 display on an Allwinner T113-S3 board.
Compile-tested on drm-misc-next. The ili9225 change is only
compile-tested.

Changes in v2:
- New patch 1, for the small pixel writes [Sashiko]
- New patch 2, for one CPU access per update [Sashiko]
- Patch 3: send one rectangle when the clips cost more. This also limits
  the work for many clips [Sashiko]

Angelo Compagnucci (3):
  drm/ili9486: Don't widen small pixel writes
  drm/mipi-dbi: Move the CPU access out of mipi_dbi_buf_copy()
  drm/mipi-dbi: Send the damaged areas separately

 drivers/gpu/drm/drm_mipi_dbi.c | 61 ++++++++++++++++++++++++++++------
 drivers/gpu/drm/tiny/ili9225.c |  4 +++
 drivers/gpu/drm/tiny/ili9486.c |  2 +-
 3 files changed, 56 insertions(+), 11 deletions(-)

-- 
2.53.0

