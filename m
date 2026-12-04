Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406231;
	b=CsseBS9wjKXxq390jYcATJ26Zkrpx9y//1B46NlJt5JH2uPeUrF73vAfWr0414nAWf8e
	 oCRuD5Eo9DWnQV4y/EsCH5K07Kg9CNhip1OvQ8FYgzVZDQKITQZfLc3hIJ/3kVX8urXRr
	 SiC1nqrboExX2A0tXwjcA/RtDZ7gxB1yR9ZWaOwtkbdcFE+GikZQ6JxuGAj0gp1y8Dvpk
	 x/kHZrfpWlt7ZuW8F5jFNLEyWXsVzPQFV9lBHyxJRMj5kDdWFvHZSOHdVic80d0n9pXxN
	 zlmYMwfJ+dCxsw4zJ7KGGqVSy3FJ0neTNDhNtJv0tUnAje1jvwyrdcTG3ekoi0ulHIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2Dt+JvIAjJ400kOyTt9yGcust6mVoXe9Gbv/Khd6dI4=;
	b=CjvLhnsuXS8bKukUpd3TbmEbGpE5n7WtdOrPj2Iver7wkXLE26fJiRNtSuuDItbkP4eu
	 CNO22M1mV1XHUR8/uzpMvlTOK0Zn8CQ80mc6LXcLafHFxcjNrN4nznhwJB90NCjy8IyFd
	 e11ct0WgKJDN0f808616Mxw71MBympQulnCgDJcvQPCy2MY8qydc1AVXF6vI7uLd8GeXg
	 Yrekj/fIL0x0Dy/VVRdKXmTiguvzwvMmIjcaG7T/X0xAj4pvf/soNLu98vDY239dh6agk
	 SEcXgJfqooPNTotnqEcrJkRLCk01+WnaDcMXDMynvJE/a3q/i7NhQt/c2opElSXv72w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLposTaA;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D53606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97D53606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLposTaA
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f02f04a426so8943345ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796406230; x=1797011030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Dt+JvIAjJ400kOyTt9yGcust6mVoXe9Gbv/Khd6dI4=;
        b=xLposTaABsQAowcShPR4cDWPJvvXKI/RZID/Nc3V4XNjiVm27zYjI5flUUSKq1wLFE
         Fg8RPJtXBdfqZ9jhDXqVNBMTdC5uzcnRburKgABZTvLFCqhnbQoeWPTn3e+WiWQwTaIW
         m9jQNII9fcYJ64FxpeHbBIt8wwg8NlSC9MUMtZdJoxLymbm+27EF8fgbc24nxuoQKS9U
         aPqJoD56MGI5SdB5NlqJj7ient84qIh2e88BgidTFaMnu2m49eO9nuttV0W+/qShm8nu
         +bCqR+kcse3yqEm0lUGp9eeI/Mvj053T0Lre03NMmuSVQzhMMNbgtPFd4FZrjEspLXGe
         NHjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406230; x=1797011030;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Dt+JvIAjJ400kOyTt9yGcust6mVoXe9Gbv/Khd6dI4=;
        b=opeXFesZ9FGM79e4H0AU+a8dT0yMb5X+S2JeG69VMGQaKoHRFXpoNmj6oCvNoeFtPM
         0bLKOk3XMqwdHIJ66e/7ag+txXZhvzLfkzQxc6Xd3qq1WQ8uODjzrwQMf4+7ntGVwzhL
         iyIyMUo+R9Zh75rvXpbDcOBxVugXuY2r2ltNIzey73qyOg2lOqRAvo2qQ5sot3iIkYGp
         XAzqM1se6oH/HNO+UR7TM4Wv6o+rJHeDIciwa2udBt/1HAeP5fXDH5Uu4U2otPPg3RR7
         HlxBsgbp0d4w+KI+0kYeoNthOFr0l+NqGoGVHPRMykHmohaKHFsXMFFPP8zkU9wyeHk6
         CGTQ==
X-Gm-Message-State: AB4q+uHhT2DQRiw9clEEmOuiDF0YDwIOVUerO7ah5ZeijVA5ct+Ds7HB
	OnovqffF/tl4VYIajUeGnld8QIaMiarHUm5zIxAEpxBtwSoGU2p0imyw
X-Gm-Gg: AZFdTZfsw0rUZVp6gdxKFvE1NkJPiKa2Zo8Bb5DGpZ7E3SEgsY4pU+DDILrRnkCxNr+
	fJgn+6EE9dKpqJ98JTSIYfaxQVtQzc0LelrX8vBaw+zZPJ7G8nqYZlTGtgYgx34ZpCCUfTjO2hR
	iX2PJxflRUBvbAlIcLqKgAAut5MP1NVNWay9xuEC+Etu5TZKoTy9o0wYUAGIwHpgSKtsQv9mI6b
	eJDaJ+o838mKQ0n0Tqx8yXpYG4lyYTspuhYOkkRIVZuLM3PDxA/UXttzNUGW2jrtWR6e7D63lZM
	babGY8amcyOzPUJtcpl3Wmyft61c5y+1El7yUQuofRUXpVhI92TjfwDGtErYb7j+q1SyjvMvrVH
	L1RgUecX5cpsgfBGPFH32PiZxW1WWqt8J3+1i6vqJ0Woeh2amSn8jaryLiWDvmk1MsbXP/fXRdu
	2DRvbm1QEvORJwky//mcutWRuq6RI3p8QeenSxuN0iRTj7swhorPxugtICzhy5NXimZKZhNyLYS
	vckacRhEUq3YltpJfWx34KDBt0+AYM/B1vFSkShyNb3rrlew9A4JWo3ib6oHMHsf5AsZFjYagJI
	mhm4KdFSLoab/ETTC1jKpkp3gyPC5YLkeKYb+jwyflBqZzSuajkxZzQZGoX13HWN3EMktnHoWNm
	LQMH16STHgk3qbEizFy0OhwgwnpbIQvium5cWpavKp5PAeXsuZeOwkp1xmSfKxGpM
X-Received: by 2002:a17:902:f650:b0:2f0:42b6:eba8 with SMTP id d9443c01a7336-2f1ba16a284mr24136355ad.27.1796406229683;
        Fri, 04 Dec 2026 09:43:49 -0800 (PST)
Received: from localhost.localdomain (2001-b011-7000-3d77-b9b5-b27a-add8-11f0.dynamic-ip6.hinet.net. [2001:b011:7000:3d77:b9b5:b27a:add8:11f0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784ea75sm16522065ad.8.2026.12.04.09.43.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 09:43:49 -0800 (PST)
From: Jyun-An Chen <jun930436@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	Jyun-An Chen <jun930436@gmail.com>
Subject: [PATCH] lib/list_sort: drop stale reference to plug_ctx_cmp()
Date: Sat,  5 Dec 2026 01:43:42 +0800
Message-ID: <20261204174342.78390-1-jun930436@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The kernel-doc of list_sort() names plug_ctx_cmp() in block/blk-mq.c as
an example of a comparison function that returns a boolean.  That
function had already been renamed to plug_rq_cmp() by commit
3110fc79606f ("blk-mq: improve plug list sorting") when the comment was
added in commit 043b3f7b6388 ("lib/list_sort: simplify and remove
MAX_LIST_LENGTH_BITS"), and plug_rq_cmp() was removed along with plug
list sorting in commit df87eb0fce8f ("block: get rid of plug list
sorting").

The multi-word example that follows already shows the boolean style, so
drop the reference instead of pointing at another caller.

Signed-off-by: Jyun-An Chen <jun930436@gmail.com>
---
 lib/list_sort.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/list_sort.c b/lib/list_sort.c
index ff99203f208f..6efec1f25912 100644
--- a/lib/list_sort.c
+++ b/lib/list_sort.c
@@ -108,8 +108,7 @@ static void merge_final(void *priv, list_cmp_func_t cmp, struct list_head *head,
  * This is compatible with two styles of @cmp function:
  * - The traditional style which returns <0 / =0 / >0, or
  * - Returning a boolean 0/1.
- * The latter offers a chance to save a few cycles in the comparison
- * (which is used by e.g. plug_ctx_cmp() in block/blk-mq.c).
+ * The latter offers a chance to save a few cycles in the comparison.
  *
  * A good way to write a multi-word comparison is::
  *

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
