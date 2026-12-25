Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798172737;
	b=fV67gI7/qDqRKq8kCAByG1azwxa4rZ4mMZYCxr+HdSdW5mkPlhpaVJ3HGohsgw7NHo5L
	 Df426utgMu83X450he1oU7vymgp8+nmYKeBajpI2GEGi5kXQ8mCK1B/4svEQuuSV2qjTZ
	 I/+uQTC7Pls+59GPf5GN55wT4VgZ/GNNwWQOHdY7UdIzOBrx7CqvTx/ng7eaVZhBT0UMT
	 HQ9gbk3eNp2K6aUIFOvfl3/iVidFNy8FngAaOUjqITrxyJJ5ffJ+JZqHGwrXExWl3uMmL
	 o0P4dDNQl7+4QizdaoeflCz1lYAErm58VnLrsWZO6H07Kg+Mvo85YP68ysO0WJddV1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798172737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5oG3K8f5wbVsfrT4O8HHFpw94DsPFPN8wc0KQnvTNPM=;
	b=kXJxbBwTNA1UsQNmAjneqaDz3NAqjI7BAdx71EoRMQlX9jMJ+751SrPaeDl8ghS7nf2i
	 acXuaUG5VF8UnKmO7Ey04w0C3YPvsNVIRi9fo4AC2phLIYOFgeTq8bxi8O/Kte+KBjWZj
	 s2VmOaNsdm1EY8V/L766mXBTcJEnt6q5L9ANTa8vKdZi8vHWGN+bkxni21XqxGqThQgk6
	 v5aqxcHrPCsMHNS/V4TK8mkZw+7uqzAQE6wBhXrteru/KRzW31RCw3vn5CDICgi9p2SoI
	 Lro2j43iyWpKwAvPNrAq8YMEx5D8wpK/t5FuEmVymBiZjUt9dbDnhs8Oyk4Fja56GKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=lU87mJMm;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 750CF606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 750CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=lU87mJMm
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso470216f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798172735; x=1798777535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5oG3K8f5wbVsfrT4O8HHFpw94DsPFPN8wc0KQnvTNPM=;
        b=lU87mJMmU1emUeIBAFVfKRbDLzEAm/hWif6Vpt3g+RDlnV7J3Ts8l2x4ZZQMLVJ4Hs
         AaA5LYxfUJUG0Baxd/V17/nxq3PB4NY13w0dUUIhyl5UYmeAm7Hc5gB9VriF9GicTTvu
         C8ufBDUcgIvZPXPod415UJ7gmC2TWTORYf7ajV2l/BTHyQjGD1TQDqloittHzdoN9J3s
         zOzPGyQOfk4Kcx++rcX62F1rkXUdKfzf8tcyeO8QlQf6RsYFsZqnNQ3+NgrMTTdOT2Ap
         yhEooN+mI3xbyR1PtkqqYo+oV1PiEZ0iBefD1hxsAmL8ca4hdzF1TeRuq7xIp/VbcCtk
         ypDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798172735; x=1798777535;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5oG3K8f5wbVsfrT4O8HHFpw94DsPFPN8wc0KQnvTNPM=;
        b=cqYeGlhhsPk6C2LXZUtfZdjzMW4do9OrKbnNlZZ2rk3BJVMRmfitU2Cp3VF/5BvswR
         4noHKecqEPNlBMJDUmplH/LyejHxJTNbIwxOkkODoNO58rRN7+dpt4z7jWePFYd5d5Rs
         /lZDOtt0JPuod61Rd5zKqgYQjG8Qlm4Eu25cgITesU9Hh1IC6PlUFmx+MvIG7QiHBQ/n
         RrQYvLS7DDMNWMOMLyygOAukQ3/LnckAvkiHHkuLm//uzAkMMBABW5VvV4+ex7TFcxjo
         FQg7oxH/XQeVWcU5grR+F0reuDY/VQ40yx5PffeQOh6OBm1EdSpgDT1rFwh5Tx9zoF37
         udZA==
X-Forwarded-Encrypted: i=1; AL+hErGGqh8MX8STeH/cGW6SpjWOA5QD1biIt5EvDWo3afAtd6aKA35GX/AuDPss+3QHVEdbqo4YwV04yWN5F5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO1UTgFcI4KUN4GaZvows1soIFpubVMOLuQ1zeUGWaWduP4ll5
	bpDZLxNgItgK0YGPQtNYF6pl8pR5O27r2wlvn4UkR+Jxa5BNSpBzK5ZD2yZ9GtUbPWY=
X-Gm-Gg: AZFdTZfoEB1Tb3nYLeF4cKpUhQargdDocJ8mIzZqBu+B4cNZVzok0jXUOIJdJ12Es3P
	LxqogLzT/gbJCivViPstkrhUmk1TDFKWc3c0siH0h0Xr3Y9tiMKmC0K11hmTibxvlpiTd6esBbT
	Mdr6+xZjwIP5sXsqrP1qiGWck7qP249HkbYNcrJqT14zEFy46sU22fbMvCB+Y6DGoyh5uGAKvR4
	Xq0pG1sg+uEtXGnf6Wa8gvAlqDq0yLqxZsopL7FyTI1SEv1mf3V1qAsruySsnERltUYZ6u0MuRP
	ycn1fFjC1jFZ3PAg6OxDjJ2oQVMENrJXMDFv6jymSWUrAl+1zlVIsxrrjJMRKlxuLDpXxuEuQVK
	c3yR9kDR/+GUSmTHvH8NNiaqqd33+wgLsdligQXEayjAlCOH4ENwd0sZCCCWCO6IGzgJ44omsB9
	FHlcuglvMusREK6xWK9aLkNKumFsCN9qiHm68vPfunHxEcdbUVttig6ig39kjG4Fvay9pDVhETh
	k4IaJ3+qw2X6udWFC4NGK+9nRjj7HgP2T70wghZQgOe++ht1+rY1Za6s/r3ap4xdEXbiBBEfuon
	5DY4549zhzO14LxhTmKFnysnQnH+9pKq1wKWvzrHNuEZvSNWKfUeEGUOqrHuMv0c3b4M/zK4Weu
	ZiO4ldKrn+2ewkuYmfF03rLdHX8Wtk8zw
X-Received: by 2002:a05:600c:3b9e:b0:4bd:d203:9e33 with SMTP id 5b1f17b1804b1-4bdd2039fbcmr176241525e9.32.1798172734709;
        Thu, 24 Dec 2026 20:25:34 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f752673088sm93407245ad.8.2026.12.24.20.25.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 20:25:33 -0800 (PST)
Message-ID: <9337ec69-6dea-41c1-9a0d-13749c3e3c77@clyso.com>
Date: Fri, 25 Dec 2026 05:25:09 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ceph: refresh stale truncate_seq during writeback
 after concurrent truncate
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Peng Yong <ppyy@pubyun.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <1798162363.6B2DC7B9.001.4jwSsP1wgTz3CNs@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798162363.6B2DC7B9.001.4jwSsP1wgTz3CNs@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for the v2. It fixes the case in the changelog, but refreshing in
place causes two new data corruptions, one with snapshots and one with a
truncate from another client.

I tested on current testing (44e42d117715) with a KASAN + lockdep kernel
and two mounts, using a test hook that pauses a writeback pass between
two requests. With a pass paused, a shrinking truncate and an append, the
base lost 2018 of the appended pages; with v2 the file is right.

 > +	if (ceph_wbc->head_snapc &&
 > +	    unlikely(READ_ONCE(ci->i_truncate_seq) != 
ceph_wbc->truncate_seq)) {

1) head_snapc is only set when the pass starts. If a snapshot is taken
after that, the folios of this pass belong to the cap_snap, but
head_snapc is still true and pgsnapc still matches:

   write 4M, fsync, dirty the first page again
   writeback pass starts (snapc S, seq N)
   mkdir .snap/s1		cap_snap takes over S, with seq N
   truncate to 64K		i_truncate_seq = N+1
   pass goes on			refreshes to N+1/64K, writes with snapc S

The OSD sees the newer truncate_seq and truncates the object to 64K, and
as S is older than s1 it does not clone the object first. The snapshot
then loses the bytes from 64K to 4M, which were already fsynced. The base
sends seq N here and keeps them.

It does not need the hook. With 64M files, a snapshot and a truncate
during background writeback, synced data was missing from the snapshot
in 24 of 44 rounds with v2, and in 0 of 22 on the base.

 > +		spin_lock(&ci->i_ceph_lock);
 > +		ceph_wbc->truncate_seq = ci->i_truncate_seq;
 > +		ceph_wbc->truncate_size = ci->i_truncate_size;
 > +		if (!ceph_wbc->size_stable)
 > +			ceph_wbc->i_size = i_size_read(inode);
 > +		spin_unlock(&ci->i_ceph_lock);

2) When another client truncates, the MDS lets this client keep Fb, so
there can be dirty folios from before the truncate until
__ceph_do_pending_vmtruncate() has run. If the other client then makes
the file longer again, i_size covers them, and they are now written with
the new seq, so the OSD keeps them:

   client A                              client B
   12M dirty, writeback pass running
                                         truncate to 9M
                                         truncate to 12M
   pass goes on, truncate still pending

The range from 9M to 12M must read as zeros, but with v2 the old 3M came
back, and they are still there after fsync. The base sends the old seq
and the file is right. I needed the hook for this one. It happens both
with a WB_SYNC_NONE pass and with the pass in ceph_inode_work(), where
the truncate can only run after the writeback.

So while i_truncate_pending is set, the old seq is the right one for the
head. When the refresh is needed, I think it is better to pick the
context again with get_oldest_context(), as a new pass does. On top of
your v2:

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 4394875ee901..31001e0315cf 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -924,6 +924,7 @@ struct ceph_writeback_ctl
  	bool size_stable;

  	bool head_snapc;
+	bool stale;
  	struct ceph_snap_context *snapc;
  	struct ceph_snap_context *last_snapc;

@@ -1428,6 +1429,7 @@ void ceph_init_writeback_ctl(struct address_space 
*mapping,
  	ceph_wbc->locked_pages = 0;

  	ceph_wbc->done = false;
+	ceph_wbc->stale = false;
  	ceph_wbc->should_loop = false;
  	ceph_wbc->range_whole = false;

@@ -1553,15 +1555,24 @@ int ceph_check_folio_before_write(struct 
address_space *mapping,

  	if (ceph_wbc->head_snapc &&
  	    unlikely(READ_ONCE(ci->i_truncate_seq) != ceph_wbc->truncate_seq)) {
-		if (ceph_wbc->locked_pages)
-			return -EAGAIN;
+		bool stale;

+		/*
+		 * While the page cache truncate is pending, what is dirty is
+		 * from before the truncate and has to keep the old seq, unless
+		 * a snapshot took these folios over.
+		 */
  		spin_lock(&ci->i_ceph_lock);
-		ceph_wbc->truncate_seq = ci->i_truncate_seq;
-		ceph_wbc->truncate_size = ci->i_truncate_size;
-		if (!ceph_wbc->size_stable)
-			ceph_wbc->i_size = i_size_read(inode);
+		stale = !ci->i_truncate_pending ||
+			ceph_wbc->snapc != ci->i_head_snapc;
  		spin_unlock(&ci->i_ceph_lock);
+		if (stale) {
+			if (!ceph_wbc->locked_pages) {
+				ceph_wbc->index = folio->index;
+				ceph_wbc->stale = true;
+			}
+			return -EAGAIN;
+		}
  	}

  	if (folio_pos(folio) >= ceph_wbc->i_size) {
@@ -2198,6 +2209,13 @@ static int ceph_writepages_start(struct 
address_space *mapping,
  		ceph_process_folio_batch(mapping, wbc, &ceph_wbc);
  		ceph_shift_unused_folios_left(&ceph_wbc.fbatch);

+		if (ceph_wbc.stale) {
+			/* pick the context again, as a new pass would */
+			ceph_wbc.stale = false;
+			folio_batch_release(&ceph_wbc.fbatch);
+			goto retry;
+		}
+
  		/* did we get anything? */
  		if (!ceph_wbc.locked_pages)
  			goto release_folios;

This passes all of the tests above, including the case in the changelog,
and the snapshot test without the hook (0 of 22 rounds). No pass hangs or
spins when the truncate is held for 5s.

It also fixes another loss that the base and v2 both have: with 12M
written, a pass running, then a snapshot and a truncate to 2M, the dirty
folios beyond 2M are dropped, and the last 8M of the file are missing
from the snapshot. Please mention that in the changelog.

The patch has no Fixes tag. I think it should be

Fixes: fc2744aa12da ("ceph: fix race between page writeback and truncate")

Thanks,
Xiubo
