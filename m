Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796912870;
	b=G9qpiggPTdD8ukOl0uaSvvQ/5KRcVmnULyWTlIB6Y/QPXiDIRZ4naodr4y+gjr1x7tGD
	 l7T2HczpBcVrLaaUTwvH0M9pptgGalQI+Yoll8tO1QHhSmXmU/HHM8kZYFMCyQ9+79MQX
	 px5FCh25vNzUWgGBsuxcYZ1WJ6JHu0pztvvUCd9PTwHeZB+crX1BKG14nnXNMPX4YEdqJ
	 Oljag7xaMsZXTR72iBY1gdTfRGcPSAQJpyYmPxEFsupk3X7K5K+e1vTRPtEnQwI7zsnPW
	 rFmVX7/hgvbgfLB1ld7PVFdkC6WTFW7xmw4C0W4r35zK/RrO4ogdMwxyjOU3mcEsyhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912870;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=yY/En+sENWzMTlpGvVNvn+jGKdzCcK/SmT3rIQThR34=;
	b=NLVxBdk8X0eIyeheB9BE2+acIOpRY/fL+1usTmoLkYBXFpHRGHZwrIJxsFO0xvkhaX2S
	 +qpn+Lh2iC/Ml33QUntKlFUiahRG65fSmALzwZvlyaJYL32X3bWN5rpKVDNWMY8Qlpel1
	 JRO7dpX7NsYYERsfzPX3lB1OLDyCHxZ70beMaNKnbtng+A6K6Q2u2Y8NhCXkpzC/Gxkx0
	 q9C32EBk4ecKJLkQd73gYlkZVsXbpRM0WWnw960pIWEUW4JlpgUvWKWH34eeQ9jYDjr1E
	 RwYQzC5KHKSF3c4V2r7dGPqGmtJgJDG+r+vbD9LnqdlhhYGaAEeehSb2AC2SNxJTvhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G/l6aTfl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D19F606A325;
	Thu, 10 Dec 2026 14:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/l6aTfl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912869;
	b=TzKMyUZRq6kXnCLMSVXDtPS6V8Ubgm23lvf0C53CRadntvTMW3acF31pRSAJ6K3zkETX
	 7P8q5ncACZdHQSVY/RBxjhbSaF1lU/onlWWNZRlQR5k5PlnlqbI/YqZYlU8aEPPTVFo8e
	 iftC1NRzJu5APGawW0j4Ay+DNONjsMsKg/sAy5B3MvdxhDqJX48R0qzX1T7Tg5i10x5AS
	 eSxzqgqyrbBhbrFUlOsbb0EV4K3vitfWWX9qRwkEPRCKnr17KMvLCTlh5JspC9vXSyrOZ
	 b8zVJapmqorrSZaO/GRUgcLTzzGF+6pHmic6W26Dd43kdz5al8/61BsAbrOVtJph7Mg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912869;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=yY/En+sENWzMTlpGvVNvn+jGKdzCcK/SmT3rIQThR34=;
	b=DQQtsCTvlMqfueEDmFr4s+2zE/DmcRgngXY6/m1pl8ytYTAKy895V88FwL3fBMtSQGGI
	 mbhxOEPyaiAsI1CvJTNy8DHsmwShtt7hXslwlaqf8PfXMeAF49rhquotUtSGIjt551BGK
	 +FBMGm/4luos0TYoRPSHY8DQs0xCqevdBlwgAmmEyIfLdqxGG6s+ZXEN8pDzUzRIcipme
	 bXRWBV0peOlt0LXDhJWLD3Lrn+UVJ/6kptrj4qDFG3cg9lZWnNJjjxsxynMO5GVVXa9RD
	 nc7L4OFaK+ZkJwXsPeOxrKPqOa4gDCFe73y9hW3WrwhSgJbQO3NblZlDtBgwAG1G4gg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 239ED1F00A04;
	Thu, 10 Dec 2026 14:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912869;
	bh=yY/En+sENWzMTlpGvVNvn+jGKdzCcK/SmT3rIQThR34=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=G/l6aTflBlobeEx19WOkS8FWMec/hao1d3UbSoJCl8SzcCapr+dG9MK9O7btbsw8c
	 wg7QTr6dqM3xyznrq+z8J4M140fVUK4xvQtRWbW8NzLMrWS1YmP1RF5ebmJaAUi9pg
	 ieEb3rAsaNXz8PYZTCJISN0Tj0qSwm8GleVZkw3NJDi3vFtNDeT4pZlwgm3bfXdjqd
	 iUBb9LPIuyGq1PQxZSCPVWO5AxhH8QXqCAcau8X3YlEk19kuFRSDi0N2sSpmbFcqG0
	 uHd5mGNeA8CuAMCs3oABV8qx6JiO8jo6VG8ux4wRZqstvGwTuhRaJ62sDT80Wm6mkv
	 DVmEeZUjxbGow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A2EFB520E6;
	Thu, 10 Dec 2026 14:27:48 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 14:27:48 +0000
Subject: [PATCH 2/4] clocksource/drivers/sh_mtu2: Disable runtime PM on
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
Message-Id: <20261210-sh-timers-v1-2-b3725a0b28cd@gmail.com>
References: <20261210-sh-timers-v1-0-b3725a0b28cd@gmail.com>
In-Reply-To: <20261210-sh-timers-v1-0-b3725a0b28cd@gmail.com>
To: daniel.lezcano@kernel.org, tglx@kernel.org
Cc: niklas.soderlund+renesas@ragnatech.se, linux-kernel@vger.kernel.org, 
 damm@opensource.se, linux-renesas-soc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912867; l=1905;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=oY0W099CFkq19n5GtZwBopccPoMnqCAfht1tudr9m34=;
 b=GZJiIetdSA1lBHINNY359Jj2TUCs33NOzdHOIINyBLQ8w+wDVm32ySi2Y8D+PgzqJ8adr3ebv
 r/q1ElLk+wpDXA6XcFE8OOswVmBAQx1Kq4rhmKNXEZ34Tb9luRLrEeL
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

sh_mtu2_probe() enables runtime PM for non-early devices at the start:

	pm_runtime_set_active(&pdev->dev);
	pm_runtime_enable(&pdev->dev);

If the kzalloc() or sh_mtu2_setup() fails, probe returns without calling
pm_runtime_disable(). When probe runs again, for example after
-EPROBE_DEFER from clk_get(), pm_runtime_set_active() fails with -EAGAIN
because runtime PM is still enabled, and pm_runtime_enable() warns about
an unbalanced enable.

Disable runtime PM on these error paths. Early platform devices never
enabled it, so skip them like the enable path does.

Found with a static analysis tool and checked by hand.

Fixes: 3cb6f10a4d92 ("sh: MTU2: Basic runtime PM support")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 drivers/clocksource/sh_mtu2.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/clocksource/sh_mtu2.c b/drivers/clocksource/sh_mtu2.c
index 3aca86d6a2d4..7081bb27061b 100644
--- a/drivers/clocksource/sh_mtu2.c
+++ b/drivers/clocksource/sh_mtu2.c
@@ -462,14 +462,16 @@ static int sh_mtu2_probe(struct platform_device *pdev)
 	}
 
 	mtu = kzalloc_obj(*mtu);
-	if (mtu == NULL)
-		return -ENOMEM;
+	if (!mtu) {
+		ret = -ENOMEM;
+		goto err_pm_disable;
+	}
 
 	ret = sh_mtu2_setup(mtu, pdev);
 	if (ret) {
 		kfree(mtu);
 		pm_runtime_idle(&pdev->dev);
-		return ret;
+		goto err_pm_disable;
 	}
 	if (is_sh_early_platform_device(pdev))
 		return 0;
@@ -481,6 +483,11 @@ static int sh_mtu2_probe(struct platform_device *pdev)
 		pm_runtime_idle(&pdev->dev);
 
 	return 0;
+
+err_pm_disable:
+	if (!is_sh_early_platform_device(pdev))
+		pm_runtime_disable(&pdev->dev);
+	return ret;
 }
 
 static const struct platform_device_id sh_mtu2_id_table[] = {

-- 
2.34.1


