Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796912870;
	b=XxsyFjWCGm8J1iwLgE/NCLqOBWp/O/O5pyONibWCt7OMDeoxX4zwtjxGdnTAQt1xSJom
	 A0wEctYBMpRrSy4pqwFZVFzUZdr5glwHE2YElZbfm4BX+sc7ZeNcyi7LQtffb3i7+Mvkc
	 E2Fipm120T94OTvr3yEIOf75Gcpj5wN+NFcVJ+V8giwYvtMuS68TmKbUTUlaHJzUi7nsX
	 9WcjwP9Bf5a007/jemxvTYNjXp3d12tRAtMf0KVsc67Fd5s8cqMsdWDDyV3jf2FzzScuT
	 w6O+tBlUzMdnHVpBsV7oRnrzU/iIwYcfvm8f/aVuDRNKbUxc+0n4YmgqrMawrb4SqEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912870;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=opREmS08MKWDt++ENqeBSGTT+ZTU6IqKmfV7scLgeXc=;
	b=bfnCKi0kWy/8cSLLVzCUv/RV/sQEzCWi0vesaCuAkS966/oPO9DeoYnCq5W1th0e29yW
	 ua0v2T32SDCsnOFMHc97X/9xuNrPwgdlf5xuGBP7vm8n/DzkMgCCawoHQtnw+Ty5C210G
	 /N/UXNFMLo/nAfN6OP2UkIqu5IXXFcnKT4okLcAajjMMbYqlGI78ZmOC2NwtCSaQste0f
	 DfaoCDLIHgwxcUrTBpypHl6LAY42/6e81tMzeD4lGmRn/BPEFNQmCJpErAkBWmkN3dRSJ
	 O6Sq35LrKpMeDWJIbPv77uftDyxm70Wl0YXTFepXvCgFjMB4W4XJsftvXCpXaKeHbsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvHCuAUU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3850D606A329;
	Thu, 10 Dec 2026 14:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvHCuAUU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912870;
	b=axpQcHqdYjlZpyxw9pgN7XeVnXQasPAuWKSiiBHskfLEKknoLS5DW4IyoWGJfDTAJKtJ
	 pSCpqenFV0BYbXksomL3CbICwdt9rZEhYev1SF1kq71LXbXhR6U4zz8npIb/Te0LYtoIK
	 Ibo1BlL+tlZAWrtG5LhDu9tl2d8RhuwnVbUIr2a6YvWhRHw27gi6M6qQApWKBxi1BbtHU
	 poXwQrRXh/9Nv4D44KLsZOwOnbyFG3+m6A+MadMxR3oYXnUoAxDDGIRLb+J6eWLRnpbvC
	 2G0ecwMGpRx7bbHO3RPlIdEvwlN7RjsNeWt04XlmDwCvErt4rhFUSdleEC8G7kaf2Ig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912870;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=opREmS08MKWDt++ENqeBSGTT+ZTU6IqKmfV7scLgeXc=;
	b=PR2OMcWDu15GlmC5sYr7lcTs8PCOLdiCKC/dWOEiUeh6D3EZhKjCC9nH4fwqeMlhkLZ5
	 +brOrlYmXF/XBGxl1B3X67Q7IIpa1kPETTyPGqjnrz0gwMuyX4JoVqpbTUUgSF6LG63So
	 p+2yBMCLbLWk7zwZTqqXAbvm0pn520uEnTHe5YnEg9YFSWqDaCxXKRzvcvjU0NUqqhQTi
	 uG/dGg/X+FV4DSbJOuceGiEcyOPZCpWGM9Up1+rN/hq2WQJZK4wpYAtmnGeN16ZyIN0m8
	 pGeJzSKlgizY+6FbbL0cB7UrMq853Ej+xPltCs8vVr3fWAg5gAIWDMtBK7p+KUtDj2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 821F51F00A07;
	Thu, 10 Dec 2026 14:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912870;
	bh=opREmS08MKWDt++ENqeBSGTT+ZTU6IqKmfV7scLgeXc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YvHCuAUUp8ceCu4zEdZ4fKeW5S2dh0qfMDEqu2kvIblfrbA1jsBlm1TrgXqUd8ihk
	 aJkUb1LkGUpngHGyL1SRnONQkGRhPe2ULmteymGiGHPSaJj8JSrXOQlEAaLUb2kF98
	 X9J2yjS6KzShSCzxuiwhQ0Lfn2xfp42rOq2d7DSnp8TQVenTEEOcYSPzT9WPnZ56cT
	 UB2cxFfb+vSEVoXTvblCGd13zN8cCDEj9HGXl5ozCRuOeDrlBAM+izfbNSRPjo0puN
	 kpFubUlNzxB0zRIyoMuCpZTCbtrEuY17V8iVxmHSabWOFQeSI27nKGxE8IGIuDF9Tf
	 7j6nlG+1cM/oQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0CF54520F0;
	Thu, 10 Dec 2026 14:27:49 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 14:27:50 +0000
Subject: [PATCH 4/4] clocksource/drivers/sh_tmu: Disable clock on
 sh_tmu_setup() error paths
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
Message-Id: <20261210-sh-timers-v1-4-b3725a0b28cd@gmail.com>
References: <20261210-sh-timers-v1-0-b3725a0b28cd@gmail.com>
In-Reply-To: <20261210-sh-timers-v1-0-b3725a0b28cd@gmail.com>
To: daniel.lezcano@kernel.org, tglx@kernel.org
Cc: niklas.soderlund+renesas@ragnatech.se, linux-kernel@vger.kernel.org, 
 damm@opensource.se, linux-renesas-soc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912867; l=1642;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=25y5n8xn1LArP728t9Ve0Oz952Qc/fNRSw2MyNiqQtg=;
 b=FH9fbdFTTL3wzHETOqp+rflANfspn1fv6T40fVg0pEHc5JE4dh6hCwg1sbqgqhItkaziLApj9
 4oL/RcBAvPSBYKIY3HViLU4i61mHh5MCmOgKxZD7t0W+aByliAAcc+e
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

Since commit b1278972b08e ("clocksource/drivers/sh_tmu: Always leave
device running after probe"), sh_tmu_setup() keeps the clock enabled
after reading the rate. The error paths after that point were not
updated. They jump to err_clk_unprepare, which unprepares the clock
while it is still enabled, so the enable count leaks.

Add an err_clk_disable label, like sh_cmt_setup() has, and use it for
the map failure and from err_unmap.

Found with a static analysis tool and checked by hand.

Fixes: b1278972b08e ("clocksource/drivers/sh_tmu: Always leave device running after probe")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 drivers/clocksource/sh_tmu.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/sh_tmu.c b/drivers/clocksource/sh_tmu.c
index 763d42b6ffe7..049533b2ea03 100644
--- a/drivers/clocksource/sh_tmu.c
+++ b/drivers/clocksource/sh_tmu.c
@@ -542,7 +542,7 @@ static int sh_tmu_setup(struct sh_tmu_device *tmu, struct platform_device *pdev)
 	ret = sh_tmu_map_memory(tmu);
 	if (ret < 0) {
 		dev_err(&tmu->pdev->dev, "failed to remap I/O memory\n");
-		goto err_clk_unprepare;
+		goto err_clk_disable;
 	}
 
 	/* Allocate and setup the channels. */
@@ -570,6 +570,8 @@ static int sh_tmu_setup(struct sh_tmu_device *tmu, struct platform_device *pdev)
 err_unmap:
 	kfree(tmu->channels);
 	iounmap(tmu->mapbase);
+err_clk_disable:
+	clk_disable(tmu->clk);
 err_clk_unprepare:
 	clk_unprepare(tmu->clk);
 err_clk_put:

-- 
2.34.1


