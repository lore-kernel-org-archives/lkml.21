Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797005587;
	b=aWw17yUVZrk+7bro4gppqNho45xmkx5RMzI+VYLhBO0Ybpj5X6Wf2WNHyboJK4Sv1IkS
	 VmKqUVampp51OSzsbxIyT/eyx2vI4oinv/JsqEd0LF+M5nNlbhfrzdtonlJPkgP34+1gS
	 mxmV20mu7W1LfmQVDsqLIDI+kdJQHLLkdcug9M43uL0eoiYPQUhhnoMczZcSzYnmoWpCt
	 2w+3OY9pZNLsG3DEP4+/E4uuDRGtzRcx7vhKyUqpTHOkefjTmDH7qwVQp+GJVEWUybuRD
	 FxBx3MTx6y5BDSqU15y8MvyXc4qSnyiiscrjUcM7Jh6KOGFD9tgLEp6tRCRofY1uNJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005587;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1gGy4aFq3ADyMfuO6fR9yGvHc85A8XxSCnmBfn0DzkQ=;
	b=gtv/HIiPkc9XF1KNu38Nhwta6ohN0FlZQ0Acl5XQ3M/LeCcDNNOLhymK7Jpxr6k6683i
	 coqyRBDlneIr5kn/aiMnQo0m48I1smnFcV6oxA3rLrzJRPcmowaPHgl04I3aI0OHUA9vr
	 wtilC2Q+3KA6tm6bPG6ifxeXY4+SlxoRh1BXRvDE4X6fzFRqhFhzifyIhjtho5TnOfTPE
	 QrHU6NOfvaw/BF4vp7rQWX1gh5qBhg8ojfeQcfpCkIzHfszHZ0d3bhOUpGurXbpo5VNc+
	 3irCqzYH5HHFeo3ulTPd5yQi2eJDzW75RKIDApPwcs4gJB8ZX361fM+3cmZyAlpU+5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5BOn7e7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBAB606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5BOn7e7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797005587;
	b=W18bzU7rTlwAxSE/Xc+Qc2QqYahiU2/4K23jHWbRDRnD/mC2N4TcMTEh7NFZyoZ1jHTb
	 gfe/AQrJD927p1JlCUIowU6kOBsdOM9ZrHmMqFWH05CCi23CVTYSp/pHW1v5wLpAaPtuq
	 5XkitEGIVSCTbr5HTFVo6SIbUWXbd9L212RITO8Ta9OCl7zJ/Z0YAaSSWgWFXGqU2fO0U
	 fCN34tHpIjiamfTkoOAEnDrRKgdRSCrLwEnvk1LUcRvYkxaPLxrp20VazpglFbZRdvxgV
	 XZFh6BSFf1m7Ykq9jEdRcudtc1NKC7Q4b0obrfHkeIvIozGNyOKqlG2gPxLmJGZUYCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797005587;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1gGy4aFq3ADyMfuO6fR9yGvHc85A8XxSCnmBfn0DzkQ=;
	b=r7BLAt+dSkhU3CpOuPhvf/3mJWvs3hRRaOiHSOpoNkupHxkzQZU3+K7xMSgrhCX7q+k4
	 gPNkV6t2EVq3+HL10yEofmuBFNWsSEp9NZv+ALDzQvmWimoF5IVCb5KexN7GgEGeyx5zS
	 9MCHqLI3HkaEKvWfJaCd59hmUFmWEB7TdM+JXi0lNCJascYHzrKWHhaN+r2T9yuWmLPlN
	 8C/yho7NwfzAR/M57JpxCbU/32CbxoxYxN2dYUvpCG1WZ6c/U1HStwkUMiFH7ZOw70omz
	 RYFic/pixCBtUXZXr6Cg5XMiSnAsKfDKOGxMktPKNRPEp60Tad5iQ3jsA92iYYmFukA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E04BF1F01565;
	Fri, 11 Dec 2026 16:13:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005587;
	bh=1gGy4aFq3ADyMfuO6fR9yGvHc85A8XxSCnmBfn0DzkQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=D5BOn7e77e1AJXp3axyOFNBuySCioisFR3hLqhLXsskglFz+bYANrYkCvI0RnADrq
	 KWRElo+P+F/45hAH8jVaGaWEUXG8zcCbf53zurEvRzqclMzkTZTiOA7t0/PHW7N0Qa
	 9qxN8+Cmjj6E4nK7QZYO2xLgfNmPvk2RXoTScGAMTyheF134lyFDwSdP1hGPVOMMTY
	 7kNWYMYubTHTirIRNl3jxv48DEq4ah9LgdVzObPDmgHqTcBvUl+qel4NCwRseQTjWV
	 w2+PhM7NY6s24SoNv3kPNyHTAaWJApYsN0v/v9WOkeBI2tna2KeMFFGDMC8ms+NpEs
	 3bfHUMU3Es9ow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3984E528EC;
	Fri, 11 Dec 2026 16:13:06 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 16:13:05 +0000
Subject: [PATCH] clocksource/drivers/timer-ti-dm: Put clock on init_clock()
 error paths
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
Message-Id: <20261211-ti-dm-systimer-v1-1-d5ecec474616@gmail.com>
X-B4-Tracking: v=1; b=H4sIABAhHGsC/yXMwQoCIRCA4VdZ5tyASgT2KtFhdxxrAi0cdynEd
 8+243f4/wbKRVjhPDUovInKMw/YwwR0n/ONUcIwOONO1lmLVTAk1I9WSVyQfJgN+SUeHcGIXoW
 jvPfh5fq3rsuDqf4u0PsXJxv/jHIAAAA=
X-Change-ID: 20261211-ti-dm-systimer-c9da0c9bf42c
To: daniel.lezcano@kernel.org, tglx@kernel.org
Cc: linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797005585; l=1326;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=DL3KPfFDOs21BOqEHcMV8+eJMnRj//iEJrYhzFd5lmk=;
 b=WF8Pg7wbAM85nR1gcWOI3euKgpJ3nlq8K+gOsFwawFxPJZ7syo42FyGssPTJX4sf0P/5CQQu1
 SgwIf+XWE9ZB7fTPXxihPti3A+B3e/Q6qx2RFIgufQI5r24JIgnlNzP
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

dmtimer_systimer_init_clock() gets the clock with of_clk_get_by_name().
If clk_prepare_enable() fails, or if the clock rate is 0, the function
returns an error but keeps the clock reference.

Call clk_put() on both error paths.

Found with a static analysis tool and checked by hand.

Fixes: 52762fbd1c47 ("clocksource/drivers/timer-ti-dm: Add clockevent and clocksource support")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on arm (W=1). I don't have the hardware.
---
 drivers/clocksource/timer-ti-dm-systimer.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-ti-dm-systimer.c b/drivers/clocksource/timer-ti-dm-systimer.c
index 3804c1234522..df8b6ac463dc 100644
--- a/drivers/clocksource/timer-ti-dm-systimer.c
+++ b/drivers/clocksource/timer-ti-dm-systimer.c
@@ -339,12 +339,15 @@ static int __init dmtimer_systimer_init_clock(struct dmtimer_systimer *t,
 		return PTR_ERR(clock);
 
 	error = clk_prepare_enable(clock);
-	if (error)
+	if (error) {
+		clk_put(clock);
 		return error;
+	}
 
 	r = clk_get_rate(clock);
 	if (!r) {
 		clk_disable_unprepare(clock);
+		clk_put(clock);
 		return -ENODEV;
 	}
 




