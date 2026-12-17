Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536333;
	b=4uFLiMflDRX3v55dVz+3UyqflZqND2dEneFoGti5TOph6US0aZ/zaukZXtBMFCYYzxeu
	 Lc/IapbxgtPwkSklaVowzfNsqfoEkNZm7t+S1TGLhOXUYnt7t8zovQsofK+u6C1XCY+kz
	 SBGHd69Qed2rvkOQjEafOb8uLg29sRXxSzYvIgjkqve5o5LLAoCGr98pdyp7PVNqU07cF
	 AzQpoAzZX5/IgzLYgY9UJ7D31dLYIsxrOpvrd8IiVp/DO9jpDAm5HvGRF8e9A9aUMzeeY
	 syfX/Lu6xO4cs8b2yghgOXVMM+HoLBWIf16gvtKy8e7WSVQdihz/y0mnbPK6EUUnJHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536333;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8t9WaK06yL/7qEOxFKRqQiqBzd6Kxy72ETS99+WV5Jk=;
	b=sg/HYxq7Z2rt5xemF1AYNeci/6eZCJXbdTebaFSh/GryhLJV56ax1GCjpn7huxOtEzYC
	 aTcaJ8AGFMIi/F8SXb+8b8/0pv13upjry21hEVEwgfbtgEekNZdBdxUgflWUQA06Grbw6
	 HnR2dHRV9BzfO03ajB4l0vp2y07bk74Sv2CiePMkIQxlSUGhEAo0bmyK1c6astE8+RKMJ
	 F1D1nihrU4Xx36YkoP0gQPn0TStk80O7Thyf5ELfGScNDOLuzNACmF/lixG/Wc97d2pVX
	 KvYkCxtZy/Qb2CR8Z4T7Go7RR38BjT29s3zG9yYrnwCiaiz6n97febIc3CsgcQfl3Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDI39Z64;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4144606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDI39Z64
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BEE81F000DB;
	Thu, 17 Dec 2026 19:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536333;
	bh=8t9WaK06yL/7qEOxFKRqQiqBzd6Kxy72ETS99+WV5Jk=;
	h=From:To:Cc:Subject:Date;
	b=oDI39Z64VDkADLnLA0DMQ0oDqr12RH4d9nHWcKPAypAoo92o/xToprmGeEM6TQP8w
	 jobnQ1YRyY7pNJj+uiWpLXytWxBTY6w4M8OVq5buvf0wEKQc4E+6HzRVtGmL2kaBwx
	 gNAni31zsfqbxFEPgKBi6YXC+dfnim1gSSOtp9sA4uXxlZayT50IzIuSdIKgl+YqGR
	 FOVqIAtsGvifg8JOlUg83HngYnMzcVYIjWLsFwpzwEMj6BANq25xVgnTpQGo3qYkHD
	 79aYUdlPrg3rvw03jfcIiP8CPSFxCUfTfsJLHSUGrkkF0E4+eLWpUGfuwyp0UcVnSv
	 jSQ/DB3LsNP9w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	David Fries <David@Fries.net>,
	Evgeniy Polyakov <zbr@ioremap.net>,
	franm@hrz.tu-chemnitz.de,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Imre Kaloz <kaloz@kernel.org>,
	Josef Bacik <josef@bacik.io>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Markus Franke <franke.m@sebakmt.com>,
	Thomas Bogendoerfer <tbogendoerfer@suse.de>
Subject: [RESEND 0/6] w1: Fix Critical and High issues reported by Sashiko
Date: Thu, 17 Dec 2026 19:37:41 +0000
Message-ID: <20261217193849.3686613-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

Resending this six-patch series rebased onto latest linux-next with
Krzysztof Kozlowski's Reviewed-by tags collected across all six patches.

Cc: David Fries <David@Fries.net>
Cc: Evgeniy Polyakov <zbr@ioremap.net>
Cc: franm@hrz.tu-chemnitz.de
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Imre Kaloz <kaloz@kernel.org>
Cc: Josef Bacik <josef@bacik.io>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Markus Franke <franke.m@sebakmt.com>
Cc: Thomas Bogendoerfer <tbogendoerfer@suse.de>

Lee Jones (6):
  w1: Free slave structure in w1_slave_release()
  w1: Synchronise thread teardown with netlink callbacks
  w1: Return actual bytes read from w1_read_block() and rw_read()
  w1: Protect w1_masters traversal with w1_mlock during removal
  w1: ds28e04: Always allocate family data to avoid NULL dereference
  w1: sgi: Add timeout to sgi_w1_wait() polling loop

 drivers/w1/masters/ds2490.c    |  2 +-
 drivers/w1/masters/sgi_w1.c    |  9 ++++++---
 drivers/w1/slaves/w1_ds28e04.c | 18 +++++++----------
 drivers/w1/w1.c                | 35 +++++++++++++++++++++-------------
 drivers/w1/w1_int.c            | 16 +++++++++++-----
 drivers/w1/w1_io.c             |  7 +++++--
 drivers/w1/w1_netlink.c        |  9 +++++++--
 include/linux/w1.h             |  4 ++--
 8 files changed, 61 insertions(+), 39 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

