Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796912870;
	b=rArjqBgiDIMJVOKNxDwHimrC/YjxPG34tCgQiyTMFkiShreG0cc4yPfd9eLdYBn1BneT
	 jBapb5ADDHr0sHBTdviuO75I/bBCOlfNesjBbeb6oCRfiD4BzlMxUwKDUizGoUiP/xJRp
	 A3Be+n6bDM/Zrd+KXE+PWlQN8EzTBvblQVlZ1+JBNrQqPrtqkXan9KGplFv9NUrbOMvVQ
	 q73/oBxyMpkWBwCjRjjEqrnB68hLMMHMSeb3Tvv5IMD9vX9zr3InnTs010FSIVX5I/zBF
	 J7MghQK23c/cB/4MQxS6VrB3tuYeSmMfLfo2+S2ESt8sYZznwThOfjP8V4lvQfZJx+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912870;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=nl186xigEz6tTP+pOMTmj75VRvO89Yu/4UBv6+QBmF4=;
	b=clTojL9z+5bjchdaG2juRAHW/zNfkZEQkQeHxphmbzn273IPigQvc4V8e2ESFvU8cTYK
	 sq+fj9QOFz6pJpaKCfNHDHxmyNb/Fc439TUXCKnGQ1idJ9b9XlJ+hEzxZTs8k/gEc6EEV
	 PPoQDl3YREM+RaAHVXT2fLbgDKEXLDjbAhu0OWFdKfhiWOs1FYCFAf+42orE6twxT/PrS
	 4sU7Y/oZeUUFNakvin4aWuqFLypi7eZ38mNd2cszRiT8vohTE7c60YGZr87SIZiwSujM7
	 9Qb97ubUWtV9UyYXdogJWWjnOG0lBCt8jaEDPw4MCm4wfd5gmdIF+XHttMMc6eA8jBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZ+VBd2p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1D3606A327;
	Thu, 10 Dec 2026 14:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZ+VBd2p
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912869;
	b=jxT1QGv4uvcIkbT7CdZCzkFV0o1FUFMAOYeJKVe0DuUG2SzpsLszPf1Yi2KVl3uVIZ5l
	 +mBHzYEYTBTcGQwur4JbjRY2DIpT296nqPP8XPH4f3v+Pr+c+gs8u8NdhQTxMaEpGt/Zl
	 eEyxWOlKlEzmo9JHQuDqDdIgJx8yW/1z1xHFPAfC06rdeMhw6sYM/hY6+oxRgqhVNLzJS
	 Y8VgAiAEdkpbNFa1r2KiqjgoywXreGmkneaeHH1juAM+rXrRVaKVAar3mCv/Jr1ijn/v6
	 TDAezbF1+YmQ6r09TdnfjNNZXlaLHC7aIW0L+QS/KEqwQAE8wW2LgXxl6YIOtwll8xQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912869;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nl186xigEz6tTP+pOMTmj75VRvO89Yu/4UBv6+QBmF4=;
	b=Zp/nXeiDMdnr6jX5Bn92G11kXyfYIOSMzUoJoYEpU6JY7Ku9NUo6Ba2skIjXvMQYt9Ni
	 IS0DTadRL3eeRzSuuPHkBY7icB/mpTyw8ckNTJurDoe+CXkerLue5wK/2Rnw4YycKNIs4
	 9Oyi8uQzfj6tqDHuYtswAlTgKwNWTOCKSV3WnJIIIK3acqyV3WsnJ9xGVMH0V7GAnSuip
	 ZAyLrhctAr6ULrzvI1PPwaYEhS6EA+ybbDBTTbKswkoEvgRdBE0kVAjuFksc58j7e3tz0
	 zY8YRFbVlqPE4Ho+puGE/Rcqt//zi4jbaZa7phEPanJB3wKmf7RWPYXnAL76WGfkSwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 529B11F00A06;
	Thu, 10 Dec 2026 14:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912869;
	bh=nl186xigEz6tTP+pOMTmj75VRvO89Yu/4UBv6+QBmF4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mZ+VBd2pMfp1nuTDXodWrhLhkvmo/tOp2jNQQi1j7ChUMgbutvoT1KD95LVFIhMPj
	 4/BFKZ2X/ZuKJBOnBwrNuALGBq/bClsnsbxMcP/yoQ+8bZN82q8BD8SUT9uwDx55Tw
	 c/pOGrCKLENLbo3VBngv9+IBG3p5oJJLBU9MDcFVrqoHoVfH3ge9C0XvjO0kaugnKm
	 uyy08Wp0wRuCeLws77xmOuKHJucI4EuYp+V2yQXE6KNSQnJ4LWdrVModdM95Wz5ni2
	 qsrkJY+kEmeaqeWrW77bneszSzZosX2CJHp0b6kqLbOSEXI+WqIkmrapbXR5Cs+isy
	 LoQ/vGIp/Mnfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D212D520ED;
	Thu, 10 Dec 2026 14:27:48 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 14:27:49 +0000
Subject: [PATCH 3/4] clocksource/drivers/sh_tmu: Disable runtime PM on
 probe failure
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
Message-Id: <20261210-sh-timers-v1-3-b3725a0b28cd@gmail.com>
References: <20261210-sh-timers-v1-0-b3725a0b28cd@gmail.com>
In-Reply-To: <20261210-sh-timers-v1-0-b3725a0b28cd@gmail.com>
To: daniel.lezcano@kernel.org, tglx@kernel.org
Cc: niklas.soderlund+renesas@ragnatech.se, linux-kernel@vger.kernel.org, 
 damm@opensource.se, linux-renesas-soc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912867; l=1886;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=tntXFSgI84dS2BF6AppJnqbdz5KLkRpBRnc4bQUhC/Y=;
 b=J0zJ1Db3maz7E9rNhgUBlijXyGcTAnic73HgWpDuzmKDbkna+syMP/L43FS64d5hOMcxTxj0x
 5zyW0Pqe67CADCvuOzL8ugVFUHQXguTmhB3ACASxIWJ77ircnQtFvjd
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

sh_tmu_probe() enables runtime PM for non-early devices at the start:

	pm_runtime_set_active(&pdev->dev);
	pm_runtime_enable(&pdev->dev);

If the kzalloc() or sh_tmu_setup() fails, probe returns without calling
pm_runtime_disable(). When probe runs again, for example after
-EPROBE_DEFER from clk_get(), pm_runtime_set_active() fails with -EAGAIN
because runtime PM is still enabled, and pm_runtime_enable() warns about
an unbalanced enable.

Disable runtime PM on these error paths. Early platform devices never
enabled it, so skip them like the enable path does.

Found with a static analysis tool and checked by hand.

Fixes: 61a53bfaa116 ("sh: TMU: Basic runtime PM support")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 drivers/clocksource/sh_tmu.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/clocksource/sh_tmu.c b/drivers/clocksource/sh_tmu.c
index 8b3cfa6727bd..763d42b6ffe7 100644
--- a/drivers/clocksource/sh_tmu.c
+++ b/drivers/clocksource/sh_tmu.c
@@ -593,14 +593,16 @@ static int sh_tmu_probe(struct platform_device *pdev)
 	}
 
 	tmu = kzalloc_obj(*tmu);
-	if (tmu == NULL)
-		return -ENOMEM;
+	if (!tmu) {
+		ret = -ENOMEM;
+		goto err_pm_disable;
+	}
 
 	ret = sh_tmu_setup(tmu, pdev);
 	if (ret) {
 		kfree(tmu);
 		pm_runtime_idle(&pdev->dev);
-		return ret;
+		goto err_pm_disable;
 	}
 
 	if (is_sh_early_platform_device(pdev))
@@ -611,6 +613,11 @@ static int sh_tmu_probe(struct platform_device *pdev)
 		pm_runtime_irq_safe(&pdev->dev);
 
 	return 0;
+
+err_pm_disable:
+	if (!is_sh_early_platform_device(pdev))
+		pm_runtime_disable(&pdev->dev);
+	return ret;
 }
 
 static const struct platform_device_id sh_tmu_id_table[] = {

-- 
2.34.1


