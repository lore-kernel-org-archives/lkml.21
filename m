Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923496;
	b=l+KIiP3tgrzXFEk5djjnnYFabNSZ0LjCw3Uv7g/ImxlBdDgvtl9eOVUUD7lyQ3It1KFE
	 MB7q9JuorR7B9A6RgHGxEZtvyogZeDBbx/da6BmqBvJgYJd+46STqyVJvzph8ugtC6btp
	 6bvWKIxxTwjQCs15l33loQqdf3FcBA2EI9BiyAbh8kMZy1IFmNOaRW0+Gzq0l8DquhyVx
	 6oU1bj0SdiFNREr/mAkAdEvSB2wwHdzbbYR910x8YYjs2QlO5AGhFKUREvRA9a3yxZIun
	 nmGUS41A6cfGyZ24cKM2+SrrRyMzrRzTIsJ0OsggWAdKdqwK0U75MxSpzUJj+BJ9EEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bURqvPfgFeTV1qAAX3F7v8jGpQoapp2Yglg4t6vj3ps=;
	b=oE05Wjm6LZBEI750t6b6IHTC26DtLI4ynws9UGwcJ1fvBhpu6bl8irqVqCJSPG/stZw/
	 5eaLtpcCHIlIFocq603BKSN5zVAo7st2DIEjO+P+8AB9FH6wlcFUqVjIAjvxgG//UWPhD
	 In+Neer3T9g/V633VoezO3PzaNzB+6fsNgzhqHL3wUnpBax9aKEHBZSnfoZJ5KQViQ725
	 i0kpK23HXwUz1SJk29NST/MhCvJ9ERVe+qaKNFU9f86L+vXd5EXZ/hCH5vP7TjZxWNSuJ
	 Q4JGG8QKPanugjLiS/7SjJTZG8h3UxKHZ5H0x+BN5yvmeJ080WHH/M1rkJrxUuBV+1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X7z/C3S2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC17F606A31A;
	Thu, 10 Dec 2026 17:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7z/C3S2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ABFC1F0092B;
	Thu, 10 Dec 2026 17:24:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923496;
	bh=bURqvPfgFeTV1qAAX3F7v8jGpQoapp2Yglg4t6vj3ps=;
	h=From:To:Cc:Subject:Date;
	b=X7z/C3S2UgdCo6Lr0oVGzvikSli4C4QMpJMj66Tseq5DaDYVxR0f9zJGMK3KrJlhA
	 voMtcLtEPd6FFDDD43YavNq02uTAg2i2+b0pDpFWOJjpClsXR+PB0WI6n4jBOaK4JZ
	 mTDQBaqr9yXAYUUOWWq5HTPxJ0L7p+etkomGcCi40h1p2Q5WaHPAE9Pvn/SNp6mKpe
	 DSGY+FyYateXqYY4Ort52KNUYURHcgI+VL+SQ23IvhpzQOM+cEl7qyVzWVTso8kZIE
	 b/4SaTp2IipKDMe/F8AsxEG4Zv8O1chICU0ne9a43466llnmK6CYN9M57zKH4uvaDB
	 GL6U9otWnLyWA==
From: Jisheng Zhang <jszhang@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 0/2] reset: add Synaptics SL2610 reset
Date: Fri, 11 Dec 2026 01:04:30 +0800
Message-ID: <20261210170432.7850-1-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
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

This series adds Synaptics SL2610 reset support. It is a subset of
the thread "arm64: add Synaptics SL2610 SoCs and RDK boards".

Since v1:
 - remove duplicated patch for dt-binding reset IDs

Since the v4 of the above thread:
 - split as Linus Walleij suggested
 - address sashiko reported issues which are related with reset

Jisheng Zhang (2):
  dt-bindings: reset: Add Synaptics SL2610 reset IDs
  reset: add Synaptics SL2610 reset controller support

 drivers/reset/Kconfig                         |  12 +
 drivers/reset/Makefile                        |   1 +
 drivers/reset/reset-sl2610.c                  | 230 ++++++++++++++++++
 include/dt-bindings/reset/syna,sl2610-reset.h |  80 ++++++
 4 files changed, 323 insertions(+)
 create mode 100644 drivers/reset/reset-sl2610.c
 create mode 100644 include/dt-bindings/reset/syna,sl2610-reset.h

-- 
2.55.0

