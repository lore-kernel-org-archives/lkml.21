Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422576;
	b=jr6G5SYtfTfIgVJ0cUL1BWPeQwtUuhVJayhcgiYh1gisKTTdTxY+Yjc0HOOZpcYVuBrv
	 mioHpYyWBbI7CQR234ABe02QJBs0TsNDAjhUwNsrfv/glsvlIgecQpDvM7pRUi+4PIiKy
	 0XSovJD5Goq0rtk247Z4Enzw6WqHTPjEV+Yuzb9yyrsO+ZeTP04g8YjWavk8/1LEFAzjI
	 YJy2lcG04gIDSO0AIEidkQR10EsrOxg1ZVVvbrvsr+KwugzTOGeEMqFB0TFkSL6EIEk+I
	 kNaoDe/IRoub7EetIVZGl2Nft6OzHLQ1tej7ZJLxqUGi0lIqby9TKK49yo6tHcl7FZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422576;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=ZzKHCsYLdOCQoaWKd/rkzmHpXI4Z5eabO6P4fJYd5Uw=;
	b=4QrLSTUlSughcRhVCq707Y4jDZH8xJvQOhJH28nT/BUYmeF8l42kVywPuR52rKy3gNuQ
	 PlDZJ5IorHylqAWWoPRtHYSheHyCDBW6tLnzewxupXumQ/UmAnv7EScR9m+vwNQv5+8DY
	 3padmk+YWXrLqB+85Bqr6Y+TGjpiScv7InMTmsxzw/ooTKkXaL6LLILclpraA7qHkEEXR
	 MvhMA+NXZNucB393GisGMzB03XPLnbnTFxS3oOOBDCIzjbcjwDFU8Nvu5cj21lURcPfwK
	 qUWAbp599kpr3TYJHFrUXc7I0I4UtANEygoKtl5Y1iIbmpW2zM6Wl40wfS81mMwS1Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8Pdj0l+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08F1606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8Pdj0l+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C28211F00936;
	Fri,  4 Dec 2026 22:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422576;
	bh=ZzKHCsYLdOCQoaWKd/rkzmHpXI4Z5eabO6P4fJYd5Uw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O8Pdj0l+I7hl9+h2RayqtzdKgWJuAEik7u0Cw0Zr0KDSW+jO3c8NwRDcIBCkqJyOy
	 kYj7gviPytNWJOU9QhOvanhN1aZ/0zzgHAyjhSwqTSZhU1ITWD1W+eIk6YhzJ7diJQ
	 O3OKaMUceaghcU1PoJ9d3CU4lEGQ+H8bDhbs/iJ7p5zog167Al0N2JOzR4yxxoDgc2
	 tzY7RbDircdNptFPjkKz7ha7HxvDtHeEJvXdYj0juBHOFP1f1EcHnHDHT2XPhB+AYs
	 0UCOT0po0g6sGIHZrA3aYjaCAwmxNmr6aPejREpj7bw1vVsyV+5xoEW4YdgKIW/dCp
	 QhKoC0bCBmezg==
From: Thorsten Blum <blum@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Thorsten Blum <blum@kernel.org>,
	Breno Leitao <leitao@debian.org>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Christian Brauner <brauner@kernel.org>
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>,
	Wilson Felipe Pereira <wfelipe@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] init: Mark initcall_level_names as __initconst
Date: Fri,  4 Dec 2026 23:15:30 +0100
Message-ID: <20261204221529.78883-6-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204221529.78883-4-blum@kernel.org>
References: <20261204221529.78883-4-blum@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=645; i=blum@kernel.org; h=from:subject; bh=TMuJgocPPmEnwOjkHh1VbexcwSb0QcqaR8vztWfSBvk=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNnC1n3sih0Gu2LfXv9+4UXGuUc22rsL2Pt/LGZQ2l2f8 +kRV3NfRykLgxgXg6yYIsuDWT9m+JbWVG4yidgJM4eVCWQIAxenAEyk9jPDX/l12VLWx8QLKsqM 5Y5/ZpsWpa909s+U2OvaG/Nvr/Y5oszIsC1+gfP1afwPtnLaXPiruHmB8t6SE7UZr6ce4medGKP 5hhMA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

initcall_level_names is only read by do_initcall_level() during
initialization.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 init/main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/init/main.c b/init/main.c
index 62d37017e455..ad9c56159685 100644
--- a/init/main.c
+++ b/init/main.c
@@ -1462,7 +1462,7 @@ static initcall_entry_t *initcall_levels[] __initdata = {
 };
 
 /* Keep these in sync with initcalls in include/linux/init.h */
-static const char *initcall_level_names[] __initdata = {
+static const char * const initcall_level_names[] __initconst = {
 	"pure",
 	"core",
 	"postcore",
