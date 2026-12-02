Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240469;
	b=A2dHGWK6El9zdMf/4SyG1uv0G9HqY66sl8tWqygCvVfxNxdGb0pZKLpVjtcXlbYbx3oe
	 K+Qzo6J23h0nAB8z7+Rv0DLTUvgJdvWhHMyNil4sS+giMC1cCiilAAXaVhSOyQCm2GCmS
	 gw9DAKu0OUYt3ysrmPxx6ibhxUZYK4RJr88UO4/EE9AE+ZXVNo7bMOoItCxpZLQ41Q/uU
	 PNxg0zEwIaUWh9P57EPdS7sl18zWGi3ZL6qWe/wrwQkqHTkukBzv8XE0LJqxnC4L9boL8
	 wUBQlUsw1grRplkX9eG5VHK3NlN2ZvGnGLJ3jRsbkFBJKVkjakdimz2fnciVNyssF3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240469;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=aqHny3hNS3Twe6iThQ1AGrdXgv/cN4JJAR8ilxLKQkA=;
	b=AVFZ6Pv6X4XhA5ZqsyblMX3QEVqu/1U+tYJ/3P+T3AF2Y7UKf68PiY3ZGhyufy/AUcDG
	 P2B7KXbKY6NgB3SQlIxnc6xPiZCqo832f9OZGQZto0EDSlqnYu9SheUjJc0ipe/J7mgvG
	 2RhDBVc1qTHLTS+Uobg21M4muIJBpt2hUGyunGoO7JHiT15GIG/l1+rIN7fUhQKn7/JVc
	 sHBm+gILxPuVwaXHIgVkX9rIp62Fs2eOe8BRAIYnttU+6fHER05rfMBS1UgiXhGGV01VQ
	 0g6CNUZzDK1Z/O5MOHURRTbniytFnsVIgOJF3wOICY7CnAaKp3vnhEAFK/lSokFKmLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=lGQw6aFN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=QxKm3LBg;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99534606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99534606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=lGQw6aFN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=QxKm3LBg
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 246B113003F6
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:41:08 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 02 Dec 2026 14:41:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1796240467; x=1796244067; bh=aq
	Hny3hNS3Twe6iThQ1AGrdXgv/cN4JJAR8ilxLKQkA=; b=lGQw6aFNCIL00vTqjX
	cYJMR+tcAmrkH8ZLBE/eFoqakOgHxD1mVsGO5DDryVXmrgiQVEHSlV/GX5qixKlZ
	DeGWhxB7M6adAviiOFjTEbM/9NbD2ERfOuYHCA2WJSNWhVk+Xwx2ni6TFG/saOUa
	Pr4n734KtG5JkQghoiCjDbBvTPVazLtLukFpPLImRwM6iA54RaRbjMHsYp5zBnPR
	42NFFSx7t3WpAFkfdc/mUbHl78JgXiC/1rAdzxTllexYqTvWpkdMq7rwrvOKX2+4
	9WnrFUv8KfscPlDkmEIDgDvOHlCayVjuEQxS//o9lx86NDzxjHe00A3NfG606zTH
	YlPw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796240467; x=1796244067; bh=aqHny3hNS3Twe6iThQ1AGrdXgv/c
	N4JJAR8ilxLKQkA=; b=QxKm3LBg/OT//jQHZaJvVZctrjqF9XvbTfEXZNg451n9
	WHi1evb1WZgpIW/wau+eRe4jv2c7vU1Dy1Ja4ksvzbkeAXGssuvcY09IbOIlrpbc
	gyDKaPGxhqDYMMUdr5VsyL0gannvKVDgOdpBPYEHWNgTHiS2vAH4mGZeAHRKpIHz
	tdLl3I/Qr0lS1bvg5yEQNc77kJzpSAPS2BO8veeG+cikx8B5xV4G/Wp+1k/u6Ca3
	FCINQCVo2kz/5rCZ582QeC0WlZ64DwlJt1NUDW+kNWp33WZk2EDJbRn6t+ioaFzZ
	XNRQY7VPO2+KS9mXawuQHyyEFYL73Isws/WozTt2ow==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796240467; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:UqAIs5Yl+nKtF3LRHiTOmhIvTdZCBQ8GtoYr0BVuUdxrzAE
	mBZWwY/QGylYdO0IcO7jnCUSZRtKgXlFBHLaNB0lOiqYLBuzzC06D4ZS5chlcHtQ
	HNPy+Nq+AtJiVyzzv3/k/jCQxo0w+zaGZq4NVSVse0dd4UTCuRlRxa2h2Mem2pkP
	OHcu/m/lOfd1u0DhARFUklNp8Z1wsmlZlbS+Wp4+dCnmP781NvfYbW3cSHmR6a0T
	v/HDRTLoNW/iAVb1h27aX8l277vv/0Jm9kXnIrgZF6nKUbTzJlCYguqBHZaqYoHR
	QHRge1BRVfM9pgej9q25vcTCC+iZ9K2Dwlx5GNQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:ygsPzZHtaesbxftmHcfZy2FYGFpXbwy59jKl2ilrM0I=:Co/tmbuxkRRxQv5bAhDqvsGZ05hAdgcTOIYZeSKTdQQ=;
X-ME-Sender: <xms:UnQQa6Mf9OEDE6P_uYHShCu4fnDJpOi9UqGAaMFnUVFZPbCOZ94LyA>
    <xme:UnQQazy-MOmFp08DoV75cv5H7m8ZAchvBNVa3cLUv2tWSXYpGE9Xc6SkzvwodFzpX
    _ijhXzdldIAXrh5abNB1_BR-yzMhVMtx0HDAhQiTiZBWIuxYY784-qh>
X-ME-Proxy-Cause: dmFkZTFaLuNHKCmDhD2BA8L1mgcoMmy6BvPUUgkfoOIBomTaegByOv+KuwcI3IKxMKRmXq
    XS+C9XnrDkhh81Y7fe4upMCVO6WpcGJrLOdqKm0bAMGiOOFmm1+t4BPhH2v8wbOyudQlxK
    2khxDg1MQtPe6/RPKJNHjEmnbGAoE5SSL2F1B/FSmWSKvbbpuYHJ8OS4iEk52T8hBTIOLl
    T8eQMgRvObZ1kZu14KgEUEW+6gf/6h+Eq0wqTIKmjQCnOOHtXLNYZnDp1L6iQDKuklqHT0
    gYUp8D6ZHrRBR0vZHyjLhT5PrvQi5wHN11TR0pW3OvUqeP+UyY3wSf4B6HR1CoasJLqGY6
    +cEFh1GypM6NaBB3OofVLLQMteISPN+SCwYJuv+LoXcgXnURXRrENDVMfk17xPHlTX34iK
    tcjkyNrqGTCeKc3mCyOBIZTrGF/9b+n71a/Nn/0in8pQsCT4bXjOZVkG8SHF8B6vnYFfzo
    3Bh4jSb2xtyb2uKWoi/AnPE+AkeUUx51Wj6H4BRFDMoAjOtKTu2A5t93gmFF/bOaxTHsRN
    1qf4vQaC8EeaJlyNJdl+pn6eQyPt/HQ6J6Zt26KAfPYWZPu0qnb1G9KnUcj9S6HKGVTKhz
    taXCq223tms3xtjYYF/SIPNtBMlrTy+tAKI580CEBRZ4CYFpzfCOI5XC4Tkw
X-ME-Proxy: <xmx:UnQQazxkqxoIVQFD0Yfw38L7f9cSMsHm8BjOq525SKOGjoslTP-BOg>
    <xmx:UnQQa9iZJcXqh0XsLxDSKK0Cd8hBZbC5_KrFsXVgp5kdqYlC_CSVmw>
    <xmx:UnQQa_lsnsciVw0rTkosQiWSApFJaGyDbt2TXjfbuIAgwKSvJ_IiAQ>
    <xmx:UnQQaziKl0ZP-uVbX_mhNcJwpLgajvRfTeag9F_VGu7Yq9vLZy9zYw>
    <xmx:U3QQazK75oKaNxz0MeoELKN6WqWijWnOTEpF8gtRCk0jXTwua9tWLDuO>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id C460DB6006E; Wed,  2 Dec 2026 14:41:06 -0500 (EST)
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
X-ThreadId: AdewOW5Vc26R
Date: Wed, 02 Dec 2026 14:40:46 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Tejun Heo" <tj@kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>, driver-core@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261202-b4-kernfs-id-wrap-v1-1-99d9a77c1300@bacik.io>
Subject: [PATCH] kernfs: don't take a failed id allocation for a wrap
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

After one failed id allocation every new node of that kernfs root gets an
inode number above 32 bits on a 64 bit kernel, and the 32 bit stat() and
getdents() fail on it with EOVERFLOW until the root goes away.

__kernfs_new_node() stores the result of idr_alloc_cyclic() in the u32
last_id_lowbits even when it is an errno. The next id is below that
value, so id_highbits is incremented as if the low bits had wrapped.

Reproduced with failslab on radix_tree_node while making cgroups, the
inode number of the first cgroup made after the ENOMEM:

    before: 0x1000002c0
    after:  0x2c0

Getting the last id once more is a wrap as well, and the stored errno
covered for that after an ENOSPC.

Fix by only recording ids that were allocated, and by counting an id
equal to the last one as a wrap.

Fixes: e23f568aa63f ("kernfs: fix ino wrap-around detection")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/kernfs/dir.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 800af10d9511e..95563c73aed78 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -671,10 +671,12 @@ static struct kernfs_node *__kernfs_new_node(struct kernfs_root *root,
 	idr_preload(GFP_KERNEL);
 	spin_lock(&root->kernfs_idr_lock);
 	ret = idr_alloc_cyclic(&root->ino_idr, kn, 1, 0, GFP_ATOMIC);
-	if (ret >= 0 && ret < root->last_id_lowbits)
-		root->id_highbits++;
+	if (ret >= 0) {
+		if (ret <= root->last_id_lowbits)
+			root->id_highbits++;
+		root->last_id_lowbits = ret;
+	}
 	id_highbits = root->id_highbits;
-	root->last_id_lowbits = ret;
 	spin_unlock(&root->kernfs_idr_lock);
 	idr_preload_end();
 	if (ret < 0)
---
base-commit: b8e026b973764a52b92c0cdc1d3cf96f2abc1058
change-id: 20261202-b4-kernfs-id-wrap-99d9a77c1300
