Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313088;
	b=OHIBK8PA9+pLi2o4d3IqlzWtzqB+CoZZZ2JeUMJxCazxxj5PZY31rcf1diH7VuH957VU
	 dn+eRgXZYu9MUdHVykhcfVG6JHWYs74lNbc+EHM0lEx9hpeQvd68W+ksXPGlpAe0SR87F
	 n8upVst/UDjbksN7ZpCLsFsIuI6SOqS8SCAHKfacsia7xnV6OT3O3sBidCrQx3Y4B4kCB
	 8SR7/1LyX3zl4NhxiZAmZGV08AEm82ss4tNiQGu/a5Rg5ue+JpRDAmyQRgBK92XVfAam8
	 mN0/4TLC4AANLPBj4/sMg0ncvrUmXXIRRW2fqkIRUBALHh768bhztBH59iEgDJJ0/zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313088;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=IAM2drU6Kj+I5LuFa7FlP0DtdVv8LLSEmHX9synh+30=;
	b=0YgJNUGzXdG0bKsiR1/gctTFjvrd2tDyQuYOm3f81dr3lFTc1CiOF0nd53oNVZljpQWS
	 53uasGPGCsM7VE7lJ1KxH1S6nqHDRp7kl/2GEUYGJ9kHkIrTCZ97WOc2VB6tGRTc+XYej
	 sAHS44NHD9yySNUxamz6MgV42ewc+N0e5HjG4Nsf0bJuF2eYjksfYRSOixAhJ0cwDHo4N
	 RNWEJpVO3giYUXHo5bATdQxxcwMwjdaR+YrNc+MxhqfvRwgUvH6CCZhgufon66VZZTe9D
	 jGK/VgCFlCx7e7blikQoJ2RZr+p7eYgSP49OCBQB9yvbhMLgf1xP0qut9kDql7xe6vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Fd+QBNBx;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=H1PaLI4H;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF91C606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF91C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Fd+QBNBx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=H1PaLI4H
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 0DF541380373
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:51:27 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 03 Dec 2026 10:51:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1796313087; x=1796316687; bh=IA
	M2drU6Kj+I5LuFa7FlP0DtdVv8LLSEmHX9synh+30=; b=Fd+QBNBxUqtfMFmEai
	34/+KH4pTsTwGy+O6XLOSmGyvZb9OO8qnjnFJT3AqiJjvZv0JUhEedsoV9m4cEt0
	bHFk0/0GU6ovFqGcYAJjDRbwwE4erQOVtGOx9rBi2FzAdokSH+x57L9s8Rx0TYXB
	Msi0uxJ/kIPRT6UbNnCP2n9QKoh4hjqkU3j6Q/hkd0Z8LIlf7TG0GdP35s1nmHPP
	G8OQjGSfDpaQ3SUZCedNsLYQmcP4abF2uMRRQ0dhB2s19tzP4bnASxy1kmVjwV3J
	txp9VzJ3sNxkVqJ++4uea3ZUijPXnDmrGgc08/Ut6DBJPD2rC701buctlCnI+yxU
	VHOQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796313087; x=1796316687; bh=IAM2drU6Kj+I5LuFa7FlP0DtdVv8
	LLSEmHX9synh+30=; b=H1PaLI4H1s5QutfqMSu9si7Jfyzx9VpsDTOjaq0Gq6ps
	rE7W7ekiHz/zU1VL6FyrNg8VY+gKUCyRQ6PJHDmbsioN5rQaAKagJ6vdAM7E/uEJ
	vET+IsYvIAVss7oUqfERZ3TKWa4wUsGU0RDImdNSHVUysyihLBI/iX4XGmv5SnUv
	n/mTGc3994myctJ+SY0r7fcqLoSBJTSQxJXG6fcz0+migYTSpnT95kIf9dtwS+j6
	/dnkn/stpKnnmNEx9eCwcTon8rDaXnmWFI+z3loENbOVE0kExW6riXQyVtonE8KR
	dMfP0CGppkvyiuF0hktdXXeNXFzcDf/6usYPeILDPw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796313087; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:haadKzsdps8IreVuI1xBwRN0PyTRm172eSC5o0ksSaMjEek
	gUF/9n7Ij0HTvVJzhx7r0hbymMLjQx5449JsOPOf/ea/iEcJmc3cXuv0+3Sg/K1D
	e4A630vq5nXmC5hKxGUQtanreGHjOcs9QUL71MBYTfTxfEGYchEQLbUqBaPlXRKk
	LV75uCcyWNZ02ag4385N3hLgu0mNUdexlR1w2VqvL1QnkCI1wX9PyL4V5eCdE5wy
	j9OZDkT8Xqq8Ko0Xqi3sYGgi5iNqqaGhiQC5Sb24pMU+qBfng3HeO3Jwk++grw3a
	Prb+0ZnU7VjWUX7seZp/O5QJbG+C/PFlvqPkjHA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:8MOo0o3PKC0a0qGi7hUbLi+ke9df28jJkhLQmQY1HWk=:uSi+M9ZtSsYSkNS5yyo+Vfg+XAghq7fHcd8gNvU4cDo=;
X-ME-Sender: <xms:_o8RaxZZ7el6Q_9laYqXaoowRzW626WAr-J86WKh3EGIiJmbinqzzA>
    <xme:_o8RazOG7-d4pIB6iF1rb21FrjzGtslW5fhmONBLpbdOCD0RZm80doCBPXZg4LYsA
    Kfyxrvmdi8pJfUGDCJGalxV0uKTUialrZCchjKUN9o1mXQlYEuIa8Kv>
X-ME-Proxy-Cause: dmFkZTFypRZ432JCGNx2ftxj2RG79sZMmyp4eH9ZlIWVJZQWZeJYI+6Me7+eu0MzLcw/7G
    KPgb2Tbrq0cVJj8igAwsu/I1Ukya/ccm7o9Uhkkrx8F+2IOKH1Ip8S/+XOJHnk+Elusi0P
    rytMp+p8hC1PV2gThg7N3lD14pyGUSdHMkoaTbOQzeOKE6gsX90hAZaIuTsn5T0ZDU3y1A
    AFK6MeY6s4TboVCr4Jk2qKjpiQSRgSexHpjQ7WeGtA1jFq56kK2UIxabeersnfaKExd+/l
    etvt6tJh1Fo01AB3kJnxwMRLQcZRukVAKbfs77kvmrDsrGbVrYnU3B+QfqWFbJN4YrFGYI
    hNTEay8h8zGhyWA6JCBf7N7bfcXJiul7n0v6N36flrQpsCIZ4TU1bLs6p00A9rqaawgZel
    Uf8NPinWwOvjSnpfuut6WZ+/6PxvU97b/hWlEJRZ2w1hnV8rG9N2yPvDOXW+yimjG67cgU
    4sffziPYIhjfesVHJDFrts/lMOimjyWRggmpE5Etx2LyyZhjQmt0FxU4I893zVSvrR0cT6
    vJo0a7TTpZBDWDdKX0/kOQoFD1CnmIamdVUkV728XARLqRsPQhUfcvbCqf3nhrPkVm2LeD
    XcyVYE/G76WF35vt3VR8mct8kqf7ZYwUQOjvr3j4i/fsYAO4RfyqbHNqw4Dw
X-ME-Proxy: <xmx:_o8Ra7-QX_5zk2AWPX2iQ-v4iWm8VQao5nfEnD9Wktney-dbbGLLhA>
    <xmx:_o8Ra58_njviXnTYmImPsqbEz-vw1TDe9S-_sM3F76ck3bUPqhz3-Q>
    <xmx:_o8Ra7TMYQPUcjII633hlGr158TuKX-weF0TfKh0z2v4otdIOnHuLA>
    <xmx:_o8Ra9dOLasFRx0sNu_9kt1PJagLPZAfoyxFkjQfnk8U4_AJmvcSRg>
    <xmx:_o8Ra8W1bBTMCJNX4U59Ot64mpp1_pGBpAfjYl5lq0-hrsKOzjj2k-dy>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id ADE3AB6006E; Thu,  3 Dec 2026 10:51:26 -0500 (EST)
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
X-ThreadId: AnZqEJCjWyzF
Date: Thu, 03 Dec 2026 10:51:06 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Tejun Heo" <tj@kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>, driver-core@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261203-b4-kernfs-setattr-refresh-v1-1-b66a2529427e@bacik.io>
Subject: [PATCH] kernfs: refresh the inode before changing attributes
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The owner and mode of a node are kept in the kernfs_node. An inode only
has a copy, which ->permission() and ->getattr() bring up to date.
kernfs_iop_setattr() does not, so setattr_prepare() can go by old values
and, for one, fail a chmod by the owner of the node with EPERM.

Refresh the inode first. notify_change() has looked at the copy as well
by then, so compute the mode for ATTR_KILL_S[UG]ID and check ATTR_TOUCH
again.

Fixes: 3ff195b011d7 ("sysfs: Implement sysfs tagged directory support.")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/kernfs/inode.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/fs/kernfs/inode.c b/fs/kernfs/inode.c
index 6630b29d7c078..88d0c0c875184 100644
--- a/fs/kernfs/inode.c
+++ b/fs/kernfs/inode.c
@@ -107,6 +107,31 @@ int kernfs_setattr(struct kernfs_node *kn, const struct iattr *iattr)
 	return ret;
 }
 
+static void kernfs_refresh_inode(struct kernfs_node *kn, struct inode *inode);
+
+/* Redo what notify_change() decided by the inode as it was cached. */
+static int kernfs_setattr_refresh(struct kernfs_node *kn, struct inode *inode,
+				  struct iattr *iattr)
+{
+	unsigned int ia_valid = iattr->ia_valid;
+
+	kernfs_refresh_inode(kn, inode);
+
+	if (ia_valid & (ATTR_KILL_SUID | ATTR_KILL_SGID)) {
+		iattr->ia_mode = inode->i_mode;
+		if (ia_valid & ATTR_KILL_SUID)
+			iattr->ia_mode &= ~S_ISUID;
+		if (ia_valid & ATTR_KILL_SGID)
+			iattr->ia_mode &= ~S_ISGID;
+	}
+
+	/* may_setattr() would take kernfs_iattr_rwsem again */
+	if ((ia_valid & ATTR_TOUCH) &&
+	    !inode_owner_or_capable(&nop_mnt_idmap, inode))
+		return generic_permission(&nop_mnt_idmap, inode, MAY_WRITE);
+	return 0;
+}
+
 int kernfs_iop_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		       struct iattr *iattr)
 {
@@ -120,6 +145,10 @@ int kernfs_iop_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	root = kernfs_root(kn);
 	down_write(&root->kernfs_iattr_rwsem);
+	error = kernfs_setattr_refresh(kn, inode, iattr);
+	if (error)
+		goto out;
+
 	error = setattr_prepare(&nop_mnt_idmap, dentry, iattr);
 	if (error)
 		goto out;
---
base-commit: b8e026b973764a52b92c0cdc1d3cf96f2abc1058
change-id: 20261203-b4-kernfs-setattr-refresh-b66a2529427e
