Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174462;
	b=egNvSBdNBjlfVKR015iQxKN9UzgVOrZpyb8lsDLsGON4PoTWZbEV6VSelYjLCqkHCTCY
	 Gxcx9VU1IHxPJGVYA7r0rdpUuparS5YKjhjqOUJs3p3ASuW61zfNtkqd9K4FolVlrMMhQ
	 FsWdvRGjGjAnsseSFbi2A7cHmePkGWH4pd7IdycSjoSUAehNzD1e8ql7EISWEYL1fGoLq
	 Qu3yXNZSkvjJDIVGvV4bkxb5mKHUcZtLHk/ImVOdbeQBYWbYx9ny350YXUgRq9vhVIkam
	 yKc+Mks507+qqJMleUgfPYogIHExCnE1SBMKlxYOyiyx/dc0fjC06aOx1jomKKvhYww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bgYHz6i58Qef3K+yPFCAy+ZXZcw3kYCd8W/xe7PJv4E=;
	b=lQaQfFd+y4CwTZOv0wCeGpASFCW/NtkZfa7ClSwLXom1WjxQVmsgZvLocSDlo1cUf41L
	 kNTrxKUAe0o+2NcLRsRFu+6OfRhiQaCX3Yk8NQ25EtBhryuFashHQR89Wm+CYcxE9/6lF
	 yZzxn4oihujiznCZguGh5netDIHLfUQz+rsENtRqBJ5kNP6fEyzqvZd7rDSOMX0cTO4J3
	 iWHEQM0PKpcRfToXL2y9OEd1LeW/u3xJz16p6HEfAKj51kY89d3yLhXOsc4aZayd5lj3n
	 Y8ZXaUfwioU4TsUObBh8eP7U/hpp8PZwe9XawvunFF5A3BWn1I3J+TFPoabQYTgnyHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMnIKKRL;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9E3606A336
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE9E3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMnIKKRL
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38747f42472so3851431eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174461; x=1797779261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bgYHz6i58Qef3K+yPFCAy+ZXZcw3kYCd8W/xe7PJv4E=;
        b=hMnIKKRLPUJdc+S09CSxmFPfuHnBzdFeCvKks/o6qxs6LoBsyX/BbKAyCp3PK84alC
         y3vANUoA8VFOpPvmdzMjl1nGMg6vOpReWYH84/mtHgGG9Ec9Cc14/63WSdrsOE0eaDTe
         UbiRS7LsDN+10CUDdjy9M4/SYd7RNnAtQDQHi1kkSVdMiFCGjZdlMXzH3sdB9nktOq/S
         LKFiwodX2aJSQdWNTVajkM5TLD8XhtMeZ9RwMwiqUBRI3w/hRajQ4x//IivQZyg/b8nH
         Bp24h5ehes2150xA4Y5LvrBRFofjJFmoLYbFYVTNssyg0kEYTZbk494jEdry/ylu+FGV
         6nIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174461; x=1797779261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bgYHz6i58Qef3K+yPFCAy+ZXZcw3kYCd8W/xe7PJv4E=;
        b=Hgnz2/pAxODF9gsZD8hoNPml6uA4wcr4lnodGzrYMcqq4eQVQ+iDeehiuSLOWdedNO
         usTI4Flwk6TFnf8ygmmRQhXHKgkQWAe5hflsxJxd0/53CmmBqdaabIBOSL00txPYrfxP
         QT+JloqN7ZTK45ds+XcmiCdFCQnE97n6XsIUrAKW5vmEmI7UPJBJyQD/kGWSdsG8g/yL
         O6syswW4h3nD4cjhxiIzEvzT/UH/aptlYlbqAAK1uL++G4teYIPuUGr3uWwhvULEvpgl
         pUi/NNTnh3Nm3acGVr6H9egCDwLKkod5EqaHqOh58mgtMdbpJ6DezFHvLlfc3pIxD5wZ
         UAWA==
X-Forwarded-Encrypted: i=1; AL+hErGT9/oR+Sv5lH3EiHNDoCEzqEz1zkxVpCkZhCxZmOxHsBol+mtuvrHpY1kYT9xju+Ey6v4TClEFpnlAuZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPwYSTrVaudTwnXijnCxY7C71aJu2vJs/sK+mTSF61VcEDKbTZ
	+D2R6bDxgm0qAX544wdY9HVHHXTwYYIO3WF8qST+6WC9dd1h0VJh3zKK
X-Gm-Gg: AZFdTZd0yG5OVHI6SIoDakOg0szl+67nQab2SEqMev6Yzq8h3rNSOtyGWksdDKX8JKc
	uKEiE818yWgISd1mRNt0rV5kNiCvnSvSXeZj+m6Yxcq1lxJnzW4vFqGbQJApQ6qw1UEfEAcG9KU
	HJzWA9vQ+JA+Kg1NkKZit4OBLK2OQforv/o4B8CVgaCTvyfFe8xS9Swn+1v051sxitD2zGm+GNu
	L1UiVg5J3P+2w8kiLhgoUIS1M1fuXlgnnor06pC4ZGl7EG9Rfg43d7TKXkX5JQGNS/77TP8k9Gp
	PMYzBkL+b6dphUeXAdEZIy2MD7GA/q/vvTZfeWp6cuc9f2Nhf41TR8wNyAIthdFgwAYA65S+THG
	PkHyS2yZ12u2O2ER/2QZre+/aIdydMOE+t7x0D00LwNQM47GZb8ZHYSsJAUiCnwovbyfIRxmU8R
	wUcIo1a6lpMqUWw18rlC6R912mJTePmX5o96xPqisHjeQydoI2K8pOivPBD1n2ggg19tBNmKkfD
	9+sMRgWaBz2Dlo8OjesAe3gakaC9HJEK91Q3O2ttfak7uGqRYDwJB1vOoEwzQA6UeCqDIcImE4Y
	hNIZEXJocZYf+tOA6AO7a/cYq6NxFFiaIKo=
X-Received: by 2002:a05:7300:2145:b0:388:1c1c:1daa with SMTP id 5a478bee46e88-389fc98da4dmr4930799eec.35.1797174460789;
        Sun, 13 Dec 2026 07:07:40 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:40 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-mm@kvack.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [PATCH 3/3] dax/bus: fix self-deadlock when devm_add_action_or_reset() fails
Date: Sun, 13 Dec 2026 20:37:17 +0530
Message-Id: <2eb7b4c2051bce0d1e97903eee938e013cbdd4b3.1797170921.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797170921.git.ritesh.list@gmail.com>
References: <cover.1797170921.git.ritesh.list@gmail.com>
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

__devm_create_dev_dax() runs with dax_region_rwsem held for write and
registers unregister_dev_dax() with devm_add_action_or_reset(). When the
devres allocation fails, devm_add_action_or_reset() calls the action
right away and since commit 6f6544f27e41 ("dax/bus.c: fix locking for
unregister_dax_dev / unregister_dax_mapping paths") unregister_dev_dax()
takes dax_region_rwsem for write unconditionally. The task then waits
for a lock it owns and the bind never returns.

Use devm_add_action() and undo the registration by hand with the lock
held. Basically the same steps as unregister_dev_dax() and the rest like
the ranges and the last reference released by the common error exit.

Fixes: 6f6544f27e41 ("dax/bus.c: fix locking for unregister_dax_dev / unregister_dax_mapping paths")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 drivers/dax/bus.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index 7c750665ae74..be0f2bf23302 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -1539,9 +1539,12 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 		goto err_put;
 	}

-	rc = devm_add_action_or_reset(dax_region->dev, unregister_dev_dax, dev);
-	if (rc)
-		return ERR_PTR(rc);
+	rc = devm_add_action(dax_region->dev, unregister_dev_dax, dev);
+	if (rc) {
+		kill_dev_dax(dev_dax);
+		device_del(dev);
+		goto err_put;
+	}

 	/* register mapping device for the initial allocation range */
 	if (dev_dax->nr_range && range_len(&dev_dax->ranges[0].range)) {
--
2.39.5

