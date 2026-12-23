Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985988;
	b=G+q9IcurNZxKlZUiqaMLzGtWsDKzIz1aiChYlS2jnzbCg5dowMSGzJXmvhKiX81TIrvU
	 OfiveGPqX1aKDksxYn5TzrPKpjUhUdx3+tt2konr8OtV+sN4vASsi390Mveqe2iZ3r+Sp
	 pfieloQHAT6f0BC2Alc40GnWX9M2WE0HWq75G5HC2NEr8zsvdmnr80Dk5zVUip5T620JV
	 IQAfTQ4UmHU7ROpU9Oq1/4HLJXhxg7ft/Llj6nkipRcrY372eFoGB0Kkwjte8VHIL/h3+
	 /Sxsuz1ohLhagOolFouTsBYrR+ULpExphopZ/0MPMSN1wjQQwh3c7UdjcLgwfZi8npg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:In-Reply-To:References;
	bh=x92bQKgOnda1b1INRUns4rAPN7WGKw1kHenNyKeeGqU=;
	b=n1W8KpK/u3KzeiI+Sa2AD1hoCu1qPJ8xbRUXIGGapYJNf/mdJpQAPqayLp7Ec4nVqB7C
	 fNMtAqPAx3+Z5Zv/eQ3gV34BKF/AK13En0Y/NL6H/Q3559SGDrbFZ4S8V4eB2ajdUowKv
	 dHIoeGF7cP3ppCBbhM5iC+4UanIBv1t2NeCfw9OysW9trRYO3js4njy1G0D6XyOxvRZr6
	 51niL7Kz26TxiKnj4Di05n5IhSV8Y1lM+rucvKnRE2iHqzBxMv1Zbnoyve69s+9daFj1o
	 REGCBzQVdVKu7J3UBgsx6RVhmLQqsQ7/7P47nCWJZDb6ZgMc6WcLI0lf4i9XhG3AdxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilJBtSi3;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF84606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF84606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilJBtSi3
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so941206c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797985987; x=1798590787; darn=vger.kernel.org;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x92bQKgOnda1b1INRUns4rAPN7WGKw1kHenNyKeeGqU=;
        b=ilJBtSi3a5he19RNz6Z3hiFV/dtFxWPj1QH7w//t2MiB+z7/ea4kqFtBP88JsBODZw
         idl8mc/aWF88vSRc10Rffq1AQfYG7wOvYu6tZ8A5DOygzV8b7dbk98KYq/wZATHfrjrt
         8koMvVIrwvgJAsvwrJ7CQc5Xb20yeDPQHiZejY5zDd8xLCD/qVhg56AQMRHWzPcCDKVp
         A0BEy126rGOBPxdbtwUopWG3bRG+QW1CDdr0jUxJtMEcefUEJm/P3MREr/LuLTby1tnr
         EUj9e9kiLWejm3nl7lokfsWdxwEqpmM51qpSbUcc6lCsYVQvUnXNJblUdIZCrDoFH34T
         QDug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985987; x=1798590787;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x92bQKgOnda1b1INRUns4rAPN7WGKw1kHenNyKeeGqU=;
        b=h4W2ge1yYeToA+PPerW1mMIsrJtfmqCHF2wBk9dpdHo4HFvXLgxF8SElRO1w4Fp7L6
         XOkVXz4J5JrZqkNgruDwrotxcq5d7XvUjRUwKxeuJrhVcSJGOuHHD8m8DBfkNBRybIgK
         RzeodT/zGCGWcrr4xW+zYmvFlCiU2rLlIFMIWu3QrqQ5+/4CkFa9yf0TPGM7oox6LvH2
         NmemuvXQGT+VpbtbrnRVxgmDS+lvfX3jFm7bwWNc/2aLieTv3z9ojqA2S/s0XN2BUpoN
         KT1UYVnXjXbCBS3A6uqS+DmD5Ctsa0oakJbyUDqULhU/zk2KXOx2R8N2a8GlQ25vsnZ0
         dlJQ==
X-Forwarded-Encrypted: i=1; AL+hErHyXFSJK4szWW9MYQ2qpv8DBQ4isl4yBPqr92VplqmHXZ1XGosKAnxYBre79OFhSy7YTQ+t0CLPGdYnXX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlSOLhkTtOzyg23nthEUOHM8Ak5FW1vU3ZLjwKuSHb7xf33lmQ
	oT4i/3s0l8aIEWOW7pf7QmIAm/7fIcEv0pBpy3pqcctsQo5K/JIGJ60wceBOxQ==
X-Gm-Gg: AZFdTZfn1uvKez2qF3lSpl3pHnF2+4/G0tbX2Jd6kprm3OG9HYClJLAwfIkmtqt+Dzl
	9HtF4Bp3frCR+UfDGTLySZt8AwHWw+CilLEG/TBpXOel2QJkmQHKOEj606UXBVtUp2JloudIMMO
	KYcPJ3a7rlYVzXlrJIadnpRax4ZGSSEJhfZVuWDW42IRI3SWADTBMa5mfc2Yq9EF735bz55vx1E
	Zfz2YeUuWQSZhxyZ3fwzT3WyhfY2eaj2t3+9XqJWIfjBZHW0xjlVxCBeeyRokRM3lAP2dquhkhr
	8UOsvt5zQVj1JfCnimjTikd+He6eUSfhpejNXcdD9zmOOztkYLTBkDh843M/u+eRrl5FfQs2lQF
	/s36HgfV90tNPCX0ilh9Y3wngUCIaYwNxjixA+1onAzUgBclQATBMoPD6g7GyfnsaM0Qu3pXo4N
	C5DS3u2g3FIHpeQEKJjs2OVeb6K+r6DJDsrnCo7IlyA7eU1Tj4dXjOA/ZuApxN6oAB+fVfYtVH7
	CvCMFveMf/6F7P5QE023XvsbwgK00lk8eg6+xpZ/9hRGZmpkFfqVH8rd+NDuG3sg75q8+qReaON
	HMoWe10ePcAWEwq6avzhvIh2OHaeCe+TAp36HuRm8qSk9Rq2sc3XVQ==
X-Received: by 2002:a05:7022:b19b:20b0:1c5:d0d1:4e41 with SMTP id a92af1059eb24-1c9b96d2a87mr3228428c88.20.1797985987181;
        Tue, 22 Dec 2026 16:33:07 -0800 (PST)
Received: from [127.0.1.1] ([137.132.219.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm36794757c88.7.2026.12.22.16.33.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:33:06 -0800 (PST)
From: Yeqi Fu <tombox1337@gmail.com>
To: Chris Mason <clm@fb.com>, David Sterba <dsterba@suse.com>,
 linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH 2/2] btrfs: update mtime and ctime on equal-length pathname truncate()
Date: Wed, 23 Dec 2026 08:32:51 +0800
Message-ID: <179798597157.477337.10115025587100857201@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <179798597148.477337.2652574015069209074@gmail.com>
References: <179798597148.477337.2652574015069209074@gmail.com>

Calling truncate(path, size) with size equal to the file's current
length leaves st_mtime and st_ctime unchanged on Btrfs, whereas
ftruncate(fd, size), size-changing truncate(), and ext4 update both
timestamps. Under POSIX.1-2024, successful truncate() on a regular file
must mark st_ctime and st_mtime for update regardless of whether the
size changes.

In btrfs_setsize(), update st_ctime and st_mtime whenever neither
ATTR_CTIME nor ATTR_MTIME was passed by the VFS (the pathname
vfs_truncate() case), independent of whether newsize != oldsize, while
continuing to increment iversion only when the size actually changes.

Signed-off-by: Yeqi Fu <tombox1337@gmail.com>
---
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 9e3dea6..eee4d18 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -5386,19 +5386,12 @@ static int btrfs_setsize(struct inode *inode, struct iattr *attr)
 	int mask = attr->ia_valid;
 	int ret;
 
-	/*
-	 * The regular truncate() case without ATTR_CTIME and ATTR_MTIME is a
-	 * special case where we need to update the times despite not having
-	 * these flags set.  For all other operations the VFS set these flags
-	 * explicitly if it wants a timestamp update.
-	 */
-	if (newsize != oldsize) {
+	if (newsize != oldsize)
 		inode_inc_iversion(inode);
-		if (!(mask & (ATTR_CTIME | ATTR_MTIME))) {
-			inode_set_mtime_to_ts(inode,
-					      inode_set_ctime_current(inode));
-		}
-	}
+
+	/* Pathname truncate leaves the timestamp flags to the filesystem. */
+	if (!(mask & (ATTR_CTIME | ATTR_MTIME)))
+		inode_set_mtime_to_ts(inode, inode_set_ctime_current(inode));
 
 	if (newsize > oldsize) {
 		/*

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
