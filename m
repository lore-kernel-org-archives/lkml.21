Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798333441;
	b=BNkH+4u4bvmv8MTp0l77cIQWoyUMKjqmJREQLa3p0uIbhKZs3//nOpaRQpnyk9z9hD4i
	 qt+nhTHDqBMI2kbWubCi6P3nFgQLa+jwf6SIMcNs0KJir8JNgHYeK9Y4ZHQw1oNLy8zKt
	 CnrsrYJFY2o+rPME3XTtSCXeULK36C3DPvZtoajwFdybP4eeAnzFUVaxCWJwoL8/ndRtc
	 yx39T+C2C/FsdhTSrt4IIqV5KB+8NthItxT4TJtFw3C1ccWPdSGIe6iTNTqobEP2pSbUK
	 UFPLTpzNy82ZAjrbny0ZE6oXuWKOvwH/owbSXY6ZV2p4dpvkaca4Wkuv0yCyEuPSoTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798333441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nZBRyKVccit2otvXapsLfFv5i6RnmRP3IrNstYkMKTo=;
	b=Bju/nEVFzFC3QkvX8A2rCgo/kipHmIdcYg7sDmV1wqhZrnwKJhF6+fAFcWUKSnaO7LcV
	 ILFqGfPReoROef7c5CqH0a/SvjCzgLbhmRhHL2BWCossEqqavLU3twjT9S9Qy2aUEE7q5
	 JDXva9BMGQOuNkrcWHCYyZk9z8G6+P6OPJWaoU/2+8DgJOniBS3ZgkVr9l30jJPNJC4SH
	 2ov2JBMIuU1WhkRQB5lSN6c7Bgoku8/7vqQ2S/ujtFE8mbP9bdKE9YrJ99ZIZ8pRu8dCH
	 bKHm5D6mgNST5bM2OK0ywVSxbf5Pu0PyQ0dZRpovWYW36/lMMJwT0NRuIq2h5oCX0/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iErHcvhP;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C269606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C269606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iErHcvhP
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6108322c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798333440; x=1798938240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nZBRyKVccit2otvXapsLfFv5i6RnmRP3IrNstYkMKTo=;
        b=iErHcvhPM4SubrH+1lr1d2y8j1bipXDkGNr6N+2m3NaGgOR/sOS86R0KFdAnvGeYY5
         TqdhD81WS2likCdHClx4BZ2dSZnhAvat6AO392spUZZSzF9iQH3JWJRwPzb5ZHyz+QuS
         gO6b5MCI+mY89a7M7XV5gHeeTK74HDTAOBwksIHhzUL1IrcKWRaV2ggzfIdl46LoMfYX
         mdB+6qhEhLxz13CRHvyBMp7FXSsYk+QBu7R4RflSGytiviegR35MR3y+QmbzztWx0l5h
         65zkhLyUpHqcFhWl4wI/BDOxPDEL4g4ZovvZQdXBPto6uQN/69iC0eIXaE9kMtr+HS3a
         SgmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798333440; x=1798938240;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nZBRyKVccit2otvXapsLfFv5i6RnmRP3IrNstYkMKTo=;
        b=lhHXfkkU7KR/0Llks5ep5nwe+WH871b2omxbpA4zZ67fKxB/uZ2LLS20WH/bk46SMl
         H9PH9+REE797w2VHgYingj+RmrKu/lh5fy+BOZi5/V+qgvxzHJFDh2Owv66r8k8wr0uP
         2qi7GT07HsKcWBbf7rzQPSovvnWRnNCjTBMlKyAA+Z6he8vXoy8XB8ehHEu1Wm8b4Gih
         rL03z7jTLneo3GJcu1XMyFNgfl/JZNPeRs33s6ExGNiIzYxJRV1WKm3gg+WjU9uhpOYL
         AZT1Di2Ml7KQPl/D54huGHQ8azCAHeWDBa5Bho2OOGLhj8HdSMnv1OtS5IhlakVZMIYm
         fSQA==
X-Forwarded-Encrypted: i=1; AL+hErFz/UYub8MdpsY/OiiY7a5B+iA9Vhx3RQBQCMKkJEWcRf3VN/6w9zu7VVNstGLB41N/s//j22zeaqr4b04=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP0hsYyIFtB2qBHFNQZLePpDrJ80Ldzb68f3KuTf9OoAPqf3NM
	bCxJ/H7YjYXQoupT9L66yAYCscXuLAJX1DNeGxsx35sQoORyEN2CjNrZ
X-Gm-Gg: AZFdTZf89perSh6WFkkDdQgzx5rumR7xwanuoimooj53MEhPG6x6BOP6eQRRFBCTAuz
	MZcXih6nyuEubs81d+TbpgmSH6c38eipxxEmihoXzdcrKQd0wtaXjJOLryyfARA4A0i0WUD3orv
	23xfcM84lYEkLlYpkcz/ggN+4WHlKbBQ0C9PvULN9xS9qDMIw0pB9wSGecw2mBsp3MDLY4ci8y4
	vAc6+eSCHDSKFRbLBrIhwRZ6Gf4EsXP4RWLb30y5fqgmhB4zkeSWFBUtcmpZPeSPG2UqOG8rHpw
	XHvAJW6ZBH29nsetatuLr9FXhNiRK7hSfEyAJN0dRnhkI8D5A9fRRuYxk2P3Aq+3igk1hXY5PGA
	ivta1Q4paaXjV1GmXg3QlGHNrnnKTf52Jh+XdatqonnPNpZbByhNxX3VEe0dYilXcOtnjUfGrKJ
	Pd1PsPA2WCSNJS7xrog4N9C3Gu+2Dz0wFxXnIoh+7OsCRbHc93vRGS9fYBodhY8rwB0d7y0OCXu
	IlRYIEVJg+kmVnmtAqjHr25MBEP/lY/6foow3LdxL3g46O2TG4iQqG+QZQqKMm+8scdZQBnWoNj
	/g7G9xwz9lMuKommP/yXj/d7OZNWo3QNGbv6hMMBAwem2CnbdCykMe1Z4eLeELk77u6mih9Tf/Y
	032oSb2gEsCwiK4132zt6bIdnwvcjB4MMLLl6
X-Received: by 2002:a05:7023:c9d4:20b0:1b7:fa6e:d8e8 with SMTP id a92af1059eb24-1c9ace2b73amr15066391c88.0.1798333440208;
        Sat, 26 Dec 2026 17:04:00 -0800 (PST)
Received: from MacBookAir.net ([2603:8000:bb00:6468:295c:251:151c:e556])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm77334295c88.8.2026.12.26.17.03.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 17:03:59 -0800 (PST)
From: Mahdi Alizadeh <alizademhdi@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Justin Suess <utilityemal77@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Josh Don <joshdon@google.com>,
	Barret Rhoden <brho@google.com>,
	Hao Luo <haoluo@google.com>,
	Tao Cui <cui.tao@linux.dev>,
	sched-ext@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] tools/sched_ext: scx_flatcg: Document the sync wakeup stall and fix a cgv_node stash error
Date: Sat, 26 Dec 2026 17:03:55 -0800
Message-ID: <20261227010357.231-1-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Hello,

Patch 1 describes the sync wakeup stall in fcg_select_cpu() in a
comment instead of fixing it, following Tejun's reply to the same
change for scx_simple and scx_sdt [1]. Patch 2 frees the stashed
cgv_node on cgroup exit. Since commit a3a81d247651 ("bpf: Cancel
special fields on map value recycle"), flatcg otherwise stops with
"unexpected !NULL cgv_node stash" when a stash element is reused.

Changes in v2:
- 1/2: keep SCX_WAKE_SYNC and add a comment instead of clearing the
  flag. This also keeps the idle prev_cpu fast path of the sync branch
  in scx_select_cpu_dfl(), which v1 dropped without saying so, as the
  Sashiko review pointed out [3]. New subject; the Fixes tag and Tao's
  tags from v1 are dropped, since the patch no longer changes code.
- 2/2: no functional change. The commit message no longer says that the
  fcg_cgroup_init() change covers every reuse of a stash element, and it
  adds a faster reproducer: turning the cpu controller off and on, which
  Tao noted works while flatcg is loaded [2]. A comment in
  try_pick_next_cgroup() describes the race Tao pointed out there, which
  predates this patch. The number of mkdir/rmdir cycles until the error
  is corrected: it varies from run to run. Tao also confirmed that
  reproducer and the fix on v1.

v1: https://lore.kernel.org/r/20261216200145.99303-1-alizademhdi@gmail.com

[1] https://lore.kernel.org/r/623c31de3a0cb08bbb168a2a44009b9a@kernel.org
[2] https://lore.kernel.org/r/6385bf21-cc24-413a-86d5-217580ec8144@linux.dev
[3] https://lore.kernel.org/r/sashiko-outbox-273807@kernel.org

Mahdi Alizadeh (2):
  tools/sched_ext: scx_flatcg: Document the sync wakeup stall
  tools/sched_ext: scx_flatcg: Free the stashed cgv_node on cgroup exit

 tools/sched_ext/scx_flatcg.bpf.c | 44 +++++++++++++++++++++++++++-----
 1 file changed, 37 insertions(+), 7 deletions(-)

base-commit: 94ea9cc2f3c168e53e6eaceeccafd30232a9cb63
