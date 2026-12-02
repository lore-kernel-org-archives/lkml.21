Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206698;
	b=tEHAuZRV/Rc9S4Pa6zN6uHouozVyotWOZx/d5w3u7u3bWWjKjUqohEKoIZXQXLibJoVh
	 +4zG2J0hpi/3xrVZCbtHws+7SM7qiJ1QH2VNHCYvZLx0Sa2raB+5Hz66Ml0ayONDgZJrp
	 vtAycXQdFy0/ddvkVIkEG8VUetMRWEHt/+tR0eXa/g5nybXobLaPcq/2rWl4vMHHz/SCx
	 Ci069sJO23SNCIB6s5t4zoaT0chcqjQQQvhtgoFJcfFZ51syBH72C6bHH5kg3kqLErYNs
	 3EGYIEYlcux+z42ELh1wA8YYIBxFUXetxKXCstlv/+wCl8Ti6YXUb+LKF9TxlvfFeJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206698;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=c7nmxulm02ideWWSAFt8cuQ6vb8FpA13k+zsZea9GSA=;
	b=M7/8/Lg6uGP4WRgMserZmmo/L5GkvyqErev9heXfBYAvorCopCp63OoLvrdgjyGXwWIK
	 E+oTmuu0Sz/jf7AL/CGec5dpjDnHL/b+H3PIn0raSs7J5AMCz2C8g9rDnAI/CpMGmqvOH
	 O/CodQ72csdX7b5jNtCBl3/PhrXVVj1a6PsE/NB+rh/FpPkZshQzwiQVUsD62yPBND57v
	 N+DjXBYGocJNiqygc+x3wRBBjtRewfL/eKuz/WMzCYX43BGsxsmDCPlIy1jD/jA5hMnNJ
	 v4lNB/kAUKqLRUn1GEStn1nccigASaqJ9Qi4FqkhpBecrFhMvZJ2ubDNjCWwHVhCL1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=Xy1NLHPU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=erlKL4X9;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D99606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D99606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=Xy1NLHPU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=erlKL4X9
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id C07CDEC0406
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:18:16 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 05:18:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796206696;
	 x=1796293096; bh=c7nmxulm02ideWWSAFt8cuQ6vb8FpA13k+zsZea9GSA=; b=
	Xy1NLHPUqtn48kp87FrMENVtouPwlxuvbWyS1rxhGWrS+AsgsQjN11N8RM1CrL3v
	etaXr59krmZmulrVK3EiX8MLjiRnxG9pA/VBJgDwD5kyKhuIHAnACvskoHCsphL1
	E9+ZaOCDEBD7Dlx8xS53H0kwGrUmI6ZefwEMGbuEBocHI3R8A2cviUMn9iK4letz
	0uCYYdfB0UMyYBgrLioFBotGF0POPu0nTAk8FnifBhFu0gUBKwIwzoBtlKQKLSUp
	KkEUpt8QdOiTP4PI1wHayYxtGwf0mtZWCEyd3QI3pK/d4ubKNQV6c3uKSb3H9aY1
	3oyOIp+IktKmhGRPkEOqtQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796206696; x=1796293096; bh=c
	7nmxulm02ideWWSAFt8cuQ6vb8FpA13k+zsZea9GSA=; b=erlKL4X9aaHbqIvte
	6J6Lg9sU8EqiPzUxcS2gJJ5rtyRHrOO0DNORve3UDkOI3fH1zrRyNUKlFxKcKjkY
	CXpNRCzX5sj7qBIHvY8DMBkTdSNRU4XzWcL7FlAwsZz1Y5yJqMaM+rdJPWvQlTqC
	nwWmH3lHKNtDJ5u08FmUbxRfgVpGzWsdwF7RaxI4QsXHFmYeyGM7UqZdq4oU/yxu
	k0QubyVYVeWd98KsLBxCnRVL+AJzOHZ3apeIvgC7plPBrqoT4rslRDBULTmbr3ab
	ZfNKmX7dAQqmm0pw8AJSplHdJ25UFYaYR9SiVYgQizxPnu6wx2jTPKpmyRDUNXQc
	p0BGQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206696; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:MaAr231hMEXa20DrWLFyvgEa9h3QmwtWVt/kukocvcBM7cS
	q023KkoW2cpfZH3IUwK5GdjON8sfURTPAwFose7TUox/gOoRgb1uOq650AFZh3er
	Cpdnu8zr1pCoVteelzV6t2vVu5awfLNJOx+5SbQ2flucuFv6qd6yby2phDjEsmCX
	ObmEVy3s0pthLhq9Yhu9THx0DfgyM7QFVvoO1bjWa+vgd5zHTtHjnnsSywDCdJHi
	0SdgNv7bo/TmGQp/iFz5HEG4IoVO1CT5NJs2ihFT1KP8cy095xNp5Q8OBZ+eRiY+
	G6jQPq1BiDRAO8I+cJpya9c0157/F+HSHCQZh1w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:UNCEbyFGWuw9IvVwsZboup81FZO6saJubzPDaUxMWMQ=:TQmb9VJrJFrX6hhFkrtg7NjGqBbcA+CY/uE19zCLgFU=;
X-ME-Sender: <xms:aPAPa9GQfhaxW5QTxiZahLO5bmyOrfuOya1EUL3JANG_dkfyqjqzfA>
    <xme:aPAPa5SDS6_bIO1Oky1fRo1stm3-JpMF49Gn0xbSha6su79gDrsz8k4btVFRHIb__
    iboVI9P9gKFvWfo_XtQy9UuLYAvpcpiBjm__F6yneEMRrCa5Q>
X-ME-Received: <xmr:aPAPa0xp8JugfJjX_zX_ha-bT8469ikhjeP-KGrGh5fw2shmSVj3OV-pYfldU3IuxK_0q6mUHDWNt5l4BNMiN88R_6U1l00>
X-ME-Proxy-Cause: dmFkZTGNQ5DHL46vzDby3qpJQygaa4ZSPqsyO13YxGAof87XTgNOz5FZYy7qYS2ohzBNDq
    Oyd2JBiByIRGjO5Ed70eN96sC2k/ObmLNqK/1zd9vxDNGdHq25SqUsakr8EGA74wjnbYkQ
    T3XF+xhCZy/HNrzzg8EqygnVs+7eq/rG5cHNsmeoZeUbisfl/2odi6cSwrgWlZpQ+iWtds
    BCxNT8Y/A3EZsxOM3Z3+V4pQwnQi4+z6hEFzaA/DfucZsdaUTiyC6QhyJ2i4NOXBvhdp1T
    7+0v93LnqaabajDrO/q20MxMB65yXpnmHlhp8piSaHuOKH9DGbxtMeO3mmB1+9YxiW1QtJ
    zULg5/+xgNrIgJLI+4v4t/0kB5xu1Z1d0EUlrRc24U897/oseQgD6RNb8mdxOI3CKFix0S
    AanCJqRi7qGHCWoQpowL0MOIG9rVAqhmxRgu2lLlWDWYGEwMjfeN0mZQ8DYJeLKjVN7xu4
    Tt1srd7GwutZ4xuxkSat6CHk+h+4fw8P8I5N4fIuupvRk8Y1CXdz6IaddXJvsTYNkEvhqu
    OYAo0/adjhLZZsCdAIjWqT3t9IeyueJdiMKtnl/nCBEGovcLd+5kvzL+PeQBmh990DFtl3
    jG4Y4jFnfou3KD4YS84UspL+yuOLjAg/YtiVYtQyztWXK1YYuWPrShKU65sA
X-ME-Proxy: <xmx:aPAPa4OefMZ4Jg8Nc4TCpweL9fCz2EBmAZZ3bFvIlb5noSx69CSfnw>
    <xmx:aPAPazMlYtW_X4_ZLTz0zGb-Zt5VqRA-zUgbaPLECq50qglreXLDSg>
    <xmx:aPAPa6SV5E51pdYYeMAyJDaXxO8Cm4oi6VotENPGiKnDbRnFwEUrRg>
    <xmx:aPAPa1AY9C9RmM7aCUPW71AF2RtGY38L0_JzeuCmgXvdd_8uOlxMSw>
    <xmx:aPAPa7WUMbQ222B3SxYte-FPxP1JUrpVv5M39t4-I2zu8muYbAYZCxMb>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 05:18:15 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 6/8] vfs: don't return -ENODEV from vfs_lookup_open()
Date: Wed,  2 Dec 2026 21:16:39 +1100
Message-ID: <20261202101735.2750150-7-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261202101735.2750150-1-neilb@ownmail.net>
References: <20261202101735.2750150-1-neilb@ownmail.net>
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
 fs/namei.c | 26 ++++++--------------------
 1 file changed, 6 insertions(+), 20 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
index de6a2a1e0ddd..95cedf840b20 100644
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
@@ -4792,28 +4790,16 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 	if (IS_ERR(dentry))
 		return ERR_CAST(dentry);
 
-	if (d_really_is_negative(dentry)) {
+	if (d_is_miss(dentry)) {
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

