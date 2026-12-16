Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460005;
	b=cQCKq1LwxQEb4qBUl3AUKgZBdKmMyLyTnCtwrKeqHQKHxvYQrtTLu5DfXfl8oLLKnp7s
	 xfqZlk71a3xhap77k21EyKbpCVHW+qRBW4IFzJ/R/ZFV0/GZdnL6efypdhWki+RqGo9zK
	 xBGXqVGosnP75iCpHC4HnI+Su1Ey8RstxGs4T+JGqxsyz4yc2lHbCDJXr3WQqEBRnNRNg
	 IUrEG6MRscgT7S3gNL7mGqllCplT+tkyptUe/xZTu2VbTOOIhNuQUkzQsNFcxTt4Ww4eT
	 6g2B94D8yGmw5popX1cNnQ2z6Dm8z+SCQOGVQt6z0oSwYevKLifjubpC4zEEalx7SZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460005;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xYWiX4uY4VwG/QzvxbAYCeDxjN8/o+qpekHJjmC6GFA=;
	b=sby0UPx0fBRXEBN1Y28GhEoz7djSFY/uZgP4nVVjYWQwtwNpXJpqlnYQExwM8AqDFKrh
	 ehfscZfz5p8Q4gtkJM7hO8QsYsS9Q15JWCq8c6UJrtdgyAG5Yx1Tlxw4ZRLm6OVoe4FSn
	 PDu1TjxTocYDb/TQFrtvLBQv+bozIEhv+a+nSA252bcNeJ9QvrpDv7PFZPaWPASP8FSJ5
	 FAnstDPp+O/5SjJ31iaTxjDT13xymS8vGQajvHyHNLXTuZYJyoKW07JKoio+tuAin5/8D
	 Jad9MDvdw3DWeDzaWHiRY01s5wdBXghjevqb7MGx1iAIgzHd1MnF3M9ixX54nAazJKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=YPGv2bMg;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC62F60A2639
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC62F60A2639
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=YPGv2bMg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459997;
	bh=xYWiX4uY4VwG/QzvxbAYCeDxjN8/o+qpekHJjmC6GFA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YPGv2bMgt2p2JK4Jy7BBgQMkgbd9LLX66KZA7etbLR1eY3tRFNF3UFXU6mTdO7vCv
	 ofMYy/oT+OA3sOk+J/zigTBVmExIWtKs3/qeLqZ2NipnH610vWw223bjaSKJ0l8+Ld
	 anx0mr9+Ej098SyCHvLE/AHO72e39U5ovBMUElACE1yahbuR04l7i6yZbA7aJRJDYN
	 bviIwKNm0YXwzjHzUOuFQGe+n6nm87g8wyHoy3Z8sQtXwCjZwiAt7tQFshmmV6PzIy
	 fplfJRjJKCjkkwdpQ1xm4fM5Y9mg8R8XpOLqIDWUaCDPR5+dXxsG7CXROz8hrpO5Pb
	 jnJSIJxevfVKw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6P3KH9zh7T;
	Wed, 16 Dec 2026 17:26:37 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 58/58] sched/debug: Keep a dl server write out of a root domain rebuild
Date: Wed, 16 Dec 2026 17:26:28 -0500
Message-ID: <20261216222630.904622-34-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269184@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <826e1c1143b3d2562a7f73b25bde7a1285a59d59.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269184@kernel.org>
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

> Should this also include: Fixes: 97e1c7d467d0 ("sched_ext: Attach
> fair_server before tasks fall back to fair on disable")

Yes. The first hunk of ext.c locks the attach loop that 97e1c7d467d0
added. The next version will add the tag.

Thanks,

Mathieu
