Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839554;
	b=0SvpDTS/yrEbfCYttIuowM3C87CW+ob6qptOSzLxbEiu71S/PXN/1oI9dzDiktXJ/XtL
	 mfK+RG4D0NuuM2N5azYhcxRvNYj8pUgzMHI2DhlATEWj6pQPyS3MITIPQCbocQpfyddNV
	 AJhcZOzwcEbpfoszYYxC1I/HgFky6iqjdFhHUj9t9l/fKHQipOhbnocxkWQLF426/hCK9
	 J6BxWphWesEyM0LEBoK/rZ7uufx5pkjGMjHONKFxdjAsmxegMW+4Al/WuvfOymmzE7jY7
	 oojKg4KHaDIP0rU7uzYfG5gkM8TSjOwb0Vc3BrpL1Ut+xfC1NNpvXEuuBhCEO9gcQag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fU2QD0d6Uha408YYNvabylP5xTLhg1iE9Rn4hvMklCo=;
	b=e4qyJhlw+hAawpA9fujpJL328M4WU6nufFeQsSNEFxwIydGPzAl9qqb1WEUH8aGOWEXQ
	 U9GaNADGRWL0LUqxAjdsTrAarXkR5nVvuZcSaXvSNc628AybXwsa0lvJQR6oqafndhM5a
	 cxafDN98K0Twiktpu3axywIoUBAR+ew8OZoiY1Jpo1PVK0uW+0s/J2MRZn7HtkGvD+obC
	 2kQvCwcQbqOjLzTduyioLIDYuGdlxcUqDt/+C/pnfCvTxslI186SZtyQUBKhQGa6ylPbp
	 Gs4ipyaL2QIf6bXpNMT42C7ytvPXuk7xDehhO7oojgsFSWKbablOVTze2w5K8SJLiNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MJXcw8R9;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EC9606A686
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4EC9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MJXcw8R9
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef23c94113so880669f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839552; x=1798444352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fU2QD0d6Uha408YYNvabylP5xTLhg1iE9Rn4hvMklCo=;
        b=MJXcw8R9rPa/3QI7b8B38ewqZkeMrlPX2wPrhBCF7/9uH1521/duh3jLCDueV57eYW
         lFqj1ODW5Gq87gE8eu0ZKCYEkEqJGJ7N13vXZ1aFT4a0i9oporx/Gcp0Snjkb/1f5wip
         4KkSsOlhoE+UFUr+yTUPH0gop8uZuMyYc/JBqP05PlKuu1ZAg+elkJOAEQY1BqdrN3T0
         vtVsw0qlldiHu7JLYjX8cwaWD6aRTL1OtCkk1IKYTRnLiRNsWvcUGSrUrmyR6bPCwg6b
         EHb8gXILZLSKMBWgWHFQsy+pPAbxkUMJDVuzJoNPa5L0duecRnujn9A/Sz8YkCBquRNd
         Bthw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839552; x=1798444352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fU2QD0d6Uha408YYNvabylP5xTLhg1iE9Rn4hvMklCo=;
        b=Ee+d0aBzXS9Qokns/6t2by5Hyyr76M2jx01noUT9QSqD37Sa6qQxluKL1XiIab63DH
         fkHL7rvsmQ3Ak12B1DJRAT0eEAKURb0h28EntkgX+pEo5+PtI2i4/6QPmmhbQPQl83fq
         Edtcm0Sn9zqcBOtyIOZzWhOpfsb3qnCoGFSULIW/sMzGInQrC9gC4F+lMYsrxAfihucy
         bBVJegSTZOia721dmJZHqnIeTFIDtYgAMxdMaBTYXXkyHGl9KtAiP8az8D5iuchvGwqK
         2zZk9yt4F6D77YMGAqCpxtu1ITvzBiYoHXIz6ajvk1ZjDYO9t7bavIUWbKwVONSfbiuw
         CYrw==
X-Forwarded-Encrypted: i=1; AL+hErGoMOZnu6gAB7Yfot8ZFHP7hQLhqn3anQhkNzaURHUa+cnLzL6Ma9vENwoS2wpCjyFDgx8wfUAMgPM8tus=@vger.kernel.org
X-Gm-Message-State: AB4q+uEugxKdTpgv4+GP11mVb8eBpy65boDhyW4Lz3c6xbsHKrbUEs20
	c0RfUECAduTheUJ/pMsQr+lRjgTq8B1GGN1GC9P+Ficoh7u2QYCvokLuzTiIZNWB2G0=
X-Gm-Gg: AZFdTZcpAtuJ+fZuQ+BECcgC7z5ORWO9u3M9mCUKZT5jFDY40NehRQBadCghdcltiP0
	IN3du2fZDJc1X84cUo+pWqgSH+iXwCHTugDe8K1OTYOR68cwSayEGsawL4ssBWssoqcRxxsAxH4
	vlgZ1Sgq+7xMtA/yExiymjaCR7UpstSYQ3kv1x6oH1Xzyjqml2gqQJdcuhbw6YCLFEHYrzImay6
	0AZWZqgGVtGWvsJsEk15NsVvBWapWqS27ZzySbCUcGe671J5gjDYPV7YVbGLmz3eG3iwmCL+Z1j
	keuSrRmQs45sNwH566FOlZ3Uo1yB2RLWlL+m2eYPwg0u5p2BcIS7HCOhDX+GX1WxxyNU+SCUJsf
	G1x3NAeIoSDnWzxp3CjsxRUxO1XUNRThC8fTnPjxy6c1a342C4lvCrYB2VxLoeTS6xPEqsXXEOt
	LK131iAM4aYqIGrD81WQFqGNym3dRy26FxvV9nDmIELti81qlgtE5REabXOf4OffbuOWvm9r/5k
	7uTa5FsZcCagztiClmg26+Rjpbw2fpeHKJ4yB5v+4JB8gTH24YEImzPb0cTxW7S8Gyc9x0HfsV1
	ChGIReTpTGuHseROFhr3d4/2PeZAJqlFMRFt4MemYPcMyTVwTr00uGouHfFPmtYEXjLmEXziLhr
	xTof8G4jAyy3P2l0duQGfxL6vuAdD8TuHqpYLDtqzH7QGRW5nGA==
X-Received: by 2002:a5d:5848:0:b0:4ef:eee0:2461 with SMTP id ffacd0b85a97d-4efeee026f4mr1378936f8f.6.1797839552287;
        Sun, 20 Dec 2026 23:52:32 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:31 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 09/64] ceph: fail new inodes with iget_failed() if filling them fails
Date: Mon, 21 Dec 2026 08:51:14 +0100
Message-ID: <20261221075220.308494-10-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

ceph_fill_trace(), ceph_readdir_prepopulate() and
ceph_finish_async_create() call discard_new_inode() when
ceph_fill_inode() fails for an inode they just instantiated.  That
wakes up lookups waiting for the inode but leaves it hashed, so they
get the unfilled inode instead of retrying.

Use iget_failed(), which unhashes the inode first.

Fixes: 893e456b2c0b ("ceph: don't clear I_NEW until inode metadata is fully populated")
Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c  | 2 +-
 fs/ceph/inode.c | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 700e7e26795c..4fc9dd88b288 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -754,7 +754,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_dir_clear_complete(dir);
 		if (!d_unhashed(dentry))
 			d_drop(dentry);
-		discard_new_inode(inode);
+		iget_failed(inode);
 	} else {
 		struct dentry *dn;
 
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..6b3df6645155 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -1832,7 +1832,7 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 				      ceph_vinop(in));
 			req->r_target_inode = NULL;
 			if (inode_state_read_once(in) & I_NEW)
-				discard_new_inode(in);
+				iget_failed(in);
 			else
 				iput(in);
 			goto done;
@@ -2053,7 +2053,7 @@ static int readdir_prepopulate_inodes_only(struct ceph_mds_request *req,
 			err = rc;
 			if (inode_state_read_once(in) & I_NEW) {
 				ihold(in);
-				discard_new_inode(in);
+				iget_failed(in);
 			}
 		} else if (inode_state_read_once(in) & I_NEW) {
 			unlock_new_inode(in);
@@ -2265,7 +2265,7 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
 			if (d_really_is_negative(dn)) {
 				if (inode_state_read_once(in) & I_NEW) {
 					ihold(in);
-					discard_new_inode(in);
+					iget_failed(in);
 				}
 				iput(in);
 			}
-- 
2.53.0

