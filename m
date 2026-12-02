Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181384;
	b=0R8Bbmthzk35NLcolV4OnsfO7zA5qSkN/c4SeJ2G5DCCU9oPc6Hc6g+214sRrg2B49SU
	 aJ4M259p5F+JE46z8r5Wif5n+bwJgs/t2j2PdKQukPMOfywu1aaNVe4ZAaV1m/5+CPun/
	 PGPlUCUBF23cFdWAROH8C3iT+rA1WhUkRSgytakpqUXs6FwddS2gnftajCoNo6Lz0nuZ6
	 Oei4oM6hUYdAZJWyQ0NTbC/m1KQSCP4W6MzF7ssHqlCMbzyjgY5Tj3q9ZsRDfoTZDQh2o
	 6kn+KU095fzs3TTYCm0Pmyq7lbC/duDEuGlRIzbv7kD3UdxDRbprTfiGSUFdJ3IxIhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bL9TzBSFT2o9jTf8bwhOz6J81ytTkGHbavJEjtoeXBM=;
	b=TLVVrECWJbhGBsCohw9PEJUwPMM810xMU+68aNJVxJNjAyQxh1Pd88UWIEzwojzO2Rtb
	 sXHS+qvwycU52w4Km9//KNxpgqM1ng9Tzyk6x0dfmzon+nUELP2ZpieMmo72zAMb/jWOm
	 vBYWx9Zb5al5DOM7ijYbS5b8CSOv0Ec9PlpIZ/GNxwhHGB/0u1WwVbrjhJoCHJCDEkIqm
	 6YaNAeqoFGb0NhoqTDQeUllDszUw06bqPodxH0ALD0eNIdadkGOeW19x3EHR6MKVL1KVO
	 U7c3/rfOIeJUjPLngfm20ginPgWaTTBQVrS+qOKza+ySbAq1Qw/UZ3LIth5VjpmG7mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oKpkwVoY;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D947606A68D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D947606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oKpkwVoY
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso11140739f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181383; x=1796786183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bL9TzBSFT2o9jTf8bwhOz6J81ytTkGHbavJEjtoeXBM=;
        b=oKpkwVoYeYjbZ7QuCPpIW0/3VSnI5flq7wpWBy4j4+RvAD+zDcZEG4VzFp8pnTgWeJ
         xhfwlc9xt4zYUrTxuLNeSjrXOaZ6QhskblN8ACw0ys0pPJo9/Imyvt7jdFJAbSB8MWuL
         /F4Qyg5tiNPx6m21knSQ8bAebXP4B2NpneIWPrYJ1UWGlac+OExHcaS4nBIGn4o7wJ9g
         CCoh1wSC5Z8GT7EauP2s2/YfEkYUMFjFuwhrD2YgHG/dnrUgSAW3Pzqfid26m+ObBe9l
         Iso/4PQ+I923xzAGVhpJetQma5/r9a6PZ3q7gPxMbfH8Y6eU8sJ2rCP+z/JHZINjbe9o
         JxuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181383; x=1796786183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bL9TzBSFT2o9jTf8bwhOz6J81ytTkGHbavJEjtoeXBM=;
        b=A7i67cylQQ2VE5rQeh3CZ1ldwJxW+0/pXTN7HOJg08GJ9ZDXSfDIG8m3AtLcXoyYtK
         myaaRNyJCd4wM5xoQQ6htHJ7kRKU65mYbGZyRn3Blg8d1oynJYHFvuQRxM5eGP34oibS
         okQ4yCv6gGChn4cBGgpU9/c6jSRmgmIg27zQ82wnBfviwN/PAZpcW9dUzjsxxQdGLit6
         xNcobajaPJsGbSItSMTN+MUXhHJeJJS1RVlwUqQj9onUulU+EoIK6TshIXAP0dTUI2CZ
         xtb7flaupOX3g0UDYTfIeyPdu1JcDwuc2k3usu2JoDV9e752kU4JQ/lkcWyM2nxEYmik
         8JOg==
X-Gm-Message-State: APuU4Z/OLgfj0J+LE+M40Nr+90qzk2ysZR0a33QsvmQ8Q8jhGQlN2tXA
	ZaG/AMXtUYcmAo2207m4LKT1lxMzum+vtsYrsSN+3oPb/wWbxyuXnPS2fu9a5/bssVouuHeV
X-Gm-Gg: AZFdTZeaYU8Pg++O7xZMM5tLr9hOd15FjKkwAkQGONZ93ZSYzdIWahzXYsIz7OcFdWH
	Fo6joERfsVrDyvLLSiQ8e/KGMJ1AATGLrLAR72fUusxDrdHsCFHyrrE+/Gwl2fUcIa+HavLNkik
	UCzslpOKv6qY4lvWmylRakgAtbj4icPK1MOLCH+EecEde6+r1XSn7/5yXwbjYq+0Fn1oFJagS1J
	29+9lzQ44YirvQvjwpEaAyDH5BKLoLtmTunGB6Ia3oVbm4rpybSSZGK2SMvhtVD8V38mnhYQ3Mw
	OHGVLa94l/E71wuUcJnZ9OnnusO17rQbaqW6Sn+oHxrEkEFZB4714L2fY+1oEj1c60m8ymBpKJ7
	+bWabpJtq4Kg0ePptI83XmkzkodCBOrcu6tmyjlx/SVY1vLuEkkyid5WNvolb0h6UGZx0lll/Xk
	p7BWhVT1X1it65ht0AKFMw7ONY+VMxacfwg3PQDpGNrzS0nrR/TWeBVwLIxSnIauw5YbbtmPXIV
	6ANv7lRev8Me4kjEWF6M21dr7Ai2D75KX6/wfbmH0sBec2vLWcuGFkKg7osDi54lsBtNG69ufwF
	RN/NtN0SOFzGWarlhvIQszAp+PO7KXvNYBRFuw==
X-Received: by 2002:a05:6000:2282:b0:4a7:bde4:4d15 with SMTP id ffacd0b85a97d-4abb71cbb96mr74149673f8f.33.1796181382868;
        Tue, 01 Dec 2026 19:16:22 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:22 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	linux-btrfs@vger.kernel.org
Subject: [RFC PATCH v2 16/22] btrfs: Use PAGE_SIZE_MAX in a static_assert and min_t() for PAGE_SHIFT
Date: Wed,  2 Dec 2026 03:15:19 +0000
Message-ID: <20261202031533.1665444-17-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE and PAGE_SHIFT are
not compile-time constants.

Check BTRFS_MAX_FOLIO_SIZE against PAGE_SIZE_MAX in the static_assert so
that it holds for every supported page size. In index_one_bio(), use
min_t(u32, ...) to compare sectorsize_bits with PAGE_SHIFT, because
PAGE_SHIFT is a variable of a different type and min() would not accept
the mix.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/btrfs/fs.h     | 2 +-
 fs/btrfs/raid56.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/fs.h b/fs/btrfs/fs.h
index 2dd167c32d61..892626ab6d0f 100644
--- a/fs/btrfs/fs.h
+++ b/fs/btrfs/fs.h
@@ -56,7 +56,7 @@ struct btrfs_space_info;
 
 /* The maximum folio size btrfs supports. */
 #define BTRFS_MAX_FOLIO_SIZE	(SZ_2M)
-static_assert(BTRFS_MAX_FOLIO_SIZE > PAGE_SIZE);
+static_assert(BTRFS_MAX_FOLIO_SIZE > PAGE_SIZE_MAX);
 
 /*
  * The maximum number of blocks a huge folio can support.
diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
index 5ec31299f1c3..f614877316fb 100644
--- a/fs/btrfs/raid56.c
+++ b/fs/btrfs/raid56.c
@@ -1289,7 +1289,7 @@ static void index_one_bio(struct btrfs_raid_bio *rbio, struct bio *bio)
 {
 	struct btrfs_fs_info *fs_info = rbio->bioc->fs_info;
 	const u32 step = min(fs_info->sectorsize, PAGE_SIZE);
-	const u32 step_bits = min(fs_info->sectorsize_bits, PAGE_SHIFT);
+	const u32 step_bits = min_t(u32, fs_info->sectorsize_bits, PAGE_SHIFT);
 	struct bvec_iter iter = bio->bi_iter;
 	phys_addr_t paddr;
 	u32 offset = (bio->bi_iter.bi_sector << SECTOR_SHIFT) -
