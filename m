Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232874;
	b=tVH+420BXk9PY2b3UU26meDhFo/zGY2kLsEe8N/nw2pbVZ12UIMmuaJDd8WQq+IoV6+f
	 Wmx9A/CS/A1/F124xPVIwc0PbGu7Z7/Wnv2n+8/IaQL7EsGEhYxuem0uwQ+Xo2XvVnNMO
	 DVYHyVLzbzPj0FPn+D5v92h1Jscn6yQgSks20d/KES8upCHebP2mv91kTToAyWUfNGPs7
	 HIFyFiFjbOrUFHiS2Ruq1n0b+Kw+djXSnIyGS3PzDvGvAdmsJET9PA9wxwVfj4br/dUG4
	 MoiPfYpcrRCJZ5YBgC9QwaJdedt47c8m6JtBmt9RVO9SVI7eUWLxxNtPIwZktgAppfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XAFr4QO6f09LRhYWPrAJ+Don+FpUr+oxyoRtnyWAmfs=;
	b=JqiRor3IDIw1qbi45yaMdj2zynJbLBP/kRWXiHII9VJPyXOYldWHI7qRo4s+ldTOeHGy
	 dkcUD4TB1VI/ebVd8n0XwEzxiWxL5Wgy8PP1R1bPO/Pmu2jm7eABZRlNlCY1qMRCOWjhL
	 4UXmhDCiwQfrjG7CTuXlNxfXsoI86HmNsEo3IdBsxbCY8JXZQxX7B9Ll1aykEa4tMK7JW
	 TC4KJcyVzPZRdMWvkWn87N2e2jU+iUDi6hD8wYpMTa3KRnawqKbBq2XAtKVQmGVBRT1fS
	 baa4eBPWcvB9csTS2gtkxByLqvd/LN7jGRaOUvBB+g8ov6GhyfrG4n9zrONI5zO7lnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deWFqz55;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888E3606A339
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 888E3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deWFqz55
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-380c28f9e35so52541eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232874; x=1796837674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XAFr4QO6f09LRhYWPrAJ+Don+FpUr+oxyoRtnyWAmfs=;
        b=deWFqz55Y1HQGjLmzgxwCLlTzQweBlo2AbFcdg05YSJ/t7Yy53ISYGtNwoGIxHlyQb
         MayId1/0hb02KyJhhtJR1l5PGBLsuuL9fQP9ZoE0aqdUGH6/4Hly282Vv2hULCzd6+i+
         TYnq0Z5N+ykakZP1sCg5/OoZ7rjWheXz04CZ8JQl6C6A8gv+PRBX6FpSWMuLdY+0z+F2
         Z541EGHN35eDajR3WWyg5vAe+iF7QIdBo/aH+VGJpVEnAUIshY5rcQspjq9YjjkHY6uB
         orbxktHB10fzzTwoZFVCc3oUNLp7GGJFqqlCjvB8HvX+sxyHlSLI7J8QS7/ufVvLZ0FO
         jrhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232874; x=1796837674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAFr4QO6f09LRhYWPrAJ+Don+FpUr+oxyoRtnyWAmfs=;
        b=YWqoP8TyaH5W++FteL1Dwd8T6T6nIYD+nlfbqilNGl49T3QjlA4hYPOZZHnasV6Uzd
         O8Vu7E9eo0fDol3CL+TznOUjLaviocqL+PCVp3AqwNW3q9UNPQhKYxELtJl5i8pgIMP0
         daGKDZqDjjQO7vmyl1cIqcufxKSn7tGXTVHcJCWUJsli6fcP0C5hB+/8gjClq5y1ACDV
         LY1+P0EB99MMIML0bkIi9e3ZBd7nZqqmaw1v5Gh/N6qZuO9qiDvxHrJQ8xxkiuBapxKK
         kXUGu5J4NpfZGpsHvijF18DIzFJGDMVc0efQfMoU7ycxqKvVQFh8w9AGybb4fqAkSC1Y
         F2/w==
X-Forwarded-Encrypted: i=1; AL+hErGsZdQVCTaN92JJuFyZB/aSrln+zU4TKrkzwEn4+WORjVfK+xJYXlu8Bt1N6NYZKGUl9ZMiozG++NSX8L8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mW8bysucaxJSlzXsqQ/2CufcFQ5rIAIW48/HFzoE3Np32N2um
	C1wRYE8rgyVFrjcj4+sz+GH2UtScmKuFCd0JiyqedSF9Q3WGv5776uW9//g5zQ==
X-Gm-Gg: AZFdTZfg7RtJ1/8milOdOb08uA3fyMoIsRHpzSzNsj3PuPTnfaliAOWn7rl2EtFEDdp
	kkwaDSSOvITheXzBQpxZx/cTsSf5qHxKE2ykffAvt7lQBjvyKv+gndVC3CUEliI/LLjBQYMcxKO
	bFnyq7TF5uDcL8NxKwB0rBKexGMQfkOMu4qIccEeXaevF8wujuJZa14+iubMl51S6pBJx2NA3FI
	hi5qqsO6h+RH0VEZVdwrAc5bqZL+bDifgr6AtNBCyrykfvUlL4hYwEi3gvZll8Cu3L1lfYD22Pv
	O7txASzZ0MFOR/ygjD30vM5qhPyt8Pcbw8Wg5Xble54E0b0yjbJoXoKNZ3t6BwNkhJbJHCh/kK4
	FHjnSNGHqV09SAFCKVPzmHUZPEDDo6nvAvKUbuLW0iee/PBkVdWokDDkTrQWhNpMCB1AEfJnnD4
	y8+ERnvNSwWBHxDaQBbXsA1cY3CGHmfFTuiJbZAbUB6fhGgpPlhMwAQbNvIZySM+RvM7xwZGjo/
	eUjNkjEOJfKrcliGiNfFU6Xcq8/+Oy11aar9bCycRn5Cp+09tfZm20HPS5D1Y5+U+tM1ElZHFyt
	pJ5oQFyFZ71GaJT9GGdUeBl4O/5PJmiQa0XLK0CG9sioBLs=
X-Received: by 2002:a05:7300:a228:b0:386:6685:1492 with SMTP id 5a478bee46e88-386668523cfmr39814664eec.12.1796232873407;
        Wed, 02 Dec 2026 09:34:33 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm102804968eec.1.2026.12.02.09.34.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:34:33 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: ChiYuan Huang <cy_huang@richtek.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: typec: rt1719: unregister the port on probe error
Date: Thu,  3 Dec 2026 00:34:27 +0700
Message-Id: <20261202173427.3634324-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

If rt1719_init_attach_state() or rt1719_irq_init() fails, the probe
error path puts the role switch but never unregisters the typec port,
or a partner that rt1719_init_attach_state() may have registered.

Unregister the partner and the port in the error path.

Cc: stable@vger.kernel.org
Fixes: 25d29b980912 ("usb: typec: rt1719: Add support for Richtek RT1719")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Add Cc: stable (Heikki Krogerus).

 drivers/usb/typec/rt1719.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/rt1719.c b/drivers/usb/typec/rt1719.c
index 354ecb25e976..6e1049167188 100644
--- a/drivers/usb/typec/rt1719.c
+++ b/drivers/usb/typec/rt1719.c
@@ -902,13 +902,13 @@ static int rt1719_probe(struct i2c_client *i2c)
 	ret = rt1719_init_attach_state(data);
 	if (ret) {
 		dev_err(&i2c->dev, "Failed to init attach state (%d)\n", ret);
-		goto err_role_put;
+		goto err_unreg_port;
 	}
 
 	ret = rt1719_irq_init(data);
 	if (ret) {
 		dev_err(&i2c->dev, "Failed to init irq\n");
-		goto err_role_put;
+		goto err_unreg_port;
 	}
 
 	fwnode_handle_put(fwnode);
@@ -917,6 +917,9 @@ static int rt1719_probe(struct i2c_client *i2c)
 
 	return 0;
 
+err_unreg_port:
+	typec_unregister_partner(data->partner);
+	typec_unregister_port(data->port);
 err_role_put:
 	usb_role_switch_put(data->role_sw);
 err_fwnode_put:
-- 
2.25.1

