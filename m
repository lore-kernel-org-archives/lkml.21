Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885847;
	b=Ud//3lOvjMOBklXWejFTn3OBI5ei4h6BI0YfI8K/dYm1eh2JLXCWZbUnBCj5+JkRv6nb
	 uG/gIxTDAQug8F+cFi0koFwRXVAqxfEi/gzFY1qA4DcEGi9JL7NCkm0Td0hnyNq9f2JOB
	 Ncv4apem0HUC2gmpwaaP0syMmYd9i793OucahlEdDHnJjBkxp+oxqbA3K1Oy/FMGfts+H
	 o1Qlz8j0sp59XBAiAbo4NhDahtPuSiBvAVMXRI12Yzsv9UeQdvB2cR95YexEqJcQzBWRJ
	 WjlEELJIXSdcBEnaBht2IE4d+0A6Hy3THjADEhXihQFJjo2UaxrsYt+doyvj7p5HnlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dTiVwDH2UbjWsBp/okMgFnyu7gQjDipZNvibbtWaQZM=;
	b=p9bRehD61ZfDEAQSiymMHcLzvYPl7TOSO7aqrH1cDHiGxthmI6NvwiRzh0TlaMaYGL09
	 97g8k5uxdetERzQMPAtldQOMY8nqpDg8nVQ8V6SzssU6X9MS3Vci+veLpjBtO11vlYnlX
	 FO2GpxBkzkwDmlGUJX/wBBK4npLrSwcNHJGJO2AOcBbmLbzDGh7x/JgytPxpwZVO9G+tg
	 /NMAwd4iJmXV85mh/bO7kE404KiKuoBnsSh7o48jeXtoqove/JY5Yg7fPkfrkVOU43PPn
	 bNZ2oaIMMyRXpwDHTTumCaA4GBpVHsmzwrbbVIHPdEJiS1cuudJEXo1dvr+q6etWPJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k8XYfr3u;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07FB606A685
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C07FB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k8XYfr3u
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso154029eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797885846; x=1798490646; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dTiVwDH2UbjWsBp/okMgFnyu7gQjDipZNvibbtWaQZM=;
        b=k8XYfr3u9LOwllDEX4KxhQpXaDn60UdGFvLqSJ3NOtwcIVX4BaG/VvvWLP0rufphiR
         oG7tusLFCy3yFSzT6KG5aI+iyKaem3zrNPsIJSVHlXT/bPZjZrTkgbvrfmOJL5GXXEpZ
         yaCDK0DFKAAeTiBzIuQhzAdwC4bKzZdKIGxQE/c/ftZH8KgSIyAgI1N7BEr3cjx7MkWq
         SS/RQ72EgNOiSoSD7ZBs1wxwULCE4ddNS7ugGFD/Ks8XDpkxh9OQxdMurBhZ/YnbqM2w
         RBGpFU143Ji1SwzUiHncvGNzdWOiXqqSV+xWEN1FIvkBMDGXPmToh26l0xMoWdVf97tK
         m8ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885846; x=1798490646;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTiVwDH2UbjWsBp/okMgFnyu7gQjDipZNvibbtWaQZM=;
        b=sKVuN2uFTit3XFnWSzBg+73jKLNoECfX0KT2+286Z0xPzpk2qwnquSr0jwF/H/VJ9c
         yMs2pHaV6IJZ+j6g2qJsrrFdO8veTmzZHDDPDrjAjaRzdeVHIJBL9+sE1wtxIXAlPnae
         nj/UDR1iJvdm86/i4+pQ/WzCZ4vvD7OcULhy5r9Zt8yKpX27406T94WC5iCnVB9REgnM
         Mz6+o3gRZsfDvz9Tw/mCPg3Jy3V5OkiQOkNp2jJBN2uRN4I8vg9rIdURpR3575e5N9Id
         Xn93earCewlnCLcs5CUKCDcFIjVA33nCt54GAJborkuH4sHxFNzYuWebpHK/yQvCHS0b
         NhsQ==
X-Forwarded-Encrypted: i=1; AL+hErEIc8b0jg88YY/jFFYlbMttSYgnWAhko2yPx1xu7XdG6p88GLjZ4JHVfGqc62f/vzXkbpn4KqaoUqRI18Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKCY2W0HraRqMcd23uIDtEiqPDbXyS+UPKIxMqrb1ohOJNMJRr
	W/EbDCAIRHDWhRCmVxa/eGRy/E7XP25KfhhbcT3ixqio2NzQdxcYo5RKpjIuTOchAPnQ2TnL675
	S2ORfXJgesEECf5fTwPF6v+CISFGC7A==
X-Received: from dldz10-n2.prod.google.com ([2002:a05:701b:418a:20b0:1b9:56c:17f9])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:2f9b:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38a9a4dbeaamr11557423eec.20.1797885845588;
 Mon, 21 Dec 2026 12:44:05 -0800 (PST)
Date: Mon, 21 Dec 2026 20:44:00 +0000
In-Reply-To: <20261221204400.3701054-1-samagazaryan@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221204400.3701054-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221204400.3701054-3-samagazaryan@google.com>
Subject: [PATCH 2/2] i3c: master: Guard against NULL cur_master in sysfs
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Lakshay Piplani <lakshay.piplani@nxp.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

current_master_show() and hotjoin_show() dereference i3cbus->cur_master
unconditionally, while hotjoin_store() reads i3cbus->cur_master without
holding the bus lock. In addition, i3c_master_bus_init() only verifies
master->this after ->bus_init(), which allows a controller that sets
master->this directly without calling i3c_master_set_info() to register
a bus with cur_master == NULL.

Return -ENODEV from current_master_show() and hotjoin_show() when
i3cbus->cur_master is NULL, read i3cbus->cur_master under
i3c_bus_normaluse_lock() in hotjoin_store(), and require
master->bus.cur_master to be set alongside master->this after
->bus_init().

Fixes: 3a379bbcea0a ("i3c: Add core I3C infrastructure")
Fixes: 317bacf960a4 ("i3c: master: add enable(disable) hot join in sys entry")
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---
 drivers/i3c/master.c | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 409545a6eda3..a4fbdbaef83f 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -630,8 +630,11 @@ static ssize_t current_master_show(struct device *dev,
 	ssize_t ret;
 
 	i3c_bus_normaluse_lock(i3cbus);
-	ret = sysfs_emit(buf, "%d-%llx\n", i3cbus->id,
-		      i3cbus->cur_master->info.pid);
+	if (i3cbus->cur_master)
+		ret = sysfs_emit(buf, "%d-%llx\n", i3cbus->id,
+				 i3cbus->cur_master->info.pid);
+	else
+		ret = -ENODEV;
 	i3c_bus_normaluse_unlock(i3cbus);
 
 	return ret;
@@ -716,16 +719,20 @@ static ssize_t hotjoin_store(struct device *dev, struct device_attribute *attr,
 			     const char *buf, size_t count)
 {
 	struct i3c_bus *i3cbus = dev_to_i3cbus(dev);
+	struct i3c_master_controller *master;
 	int ret;
 	bool res;
 
-	if (!i3cbus->cur_master)
+	if (kstrtobool(buf, &res))
 		return -EINVAL;
 
-	if (kstrtobool(buf, &res))
+	i3c_bus_normaluse_lock(i3cbus);
+	master = i3cbus->cur_master ? i3cbus->cur_master->common.master : NULL;
+	i3c_bus_normaluse_unlock(i3cbus);
+	if (!master)
 		return -EINVAL;
 
-	ret = i3c_set_hotjoin(i3cbus->cur_master->common.master, res);
+	ret = i3c_set_hotjoin(master, res);
 	if (ret)
 		return ret;
 
@@ -774,7 +781,11 @@ static ssize_t hotjoin_show(struct device *dev, struct device_attribute *da, cha
 	ssize_t ret;
 
 	i3c_bus_normaluse_lock(i3cbus);
-	ret = sysfs_emit(buf, "%d\n", i3cbus->cur_master->common.master->hotjoin);
+	if (i3cbus->cur_master)
+		ret = sysfs_emit(buf, "%d\n",
+				 i3cbus->cur_master->common.master->hotjoin);
+	else
+		ret = -ENODEV;
 	i3c_bus_normaluse_unlock(i3cbus);
 
 	return ret;
@@ -2566,7 +2577,7 @@ static int i3c_master_bus_init(struct i3c_master_controller *master)
 	 * The master device should have been instantiated in ->bus_init(),
 	 * complain if this was not the case.
 	 */
-	if (!master->this) {
+	if (!master->this || !master->bus.cur_master) {
 		dev_err(&master->dev,
 			"master_set_info() was not called in ->bus_init()\n");
 		ret = -EINVAL;
-- 
2.98.0.rc2.307.g244b56dba8-goog

