Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245759;
	b=HAHNT24RP6AvZzw1PcVWrSQTpdTks8y/qcK2PNUJmv8pQ7i3BWsMgWxlqDFHkxcgmJ61
	 AGoucdiyZAPiwx/Bd3wWq5mDBascbLG4KYPA89iAeF0l5Oxglm3n8xgTzqjPLNc2mSR77
	 YAJZMBSiWMl+ptFpH0ESvsE+qR1u8xwcm5tjTAkHe09pwOKGMr90INfriub4Pnnm0fo2G
	 NhZL7NdvTLsiis7wAaBTJNhwIJ8Ir+10tOkcTsjVEHsDORLmqUqEsaXECoteupiQPnGgh
	 kMmnPKPbOyibcKQRjay5nQGpzWyL1DIxBQa9KJ6P1u/wubO0Wecqot+HzYwmgIqIsoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=igsCUwGZo0U3O5tsHNxlO2GT3GeHI+Mv70dUspk9dDs=;
	b=i7NILWT7Uv2zKNnHzeflOSP0grp9KTQcFtJbtF49sCTRYuSbFd5tkT+o25R9Q3c4YEwX
	 Bq7vAPVdqQI8kOVcetPeydRG9KXLZNKDvxWjB7MLPMJ6+JJ4XnFsjGtAgpV4KsNvvQOQr
	 yt+Telm3PlwNKWZhuVrelK9WnqWCipU08QxtYXgZ6o22Ttt2mJA/PurIJNAHMaaeRGVwA
	 vkmMf94Ut7Mn14nUDHVAwMHyH0hK4e9pr+zdNCK9U9RXbALzeCF8Gk2sVTjUwcBKFq8x3
	 0tFf9d+2ihLXK2klOOHSDli2gK64iE6Eio+HXiJEOxZ5TPCzl6W2Ik7+DEqEYvaWBdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pk1hqLDN;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F6A606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04F6A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pk1hqLDN
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so13450225e87.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245757; x=1796850557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=igsCUwGZo0U3O5tsHNxlO2GT3GeHI+Mv70dUspk9dDs=;
        b=Pk1hqLDNZHoRpK8CzABtDMAUEyQJa/dDZ6QpOSfOkGYnGb3LGCYmeAkche+nYy2gfb
         yuLGwKZtsYr2IrJPvjGocKUsUdL1nZejcXVlDL+pc9w0hWxGrnFtnNiVqHxb77s5FV9L
         frdoN7XoX5H4Jf1oqIoivh5FKstZA34B+qDNLwTo8DsF2gKKejKqnuRieaI2Endrbmqk
         ukyDZQ5GevbNxXpPyJsO2Arba2Egl0WFXv4mfg+TXzNOokbcY01EC/TB2JNv3zSW7Z/A
         nTkw1W7bzQPC2wBlB++nre03Pyn2zHMIPw1rJh8Jx2O3P9wv0C9XlbpOlUJF9w+ghq/G
         299w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245757; x=1796850557;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=igsCUwGZo0U3O5tsHNxlO2GT3GeHI+Mv70dUspk9dDs=;
        b=RujhQhBkRkEDtgmm6zMFV6AhkPA4g3POCHHjBszzymGxCGPJZgHp/8GMFJTaNxdKN3
         XqkXSmz3RJzmmkiQF7VF7QxVesNaD6aw1Lec6x1eMIERDr1YpWGf21R8SvHIDwpiWNkn
         enp26jf52xuM2d7w79QHB/OjRYddg4sdnC/1H4pezPOq+XitjMm7umOJt5V3FOHOLYKQ
         of/4N8qw1q53Gol9l7FstiVE49b5VBtwFGO7NxrkSagHpguVzYmhv26sfWTMAWZU/ZHo
         vgnx/8i3lsJsXNalHZ3hGHnip2r64M4N8Wyt5WmVCCOYlSLXDdqObDRa+W7MU8e+M+CT
         bPvA==
X-Forwarded-Encrypted: i=1; AL+hErE0viWZ1mDnc+oCFWUkU8Wy1IDV80BbGLZCDuk1qFBVb+ECuOwZPt48JQgdTf6OAUQkxoWWPc4TOGxhOm4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kPK5Jj0cTIDxU6vsd2OGtUG+fm7hv2G4WY6zp2kacA7P+STfO
	PGzmEBdCwjgLJfkhIfNpuIOv3JJTFniBBBW/XJFm9P7BoKXpVVhNDw09
X-Gm-Gg: AZFdTZezAI98KH7vfa9dCMLMlKlDR7Dez/etgMmzme3W4LqjYz69Bz8MSBomiZA0dRe
	B15s6WavW1XRhvMARNHQgLtmSncqLmDsSelMKe9tU6yxyb5PKypq3Npnigmjb1hdPpvYUGVYg92
	FEB/h+B9WuF/FWSLFFZELzsrdW8difLX0b945OJGeNO1cFAzNGwFhs0FpQ6MDUNfRmaeCsTnage
	IRifAtRdvxfZIGcrN4dEB314KjJGoxl+pte7jT/rYlBU8oN5zg+DWuM81Y1ShWQrRnJu2iMNIxE
	AOTXLyLjwGucAkROJYQ8/Gbye7VPxyC/fD/C0fu2OWuAj5gL9mO7X+aaxexXw2Mf1DQUNe8vrkA
	0q29/PExz0BwKKK50z6knczScU4nWFbfbBRRp1JrrY+L4sIWgrEIxtY8xqsHUtMK25B+AEWY4ms
	518sfvYy5CUG0FM00I6WObX2qj2EYg0L6CsUqGDft5rnl14R45mYfrzPxipnr2Yo6L0OQXlLbR0
	4jrmNs6ABfaf5mRC12vpY2ZqpmFQyClGGVh081S0jJNbUAO/DHpKN+0INH6SZEt7DJD/TV9ofyN
	UWYUKN7Kz21yFd8/hDdknu47oL6uplMvgpaXG0PjuOgvF8x3H8JmSyexnhk=
X-Received: by 2002:a05:6512:23a4:b0:5c1:5b79:de99 with SMTP id 2adb3069b0e04-5c1bc682139mr12191971e87.9.1796245757182;
        Wed, 02 Dec 2026 13:09:17 -0800 (PST)
Received: from xen ([2a03:ec00:b989:e414:8e0:afff:fea1:4b57])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcf33b5csm10180706e87.8.2026.12.02.13.09.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:09:16 -0800 (PST)
From: Mark Shislov <marks.sislovs@gmail.com>
To: shaggy@kernel.org
Cc: jfs-discussion@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Mark Shislov <marks.sislovs@gmail.com>
Subject: [PATCH] jfs: make remounting with a changed nointegrity option work again
Date: Wed,  2 Dec 2026 23:09:12 +0200
Message-ID: <20261202210912.3437967-1-marks.sislovs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

jfs_reconfigure() switches between the real log and the dummy log when
the nointegrity option changes on a read-write remount:

	if ((JFS_SBI(sb)->flag & JFS_NOINTEGRITY) !=
	    (flag & JFS_NOINTEGRITY)) {
		...
		rc = jfs_umount_rw(sb);
		...
		JFS_SBI(sb)->flag = flag;
		ret = jfs_mount_rw(sb, 1);

Since commit 945be8ca819e ("jfs: convert jfs to use the new mount api"),
the parsed flags are copied into sbi->flag at the top of
jfs_reconfigure(), before this comparison, so the two sides are always
equal and the log is never switched.  "mount -o remount,nointegrity" on
a read-write filesystem succeeds and /proc/mounts reports nointegrity,
but the filesystem keeps using its real log, and the reverse change is
ignored in the same way.  The read-write to read-only branch is also
affected: jfs_umount_rw() now runs with the new flags rather than the
ones the log was opened with, so updateSuper() can pick the wrong path
when nointegrity is changed together with ro.

Every branch below already sets sbi->flag at the point where the old
code did, so drop the early assignment and restore the previous
behaviour.

With this change, remounting a read-write filesystem with nointegrity
marks the on-disk superblock dirty (FM_DIRTY) as a nointegrity mount
does, and remounting with integrity marks it mounted (FM_MOUNT) again;
without it, the superblock state does not change.

Fixes: 945be8ca819e ("jfs: convert jfs to use the new mount api")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Mark Shislov <marks.sislovs@gmail.com>
---
 fs/jfs/super.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/jfs/super.c b/fs/jfs/super.c
index 8180d83d33fe..ea2c5a5c7f9d 100644
--- a/fs/jfs/super.c
+++ b/fs/jfs/super.c
@@ -369,8 +369,11 @@ static int jfs_reconfigure(struct fs_context *fc)
 
 	sync_filesystem(sb);
 
-	/* Transfer results of parsing to the sbi */
-	JFS_SBI(sb)->flag = ctx->flag;
+	/*
+	 * Transfer results of parsing to the sbi.  sbi->flag is updated
+	 * below, once the log has been closed with the old flags, so that
+	 * a change of the nointegrity option can be detected.
+	 */
 	JFS_SBI(sb)->uid = ctx->uid;
 	JFS_SBI(sb)->gid = ctx->gid;
 	JFS_SBI(sb)->umask = ctx->umask;

base-commit: 0df89587a56e0f0392a9d5380334fb87ec4f2690
-- 
2.56.1

