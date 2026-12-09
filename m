Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816257;
	b=QmXa+Zwdmvre/KrqKHid61Tgpd/kURP4LW24JbcSUG7Bg1c4rtQv6tKTGMUNpblgN+Nw
	 sCFiJl09vOxMDkE4liwJbeo7MpgI8XTR49nqtQHevJKOOUrrhzQHpteTDSXl8wBnfI9la
	 q6B36gv727ZGOVXSJipPcnFpLCsX1na8q+fE3ZQthGsjT6OTs1Weay3cnq7Gs61OiiHWI
	 hyJ82mx8DZP8EeamIh+aEgJXpg4Z+wsin0VdUr557M+e7JTKfAm7Fy/6CUImJYTFGRP1L
	 3pz1VyMVpWs3x+DQj990zY0s7oJ06JytUMPEmxFok4+EHw0mo13GLrkE0IR/SwN/Kyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NmAXMLclRi/dXv8gF2+2hWvLq4tJHryYA1qY/ia2Uyk=;
	b=tinijixNIHxczJEU2oB6eyLsW8G06W3D6jkftVj+J/Nnn86NubRnfBrHfVRq6GywI/+C
	 m4F+1WoL3hts5Jp2YBtyXUK4x03HudJ3N4bywdeHc+btfOQpYV1acTJ7dcLPkk9Rlm90e
	 a6/PgDRRtgYDhJHBhoT0jaU+N9JemqFxSeZtaihnMI1/feU3gMA5t+BSffUwZd370oFWF
	 rjARdHiNeCOdgX+5rVHLP8Gvip6sIscTi/c7xljh1cUDhRJ4bTmgDyBQp+6SGX44i/4KS
	 FoVjZqX6kQmPc4tSImyZyaMUaXIV38xqyb19UWxHBp6gfJBB/8iSM+byx7BNuqBmWYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RCt3K+UD;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6380A606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6380A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RCt3K+UD
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso9979205e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796816255; x=1797421055; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NmAXMLclRi/dXv8gF2+2hWvLq4tJHryYA1qY/ia2Uyk=;
        b=RCt3K+UDyWu3AKbOHF2sLOZEGSYRcBmeDGJMKAMGhZ8KSv7pkzcvBfItYPce1Zc4YM
         0O5+6LG7mg3o0aXS0qLjoIgbXK16inE+4r5SzcjNNdU3kWsX4QdIRBa8cQjEJmCEmFZM
         3Ti4lwjXzuaCsFcDb5Yg5t4O20ecBGAnpwOiBSEmTt2xr2HWEL/iaotQlvT3SXaEYZ+Q
         6oihqLl2hfV/s1vTCorav7tpdEqOBOzrCoNUkzEAAR+sk+qj2zB1LXj+E3yyQPDUmQNK
         i7LK6XA7GS5zmcDp0ERVihWkTQMyIWJ0InFZ8gXxmbZyO18e5s4P4hn4+PkTvBO31sYp
         WlgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816255; x=1797421055;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmAXMLclRi/dXv8gF2+2hWvLq4tJHryYA1qY/ia2Uyk=;
        b=XhGtVieYWMctwEspN72O+UTkkdgXM4CfYFyiVFL1AOjT+JNuKT4Bu9b+GC7LR9nnq9
         hErDtG2BX+VFJ9KYITfLSVlkwOhRLcSEX/XlyLqzOHmcZuoPekpHhhit3WxSufSzoOAS
         +bWQnwNmdh5YbYYBQzsjRBcfjVpK1rX3WYxZ3BhGWq1VUiGVqK4CGAvL2ITTpnofHFbV
         vUDuziihgDsAdxjezVw+yJJW3LLjbw6IZJF+CkimIMuBo+JuDSBoP8VnWAK/hwteWt4y
         AUJ6dTUMXz5FZt+rToME+eBYFELuZX22tg8F/RLmwoDrqNg8h8ywNkDlXy28QyfdzbUw
         O1IQ==
X-Forwarded-Encrypted: i=1; AL+hErH/+OYRLRKR6rBg4JE3RPMTXLRpmupe7IEtbw4DbZOcD0ChLwOPGO65vDGt4xxUCteG9KWRsNiyNLPUM04=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bDZ3cYVB+Bd52f+EPvFjap3LC1V/TNE+aQhcUKJG61z28Etaa
	Khlqx/7Z7OktyTuZP78eckgEB0uxvlnpR2Dag75el8deu/bf09krlravbbQfQ3H3wyE=
X-Gm-Gg: AZFdTZfYZsSy1bM0QLNjXbWqSXVzp10cHy6nV+8LtRyNsMFuPvyDH/+CNoiYlrTe7La
	hZ9nW8lUCGYS8CyhRbjLttcktpRj/qKRNSJqzbRA9WhORut4dXGi43Ead+ZHBDpcc3ztBaF+gjo
	mw711NsnlyJetwOarXU9ntgTg7x2Hz/Hh2Sek8l3Dv+WDymjswJxyUdXNV3jOyd0wAFZO7tSAoc
	sTqHjZYEq01jtsybznC3QrpVtLWi9oyLVFDH7tLLCTsTchbGCoKWfi3npZ5QnmBhP31xn+BjZAF
	4I33/wLgVOJXZCc1Dd0GwaBHWer/WJmkYAYg9Yo4Lzi8Mwb/TGCEkRKCopTjpKEdJV88VH1Vio9
	4mDHVqEH7nQE3NrIaXcXmdIiqrBUzk2YjaU/tzE+w5VkCwbFllpiv79HOz13cKHGimtzFSlhTG0
	I/y0b8++WsLjX5TSUk/1uWAjk4k0p3q7XP7f64WKDiH2Pwdvd7rjLzESZ4bWjwYpQJK1KP56BWr
	x7UxTpaZPc1o5OkzHD+dgr2f8MjMlz9g18LPwoNy9rTwP7lYEpHOEG0af08dL7klfqT7OlrEb/h
	80avnAqkg7NxwYRDeS4+vCYv1gXUjvNTFrYt3E20swnshncqOgk1gW8Uw8iWvC9kNVMN8suXaaZ
	tx4ypODEF60NJQBXqf4HKWP5UTTslDeg=
X-Received: by 2002:a05:600c:4f0e:b0:4bb:d8fc:22f7 with SMTP id 5b1f17b1804b1-4bc0eccb793mr60791855e9.4.1796816254777;
        Wed, 09 Dec 2026 03:37:34 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11db9284sm26981825e9.15.2026.12.09.03.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:37:34 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 09 Dec 2026 15:37:08 +0400
Subject: [PATCH v2 1/2] gpio: pca953x: Don't wait for the IRQ thread under
 i2c_lock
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
Message-Id: <20261209-pca953x-level-reenable-v2-1-cc0431b9484c@flipper.net>
References: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
In-Reply-To: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Potin Lai <potin.lai.pt@gmail.com>
Cc: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2587; i=alchark@flipper.net;
 h=from:subject:message-id; bh=R0+TUQWuoQzJ/daPJMBjx77OPlxIAOtZjAq8sn0Cfck=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRL2pZLf13h8dN6gVzrLIedbmo3369csvT6/abL/XtPr
 vsbuPXvkY6JLAxiXAyWYoosc78tsZ1qxDdrl4fHV5g5rExgQ0QaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKb6/x1GhncLFcy/sh9yEc4zf/ZdQ+r9XjHhK4fWpLNPTXhlUOCXsovhn87BNYX
 hCy+nq96MZ/zv2XfRRPFeb4Kn8O/FC05ti/HaxwkA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

pca953x_save_context(), and pca953x_restore_context() when the register
sync fails, call disable_irq() with i2c_lock held. disable_irq() waits for
the interrupt thread, which takes i2c_lock to read the inputs, so an
interrupt that comes in between the two deadlocks suspend, or a resume
that fails to sync the registers.

Disable the interrupt outside i2c_lock instead. It still stays off for as
long as the regmap is cache-only, and should the thread run on the
restore error path before it is disabled, it only finds the inputs
unreadable.

Fixes: 3e38f946062b ("gpio: pca953x: fix IRQ storm on system wake up")
Fixes: d233087c19f6 ("gpio: pca953x: fix cache_only and IRQ state on restore_context() failure")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 36 ++++++++++++++++--------------------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 270cea8b4b49..4b75de984352 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -1386,37 +1386,33 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
 {
 	int ret;
 
-	guard(mutex)(&chip->i2c_lock);
-
-	if (chip->client->irq > 0)
-		enable_irq(chip->client->irq);
-	regcache_cache_only(chip->regmap, false);
-	regcache_mark_dirty(chip->regmap);
-	ret = pca953x_regcache_sync(chip);
-	if (ret)
-		goto err;
-
-	ret = regcache_sync(chip->regmap);
-	if (ret)
-		goto err;
-
-	return 0;
+	scoped_guard(mutex, &chip->i2c_lock) {
+		if (chip->client->irq > 0)
+			enable_irq(chip->client->irq);
+		regcache_cache_only(chip->regmap, false);
+		regcache_mark_dirty(chip->regmap);
+		ret = pca953x_regcache_sync(chip);
+		if (!ret)
+			ret = regcache_sync(chip->regmap);
+		if (ret)
+			regcache_cache_only(chip->regmap, true);
+	}
 
-err:
-	if (chip->client->irq > 0)
+	/* disable_irq() waits for the IRQ thread, which takes i2c_lock */
+	if (ret && chip->client->irq > 0)
 		disable_irq(chip->client->irq);
-	regcache_cache_only(chip->regmap, true);
 
 	return ret;
 }
 
 static void pca953x_save_context(struct pca953x_chip *chip)
 {
-	guard(mutex)(&chip->i2c_lock);
-
 	/* Disable IRQ to prevent early triggering while regmap "cache only" is on */
 	if (chip->client->irq > 0)
 		disable_irq(chip->client->irq);
+
+	/* Only now: disable_irq() waits for the IRQ thread, which takes it */
+	guard(mutex)(&chip->i2c_lock);
 	regcache_cache_only(chip->regmap, true);
 }
 

-- 
2.56.1

