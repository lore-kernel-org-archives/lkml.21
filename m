Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393790;
	b=YoA9sYIqk5YFzPsF41qn6rbcc5HLkeao5LJWleEVHuUOF0wQ7FifuBQsqUPTrq2bkj3m
	 pco6NB92AG0eWACf2RQx2rQkQvfHuD5l3P+zNz5vCZvsesDUHEnq6n6z6i6I6UCQP8AY2
	 v1lSVDZzwTV1ckCqfkloLqtQJnj49+YZKVlMmMgl0xHQS9Oh4og6pZjHydCSBTWGoyvEs
	 k8YQr3bQMqsQURU2lZ0MdyfDw+cfFIoDv/931HCT+33Glciq+nJCGgeLM/FJWTZKbq1im
	 Lt4kgE6juRcpYHScL4pDptavDW6qRrkuei5m/CNetpS+9i9/QFvO9REdHxABKDuPUQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VLGf9u7c7A102UqJ5lZze9NAfJrbIB5Xz8DKrNTC0GU=;
	b=TfjjkMrLC7Zv1ZD0QxMYuRDeGPqBoiz82HWM99XErgsmHAJHs4P3vqH+h89rAVar11CY
	 fO1GPOa+Rq6X1nNnTQcOL6p1v2W5T8WMwaM0mDaLGSMiNO+DcknGBEbH97OI+jk2SivnH
	 YHdn2LtGm2FoIuG7Rxz8YF5gGolg/HaPEEUhjRHIrQ9xfeVHruYNv6tzBneIhDr+mFdcM
	 EdcU1i+VVtFUDTdzL7LyHJKtw7oTKwf5/YeapaCeygieKoqIyY09IzW2IlAkTQ+tHMnn6
	 tTb9zuysPCCL1xatH90emtFGG1ncDaTPYWPEQzrG87loc4X+gVeI7uhJUj0w9O15Tdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GN7Nye8O;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C65606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C65606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GN7Nye8O
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so1357635eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393789; x=1796998589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VLGf9u7c7A102UqJ5lZze9NAfJrbIB5Xz8DKrNTC0GU=;
        b=GN7Nye8Owgpn2rxkD7TGF3HoWuJx31OHMOTLycyWV7k7052ixVtkRB06yBJo2ziyRw
         Rp0hupSrAmJQzC692njcx1Z6nTxaapXd+V2KphSpMoDtUHiIEfGr36+DIUNL3/64ecQX
         Rbmukplaz8m1FdZxvPFtx7AeVHO42SMkyWMSRHrLLnCOAOD5RBgh3qMV3krMTm4wPaCL
         CCYYDwa7dvqDEKp41s1s5b4u/+qrIjSFw+sMOeFpC4oPqQb1v0lRuhS0Mw2Gv13pR4hq
         jAPD2jpGBq/t7CIgKQGtyHc4VRHlVfqm1DWHjRgpXcR4ZLx07irSIn5BZM0DM5BhdxUl
         I7lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393789; x=1796998589;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VLGf9u7c7A102UqJ5lZze9NAfJrbIB5Xz8DKrNTC0GU=;
        b=ypjBxTKOSRKjX6J9Jz8tYQXKnepextW3OyQHwNwGz8ZzBKiGZSFkBQHqzQPzIEoOq8
         Z72FFn8JR5Zk/f7ucwa5dJkmXxYheRDE+aoguXo8GmBwiHha5nw6YhDyWSw+w3M9Qu2P
         iwJrfzsPnwyiDT9+dc3S0EC4l4jANiTqwUXj+MkUoqVeyt6XBhf72YLmfVqVVtJaHP19
         L0EbEBuo0bfxnXe5Cmwvn30lGpzvvw4nek3ygTku3h7//pDerGTvtcaV3FNhzUWX+fgR
         hJ5LiaXLgE/08Uiphjn42VbH7xuIVw6d3suFK9wDtG5o/nNi+35Fi4gkNYroneViK3ju
         QQMQ==
X-Forwarded-Encrypted: i=1; AL+hErHrFVbqllIgcG7wN+1rhpEBR2Zo2ol66HCXQnCrtmZwbzSyk36nfz6WKgeg7Fmdui2r37ZCBfBVg7H7LaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKK3r+4wj7HdGQaKZlBXO68A2E2tuerJC+76oRYD7HfA5QHQgh
	kXp92Fh8HhGX5OpQaazcII6nwMhxBIICkPG/cZUyBSKIuQ7+NgXMAJEn
X-Gm-Gg: AZFdTZfRoOdkixiO5JMoVsxxqdaOk+AJ8+st/mnkdQepzt0q0Wb+geOdQXJ0wq30+4u
	v2FAz2ByDqcU9JUcUg62ncSTjJ4ShPadvfGXUNH5QTvt/yWKzgr7Tmstfju/shUgBlWHmiBNg4h
	py/Fv1LUscK6PoyAwlDZ7GwVGma6Tl7pk+g6Yc8LbI5G0N86KDdRsULoe0zOdYCYqvMKHHKAXr8
	pOe9FP7DUrsAueG53mzFAQ7ddJ4tnmrYTbqg9Ody+9Tnrh5uPtOBOq7JhyI1leNX8kSfeQJPJpY
	wee7VSQzvY00puT5WYOhZI1/t6/ZtM76PAW+0ebkGI3i6zjAISyzN53mSXKyxoaXJ85q5lARPMR
	J/Mr7Vb5EYSaMeFgG2CkgglgYd5tUvtZHNXzH8Ql611od1dICLWsplyE0zV7U99rslnOuUyGl3r
	IGhQecRsKJZlfddKhs/sZmRdeApyV72vcuGsGpoLWN/Hh88UxBzO+z67gxAyRhtTBdv5gkQPtfs
	fSFF1dQ3p3OypZUG6YOTy1+oHJhqbSrMGDMDObH+BSchQnVhkZ8GydrmCLOjjO9wSI2x3LK1gry
	T82ERaIe8Qiee0dJrSaS7xqFqe3agKe52glYzE9ZFM/lqqT/3PlWYLAd9Qm6xEw01lM0/BZhj7V
	fIkjM
X-Received: by 2002:a05:7301:3f0a:b0:387:4f69:3c1a with SMTP id 5a478bee46e88-38752018ef9mr3003800eec.1.1796393788921;
        Fri, 04 Dec 2026 06:16:28 -0800 (PST)
Received: from ThanhNguyxn ([2001:ee0:4101:4a8f:904c:6010:5c68:d210])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm9702261eec.0.2026.12.04.06.16.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:16:28 -0800 (PST)
From: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Jiri Pirko <jiri@nvidia.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+a104228f8a378b00e6ad@syzkaller.appspotmail.com,
	Thanh Nguyen <thanhnguyentuan2007@gmail.com>
Subject: [PATCH net] netdevsim: allow reload_down when current netns is exiting
Date: Fri,  4 Dec 2026 09:16:19 -0500
Message-ID: <20261204141619.1630-1-thanhnguyentuan2007@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

When a network namespace containing a netdevsim instance is destroyed,
devlink_pernet_pre_exit() reloads the devlink instance back into
init_net. If debugfs dont_allow_reload is set, nsim_dev_reload_down()
returns -EOPNOTSUPP without tearing down netdevsim's per-netns
notifiers (hwstats netdevice_nb, fib_nb, nexthop_nb), yet
devlink_pernet_pre_exit() still moves devlink_net(devlink) to
init_net.

Subsequently, when nsim_dev_hwstats_exit() runs during device removal
or reload, it calls unregister_netdevice_notifier_net() against
init_net instead of the exiting namespace, silently failing with
-ENOENT and destroying hwstats->hwsdev_list_lock while netdevice_nb
remains linked on the exiting namespace's netdev_chain. Remaining
teardown in cleanup_net() then invokes nsim_dev_netdevice_event() on
the destroyed mutex / freed nsim_dev, triggering
DEBUG_LOCKS_WARN_ON(lock->magic != lock) and a use-after-free.

Do not let dont_allow_reload reject reload_down() when the current
network namespace is already being destroyed (!check_net()), so
nsim_dev_reload_destroy() cleanly unregisters all per-netns notifiers
before devlink transitions the instance to init_net.

Reported-by: syzbot+a104228f8a378b00e6ad@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a104228f8a378b00e6ad
Fixes: 6b3e73774815 ("devlink: fix reload error on netns teardown")
Signed-off-by: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
---
 drivers/net/netdevsim/dev.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/netdevsim/dev.c b/drivers/net/netdevsim/dev.c
index c6b17b387..f016a97e1 100644
--- a/drivers/net/netdevsim/dev.c
+++ b/drivers/net/netdevsim/dev.c
@@ -951,9 +951,10 @@ static int nsim_dev_reload_down(struct devlink *devlink, bool netns_change,
 {
 	struct nsim_dev *nsim_dev = devlink_priv(devlink);
 
-	if (nsim_dev->dont_allow_reload) {
+	if (nsim_dev->dont_allow_reload && check_net(devlink_net(devlink))) {
 		/* For testing purposes, user set debugfs dont_allow_reload
-		 * value to true. So forbid it.
+		 * value to true. So forbid it, unless the current network
+		 * namespace is being destroyed.
 		 */
 		NL_SET_ERR_MSG_MOD(extack, "User forbid the reload for testing purposes");
 		return -EOPNOTSUPP;
-- 
2.56.1

