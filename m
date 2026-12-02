Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206678;
	b=HyX6yYMwAyQ38JgfSw6uTYoWLY9zLzBP4XQuwEXi8575fNLMULxgy+jGogb82u6bqD1n
	 xxG4EOowh90S46cYjXTpRnbQaOb6QO/kBWceNAHOjMSqKvVxbajY8vyW1g6H7QMo+0+If
	 TluwP23NrE5xaYK/rZGa3kSPud6Ya/iSskiNRkXR+oeEF4jM4uU1VRgX4T8aea+z472uL
	 XeX8Ypt0YfUHmaEaYAhXF5zDWSN/nDHGPAh46q70DXfXHLWsXi0HtG9NaX5dIfKZwGHub
	 vwWBXTKc33J6mr1RwXZidbYlUtZYgzFwKQKP16dANZbOaXGM+CBw95DB/w7rytC8Zlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206678;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=bHYJoZMwZ6zg9YRoEm51QnqJqOiuj0ZIdWQuIWoSLSI=;
	b=tLtouLonUdjLU2iZHSw44jo4+lV9zDuUmifZjwIdNDMl+TXvzlm0IBVIBxnHYRkZxBGz
	 Q8YF6gGQn6jc6bhFIpsPcjxJ6AKaqkwr5Q4+ekOM1NG7HJ2NSTnieevWDtfY48ETcWpmb
	 ES8r3jQLdwEb8oi395LwXMhAYWFSj0Ky3/SuldK3IyQ9joI+59mWb8QhL7yEvGEC32nOj
	 axhUTgpG3OkiFBmHLFuhmWIj1QTceUafkvakU7HPHmF3IgnAGuRneLZ7XdtROmWtdKJ0b
	 csuqW04Oaw8r6fbaufnQUNId4pjoIgGJVtRiEtC4uGoGl6MvAcIPLVP3ErAYFf9DE/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=trY5h3yH;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=zkPNJqFi;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB09606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB09606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=trY5h3yH;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=zkPNJqFi
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id D86F71400165
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:17:56 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Wed, 02 Dec 2026 05:17:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796206676;
	 x=1796293076; bh=bHYJoZMwZ6zg9YRoEm51QnqJqOiuj0ZIdWQuIWoSLSI=; b=
	trY5h3yHAfAJgSsVM0740HvNqwPnxp52IsiBTZ6u3FIJZM9AUrJHde8cfEkVsPRm
	GjQuZBa/xJPd4vY+904O+uRCEZHlX/SRC3dv8ukiL08aPO5pzUCQlYrK7fP4umEK
	7iVWIGiTu4nKpVI5nlrbp2ulJtvGkcQDtUJuy6FNfjesE0TCLo5ERqZcq0TqVnnC
	mvC4JdR8zZfMVcsoR1qGqFkmcQCsyadInvkhz/dP1sEiSKtz6SJfLuZ0VGYPwXos
	R2Zqy23p54dxEPcAWkyoEgszWaTGVW1WnkcHGeIACcQ/H5NGbCyG53Lw6MGzbOzD
	nusnR7jsLLfpyE5XBw71zA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796206676; x=1796293076; bh=b
	HYJoZMwZ6zg9YRoEm51QnqJqOiuj0ZIdWQuIWoSLSI=; b=zkPNJqFipZEY++hH6
	OzKnT3+acSLmWFh20WWe3DvRDd7c7e4WbIt6nsQhdaGeQW2ua/hivDQM4zENwB6F
	MHLDjELHy3E2fnbuptIF/POH7VN2X9A4Vbt4+pws1MBuKjZ+18Z1xw/gCQPNP5/L
	gM5ms4LKRhNXBQUR0Gcgy5Ox+lup92p7XR+hLMf6ASBAN7YP/pcsE16wG2+o4wJD
	vu10EazXausfCqpAngWGP6zMiO7FzCGEpKMNUEz8PqzvfkqyGc1+xBe2IhZ38F6l
	LMkvb4lXhemmjHxdEkZUKQBsN4G03fA8CA9zVupdbg46xv3frIm4yvIDIIbDNN89
	dDHiw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206676; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:OJEEdfWWngFWY9j28sTHK0aaSbIIb/GcrlHo/gexptueeto
	oVQop67vLKUnjiFHBYP/o7+1V1o2tO+WWaUC/QEBudLgWOVrwiUkPqv9jTo+roT2
	mPbZxTrJgBT7UVEF4lMhmfNVuGPGabOCEZSh63VTwccPWHGUxh5M0mYFlRPd6gJr
	Pt9J7C1fmV8Ti0wGNMxf150zudx0oCPrxttj55gxrz39FOCNWAjPaGh7ZKqID2v3
	adDSi6xf34pCBE4OIfNMe1HKdXlpAbnuLzXnxQdomrKvt6UzcYRdnAAjrKqjOPkl
	f5VqAGmRiKBCkaD99zKQ/eR1mH0dr1tohSeZ9ow==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:ZaBb4OWLMZkMZqbF+kGv5xbPtDSahXjxjMuYTDgYmik=:4zrUcQPXuSmq6h93iFC2k4LBarbORtNOOKdoNKkHMm4=;
X-ME-Sender: <xms:VPAPawc5EWY53ZZBfUI3sDyYL2B6hQpVOmsLAwexigcQi2MY5vekAw>
    <xme:VPAPa5KmpTkBicFnSU6KF4KWJZ3-WKZYaZ-CTcjcpOrfh3qFZvhd0oXBBlEYtBBij
    mHjr0HHU5OgfsdQF1Qka7cwbxjpeurWV5Hgfrbv_194qRifEA>
X-ME-Received: <xmr:VPAPa3KD6QXCwV6BFL9GV2yNgFQ_9RTDP9Z4UWiTGSB4R8YgP5Ko6Josuun84pxYlsLU6qMNTJgyRQpNxaQb7wfQarwoAEg>
X-ME-Proxy-Cause: dmFkZTFqZ7OXutGOmbGmLEXa0AfsHOFsGnlz6Mo4NFh7R2WleNJp2CmO0mwmTG/13Sw4xz
    Ks5km9mX773/W0D7BOEISOxtQpEFPxMBErc+2tX8Yko7qrUeA1nHfkrkOeJRiKRM+3K2pv
    Jfi0OiLLPzWa04oIGrbUDsmkz1ygYozIh/qQFzIOXzyeKTcrsNwT4PvTehOuFX2LN79HXF
    +fcyu9VhWh0Ehm01ihAewME27+dWPhmq59f1B6FlwSaKftXkmNYIkLznxTo5rLGDKIOmTH
    ELV8SGPv6i50IOVl/M6BggXHU2kd0GUM/s3nuggflo4vB5vpOUsLNzZvp9jVupMLY6ypIy
    khmCPopP1BHfu5Jq1KIKPdKXyaMtA+4m3pCUw5QCxt/ZeRE8jpEZ7uZAt0Cp6dIdX4W6Lb
    zJEjlWo7v5SKO0Y/6KfLNXNuxV+yqsrGdvNg8NDEd28MXDljAs495Ypj29f/vnXBBs5GDx
    g6jEZzFeNMlTbBTqYlvZyGfZAz77XAB0hr3aDBr+9DG3aBv8Ii+UdR1jWwUZ0BjoAh8uu5
    1UXTa6PcUieuW+Mwfiu0O61TF19508LnoKKmk+L3VqSSTPXP53JJgsnYxYiREp+gh19/L0
    4YUp6E1+qQqVlDWpTF3TJKe8CppQv41RS3T/9nPK5qayOyMHs4ztfA2Xc+mA
X-ME-Proxy: <xmx:VPAPa7HkEsLiYMtSpk8tC5FAtLmxsW0pNDAUio5bOwdxqyt0-LIAPw>
    <xmx:VPAPa8la043IFWw0P0KOyNNjgrXzkNZwgT7b4FEAWVyAim7Qf334FA>
    <xmx:VPAPa4IqhQfjpbaCKt40n6eJGwVBdOQODsZ9QdwOHqw7QUrxLb12rw>
    <xmx:VPAPa9buutJYQZqzMOboAzyGUSdyFCGzmNezfb5_O75Wpfgya4WnTQ>
    <xmx:VPAPa2PCvc4kjx0sjS-WyXPtjP2JjZ8mbkoI_b-iYeeNHtWaTCxgXPT0>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 05:17:56 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 1/8] vfs: revise and expand documentation for atomic_open.
Date: Wed,  2 Dec 2026 21:16:34 +1100
Message-ID: <20261202101735.2750150-2-neilb@ownmail.net>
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

atomic_open is a complex operation which different filesystems implement
quite differently.  The available documentation doesn't give clear
guidance on how it should be implemented.

nfsd has a particular need to open only regular files, but to get
precise information about what was found if it wasn't a regular file.
This is slightly different to the syscall calling needs.  In particular
it suggests that __O_REGULAR shouldn't always result in -EFTYPE.

In any case that does involve creating open state, using
finish_no_open() is simplest as it reduces the need to check
__O_REGULAR, O_DIRECTORY, O_NOFOLLOW.

So refresh the documentation to give guidance on the choice between
finish_no_open, finish_open, and an error.  Efficiency always wins, but
when that isn't an issue, prefer finish_no_open().

Also clarify the required behaviour when __O_REGULAR is given.  This
should return -EISDIR if a directory is found as nfsd needs this.  If a
symlink is found then __O_REGULAR does NOT apply: O_NOFOLLOW must be
used to decided if it is safe to not return the looked-up dentry.

Assorted improvements thanks to Andreas Gruenbacher <agruenba@redhat.com>

Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: NeilBrown <neil@brown.name>
---
 Documentation/filesystems/vfs.rst | 68 +++++++++++++++++++++++++------
 fs/namei.c                        |  6 ++-
 2 files changed, 61 insertions(+), 13 deletions(-)

diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystems/vfs.rst
index 9ab182dbbd73..c1f3ea7aad67 100644
--- a/Documentation/filesystems/vfs.rst
+++ b/Documentation/filesystems/vfs.rst
@@ -600,18 +600,62 @@ otherwise noted.
 	inode.
 
 ``atomic_open``
-	called on the last component of an open.  Using this optional
-	method the filesystem can look up, possibly create and open the
-	file in one atomic operation.  If it wants to leave actual
-	opening to the caller (e.g. if the file turned out to be a
-	symlink, device, or just something filesystem won't do atomic
-	open for), it may signal this by returning finish_no_open(file,
-	dentry).  This method is only called if the last component is
-	negative or needs lookup.  Cached positive dentries are still
-	handled by f_op->open().  If the file was created, FMODE_CREATED
-	flag should be set in file->f_mode.  In case of O_EXCL the
-	method must only succeed if the file didn't exist and hence
-	FMODE_CREATED shall always be set on success.
+	called on the last component of an open.  This optional method
+	can look up, create, truncate, and open the file in one atomic
+	operation.  This is needed if the filesystem content can change
+	asynchronously and specifically, if a negative dentry is not a
+	guarantee that the object doesn't exist.  It is also useful if
+	combinations of revalidate, lookup, create, open, and truncate
+	can be performed more efficiently than with a sequence of
+	individual operations.
+
+	If the object found is not a file or directory, or if
+	lookup/create succeeded without establishing any "open" state,
+	then finish_no_open() should be called to indicate that the
+	dentry is ready to be handled by normal VFS processing.
+	FMODE_CREATED should be set in file->f_mode if the object was
+	created; this will prevent further access permission checks and
+	handling of O_TRUNC and O_EXCL.
+
+	If the lookup/create operation established some open state for a
+	file or directory, the operation should be completed by calling
+	finish_open().  Passing NULL as the "open" function to
+	finish_open() is unlikely to be useful as that assumes that no
+	open state has been established.
+
+	atomic_open() may generate errors related to O_DIRECTORY,
+	__O_REGULAR, O_EXCL, O_NOFOLLOW, but is not required to as the
+	caller will check those against the resulting dentry and
+	generate any error needed, possibly closing the file if it was
+	opened by finish_open().  atomic_open() is encouraged to handle
+	these flags only when doing so is more efficient than not.
+
+	If __O_REGULAR is handled, it should generate -EISDIR if the
+	name is known to be a directory, and -EFTYPE if it is some other
+	non-regular file other than a symbolic link.  Handling of
+	symbolic links should be guided by O_NOFOLLOW, not __O_REGULAR:
+	-ELOOP can be returned if O_NOFOLLOW is set; otherwise the symlink
+	should be returned through finish_no_open().
+
+	The focus for atomic_open() is to provide the correct dentry and
+	to set FMODE_CREATED as accurately as possible.  If O_EXCL is
+	set, FMODE_CREATED should only be set if this operation
+	certainly created the object.  If O_EXCL is not set,
+	FMODE_CREATED should be set if it is possible that this operation
+	created the object.
+
+	This method is only called if the last component is negative or
+	needs lookup.  Cached positive dentries are still handled by
+	f_op->open().
+
+	If the dentry provided is negative (not in-lookup) and O_CREAT
+	isn't set, then there is no guarantee of exclusive access to the
+	dentry - another thread might call ->atomic_open() on the same
+	dentry at the same time.  If needed, a filesystem can ensure this
+	doesn't happen by returning 0 from ->d_revalidate when that is
+	called with LOOKUP_OPEN on a negative dentry.  This will ensure
+	that ->atomic_open() only receives an in-lookup dentry, which
+	always ensures exclusive access.
 
 ``tmpfile``
 	called in the end of O_TMPFILE open().  Optional, equivalent to
diff --git a/fs/namei.c b/fs/namei.c
index c79eecffe4ac..8bb0af984d19 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4932,7 +4932,8 @@ static int do_open(struct nameidata *nd,
 			return error;
 	}
 
-	if ((open_flag & __O_REGULAR) && !d_is_reg(nd->path.dentry))
+	if ((open_flag & __O_REGULAR) && !d_is_reg(nd->path.dentry)
+	    && !d_is_symlink(nd->path.dentry))
 		return -EFTYPE;
 
 	if ((nd->flags & LOOKUP_DIRECTORY) && !d_can_lookup(nd->path.dentry))
@@ -5133,6 +5134,9 @@ static struct file *path_openat(struct nameidata *nd,
 		error = -EINVAL;
 	}
 	fput_close(file);
+	if (error == -EISDIR &&
+	    (op->open_flag & __O_REGULAR))
+		error = -EFTYPE;
 	if (error == -EOPENSTALE) {
 		if (flags & LOOKUP_RCU)
 			error = -ECHILD;

base-commit: 84fb6f8a1ba91eee3ffe6aa519686fce851a0e42
-- 
2.50.0.107.gf914562f5916.dirty

