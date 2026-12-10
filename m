Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796912870;
	b=TDq8r67jOng9FbWLrpHzXWz1SxZDa/zRI3+SR5NXGQySGF+zFOZ6267RtmZsNtSVjf+g
	 4ceFTuyRJGwCmgX7khlfSvVt0gTppLfICakLQTQzK7xVJyU/DdYyoK2O7EPxByWjwAPci
	 xm2X7tyO6ToNMnkoOLJkeBIjIz0McnNndR70r+Ot4mCOkERkV1l7uVgOOsTB3GsmCZmEk
	 532rY+p7ZRonYbuYj7Sc9bDlXEdAdajBy5oWEoDCnL17ypZHu/mvV4H4bjh0i3ANTYFAb
	 YcBGFi9CxhtYCK4RBbMLa6IkizTvMrnT/yCTh4VRlF7SgyHPgYnWbRgQ4mH1FkyVnDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912870;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=eiNOZlqTmyMut7zBaCzcce+QzGsEgxpTAbkBDmhVWbs=;
	b=CIt8Jy2hK7lv59K/mA2LHV9VnCo1AQbVCtazcKejeV2aRly0/z/UP3dkbEQMq+TJgMsv
	 IErXDJKKR6T/Ez60GxkYjwNpPomHJrIZLWJPY0N08IfXTN2fix4EpWHdta5qRh8lb9wul
	 EzhlEv7j3Ta5n4wIVcVrjStKe3/skpP14BJAZNdj364/nZDQWS1Nbsb1hen0Aq882qW97
	 L2igPjEw1bI4Tyq+yX0l9Aii/v8sGNuCucjRH2fpwLZlNx0QvuRug6BlA3NZqAkvccIy2
	 znlGkkjxJBZYczjMN9BiYlze/ixXAV3F2Ayua+tgaKr3foO9kpFP1ns/GqTPlISb8Rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqdyeU6Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2294B606A31D;
	Thu, 10 Dec 2026 14:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqdyeU6Y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912869;
	b=jC2s+HQtMOPDwttXVXpxXVrPIGfkUZh1x1fZoMLgwNOmlSy2bEaMiEpBN95Am/73T1rV
	 6HDRr/CJ6uQGELFm6rFk+UTioHfqWoB9WvIW5A6g04HkxQH/xfg7PtYbQCDGCfiR6R7zJ
	 CEFJWvSNxhkXYJqCr2yH2X4MIZ2NZTlrrep5zFx465FWZVo2EXTDjHd8nDzriTTTUv9MP
	 UONHsEehaH26hwONGEd8GN/id6WSOvh/gO2FlPiXYrL1AixIWjS8qsNJI9xZLuZkhPmNd
	 KmH2DsKNVOxb+DHvl5UMGsNenx3Z+Vv1N6VTc9WJ4PLD0b+1sh6u/5crFKXvu0B4srw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912869;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=eiNOZlqTmyMut7zBaCzcce+QzGsEgxpTAbkBDmhVWbs=;
	b=PLHjZnGrjyyQzf/AYD5ClvWvE/s/+DINfkpPRPr/rXRXKC633W66Xex0dgYttsla2PP1
	 qeVyLFzJAzGaCuWXJ38BnUIJDFHuZv8nrxmG2BlE4+IRZE63MwTlAquc3KOWRWqm4lQWX
	 OlK376oVIYBayD5D3TScWR9RsHbxw6rl5ys6Utr+slt7vuJS3aQ+turZ55j7KSa4rodiP
	 eTKfXbhHsBzi70DtpbqDhHHArtGMpVyQU9mv8A+1wwvl5EEMXpYhwNENxBIJaud1708v9
	 vTryZ/tjICGnOYuEtkC0wyzuLK0r9pCquSWwCXMgD1wyT4WHnQ+SNXIhPkSrtcU02lg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E99A51F00936;
	Thu, 10 Dec 2026 14:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912869;
	bh=eiNOZlqTmyMut7zBaCzcce+QzGsEgxpTAbkBDmhVWbs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hqdyeU6YtiGXjCAQVBwOIUJVkE1tfCcJxjF6obMIcGUla1H9BN1jyG1loNDPoJT44
	 JWn858fa606A4ica42Iv7bWbew1A8qnqvWxQR6U5grJwD6WBvXrnqZxQs32XK3pXx/
	 fMFdbup7N158ftIro4P+ZqNAUq9jBstcyWr3wr37PR/RYdyfZJYA62JUqD9WwsszdT
	 xKAw+Us/T/fDmFPm2ZaccChKvNXbxedA3giyE+94G4OQYmCzL4ERIFPMhzwRGAQNck
	 BUSbq499PA5uIkQjeQjJwKMTMPtzqrNkUxuTqW1Wm1IZFIkXkraSk9/iTbzMfvcNj+
	 06Ea+QLdeQqEg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 75ACD520E9;
	Thu, 10 Dec 2026 14:27:48 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 14:27:47 +0000
Subject: [PATCH 1/4] clocksource/drivers/sh_cmt: Disable runtime PM on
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
Message-Id: <20261210-sh-timers-v1-1-b3725a0b28cd@gmail.com>
References: <20261210-sh-timers-v1-0-b3725a0b28cd@gmail.com>
In-Reply-To: <20261210-sh-timers-v1-0-b3725a0b28cd@gmail.com>
To: daniel.lezcano@kernel.org, tglx@kernel.org
Cc: niklas.soderlund+renesas@ragnatech.se, linux-kernel@vger.kernel.org, 
 damm@opensource.se, linux-renesas-soc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912867; l=1895;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=V1A7f4dnaKfEO9y3m/VLZHfp9JYg6wh6OExyS6im8Os=;
 b=Pp2CeD6HHYhLXHLQMV/eBXhRaHxwtO7fn0tEKhXDmTBfvr4b4arsxuf8lVARTUxOpfBuF1fhy
 yYxoTuUhDDJCCfpmSDOy25K3cMQ0BAjmg5kVnsx5Yeofk7T90nTEt+G
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

sh_cmt_probe() enables runtime PM for non-early devices at the start:

	pm_runtime_set_active(&pdev->dev);
	pm_runtime_enable(&pdev->dev);

If the kzalloc() or sh_cmt_setup() fails, probe returns without calling
pm_runtime_disable(). When probe runs again, for example after
-EPROBE_DEFER from clk_get(), pm_runtime_set_active() fails with -EAGAIN
because runtime PM is still enabled, and pm_runtime_enable() warns about
an unbalanced enable.

Disable runtime PM on these error paths. Early platform devices never
enabled it, so skip them like the enable path does.

Found with a static analysis tool and checked by hand.

Fixes: bad813831e29 ("sh: CMT: Basic runtime PM support")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 drivers/clocksource/sh_cmt.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/clocksource/sh_cmt.c b/drivers/clocksource/sh_cmt.c
index 7977507f6ce3..b0e085f84ce5 100644
--- a/drivers/clocksource/sh_cmt.c
+++ b/drivers/clocksource/sh_cmt.c
@@ -1139,14 +1139,16 @@ static int sh_cmt_probe(struct platform_device *pdev)
 	}
 
 	cmt = kzalloc_obj(*cmt);
-	if (cmt == NULL)
-		return -ENOMEM;
+	if (!cmt) {
+		ret = -ENOMEM;
+		goto err_pm_disable;
+	}
 
 	ret = sh_cmt_setup(cmt, pdev);
 	if (ret) {
 		kfree(cmt);
 		pm_runtime_idle(&pdev->dev);
-		return ret;
+		goto err_pm_disable;
 	}
 	if (is_sh_early_platform_device(pdev))
 		return 0;
@@ -1156,6 +1158,11 @@ static int sh_cmt_probe(struct platform_device *pdev)
 		pm_runtime_irq_safe(&pdev->dev);
 
 	return 0;
+
+err_pm_disable:
+	if (!is_sh_early_platform_device(pdev))
+		pm_runtime_disable(&pdev->dev);
+	return ret;
 }
 
 static struct platform_driver sh_cmt_device_driver = {

-- 
2.34.1


