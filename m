Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974648;
	b=rkHmTEZjzRTP6T75kAJJ/8aDYRMmKKzm0QhFlJsGqXLOg1QH9S+Ehx+a2hxHcjstP3lN
	 Cp8xSOR+a3O2pKEZ64mxPDyIOjUQmM9jmTL1NHXmh+aEaR31BKwnMHhbM5gSghjA7hog0
	 7Gp9YSH4bJ3qM0JCN8IWxLD1TOLJSkQC0PyhkHAtp8IpbozINHBFiLPySBmXl19JIivxG
	 JMvM0UCDp2ZqxCleIvgPqHxDE7xtm1Pwf+Xb3xUJ4ZEH6fSJJPpvrT1VLxF3PnfieV9KB
	 tuctOlut2EBUhB/DB2Gd4Ftv3B0reFILXsCCH6x44SpXUL0Xcuc839+eaFvIlnIhgyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Uy7L9gU7KkPLPLhclG0WxSBdZi3FsaDGGURDexWFYzA=;
	b=VEeMZY0ZLKK46YHbMnILjZyytYeInGt+FoTuPbOrVRLzocEOAZxORbd2mOpUHvlcya7j
	 WOh9DT6d5GfLbI+VZArsvfSvjhC11eWtDAOzxbPPv72MmfgPCU7kAuX71L4l60HiTLUJZ
	 gZ1plCbAMlVrmlrEiVdfCNKJrbS4BE4xLaj/kiC6cbs74f5hZNIP9VLlcteN+KCS9Us5V
	 yBFg55JENSGpV4nhvAMX6/xzBgdJailgoymSevhF7V0jVuSxZUUjKAtE2rs/4H0Tf+Vtj
	 i8wXr5y8WXrSBoMQpSz0yiIGu+ml+JaEi2Zp0PBZqwfd6S//TAZ6nhSpZ2I1uOidrFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=cCk87owu;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E471D606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E471D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=cCk87owu
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so1810270eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1795974647; x=1796579447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uy7L9gU7KkPLPLhclG0WxSBdZi3FsaDGGURDexWFYzA=;
        b=cCk87owuH4aDYPth0Glp47ENCz26z69154c7y2p6YpjxBNnEyKY7zNHW7hLhbdXXs3
         VcCwyTo7gq+3T90M9WOSPg987I985q1E4sM6i+lWLvm9AghAAwVIqnaRipLKA5GwNyfX
         eQGdE2VTKG1eEDFp3tNSnwqBIMj4ub2ne/LMs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795974647; x=1796579447;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uy7L9gU7KkPLPLhclG0WxSBdZi3FsaDGGURDexWFYzA=;
        b=gFaKSQSnHBRHNQu9jX4eyyB0x16IooRIr7JiCbeZwjhP6jKZJ1nMu3K8kS+/XxMyOO
         7KqbpiNN6hU+hVrFj9IwwO2tFldn3oyBM+LsHBeEUaHE1R01XXLJFePvo1wSF6U5SDRH
         orRP1VbvxFYMXE9xzIW6lftaN+EZ8qvIzCXeY7h0AfwP/s4NJnDoU6cFaSWiyzOj045S
         rQ5fPddhAumPSbiob8mcBi/54oj2cw4GJq740PzKO6x8Pt3d+vmZSVtmkkSeIZELVkjN
         tZ6wStcr1l1aau+iqXlfrJpZSa7PaGK+c5Jl1/QzyET2AlHjwdgehredcMWhV2AUsaDf
         L4Jw==
X-Forwarded-Encrypted: i=1; AL+hErFDCH/fvv7iVHnVbwHYwrKhHo6JjwGXc+5WYIFOZT3Z/Lxq1al4AkzPQ1Ilc8F2Hs+xe13o3b7ofxMFl8o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zP+41FH73KQWUCG4RHupWc5VMv2L0Ab84XvCuLNWw1bXjyWKf
	QPvnvbV/Z/jp4FgYvxa35pDQ2FbHx7UuXzC4p8zVJISN6Qibp5L1GewyxoIJ+SO0FUI=
X-Gm-Gg: AZFdTZe1wHVEkdbWGArANRs9jU0iUdFGlSvSS2hFXRrMgc6h3cWvDFZactw7whwaJU7
	jpg4Qv3An6WlAZEwtuq/efJJPmcDkd2lPe2TWQz85lXO/tJ3XUuyTmgazhod1JseW5UR5OKYJjj
	517MP/EJBphEb/RrnJOY5V+UmU63MU04OxLMLv8TduX7mmelfDrwPaPxqEaksUN6a5Nxo1pJF0Y
	AW4su1XV+UwaPK0aPZ0PJhKhOJM8c/s8uDib+TIcUlxScYj0kLvhRI8Lisf/LO967OBHjnEzECD
	3MM5HSDZNEvwB9aL+wzIHHw4afIoRGu4KZ9s9CCl3cqErii7ckdJjIDjjqnab0o8wlPchNt+34Q
	6dUKbUsbX8NnkTpyNPquS+IbxqgiU1e1epMtTeO1j7Svmvkpht54v4ASNVLPBND0U39rQdZSvjs
	L4vIoOA9952Cjey/GxHzHMP1FSl8AXuvVh8vn6SWtVD1GsEusELzZp9bBdneU3Q+yFLJfh037Kf
	qST31elFxEOxnZa9s+regYRMk5x84NtOs5JBYdi/2ldarsNw5/+SyU9R46q+l5Rg3I1GJBjwLrY
	uFGecNrHnr+U61UOU7Fcb0mQJHhejEzzPo3HgGD53WmCS0DUQfKklcwJplEkq1v0WfX5GbVTGrZ
	G9OrJx9Ltuuhj7X7SDsbKhDoe9WslnHuYSa5Xn5SFuoM6wIWKzRlXVvvRER4IgUgZ
X-Received: by 2002:a05:7300:c695:b0:37f:73f9:aee7 with SMTP id 5a478bee46e88-3856c9a6408mr32783988eec.5.1795974646905;
        Sun, 29 Nov 2026 09:50:46 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm35681030eec.2.2026.11.29.09.50.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:50:46 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	linux-nfs@vger.kernel.org
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH v2 0/3] SUNRPC: do not touch a transport after publishing it
Date: Sun, 29 Nov 2026 23:20:38 +0530
Message-Id: <20261129175041.1907678-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

Chuck, thanks for the review.  v1 was one patch; this is the three you
asked for.

Patch 1 is the svc_addsock() fix from v1, with the Fixes: tag corrected
to b41b66d63c73, the paragraph about ed2849d3ecfa dropped, and the
comment cut to one line.

Patch 2 moves the svc_xprt_local_port() call in _svc_xprt_create() ahead
of svc_add_new_perm_xprt().  I left Cc: stable off that one, since I have
no reproducer for it - happy to add it if you would rather have it.

Patch 3 makes svc_addsock() refuse a stream socket that is not
listening, no Fixes: tag.

Patches 2 and 3 carry your Suggested-by:, since they are your
suggestions; patch 1 does not, as it predates your review.

v1: https://lore.kernel.org/linux-nfs/20261128102940.733689-1-piyus@iiitd.ac.in/

One thing about the ordering, from reading the two together: patch 3
closes the only route I can demonstrate for patch 1.  svc_udp_init()
never sets XPT_CLOSE, so the immediate delete needs a TCP socket that is
not listening - which is exactly what patch 3 rejects.  So the
reproducer has to run against patch 1 alone; with 3 applied it gets
-EINVAL and never reaches svc_addsock()'s tail.

Patch 1 still wants Cc: stable on its own, since patch 3 has no Fixes:
tag and may not travel with it.  Patches 2 and 3 are by inspection; both
changed files build clean.

Piyus Kedia (3):
  SUNRPC: name a listener socket before publishing its transport
  SUNRPC: read a new listener's port before publishing its transport
  SUNRPC: refuse a stream socket that is not listening

 net/sunrpc/svc_xprt.c | 3 ++-
 net/sunrpc/svcsock.c  | 8 +++++++-
 2 files changed, 9 insertions(+), 2 deletions(-)


base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
