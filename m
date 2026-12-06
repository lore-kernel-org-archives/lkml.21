Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562980;
	b=qB/vrgzBt3iC6Bt0lHrLH8URzqH7yGaiSnugPr5jJb11T0We3eJTGE5pV2K0C+dpbIRy
	 MEvsvh7bsj1Vow4nguJrs7ldvKb4aYXn8uMw96d3RaR4DQFH+vpAEhMRD3fYRgl3I3hLp
	 o4M9c8iyZ2XGCgiM271mFExS/CP6yNhRcTqQJNsH75aw/er13HelqzTXfbaDidJhjjLxo
	 Bu0ODaIFyquAQN8wM55dnQ5hn72plPhSg1KyJlGBkqgndIGP/q70BbkmzMgIHa8IFmmow
	 aRWb2JC4fPI186Fnb1llJo24AEUuvNtt+p1t7WA5pCuyEaVJ32IRWi9R7UdCgvG9tKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KbER1wiVyTw0DqtdExwVBea/fQeQ/Dk8ayx1u4XEPws=;
	b=0Rz5QgK8dWCJgbiQpk3G9miX9GFS79irpB2qdLUl1jEjceZNT4KP0HONRNKun7uR4I8K
	 9X/CjNT6u1CIE3IPudC0PgWUbG0zw/PEIwRuEIBR4BlrITf1vHkY42wG26hThHNTmDtYC
	 pmExgu+9cFT/qI/eq6qs33vSVfXsEF9dH2oBLPFe6jlftyPnmztB884tYq0clkzP6V2Eq
	 wgnQXuQl70Xm8OboktQszHHytEN57zcty6vJCDzdztj+1+qpl8J5K9WT4PYSPTD1+WQp1
	 7IKzKb75dTmv8DPIZBPDkdj0I7w5MNEFbWpcP0nbFtkeamJER4CnncsG+LWFGoQkucA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AZKFomG/";
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF48F606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF48F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZKFomG/
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso2873871eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796562979; x=1797167779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KbER1wiVyTw0DqtdExwVBea/fQeQ/Dk8ayx1u4XEPws=;
        b=AZKFomG/OAn+DosqoxliHLALzw57OPOt+guUfNrTk82WMpb+JsC/BwnrYKtpbz2emp
         PZoFPUoigr1hqHmEfd2Mj5OwEoVdY4J4aM+3Coe/uOZRfrshMPPuenQy+TaSwFBo29/C
         mT+R7xzy+NyyRTSXP7vjqaDceoGois6L6/5ZENQgpDKFx404PXH75MY1d+XCfqhTSRGu
         +m4xZi6KyxZp3WQR8YJbswLRLrkUyg5RmVvYLvLjdPHWryExxx/ppEPBxKds/Ik+wfm/
         9PWspW1Unugdy8NXIIGYX5lnYbfNmEIZ2y1lwdnwa7EheMJL564su98HpVkj3BxJkSfh
         I7wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796562979; x=1797167779;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KbER1wiVyTw0DqtdExwVBea/fQeQ/Dk8ayx1u4XEPws=;
        b=LzQ0lZObntMHEWa9JCZMjmzvGXeFTA7gdjbDyJqbyiHpxwaH9ksDa8jGcBjnijAQiy
         hANOgg7Jnk+cDDlKtymJLs2zEa6cHYSAUHcaEi6AoVlfveQXaFqffgcEfAiKQpPjglpa
         Y2kqUVVYVz/61JcPZooS8bIbVRv2q4itthUQHc52CY8u5DN+Tgz6NkjRwafh89PpZkJo
         jenys0basxarNgOcLuZk3CFNaUdrkINVT9WsSgPD70HAXaxrhSRzguzg8ZVFSYDFWM46
         kBPmVWMZ3DeUA0b6T2pukpVaFXjQmhYjemO7MUBrvfMr5qJjhQ/tYwQiINb+KBeFqlIE
         qWpw==
X-Forwarded-Encrypted: i=1; AL+hErEmwcZJGj2/mbhQ814kvPWBUuNhXi9UC2W2yCODaTqBlGXXQvXQ311BpUHOnfcaCNeYFF650l78+CgdZIc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHXcMuVrKDVEhX4mGKwKs47sLqbSJvlHpkCKQUzk0CI7a36bIh
	ukHagBAWZTig28QnXoA2xPXULA+R02nuZqT2jq81Wa9/2U5r+mK8YEDd
X-Gm-Gg: AZFdTZc38xKcljC3Zd6gBrjBIEnmH0pDqdiT1ltBMVKEixt0zWYDwhJ2vce8UJ4k00C
	45yvhk/sbOXsnypWVSUfpWaoWtTFw1rIat9baN1RvV6wEk4R3UqH/yFLEDnUIRRtPivLOoEUsB3
	XZ7uJtuzfyS9czPwIUEtzRm8XAp8TL2NKgzVObWncU3gOn/WwmmE+KfCs4zaWjSYwXvLmuKvGev
	6wUeHI7mxGgpJqGrGj65qC2jho3aOpJ+l7ned5ExH7ETzWbcSQkTDjxKkwyHQc9S4398F19QNra
	uaZ7Ej3TGlje3EcefFhhTPXImLijL9fgUI1Z3HyC9k0tNTb4Q/AE6ahH6wmgMBzVeHWBlDEvgpJ
	IwYsvSSPM0jbNd2YWEshH9RldDptF2SWKzGoYvFWGMDwpVhjnNKjiPwSsH1iA23zjTGVXy5Bkhl
	5LcSfHBs1LJVNOcW1yolJYNX030pFXX4gFi2dgC6lNNpqiKzit+whl6loIYy5ncOK2rcD30UeOw
	ktY9EB3bGsAsLg5WWnDJxlUpB2cUD2OGJ1+re2i6jXJjAXcglXqUTTxP7FKNvD4q10p6xx5mPh7
	dy+eyahL/T+FOW6i6QDYycYzxcaa37F0q8KDtrrOeZsESvA56nkpJD4U
X-Received: by 2002:a05:7301:279f:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-387521de23amr8252897eec.30.1796562978542;
        Sun, 06 Dec 2026 05:16:18 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm30321690eec.24.2026.12.06.05.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:16:17 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Winter Wang <wente.wang@nxp.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+4d1ffdc8360c3ce80fea@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH] usb: gadget: f_mass_storage: don't hold opts->lock across unregister_gadget_item()
Date: Sun,  6 Dec 2026 13:16:09 +0000
Message-ID: <20261206131609.1790879-1-zhangjiayi1014@gmail.com>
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

fsg_lun_drop() takes fsg_opts->lock and, when the function is linked
into a configuration, calls unregister_gadget_item(), which takes
gi->lock. config_usb_cfg_link() and config_usb_cfg_unlink() take the
two locks in the opposite order: they hold gi->lock across
usb_get_function() and usb_put_function(), which end in fsg_alloc() and
fsg_free(), and both take fsg_opts->lock:

  CPU0 (rmdir lun.1)                  CPU1 (rm c.1/mass_storage.0)
  fsg_lun_drop()                      config_usb_cfg_unlink()
    mutex_lock(&fsg_opts->lock)         mutex_lock(&gi->lock)
                                        usb_put_function()
                                          fsg_free()
                                            mutex_lock(&fsg_opts->lock)
    unregister_gadget_item()
      mutex_lock(&gi->lock)

Both tasks then sleep forever. The rmdir task also holds
gadget_subsys.su_mutex, so every later mkdir and rmdir under usb_gadget
hangs too. Linking the function into a second configuration instead of
the unlink deadlocks the same way through fsg_alloc(). lockdep reports
the dependency:

  WARNING: possible circular locking dependency detected
  ...
  -> #1 (&opts->lock){+.+.}-{4:4}:
         fsg_alloc+0x92/0x200 drivers/usb/gadget/function/f_mass_storage.c:3569
         usb_get_function+0x63/0xb0 drivers/usb/gadget/functions.c:61
         config_usb_cfg_link+0x148/0x260 drivers/usb/gadget/configfs.c:469
         configfs_symlink+0x59a/0x1030 fs/configfs/symlink.c:196
         ...
  -> #0 (&gi->lock){+.+.}-{4:4}:
         ...
         unregister_gadget_item+0x31/0xd0 drivers/usb/gadget/configfs.c:2087
         fsg_lun_drop+0xa8/0x270 drivers/usb/gadget/function/f_mass_storage.c:3362
         configfs_rmdir+0x85f/0x950 fs/configfs/dir.c:1567
         ...

Drop fsg_opts->lock across unregister_gadget_item(), as ffs_closed()
does in f_fs, and take it again for the LUN removal. Nothing the lock
protects changes in between: link and unlink only change refcnt, which
is not read again, and the stall and num_buffers attributes refuse
writes while the function is linked. The LUNs of this function cannot
be created or removed meanwhile, because configfs_rmdir() holds the
inode lock of the function directory and su_mutex, and the attributes
of the LUN being removed already return -ENODEV. fsg_opts and the
gadget stay allocated: the function directory cannot be removed while
its inode is locked and it still has this LUN, and the gadget cannot be
removed while it has the function.

Fixes: cee51c33f52e ("usb: gadget: configfs: add mutex lock before unregister gadget")
Cc: stable@vger.kernel.org
Reported-by: syzbot+4d1ffdc8360c3ce80fea@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=4d1ffdc8360c3ce80fea
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
syzbot reported this on linux-6.6.y and reproduced it on mainline
7f063b2f17ea with the same C reproducer; the lockdep excerpt above is
from the mainline run. The patch applies to usb-testing, linux-next and
linux-6.6.y.

Writing UDC can bind the gadget again between unregister_gadget_item()
and the LUN removal; that window already exists without this patch
(the bind path does not take fsg_opts->lock), and this patch does not
change it.

Tested in QEMU (2 CPUs, mainline 7f063b2f17ea, syzbot's upstream config:
PREEMPT_RT, lockdep, KASAN), 5 instances of up to 10 minutes each:
- syzbot's C reproducer, which is single-threaded and only creates the
  lock dependency: lockdep reported it in 5 of 5 instances without the
  patch and in none of 5 with it.
- a test program that runs, in each round, rmdir of lun.1 in one thread
  against removal of the c.1 link or a link into a second configuration
  in another: without the patch all 5 instances reported the circular
  dependency; on a non-RT 7.4-rc3 kernel both threads also stayed
  blocked in the first round and the hung task detector reported them.
  With the patch, 5 instances ran it in a loop for 10 minutes each with
  no report.
- with the gadget bound to dummy_udc, rmdir of lun.1 unbinds the gadget
  and writing UDC binds it again: 5 rounds on each of 5 instances with
  the patch, no report.

Build tested with GCC 8.5.0 and W=1 (drivers/usb/gadget/function/
f_mass_storage.o, drivers/usb/gadget/configfs.o): no warnings.

AI tools assisted with the analysis, the code and the changelog.

 drivers/usb/gadget/function/f_mass_storage.c |    3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/gadget/function/f_mass_storage.c b/drivers/usb/gadget/function/f_mass_storage.c
index 52314a0..3676be4 100644
--- a/drivers/usb/gadget/function/f_mass_storage.c
+++ b/drivers/usb/gadget/function/f_mass_storage.c
@@ -3372,7 +3372,10 @@ static void fsg_lun_drop(struct config_group *group, struct config_item *item)
 		struct config_item *gadget;
 
 		gadget = group->cg_item.ci_parent->ci_parent;
+		/* config_usb_cfg_link/unlink() take gi->lock before fsg_opts->lock */
+		mutex_unlock(&fsg_opts->lock);
 		unregister_gadget_item(gadget);
+		mutex_lock(&fsg_opts->lock);
 	}
 
 	fsg_common_remove_lun(lun_opts->lun);
-- 
2.53.0

