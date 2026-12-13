Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797159951;
	b=gFioADJnkCH2Ha6oNSMdripT+ap00nmxdxXIHuV7tp4tcCWP9hB9vUDOPnpEg689Bwfb
	 j24ps0IFq0hifatt8B8PVQvX7beyxs55CkuVZxi3Pa2ZcQSsnSu2pAgdKGjNV9I87J9sJ
	 c8WBLWQ9sNSvLnZWHiUh/JWjaSINMHCWJnh2vLGmfNa5SLfU3UGK8TFfhAkAwj/odsOns
	 1T2+WL1IoktaFQAU/Irv5K9tAG2epbZUisBbidDEnQvyXeIcksukf7V/td0pxbZl3XXdO
	 bfIvpQzoofbrWyufzTapIsw35ojw1sDUfTC1kYAVrKJzFhTnR/tY7uRj1FBHRY3DTCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159951;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7fxrYjBAiWI2vSrTIBfjU23iavNkXRkqbjTpAjj6z6A=;
	b=3P4+tNc/8/Vi5CH4aBKaZVMs7T5LhgYSw4ehoQ8cRArw4gRBxte3NYL9Q9K29GiNL2zO
	 FQfqLCa0oYL6wvOF2xKVBDSoV11URPFVgn1Q0CiStvFeas5m76ZzC4ypEgU1qQbhgz4hU
	 CgwwfulOO0xuw/aziB0mdrkUHTPWUb4PleMJAtpkUGDXL4FfPKQyGMyIIfrkS2EczQdPb
	 coBZU9pZO47WuJrNaTexf3YjHsXEJZloNZ8w6LpLeyWQT6HhHlWkoMDmKTQSWC1FoM5a8
	 aBqzAdFCKonrxPjuB2Efcfx/IKs+qjYD2UmmqAl9gpma5cUijDfGuk6h6KluabVHuJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWp2OKfe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A6E606A31D;
	Sun, 13 Dec 2026 11:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWp2OKfe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797159951;
	b=pl7f1lvGp9CcZha/60AXm+4ItOFv/l0k49WePDv//x3iTNpVcFbv+S4LS9dhMLhU6PH6
	 HKRxOoMPnM1OG3N3jv+XfLbnXrZSYOBLabCKtJWti3m3FzjrIG/S2wqRRzjz1a78rg8R+
	 ZP6ubJhvxhEUZiM1AvKFJ7IctKOPbkrjSyYi5YQawf3zvyYhnmSSkQS6fXtfvrb00mWym
	 yE5FAfuSea/vaCDRABI4Ux8PcS3S9XDw4ndeQBUAk19BNhEIwGBdzaaYztBCPu5tBFSQ/
	 LtbVFNtFYnx7i+N/hbHjFDPDzz60sP42o4mv7ffnrRN39kCwgyZ1AMbvnGvAhvjX8mw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797159951;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7fxrYjBAiWI2vSrTIBfjU23iavNkXRkqbjTpAjj6z6A=;
	b=UWrbUqeLfSTeviAWDr/v8VaeXYA5YFPh/BlUfcmlyAR3LO/VEAI3e4KX3txt7aTTRxhP
	 kn6gYjEv1nEoQGBSoNM/7Hj3k0XC6N56o+DlEzzs1bFwDYmlZZOA0AanNnBVVyssdONsG
	 azQGE5O8UhmAOdB9js9mJnC59l0JnWa32W+ILxnNEPD2fL5euQ1NPPa9+1GzFZsBdH+cL
	 OwvIsqYakNm6AKuYcHEf04mXAFMDSdsGSpoZL+PLyPsTbqIJfQW8KFy0cz8NAEVez4KGr
	 tg6aPtbDpbQ+6rW8dxyqHfvNzvuo7+RQD2TLwQjdGePU1c0T12b8PmMpg7X8kl1pb8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 967011F00936;
	Sun, 13 Dec 2026 11:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797159951;
	bh=7fxrYjBAiWI2vSrTIBfjU23iavNkXRkqbjTpAjj6z6A=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UWp2OKfeLdbDNKFrBpYXE9W07lFXc8tvmMrDRo/gzdy/37pAXMLRQb1Hn4GvYXgfm
	 mYiV9xfI7dLRnMQ2PkawyCtRC0dFXmXlaGczMP3U8gRZjqS4EFMMqRQD5D+2O/+/id
	 ePDQaXkWianA2VJGEG+3UazelaDHP9yoJDK4j8iijy3pOB3Jr9q9u+9GcVvRN4Tqk6
	 94PSDjCHxarOW5pA6nYyqbRyXN8bo2C+1eH14aRreI5vuWtlnyFqx/6pECx03+/4JH
	 fs21FV3Oji4pNTBFD7K0rJ1P4+U8GY/isLp+aUG9xxmiCsPResM/qYpXnWrzyaceMu
	 2mGA8pR1rOotQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E415152CBD;
	Sun, 13 Dec 2026 11:05:49 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 11:05:49 +0000
Subject: [PATCH] drm/msm/a6xx: Disable GMU runtime PM when the bind fails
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
Message-Id: <20261213-a6xx-gmu-rpm-v1-1-d855d445ac70@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAx8HmsC/yXMTQ5AMBBA4avIrE2iJYqriAU1GImftEiTxt0Vy
 2/xngdLhslCFXkwdLHlbQ0QcQR6ateRkPtgkInMhRQptrlzOC4nmn1B1VOZKdUVOikgJLuhgd2
 3q5vf9uxm0sf7gPt+AChgsxlwAAAA
X-Change-ID: 20261213-a6xx-gmu-rpm-7de9477b8c08
To: robin.clark@oss.qualcomm.com, lumag@kernel.org
Cc: marijn.suijten@somainline.org, linux-arm-msm@vger.kernel.org, 
 konradybcio@kernel.org, dri-devel@lists.freedesktop.org, airlied@gmail.com, 
 simona@ffwll.ch, akhilpo@oss.qualcomm.com, freedreno@lists.freedesktop.org, 
 jesszhan0024@gmail.com, elkin@google.com, abhinav.kumar@linux.dev, 
 sean@poorly.run, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797159948; l=2149;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=d92U0azmGur8nLd0P9JvOwq7UfZotelwJdtxOIgtRBY=;
 b=XN33M9FtJBsY0FJnR7P7QgcjrZPEkKIDqY/TKP23dbm0R8UkqcWN1MIT0n7nWBJw1yfynXNZZ
 KonkgRspWIUDa9SU+Tu2BUw4aYLLFwpslP+IFhstNPuDNG3CoecQUSb
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

a6xx_gmu_pdev_bind() calls pm_runtime_enable() first and then does work
that can fail, but none of its error paths call pm_runtime_disable().

Some of these failures are normal. For example, qmp_get() returns
-EPROBE_DEFER when the AOSS driver has not probed yet. Runtime PM is
then still enabled when the bind is tried again, and the second
pm_runtime_enable() prints "Unbalanced pm_runtime_enable!".

The component framework does not call the unbind callback for a
component whose bind failed, so nothing else undoes the enable. Disable
runtime PM on all error paths.

Found with a static analysis tool and checked by hand.

Fixes: 4b565ca5a2cb ("drm/msm: Add A6XX device support")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested only (arm64, W=1). I don't have the hardware.

a6xx_gmu_wrapper_pdev_bind() has the same problem. It is not changed
here because Elkin Cruz already sent a fix for it, under its old name
a6xx_gmu_wrapper_init():
https://lore.kernel.org/linux-arm-msm/20261120192446.2874087-1-elkin@google.com/
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..a846de4e61bb 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -2348,11 +2348,11 @@ static int a6xx_gmu_pdev_bind(struct a6xx_gpu *a6xx_gpu, struct device *dev)
 	/* Get the list of clocks */
 	ret = a6xx_gmu_clocks_probe(gmu);
 	if (ret)
-		return ret;
+		goto err_rpm;
 
 	ret = a6xx_gmu_memory_probe(adreno_gpu->base.dev, gmu);
 	if (ret)
-		return ret;
+		goto err_rpm;
 
 
 	/* A660 now requires handling "prealloc requests" in GMU firmware
@@ -2557,6 +2557,9 @@ static int a6xx_gmu_pdev_bind(struct a6xx_gpu *a6xx_gpu, struct device *dev)
 err_memory:
 	a6xx_gmu_memory_free(gmu);
 
+err_rpm:
+	pm_runtime_disable(gmu->dev);
+
 	return ret;
 }
 




