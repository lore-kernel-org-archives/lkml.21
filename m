Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008774;
	b=vksSCQR+cehmmvw/xJfd+dccqWCCRnG/KKUqWAwzRZzaEjkOBWIM95oPPN03BhtX4ASq
	 ctzbjBJoBRzg5YKV4TUS8date1h04LWKz314+yMYtK3K3sz7oGnw28G7MpnKCCCvFgz/J
	 9xzLA/kepNHRKMaZtXhczrcKfzKhhwPJRV5Nv1J+3oUYPS6MwFfMv7P9u+oXH/qWRUapY
	 SGjxB9U4jEfhYXU7gQGt3AA1DZQ47RVUInltISHrLEDTTd2KgRQR6iT922Z2TM8kINefY
	 MY4y9wrUORKRcxhiak3FHQmxzIJSVDYJU37Zb0ln3IVxBzpsNxzIdheLky2AKBYYhwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JcQUmNj0EiOxlmgDGOia0h66QHPkv8+RD1ObCgYmHsc=;
	b=KvZLIPuHVQvt4InGag438iZMI2zBrRxLit5uXi3J5lX4Tsd5OPW+kfVRACzcHpJAUe0s
	 6cmKxPr0FKRqcupB/zL0UvbdaS5HObRHvjVCxruMhxo81XO0/sLnhcUGGJOeACEIvEzKx
	 uj7lucVtZlxcatP+w9Y3Xz8R4CX56DXwBxWfOa6g6BnWCyugZeQyopyGMkhesuXRQyKwE
	 dl68M7k2Ap7qfKs5eWYU/ER0K09WOB7Tw1QNxVMekdqM3lXPt5hTjY5TxGsaIOP/Oc6lh
	 U3e54y813OSTYZjtMZtbZDZWPh09TQYHceFl26USXGeK/YBzA4ebmcKiVG4J+5MW68A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enON5tkI;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA033606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA033606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enON5tkI
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1aefd1bf74aso5957515c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796008773; x=1796613573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JcQUmNj0EiOxlmgDGOia0h66QHPkv8+RD1ObCgYmHsc=;
        b=enON5tkIU3ltKEjZfUrx5Uzoa/x69+lhs3GoM+vyTHRx241diZs4wIiPyt+HA5hOmG
         IpVAryunljeaTxNH32AsPNXAsKbH9lBk90V5gQIp/+NiyTsnUXPS69wyw4NsWKngevp7
         FNWr1SPA9aEFHeZNcmhnpd/G3MMNbDRV+xrioV5zSMoBkoxche/Pr0sT0uX7XOr3oX0i
         7b/sCyODVxDptRg+/kcoTnvK1trhN+280DZnsFC57MohC9vhqQOb/WBhRzCH1Zzt4UyI
         x0mh3dSjRjLRvw99bvj4gHP12uFdHf4cByeWx2rqlZuv291yZubj7kd8bsgkt4yh1MCW
         Jz0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796008773; x=1796613573;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JcQUmNj0EiOxlmgDGOia0h66QHPkv8+RD1ObCgYmHsc=;
        b=JDjgMN9RxvWPiq8p+Yn42isZFzWGZrqHY3PwJFJFenr3lPkJkRGEuYs7KYZ27bD+Bi
         eM1lyRn9EGwYyjtHe1sre8z6cmHRnUo10Pg3QyfBkOnqIa806+JxhVm5QReWcSnftYCO
         t5hmA6n9l7bRgp3NyP6/dnM8RwgNf5lS1cHIydT8RssaOgTdQlq5xN7L0FT+kK8t5edx
         O2QOrrG49a/DKeN8f9WVsf/f+DnkTZESCHgQX8Dy+y0oKP8aYUQ4onHFdm5Cip1nPzh9
         CZkv95jf6hu7fN0TDxwZYHQca3rG+iT51XewepwAlh5pRGbkEWDWYKva7vJUCTgDBTuF
         C8vQ==
X-Forwarded-Encrypted: i=1; AL+hErEmTDec1eXklNaQYWQjvwct6Hra38phs9bGsy+7tLrA5t1H5z9DjG50fj6TZ0FTfG2oQUu/XKipyX0fvww=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tMaYGm4xEqt8T32Zf8b+w9EHgN9ZXRedtM0zcaMYeZ2PTKvZY
	Xiug0umRkxTDDlLUBeNNCdQM0fCAMBVE2q53bLqFZI7l41lpt7AWxwie
X-Gm-Gg: AZFdTZeWm97ohKE3hQ4gP3I9fazDV9eFhxpJwd+bm+ma/w+BrD12Op0WDraOZBJyvNC
	g72Ie4w8UpXoL+3pVk5wdGYrDs5GwU13WV2yOEavjH9GAv/rWASFEz2wdg1fttQld8aUe6qLJOR
	5a6qYAE6t/9XJhSPQQFc6UQF5OwmBJtFB9ZSyKJahfFNiDwl2Cl9wrUXb2xSbhPYGzOKagn4is7
	PEdg8z3/seXB4R/+lLBS40urNjcGTQ8DwA4iOJZNw0mBB3seYb4YlGWigaBqxZn49Lrb17Qc1pY
	rBVlWGn0N0GoY9yQdDmW71GBKwTC3yyJwAZGHwe8NxGaBZqJOSbrbFCx2Z2xG6JuPnp5ll7u6jq
	+3cvBHfWx12SmYAmRGatMG+jqpqULkvJsvflzBgkxMQiZpUuWkSCWXKJKjpvAs9Vufs7d4ldAfq
	9FpFroQAGgz7Mwx3+1NiXrskvHlipxSrF5bG/BPfcwRl8xm6km6x9v1WgS3zkGgMH+Ki3J4TLJw
	4WqqHcDSQKj+ZWuFDme0bKeELGcUUNxVgKtvHmfCpkcuWZe64DIg3VFFItNwoChSlz1xwdRrW5p
	IcKsCHoetyebJjaJ9q8UDew33vIew9VJ4pUH9kMjVZvx2zq0sIqahMb4uCv/IqGCTBn6Np1X9ab
	KD+LhUtFqnXEaEryWVQ5VordG5/VbiczoKM0uuj2LX7h5O+cxRnkPLkMSe+Er/RvQf0qUtIHXfS
	wrFw==
X-Received: by 2002:a05:7022:f90b:b0:1b2:6d4d:9d8a with SMTP id a92af1059eb24-1b56f36d5fbmr21901714c88.2.1796008772676;
        Sun, 29 Nov 2026 19:19:32 -0800 (PST)
Received: from bass-virtual-machine.. ([23.154.84.232])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm89679439c88.5.2026.11.29.19.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:19:32 -0800 (PST)
From: Gui-Dong Han <hanguidong02@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Dudley Du <dudl@cypress.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gui-Dong Han <hanguidong02@gmail.com>,
	baijiaju1990@gmail.com
Subject: [PATCH] Input: cyapa - publish PIP command state to the IRQ handler
Date: Mon, 30 Nov 2026 11:19:27 +0800
Message-Id: <20261130031927.557229-1-hanguidong02@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

cyapa_i2c_pip_cmd_irq_sync() sets is_irq_mode and the response parameters
before cyapa_do_i2c_pip_cmd_irq_sync() or cyapa_do_i2c_pip_cmd_polling()
increments cmd_issued. cyapa_pip_irq_cmd_handler() reads cmd_issued
without holding cmd_lock to decide whether to inspect that state.

However, atomic_inc() and atomic_read() are unordered. On weakly ordered
architectures, cyapa_pip_irq_cmd_handler() can observe a nonzero
cmd_issued before the updates to is_irq_mode or the response parameters
become visible, causing it to misread the command mode or use stale
response state.

Add smp_wmb() before atomic_inc(&pip->cmd_issued) in both command paths,
and use atomic_read_acquire(&pip->cmd_issued) in
cyapa_pip_irq_cmd_handler() to ensure the setup stores are visible once a
nonzero count is observed.

Fixes: 6972a859601a ("Input: cyapa - add gen5 trackpad device basic functions support")
Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
---
Found by auditing atomic operations used for synchronization.
A similar fix can be found in 6df8e84aa6b5.
---
 drivers/input/mouse/cyapa_gen5.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/input/mouse/cyapa_gen5.c b/drivers/input/mouse/cyapa_gen5.c
index 59f6e97d5482..8f5cec948878 100644
--- a/drivers/input/mouse/cyapa_gen5.c
+++ b/drivers/input/mouse/cyapa_gen5.c
@@ -544,6 +544,8 @@ static int cyapa_do_i2c_pip_cmd_irq_sync(
 	/* Wait for interrupt to set ready completion */
 	init_completion(&pip->cmd_ready);
 
+	/* Publish command state to cyapa_pip_irq_cmd_handler(). */
+	smp_wmb();
 	atomic_inc(&pip->cmd_issued);
 	error = cyapa_i2c_pip_write(cyapa, cmd, cmd_len);
 	if (error) {
@@ -574,6 +576,8 @@ static int cyapa_do_i2c_pip_cmd_polling(
 	int length;
 	int error;
 
+	/* Publish command state to cyapa_pip_irq_cmd_handler(). */
+	smp_wmb();
 	atomic_inc(&pip->cmd_issued);
 	error = cyapa_i2c_pip_write(cyapa, cmd, cmd_len);
 	if (error) {
@@ -2608,7 +2612,7 @@ bool cyapa_pip_irq_cmd_handler(struct cyapa *cyapa)
 	struct cyapa_pip_cmd_states *pip = &cyapa->cmd_states.pip;
 	int length;
 
-	if (atomic_read(&pip->cmd_issued)) {
+	if (atomic_read_acquire(&pip->cmd_issued)) {
 		/* Polling command response data. */
 		if (pip->is_irq_mode == false)
 			return false;

base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
-- 
2.34.1

