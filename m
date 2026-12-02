Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206689;
	b=0EKr9DmeIFXZgxS9XV2gvRCzNRioqomUpQoRTj2aAkrkG6bzwj5kAS1XdcHcNDBOrv+c
	 N1oKgIoqzzH2v6NdbhCGhxH30WI6Y1a48XTwhrNZ5WOgl1N1n9z/jRkEVibzZbA9CXhoz
	 wRQdFQTKagrhHIJOQAZ5d/QmyvZic/s+06cOUMxCjfU39AKw5gS9ZuLZ9e75zvihRWzrs
	 eWGA9J5Z8wZOD9h3dA9P19tL7zyYLi5cYfQ+NzMGExt6mRhWfQWgj6V/ufOOTiYRj//2g
	 8prGSyudd0Knm81pwT/F0OvVfExX08zV/6/bJI5hFNjTNu/kfpdp0bVw1yQ6oGNn/YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206689;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=n9fDSyHh+zXblVl9o1wU9i4RhblUt6ASWfPg9aIJuco=;
	b=qkiU4wZoLbZMRwdkfQKeWeQKBAhQAHhlrdHnKP9D5ONvRUQs5snxG2PRvWArzZ20eXYv
	 fg+Mu18s7A1B7Av4vYhAljCGJv1BCp0ovoxze5uq52bXXll3si+9KEodH7XxozBQ+9UAT
	 0EmoX/ncL6yZWPBOO7kccllGpjvbNdXZTDsw6LFFMuPiIFMrGpsWX+0mPSy2hMEjHtaGJ
	 fAMJFXi68MLCa+uqHW77E5knq1P+NkNkqz/lnNbJ1sOLdErytdN9rKO0i2V54qiAJ0Hv4
	 lvQK5lmu1Fb8pmG62UxFcFZFSY5iA+x2lQ+l2Vy2nlj0V0Gt1CSUcCLSMGLkZoPa6Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b="0x+LJ/K4";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=H7E7JnBB;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1D7606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF1D7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=0x+LJ/K4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=H7E7JnBB
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.phl.internal (Postfix) with ESMTP id EAE93EC0405
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:18:07 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Wed, 02 Dec 2026 05:18:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796206687;
	 x=1796293087; bh=n9fDSyHh+zXblVl9o1wU9i4RhblUt6ASWfPg9aIJuco=; b=
	0x+LJ/K4ZJ4FeW8hdP8JZllyTGObgKjOJuzS/v2dIeO4KlrR87gp3+lC3yKK+Dp2
	09hNMe4Snx0DoWiM9lxTRoX09n1XVA9bBry2uJIzhNg1BSVFZoL8rRjTiLBbK4E/
	1/aYFm59X5yjSuetANpkWf7ofMUoZrzJBnbm0v4ssQB2lC5hZS6NwhseOdx4pHP3
	/MQ7F00sP4Xm/9sYwngoF3D+Gxl0Yqkolkvxd1iFd/7rt1GOkIIU3jfK7ceVSw5z
	Ui7eHP9mV+cV/csVWIh4DieVtVKpIsexx1SzhhtARXYqP/IloG3Yxq+olkm8vbsu
	1SqVFKdSdkhsdDm5Vqy4Xg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796206687; x=1796293087; bh=n
	9fDSyHh+zXblVl9o1wU9i4RhblUt6ASWfPg9aIJuco=; b=H7E7JnBB2izEn1tMf
	npCqCK20QMM5RKGmCvfS4mW02rwRoC5t30EpKeVQ9QhcjY5JLCouDrqEAAPu/Cvp
	qUqQvOrP1k3X6T/RUc1w14pplD+a+vQyz7v6vqD2jLhw4Nqkbhc/YMFtJfRUNpla
	oChca8mUkCTcocV319qiQhu1zvLq7xQ6ZVTc269SXBRCPM7jqJIQ9c22Yoq6mRbD
	7vVL6HlC32GFZCQmX0b46sSEfAxidevLNU2TJk3eYRuKu9khRCyq+Peo67WuEG7y
	hJ+qtOv1XT93CBGp1Tg/nhujHLPONLxrxh23N7T/QaHk5xrRIsW5equZVV5culrt
	8vqHg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206687; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:S423FZVBMpq/dw88gksdXX770WA6ogLei/x2GcvP09sg+4v
	py5HcBZP/Wes8Mfp31RBWVwh28IOUijq8XPvKgaB48jIRJkGmapsG5wu1Gy4YZdB
	NmJaHWNyS98RM0Gep0kj1bGO3luM1d/NSN0yy5sjSYqOFKdIfn/aDRe24PXxJpIt
	7IzhoFhF2G5YqcdGMTyYEuHowP9IX2b5kxDdw8qA5VaBy19gw2RlWPStoQrGcknI
	8S7LZJnkMG4nQqrpINNdXQq6VQP9KKD6TEOE0xFuq6xqz91sRrmMR1N0fJ12/Qd4
	zGrplb2Bwa9adKmqsxDBCzZ2Qp1F6hKf1gi/UMA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:z2304r9bobQObnMcaS5vcBZuP1R4eaFafg80dQo1F9s=:HpsFUUIbLtHGtk5OYZDZwe5FKZUA9E/XGszuMCsCcXY=;
X-ME-Sender: <xms:X_APa_XndJbH5IZ584fi-KuMpr4882SAGAPXnPHUlXuDlU6vQVW3hQ>
    <xme:X_APa-j1qAquW7roMJ2urIisoHbv82h1kXzc5t3mXEsuU4MPUBwP4n6EVJjgMxrru
    zYo1V4pXgdN9M_cJ1xKUfeIDTFweH53f8d5N-l6zxJMpbON-w>
X-ME-Received: <xmr:X_APaxCP4bSuL7H3a-8DNVm3d8xrPStaPe75jEs0QEpqCn0eKKRIhHU46lx6MnKTAywMekiBd92HpWP-K5qsCMmLk2W1xus>
X-ME-Proxy-Cause: dmFkZTFqZ7OXutGOmbGmLEXa0AfsHOFsGnlz6Mo4NFh7R2WleNJp2CmO0mwmTG/13Sw4xz
    Ks5km9mX773/W0D7BOEISOxtQpEFPxMBErc+2tX8Yko7qrUeA1nHfkrkOeJRiKRM+3K2pv
    Jfi0OiLLPzWa04oIGrbUDsmkz1ygYozIh/qQFzIOXzyeKTcrsNwT4PvTehOuFX2LN79HXF
    +fcyu9VhWh0Ehm01ihAewME27+dWPhmq59f1B6FlwSaKftXkmNYIkLznxTo5rLGDKIOmTH
    ELV8SGPv6i50IOVl/M6BggXHU2kd0GUM/s3nuggflo4vB5vpOUsLNzZvp9jVupMLY6ypPn
    3yOMpsYlDDhFibd+8nG+y/WR0+PvJ8yCA5w5ouo5IdJI79WnpYKs5zqDYn5uyrcvBiq4f8
    CQoTqaPldVwqLnEu2Ic57ca7gLhGIGqjsdYcF24LtUlFha7y7xFxoSnhqzFc+UmtG0pXDE
    DFQVmBWQ4DVD/s3VdDOB8etxmL8/u1t/AsGOT7xxuhy1yHrYJ2DVyXpcnWa6HChNy9+D1k
    OOcyWv+WQDVGcm4wUuo7xw7lPQxIwDLu7t1PjeXIgignhOYbOJckw0jkK+mPciKU8l5F9+
    dPV66BRuS7XQIeXAKc2NBkaNixRJOxeFhxdLjNHxNvy50RdFaZn4vZb4HM2g
X-ME-Proxy: <xmx:X_APa_fKx9Xpf2JjX9Qf4zvv9v1FkqafHo1xXan_viF4X9GkORACHQ>
    <xmx:X_APa5dKRHWujvHGCfEZ-29AadaSvf-yNm2xN0prPYb08Nhx7zE_9A>
    <xmx:X_APazhZ9r-dp6lptB80CrDxVCGAtid78X4wwt0ipfeHWZcDuotSBg>
    <xmx:X_APa1RWq-7hmZTIgQf1B2xWsuWf-ni7ZkrbCb4OJQADrVZDySyI5g>
    <xmx:X_APaynGMNGuQx07lJwTDEDPH92LkngYJnGjdhbnUvHwEetMz9C618vC>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 05:18:07 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 4/8] vfs: add some allowed open flags to vfs_lookup_open()
Date: Wed,  2 Dec 2026 21:16:37 +1100
Message-ID: <20261202101735.2750150-5-neilb@ownmail.net>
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

vfs_lookup_open() must allow:
  O_LARGEFILE so that large files can be opened.
  O_NONBLOCK so that break_lease() can be asked to return -EWOULDBLOCK.

Also allow O_NOFOLLOW as we don't/can't handle symlinks.  In fact we
should enforce O_NOFOLLOW for the same reason we enforce __O_REGULAR.

Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/namei.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
index 3d4411d73824..abb5a5a7894f 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4750,11 +4750,12 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 	int error = 0;
 
 	WARN_ONCE(mode & ~S_IALLUGO, "mode must only have permission bits");
-	WARN_ONCE(open_flag & ~(O_ACCMODE|O_CREAT|O_EXCL|O_TRUNC|__O_REGULAR),
+	WARN_ONCE(open_flag & ~(O_ACCMODE|O_CREAT|O_EXCL|O_TRUNC|__O_REGULAR|
+				O_NONBLOCK|O_LARGEFILE|O_NOFOLLOW),
 		  "open_flag has unsupported flags");
 
 	mode |= S_IFREG;
-	open_flag |= __O_REGULAR;
+	open_flag |= __O_REGULAR | O_NOFOLLOW;
 
 	error = lookup_noperm_common(last, parent->dentry);
 	if (error)
-- 
2.50.0.107.gf914562f5916.dirty

