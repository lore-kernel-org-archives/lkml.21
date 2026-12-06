Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559224;
	b=NTME9RS9PcN+YRkiXlCn3Of/6QzqsiMhVeMiNLO/zjH0jxgcIQsRMV/P0M2928NDoGhI
	 sqDPVK3clXEM8aPFxiFzkWkJj3Azc2suAcXfAGwfrs1dT2OZgDg+lIrcR3wH5jUKQ0n7n
	 ST5A07kzeNoTtHSoXiiExFdFhIVBcad18hubYxYPRa6VW3aAQOakUx6ZKxA/lFQzj2Dpd
	 iLnMZx1+iTaJGM2tNM27oBRh0E1X8kepgdyQQEOZEphkXclPLUGOfAv/391zcqD5eRnW7
	 X/KtotLG3hs6PqsFwiOwB3GGK5kPbPlY0iwaZnx1tQUjDGJXjMYaYQHGZsl1+8iZn4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=N/46iJqBsLYEFeImPrHDgyjYAnvKrNRTyRkOJKCAHHE=;
	b=RnOGE2yS5N/ddUAzNMjjaQ2JQZ0mO8NBWxCSLeNd5SGOO0UE8IVXQ6KUtstSuvCgeC0Y
	 JZ/vytFFcd/hMltecMovIh3l6dD2Eq8OHO4rq1iAtZC6MUKsPTdHpj6azbVsf4iYgB1qU
	 ryjUaIgczqtyoYYmRu+F0FvHX0QMX+IFDzl2utXROLZzJLhHJQTR/IT36QyA0BrfB4znb
	 ZazbFotivKTsKyaZQA5rKMqqelEiLgxWieJtnUUHXJx+K2meDDSUocLq5bLx9d2JWKunT
	 +KzC55fBNTMLQkBJKLWEeRmNYMqA2J+LwYwn1MtDuRu4AeNjm86VUyF5RGs3JyUfONw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sdpab5CS;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4E1606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4E1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sdpab5CS
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f046b0adc0so16185985ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 04:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559223; x=1797164023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/46iJqBsLYEFeImPrHDgyjYAnvKrNRTyRkOJKCAHHE=;
        b=Sdpab5CS83uAFRn27v1OJJyV5i9ncwsFT8ybXF583zIxvOIYg7YI25SCJdfC3jSqGq
         d8zgj8p05pDkJdRf6y45ZZMVPaoJzTlnZdIYdjxkADAnXyfNkcmO2dfJeyOF+3KDVREp
         6R3W+FtDh63f9N1LlnDBNGg2Ntsj/dLmQMghPmXO7xm5kkbxqBXg1HBFbrx/eepF+fJM
         dThkdUg3/O4FmGJuls+Oer23IgNdLoFajn8xlW8pidK3CAhjSy49apUHLeFLEC/Hpu46
         cW1bbLqYfvgX7kduVXmjasfsN6w4TFofHrAnL2oQp0Ik6ebrWZPuW+RgUruHPRxBbptc
         xTRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559223; x=1797164023;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/46iJqBsLYEFeImPrHDgyjYAnvKrNRTyRkOJKCAHHE=;
        b=wLusRhQgIMv0IFOFoHxl5Qi1CrnIDcTMfUxWSamAtya7fT356jwShY0ith3P+kK9WA
         uAOROlaStHGZAmoqth2CcU/AMiF2JafjiNt99GAfBVzj1BrZ4JRPr6fANzvqD0IUPQO+
         6qLMnaxX4pq3lwV9Z036iO3puZZQ5GB6TCQ0d0ehN3onPB1jc17RYzlD+FlB3Po70zLC
         RLu9THchG45JVEAL9cjN/bUef0KeKmUmJFCMG33efMnUOikV06QgMmjigwMoJlLds4Ut
         Db4pDcFnResHB3b0hGaKcamKw4Rwd3UbNs1cAnIuDzEO5IfD7W0gRqkXckaO4inzWH+E
         bp5Q==
X-Gm-Message-State: AB4q+uE2EzA29u8kzaySIZt1rUa2LZCNgzjbEpgAxDzI2WK8DgzjHC3F
	6RhapDEQ5USd2uCJMqkGcwvxjcSopaidc/+8uB6R0xEgMeoIMLxuxdwU
X-Gm-Gg: AZFdTZf0bWanJJI1Gk08Hf+6ZTA7GY5HMBKcXkf+u1YDaa4WEAFvTXJdDelgVxyNawP
	GpZ/dHuEts1r9YnGLnulI9bNFvXn/xEVvTmfFVWn8Hv+GhxMFNfJ11/qjWz+q6NT2tCt2eSVeoq
	t1Sm5dRzSRcwN3hGf1RddWkccpE6irguJoRRfl6KWsN20kccZVI3ojy7DwBjqqKH0kKq6cgey7L
	5/est9m/LrHdLevGH99LZngTw+32XGfUEwRzoDs3jptGPYh3/ErRi83ofdWeRh9bZR5+34qpluz
	oO9Dt31inOkJY3SgSlWyENM0VTwhBdYJIsF3A+tP9qCUHsr3IhQwjB5ngBJ1V4Bt4RY22M1UGYj
	JS3bDnwT7JAnrsK6CIQEyseSvzKTiZ8TQJvgXhMWeJf3QgyW5Gx6MQnaZtipcNEcKG7YgI66xlf
	LSRdav4JQPBRTcsVlGKmEsykUCv97O5X+THOyCRnxk9r0ZnYxebgYkgPcEawiGBHZVliiyUXynL
	2vWQx/FhZE4l5EB/vjKlZrN4VN0ESKrb7p4MxHg2PDRhTT1hjiSo/Uks63q7+X1RGrlh9a2m/8r
	YaDjnEmgMpL+u3vE6H0TXND5Xrez8IeFa8AXmBov9Xg=
X-Received: by 2002:a17:90b:6c8:b0:3ac:a203:e092 with SMTP id 98e67ed59e1d1-3b5e054f7ffmr6331935a91.1.1796559223398;
        Sun, 06 Dec 2026 04:13:43 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm12173781a91.11.2026.12.06.04.13.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:13:42 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gfs2: validate quota inode mode and jdata flag at mount time
Date: Sun,  6 Dec 2026 20:13:33 +0800
Message-ID: <20261206121333.492868-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

GFS2 assigns gfs2_jdata_aops (buffer_head-backed folio->private) to
regular inodes with GFS2_DIF_JDATA set and gfs2_aops (iomap-backed
folio->private, storing struct iomap_folio_state *) otherwise.  The
quota writer gfs2_write_buf_to_page() assumes the hidden "quota" system
inode always uses buffer heads:

	bh = folio_buffers(folio);
	if (!bh)
		bh = create_empty_buffers(folio, bsize, 0);

During mount, init_inodes() looks up sdp->sd_quota_inode without
instantiating it or validating its on-disk mode and flags.  Since
commit 2164f9b91869 ("gfs2: use iomap for buffered I/O in ordered and
writeback mode"), clearing GFS2_DIF_JDATA on the quota dinode makes
gfs2_set_aops() assign gfs2_aops instead of gfs2_jdata_aops.

During quota sync, gfs2_unstuffer_folio() queues the quota inode on
sd_log_ordered and gfs2_write_buf_to_page() attaches a buffer_head to
folio->private.  When do_sync() flushes the log, gfs2_ordered_write()
enters iomap_writepages() and iomap_clear_range_dirty(), casting that
buffer_head to struct iomap_folio_state and locking &ifs->state_lock.

Treating a buffer_head as a spinlock and dirty bitmap corrupts the
buffer_head and triggers BUG: spinlock bad magic (or a lockdep warning)
in iomap_clear_range_dirty().  Triggering this requires mounting a
crafted GFS2 image with quotas enabled (CAP_SYS_ADMIN) and performing
a quota-tracked write before unmount or quota sync.

Lock sdp->sd_quota_inode shared in init_inodes() so its on-disk mode
and flags are instantiated even when the directory entry carries DT_REG,
verify S_ISREG() and gfs2_is_jdata(), and reject corrupt images at
mount time with -EINVAL.

Fixes: 2164f9b91869 ("gfs2: use iomap for buffered I/O in ordered and writeback mode")
Closes: https://lore.kernel.org/lkml/CANypQFa2=8_kKc4KpY=tAdaDq+p8TyL-wtEQPEfp2aewCXbTjQ@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/gfs2/ops_fstype.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
index 6ec47376aecf..62375d367cce 100644
--- a/fs/gfs2/ops_fstype.c
+++ b/fs/gfs2/ops_fstype.c
@@ -837,6 +837,7 @@ static int init_inodes(struct gfs2_sbd *sdp, int undo)
 {
 	int error = 0;
 	struct inode *master = d_inode(sdp->sd_master_dir);
+	struct gfs2_holder q_gh;
 
 	if (undo)
 		goto fail_qinode;
@@ -862,6 +863,20 @@ static int init_inodes(struct gfs2_sbd *sdp, int undo)
 		fs_err(sdp, "can't get quota file inode: %d\n", error);
 		goto fail_rindex;
 	}
+	error = gfs2_glock_nq_init(gfs2_inode_glock(sdp->sd_quota_inode),
+				   LM_ST_SHARED, 0, &q_gh);
+	if (error) {
+		fs_err(sdp, "can't lock quota file inode: %d\n", error);
+		goto fail_qinode;
+	}
+	if (!S_ISREG(sdp->sd_quota_inode->i_mode) ||
+	    !gfs2_is_jdata(GFS2_I(sdp->sd_quota_inode))) {
+		fs_err(sdp, "corrupt quota file inode\n");
+		error = -EINVAL;
+	}
+	gfs2_glock_dq_uninit(&q_gh);
+	if (error)
+		goto fail_qinode;
 	/*
 	 * i_rwsem on quota files is special. Since this inode is hidden system
 	 * file, we are safe to define locking ourselves.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

