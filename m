Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128366;
	b=v/vobvaNjRtuw4rc2jA4clrf0CdzTbOMqPC27JOye5YVewXDqewc7URvdsl7p/bfUAq7
	 IMSFxp+kZgPoEzX1ecSoOn+qi5cxIN/5wOtUkaHvHUGZWnTJ5PkHE3WbvtdgakcbUPwP+
	 pAnefllJPIrrHMPFfAEsMTDRO0tpK970uxkvlgV8Y6ip0SP9cKX2SIpRuVgPFcvT1a2xX
	 L3yCYtcGX/QV3Osk7fAK1vzA94frToQ2WNRkdhDuhstfR9yFDiHMPsSqdYV1XucQYPAik
	 P02dIUOchTN65ZZoeEM5IPaOngpHhgE9CkTtImIdOQP6TaioVKDhpdo8W1wo+Ov35Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128366;
	h=DMARC-Filter:DKIM-Signature:Message-Id:Mime-Version:In-Reply-To:To:
	 From:Date:Content-Transfer-Encoding:Subject:X-Mailer:X-Original-From:
	 Content-Type:Cc:X-Lms-Return-Path:References;
	bh=Bhwjuej1W7Wsg97pB3QngbNpUfRKMXdlJXMWWcO0Evw=;
	b=3zuTTuw09I1fRujplrP1qT35kgN9DrP3sOKFV4FLB0C4O3P/htnm5avONlCaYGyEjC0h
	 g1HUhM+QNUrdI2FOvsrpvWZOp7ZSBUswLkG38XDkc7evD+0IoaueNuvi6gzk7qkbYEE4q
	 BsUG16dt3aK4Zcz6xLZmauSrJNTHIlFZraFMyhqLbVF/+RA0u6ooNKIxjvo8hh3WzM6vs
	 ZBzWM1jZJPPhiKl05ssWfryx8JeZc/ZFDoTLU/xL4ouIM7V4Jq8Kl9uDi2mY7nnbKHmd/
	 al/pVZqnNQN3AqUeFKbRH7Bfql5LFSec4btrkYsw9zm0S6l847+uV3m8JGCo/T4iRhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="EUmiLB/p";
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B87606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5B87606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=EUmiLB/p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796128361; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Bhwjuej1W7Wsg97pB3QngbNpUfRKMXdlJXMWWcO0Evw=;
 b=EUmiLB/pbkLKEkoEoWXjZ+G3R0vus67vg9i800hkB2BTZ8c65/qMLBOkkRYaprdQ/AWxXL
 FbbvMGZfac096J9pzQiC356cH1XcQgk//JyXTXwU5YrQyPS+PWEANs/UBKxdbGJWamyPYL
 ++JONAiekFkmIoOX8EEZPJ86FmHeNOwaCx8wOnY9F3rWF3+JBramxt6pdSvyZPWkoAofsz
 k0HjrJzW+EiskuMOUCINqgI0icUtoPlHVS/HG/v9W/s9Y7ruNaom0tGl6Cw4dD2KZBJyC3
 m89Dn2Pfijl8B14rJ56srlm/T7cjKAE0ELgy8QIG4o17br4ekl2iRBk8z6eFWQ==
Message-Id: <20261201123234.85345-1-zhujia.zj@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <x2omgobxa5zl7nieqhx2bqjvreteoszuayzsb6yxlxwg7l2x6q@henicx2li65z>
To: "Jan Kara" <jack@suse.cz>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Date: Tue,  1 Dec 2026 20:32:34 +0800
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] jbd2: skip updating journal superblock on -ESHUTDOWN abort
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: "Theodore Ts'o" <tytso@mit.edu>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Christoph Hellwig" <hch@lst.de>, 
	"Zhang Yi" <yi.zhang@huaweicloud.com>, <stable@vger.kernel.org>
X-Lms-Return-Path: <lba+26b0ebe67+9a8cf7+vger.kernel.org+zhujia.zj@bytedance.com>
References: <20261201073538.33788-1-zhujia.zj@bytedance.com> <x2omgobxa5zl7nieqhx2bqjvreteoszuayzsb6yxlxwg7l2x6q@henicx2li65z>

On Tue, Dec 01, 2026 at 11:29:06AM +0100, Jan Kara wrote:
> Thanks for the fix but I think instead of this special-casing of shutdown,
> we should just modify jbd2_write_superblock() to properly detect dead
> device and stop doing IO to it. In fact we have there such check:
>
>         /* Buffer got discarded which means block device got invalidated */
>         if (!buffer_mapped(bh)) {
>                 unlock_buffer(bh);
>                 return -EIO;
>         }
>
> but it doesn't work for this shutdown path because invalidate_bdev() gets
> called only after ->mark_dead() callback is done. So just enhance this
> check to something like:
>
>         /*
>          * If buffer got discarded or gendisk is dead, the device doesn't
>          * exist anymore.
>          */
>         if (!buffer_mapped(bh) || !disk_live(bh->b_bdev->bd_disk))

Hi Jan,

Thanks for the review!

My concern with !disk_live() in jbd2_write_superblock() is that on an
orderly removal of a healthy disk, disk_live() becomes false before
the final sync:

  __del_gendisk()
    bdev_unhash(part)                      /* disk_live() is now false */
    blk_report_disk_dead(disk, false)
      fs_bdev_mark_dead(bdev, false)
        sync_filesystem(sb)                /* disk can still do I/O */
          ...
          jbd2_journal_commit_transaction()
            if (JBD2_FLUSHED)
              jbd2_journal_update_sb_log_tail()  /* retval ignored */
                jbd2_write_superblock()          /* -EIO, no abort */
            /* commit succeeds with on-disk s_start still 0 */
        sb->s_op->shutdown(sb)

Recovery could then treat the journal as empty and skip that transaction.
(GD_DEAD isn't set until after blk_report_disk_dead() either.)

Checking disk_live() also misses blk_mark_disk_dead() (which doesn't
unhash part0) and EXT4_IOC_SHUTDOWN(EXT4_GOING_FLAGS_NOLOGFLUSH) on an
unresponsive device that is still live.

Fixing this in jbd2_journal_abort() instead avoids touching
jbd2_write_superblock() at all.  When the journal has not been aborted
before, there is no prior error recorded in s_errno, and
jbd2_journal_update_sb_errno() would only convert -ESHUTDOWN to 0 and
write 0 again.  If an error abort already happened first, the existing
JBD2_ABORT branch still writes 0 to clear that error.

Would you be OK with keeping the fix in jbd2_journal_abort()?

Best regards,
Jia
