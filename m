Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452238;
	b=no8wWFls71PJgHdDfmRqZYK3xgBS2NKQqLmJCGiptDzuj+LyZabZJpSGpovlUFCxFneK
	 tVYIUYSqvhR0a3Bxq0TGdze7q2YG1wYEhC7NHgu/wt4UqmDrJzAz4+BUnYitxw6VxlEV8
	 xKW8gjEddwtylXT6hPmvcflgh70J02bVD/Jn6hZC8zZym2MJgoECTR2a+taHDEmlYfcwR
	 ZPNMsRApee1rCDHhWKeDm+JPLYHg3X7dysGWNLLo7j5fHgDAvJhmPd9IiYolV6z5SREQZ
	 jRLa8CzAkjGCkX7tDPRD9L8obkWC1XPu1iWd2dbthSi+OtJcvMxZUwaaViyrzXveejA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452238;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=uOsyYQCuFetLq5XyaS2NY7PENP7F+hVNpSAA9C9KQOs=;
	b=zzQPpipVpamva1nHtBC4MtMuli8nyRLY0naXJ0iOp8gQBw2rLQKHyzSMxmP+sqoGv5iH
	 j/2K35JtVnRPMtdyYsp+4URrBrGk0D/aVTmnWaIknTcFO1Vy0B0M4jx3h08X0NyCWx25s
	 AMykXg4ItomhOx+PPMTVNcr2HnLVa3TNQfHFvKQYCQuhAxaWWWaOgpcdCdHPqhw0LuPPR
	 58Pq/PVYpPNpCsGExiC1Ot6SlZe4ZfFlbTOGbHbe1g5tsggAXwkuCocV0Uxre3KsNJCUJ
	 mIIX52IlBXeuNxA//cqLwYj/yQLWJZ/iE2tcFSzdddv6dFmN7qoLRjIxaxluzPF8qug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="ULY1aft/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="f/vyV2YU";
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDE2606A6A4
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FDE2606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ULY1aft/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=f/vyV2YU
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 1F3CF1300177
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:17:07 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:17:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797452226;
	 x=1797455826; bh=uOsyYQCuFetLq5XyaS2NY7PENP7F+hVNpSAA9C9KQOs=; b=
	ULY1aft/Hdetn8aLqiHVRXpxcD/XJg6cfSnkoXfyBvjfuO+BO8UKQ5M5tmb5hEEF
	wGJOyJu5h5btHbDMkssXVcDUdnEk3UHSCQ8/AbAqcmwi65YXPF72h76QfBoa6706
	9c7v+OzY/S7/Q0rpOYRhs938KxYV2PhBzOoa0ik9uuf3HRBepkUUS108IDvLvj9o
	qws/OPJ9Mhsx3fAMHTBRIlH2Hvlw6KzuXpADZbPGw9WNvrN+n0pmHWF7IaU1kUg7
	B7n2WODn2gJYJVgHG95eiaWe1NoKR+I/Dc87X46lwP5nsYWjrcfRnN/0QGODwmQl
	IvYZ7oGDeu0Ggo/f8h/YIg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797452226; x=
	1797455826; bh=uOsyYQCuFetLq5XyaS2NY7PENP7F+hVNpSAA9C9KQOs=; b=f
	/vyV2YUxoI6BrqM4dcdkXHI1JJR05GaIMfeR3nRPlbFwIBUU+hgao1OyEbM43PiJ
	cadr/AW/vBLPyskcIyNka5wD2UF8M/I3wlkeQgkUQa9PTg5y+FaxhZJA0z6cvofu
	iqg8CCva/51N4o/Y3E8fTXLtzGIplX+weUW51SCvSGV+ZkIZ+O0YtekrCV+gMzqB
	OSn6QwZot+NDyyI1d2nSpNYB8v6vl/ogNgOcL5sr4p1MjfLRNyT//1EBcDzGyKkM
	h5cOyWlAU/jMZfcjFgCzxgJgarGduea+PIiZU+Qg63TDs9mUHf1SCsAB0ds9m1Aw
	tF3wPo/cQjk7Sg8VPkeNw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452226; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:kuaN1yKEfZqvofrFZUvFJSNqbLTvPbB9h1jOQQ2d3aa75PA
	Q/Zv9/+FRGDn+LoU6gm3RYTO3VMCDOa8cBzJDR/YtsHlvtV6ZhQLTAr2bWhml4aP
	3XzkEldIUd8hyyTVq6T6Klal9k3ZFbjCgVnOQj/bk9rLBdf0kwlcjpO9ifWOgPMy
	I3A/iNjpYVEF2QUv6p1Ga4IM6Z98+ToDVKR70KWDk3gmw4NWFm41E/RtEuHNTdeB
	olgWWM2G1AeRevUji460tAeWtpbJyLj6NR5cT19zEZ0TVOkGedaZlPG72qU+aNDz
	77DyQ9HtfVNklyBx92b8Htyyjyyg/VX15ulXuVw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:yV/WpHzwXCvhdFl5fIb5xO0n/I6dT8CKFwaYsKjmzQg=:t1BpKvlEDmCCFeDHVNE8EEkAulIdYpUtGvs9LGl2Qhs=;
X-ME-Sender: <xms:wvEiazbdmjwOEN7_HqX4xpw8yly3XSSSGiTIy4GblLMXWOaMWDHY0w>
    <xme:wvEia9OHBY4ZFiOabvOxv81ngpEhAAVDo6HjtjIMb2PWragIZBN8wLMoBBJZpdFgu
    mUqahjNuhRg6IX8fCaFqmvZMTMBiT38_pjtF4IHtWfU1rhOlEbaSLU>
X-ME-Proxy-Cause: dmFkZTFv8FUSuC3Sn5YZdJ0VLFrmTaS/mSGmdjaGueNaHpbGz2VWRN/07WHdrVRYh66pl+
    XoTVrCj97XQXoPf6jLcjzJcI/xv4vIO1LsWlhRJNDaNEiD0RGEMSYoZ1Egj7b2vPAXSd3B
    ujqave2YxxhFaGEays1RL999qGwNJpDQO2SvLo1Agynn0+BSEkJYidKjxcZttswtKJgaPl
    XxtrHwu7qtVDgXtyDKqozJmQHa0li7+zI2oHecguHtlmgDIjY7omgkAm7JKIWlaBE+d+d2
    o/C1+nWZe6Q72rp1V4ETRJ6ooDPm5Vpbb84aGXH8VCUaPt9eTdl3ht07d9aLeiHhqK5jf/
    rHPEufM06hc72NJEvvOGnZpO/RjPiridvj/JqjUo2GPAQYCQsuBQrpX03TNCq0z0RXgava
    00Kf2rvyoCvq9PVLHOlxrtUjcL6FK/T6xWEfpDR0kPmdHBJTgMgmYOvBlDM6FmI7ehtIjZ
    0jMRMQOb+FXdBoYt66lp56tm/8WBBv+lGagAUeS2f2XQ/h5eUoDxXpUUILAL26Rcxs/Grp
    KJF44GKQTdqMHJyWWFEwrqO8RW76GQG0qghrFaV3wenYtzP74yUecwwpDotNEkgLs4sTgZ
    Vp4O4C8dm+xHwZKN/EqP/0B6e10S+iBd0909+rhDcgNBpkw2h/ORTa3wMl/w
X-ME-Proxy: <xmx:wvEia0ZQhXLs3gIIS7UKO2s_1sfwMCkfnp85tClP4gKYK0zj2c6DLw>
    <xmx:wvEia6Uwmsz5NRr8OYwyAAakATrSWNzD-SgVbDf_qTrL3sphhrmX6Q>
    <xmx:wvEia99qf6FYFcMohmPmksZUcZkHUFTo6kCIUQZNBomOn34SU7J6lQ>
    <xmx:wvEiaz_fpiOda2V8vgyl2sv083aninL8-DqOQJrWmaTgtGMM3F_XFw>
    <xmx:wvEiazqeK3YdBCK4ILYaX7m9f634h5R6ZyCjNwyzv2vMp28IUJ_FVImr>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 21D8FB6006E; Wed, 16 Dec 2026 15:17:06 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AIjx2vDhBIFk
Date: Wed, 16 Dec 2026 15:16:45 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Carlos Maiolino" <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Dave Chinner" <dgc@kernel.org>, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261216-b4-xfs-syncfs-flush-v3-2-dbb6cec5c271@bacik.io>
In-Reply-To: <20261216-b4-xfs-syncfs-flush-v3-0-dbb6cec5c271@bacik.io>
References: <20261216-b4-xfs-syncfs-flush-v3-0-dbb6cec5c271@bacik.io>
Subject: [PATCH v3 2/2] xfs: flush device caches in syncfs to avoid data loss
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

xfs_fs_sync_fs() only forces the log, which flushes nothing if there's
nothing to write to it.  That's the case for an in-place overwrite whose
timestamp update has already been committed, by an fsync() of another file
for example.  syncfs() then writes the data, but leaves it in the disk
cache, so a power failure can lose it.

Fix by flushing the data and RT devices if the log force didn't.  Don't do
that on a frozen file system.  The freeze has already done it, and if
device-mapper has suspended the device, sync() would block.

If a flush fails, shut down like the log does if its own flush fails.  The
disk may have lost metadata from its cache, but the log's next flush can
succeed.  The log would then move its tail past that metadata, and recovery
couldn't replay it anymore.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/xfs/xfs_super.c | 38 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
index 808be1bafe3ed..99bc79a61fda6 100644
--- a/fs/xfs/xfs_super.c
+++ b/fs/xfs/xfs_super.c
@@ -855,12 +855,34 @@ xfs_mount_free(
 	kfree(mp);
 }
 
+/* Flush the write caches of the devices that can hold file data. */
+static int
+xfs_flush_data_devices(
+	struct xfs_mount	*mp)
+{
+	int			error;
+
+	error = blkdev_issue_flush(mp->m_ddev_targp->bt_bdev);
+	if (!error && mp->m_rtdev_targp &&
+	    mp->m_rtdev_targp != mp->m_ddev_targp)
+		error = blkdev_issue_flush(mp->m_rtdev_targp->bt_bdev);
+
+	/*
+	 * If that failed, the device may have lost metadata that the in-core
+	 * log tail has moved past, so the log must not be written again.
+	 */
+	if (error)
+		xfs_force_shutdown(mp, SHUTDOWN_LOG_IO_ERROR);
+	return error;
+}
+
 STATIC int
 xfs_fs_sync_fs(
 	struct super_block	*sb,
 	int			wait)
 {
 	struct xfs_mount	*mp = XFS_M(sb);
+	bool			log_flushed = false;
 	int			error;
 
 	trace_xfs_fs_sync_fs(mp, __return_address);
@@ -871,10 +893,24 @@ xfs_fs_sync_fs(
 	if (!wait)
 		return 0;
 
-	error = xfs_log_force(mp, XFS_LOG_SYNC);
+	error = _xfs_log_force(mp, XFS_LOG_SYNC, &log_flushed);
 	if (error)
 		return error;
 
+	/*
+	 * Flush the device caches if the log force didn't.  They can hold file
+	 * data even if the log had nothing to write, because writing back an
+	 * in-place overwrite doesn't dirty the log.
+	 *
+	 * Skip this once the filesystem is frozen.  The freeze has flushed
+	 * everything, and the devices may have been suspended since.
+	 */
+	if (!log_flushed && sb->s_writers.frozen != SB_FREEZE_COMPLETE) {
+		error = xfs_flush_data_devices(mp);
+		if (error)
+			return error;
+	}
+
 	/*
 	 * If we are called with page faults frozen out, it means we are about
 	 * to freeze the transaction subsystem. Take the opportunity to shut
