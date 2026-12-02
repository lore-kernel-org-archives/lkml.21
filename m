Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191594;
	b=l9o3zS28t5JMIrPFgXY06AvPqRMY2f7ZAy/VFjH6j9w+rp6SPOM3t8lJ6AyOKHRmJgjt
	 Q9/Zjq5eMP1MJKnxNYWLsU8jd84J0IikXilzeF5Hn3PkYi/ityg6Qw03LsaUi1WU9nIZX
	 S4llb7VX1OL5gv0Ly7eAG9E7SEU+H10buSsAOBm9CaN2D+edyWPt1O8m0RkgCr0q4DUzZ
	 TQCa98BLpPzyoN+G6m7rF/Aj5nWpuN4qxaV2LFCmT5SSzzd8Bfs/SabzTq/7+pASPTdWV
	 ATrHCrIR1R3Fae9724Xb6bHgfxYAWv+5v4mgGtbNoL2noexAYLm7ll3ePaekPfNP10A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191594;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=z4DMLqF5hjt7SUjYw/XTJ0Mqen3z7T4XcvgLHOYZIcg=;
	b=Hfscf1n+7ERTbCyJrwzj0reRxczvgZdd2Zg++5f/vIMm448aE0CbTYu3epWvIxQM8H3b
	 a3yz8hQRVWHy5cJnwYVRqpx4X9ArQC0Vyaso701nNZF8gZQFewAfib+4Cr/vW6NsCz1Sf
	 nlSrO0zSxM60KU339R9tHQ8vKaJZIAkzZ3wbkdG7AR9Y2keQRDqqwVzuIjoyqIqqJFRky
	 NlM50Cd7gu9A9WlsHPkBrvdJUQfEgnamaI5Onu1WqkgneSoC1b3oRzXHV6nIfM3WuPSch
	 LobJV0CkxoF3NZHq7kTSwOHedDKaFpvNHkTi1KKIvS53fGZ2ZOfiGAaABgbHvfxCLEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=ofeP4DXk;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=wJJ3CAXb;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1800606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1800606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=ofeP4DXk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=wJJ3CAXb
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 1A135140018B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:06:33 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 01:06:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796191593;
	 x=1796277993; bh=z4DMLqF5hjt7SUjYw/XTJ0Mqen3z7T4XcvgLHOYZIcg=; b=
	ofeP4DXkbzOcj4pWONJiXcTLC63djyMiEAtgyRbVzI9ibDVIJKQ7WT07Al7ZsKBQ
	2xTMLcEmse4QkYxKCHFuRVPuaNICnjozMaG8uQVwfi0IBHxon+w/qOF6TQ/PqxMP
	eCEYzWIiv2y8UCt4xyJEy9jgyKeFRzWC/C8x47CJnMKfXBPnJAJZzKpBWVrNPvd7
	DjWZ2TwpLKhwIUy/2FV/qzwRhRYh8cEGTDyMDPsXATfVtR2TmNbOPhd7yRcbvdK+
	Pk8mkk58qiQznRcnE3xyLxk+Qc6msb0YzMPeH1AJ5OuQEJ4se69jAbiPp/UPh6yD
	2ysQC8ZpL+BQN31J2W2KYQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796191593; x=1796277993; bh=z
	4DMLqF5hjt7SUjYw/XTJ0Mqen3z7T4XcvgLHOYZIcg=; b=wJJ3CAXbdfsqkO1IQ
	8vg7SZav6EPCh/G16uVhnoGsXUXiqkrrcI6RsPN/JQ/znKxNuRKyiewX7SFvwpCN
	243G6y7gHdAJk6X1ne1Xtrl6M9vBn4HENKxZZ95VrsqeIVlGNzkow92huddZxbLB
	0YDYSJEouVye4lz2R3gowYqdEvN1lTf1rjz02Xkl3m7PK+2G96Z1J3B1d1Q5k95o
	0mvYAfQycnZCn38F4T0eyA+SJ0G5AcqeSWF39YKWQUqo4XHwJWk8A+uOngNJX/wx
	1VcxTSrrTHspvPS0e5LaO/tVJziHpS5o2tnK/bodG3sl+VJJiQHegvr0Mgz0+IPb
	xlBhw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796191593; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:zqh3awdShxPkorZjYVFZrZpy3C/bxn/8LCKWO8fUuuMkmwc
	+5QkdnO2Zp/cU9ozhHDwKADmS3sNw3A/rXZy9TOV4w4YHA70KclWSmnicxHtbUuz
	51CCaHVhs8Sg9pAL3GUIs1prywUD9VkiGX0lGkPmug8mBv/2Saf+ayP0U9O0N0m2
	PIJaxv083UyZqKnN5S91ZTZ1i8Q9eeR1qQkXWPxFlACxYWu3gzzP8JUDpasLRPNW
	WtjLtWlfDhnv3XkaCX0qR7h1aqJvr5Ih66DUYpZSOWd+jRSnoOBTNGGw+lyhOb5D
	i/eDTD3FWrrdhhSy8Gaciu173WMOXAKiYr2IOlw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:pqErIttjzzvw9R1zhb5d4pu677skrGOTXq0YZVBdMXc=:f+FT2RKZul0JfBDIYtymOCkPjMFF3m7TWnD7m/fKrLg=;
X-ME-Sender: <xms:abUPaz62oSq_fSAhGHZNL1qziJBoPqZmMP5bKuyYorgZL6Cjr5LNvg>
    <xme:abUPa_1gXtwTOp7K0mtpm9yBv5m5PxAMAcp3QW7PQBCyaNYvUtdMsJ6TCPfC8F3pf
    pVx2xvjJrWYden5xxY9KtVD6FzFQU00Zo4ri6IYsEzunbQEWg>
X-ME-Received: <xmr:abUPawEFseoKlIU0SsD9aTboGMD_mzpVs0vCHyA8gvGh0Y14C0RmW3EcW9KG398vRF5RDKlXRMVnPSU8g1BCVgKAMKMCpmQ>
X-ME-Proxy-Cause: dmFkZTEuzR68cHjd8nWRaWdiMzIoJggRquWkvditDYzDSPfNMxslLV/hzwpE3ZfuQFVDT8
    jF+arWAZUhhgPqkXxN+uG2PxlQvRjEhZUhR+QFfKBLNCTGARptn1bax40+KtqUet0zUnIJ
    3s18rG/bwuuoDtufzzjZw1/LgAsOCW1eQTVp9y+RPTY0arf6MQPyX4ULMWbM7gROxBVUwz
    qmPzomf0CyUwiBRpG0/dMb32JZeqvWUNmy4RXKKcCGaMyeL5ldA0j7fCjg7CLoRNOD+GW4
    eJrVry6N5euFeMlr4jOiadavfAWf2fYmPigBN6ZtHYdC9ttVYOkJ1ZH5efIFhu65m/IGW1
    XVwuuhqri6PcO9QhP1Z53Fn8KFhkJoAfHzH9HbQZINCbjnwV0YmRAdrZsNKRsMJHRuGyv5
    wFPN/GvPv2vzVUrRfsbXmn1lOf+A6dF872K9RVZuhxq12iWSBVyVmztfZcyeiXkT9eJ5ll
    0uFTWzPQAcy7g3RxS4YeVK45DoiA9d2k9xhN/Naf6dKRChCtnztSBiazLTV/BqC3hMjKj+
    jV1ByWd40gUsDQQ+Tamlcus5hd2S013eSloVkDcQDlcFyxcwUX6MlBTjv7ZmpOmV55+wFk
    MJUTohQ5f+Na95yteB+InOaqfsFoKZKIb7az3ROme5Dej6pmInymAlIpgi+w
X-ME-Proxy: <xmx:abUPa5SIP9sD3i9Bd1JI73bHOB-G84zTPlXFeYX9-8wLFaAW5C6OmQ>
    <xmx:abUPa3AUV1B7R4Xu869zDgM96z_yuDJbexi2CsMKueSohojA163D9g>
    <xmx:abUPa51AWyoXz4z2xzH34PV_BRNgjiyUHiMgW5Q-7ST6cQonHetS3A>
    <xmx:abUPa1WaospUDnxqundxWd97sVNcAGP_-mTlcEFyf9pUc6hdWJcdYA>
    <xmx:abUPawYlN-8O9xji0L9-w7ZZxYy0xRZZIAdjgjyHi2sC-CeY18w0-TTY>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 01:06:32 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 6/8] vfs: don't return -ENODEV from vfs_lookup_open()
Date: Wed,  2 Dec 2026 17:05:06 +1100
Message-ID: <20261202060607.2627366-7-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261202060607.2627366-1-neilb@ownmail.net>
References: <20261202060607.2627366-1-neilb@ownmail.net>
Reply-To: NeilBrown <neil@brown.name>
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

From: NeilBrown <neil@brown.name>

-ENODEV is not generally an error meaning "the object is a device"
and nfsd - the only intended caller of vfs_lookup_open() - does not
benefit from knowing it was a device file.  So return -EFTYPE in
that case.
Also switch to testing the dentry type rather than dereferencing the
inode to get the type.

-EISDIR is widely used to mean "the object is a directory which is
   not what is wanted".
-ELOOP is sometimes used elsewhere to mean "a symlink was found but
   cannot be handled".

Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/namei.c | 24 +++++-------------------
 1 file changed, 5 insertions(+), 19 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
index 38b6eb37d08d..d7980391a40d 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4746,9 +4746,7 @@ static struct dentry *lookup_open(struct nameidata *nd, struct file *file,
  * determine the type of file found from the error.
  * -EISDIR : a directory was found
  * -ELOOP  : a symlink was found
- * -ENODEV : a block or character device special file was found
- * -EFTYPE : any other non-regular file was found, such as FIFO or SOCK.
- *           or ->atomic_open responded to __O_REGULAR.
+ * -EFTYPE : any other non-regular file was found, device-special, FIFO or SOCK
  *
  * Returns: the opened struct file, or an error.
  */
@@ -4796,24 +4794,12 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 		error = -ENOENT;
 	} else if (!(file->f_mode & FMODE_CREATED) && (open_flag & O_EXCL)) {
 		error = -EEXIST;
-	} else if ((dentry->d_inode->i_mode & S_IFMT) != S_IFREG) {
-		switch (dentry->d_inode->i_mode & S_IFMT) {
-		case S_IFDIR:
+	} else if (!d_is_reg(dentry)) {
+		error = -EFTYPE;
+		if (d_is_dir(dentry))
 			error = -EISDIR;
-			break;
-		case S_IFLNK:
+		if (d_is_symlink(dentry))
 			error = -ELOOP;
-			break;
-		case S_IFBLK:
-		case S_IFCHR:
-			error = -ENODEV;
-			break;
-		case S_IFIFO:
-		case S_IFSOCK:
-		default:
-			error = -EFTYPE;
-			break;
-		}
 	} else if (!(file->f_mode & FMODE_OPENED)) {
 		nd.path.dentry = dentry;
 		error = vfs_open(&nd.path, file);
-- 
2.50.0.107.gf914562f5916.dirty

