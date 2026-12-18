Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576621;
	b=hJsj8XWH9TJ/piB6LJu/h89OvPn6zouaSh+bXHWa6XedkfeSf3LLtJHXX6uhvTvd+eiE
	 Yf6xDvGEkqeUOSSNxXqDUHHJ6TqxYF1OtpnHqxDlcCwZmQCeWFMLcCt0fYvSjPLZ2qSU6
	 BA4lsbygM6MAEIdMiQQ0TWRbmcJrkK7WdYsLF06TL3RlZG7NHXdmPWEiUL910xS7ch4b8
	 fTD9jIfYQwaQslVoTJsIgtGradvXOC3vg4jFhA0d3yRsCeNr8D8OLcJokrnBQ2RDFvPrS
	 wyZYZnosklOu6HUVx0GLGj2uOW8uF5Vf1Tig0IyUjWBLGLQvAJDjZkJj0HmO4fW/TWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576621;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nxJNj4Q/vBrEC6bxg3l+QYE975GHb1v8uluuOGkjYok=;
	b=lIJE2OWYYn/efEAxJoY0dgNsenNRwCLI72qI5ILJq70o6hz7EVhTWFBEnuIwh97Zjbie
	 dLRzu0M4SAQrclW4cr3n9USu5WD992RcvMa80TeZ4o+wuucPONXd5mSqHnX/MxIcFivJz
	 jM9/1rmlPoz7FR5dkzrBuaH0EcbTKder7jZoY+WlPh8ahvzxXQwIIyXEivi2Dn4o0yRWO
	 Wz3bMcLagVyxUoGj3UcVSJ4ISIr0LP3SBnGU/J0i9BJLMKAZO6e79M18s5gt1kWLYwrjc
	 hij95NJQerqZpH20N10gXKgPw4oNh9AG1ULQZDzYgE1I0afsHUQ+RGB+vF2NMcvxY6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b="T+SCTN/k";
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D88606A686
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D88606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=T+SCTN/k
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id C43C0600008A;
	Fri, 18 Dec 2026 07:50:13 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xanibVD5ZEGH; Fri, 18 Dec 2026 07:50:11 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva130.nxp.com (Postfix) with ESMTP id BE21660004C5;
	Fri, 18 Dec 2026 07:50:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com BE21660004C5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797576610;
	bh=nxJNj4Q/vBrEC6bxg3l+QYE975GHb1v8uluuOGkjYok=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=T+SCTN/kihx87BEzHJBH6UbeBxlRMH0xIfaVJrViSq/gpAhRaoAZTBjV5KyFNuF6+
	 iQbhXe8n5nIiU2l1n/PYSxfemTWJk1L+iLauhpk0lT08NbNL0zmh0eR71FbINv3J6h
	 hywJZE4oeflt+F4KVjoN3S4ZNjAheVkjqSs/ChR0cWQAIZFC1+BxeE6MI9nCzugD73
	 2y7nQHzmaNUi7zEk3OwO1QWRqkNrdTMOxC8+aPejePdsYDsp9YlhbaUnZOkwk5Xkmx
	 +Y30YjWzeK7/D35AdBy9Jh0lAME9zAKdp+8sjpEpnV/KEiO7Alyvn4Xy3aw+gcM7zH
	 +URjzCWhN3qCw==
Received: from lsv03900.swis.in-blr01.nxp.com (lsv03900.swis.in-blr01.nxp.com [10.12.177.15])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id D943918000AF;
	Fri, 18 Dec 2026 14:50:09 +0800 (+08)
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: linux-kernel@vger.kernel.org,
	linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com,
	broonie@kernel.org,
	mfd@lists.linux.dev,
	lee@kernel.org,
	Frank.Li@nxp.com,
	lgirdwood@gmail.com
Cc: vikash.bansal@nxp.com,
	priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com,
	Lakshay Piplani <lakshay.piplani@nxp.com>
Subject: [PATCH v24 01/11] i3c: master: Fix NULL cur_master dereferences in sysfs
Date: Fri, 18 Dec 2026 12:19:54 +0530
Message-Id: <20261218065004.3915317-2-lakshay.piplani@nxp.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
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

Virtual I3C controllers created by the hub framework do not initialize
bus.cur_master. Reading the current_master or hotjoin sysfs attributes
on these buses results in a NULL pointer dereference.

Check cur_master under the existing bus lock and return -ENODEV when
it is NULL. Preserve the existing behaviour when cur_master is valid.

The hotjoin store callback already checks for a NULL cur_master.

Fixes: b0cfe49a2e3b ("i3c: hub: Add support for the I3C interface in the I3C hub")
Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
---
 drivers/i3c/master.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 9928c5dffb5b..38cabd832783 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -626,8 +626,10 @@ static ssize_t current_master_show(struct device *dev,
 	ssize_t ret;
 
 	i3c_bus_normaluse_lock(i3cbus);
-	ret = sysfs_emit(buf, "%d-%llx\n", i3cbus->id,
-		      i3cbus->cur_master->info.pid);
+	if (!i3cbus->cur_master)
+		ret = -ENODEV;
+	else
+		ret = sysfs_emit(buf, "%d-%llx\n", i3cbus->id, i3cbus->cur_master->info.pid);
 	i3c_bus_normaluse_unlock(i3cbus);
 
 	return ret;
@@ -770,7 +772,10 @@ static ssize_t hotjoin_show(struct device *dev, struct device_attribute *da, cha
 	ssize_t ret;
 
 	i3c_bus_normaluse_lock(i3cbus);
-	ret = sysfs_emit(buf, "%d\n", i3cbus->cur_master->common.master->hotjoin);
+	if (!i3cbus->cur_master)
+		ret = -ENODEV;
+	else
+		ret = sysfs_emit(buf, "%d\n", i3cbus->cur_master->common.master->hotjoin);
 	i3c_bus_normaluse_unlock(i3cbus);
 
 	return ret;
-- 
2.25.1

