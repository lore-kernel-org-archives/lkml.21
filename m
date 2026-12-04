Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422567;
	b=m2OrI8J2tWL2UkDX3yeKXX97LwSpoSAyZzEkWye6U1VIQAjh+qH+akpyAyZaLjdZ5RJ6
	 Zgc+lr3VNvb/oquy4PqZ8UEw2wHbVTsMCF5nJI8Nns+k0K3un64vXEWi68kZJJoLQYh+2
	 Fe29NJVpWxFM1ZH2xfTEVWU8AkfS5APdPV4g7UPJZxp+3ZozDRj02odqzF9Hsl0uBUEg6
	 uLd9W7WK1tmG5T/votFnY0AJiWp9ytmM6jHS3fZozmsYd8EOXKYjUUyilexzT+fmbk9kS
	 foZUgRjhEI18VoW6aKqCXUfnr4ABKfuNfl9yf/pFRAvcsVNQdqZOZh1dUHGv80LxbEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422567;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=+lIi/I/ripLiqQDXUbf8lCQ+eTNeIbzdGYkIoZQSKoQ=;
	b=WNcF4iH3T5zH0ausJig3ZfYM9WW1m1WxljnK6MBrQSg8VJoWlWshWqCTqSymIdjls98K
	 nlroXvizxwlG0uAaguiPUKWtee+nOr8yLNSOq9bkeLRBs49hLrFYmQ3Q7BGAQl/bHhT03
	 BNmzVa/sVs6ks2iRPx6l0gnCe7MfgGVIIn2O0bBMvTBp/rOmLRZjvHVh5cpacA3JuCrCX
	 z5WEvghFYQ2oYJTesoTniqrXqOqW2nB5VKNru+v3+nFWapj6Z5zSxgxTuSPQWEDRWi/AJ
	 gyjpRgkcx0NAxCpMBuOT20wVmKiVhYqjiblkNFswlCWd2UnWAD2c+E+m/NyBP2GoWQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0F08duh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4BB606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0F08duh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91D571F00936;
	Fri,  4 Dec 2026 22:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422567;
	bh=+lIi/I/ripLiqQDXUbf8lCQ+eTNeIbzdGYkIoZQSKoQ=;
	h=From:To:Cc:Subject:Date;
	b=U0F08duhII8HWFhU3KpbgfcMdrhY61t0HjIW/r8J3BVfnpPx9l8LhEPzdu3i8UkSY
	 h/GMEReqv6CzAfj8NRh99jA1nH89AZ3getzecs/RO7z2Z9SQHbzMH/zHxgaiFSok6r
	 kbrhAS5YajSfr//vQqyWD/rfRo7EWfSIkj4RGB5XRvXKKWftoQ56cvnGvmKte2HVaq
	 l6ZtOTyEOp1vNr4GO7pb5Ado8yPAaoRsMDRGMUSkrUPCRL0oAIaDp/wn9qU1E4g0eO
	 lnniyA0zTnzhV+bsXqFPo08383z3Sjza4H9Fv1wP4O9bxwEN1FijkLaVjFpgx8PkR4
	 0T4G7sTEqaeXw==
From: Thorsten Blum <blum@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Thorsten Blum <blum@kernel.org>,
	Breno Leitao <leitao@debian.org>,
	Sang-Heon Jeon <ekffu200098@gmail.com>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Wilson Felipe Pereira <wfelipe@google.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] init: Drop redundant initialization in xbc_make_cmdline()
Date: Fri,  4 Dec 2026 23:15:28 +0100
Message-ID: <20261204221529.78883-4-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=620; i=blum@kernel.org; h=from:subject; bh=mk3cQxfKVggdBX8kqKmqrBmsPNY1TAEwbjbOfPjRMbc=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNnC1o38l1bv7Tl3Ifm6/Iw1sktXWLwNeD9XQvRRX8i+3 iV8p1y4O0pZGMS4GGTFFFkezPoxw7e0pnKTScROmDmsTCBDGLg4BWAiv1YyMpwPOXWt9/or226F k81Lvs1Lvanm72gXeuBoHevjs/z36gUYGY5LfVVmPMLL925avo5H/MxFG7dX+YjP4lTddHbzG5P J97gA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

The local variable len is reassigned before its initial value is read.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 init/main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/init/main.c b/init/main.c
index f14780345051..c1e5daa8b52e 100644
--- a/init/main.c
+++ b/init/main.c
@@ -405,7 +405,7 @@ static char * __init xbc_make_cmdline(const char *key, bool is_kernel)
 	xbc_cmdline_filter_fn filter = is_kernel ? xbc_kernel_param_filter : NULL;
 	struct xbc_node *root;
 	char *new_cmdline;
-	int ret, len = 0;
+	int ret, len;
 
 	root = xbc_find_node(key);
 	if (!root)
