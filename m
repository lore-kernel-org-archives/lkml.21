Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099285;
	b=HJycdgItTjGus8YSTvIkpsuDCEWqFcoemCO8EfedoYRZjHKXYAtYQmRbzLf0g1fElhrO
	 YfFua0HEkBgMcMBX2Ys48hu/mXKIgVGP477XNvxRIusw2HxssdB1xSLkxlHKu6W8FAmYV
	 Y9Mk66+ybxvUkfFA3qcicdvrxOHZvmsLMQW/jjKCnT573ieeAazkwgy6xUs9IbdYPYiep
	 kKJLalFiR4ac2ip2dBDbF0CB49eLvRGWnkgVJElIxfz3lqobabp93vFBJMR9ADrGSjUg/
	 j8BqO0+FglGLugaOyhVPdnsogkZfY+q/JZ//TfvljLlDr5VHyYh1AM8SEcacOyXcp7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fslXmHm2MzvDJDYBsIAz5T6NpwQemsiPkVh0NYQRJJ8=;
	b=e62LiJtMR8faxp/X4+e7VPbzGwH18RkJoc5u9sDBuyFYdsE5y3ORdonMkBhYAdGNPmg1
	 GbUOHnMzqPn5sN0W1ry5TC22NTSlgBAk/lFgplO5MHyp6Inm8ZC+h2qEtG5geVBEUS/lp
	 v5RgQFQCpQ1bNCe5dHY5YVD0nprqp1v7A4dng+4J6OHqUSMRHmkwNCHyZMaMsPiIGJgRT
	 BLd0BHtChj5GlWk8bsMFhPwLIenpad82W9g4HviUdGTOHHim5vSTBoH+6YGwxgKAbsPi0
	 W2DNBtAxB5O9JvM/VHdU5ki8rvAeAicrG4Ve2t2vxw1KhDWWngq/IlQCZ1wo8CWtomA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asptaez4;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCC3606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asptaez4
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-93f20c3aaa5so195341785a.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099284; x=1797704084; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fslXmHm2MzvDJDYBsIAz5T6NpwQemsiPkVh0NYQRJJ8=;
        b=asptaez4RSHy+MsfUfxbNorrVvLvkwAkrDJ7PO0+8r2of4fEvj7CfS5wQKQqqLAu5L
         UPEdaAN310E5SuiYSLDLfNJLZhUG6HKk5bIvncS4Owgzqc/F5dKTvZv36Ccvj0Oiyd3n
         G46Wywuz8iOcU1gxJWe5tK0HlEARPJDalcpGW7pRk6oW+mn/qoOgcZ4PiBza0QsHQt9r
         eWfrjco7FMLeWtlIeojQG6r3VCYLt3rOxbDOW5s/XCwNFuAjbqFCzlfrZdMC0iLLHq0f
         rBB473GwUkXJ83vDgdQ/dhWMkZ99pXjmYKa5tZcpGx367J5NZch7liVqLZ+jszhh212h
         RPVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099284; x=1797704084;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fslXmHm2MzvDJDYBsIAz5T6NpwQemsiPkVh0NYQRJJ8=;
        b=dQE/KEp8Pk6vAxT3WETlSx6tSHoxSDlebp5nydW2aZ6XCcbH74SdmdprfHIjgNSAu5
         r7fTj3dtbPthC2+h+JU3cM2HqyHfbcMNJEHGzlZ5g1Jr1ISBz6dv2NyafokTajjqrkid
         q6o/ewor0hXcPelk0P9oEuWEdLic/iPM0a+tMhYOUF0NNhXxeMOJPqjZWJYskP87r6/e
         +/MvjGFIjwsn4emF3wmfH4VO+mEtLMgYAd+L9AS3WkLmiqVjrPjh3o1LqtpPoC35Gazg
         jQuhNI3Ts4JIdpSj3O75e57lDMhZL6f+VWO0Y6jHhw3ps3gGvKP7IyDmcZ5UhAaR79oi
         GT6w==
X-Gm-Message-State: APuU4Z8yMRn6o1D7ZbD5BjFFGovLhBFlZP9+utLWIFUpRgXjaK9zKIhz
	XKr7YFqlb0+ZZJx9bJysCJ0W1H+TevtAgeMScoCKvYRjTPVS53/x55SkoEeIUvA26os=
X-Gm-Gg: AZFdTZfMPqkMYNt6TmTuYn9r0SnXwxzfAZvgY1BkKzFe0zspzFPCElcUnagtUpN+jEN
	oTG18VlbIBEM55y/a2X3F2GlScGfKLAtwY/Vp4WwBb1lkBNVKR/+2RlhMyhlVlrA0wFu/XIZKN2
	bEG+lQhfnmiEMaG1xt55mFyA10Tc6gkSV61sXDCA9ZNNJ8WMETQ2H0RX7f2ci8wXFof5XEM1Lsv
	+HU45PwcuUETUW5IpJzMw/SE2/1XkxjTpjhdJI64boWeWG0l8k1zdOnpyT34mmeMa5bxJMYlVNk
	QA4/JC7jCplIm8pgfax2qusOVBM3V2I8iSnLhW9BS/7rLqlPBf3Qm2OEh6orAs4ARP8nfNepHIc
	m0UYxrLOIGahyN3GfGg0Rlx5dYRmT5ebW1SOC05TQMfl17nBSJ5uNZjF2Olt6XHhfSuJJveJRuT
	gIZ8a3/Mj3Q9BQP0dK++PYQBi6zqpvDBwoNEGP8tX79jMO6di5hi8ghhF/wuTjm6NJoxVSIHA3v
	LMUpVEiaEZpka4JmsUlP385UtfSq/8UaLmmjv2wBLWjcSq8/dUpQplTIt/HSSJDS7qcAyKfM+Vm
	/bPDTWMG9gH7Xa92gILA3qBdxXY4VnSZtSiNuXUNTmd06UPek6rcst1MLzoVNP6w3kgRPB9pPzn
	6FdgA0m9RPJ3anTyxVySF3+Uu/RCRcEOkqp882VZBEYRo1UBzzVFFDwuxA9JbMD+NoNz75THj+7
	nqvfc3ATxzTR4kDBZe31fZeg==
X-Received: by 2002:a05:620a:294d:b0:949:686f:6267 with SMTP id af79cd13be357-94afdf4e48fmr367755385a.76.1797099283748;
        Sat, 12 Dec 2026 10:14:43 -0800 (PST)
Received: from gmail.com ([130.127.133.238])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be0fa1sm519676285a.14.2026.12.12.10.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:14:42 -0800 (PST)
From: Mohammad Mosafer <mohsafer@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org,
	mohsafer@gmail.com,
	raghunathpalla.0209@gmail.com,
	shuangpeng.kernel@gmail.com,
	syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com
Subject: [PATCH v6] usb: gadget: f_fs: fix use-after-free of ffs_dev in ffs_data_put()
Date: Sat, 12 Dec 2026 18:14:21 +0000
Message-Id: <20261212181421.155780-1-mohsafer@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2026121110-had-gooey-933b@gregkh>
References: <2026121110-had-gooey-933b@gregkh>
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

ffs_data_put() reads ffs->private_data before taking ffs_lock: the
pointer is the argument of ffs_release_dev(), and only that function
locks.  If ffs_free_inst() runs in between, it clears ffs->private_data
and frees the ffs_dev, and the putter then reads ffs_dev->mounted from
the freed dev.

Commit 8db30c7c072a ("usb: gadget: f_fs: fix use-after-free of ffs_dev in
ffs_free_inst()") closed the wider window in ffs_free_inst() and kept this
read in front of the lock.  Read ffs->private_data under ffs_lock instead,
which is where ffs_release_dev() read it until commit ecfbd7b9054b ("usb:
gadget: f_fs: Fix setting of device and driver data cross-references")
moved the read to its caller.  The ffs_release_dev() wrapper has no caller
left after that and is removed.

The plain reproducer for the syzbot report does not hit this window: the
putter has to be delayed between the read and the lock.  With a 20 ms
delay placed there for the test, KASAN reports it on usb-next in 8 of 15
runs (60 s each), and in none of 16 runs with this patch and the same
delay:

  BUG: KASAN: slab-use-after-free in ffs_data_put+0x2dd/0x300
  Read of size 1 at addr ffff888106198349 by task repro/115
    ffs_data_put+0x2dd/0x300
    deactivate_locked_super+0xa3/0x150
    cleanup_mnt+0x9a/0x130
    ... reached via umount(2)
  Allocated by task 113:
    ffs_alloc_inst+0x109/0x360
    try_get_usb_function_instance+0xf1/0x190
    usb_get_function_instance+0xd/0x50
    function_make+0x138/0x330
    configfs_mkdir+0x48b/0x1090
  Freed by task 113:
    kfree+0x129/0x3c0
    ffs_free_inst+0x1d7/0x290
    usb_put_function_instance+0x8a/0xc0
    config_item_cleanup+0xe0/0x1d0
    configfs_rmdir+0x773/0x9c0

Fixes: ecfbd7b9054b ("usb: gadget: f_fs: Fix setting of device and driver data cross-references")
Cc: stable@vger.kernel.org
Reported-by: syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com
Link: https://syzkaller.appspot.com/bug?extid=6227549bd2c8a1ec8ba0
Signed-off-by: Mohammad Mosafer <mohsafer@gmail.com>
---
Hi Greg,

Rebased on usb-next (d6ed2c3c5bb6).  Raghunath's 8db30c7c072a is there now
and carries the ffs_free_inst() part of v5, so what is left of this patch
is its ffs_data_put() part; the subject now says so.

8db30c7c072a keeps ffs_release_dev() as a wrapper for ffs_data_put(), and
the pointer is read before the wrapper takes ffs_lock, so that window is
unchanged.  usb-next checked with the same reproducer and the same KASAN
setup as before, on kernels built from d6ed2c3c5bb6 (KASAN report / runs):

  tree                      plain 60 s   plain 300 s   stalled 60 s
  usb-next                       0 / 3          0 / 1        8 / 15
  usb-next + this patch          0 / 3          0 / 1        0 / 16

"stalled" is the putter delayed 20 ms between that read and the lock; one
more usb-next run with the stall never booted and is not counted.  The
offsets in the report above are from that test kernel.

With this patch and CONFIG_PROVE_LOCKING=y, the reproducer ran 60 s and
180 s without a lockdep splat.

Changes in v6:
- Rebased on usb-next (Greg KH).  The ffs_free_inst() change is there as
  8db30c7c072a, so only the ffs_data_put() fix is left; the subject and
  the commit message now describe that.
- _ffs_release_dev() keeps the lockdep_assert_held(&ffs_lock) asked for
  on v3, next to the __must_hold() that 8db30c7c072a added.  The comment
  that named the removed wrapper goes with it.
- Cc: stable, as in 8db30c7c072a.
- Link: instead of Closes: for the syzbot report: 8db30c7c072a closes it,
  this fixes the remaining part of it.

Link to v5: https://lore.kernel.org/r/20261204182530.178997-1-mohsafer@gmail.com

Changes in v5:
- No code change.  Explain why the ffs_func_unbind() fix does not fix
  this issue (Greg KH), and how this relates to the other fix for the
  same race; both checked against each other with the reproducer.

Link to v4: https://lore.kernel.org/r/20261120194656.336875-1-mohsafer@gmail.com

Changes in v4:
- Fix the Fixes tag: the defective shape (the release-then-free window
  in ffs_free_inst() and the unlocked ffs->private_data read in
  ffs_data_put()) was introduced by ecfbd7b9054b ("usb: gadget: f_fs:
  Fix setting of device and driver data cross-references"), not by
  5920cda627688c, which predates the bug (Sashiko review bot).

Link to v3: https://lore.kernel.org/r/20261120192415.335646-1-mohsafer@gmail.com

Changes in v3:
- Drop the explanatory comment in ffs_free_inst(); it duplicated the
  commit message (Greg KH).
- Enforce the caller-holds-the-lock contract of _ffs_release_dev()
  with lockdep_assert_held(&ffs_lock) instead of a comment (Greg KH).

Link to v2: https://lore.kernel.org/r/20261006214940.158352-1-mohsafer@gmail.com

Changes in v2:
- Re-read ffs->private_data under ffs_dev_lock in ffs_data_put(): the
  unlocked argument read raced with a concurrent ffs_free_inst() freeing
  the dev while the putter waited on ffs_dev_lock (flagged by the
  Sashiko review bot).
- Drop the now-unused ffs_release_dev() wrapper.
---
 drivers/usb/gadget/function/f_fs.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
index d9b8c05f053c..8dcbc08a9a93 100644
--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -291,7 +291,6 @@ static void _ffs_free_dev(struct ffs_dev *dev);
 static int ffs_acquire_dev(const char *dev_name, struct ffs_data *ffs_data);
 static void _ffs_release_dev(struct ffs_dev *ffs_dev)
 	__must_hold(&ffs_lock);
-static void ffs_release_dev(struct ffs_dev *ffs_dev);
 static int ffs_ready(struct ffs_data *ffs);
 static void ffs_closed(struct ffs_data *ffs);
 static void ffs_reset_work(struct work_struct *work);
@@ -2240,7 +2239,14 @@ static void ffs_data_put(struct ffs_data *ffs)
 	if (refcount_dec_and_test(&ffs->ref)) {
 		pr_info("%s(): freeing\n", __func__);
 		ffs_data_clear(ffs);
-		ffs_release_dev(ffs->private_data);
+		/*
+		 * ffs->private_data must be re-read under ffs_dev_lock:
+		 * a concurrent ffs_free_inst() may have NULLed it and
+		 * freed the dev it pointed to.
+		 */
+		ffs_dev_lock();
+		_ffs_release_dev(ffs->private_data);
+		ffs_dev_unlock();
 		BUG_ON(waitqueue_active(&ffs->ev.waitq) ||
 		       swait_active(&ffs->ep0req_completion.wait) ||
 		       waitqueue_active(&ffs->wait));
@@ -4376,12 +4382,11 @@ static int ffs_acquire_dev(const char *dev_name, struct ffs_data *ffs_data)
 	return ret;
 }
 
-/*
- * Same as ffs_release_dev(), for callers that already hold ffs_lock.
- */
 static void _ffs_release_dev(struct ffs_dev *ffs_dev)
 	__must_hold(&ffs_lock)
 {
+	lockdep_assert_held(&ffs_lock);
+
 	if (ffs_dev && ffs_dev->mounted) {
 		ffs_dev->mounted = false;
 		if (ffs_dev->ffs_data) {
@@ -4394,13 +4399,6 @@ static void _ffs_release_dev(struct ffs_dev *ffs_dev)
 	}
 }
 
-static void ffs_release_dev(struct ffs_dev *ffs_dev)
-{
-	ffs_dev_lock();
-	_ffs_release_dev(ffs_dev);
-	ffs_dev_unlock();
-}
-
 static int ffs_ready(struct ffs_data *ffs)
 {
 	struct ffs_dev *ffs_obj;
-- 
2.34.1

