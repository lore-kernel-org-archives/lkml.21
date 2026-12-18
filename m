Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626705;
	b=YM8T7//Mcd0WCh8B2QCc+jHo6R5e+uXhElW1V/UK+eAauAJfvTMKubATtwPekwYq7Lj3
	 EBoCPM2ZjSTHwB6re8psul7GcPcK2PXaY6qo5/YHL80ugodrDq/iHpjV9ruCJnr5pR7ae
	 flFThJfs8Naf1MEbNtrqUhMrclleLkprPPjW9U8FXH9cNTnUItIKMEYOlevNwrNauW1vW
	 8mlhAwNSWL8vXysnGvHvQ755+5jxFHjM8U+mIiEozeNsajJJhcEEgJk4V0sPdYrxastm0
	 zYUj0sUtO/Wk8XTuD7ffYsfsXk1/F83yJ+rXu90Y+RAsWO+pxw/bXpeWYaQLv7og71g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626705;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=QNdbOU96yTxEbri/WkWWg6fOIoTHKUxBJZp/FCzaGRA=;
	b=w5DJNesZMhKalHrFRxwrgrMQt77zdxLhfGNBa2NkxfBtm9cmbUaI3L2PvCsdFSAmin98
	 BSwvJ3kwrAJA8znyiwvI0OC/TaTL9erHdRt0PecDlD7LAGCiopnEYGmG1Kw7TI20ZF69q
	 Vw8xe2AdDYU1os1rs2tw2DCnPsXgfw8TwNxKMEQqa8oOX9SkVos8BGt7Tk+NAFGzAQHFD
	 3Aj9bzUh88cSnA2Wpy6cJCCO8sF1LE8dGeWr4fCQppgq5WNKKZ2HIWwOPB9ZxiINr17Kj
	 h16eXY5LfqU6/vbX+HVZXWIcvbThK8vSRPMyIYBbyGZ1VGsS6bpw/dAJ07qMSUPZTuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ozk4UkUf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0jEymTW7;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E93860A2619
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E93860A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ozk4UkUf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0jEymTW7
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailflow.phl.internal (Postfix) with ESMTP id BD87D13808BC
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:45:03 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Fri, 18 Dec 2026 15:45:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797626703;
	 x=1797630303; bh=QNdbOU96yTxEbri/WkWWg6fOIoTHKUxBJZp/FCzaGRA=; b=
	ozk4UkUfucEzEjwtRrCm0nWmi3z0ljQMKA1ldoGkRiefYIz3mrPPVbzld4GxkRjQ
	bYZQfg8DcF8yQ/lp3KTd3eXe1UBSIrdHfDCtKWk8daTECapyr/ty9bTF9984lYSi
	FgEBq5DbaNiWxMEdcf91xIwVzsCxLtndrIfTrNy6QXlu1r3OOt8TbNm8qmCjgdjt
	5gd3syLARbuMBZmu+JJW/5Qkzfrz0BVCo7QqcEF9xTaWOImEnWokrWZecVAncZXr
	D9c8k6MRBWJB+O3mau0FRIDii+cXofv3EcDcKT4HGVLU124N/Ha+rXv5NhQdsxlC
	Ek3azLISD2f7TSQQUOTlBg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797626703; x=
	1797630303; bh=QNdbOU96yTxEbri/WkWWg6fOIoTHKUxBJZp/FCzaGRA=; b=0
	jEymTW7Dlw3WnufwCbtXpJyUARRhqw/J9O0+4bib5VMPV3/MstDZ5rOdrvgrmN5+
	fltHSiJHO34kxt98+lpZCYYlSYb+ouahfjXM3BbO6iPSq3MPOAuD4awNsD091NjE
	2+31xLmy2SVXuQgE7S5yJt0hGLy1pkzw+ux9zEVjKzokmjxxbtdPbRhnlssuxj+B
	Hf8qSmwc6AiSlgSM543OXzaWMrMBKh320LP0M4SIcoH8hY5dAH6GDSP8uUzpXypG
	fqsNsedxPo3JalPCZm7OrjsTHVBkxs0NccClSCzARrRBMOW5O2i4u1q5E/NyveS2
	XmyFGyyBEOkmo3AyR4+fg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797626703; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:F7tysso5wLBkOv+FdXQZWHVz/QoYBuDyu5FrVYmH5t1iL0u
	WMgq6mz6wzqM/kFQis3crq+N07xSr9FFo0OJUdkB+Qj98CbgKnpn79km72fnPclA
	Aw8CFN8e5Z8D51/Tc8v7k88eSq7jVs2c4KBvTEkjXbMbrLUUS1B0kzmkmuOGu9yP
	Tb8JfbtDjX/3R41y7hSWzpmYcoRNQdpkT+OuLcsWDAcNdCEtamKW6kuS9Mhnh5Ql
	2/Jj+pFZDzSrrSHsn6sskMwUYX+RspORrihppoC7AsX89FoX5TXDhiI2Mgygw7Ye
	FPEwm2tqJEXVzo3kyFMW24bvzXt/n/CnYkbgOmQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:uRgWOPudPhw+Re1QULVTL3A8mf6AxaIRb9jPa6PrJK8=:eLprQWU2FofTZ/e/5KgpYayLNyLHAzFDuG4XxFPgOGs=;
X-ME-Sender: <xms:T5slaxDrqGcVqfwjwL4KOwdZxv_k6c9UFInHDIc-2Hb16dbffFgphw>
    <xme:T5sla771vLkYpEPiyye3a-ElE2ctjsGyWFG47HX9Xk2PcR4dfB2o5dVxSWiFkI9Xq
    tCjh1lyj48jgqFIq1BY1fLb4dOU0gKIAvItmGoObhKOCevP4mC5EAVT>
X-ME-Received: <xmr:T5slaxDnIGzzHH-u6w5Nh61cfbEEN3HlngB7S_eMdaxt3vuEmZxhOsGFM1JxmnFfONbvoKhJ>
X-ME-Proxy-Cause: dmFkZTEP9oUb5LfO70oF3FjSHfH07yHioJP+GlVqqnJxivVumiJZA2VMPn/9b0M71daHCq
    /rG0MnRBrlHUIymn9qs2O0gfcHdMlbH5QFacwHlwSE9ZkRLGzZA0HfboFYfsKHxZ+LHoMj
    AM/Qbj5j4yBm237ygNdcSwpHQSogC8J89KStHD6UrxM3z8U5PExblC7YEbdVg7rd0B9ozp
    SjvVrtgOGeh0S0NfufGn4aSOBmktBD6FnJocgTArbPIkh0EViBAf40m3J8qNljdjrQE6ny
    6icTxIugZrUgbyHF4BKuy1H1E+uyGQ4rxztf0yG7k3lql7OiorpaJK7a51mkg24uS72QMl
    BCxNxg0Q8V8RmVqqMGWpTmC5yVTY1adeRIVEUYXNxyH0mudwveMQoPyc/Ra/OXJOvmPIXE
    I6SdqGHrVkHtYspSsg71ljiLBPbsocBP+v1w/5JQhUH1pXAxS7PAsZf7N93ILzrTtzzqu/
    NBTiaSf259zkPcO7alm+otlTnm9fRkoxrHiIsvJbDFHmZXDRZZmZXHElZ7Nf/ZehQJFyOg
    SRGq9AqROnSHE4koIae7P+OK1s6mvjZ1HyUEcKtaD2skYte0YsT3O4mcQPPUKGJa1IGvcq
    /JIjdg/bp1AK59O0g79RO1scxTFzaEkbUzKco+H5OxMLw8BteCAExRCpzuNA
X-ME-Proxy: <xmx:T5sla57WjwPp3FSG6Z_O-L6CoB0rMPnnJ9COleGFVAWmZ_jbGX-ubA>
    <xmx:T5slayv1fkkI1wDWz4m1Sm06MFG75YM6Z2qs1PgjpsScxUieup1rAw>
    <xmx:T5sla24pXsRjTKHS-JVo6o2-aLqF_0aTcsRP1uhMkbKetCOKiWu-TA>
    <xmx:T5sla-18415Pt-V1qFVH6Rlut40euqTjSlZOnXQv-y-4G5Kek1UeGw>
    <xmx:T5sla-9rU28voaxo1iaywZ8uVUC6zaDC31yMxMp29RVSCJ3ymGxFqASx>
Feedback-ID: i236e4a9b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 15:45:01 -0500 (EST)
From: Josef Bacik <josef@bacik.io>
To: Jens Axboe <axboe@kernel.dk>
Cc: Christoph Hellwig <hch@lst.de>, Alasdair Kergon <agk@redhat.com>,
 Mike Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>, linux-block@vger.kernel.org,
 dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
 Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>,
 Li Nan <magiclinan@didiglobal.com>, Ni Xiao <nixiao@fygo.io>,
 linux-raid@vger.kernel.org
Subject: [PATCH 2/3] md: keep reporting FUA if a disk doesn't support it
Date: Fri, 18 Dec 2026 15:44:59 -0500
Message-ID: <20261218-b4-block-fua-v1-2-32ee5a629b93@bacik.io>
In-Reply-To: <20261218-b4-block-fua-v1-0-32ee5a629b93@bacik.io>
References: <20261218-b4-block-fua-v1-0-32ee5a629b93@bacik.io>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

If the flush of a disk fails, md_end_flush() only prints that, and the
write that needed the flush succeeds although its data may be lost.  With
REQ_FUA the write gets the error.

The next patch clears BLK_FEAT_FUA on a stacked device if one of its disks
has a volatile write cache but doesn't support FUA.  An O_DSYNC direct
write then sends a flush instead of using REQ_FUA, so on md it would lose
the error.  Keep reporting FUA there.

dm-raid uses md_end_flush() too, but gets its limits from dm, so do the
same there.  It now also reports FUA if its disks have a volatile cache and
none of them supports FUA, like md always did.

Returning the error from md_end_flush() would be better, but that's up to
each RAID level.  A mirror can do without the disk that failed, and RAID 0
can't.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 drivers/md/dm-raid.c |  3 +++
 drivers/md/md.c      | 19 +++++++++++++++----
 drivers/md/md.h      |  2 ++
 drivers/md/raid5.c   |  4 ++--
 4 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
index aad6c8d28c5f9..c81c49aaa70c9 100644
--- a/drivers/md/dm-raid.c
+++ b/drivers/md/dm-raid.c
@@ -3827,6 +3827,9 @@ static void raid_io_hints(struct dm_target *ti, struct queue_limits *limits)
 		limits->io_min = chunk_size_bytes;
 		limits->io_opt = chunk_size_bytes * mddev_data_stripes(rs);
 	}
+
+	/* Always report FUA like md does, see mddev_stack_bdev(). */
+	limits->features |= BLK_FEAT_FUA;
 }
 
 static void raid_presuspend(struct dm_target *ti)
diff --git a/drivers/md/md.c b/drivers/md/md.c
index 05d0890fc1f44..414c2adbae468 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -6361,6 +6361,19 @@ static const struct kobj_type md_ktype = {
 
 int mdp_major = 0;
 
+void mddev_stack_bdev(struct mddev *mddev, struct queue_limits *lim,
+		struct block_device *bdev, sector_t offset)
+{
+	queue_limits_stack_bdev(lim, bdev, offset, mddev->gendisk->disk_name);
+
+	/*
+	 * Report FUA even if a member has to emulate it.  Otherwise callers
+	 * would send a flush instead, but md_end_flush() drops its errors.
+	 */
+	lim->features |= BLK_FEAT_FUA;
+}
+EXPORT_SYMBOL_GPL(mddev_stack_bdev);
+
 /* stack the limit for all rdevs into lim */
 int mddev_stack_rdev_limits(struct mddev *mddev, struct queue_limits *lim,
 		unsigned int flags)
@@ -6368,8 +6381,7 @@ int mddev_stack_rdev_limits(struct mddev *mddev, struct queue_limits *lim,
 	struct md_rdev *rdev;
 
 	rdev_for_each(rdev, mddev) {
-		queue_limits_stack_bdev(lim, rdev->bdev, rdev->data_offset,
-					mddev->gendisk->disk_name);
+		mddev_stack_bdev(mddev, lim, rdev->bdev, rdev->data_offset);
 		if ((flags & MDDEV_STACK_INTEGRITY) &&
 		    !queue_limits_stack_integrity_bdev(lim, rdev->bdev))
 			return -EINVAL;
@@ -6426,8 +6438,7 @@ int mddev_stack_new_rdev(struct mddev *mddev, struct md_rdev *rdev)
 	}
 
 	lim = queue_limits_start_update(mddev->gendisk->queue);
-	queue_limits_stack_bdev(&lim, rdev->bdev, rdev->data_offset,
-				mddev->gendisk->disk_name);
+	mddev_stack_bdev(mddev, &lim, rdev->bdev, rdev->data_offset);
 
 	if (!queue_limits_stack_integrity_bdev(&lim, rdev->bdev)) {
 		pr_err("%s: incompatible integrity profile for %pg\n",
diff --git a/drivers/md/md.h b/drivers/md/md.h
index 6440da2921050..f4a0c84d13746 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -1053,6 +1053,8 @@ int do_md_run(struct mddev *mddev);
 #define MDDEV_STACK_INTEGRITY	(1u << 0)
 int mddev_stack_rdev_limits(struct mddev *mddev, struct queue_limits *lim,
 		unsigned int flags);
+void mddev_stack_bdev(struct mddev *mddev, struct queue_limits *lim,
+		struct block_device *bdev, sector_t offset);
 int mddev_stack_new_rdev(struct mddev *mddev, struct md_rdev *rdev);
 void mddev_update_io_opt(struct mddev *mddev, unsigned int nr_stripes);
 
diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 29d4f57e4b545..ce5ebb4c36c71 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -8102,8 +8102,8 @@ static int raid5_set_limits(struct mddev *mddev)
 	lim.max_hw_wzeroes_unmap_sectors = 0;
 	mddev_stack_rdev_limits(mddev, &lim, 0);
 	rdev_for_each(rdev, mddev)
-		queue_limits_stack_bdev(&lim, rdev->bdev, rdev->new_data_offset,
-				mddev->gendisk->disk_name);
+		mddev_stack_bdev(mddev, &lim, rdev->bdev,
+				 rdev->new_data_offset);
 
 	if (!devices_handle_discard_safely ||
 	    lim.max_discard_sectors < (stripe >> 9) ||

