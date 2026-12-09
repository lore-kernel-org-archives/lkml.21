Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806717;
	b=FZuZONLD5ZSExpqjfH4nM69MDxYjFMv6PvEYuuMdfcc2J0lAnrJlqCU/VZDSYt4yQUj4
	 3yCedk9Ir8hti4Ybwbo4A2VktNV/IzU638MUbF/lGO94+r0QvofUunE4N8Y775f9j3x5v
	 G6yq0k3wElPpDZU9QFMc76shFlFslp6ZFaJTh9sVqpU1Opw2e/62g0vgcuEiejb6E2BYl
	 CiWsrzZl9QtWdFcKbkZsr09SnHZpVV+bUnWW08ZIiu9QKpoMr34Ko7Cdd47tcM2ns15LG
	 XlL46m7+T3r5dBiw+xXy4lkB4Hq6VgHXkPGukk9Qr3Zhe2GSkhP5Q0faqjQsH/oUPnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806717;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=+hjKkKhTDkc7JKa0fFmUrEcwGZ19L7v6zXU/1q5Vvtw=;
	b=Dc8WvJn0nuFITLUZeJUxIJd7Ehfh4AVSi9FQsdx5d7FcrYQxVtBQzRV41Cq48arILbTr
	 /tstMN7hkbGT132Oc3BCW9KG8bFQZ2i4/Jj2FxIT/DSEbgjrFTaSlyGfzSGDO4WOPwdEa
	 RZmBt73bBkq9xKEPrF6SP4S7m8cA5crMnHYyA63afmdv4QsiMlewkb/l8oKQov69R8WmO
	 b7X2yD0aHTCez1W8fJhP+FLAskhmgZEUn5mgWet5Icg7MVS5ADzDCgoUyj93sXBfWT4XI
	 7G65nLC1mZndUwYFa1GkcpcOcM0tzXBIVWQPm4BGTHjV4x7KyCNL53e/vJnEW75Q/Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="DBL+E/mL";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D7AB606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D7AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=DBL+E/mL
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7049d1fb4;
	Wed, 9 Dec 2026 16:58:33 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] extcon: usb-gpio: disable the cable-detect work in remove()
Message-Id: <DABB68BF-9ACC-4768-8867-6CAA4B74D57E@stu.pku.edu.cn>
Date: Wed, 9 Dec 2026 16:58:22 +0800
Cc: Felipe Balbi <balbi@ti.com>,
 Roger Quadros <rogerq@ti.com>
To: MyungJoo Ham <myungjoo.ham@samsung.com>,
 Chanwoo Choi <cw00.choi@samsung.com>,
 linux-kernel@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25a069f3d03a1kunm7eb586a53b57a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGUxKVkNJSR8YGh8aGE8dQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=DBL+E/mLUoeuPQe/c+kMGKUGqRq532jcCZ1klaThEXFe1Nwc7Kp0t81MFgbZUuPYoV1nGsqmdfRQ+pfCEFBHfaSuVQWuT+QXuX7zKqLFmJFcfyHsXMJqr1vGzqJQsJkHJKgfyk4P3ggWSqWrBfO9jlIvvdBm4EjHKVI+eozPNbg=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=+hjKkKhTDkc7JKa0fFmUrEcwGZ19L7v6zXU/1q5Vvtw=;
	h=date:mime-version:subject:message-id:from;

usb_extcon_remove() cancels wq_detcable with cancel_delayed_work_sync(),
which re-enables queueing when it returns.  The interrupt handlers stay
installed until devres_release_all() runs after remove() has returned, =
so
a GPIO edge in that window queues the delayed work again.  The work then
runs 20 ms later, after the device structure and the extcon device it
points to have been freed: it reads info->id_gpiod and info->vbus_gpiod
and calls extcon_set_state_sync() on the released extcon device.  When
CONFIG_DEBUG_OBJECTS is enabled the kernel suppresses the pending timer
at free time, which hides the problem on debug kernels.

KASAN reports use-after-free reads in usb_extcon_detect_cable() and in
the timer path, followed by a general protection fault in
extcon_set_state(), when the driver is unbound.  An excerpt is included
below the --- line.  It was reproduced on 7.4-rc6 with CONFIG_KASAN=3Dy =
and
CONFIG_DEBUG_SHIRQ=3Dy, and again without any widening of the window.

Use disable_delayed_work_sync() instead: it cancels the work and leaves
queueing disabled, so an edge arriving during the rest of the teardown
cannot put the work back on a timer.

Fixes: e52817faae35 ("extcon: usb-gpio: Introduce gpio usb extcon =
driver")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in QEMU on 7.4-rc6 (CONFIG_KASAN=3Dy, CONFIG_DEBUG_SHIRQ=3Dy) =
with the
extcon-usb-gpio module built out-of-tree from the 7.4-rc6 source and a
stub device that generates GPIO edges and fires the two interrupt lines.
Unbinding the driver gives the reports below in 3 of 3 boots with the
window widened, and once without any widening; with this patch applied,
the same unbind produces no warning or KASAN report (1 boot).

A reproducer is available privately on request.

[    8.087688] BUG: KASAN: slab-use-after-free in =
usb_extcon_detect_cable+0x1b/0x150 [extcon_usb_gpio]
[    8.087690] Read of size 8 at addr ffff88800b947c48 by task =
kworker/1:2/63
[    8.087692]=20
[    8.087694] CPU: 1 UID: 0 PID: 63 Comm: kworker/1:2 Tainted: G    B   =
   O        7.4.0-rc6 #2 PREEMPT(lazy)=20
[    8.087700] Tainted: [B]=3DBAD_PAGE, [O]=3DOOT_MODULE
[    8.087706] Call Trace:
[    8.087707]  <TASK>
[    8.087708]  dump_stack_lvl+0x68/0xa0
[    8.087710]  print_report+0xcb/0x5f0
[    8.087713]  ? __virt_addr_valid+0x19b/0x300
[    8.087717]  ? usb_extcon_detect_cable+0x1b/0x150 [extcon_usb_gpio]
	...
[    8.089162] Oops: general protection fault, probably for =
non-canonical address 0x74200a4c000004b: 0000 [#1] SMP KASAN NOPTI
[    9.221010] CPU: 1 UID: 0 PID: 63 Comm: kworker/1:2 Tainted: G    B   =
   O        7.4.0-rc6 #2 PREEMPT(lazy)=20
[    9.221480] Tainted: [B]=3DBAD_PAGE, [O]=3DOOT_MODULE
[    9.226875] Call Trace:
[    9.227001]  <TASK>
[    9.227113]  extcon_set_state_sync+0x1f/0x50 [extcon_core]
[    9.227383]  usb_extcon_detect_cable+0x13f/0x150 [extcon_usb_gpio]
[    9.227679]  process_one_work+0x5a7/0xcf0
[    9.227880]  ? __pfx_process_one_work+0x10/0x10
---
 drivers/extcon/extcon-usb-gpio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/extcon/extcon-usb-gpio.c =
b/drivers/extcon/extcon-usb-gpio.c
index 680e925cc1c6..c8e7ebf26f2e 100644
--- a/drivers/extcon/extcon-usb-gpio.c
+++ b/drivers/extcon/extcon-usb-gpio.c
@@ -196,7 +196,7 @@ static void usb_extcon_remove(struct platform_device =
*pdev)
 {
 	struct usb_extcon_info *info =3D platform_get_drvdata(pdev);
=20
-	cancel_delayed_work_sync(&info->wq_detcable);
+	disable_delayed_work_sync(&info->wq_detcable);
 	device_init_wakeup(&pdev->dev, false);
 }
=20
--=20
2.43.0

