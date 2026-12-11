Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993300;
	b=VyOoPs9Oz/Qdwl6z9k1wSsufb9IZVTq5SPJZx6/kSFfRcN/58pUQfFBgewa7mRHVyVjv
	 n9AaDWMWKPG9ofGlx6hvDNpKmvYc2+Si6zPAxn4WbsbPY9M1ggCdfl0IkHi/67iSnhJxK
	 Rq2YcKpiOOqDAjmT/gRwHBGP9MedTU9SjBjK63nRL6xYFlnJmIpyEag5/Fbk8tg/F+hgi
	 yMthdj8+N8IH2sFfGkEhiGX9uyGmUjDsBMyhD1OURBPslGEE2puXnZwSMwb3R18XBYDl6
	 VqZWiqEd1i/vJGEfi/jjjpcPVJx+rxXLXwvXrvyBeS188Grs4YDcup0sy2v1EJZmDZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bRx8U4NQvYwEOXsWTrjuz2lchMHU7OGY8D0Sbh/D0LE=;
	b=ZbbyI2+pkNpz3VG5ZpLBBe5dt10ivm/zXx4Ia39QUn2fYhZmS5+8WCOa3WeEuqw/vgBq
	 vHArp3lDit449vlyYW6D0rNUHLGI6zIvKAw7qaDwyaT8MmcOguL/qikSgCLClL2qT7lKD
	 arTTRYL02b6FbIKaZdRXldP5dO/blmrmH2KxHS0L1PeGIyk+XIfMZ+4tGGs3VeEhGTdUy
	 0PrwghKxRCDD6+WvE4Y/6fW7z/yE5k4GJS3ixQZ90bEpHqzg4DP68yce5UVUN1Y39o/nM
	 xKWumWhfcJR3REb9MCYt1I2qwjd17YTjgV7VR/EIQx73AQRVS4u7IgnDHGHTmYCluEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbuekjDu;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8104606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8104606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbuekjDu
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso522298a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993298; x=1797598098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bRx8U4NQvYwEOXsWTrjuz2lchMHU7OGY8D0Sbh/D0LE=;
        b=rbuekjDu8+kSThBsvSOM/+kce52xz9HkZ1Xb9d37yiYsUMMUMcQVFqUmRkVVx/ZKjL
         BWD+HrpByDTvYtghfjsEHX/iDi1ZlVTASj/Jsu5hsTfmurpak8g96cPNEPAqwDvPsO2k
         wLo+CtVHz8GPG+dLiYIeV/ffJ0Ck2h6aYOl9//z0fZH7BWqhW9P9c20Vw0R6boQed6NM
         albrFGEsrAgFvwUq8+RLbJ4xE5+lIeA0YsEbA1zTxQIOFRuXNH9tLi8TN3cwu7HRA2rM
         ODmc59FlTr2DPcjHLto6D6o2A9RIOw4By4dQiJ8Y8z5AxYHL6eUOj0sMtOun3vuzKMkl
         3jNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993298; x=1797598098;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRx8U4NQvYwEOXsWTrjuz2lchMHU7OGY8D0Sbh/D0LE=;
        b=1YAVrDDc/XfgegGnekOjUEY+7fRUNtOmCmy9IBwWxtNykUtDHh84CVsoYXpYIamAwQ
         dFX8/jpf7HEYiJTJaRUNdMAAQCcOirn+5J+K71LbeZvI8GnHIrnDouGBykJrF3vNUl6n
         7uPPTx0ChfOuDIOUBjnN2X4O39ryn8Ou25/Fp0ufoC0iDJco3ntVZVAbzVOjcYpEUzMD
         xwfcVnjICpUNruztHxA4QjDE+seWWnX4EjlUTZRiHDmFVxIT5lbj2967fk+LEd7Ufag5
         Fukx3vStvUkpRccPRREHgsuadmNEvrRik/iAx0s/jT0VvmOlTXQ+lVMlXzRn3o3IQppS
         kkwQ==
X-Forwarded-Encrypted: i=1; AL+hErHWamq3Gxeawyw4Uu2ypFAnH5hntDq10gLMhVrmw2qEmslLf4UXX0wiuqo4rQfYzJoETTgmUD09iXmHRyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq/P+2Ua8p+lzm7IggpHPpGHr2qAJqI117l8VRJf7fwH+C4ot+
	iZxjDPz8+TE1RhuXm/xqzyLsTawNuvE1TTLF+yibBDGkBtWHq6FgMczt
X-Gm-Gg: AZFdTZdyUBxipm8Rq5fnpaS66lGsBx4521y21ORvWT7Kr4i6GQLO7twiyTjJpfUjKmB
	jJ9wnrdXmdtwIUnfjvho0iTbx9nEFwCQJcykIw0yIphPxokMC1SCvJ1TMzoSJjwn0c+jux7eKFB
	ox2NoNKOo3w7c3SfnyoJQNkW9hOMjKxWE2vg76CHJfMHfjNIpaNnTgH8y34HCjoUpLDRsJmt624
	4PCCBHWdTZf6JlzGNtx7zDNQEygdYNhy6EIDIzGFfUHehZF28gRGBQtv+LMdFDWsw5MX448qCSB
	ZbKwtKcAvKEGOenThb+bAYdZyeiHfXM5kftNMqlRJ5tNypJ8msLifJbwnyHnXB03rzRAqASr8E9
	tL/YzTbJ7FKGhZ0FqaaNQ8kCxnkGkbNmzMPv945O6XFymVM0WWWCfvktgMWclwS9TSQUHRtOrGQ
	B079glFExh8wcxFgx0r5+tDbWww6e3c6L2gE+lryGjecQyaiX4zJdFrWdib7WY88ibfUrIg9JPg
	XydU3rYxg9AN3cLaGe+nte0IpVbx5noGFSWoK/ioj7naXDU4r8SSzb78gsPafIw1hlx7z50d4N8
	QIkpFViyToE0MFSqpZj24no5L8R1DyUDsoEBJLibtcA=
X-Received: by 2002:a17:90b:5291:b0:3b5:348b:9322 with SMTP id 98e67ed59e1d1-3b8ba836af3mr2346714a91.30.1796993297872;
        Fri, 11 Dec 2026 04:48:17 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e8be0859casm551981b3a.27.2026.12.11.04.48.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:48:17 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Cc: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-kernel@vger.kernel.org,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v2 0/2] f2fs: don't drop a failed symlink rollback
Date: Fri, 11 Dec 2026 12:48:11 +0000
Message-Id: <20261211124813.719943-1-yifeichu24@gmail.com>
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

Two error paths in fs/f2fs/namei.c lose the result of the operation they
depend on, both while a symlink is being created and its name has to be
taken back:

 1/2 f2fs_unlink() returns 0 when f2fs_find_entry() finds nothing, because
      @err still holds the result of f2fs_dquot_initialize().  A 0 there
      cannot be told apart from a successful removal, and the rollback in
      f2fs_symlink() needs exactly that distinction.

 2/2 f2fs_symlink() discards the return value of that rollback.  When the
      rollback fails (cp_error, quota, orphan slots), the entry may stay
      behind pointing at an inode with no symlink body, and the caller is
      told nothing about it.

Observed on 7.2.4 with the in-tree fault injection points FAULT_PAGE_GET
and FAULT_ORPHAN: symlink(2) failed with -ENOMEM, the entry was still
present after a remount, and readlink(2) on it failed.

v2: the third patch of v1 (report a failed sync in f2fs_unlink()) is
dropped.  It changes no behaviour -- the entry is gone by then, and
->unlink() must not fail or vfs_unlink() skips the dcache and mount
cleanup -- and whether the other IS_DIRSYNC call sites should report the
same way needs a separate decision.  The two remaining patches are
unchanged.

base-commit: 6779b50faa562e6cca1aa6a4649a4d764c6c7e28

Yifei Chu (2):
  f2fs: return an error when the entry to unlink is not found
  f2fs: don't hide a failed symlink rollback

 fs/f2fs/namei.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

