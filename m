Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456842;
	b=oj2RdA90sc1+VDDD4yIoOi+mfZHFvhlG0dLDix6WPEvvvmK8QyLH/d2ugEUQLS5SD2C3
	 6RYPxHHg/hrehzZSm73nClU08Gc/3MLFm8wZoQaXeGGm02TVEZhxbUGfdP1oN0FJiZxGd
	 hX+p9XdjeN13zSu/SL88u1khybV4ydQVcirJG3acqbFK6bR5FRyioC6yjycVwtBD7pY7o
	 Pb2rcClN1nweC9rAG0cdw5BA8Gc6qskHl2pDcfUMkfoeigAJvfZF0oSv4Q5TzVGc7Xumw
	 p3KlGbTs95fytoXzdk5owgJqhGnMHoZ4rsVmaX9PNGqxJwsZW1BmF2gHyKJvYAsVIGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Iu25Z//mZq5SJqoFq+p1VQj4OOXpsRy7evI1xGknuLI=;
	b=u38NjNHKBAsddSLD5FGtJYa8Z+AnIeeGipsTsVNmqHyNQnQ5kVEcbNppZWhMaDMPyurY
	 06CcBSYEEeiEQfkvVyAtnHoeer7MoGCCdi3LdOUBR4R0BfouiJRa59CoAWHL3Ki5uRjxC
	 MihJwt6BZ52eNV+x7RmqwYeqOwbWXEp8I4do/n2G66JO5AjO94i/hBBPb9P7pwPizeWED
	 jJ2m3wwdDkF761dEthPwK/MsimvRFxqPUCGIkbz2psoseWDb82GG4TP6nSDx9fFR3RE8y
	 CwA+P6V6iV4vYUdXF9uSNV9c2ubtzdF9wjYbRFHg90NGPT+KjHtgzNhRqLCsT8Udb5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9aqjrY8;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AF1606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5AF1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9aqjrY8
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-89d6bd67045so2746614b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456841; x=1799061641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iu25Z//mZq5SJqoFq+p1VQj4OOXpsRy7evI1xGknuLI=;
        b=K9aqjrY8U8N62Xc5hrimTj6A+HFFFubTUN38rjg6bR6I1D5Jb9Ys+A2t71BWmV0OLG
         2W6BEzW/nE++PDkkHmn/kGkGB6nsR0Ie+C1c4hfwMB9eZEkaZVHUkpNiPiEwMVLr1H+T
         KMhYbWVHXqZ5EeLMUqATy3sULPbk1zq5ljMdcpnqHedCNDGphpZ2kO4VrdcYIeTpE+WM
         DF/hTahvFXko6+WI1GKrQUJx8LJGyS16Vzs+zD7CNpJbdYNlL8SuOx43oG7cOJRNLpgG
         ozEb9GMleaRvPtB/Mq4mGc7COUDahBEp9Idbo1E9tYXRcn9qhtMSS9NezWz0fBRs+tmC
         7n7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456841; x=1799061641;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iu25Z//mZq5SJqoFq+p1VQj4OOXpsRy7evI1xGknuLI=;
        b=qtxeGrq7+LpGXdc9MTkzKFCA3qRVDOuQATK+ckol33YqvRmfmKv5K6TG/Ul4Kd81VS
         3gQ25wKsfrfuT+57UY41u55nIZSzFDujsMdC1EFeUGnvyte/uI054FwPAc0grsvyzdJW
         qQu1RCjlKq83VOtUW3uuH/isM3+/N9et1xw9s3QMJuhAVSzI7pEKSEGZ54Fv+uiEDAPy
         nRli5+XXBkpuQbl8VfQtrSABpz6o+HcCVIhUM5oLClj4JyqkMfQGgmKu/9esO7tJKGDv
         p9O/lD8T9AKrsx9uscCTKneP4xSJwVEEeD7/SjIeOXqwI7XcarPWOSdACjXKAbTY/deK
         Gmlg==
X-Forwarded-Encrypted: i=1; AL+hErHh5ziKcw9vjFs94OZ4GItGDXXj9dAzRwYrwLgoK7VvMqDn8o+BStnAHz9/OTVbRbYVbQBd11XzO0QqeXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO6jqEIi08Fg2DNItZeZRbPmPdWzhrBdVJSQSzFplvS3QREqYh
	oaw2hpZx/88jpW5DUI3G05+gGpVuTzuj8NNyyY6HtQvoLLnbVDwO1dxp
X-Gm-Gg: AZFdTZcG9fh3c9EveR/TwqXIAjUVhAVvMgGyN0vGMZKtVSmcSH6m7shRFwQPUTyMDa6
	FGOqFE7ibMx49vitnzv9fw8kvtdheFsv/9XAr3RgE3f2cMK7MOxieqO9Xibf3N3ByQfWJP9jJay
	KM3SyoydSpW3HkbASxsWH32bt8+4k7jNMiWab9uiHe1ODTi8O/R+3hLDpJjtWS5foQjLcH1R/n2
	hKU0qvZw7tomNJJcagenGFT7QDcf1CdWdWFXNYfUI+yzUGG21PefZlohDpolhT1Ko24EVfLrVLr
	IFuuGf3TqUWJ58N+UuVMnV3IpyTgpb5ZqzROfUIA4+0qleTOxDFzgssW9wqrCwvRVfB5P1Wb0tT
	y4DAoW0sjgl6DohEdkhzFnhVAmghe/+REvdNalytTMJizNAeOn0j8M9fS8iykqmf5OSrLMwbRXc
	FgCaEGUpvPZSbdVPbTSOnFWOAvqTIc7gEbKOrq8G8wEbolu9Qq+xShAJ80Rkjc7pdf9vRZc5FNH
	wAp17KoIJywumjpri6S7/A7fSUtlJyMMFCDITLt+12Yo+WTDZzz9oTcxYVD5bvHG/D9sllAoE4C
	lR/UEhWfrZ8M3Lk6K65HI2yj0b/kurdD3MaB/SXD0Ts0I90=
X-Received: by 2002:a05:6a00:2d89:b0:8df:49d8:9c9 with SMTP id d2e1a72fcca58-8f26fc37df0mr11800961b3a.31.1798456841038;
        Mon, 28 Dec 2026 03:20:41 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987basm19725596b3a.3.2026.12.28.03.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:20:40 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Bluetooth: 6lowpan: Flush delete_netdev work on module exit
Date: Mon, 28 Dec 2026 18:20:34 +0700
Message-Id: <20261228112034.4114365-1-congnt264@gmail.com>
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

Both chan_ready_cb() (on add_peer_chan() error) and chan_close_cb()
(via peer_del()) drop the module reference with module_put(THIS_MODULE)
and remove the device from bt_6lowpan_devices while scheduling
delete_netdev on system_wq.

Because bt_6lowpan_exit() only disconnects devices still on
bt_6lowpan_devices and never flushes pending delete_netdev works, a
racing module unload can unmap the module while delete_netdev() is still
pending or executing, causing a use-after-free.

Allocate a dedicated bt_6lowpan_wq workqueue in bt_6lowpan_init(),
queue delete_netdev works onto it, and call
destroy_workqueue(bt_6lowpan_wq) in bt_6lowpan_exit() before
unregistering the netdevice notifier (and on init error unwind).

Fixes: 18722c247023 ("Bluetooth: Enable 6LoWPAN support for BT LE devices")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/bluetooth/6lowpan.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index ed6dd85e1b4a..317c1d6126c7 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -44,6 +44,7 @@ struct skb_cb {
  * The list contains struct lowpan_dev elements.
  */
 static LIST_HEAD(bt_6lowpan_devices);
+static struct workqueue_struct *bt_6lowpan_wq;
 static DEFINE_SPINLOCK(devices_lock);
 
 static bool enable_6lowpan;
@@ -792,7 +793,7 @@ static inline void chan_ready_cb(struct l2cap_chan *chan)
 				dev->closing = true;
 				list_del_rcu(&dev->list);
 				spin_unlock(&devices_lock);
-				schedule_work(&dev->delete_netdev);
+				queue_work(bt_6lowpan_wq, &dev->delete_netdev);
 			} else {
 				spin_unlock(&devices_lock);
 			}
@@ -876,7 +877,7 @@ static void chan_close_cb(struct l2cap_chan *chan)
 
 		ifdown(dev->netdev);
 
-		schedule_work(&entry->delete_netdev);
+		queue_work(bt_6lowpan_wq, &entry->delete_netdev);
 	} else {
 		spin_unlock(&devices_lock);
 	}
@@ -1343,6 +1344,12 @@ static struct notifier_block bt_6lowpan_dev_notifier = {
 
 static int __init bt_6lowpan_init(void)
 {
+	int err;
+
+	bt_6lowpan_wq = alloc_workqueue("bt_6lowpan", 0, 0);
+	if (!bt_6lowpan_wq)
+		return -ENOMEM;
+
 	lowpan_enable_debugfs = debugfs_create_file_unsafe("6lowpan_enable",
 							   0644, bt_debugfs,
 							   NULL,
@@ -1351,7 +1358,15 @@ static int __init bt_6lowpan_init(void)
 						     bt_debugfs, NULL,
 						     &lowpan_control_fops);
 
-	return register_netdevice_notifier(&bt_6lowpan_dev_notifier);
+	err = register_netdevice_notifier(&bt_6lowpan_dev_notifier);
+	if (err) {
+		debugfs_remove(lowpan_enable_debugfs);
+		debugfs_remove(lowpan_control_debugfs);
+		destroy_workqueue(bt_6lowpan_wq);
+		return err;
+	}
+
+	return 0;
 }
 
 static void __exit bt_6lowpan_exit(void)
@@ -1366,6 +1381,7 @@ static void __exit bt_6lowpan_exit(void)
 	}
 
 	disconnect_devices();
+	destroy_workqueue(bt_6lowpan_wq);
 
 	unregister_netdevice_notifier(&bt_6lowpan_dev_notifier);
 }
-- 
2.25.1

