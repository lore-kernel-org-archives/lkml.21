Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268503;
	b=CipaMWcTjNFpz14oHHZEGgU39U5BqclD3I+gxW2BsiOW/ObbGDiSFNKbBVpSnBR9fDqW
	 tqbhijLNuN19hMO9UgnJWIjczxL2XumLtSJPOZZ62T1RHoTqo3prfBtlLze2kAq9aDERa
	 uO1ZVn/CZ4qoMHTd3h3D6WJj1yDJTY04wIwT5fj7CNUsnU5+IvPk7QQPb6HgUjwgFal4D
	 ko4DJuiQQrpZCmbmBV0ou/dnp+/kHYro6EMMbYTMzebSnqB23IvDp/FOBIFP5INYN/DIm
	 hQ2jXkNAqYToY11w7i2Tm1shyEjYP+W94r1MjgNofGVfrDiHEnb4dmItnUW6DoK7l3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Az+/ku0i+NdLTbcAabTDlfPcR/6vtrJfuNC5TqL6znM=;
	b=kVb2/DFsb2OdigKMGDXW8FeBD3TCAYhKTee5NSvFifFk/jPtTQlUfW8uq+u6I59CmQ4o
	 ZeVaGODgtuiBDigszgNwuF0I81I2Nf/snGQRh+yDiSJyFakxFXtv880oOVuo/3oflN9/d
	 mNJ3+YWuN7QeKzvUqqI1LY8TUX/vvgN2fas1yAfLTcKpAsVwTFGumxP/ZBiFfDYnjvJSk
	 7LpQAyhaxFS6IFXSxstjhIb7m5W0woYiLBZtodwCzJlMeE7vfmA8BOue0jfAkS7GKM57k
	 Vn9vE9F3H/jVEZ39JH0pNUkNCPsYU6SxzmpNiZdtYzot/2yfYh5qUKlJw7+BRlQkJVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=method-b.uk;
	spf=pass smtp.mailfrom=method-b.uk;
	dkim=pass header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=Ycru347J;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBE0606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBE0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=method-b.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=method-b.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=Ycru347J
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so36913335e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=method-b.uk; s=google; t=1797268501; x=1797873301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Az+/ku0i+NdLTbcAabTDlfPcR/6vtrJfuNC5TqL6znM=;
        b=Ycru347Ja9eMdURcHLx199r2fY0/xkdoIoAs9iPgOZoZxTnsqo0kNRCwPe87EpabMH
         hQU+P0xkeqQM+NsXz56vJWhCYWvabJpzQstYbqjgIvzUyv2BR2eR3cyd0zTHPyneaIbi
         tyRZVxzKsBpCm4xt101Z1Xih4pMp0V9TzBnTg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268501; x=1797873301;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Az+/ku0i+NdLTbcAabTDlfPcR/6vtrJfuNC5TqL6znM=;
        b=Ea6VtlyAPjD5TfzDFVJTjTMPL6qTj1mrtwlPAKy4JBc+YZ3z3YHExD5IxFBZLb83Sb
         zuAAXIBbDnx2CXzr+PWhgczoXjuXOGEQ9Ojpq9lIR4bjXtuVRB7jqK4CqGMBX4ox0s2N
         ARHoBadTkQY3ZpfZyQs6fMbwnQFDPIGKwPwhxHRJad9H0NeBHy4fMpMecQ0RknuqgRIz
         teJEZVsb4nqtaIiEqwh5MTR/Vqqd2wghnn1nWE7KGNCjeV92Cx4Hus1wZOH5DshMTZ7M
         dHwry7y+mi38b2ZjyFNnTUv/6WKxjEhuin2NLsPFytuR40n83DvGBUCOw2r/u53MDvGl
         zwSQ==
X-Forwarded-Encrypted: i=1; AL+hErGA49rrGLtZzEUsC1rOEcHyocfqeG1+Vi9NgDSP8TffwO5G8OHwxChpkQ2FPBcUJNTsD5G7Oj/a/GsmAu4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vOSKkSxdEmyb57rzwkZ3EGBNCS/u0nfMOPejj4FB792NbWogS
	SN0T69XteTu/35qWaE9XS94CRDb/RxXdic3vOjKg/E+yhFeG4+bdXxiMCJe8Wn5WAUg=
X-Gm-Gg: AZFdTZfBQOwo9GYjs5T2WUmDp+OydS7IjM4mN1pKZB9BwAq3oHcitfsG7v7/SG+Q3it
	9ybMfUVs1wnl0uTf4sfklm9bq1wfti0baAjM6xjlsyQdras2ogR1DxOLHXWjrZNDB84OjSEtVtu
	WGyfEHeGTotk0qRpOHBsUfzSifbVkiW101fcpuG0NzHbse0JnE9uNGN6V8QaoxMZvVST8Q4l1So
	KuW4DqevyY7tlnyOzuk71OvGFzCIlVSTVzHulrw38SvsWHc9oDNKlOFvC4DtrFgGMNzxJStlkM5
	J4h1gyqDRq5XuN/KkIPVXTpGOobOH8Me3JgmkbyI/kRtlLB+AKyk4PqLn89nf4+qErEQnjyqDPi
	CPiaTPe1/Not+n2BNTv6D6SovLOI3M46qp5TRfG+jiDkA6AJrqvNWbh6JvS59iF0PwVZyptDoVY
	rxAgeTwLs7USQgM3WXSqIxOa/SCQvKuorMpsCCeh9dNqivT0SrqIuqy/6IbCllqVWEUoiNJAzX8
	l5ClF57DAwYWA8f7nYljW9dkM+ybt4JTop4I1xntoJCjbgWPcPkW4T/cD7Zkho/9naaKUDxUM8a
	b6Nb+JzcdYjsSL16yg/H8VBc1siD/BSV6dKrY0b/3hIUhQAIifmmJSPQqS8oRLILT4FE+ql/Otn
	0z6lsNxAMj7G0orBNThoXcidPQDYuTLpw0IXxeXrrITUtnug=
X-Received: by 2002:a05:600c:350c:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bc368cb0f6mr127122115e9.34.1797268501456;
        Mon, 14 Dec 2026 09:15:01 -0800 (PST)
Received: from mbl-desktop5.home ([193.9.15.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd87fca15csm19546785e9.4.2026.12.14.09.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:15:00 -0800 (PST)
From: Michael Mulqueen <mike@method-b.uk>
To: Dominique Martinet <asmadeus@codewreck.org>,
	Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	David Howells <dhowells@redhat.com>,
	Pierre Barre <pierre@barre.sh>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	v9fs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev,
	Michael Mulqueen <mike@method-b.uk>
Subject: [PATCH 0/3] 9p: fix i_size corruption with cached mounts
Date: Mon, 14 Dec 2026 17:14:23 +0000
Message-ID: <20261214171426.1490134-1-mike@method-b.uk>
X-Mailer: git-send-email 2.53.0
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

These are the patches Dominique requested [1], for the cache=mmap data
corruption Pierre reported [2]: a stat racing with appends can leave
NUL bytes in the file on the server.

Patch 1 is Pierre's v2 patch.
Patch 2 is David's sketch rebased.
Patch 3 is my fix for a NULL deref that patch 2 introduces.

Patch 1 on its own fixes the corruption reproducer I posted in November
[3] and my hang reproducer [4] runs to completion on it in 31s where
unpatched v7.4-rc6 gets stuck.  The hang is a separate facet of the bug,
bisected to 9546ac78b232.

With patch 2 applied the corruption is still fixed, but the hang is
reintroduced. Patch 3 is required for the changes in patch 2 to be usable.

Tested on v7.4-rc6 and v7.3.8 in a VM against diod over TCP.

[1] https://lore.kernel.org/v9fs/axhzQFYqapjVVEUZ@codewreck.org/
[2] https://lore.kernel.org/v9fs/aea6cd1d-ff2b-4288-8196-edfdfd1539f6@app.fastmail.com/
[3] https://lore.kernel.org/v9fs/e2c960ca-7b29-45e1-b650-849fc357f8b0@method-b.uk/
[4] https://lore.kernel.org/v9fs/9adf8bde-1dfd-4b5a-9120-2c1efc5ac3ff@method-b.uk/


David Howells (1):
  9p: fix data corruption with writeback caching during concurrent stat

Michael Mulqueen (1):
  9p: fix NULL deref in v9fs_vfs_getattr_dotl()

Pierre Barre (1):
  9p: fix i_size update race in getattr with writeback caching

 fs/9p/v9fs.h           |   5 +-
 fs/9p/v9fs_vfs.h       |   3 +-
 fs/9p/vfs_addr.c       |   1 +
 fs/9p/vfs_dentry.c     |   4 +-
 fs/9p/vfs_inode.c      |  87 +++++++++++++++++++++++----------
 fs/9p/vfs_inode_dotl.c | 106 ++++++++++++++++++++++++++++++-----------
 6 files changed, 146 insertions(+), 60 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

