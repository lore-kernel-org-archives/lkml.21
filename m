Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987536;
	b=qfeqWd0W2ad8PA4ZHUvDwvaC743s5ZOzCsU7JdIdcgt51qPka/sM6g9qf1D042p7C8+S
	 pN8edut8leQstYUZwqC1hauxJxEAkDj+Cm+HpmrrAYrQOOz3peIPPRDhxX2tG1NxWmcGg
	 mtB8WonoDnxaiHPsy4a8Ma2DE8k+R2zTsFbqqUcFwjgruidIwTJDnZAbEqvc70jJj8No+
	 0kaeNdSGJIZvbt8r4ZMMOKimhyQvfxYXt1QVSAYMzsLAL45S/oT3qAfD0JDKpyROxBGgQ
	 7QK3Kpzn2/fWxpX3CPZHUtR3nGkQ7FPeuLK+jE8NQVgRENvas7iocRI3sLXcWdB14aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xOGZCClDy49xfunZQ3NFK4J60kKNCm+8jNnlR7N/ONQ=;
	b=cRcP1gWcM4WTGOtmriA3B3Y2eDxnAJWSCGkBl3xC/Dh6wbX3vta3gHodQJ26rha5Wqho
	 paJV7782ZCvrTDCbTXnRvp/Fy0NgEHaO3Qicm6xA4Uvn87ObUy0J8NK3oKnjvikQ6+5LU
	 C5QrfKZgYQNpSnqgsabTY1F1kMDn3+Y7UUpHJ0Trx1a4Vseh5zoXXW30prA4F++23F99H
	 8M37ky14XQTpHEjuOcnj/jj53djWJDg/7kpHkBeCXQRswjjZdk07/L9HodAkNVHLnSE6G
	 XTdBGaWQYEsWzTw7EFrLVm6HlManMhoG5oYMHg2vix4WCT/RGqKpLcdw7oiqmeY1Hxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=lBCKivAM;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2F5606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E2F5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=lBCKivAM
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso2425852eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797987534; x=1798592334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xOGZCClDy49xfunZQ3NFK4J60kKNCm+8jNnlR7N/ONQ=;
        b=lBCKivAMsSJI2wE+g0aOMAnD2YK66tWSZ9u8ZIfehzFQKktWnbSQm/LFgj6/8UX1tv
         zMXmT6grQxuIEo+KbPddUUSUOptcxBm4izupe/QgFXmr1RpMxbBK0mrPO/wn+ov31hie
         2DUhTHlDfMflLWY0jX0NQ9UhsaSBxqqG7eUtFjp37O0Whv+gd0vxGzJfacK7GQ1ivQLG
         hkGtRQ9PHbgq4KRU8yVRaB1ZU3SQVEClkHgShoymKYst14xthdYlU3KsFLb81CGc1Q7u
         yMw4ClGQKUfhIECqAP/2TZndEpLfWcWKAWZjNENoQLZarzt/KXm90d7DboovFf4GFU8C
         7S5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987534; x=1798592334;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOGZCClDy49xfunZQ3NFK4J60kKNCm+8jNnlR7N/ONQ=;
        b=TaG/2857g8z5JnT/qgY9B90JAQgkNsz2KeXE7OheRasdbcswtOC0VZ7a4LloHGt9yp
         pieyEiZ81k+5O5zNqth6bmyNEOdRWU56IpKErfzvTiDsNYwYrtaUxB1BC9mvGBnN1G7y
         YF+RXTOicUeUe96AwM+9OvwTDzpNZfvnvIRplMnUNDhRR6X62ZYufLHBsfxMle0gr4Tc
         5Y+2WgorUGkW1Uu069I9AK1kS5SQFoLWstEghvKzm4v/QmDpFN5eGrPkxXIJQbE616qK
         TW0SjEUonEgTeW1WKkY/tBZjwA4Ww6dOBFQyctSsWWVP8XRsK4Rtyvz3zXxei1QLKPbf
         z3HQ==
X-Forwarded-Encrypted: i=1; AL+hErHjudMjSFXPJvT67GzOjBsKh/az2bR6s+UId8CYaa4DIufHWesZ1nyjsXPKuJ5+jpnvk7aQ1AkB1/TbRGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqUav9MHMauhrnRXd0CsaeNAwSwkHMBA7lv8TLrLBoXmh62Vf5
	dj1H5Ef3QHtc5B9r3veI041cwr/rh5pkL6B6HXLEJgb4/knL7x+lMWA/9CronPyJbw==
X-Gm-Gg: AZFdTZe0KzJ1WMwe8qn+eajm+8louc+cTvNwAcAe6TNZwIYf7gbEN9Z0pDwSHPj3eNA
	X8FD4S+/ng+wRvxBPLusQMpnq9FhdTFqIsbT8sAnIu0w5yO3iJyYh0BLOnYY6j6UjlvLIXx08lm
	woOkmSd3LbJLvRMoYoMhOV3Xccqk7FpNWIeMeD/bFej3Cs6Z1sidBb5J9tjgyheW9UQ7i2sB+An
	wBaiak/yftby6oJEnN69yWzL/9wKux6Od+PyKQviUKWPpAHn8SXKlHwER3q6jweMmPsrnoF3XJh
	OVA+GWPSoSxPXyt78bXZsVWchsSGUoQFXEr6JZ6n/2jlHZqfBtWwYsFzR8sGUtBOCdoIP1mzxgM
	dZH02KpFAhzSG8heHnrMzhQnsplebFADmE/NBD/WvvOXO1ZJ6a+0iFW1gn8VsOpmMT8tSHVV5+v
	wbfYDxyudEOhr3BCy/qUMecDHWw2mSgiS9FazaAEoQziwrdsfT3Teq8v6/zEdW+1uoQEr2OHbaf
	eag99OrjeWW168RDzmSPGbxajoyft+7wES1OzAjjN2AMMq54pyLrLCEnzwMPUIvOkeNtD9Mjn/U
	EL7GKeae1xBdm1safDU1eMj09x5MgnxXC4KEgs/XDJzCZMF01X1Fyi+3MSwG6llRz2+yRmBWcV6
	odGd89N3/CwQ=
X-Received: by 2002:a05:7300:f692:b0:38a:ac63:84a with SMTP id 5a478bee46e88-38b27881c71mr5300228eec.30.1797987534407;
        Tue, 22 Dec 2026 16:58:54 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm5279590eec.0.2026.12.22.16.58.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:58:54 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+a87f9952fe94a8d8@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH] ocfs2: bound namelen in dlm_master_requery_handler
Date: Tue, 22 Dec 2026 17:58:51 -0700
Message-ID: <20261223005851.2879646-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

dlm_master_requery_handler() reads req->namelen, a u8 that comes straight
off the wire, and uses it as a length over req->name[], which is
O2NM_MAX_NAME_LEN (64) bytes:

	hash = dlm_lockid_hash(req->name, req->namelen);
	res = __dlm_lookup_lockres(dlm, req->name, req->namelen, hash);

Nothing bounds it first, so a node in the domain can set namelen to 255 and
make the receiver read 191 bytes past the end of the array.  req->name sits
at offset 32 of the o2net receive page, a whole alloc_page(), so the read
stays inside the allocation and trips neither a fault nor KASAN.

The protocol maximum is DLM_LOCKID_NAME_MAX, and dlm_do_master_requery()
only ever sends res->lockname.len, which cannot exceed it, so conforming
requery traffic is unaffected.  Reject an oversized name, as the other
o2dlm receive handlers already do; this one is the exception.

Return DLM_LOCK_RES_OWNER_UNKNOWN rather than an error: it is the reply
the handler already gives for a name it does not know, and
dlm_do_master_requery() does BUG_ON(status < 0) on anything other than
-ENOMEM, so returning an error would panic the sender.

Cc: stable@vger.kernel.org
Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Reported-by: co+a87f9952fe94a8d8@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 fs/ocfs2/dlm/dlmrecovery.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ocfs2/dlm/dlmrecovery.c b/fs/ocfs2/dlm/dlmrecovery.c
index 7d519e31fcf1..62537172206c 100644
--- a/fs/ocfs2/dlm/dlmrecovery.c
+++ b/fs/ocfs2/dlm/dlmrecovery.c
@@ -1718,6 +1718,13 @@ int dlm_master_requery_handler(struct o2net_msg *msg, u32 len, void *data,
 		return master;
 	}
 
+	if (req->namelen > DLM_LOCKID_NAME_MAX) {
+		mlog(ML_ERROR, "%s: invalid name length %u in master requery\n",
+		     dlm->name, req->namelen);
+		dlm_put(dlm);
+		return master;
+	}
+
 	hash = dlm_lockid_hash(req->name, req->namelen);
 
 	spin_lock(&dlm->spinlock);
-- 
2.43.0

