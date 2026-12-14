Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253093;
	b=EJy4ifJr4kAsKwSRfy+F9cN5NpxJIZg7L9NFiEOnbtzqD+/c2ADLBHlSjIxIM0qE4Xee
	 mou4F4kJpjEtO3Eg0lLuPPx2fgI6UymDGQhT74ei0Ce2i4nEruuOoobTipDbT6DH0065M
	 dydJZAM0k/9+ALsKHccCHZi3RuoqjuLJZgxpnIHlnbRAPc7p0Wxe6Exqw+aZiAX78lST3
	 3FTUmNDsX66fXbI3Rwoo7Du8X8FEnqiNPb3qVSWo6vqP+8TdA3I6FM9MPjKaP+SRzLp9I
	 LIrajGxIEUsZon3dGJkyoJ1Nv1GvUrWNfHMMYEkg1Oc0EPPiD3FONgqZZ1Meakug5Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-ID;
	bh=S7J4X4MiYmbNVVknn58n+Bw3EPSM+IxB2WhBRRG21qs=;
	b=EwdSYF3nwS7R6Bv+RiKD0BhA2xXGO1EMqEJ/Qj81Sbj3oXqakUzOtCWLuF35j9k/Ev54
	 /R7yVajwPNnOHhG/zyGQc9tfogsL4cptBKh88UN+V7+QWpXHEX949GL4UW4+tF5ettFo9
	 MAkoaAoTsFNgNeOdvGntfJkJbK51xbyr6INJifwqK0Y+5tj1sO2SWIdQS2gqy3EKo6zjz
	 TyYxKU52Y5eWPefplf/sj2LJ3LOB3oZrRgGMXdDMlNBT+VCk3srYk4h55xewOW2GBE9fg
	 SX09pproNGrc3N7S5e3KWKyEpjlJaUYe26niVgD9/EeZAxQZwoNkmBXpR2OtKGJxbew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsUFOXgp;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770B9606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 770B9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsUFOXgp
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1619288a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253092; x=1797857892; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S7J4X4MiYmbNVVknn58n+Bw3EPSM+IxB2WhBRRG21qs=;
        b=QsUFOXgpwwQgmkcBHvJt0o0ZgA2ggETBPx1v3qNcTTLwIkGsCVe3GzKDV5RMi3b9am
         bNBm7zsfWqVeJMdRJDr2OWpG5IWjVTLZRVBd94R/dW29AHbMye088mks7mZX8QNaah9g
         eJObScgPxp2754p80Ztfbx9Xkxej04PaR1Kte2mv49TPdrU0z+AqvyfXcQOghvD6oRvY
         ssZCJfya4PLwLUfPQglk0n/OfsW7zNMIsfWny0o/mwr/3D48sAfyQB1wIIVP2246lU9g
         2f2AgEp1yi1YdTB/HCcECPxxmjGqfAPYs4CEBG68bY+U5HTddogHJ2m/31Y/101OxjU4
         NLBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253092; x=1797857892;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S7J4X4MiYmbNVVknn58n+Bw3EPSM+IxB2WhBRRG21qs=;
        b=l5vfVYeq8oureU486l93BsCAYfWce9cGIm7TYjpSz3fJ61b5rmtrHYc5QTLc1Hp9aq
         pd+4Pi3fzPrrzQdAtde8B1t3k4rij5pyBetGEa1UAO6egF1V08Arhs61OXYS8KSAZo3x
         G72aVP5l7PYCxzJwlk24qx0Tqjs6Jlffgi7qN4bbRohIIdXs+Z9ckU+zI+ocvMLsk+tM
         IwUBmCCseI2oUEn7nXFXrUlELirmk1a7a/dBFj5kJO+56bcGbmaaOYVC6OjRrED3V4GP
         xLziRIC6SDK2Ho2VC6gxIkZtowzcVm0npO355cMckQQeBf9ETTxWu7RaqEBsfYtWZMSx
         iAqw==
X-Gm-Message-State: AB4q+uGhbVDCSZeLILscqzQielfk44sRIDgQd5TsNy/OJ3F4y0GzfT8b
	i0KuwLFf2Z5EpbZ2IeYJopgjfZGAFSMzr5rqhFMD3wxPojFryM+waDza
X-Gm-Gg: AZFdTZfu5hVj95nMLlh9ybokQOFlLrH2wqKV0e/VxPSoO3sEx5Six2oVe1/yL3iP4bg
	4/Sm6LNx7uOJa/ZiP+7XgV4d+PDgogyU5uSFPLh9uIKat+qCgRohL+Byqhs3pE7IAY0P/EI6WjL
	ZUfWcYPo3N4ispyZHnYCyvRAm+y4krjTntMGo+fUqaanzEwGylPe9T/EWzQyEAxVcJAZb4PxE+g
	lMbdWnga/OPGRgUA6LWMzGOZCLkgMSpa08fY3ivWWCBm9tUPR3XEcr/CPXVRbuvMF2Owt+DuMv/
	wGiD2hkGfj0yB7+tCocyWvYUOVkSQQtQjU8ID6CrEiSlwG4jP3VW+fYnScMuZXXuXvNPVMFqN2w
	bqqYxnzTd4fba+fG+qYkuMdnAq5gZDTSjYUCz23Azc4UD66ZDICvV8VUAazVaTATjiUJbhfQboZ
	U7TcoAcgSzxm1ZIT9nkX2equC5twU1o4YNOVgFLdyqURwtD5oaV9JpwQya8ZLaUklOkEwjYipS6
	tjeiXXBsU7WvV24wrm9VcHDbHXZmtpxelKKFJYfRkzesfGqENR4t0HwWd20lCxdurnij7OpCrR4
	F+qaIAdDrK99A8h9UeP5De9SXV/iz/ePVZdTWgTYYgmmPRo=
X-Received: by 2002:a17:90b:55c4:b0:3b3:c6b1:2277 with SMTP id 98e67ed59e1d1-3b8dd7ac7bbmr4120619a91.32.1797253091763;
        Mon, 14 Dec 2026 04:58:11 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.91])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm13795390a91.11.2026.12.14.04.58.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:58:11 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: linux-xfs@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, hch@infradead.org,
 cem@kernel.org, djwong@kernel.org, hemanth.selam@gmail.com,
 shinsj4653@gmail.com,
 syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com,
 stable@vger.kernel.org
Subject: [PATCH v4 RESEND] xfs: fix slab-use-after-free in xrep_newbt_free()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Mon, 14 Dec 2026 20:58:02 +0800
Message-ID: <179725308284.18692.16181336781417994929@gmail.com>

Hi,

A failed deferred operation can shut down the filesystem and free
deferred items referenced by autoreaps. During repair unwind,
xrep_newbt_free() can then call xfs_alloc_commit_autoreap() on a stale
pointer from the junkit cleanup path, causing a slab-use-after-free.

Transaction teardown cancels any remaining deferred items, so remove the
autoreap commit from the junkit cleanup path.

Fixes: 6bb9ea8ecd2c ("xfs: log EFIs for all btree blocks being used to stage a btree")
Suggested-by: Christoph Hellwig <hch@infradead.org>
Reported-by: syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e7f24354da9f7915bc54
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>

---
v4:
- Resend the same fix with the missing context line restored; the
  previous v4 email contained a malformed hunk and did not apply.

 fs/xfs/scrub/newbt.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/xfs/scrub/newbt.c b/fs/xfs/scrub/newbt.c
index 584076b2a6eed..d7de07296edfa 100644
--- a/fs/xfs/scrub/newbt.c
+++ b/fs/xfs/scrub/newbt.c
@@ -514,12 +514,11 @@ xrep_newbt_free(
 
 junkit:
 	/*
 	 * If we still have reservations attached to @newbt, cleanup must have
-	 * failed and the filesystem is about to go down.  Clean up the incore
-	 * reservations and try to commit to freeing the space we used.
+	 * failed and the filesystem is about to go down.  Clean up the incore
+	 * reservations; transaction teardown cancels any remaining items.
 	 */
 	list_for_each_entry_safe(resv, n, &xnr->resv_list, list) {
-		xfs_alloc_commit_autoreap(sc->tp, &resv->autoreap);
 		list_del(&resv->list);
 		xfs_perag_put(resv->pag);
 		kfree(resv);
-- 
2.43.0
