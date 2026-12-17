Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529241;
	b=zVY6WkEwvJH3yi33m6a/9duu9iAEXYsTS8KKxIGmNwL6Tlz2c24pR9cqUAnklMF9G69v
	 iyH7DgVD57+OQ6rnoXIMEDNQ1Yet+LxTm/U8OtdJ9Fd9untJOpgLQ0Y68AXSZAir71++d
	 2E5aTzsgO5R4yX1wa0ZcAMxeJGfEaiSyGw1IrB+AIVYoAY7Im5Y76J1ytbLycszPdaS1f
	 k00FObHg4Isv8AsbOBQaTvllBfEupWFIhJAuE1b97YM9J41mFI+WT7UuxHhpZsP8H8H7B
	 nWQvJp3pzhgW8VY5iBkPYntVgKiRSy5D9S0vg5+2aILqJCX1bEPGB/9TDl99zAVuhmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0xWm2Wwlby/e1VAEsQdTJfySF57/h3ScnzbgiD+SpjY=;
	b=pJXVB9sRrGZ0UbeQFUHNnz1Aq1gbg3YuIOzDPr6R9z44TzXyxq4j40hjUBFytv877y/3
	 DOqf1fNZQkDdjXaZx5Fy5yWsdv5wGoqwTiH/k/R7zc1gsYTITaRapLc/PFFlElHzvZZzq
	 t38gfctYphUCN4Uuf/6IcmrjpcONvmkfedQjy59euXDplYup91/A4jlEqFk8EMUGJTKgP
	 EAMkL2+Iol8ooqipu/y/A0jLxv5SsCuwQRKueyZhcCmKc/l4o4Yiju1+sqeCFPn0tHuXJ
	 5Ny7qJbN42f/OrwdKUGD5keFdUChf6uo4gnoMMVSvfWMExO/tqDeyd4bU6MN+/ysZCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=phBunRl5;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61285606A33D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61285606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=phBunRl5
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c56ac34384bso117762866b.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797529238; x=1798134038; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0xWm2Wwlby/e1VAEsQdTJfySF57/h3ScnzbgiD+SpjY=;
        b=phBunRl5kfoiCrJIZu1ikaDshJAIoUi/jcT8g3ihEWkq5RcH0wTrzZh/c1W+K9DD/+
         3hXgu7HVepdCTfK88FWRMhqQ3/7DIXT2vNI1r1euK7py5ZF6+31fdm+EKCGggYNS9KqJ
         ece/VXy9vcLnbi5birw1+Q7aTL0FNayVVqYdoe2kUY0TX2V3C5mLkbywnKacl/YHeWya
         ufwCssP/CRD5OMz8K9IwC+r3R9HfV6X0tiz1fxNN9TaEm0vdEdEeAHaddSJFsGIsLEN+
         hQ2EIwxORVoYVJrc96bttypBNOBtXQJAK35kifKX9Vxp+AI8vsaEDT7u5CHbkPS4HyI0
         OCuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529238; x=1798134038;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0xWm2Wwlby/e1VAEsQdTJfySF57/h3ScnzbgiD+SpjY=;
        b=RdahizYCXM4GOVmftvhPvzBlUgysoP+jO73p+LJJIlmqz6WkW9urzkzKjlFAh6TPcr
         bEmIhdopvyiz29iIqDY5A3VSf/DLVrD8m9GXaxq7Zh4D+I1CBBc1A9zCwgLHhNoRiWzT
         +OWYiNXpEq/hHv8aQDsG6OAuvLBUFm+oRfzWynuEwIiXXdiB7lz8jSavsyVdAcyZsPuv
         B/dzGX+lFAkBcg84vY6wUb0mLQ4eQoYFEbJJWyIYGoHa5cuOkkCS2GYdzTAyz4dhMEPr
         rAPHY2R1rcwNOaf7QGTrQU83S84vh5T7H7BxZ1hQ41Nk2akFwAowvEv5bdnELOZUFxOB
         fr6Q==
X-Forwarded-Encrypted: i=1; AL+hErGNOWPWg3eGdXsNhOhdIdqmqSbRaChFKAi2DzWEEjCr59qgG+wzEurnA4JhXf/tSXKhIK/nslfpj9xI6Hg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE14OItRxy6pubzkpkZhGp3o7jd0kFCkuMk06vmDglTcURy4zc8
	QuW+K8pnH6JoSm0QWNIpOj6NT2SbFy3QQd71b/jyrZxqwei63OWxi1MxBEcnJzxkg7Y=
X-Gm-Gg: AZFdTZfnUyEFuutItpzVf0qNhK+kHkW8j4GedQHvt41LIcacG42f4Np3ukMqG4p1oHy
	gqV4V3aYSaNYo64mI5t07ijqG/UPs4+UvBqohfBt8Qgj0MgYRDl1ttm30YzhdvR0kf52Qnp4F7b
	CN79z0zID//EeJSCt1Wi74YURUG9OxfIRpvPgGbe+v0IfGeowQiYZ5BuZ1n5MtiJy7i61M01pWO
	kLsI5kRDaZQee1CtkpGaCtW4xJS9CCGnkcbydVNDvicHJBGGEcwuNxix8oCyZIHaqkMoERbno0o
	1ZgzEqeevGzNNHM/Z2v0oa5T8pV6PFtX+F49ajNorHL7FZkHVeRK8cybwMMkh079d/9RLA3gWmO
	UPTxasvHjGVedSfOY3PqfyNE2KHd7HCCNQle5B8DSxpOJbrGnxmsOknZURmlyPkOJ7Ll25X/3tM
	XmqpW6h3a0UxXfY7PqWqZ7cB9V1TjA+Ab3qxaD9nQrqgh7j4ChK2nuB4mNuZwIEd2ttQj3RvIgj
	CUiWij++XSZkgk4Vr41lFSp5ABChxEbXxWpu10NORbjWnl5vu2uqpMWoWMq3uUg0HPG+XLbVDF5
	GiuqzvJ5pTaZ7fazrXLpZPO+fwYJ5c60r1f82Eh2nXxkBJz1wJxIRB5NK9qkIC/6ImQ2gUKiV6k
	YN6D9I7xLkNNVO6tuJGyTRK6Uc73Ysu/afgxCY+w=
X-Received: by 2002:a17:907:b411:b0:c56:7a27:5989 with SMTP id a640c23a62f3a-c56a35ba4e5mr173455866b.18.1797529237801;
        Thu, 17 Dec 2026 09:40:37 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefe1sm194860966b.54.2026.12.17.09.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:40:36 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 17:40:35 +0000
Subject: [PATCH] power: supply: core: mark psy->removing accesses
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-b4-power-supply-removing-race-v1-1-f096bf997244@linaro.org>
X-B4-Tracking: v=1; b=H4sIAJIeJGsC/yXMwQ6CMAwA0F8hPduENWREf8V4gFmwRrelFdQQ/
 t2Bx3d5CxirsMGpWkB5FpMUC9yhgnDr4sgo12Kgmrwj12LfYE5vVrQp58cXlZ9pljiidoFxoIa
 Orna+9QTlyMqDfPb/fPnbpv7O4bWlsK4/8qnY8YEAAAA=
X-Change-ID: 20261217-b4-power-supply-removing-race-f24291016762
To: Sebastian Reichel <sre@kernel.org>, 
 Benjamin Tissoires <bentiss@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

power_supply_deferred_register_work() and power_supply_uevent() read
psy->removing without holding psy->epc_sem while
power_supply_unregister() writes psy->removing = true, causing an
unmarked data race.

Use WRITE_ONCE() when setting psy->removing in
power_supply_unregister() and READ_ONCE() for the lockless reads in
power_supply_deferred_register_work() and power_supply_uevent().

Fixes: 3ffa6583e24e ("power: remove possible deadlock when unregistering power_supply")
Fixes: 3dc0bab23dba ("power: supply: core: fix use after free in uevent")
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
No Cc: stable@vger.kernel.org because this is a KCSAN/LKMM annotation
fix with no user-visible runtime impact (device_trylock() and
msleep(10) already act as compiler barriers in the loop, and
power_supply_uevent() reads psy->removing once).
---
 drivers/power/supply/power_supply_core.c  | 4 ++--
 drivers/power/supply/power_supply_sysfs.c | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 4e8657f06bd0..019ff7503322 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -178,7 +178,7 @@ static void power_supply_deferred_register_work(struct work_struct *work)
 
 	if (psy->dev.parent) {
 		while (!device_trylock(psy->dev.parent)) {
-			if (psy->removing)
+			if (READ_ONCE(psy->removing))
 				return;
 			msleep(10);
 		}
@@ -1985,7 +1985,7 @@ void power_supply_unregister(struct power_supply *psy)
 	 * about to free.
 	 */
 	scoped_guard(rwsem_write, &psy->epc_sem)
-		psy->removing = true;
+		WRITE_ONCE(psy->removing, true);
 
 	cancel_delayed_work_sync(&psy->deferred_register_work);
 	cancel_work_sync(&psy->changed_work);
diff --git a/drivers/power/supply/power_supply_sysfs.c b/drivers/power/supply/power_supply_sysfs.c
index d851e655f841..aef3da57e044 100644
--- a/drivers/power/supply/power_supply_sysfs.c
+++ b/drivers/power/supply/power_supply_sysfs.c
@@ -608,7 +608,7 @@ int power_supply_uevent(const struct device *dev, struct kobj_uevent_env *env)
 	 * Kernel generates KOBJ_REMOVE uevent in device removal path, after
 	 * resources have been freed. Exit early to avoid use-after-free.
 	 */
-	if (psy->removing)
+	if (READ_ONCE(psy->removing))
 		return 0;
 
 	prop_buf = (char *)get_zeroed_page(GFP_KERNEL);

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261217-b4-power-supply-removing-race-f24291016762

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

