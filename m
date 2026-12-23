Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985984;
	b=R4bEclHAy36r3pVt+T/SgJ2ETciuMk+I/ab21kd0shS0chIXKtPFx7mrVWo2aE4WmYlV
	 bbIsswx/eDSsItAvdw2ZF2TWKsuruFSshHwLBjoqGRKinaQmSxjLdZqFuWW7NI0jX1Aym
	 7ZQSbbf2LL0kIYCpmvgZVqDxmrtEEib9pDyeTixJlWu2wfPr6T8dESL9D0mG5k5sRKxes
	 r22LpLIHj5fWrLHAXMoY5sBmvuPtxz4AcRz50XO8l+iC8ZJcPG8fBTre89fnjh1XZlJfz
	 5HnrwQExlqd7ucdUru2lvaW4TlBRp3Kwl0zZQIbFIayJQmA2czD1IXzK9zNEJ+INTDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1dmJM9G6XKQzQy91eOYxv/cD7wxiQc2BsWDvxgGJvro=;
	b=zpqUgv/k2PNZMnoC6jWhRxpfZQfV9mMDaYhK0JvRvuK3PJ4mXEPXXzHRPlxTg8hEouQC
	 HrZDEJEsBt6Dl7S8V3yADCraE6LSKLsDD5NVd2rZZIpS4oCYWQ+puCAYOWLTxXBiKsVpu
	 z3yUDXqc2Q2OuQCwlnw8CtubMp3o6ZaBFtx2Fo9w8sKQ8fUbGUWsdBEF0g1Uo+2qSGSIn
	 B0yOZJLh2LwzAhZgBoG7p9vucO+ky5g+Y6s2rXZN7gMFE8AfQqk/EjsQftsdOWhGQqbhX
	 zpibB9Wt6EXiEuf7bQrei11ovtx5k0OpkJKRlLgRH8Koh0T3zlaoUEl9YRb8ZLKjVFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeTznF8M;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38909606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38909606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeTznF8M
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2a394335so1768871eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797985983; x=1798590783; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1dmJM9G6XKQzQy91eOYxv/cD7wxiQc2BsWDvxgGJvro=;
        b=ZeTznF8MAX6QCtRvtnuwD4JitdmQ5JDoMnGedF5foPQ4mfy9cayHp4ydSBWtmEbaHX
         KMmVXhPH3EDcDR9lwh1mEAdRDhRnTo7Xxr7ySiHgQzh6/KBmtGT1Ocjj0dLjmwWmEWuM
         vY1IGv0n/ywWI61/V5JG+f1MZX1Er/2aZSrtBmTQ/H+zNG5buzK4QwwUJn4DXbsxVm67
         fxUbwRdbCaQGNLzrgzRRaIrVYtzeDwgPK3HWM9rGx36ySnhuCxjbXtqvn3nqiGzNweSh
         QnUcnPux0mPeU5e7HEiJ9PcZ3fhdPxXnXAa7fXXapH2frHcYeEXDcn45XzGTfUb8h6NX
         mFew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985983; x=1798590783;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1dmJM9G6XKQzQy91eOYxv/cD7wxiQc2BsWDvxgGJvro=;
        b=zvgKyGWDZx1TaWr3R1SZd1O2SDZ/OMM59dScTixOVrxO8u5vDZWmRf+tn4MdBbDSFT
         kxsUk2PcdTUh1XLV3Yb1SE9UZ8lQpvNXyuRGstpqYqFg8Qly4+UMQ2vt5PAyYTcMdfFm
         QclPKn06EUMWQWMIqiKpv1hGRe1QLZEvCIZmmcslbDm2pZYkFH4MD1iHKkDuxQlZSeUU
         WOqg01HRCtcO3gjWGcknRii3Z08O23tEUYi0Q3p22l+hxRi8FCVQSn7ZzU16dY65mQzp
         n1rLoJ9DBXs7OkwH4R86VdWlIClsJAmnr8Q8NnsHPUsbeYEbbZ+MiZWpBLO1VwntC/rL
         UwwQ==
X-Forwarded-Encrypted: i=1; AL+hErGCVEazX+HI9A2dRMxQfPFB9FgxgURPambjpbfZxKiMXKNiw6kZ0iFIC54tdufkiEfkzND1utKfzrjdDBI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP0RMNJwb+QnvHCA6vIsr/4524T6qm8NJHNA8mdDdTndVUh1oA
	cpYf6luu2rHTqtuok4RBpE/ZHsF2HaOaPzGKiWbUpeI7IJxUmhHU3u88WTYYWA==
X-Gm-Gg: AZFdTZcXcKXnQLw5TzXrFA8d+ZpEV18WhL///qsIz+hXZBjQc6fzyMS5nh4IMOGlhzE
	8YODjPdPhH7nAgSjUATDdWLFmrUVL+WW3x1w8p55A3h1T6xatv54I3ShyFQVA7+bUXum5t/FzKM
	Zavz06i4lFMZF6yG4X93dWNjNpgF7ujW2wtxCt68T7ytITwD/ghBcdiic0nGcTq+I9ETQfIZYrM
	wgOrzz7XlCMSjnQsLGrE2IkTSSKJEIdT9i3bo+topGIcvUtWlFYo40vByp02qDYZCZx/c/9erKs
	gsSPjWc+1CCl99V/HipD7vDbO3rYh1nNX8pVsGAVrGkqcgVATX2kyRaIR5Kv7mns1cFh/U2GSlu
	xjCX24PH1uGqpIAqwnda5etWIHaFepe4H9JtJuN0Derkb5N3Fmk4pM1356edhHejQ/a+JfkKAnv
	TFxFOgXwBx+pnbedRhFRVIkYhRVw/dE/9i9xOIXy8SVwpBD7kQ/2ugTnAgWwDh0fdFTVh9cNsEx
	p6d2VQtmkbHz6zkd3VecDH7jam7Ek8ItQM5G/QPpL23rXS6jNiSeOILspdmPtKJu281yt19dkio
	vMh0qqtw2iqbwDWV+WPCpBCPDOS0RoXdArWDwGjlZZBmN4SK4xTf6g==
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr5125023eec.15.1797985983146;
        Tue, 22 Dec 2026 16:33:03 -0800 (PST)
Received: from [127.0.1.1] ([137.132.219.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm5248554eec.29.2026.12.22.16.33.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:33:02 -0800 (PST)
From: Yeqi Fu <tombox1337@gmail.com>
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH 1/2] xfs: update mtime and ctime on equal-length pathname truncate()
Date: Wed, 23 Dec 2026 08:32:51 +0800
Message-ID: <179798597148.477337.2652574015069209074@gmail.com>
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

Calling truncate(path, size) with size equal to the file's current
length leaves st_mtime and st_ctime unchanged on XFS (both for non-empty
files and for zero-length files), whereas ftruncate(fd, size) and
size-changing truncate() update both timestamps and ext4 updates both in
all cases. Under POSIX.1-2024, successful truncate() on a regular file
must mark st_ctime and st_mtime for update even when the file size does
not change.

Because vfs_truncate() omits ATTR_CTIME and ATTR_MTIME from ia_valid
(unlike do_sys_ftruncate()), xfs_vn_setattr_size() previously skipped
timestamp updates whenever newsize == oldsize and returned early on the
zero-length fast path. Set ATTR_CTIME | ATTR_MTIME at the start of
xfs_vn_setattr_size() whenever neither flag is set, so both the zero-length
fast path (via xfs_setattr_nonsize()) and the general truncate path
update st_ctime and st_mtime consistently.

Signed-off-by: Yeqi Fu <tombox1337@gmail.com>
---
diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index bb7c5b5..abf31e0 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -948,13 +948,14 @@ xfs_vn_setattr_size(
 	if (error)
 		return error;
 
+	/* Pathname truncate leaves the timestamp flags to the filesystem. */
+	if (!(iattr->ia_valid & (ATTR_CTIME | ATTR_MTIME)))
+		iattr->ia_valid |= ATTR_CTIME | ATTR_MTIME;
+
 	/*
 	 * Short circuit the truncate case for zero length files.
 	 */
 	if (newsize == 0 && oldsize == 0 && ip->i_df.if_nextents == 0) {
-		if (!(iattr->ia_valid & (ATTR_CTIME|ATTR_MTIME)))
-			return 0;
-
 		/*
 		 * Use the regular setattr path to update the timestamps.
 		 */
@@ -1077,23 +1078,6 @@ xfs_vn_setattr_size(
 	xfs_ilock(ip, XFS_ILOCK_EXCL);
 	xfs_trans_ijoin(tp, ip, 0);
 
-	/*
-	 * Only change the c/mtime if we are changing the size or we are
-	 * explicitly asked to change it.  This handles the semantic difference
-	 * between truncate() and ftruncate() as implemented in the VFS.
-	 *
-	 * The regular truncate() case without ATTR_CTIME and ATTR_MTIME is a
-	 * special case where we need to update the times despite not having
-	 * these flags set.  For all other operations the VFS set these flags
-	 * explicitly if it wants a timestamp update.
-	 */
-	if (newsize != oldsize &&
-	    !(iattr->ia_valid & (ATTR_CTIME | ATTR_MTIME))) {
-		iattr->ia_ctime = iattr->ia_mtime =
-			current_time(inode);
-		iattr->ia_valid |= ATTR_CTIME | ATTR_MTIME;
-	}
-
 	/*
 	 * The first thing we do is set the size to new_size permanently on
 	 * disk.  This way we don't have to worry about anyone ever being able

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
