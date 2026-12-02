Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796181365;
	b=Yfhzl65nxH5YkNK40nblPsquYfb2CiZTREl72Xf/QgkQorV5sdM1D4Sim4fcia2Smg5/
	 BSa2U1I0gOrJPFZX6MHx82QECwoJyEzEnnJ04bTsPCznzDhMXgFsSSc5jIFts6NZpbmi5
	 IFb+W8wGqxtGXXmCJtyDNjoQsNtjj5deURoZ5J6ToYQQ7/2OJdUlTYHfDwY0241zHKb1P
	 DwAaHhotJQ7ETDfhS5X8uQQhBBgVRc4oVTKcH9+7QsHNl44BBhjL0AHHvtmblUNyiRmMJ
	 y8AmHhlfpcugwIXL0DZNJjCVKb1QskTMNt3zxAGE2rcntnJtgnUyOtnq5zyzWsfzHMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181365;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=mNgTSpv92e2BjgpulPiUeeoXWFGUDjem9k4+7NbVoxE=;
	b=IBSapbUEzE/WHe+6137AW4eQyV97meTHtNFC9QDJrnC3dWYZ8J2xr3hB+kUKvlqG+Qai
	 347FFB0ehy2NaJZ7cO3M7USoEukA4HsPIvWWDC74Mfkf9gUIOQ/n1Fp/mNEZJXawkeXds
	 ImX44ztaWkuXc3I5jPFOH5cldnygP8fTAUBBQLZRwoQ83lpC8ts7mw4AABtGy32kJu/B6
	 DpLFBLkeJqwhEyEQDDM9tGsBYiO4lv7nDfH5sEeuCYQ7MGu0iifvsvi+M8sdfY38pATy9
	 gF3AUBDuPIlT+orYlEaxzhl+1Q+nVbYM6RZluNdB9sCjiadC4zHxTzs5bVpF0Q0larg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLcg2YQg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C020606A336
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLcg2YQg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796181364;
	b=EX/SgTcWm0WDSlnpm4oLywJz57EgIc11H0yGryZFWKaUujHQx8Ijv+ACEzIlfcVz3o6O
	 DP3ZxOkF+m3XfbJYE2cr9OjPCMEKSeZ+G1FCLP0KOk2iLSpKtw8mhTfsIYXGGkinfZMcr
	 Q2s+JyVB/DIHM2YEby0KVq2fGYfxLQKX2qEpefWx44+q1YsV1OrAknF2XoqukGDxQY7ph
	 1bq9mzu5HmqwJoYGZ0qjH1AkkhIInf7mxlneaJUI2jH3b67AB+550fEYPxMzXRClngFKd
	 hIZHY9wfZi/hX54zndaG1S5NWJV/Md2zDSkeDWxGd1tdvyPbwVZnX2sLStAU/YkekOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796181364;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=mNgTSpv92e2BjgpulPiUeeoXWFGUDjem9k4+7NbVoxE=;
	b=HJcSGJs8jmubifBGaULp/2QlXvEyEX2/PDFMso9nR4RlTCCafodgJwwXjjrhoQ9y4EqW
	 w+RRMQ1sVqLuVSRjWOvMoZYP7HNyCYamkYkvLBHsuDs2YNgYFvLObMdVu0agaB3tVi2zL
	 u/NUDYsAPX4gxBggKarvNijYeD58o5YfvlRVWGwL4gxwmPEGBh+Ihm34K1vg+qunJFTrN
	 NMTABASKLde2NtOJ1+l3UnlEaLJo5yCJTRgY7JYfoMkORuTLQPk3eKV5WvigMXZycOGdZ
	 F6AEv2EioUczIxe9ZxRkjT9UD8XUnvz+AC24D/vGNUk2sBeSW8DWnr6bVIdzhIQx7kg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 69C791F00899;
	Wed,  2 Dec 2026 03:15:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181364;
	bh=mNgTSpv92e2BjgpulPiUeeoXWFGUDjem9k4+7NbVoxE=;
	h=From:Subject:Date:To:Reply-To;
	b=nLcg2YQgEaRzFI+gr2kh1aSKIzdsAi1Na7zmB0kAmZz1ZT0J9CnhRd+zbyRxGUD/g
	 lYaLjCUb1LpytEmY5ZowuyooEOKpqwXfZO5eCoTC+sO6EgzTvfGNdv+dtW+GhRBD0Q
	 kFmw+Z6hJYi7nmZBE3LQT0Ao1/LqCPDPtiznWIhrzPTDFxs/wA5wM6UQd3qLOZNjiW
	 9DBIy9sVjzyDV5NbpuIiU+HcEj8k1F8SN7pAL4Cmaybd8gnnDcQ4aUyD81p0GsjMM2
	 fbCZjCvc2IVHeUXtcwm1U8E1woAT2oIfWOFjbqMnkHFdVWaRZiXrRYanBPlnYK4Osj
	 UYjETz3IGEAVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EEECC4F1FB;
	Wed,  2 Dec 2026 03:15:54 +0000 (UTC)
From: Felix Huang via B4 Relay <devnull+akafelixab.gmail.com@kernel.org>
Subject: [PATCH 0/2] kfifo: extend KUnit coverage
Date: Tue, 01 Dec 2026 22:17:20 -0500
Message-Id: <20261201-kfifo-kunit-tests-v1-0-8d2a4ff45ad4@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB1IUiymVxEXJk50FKJkYimId
 29ql2/x/wlCiUngVZ2Q6M3CWyzQdQV+HuJEyGMxGGWe2iiNa+Cw4XpEzphJsqB14+DMwzW29VC
 6PVHgz/3s+r/lcAv5/BvBdX0BKvBRHHUAAAA=
X-Change-ID: 20261201-kfifo-kunit-tests-9bdab23b598c
To: linux-kernel@vger.kernel.org, Felix Huang <akafelixab@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796181444; l=791;
 i=akafelixab@gmail.com; s=20261128; h=from:subject:message-id;
 bh=P63doeWZju/3/lmSFPXs74NeVtri1kr/Pb4fvs72sBA=;
 b=HgkEspBttbsgjejq9P4yAARBc+g0LKLWPStyfujHdRXw8PHvKz1sc0j7nT9PDoYEgKF2jFS+F
 8nzdw/mTlTCDJFmWimwCOCZi+WsI+dpIx3KjqQJgZ6XVWy36XL98ipV
X-Developer-Key: i=akafelixab@gmail.com; a=ed25519;
 pk=Axl3BM1UWa+m0/AWcEhRIdIk/WY9FnY4wZkyQn64uVY=
X-Endpoint-Received: by B4 Relay for akafelixab@gmail.com/20261128 with
 auth_id=1670
X-Original-From: Felix Huang <akafelixab@gmail.com>
Reply-To: akafelixab@gmail.com

The first patch cleans up the existing kfifo KUnit tests without
changing their behavior.

The second patch checks that kfifo_avail() reports the expected free
space before and after a write and after a reset. It also checks that
a full FIFO rejects a write and accepts one after an element is read.

Signed-off-by: Felix Huang <akafelixab@gmail.com>
---
Felix Huang (2):
      kfifo: clean up KUnit test style
      kfifo: add tests for kfifo_avail and full-FIFO behavior

 lib/tests/kfifo_kunit.c | 97 ++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 76 insertions(+), 21 deletions(-)
---
base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
change-id: 20261201-kfifo-kunit-tests-9bdab23b598c

Best regards,
--  
Felix Huang <akafelixab@gmail.com>


