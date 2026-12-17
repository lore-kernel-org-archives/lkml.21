Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506671;
	b=fWrzV+iSP2+zfXLb0yKeRSEaUs5ghNlXVJM8eDdYBTkEmXm8RyDiIic2QL3xZn1vBvVw
	 J9CiUtG4yWsK+V0LmTcgiN5oa1UaQV6kcJplbHl+wjnWBf1RKU6eGM+CLrpXdKfstaxwr
	 UDMGeiKRx4+07UZRDPHiVt821IHw/ZIrYdgaYuQl2cX+crz8iawUXIgHk/M1nB63jlmd9
	 61WKtzriEBqxsp8lV+e6sfT6mpqizjiOwW+kx8npUkBbv/EeiEwZ3kYOCe8EGr6AUVwdu
	 hNjuXJgHSBiddAnNj9Y+iK+CUUw2m1W0V7LRD+nOjCyFfrGjhKm4vmt9hG2BmkgS1Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506671;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qqj8CecuULvGjJ0SoQUuqETE9RiLvjn1ubQb9qu+Il8=;
	b=SJjvPWF/dLCQaFTAPS6WX90ysqLMh1zNcn3lRVwBX7J0CI4SFVQceorkhE8kKejY7Yk9
	 ajFCkWdkFqJkOitxmnXoxOlZGnwd3iSw+tLzxjJIA19xuYxXg7117UJX8T+Uoy1003ilU
	 8tKhYO4wBmrrByOeNy1r/sXWY85abo0HOoOs9S3FxH3pFg3KtWTepoett3vbvH3KqeDpC
	 aBsP8s7SW8YxKqU1SYnmFy8X+pgaJwXYJRvON7mrD5HAEpKM8euDDjBm+F0/geDTi+5oZ
	 tbp/dWkeNAQvLK53Qqn41yTUsUivZyO+IsqLIW5N5LGQ5QygcOR8vyJ6KQUD/u3jaug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luzDWyjl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB81C606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luzDWyjl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7D921F00936;
	Thu, 17 Dec 2026 11:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506671;
	bh=Qqj8CecuULvGjJ0SoQUuqETE9RiLvjn1ubQb9qu+Il8=;
	h=From:To:Cc:Subject:Date;
	b=luzDWyjl8C8TtQy5Y0JlBn4dgb2w4hN2QjkA+SUReBTRIlVqlS06fMwyy11E+NFxH
	 PiEsYullX8Gl7/SVThCen4Opm/mz7jFAiHClSltpUqcBTLQltf/DKdsIHn77TLnCFN
	 rGDc5j7ZR0FJJZ5ISeZxLmqsDk5m806DKSERNaW8hV36f9hDtRi1YVifrA/LpG/xmw
	 GIqx70ZaTEZQ5GUUDaycwcPBlOb+Doqej/EbkP7YI2wODkPNz0znGndE9uSfgO2Jzp
	 ZwFawGUVSTScuAcLmGrPLXohYG5okraXotag4CFJGtjCk+LsUXYgxDpV1km2CkFSNJ
	 bcc5PA+RvaanQ==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>
Subject: [PATCH] mailmap: update entry for Chao Yu
Date: Thu, 17 Dec 2026 11:24:28 +0000
Message-ID: <20261217112427.3621260-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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

From: Chao Yu <chao@kernel.org>

Update my last two email addresses in mailmap, it helps to let people
find me w/ different email addresses signed-off in commits.

Signed-off-by: Chao Yu <chao@kernel.org>
---
 .mailmap | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.mailmap b/.mailmap
index 0d05be949eff..5f40c527e3b6 100644
--- a/.mailmap
+++ b/.mailmap
@@ -204,6 +204,8 @@ Carlos Bilbao <carlos.bilbao@kernel.org> <bilbao@vt.edu>
 Changbin Du <changbin.du@intel.com> <changbin.du@gmail.com>
 Chao Yu <chao@kernel.org> <chao2.yu@samsung.com>
 Chao Yu <chao@kernel.org> <yuchao0@huawei.com>
+Chao Yu <chao@kernel.org> <chao.yu@oppo.com>
+Chao Yu <chao@kernel.org> <chaseyu@google.com>
 Charlie Jenkins <thecharlesjenkins@gmail.com> <charlie@rivosinc.com>
 Chen-Yu Tsai <wens@kernel.org> <wens@csie.org>
 Chester Lin <chester62515@gmail.com> <clin@suse.com>
-- 
2.49.0

