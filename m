Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827589;
	b=matbh3b9Kk4pkEvT24a8Zhudwb1o5FIBDAnsLld1skwwkw+/iOU2dkvb0x7T5XmIPBsW
	 RP0lK3vE9VcvV/tLdBfsMUmaRfRsVSi882vgSWCZ2BzX4Gd5SYYi2upK3AhFJgEaTOE0m
	 mnIoFi1M8qmYU8AzW3UjMePuv/WlFpgbAHi5BKtQUv6KkvFA/on0EuyKc8VYCxGvFON+q
	 9lxnYmHC3ViOCOD/heCwEml3PbBQxUq4Glt0Eygh0PaibdO1hRfZRw5AHYwun2TBg62uy
	 lIkXwjyeISdfG1YF17MmDKiLVw+D8wcQpgjmRzIYiEzT+/lV16yW7qK0khBkm44NEoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827589;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=36WP6W78+2mltLooZRN4QryhnxFq5YiqlM63Ji2moBs=;
	b=T02ur5TvF1H2bGBVuRnXN4sZFP7aar6S8j56eQhG5At+vh0QYEr5w1hjQ24qoQZRNmhH
	 XVaHN3T0VM0Nado8D7m+DVYOMI2jG5xnslpCQ9WQd2HWGdkWMzDUkDv9sNbQuOLBGGIzV
	 nffIAtJryhZVnFT+AidptOoAOuE2UOoJzMwRcHBf8afqAnYxZx2k387WiBd9KtRRkpHNd
	 +p/ZHVrNE5HOFVnUIzaBlD8fqzu7TATjyQsfMmAPEqauhCDBdPHk79lD3dYWIs6P7b3Lo
	 f3j+zydaIBmY/cBrvl4Oe3mgAMlfSHmr2izjmjS4GtE3gHp2cZZw6pezCPu29S1f/EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uD7MbqFC;
	arc=none smtp.remote-ip=95.215.58.167
Received: from mta1.migadu.com (out-167.mta1.migadu.com [95.215.58.167])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B87606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B87606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uD7MbqFC
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fBVjmvkRv8ygiggcx/pX6wucrQs8PXJ95zoG5p8fTRM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796827585; v=1; x=1797432385;
 b=uD7MbqFCCiDWlmKAxDxcCjkNjalLjhZ4UZRLX0xINcBObxPfS+tB7FvslIcZAT5Oc3dM9g9u
 pRKlzN134cwTp5Pp0VgKJDex7lbXyFZab3q7OOB+k+RcSnaNsqMYwte8X8dHShBkS13rAnKaoot
 JDXbat7DXMPetlpcoJGkN7kg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e2939d46b793bf9a;
	Wed, 09 Dec 2026 14:46:25 +0000
X-Mizu-Trace-ID: e2939d46b793bf9a
X-Migadu-Flow: FLOW_OUT
From: Tianyi Gao <tianyi.gao@linux.dev>
To: akpm@linux-foundation.org
Cc: hawk@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mailmap: add entry for Tianyi Gao
Date: Wed,  9 Dec 2026 14:46:17 +0000
Message-ID: <20261209144620.23733-1-tianyi.gao@linux.dev>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Map my employer address to my linux.dev address. I am leaving my
current employer and will use the linux.dev address for kernel work
from 18 December 2026, so get_maintainer.pl should pick it instead of
the employer one.

Signed-off-by: Tianyi Gao <tianyi.gao@linux.dev>
---
 .mailmap | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.mailmap b/.mailmap
index eea09e36f852..faba958a9cc9 100644
--- a/.mailmap
+++ b/.mailmap
@@ -968,6 +968,7 @@ Thomas Körper <socketcan@esd.eu> <thomas.koerper@esd.eu>
 Thomas Pedersen <twp@codeaurora.org>
 Thorsten Blum <blum@kernel.org> <thorsten.blum@toblux.com>
 Thorsten Blum <blum@kernel.org> <thorsten.blum@linux.dev>
+Tianyi Gao <tianyi.gao@linux.dev> <tianyi@cloudflare.com>
 Tiezhu Yang <yangtiezhu@loongson.cn> <kernelpatch@126.com>
 Tingwei Zhang <quic_tingwei@quicinc.com> <tingwei@codeaurora.org>
 Tirupathi Reddy <quic_tirupath@quicinc.com> <tirupath@codeaurora.org>

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.56.0

