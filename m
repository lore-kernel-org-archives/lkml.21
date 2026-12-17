Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494088;
	b=227hYzCYHRAdmIQwTFm8e+gu1JtpzqGCY+1ZrTeJA4twxwkrKF/i83NguAoGvHSoOW+v
	 aE7/ObzIdKMp/2BY4Xx7qsmnKCPF9sUOVS8LskyhGjlyknI4Dt1RtZ5ZcHLilxbyXp7cb
	 3N8S48LjWn/QMt22KTC7p/vcFByUBexnYASOw07cEL8ylCVIq5OyZ2NdXlQNf71eB4bc9
	 NGuV2qTH+dKsasWuQMqb70x6X48s10PGScIWhIXe+I63X14mL/ye7ofy0sav8oyQY10VZ
	 g9nTgq2lz1+VPGlqs2ureuBqxSyrE3zyjQDyfGMERXSYW89vtw8FGIT8013hGFdyekA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UueysjaXpFOBVz+zPXCooszMXGTmUkuGm29TTK7NqhE=;
	b=2eE7PCwZzr52QpemPZYte1nqivPJGainmx0kpbU1KnmEj5UNc1r0844cAwFNHaGTT9/i
	 7p7dsSroYQ33zEu7nIEDbpxgLNKeU0P77HRa9mi922kRdr+xfOAEsQ5mU7OVj0TsaZ2c6
	 lBaff7MbFqPw7jJypo/nGxJP3CGggMokuI491Kh68H5wgWxA8qgh8l5U4AL1amMWhw6u+
	 7UxBuk2Uh/CGudjIGdxzVdoD3mf7YyaVgLMsL1SstB7MBw3+9gkGQL82sc3g1dtBSp98p
	 jHpoaeB+qijZqslt2G0zT10Zp0V9libih5hucJF1K1wd9kzTGY611LKrqs9eiQDwW+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O6gb5k5p;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D966606A33D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D966606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O6gb5k5p
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so318661e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494085; x=1798098885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UueysjaXpFOBVz+zPXCooszMXGTmUkuGm29TTK7NqhE=;
        b=O6gb5k5poFZCAcivG/o3qnRMbUN6pV87LSjux5+thgCPqYj64azStVbfMFbOt4DKAQ
         J0zJ5GgZF9G+YMr6Hcl4ywpJZqWoY8YlrYSFXDa8EXJPNhZG2n/mQeqcsdY1aIhy/Tuc
         /8oepZIWM7z+RFB5GY8Ow2UWO9QXsm3HYt2Vk5d2Md7xDmLV3ITsIc7AzNOMiTQE6SJb
         Y2uArWrKiREoOS4xpmZB7JMJexgsflzFFplWQw/zyYZq5df23nVKAS0Xep0DpS/iDU4d
         4T8gGOGDKCW3f4e4D+KZz13wdU5BDoN4qlsKUcVXWsNjBdGdYOxL/EaSCo3A+jz5zLmU
         ECAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494085; x=1798098885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UueysjaXpFOBVz+zPXCooszMXGTmUkuGm29TTK7NqhE=;
        b=QNxcqSlvlALhJsSMDEJYEvyo4Pl6eykLLbGdNy00BiJJgiTsh0DPC+/FhwdFNPHO9l
         l9IYsFKZbA7X7fYNO8E3Wm7blsejNOOllecU0FK6EmNbbS+8cqmJQMiot/HXUihCgSHI
         MQZ7OtUkXyYYlirLzvnidZwVqcFX3pDr9t7kHuQMrk29Ro22OlGMIZOr7q4KyRRy8Nly
         JWw2A9ZAT1AHLSGDfCUIXgoKjdpA50LUqI463yxlIT6wb/YJrfVR3RIM9xwziD9suD/w
         GjZc1Xp7qt3G+ZeMrNIsLhvyXa6r1PtMFzeMh0cS2BSkN+z5+cxHs+HNxzBwKRmxnoxv
         V6gA==
X-Forwarded-Encrypted: i=1; AL+hErGBiO9cGHpLsFmb4AK75O9N3GlQ6EOjlJOsK9YkmlBW94qtHMLnFJ5gL17+gbL1vhy2uFqbXZgSxCkntG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbgpElxd4MjRPeUUSIWYRStATDlt9e8xh7zD7yYozfe809Okue
	LuFRkwpAcUK/SkWw4hx8nrXXuCZOhrfkgdnhlTK7asf0erdFP3CUvUdCsmmAdcY1
X-Gm-Gg: AZFdTZd1XHLEZsCUD4J9u6FVAqrorvOTBLZqi8kEn4OKEDrZkWaq8Cd9nZskMsFQt9Q
	BO94biI5+MiU1ZSotpkM7bwjTqnsk1ICgoe66dr0cF6iEjFddpHCPTkap5kA7JckdR6oagoSj6v
	BeZrOUymAzIOegXiT0hnV6mVXqI3fkpxpvZoXmPttxrkN6LfJob7jXTLNa2NUWFT1tTOtBax7mV
	0NyEgMfB7Y3deGq/CGfPsRjZMSZPehJlmoaBzx4JjQK1Inw1GNjSfdj+4SXJIHy0ktIwWMR157l
	/+cA0t2JIe7weasP57pDW+d3NnDx2v6PDPWlkeaffPSIXUrc4PJlUeqS0MEpGMfuHEVE/y6G9u0
	j4KyeCaVX27XbBDo1aIs88cetI/aSa9V5b/WB32VhyPvCDfqZQmNz17mFRllBZ0Fip5J+wHOGwB
	6tgTioMFg2IA55qTdy4ziM35iVIHKmX9pGq4BvQWkGBvmE161wcd9sryF+MMRdMIT4RHmM1O/Dd
	AKFvz0hg7lIHlMUbGy+j5PCQK2PRZZGIkY7G09qubdkXxCTubyZi9Pj9kv/dp+xE4YbnXIdGiWA
	naiTt1R9bw8z+Fi+vaEn2aBBkOCoh4LXPomL+wWcuyaA8hkxenlQhVYYuR1faWjeo1JaSz7QVAp
	1esW/yg==
X-Received: by 2002:a05:6512:3d8f:b0:5bf:f2ec:452a with SMTP id 2adb3069b0e04-5c55aefc3bbmr274561e87.33.1797494085089;
        Wed, 16 Dec 2026 23:54:45 -0800 (PST)
Received: from xen ([2a03:ec00:b989:e414:8e0:afff:fea1:4b57])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm1608664e87.78.2026.12.16.23.54.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:54:44 -0800 (PST)
From: Mark Shishlov <marks.sislovs@gmail.com>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mark Shishlov <marks.sislovs@gmail.com>,
	syzbot+1d096d31de6a0491b55e@syzkaller.appspotmail.com
Subject: [PATCH RESEND 2/2] jfs: don't mark the fs read-write when a rw remount fails
Date: Thu, 17 Dec 2026 09:54:41 +0200
Message-ID: <20261217075441.3360398-3-marks.sislovs@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217075441.3360398-1-marks.sislovs@gmail.com>
References: <20261217075441.3360398-1-marks.sislovs@gmail.com>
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

When a read-only JFS volume is remounted read-write, jfs_reconfigure()
calls jfs_mount_rw() and then clears SB_RDONLY and resumes quotas
without looking at the result.  If jfs_mount_rw() fails, for example
because chkSuper() rejects the superblock or lmLogOpen() finds a dirty
log, the remount returns an error but the superblock is left marked
read-write with no journal open (sbi->log == NULL).

Write paths then run on a filesystem that has no log.  txBegin()
returns transaction id 0 when there is no log, and jfs_create() goes on
to commit and end that transaction:

  Oops: general protection fault, probably for non-canonical address
  KASAN: null-ptr-deref in range [0x0000000000000678-0x000000000000067f]
  RIP: 0010:txEnd+0xdd/0x490 fs/jfs/jfs_txnmgr.c:508
  Call Trace:
   jfs_create
   lookup_open
   path_openat
   do_file_open
   __x64_sys_open

Before commit c79d967de374 ("quota: move remount handling into the
filesystem"), jfs returned the jfs_mount_rw() result directly and the
VFS left the superblock read-only on failure.  That commit started
clearing SB_RDONLY so that quotas could be resumed, but did so
unconditionally.

Return the error before touching SB_RDONLY or quotas, as ext4 does, so
that a failed remount leaves the filesystem read-only with its quotas
still suspended.

Reported-by: syzbot+1d096d31de6a0491b55e@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=1d096d31de6a0491b55e
Fixes: c79d967de374 ("quota: move remount handling into the filesystem")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Mark Shishlov <marks.sislovs@gmail.com>
---
 fs/jfs/super.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/jfs/super.c b/fs/jfs/super.c
index 8180d83d33fe..108723dd1664 100644
--- a/fs/jfs/super.c
+++ b/fs/jfs/super.c
@@ -407,12 +407,14 @@ static int jfs_reconfigure(struct fs_context *fc)
 
 		JFS_SBI(sb)->flag = flag;
 		ret = jfs_mount_rw(sb, 1);
+		if (ret)
+			return ret;
 
 		/* mark the fs r/w for quota activity */
 		sb->s_flags &= ~SB_RDONLY;
 
 		dquot_resume(sb, -1);
-		return ret;
+		return 0;
 	}
 	if (!sb_rdonly(sb) && readonly) {
 		rc = dquot_suspend(sb, -1);
-- 
2.56.1

