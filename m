Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796796080;
	b=zuOv0ItXfeNy3eIdDtFTc9+agGw+ji5W4uDhhFXs0dPidp+E7jSTQa59/UCmplW2Pw/C
	 yJh/1M895Yu2ZJSaDmgOoiIPQs/FP7N6n4YfdmD3uywby/1PdFt+yeTBwt6u7smJzQ0jV
	 akXPGb7SMMuouXA/UOqdhaoel72RQf3DHbYLyt0jMN2HUm7Yt82Kfw/W9QzRbXqPeP1DD
	 ehHw0N1aJruEaRg5H02WejXKg+0/ok9F5+4HgsP3cpHGIL83LC9wTEaWw01fHyICeyxte
	 gc96Omnpo0TvaM+cdu0hW9jMGOksgOYYHBoO3FPw6pfqK9z+og6ajch/Vf9hca945Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796080;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=fuBUjd9HwvN2ddomYxjJQL/MN/K32q005Al2dTWFpkU=;
	b=hK7fsumNibidRAXH01tsWLBnMeKXpTBXP93H2iFWRROUp3JIkyztLewW4cakiCIsflIT
	 GDspeY30mJLrK7huAY00H40UUwZNHQvyxDrU3peI1dFq1LAveIalcTI0Vn+U4v6vqhhwZ
	 6+sxSMpoXsgWpzWinZNTt3fcb8fHDhoJg/nEP9dXPmVR39jAufc2L+T/vDjav6bbjRTPG
	 +KS+8/u+UoKb9F18vff5kcmT/dyyEiF+X2gjdthNrW42OCZw/qaT2Cu6N19CbHltQkzho
	 oxDOYoZq2pUb4MxIGhJeQd8GCWwR46bw6+EK2hb6pGo00LGbspeG0XWvMkePtjnRpIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUpOjgiT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B19606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUpOjgiT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796796080;
	b=An9aNbJKfKRcpLnlvHMFUGv0xLVLPOpKV6VppsEGnuLBsN7h39IZaXb07+je/HTE3lRd
	 PviE6eeFPs0STax/eZQ/kUhROHdQ3oWp30L6yxnMUOA+Qtk8fbH32MLljjTbjCXnAU3Cs
	 iS9NNu8yECjzJeb4ujoRv3hZqdTJs/LOvLXjBrpw5CkwpRGp2r3UFVAzN7ts+dtgJbAqX
	 fLhFPmgK2gMJmTvcpzT4ElmdZMiNY24CNyoUOzdLBMZgPWs0r8tQ4o3JEenJRTqRqGgjW
	 Ic4Z+LuY8A7ptQPZKjvM8VkA/YFq2KS03C7M9or18JHqqST0jaCZRtBkdCE8ymSYz+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796796080;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fuBUjd9HwvN2ddomYxjJQL/MN/K32q005Al2dTWFpkU=;
	b=2VwrqaVlVMWBdPphTKwIFbkNKpXhYcoeefY4Cxpxr6wULZdVYMRVRtrxN69j23YjGAyO
	 4HE2eBOnHiY5WqChoMQY+jxdfy5XjEZjXpFfYDkX/QmlbO0VES3u/aLnS6FrED/1BV4qi
	 eTE0kkWYuC9rJZ6eUc9U13BreDjVD7Rb0aSVTYVIbO3/ZsG6vpxb1+nWGkqxHboWVqAew
	 0jFFWbez0w6EinmNI/QeTnDGjWHnCOWAYtfByy9z+vonYdGIrAVybd4uBpglnPz+74wBV
	 /aUh7FGzp02DBgNE0DdoJ3rXwHqh8Sw9PUwICTSvcbUaH0kSp8tMdbX6OqaqXAzDvYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B8F9C1F0092B;
	Wed,  9 Dec 2026 06:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796796080;
	bh=fuBUjd9HwvN2ddomYxjJQL/MN/K32q005Al2dTWFpkU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nUpOjgiTNQV+mlXClPHFpfSXeoO+fdWSsvaUFcb5OoG/JTTxsB1TmU9X71i3sAKBr
	 8yh4Q9L/+h1bNoZn2ADT8rMXvo1Dq0ZNXZcd9AKoSjJiSKYNa+jHQABu3N8W+Q6zf3
	 YhP3xu8EiNB0SGzHByD7iujZyfWW0k7PQuo6tV1QNEA/IkvLBN6Xi2HOqA37puIuiv
	 +JgIw8ZdHhEGMioJgDGG19gpjByNogQ36xd0bsCEkykks4pSBA1PTKGrjojQhV/3qh
	 jFL8T643OlfUPCHEufGu4UaV3x6QumYde2cEyA0QMMPHLMkw9aULA8MH4NYl2slfDk
	 nBAwX8nlttxBg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 14E1F51744;
	Wed,  9 Dec 2026 06:01:19 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 06:01:17 +0000
Subject: [PATCH] extcon: ptn5150: Put the orientation switch if getting the
 role switch fails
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
Message-Id: <20261209-ptn5150-v1-1-c29577c25468@gmail.com>
X-B4-Tracking: v=1; b=H4sIAK3uGGsC/yXMQQqAIBCF4avIrBPUUqirRAuzqaaFiVYE0d2zW
 n7wv3dBwkiYoGEXRDwo0eozZMHAzdZPyGnIBiWUkUrUPGxeSy24NlWF1rhBixJyHSKOdH5Pbfc
 77f2CbnvncN8P/u34/GsAAAA=
X-Change-ID: 20261209-ptn5150-5644ea6cd503
To: cw00.choi@samsung.com, krzk@kernel.org, myungjoo.ham@samsung.com
Cc: linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796796077; l=2477;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=HGoX0okpfKqJHP39NnJFvrrxv+VdKyBo/O8YqJOVSHY=;
 b=7lrUaKROUXOyPHNVBh66N1Y3N2n4hvBSJB1CHGfGMi4Oyl3FfFrnmkPq+CTa2tKSmkmOj5aFr
 MRwlUZ5ySn6BnVQUZj4EdWOjIKbYkpJgIBq6+N7H7UF6z2IqYtaKpVJ
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

ptn5150_i2c_probe() gets the Type-C orientation switch first and the
USB role switch after it. Both are released by
ptn5150_work_sync_and_put(), but that devm action is only added after
both lookups:

	info->orient_sw = fwnode_typec_switch_get(connector);
	...
	info->role_sw = usb_role_switch_get(info->dev);
	...
	if (IS_ERR(info->role_sw))
		return dev_err_probe(...);

	ret = devm_add_action_or_reset(dev, ptn5150_work_sync_and_put, info);

If the role switch lookup fails, the reference to the orientation switch
(device and module references) is never dropped. If the orientation
switch is available but the role switch is not registered yet, the role
switch lookup returns -EPROBE_DEFER, and each retry can leak another
orientation switch reference.

Put the orientation switch on this error path.

Backporting this fix requires commit c5cc8c44b7ae ("extcon: ptn5150:
Avoid IRQ vs probe race and drop mutex"), or equivalent IRQ ordering,
so that no IRQ work can use the orientation switch on this error path.

Found with a static analysis tool and checked by hand.

Fixes: 842546c56345 ("extcon: ptn5150: Add Type-C orientation switch support")
Cc: stable@vger.kernel.org # needs the IRQ ordering commit named above
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Based on extcon-next, where the IRQ is requested after the switch
lookups and the cleanup action, so no IRQ work can use the orientation
switch on this error path.

Compile tested on x86_64 (W=1, no new warnings). I don't have the
hardware.
---
 drivers/extcon/extcon-ptn5150.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/extcon/extcon-ptn5150.c b/drivers/extcon/extcon-ptn5150.c
index ef8daebd7bb8..5958cedf5b88 100644
--- a/drivers/extcon/extcon-ptn5150.c
+++ b/drivers/extcon/extcon-ptn5150.c
@@ -331,9 +331,11 @@ static int ptn5150_i2c_probe(struct i2c_client *i2c)
 	info->role_sw = usb_role_switch_get(info->dev);
 	if (!info->role_sw && connector)
 		info->role_sw = fwnode_usb_role_switch_get(connector);
-	if (IS_ERR(info->role_sw))
+	if (IS_ERR(info->role_sw)) {
+		typec_switch_put(info->orient_sw);
 		return dev_err_probe(info->dev, PTR_ERR(info->role_sw),
 				     "failed to get role switch\n");
+	}
 
 	ret = devm_add_action_or_reset(dev, ptn5150_work_sync_and_put, info);
 	if (ret)




