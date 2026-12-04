Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342804;
	b=K2EwUuKAOimK/9lsGUV6FtaDtqol4rGw90nkO4gkOXCq6EA+r8osRKHLSaMCb9MAI+t6
	 fRGn+QMjhne74MvbInWf7mvvVgr50uLovpq/4AIBMFANgevO3Ih78njwXJSyLaD9TvPY0
	 xEaX8VmbCVMLLHX2IEp74BE1wfTxcCaEGFYe7+78aaJ7uYQ/e0qwxZFUSEw33aeHpbZdW
	 wfqgNCJHCxj5kTypUoES0WkdwB27tYV1R80gZNAcOvNRI3MR7tjL3oObxIBSPoRVkr9UB
	 ryRpYd464mOuJ6tK6RgYzjMDYkMG8jmhv7kKF/bVnTWnQ6scNtv/ZXU9jJu09+HtURw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342804;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gm5PXgDMvRQrRU7s7vzwm5qYfoScSgWiA4bs7ua+/aA=;
	b=y+FYLzAuMz0g+7/1ALfze5fWEGbK4FXZL95A+DVN8V5txMQOHFIhkrkAlrw5c3AbjRC9
	 NDKYT3A4lZPEHNRmiD2ZDXVkWB/TYdqX6dJu91tUj/0TsxPZWlzCO5/+Q2/y6qsHP8jA8
	 lbyyxTR+J1pL1fhZWs848CBeylTUecU2Z/jRuRr2UabDNQKTQi/X0phS6eZQX56kq0Ivq
	 IHVmM6EfujEUSTWU4QmZgSF2T7VHA+9enReoF8qnaAcULenncNSHNBxfD+JLGQ1jhYEkm
	 5cCoWWC1ximcl8dpG5VOPAh6HpFr562t2UP2MseZzmSWPNFFrcdFY9aWOqz3Ocxn1+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=pqTwhNxZ;
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05A8606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F05A8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=pqTwhNxZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1796342800; x=1796602000;
	bh=gm5PXgDMvRQrRU7s7vzwm5qYfoScSgWiA4bs7ua+/aA=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=pqTwhNxZMvRUv67pCVmj2qFFwLncinEHhSwo6yJ4MtbqOgopVrZX11/EcGQsw32Pk
	 /7UbYBKkydJytB8cLxTh7YZsAt/1BaFHvUAisKwlBpAEkznTc2OH0sX/FHMfPh9tO0
	 YTxFN6tBwWR8p931DNrBlGqbzFxwksBhmwIOQvsF0DJSR3lILVjP+rHIx8EJRIo6dt
	 OqAsl9sLkoOAPxNBbIyFjMYfvd2LnotGCuRWt29MArNP12T3GoazNNzwu/QkMBPDqp
	 8wKjqdW9dSErzYYHAVYL6ufNZM97CCbXav5YslkqoEoklnzvai9dRH1WFaTd2xZxAt
	 i4RAzMb4in+Ag==
X-Pm-Submission-Id: 4jgWxl6ktKz2ScNb
From: Miroslav Cimerman <mc@raidlab.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	Logan Gunthorpe <logang@deltatee.com>,
	Jens Axboe <axboe@kernel.dk>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md: don't update curr_resync_completed when curr_resync is ACTIVE
Date: Fri,  4 Dec 2026 00:03:39 +0000
Message-ID: <20261204000339.1209921-1-mc@raidlab.org>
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

MD_RESYNC_ACTIVE (3) in curr_resync marks a sync that has started but
has done nothing yet. If the sync is interrupted before the first
->sync_request() call, md_do_sync() takes this marker as a position
and stores it in curr_resync_completed. md_update_sb() then saves 3 as
recovery_offset of the new member, and the next recovery skips its
sectors 0-2.

Update curr_resync_completed only when curr_resync is above
MD_RESYNC_ACTIVE.

Found with FuzzyRAID, a fault injection tester for RAID.

Fixes: eac58d08d493 ("md: Use enum for overloaded magic numbers used by mddev->curr_resync")
Cc: stable@vger.kernel.org # 7.0+
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
7.0+ because cc0dab317acb made the bug reachable by removing the
MD_RECOVERY_INTR check.

Arrays that already saved 3 as recovery_offset are not repaired by this
patch.

Tested on md-7.5 with RAID1 on null_blk members, the recovery
interrupted by writing "frozen" to sync_action or by a member failure:
stale sectors 0-2 (512 B blocks) or failing reads (4 KiB blocks) on
stock, everything copied with the fix.

 drivers/md/md.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index c71c3b043496..5c5d867c59ec 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -10060,7 +10060,7 @@ void md_do_sync(struct md_thread *thread)
 	wait_event(mddev->recovery_wait, !atomic_read(&mddev->recovery_active));
 
 	if (!test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) &&
-	    mddev->curr_resync >= MD_RESYNC_ACTIVE) {
+	    mddev->curr_resync > MD_RESYNC_ACTIVE) {
 		/* All sync IO completes after recovery_active becomes 0 */
 		mddev->curr_resync_completed = mddev->curr_resync;
 		sysfs_notify_dirent_safe(mddev->sysfs_completed);

base-commit: c526b7cd32f75fea6021ffdab287b81cf38ddeb7
-- 
2.53.0

