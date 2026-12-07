Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609410;
	b=P7kesVGUpzMBSwZ37jdHYdYCTvuSDrY2YMx8za01w7TxLIKfNYwHVpGzGGo6v74AyJof
	 FN7nCGX24Oen94Ig4l0Me4TgsRFfBWcCo9tn59xZbC47nDp96bquEJERNygwBcb9LlI3v
	 W9I+q4TBsG7V00HS6teKoy8xdlbnk4j8UUrVbIzF7/nR6lApfeG+dW6LzNdod2MISdzTP
	 TwTm4dHq0sQwSAOyuwp5SiUgJ7nUtL7cSh1zgo6Ies7+YTXqNyYmOyNFHAjsgUUWEiM99
	 Zf7qRAp6zdOhlaK18O8/msdJau0KwTi70ORhJgbJ4SprgDd8a78E25wctREtFWmlDhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MQXwx+vrQOAwkKBusn6JzHY614XRW2x8/L1eQ2czkyA=;
	b=OqjWp5SfLPJtxfRrLmrJPoiLCOt1nZY8mN1QozNN+xTRyYRRVE6yzTRKtygzT7YkT0g0
	 8X4EW5B7GlVcyLZDbZdxy4GV749yGR85UnzVm+/jhGGxmBiDPG+yWcZJjalgJNaXesXmb
	 6P3DypndQoK1VrC+WlJokTjsk+Dg1fqrXya9u4xOPw39bi9c7AIQhh5TeC3dR3Z5Y0ouT
	 Ee6fmqla/5YtrVQoPjC3qgdyJkCSt/TMn5TiY7UDzmxichhBVchttX32ihTPTvwSdFw8K
	 0jm5Dzt7ebFvQ9/9KGVgI62m/rfUTI+p40aAbZreTklRaYcbj/Jivk5jSmdf0bqVYNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGbzkI4x;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7F5606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B7F5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGbzkI4x
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b546061d58so6480934c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:10:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796609410; x=1797214210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MQXwx+vrQOAwkKBusn6JzHY614XRW2x8/L1eQ2czkyA=;
        b=ZGbzkI4xLHGy28u/2uuxSF/X4gly1MEXpQ1yvk81LjzWkuz3Mh7aR/7VUphB4Kw/UU
         jahCvk25GAxLW1l9GXNkcjrNG4+o7hR7//fGtDD9LFvJCfNKd0UM3qQC/m8v+xLRpZiM
         q7smTwIGSKKOY/RmxxIITGjWkvIoE71xChMgF1wTlPUJJWiPql3R1xOXCfJs9QpRT6da
         jxH8157isDNWuUJUuhWZuOqqhXHb+4spChMMyDp4pHgiz4YrbhE5wmCbep0OtNGt/XFe
         OPYnHRg6Pz8Rh8x5RKWiawHmC2C62f7sm80VAlhcuUzPB/5AigWPWcEauD8hM5i8zzWp
         5jDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609410; x=1797214210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQXwx+vrQOAwkKBusn6JzHY614XRW2x8/L1eQ2czkyA=;
        b=T28Ra1Q6bS8xHvgQZlRX8ELtH5zGv+uPITsIrSi6wbLevKuqRBPOQrwkLwaF0q2Ygt
         Ydc5IqU4xkPTlH6t49NNAIgy3RbTPdXnSHScwR+xQNiEc5gnD8gGMLh5/Tlw18MuHQCI
         XFV0GA+vL0rxm9YBhyOSAdUWYnsvGTAXoiYa6eYJgGpUoNfG2wz1NChYOFqUW35QndCJ
         vlJSO6QEENsH82AYPSau2n2vTq4Qoqshb3JYTTcMbP5Lt8yVVD5Ysw3fD5587pf8yaM7
         cogtI/Yu/L973naP8NprsFyOhWoGCVC4xVQktFuh7BQuew77ZtlpDMcJhDNHh7TbTLp5
         zKeQ==
X-Forwarded-Encrypted: i=1; AL+hErHOQqnH6deSqj1CIdEJztMU2N3T6MRIHRcEnO4oWusMpBvPWQe2ww0XYWIAgYBp5W5ZbZAmKzqfWOSHcOA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DdlJBivERVCYgxGwcU3wHzMP9kiza50lE+DdFHjvhZgGNYU7E
	tHgGxcrfzAGgL5m3dE6JHmCK6dmre9+LSdoyh9D+o2QnAsYWr9bC54T/
X-Gm-Gg: AZFdTZcCpzaC5YbJCR6jJER4SLCX4xNKnVJQ/0G6LM8qxNLaFgAZ/gzTSh65a/415xh
	kWpsvVyJoIgKOtWp5ZNGPIe4M78ceMPJLsgzm1r1+zIQCaYplnaVBqc3hCHHL/qGF874/HKl2yc
	RK501XaAT5KE1RxOcMY9n8c46oVSAPNEByxDmtViU+Ti8n0nZIvJ+n37UeO+zhzYFeqdDwMpXkg
	W0YjIa84rzuF1oEJdIcTkqE6Vv7k8b86JW+Emj5g63xx3iPb0uEBCkzT2o2IrewP4uXoQ2pCel4
	GBXp8geujueCVOgH+me7IlVLXd0r12x6Q4cBDc3n8RG23Lzc+hyDUz5seD5fS+arbD21lEYykrl
	QlblTFcFnVRXU8hZ+zKo/zXTG7ipWIwsAojPZsig0WccuuqUICOyrEGvPkOddzZV3uy9vMkyHp7
	KVyY3byTpdy8fSOlN00K4eGY7uWFu2pw2V9s8x1eVpJ7zujFUONPpbZkS6RcepBSOQIdk658lsR
	5WBTK8srMwiqOPfjc/neZsx+GVdeY8fobKfZbWd4aSNAKrrOlCaDrtVcbsir6O8UM4j4IB9qu3E
	TJz/QPlWImUTxI0pt3QjdWvXL+dyAxvxexprGSChhvGJsBqD7qzNtJ0AsWGF
X-Received: by 2002:a05:7022:b148:20b0:1b3:a8a3:c6de with SMTP id a92af1059eb24-1b5d705a135mr9172654c88.5.1796609409495;
        Sun, 06 Dec 2026 18:10:09 -0800 (PST)
Received: from dell (133-32-177-1.west.xps.vectant.ne.jp. [133.32.177.1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm30857333c88.6.2026.12.06.18.10.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:10:09 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>
Cc: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] most: usb: stop link_stat_timer and poll_work_obj on late probe failure
Date: Mon,  7 Dec 2026 10:10:01 +0800
Message-ID: <20261207021001.3094853-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

hdm_probe() registers &mdev->iface with most_register_interface() before
allocating and registering the optional DCI device. Once registered, MOST
components such as most_net can open the interface and invoke
hdm_request_netinfo(), arming the self-rearming mdev->link_stat_timer
which schedules mdev->poll_work_obj.

If allocating mdev->dci or device_register(&mdev->dci->dev) subsequently
fails, hdm_probe() calls most_deregister_interface(&mdev->iface) and
returns -ENOMEM. While component teardown calls hdm_request_netinfo(...,
NULL), that only clears mdev->on_netinfo without stopping link_stat_timer
or cancelling poll_work_obj, so release_mdev() frees mdev while both remain
active:

  BUG: KASAN: slab-use-after-free in link_stat_timer_handler
  Write of size 8
  Call Trace:
   link_stat_timer_handler
   call_timer_fn
   __run_timers

On late DCI failure, shut down link_stat_timer with timer_shutdown_sync()
so concurrent hdm_request_netinfo() calls cannot re-arm it, flush
poll_work_obj with cancel_work_sync(), and then call
most_deregister_interface(&mdev->iface) so release_mdev() runs only after
the timer and work are quiescent.

Fixes: a4198cdf0c34 ("Staging: most: add MOST driver's hdm-usb module")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Found by code review and verified on v7.4-rc5 (x86_64) with CONFIG_KASAN=y
using dummy_hcd + OS81118 gadget and a MOST component arming
request_netinfo() and failing DCI registration: pre-fix hit
slab-use-after-free in link_stat_timer_handler() and wq_netinfo();
post-fix passed 10 iterations with 0 KASAN/timer faults.

Aligns with Josef Bacik's pending disconnect fix ("most: usb: don't use a
NULL device on disconnect") by using timer_shutdown_sync().
 drivers/most/most_usb.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/most/most_usb.c b/drivers/most/most_usb.c
index 6437733af..6e59df112 100644
--- a/drivers/most/most_usb.c
+++ b/drivers/most/most_usb.c
@@ -1065,8 +1065,7 @@ hdm_probe(struct usb_interface *interface, const struct usb_device_id *id)
 		mdev->dci = kzalloc_obj(*mdev->dci);
 		if (!mdev->dci) {
 			mutex_unlock(&mdev->io_mutex);
-			most_deregister_interface(&mdev->iface);
-			return -ENOMEM;
+			goto err_deregister_iface;
 		}
 
 		mdev->dci->dev.init_name = "dci";
@@ -1076,14 +1075,19 @@ hdm_probe(struct usb_interface *interface, const struct usb_device_id *id)
 		if (device_register(&mdev->dci->dev)) {
 			mutex_unlock(&mdev->io_mutex);
 			put_device(&mdev->dci->dev);
-			most_deregister_interface(&mdev->iface);
-			return -ENOMEM;
+			goto err_deregister_iface;
 		}
 		mdev->dci->usb_device = mdev->usb_device;
 	}
 	mutex_unlock(&mdev->io_mutex);
 	return 0;
 
+err_deregister_iface:
+	timer_shutdown_sync(&mdev->link_stat_timer);
+	cancel_work_sync(&mdev->poll_work_obj);
+	most_deregister_interface(&mdev->iface);
+	return -ENOMEM;
+
 err_free_ep_address:
 	kfree(mdev->ep_address);
 err_free_cap:
-- 
2.53.0

