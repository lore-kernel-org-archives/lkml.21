Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503800;
	b=qSqvdBkFxIwPa3lJbCz36U1/0b8nwVX5l5HQgqVx1CFxsdr9iiGTrPg+tXz73+Km+7Fc
	 wm+MkCG/Y26peVpMNYjmCGgbIbVAQZeyx+wuM0SfUFlLzI4HqkhIkjnpgy+GABylQNgXZ
	 pHPFsAyGxXTFO7oUlTYKCFDpmoPFK76IR0qa5wBs2GxMfluScuvZOLQRQ9U7ErwCQa1xg
	 W/7MBPS5drX9CTejkFS8ai4iN4tpUIEPsmBR9IaQmcBX8hTVMuSHS/BFsqmdcnDNFNZk4
	 AqSr/wZ/sogVhmjT3jdRYTNpNBnOPPjEyJSkv7yYwxu/GstGFp4FU4/2hxFopVxvHJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503800;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S1wurC/toN9l7ReMnhhYJmBdgpMT1AlUAx9lXOZhi7k=;
	b=U8Hy5Ti5XP9LZr6MHCLUID/59XH/yPtlOWRy40esYqTHo8OVquQpXG8yhqCktfGyuPXb
	 OZUM/KSxAB5Q9S5rBiFfE5yTW5cTl1ca3RCMXfoYI59dgbgWVsdWzPIZYF1qeFeR9tyXC
	 KmXhuWQq+OffBqEog+XJTeiaME9+uPSsashjCJEhTkyyW7qFWPNoVVg8HSk/wmwf7tX40
	 s0jTO6GOvNzLx+10rou0d8dqYZYxn8vF6TZ+eI5YF0HyRwkgpr26kgz+IJ14PL/7jwI3M
	 oR8R8oXpj5DOYue5eIKKi+9/KskJaWZ3ozUwEflx/YFVWj2u2yBjNeTvlGGbiOBzXBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=Wx9o0UGX;
	arc=none smtp.remote-ip=93.77.172.84
Received: from forward401e.mail.yandex.net (forward401e.mail.yandex.net [93.77.172.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CDC5606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CDC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=Wx9o0UGX
Received: from mail-nwsmtp-smtp-production-main-83 (unknown)
	by forward401e.mail.yandex.net (postfix) with ESMTPS id A2A621003B6;
	Tue, 29 Dec 2026 03:23:07 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-83 with ESMTPSA id cMZTOteWAuQ0-4Fl802ch;
	Tue, 29 Dec 2026 03:23:06 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1798503787; bh=S1wurC/toN9l7ReMnhhYJmBdgpMT1AlUAx9lXOZhi7k=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=Wx9o0UGXbg3Y1KSU+B1FQNanb6c7JBPN9UT1mV8xkAJVgSwnM5tvTJQju04ecT5Qh
	 IeCZZR+TeSrswp1QtJUgMn2C/6Jkr6tXImur0h9gUkndBuLfqz2lhUSXeufJGGrum7
	 90pZZbbhDAMjOfZTRr38aS1xT5zqz26uTnc1Mrls=
Authentication-Results: mail-nwsmtp-smtp-production-main-83; dkim=pass header.i=@yandex.ru
From: Butsuk Danila <danilabutsuk@yandex.ru>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	linux-kernel@vger.kernel.org,
	Butsuk Danila <vacuum.infinitum@gmail.com>
Subject: [PATCH 0/2] container_of: improve expansion and qualifier handling in container_of_const()
Date: Tue, 29 Dec 2026 07:20:22 +0700
Message-ID: <20261229002024.733512-1-danilabutsuk@yandex.ru>
X-Mailer: git-send-email 2.43.0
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

From: Butsuk Danila <vacuum.infinitum@gmail.com>

While implementing a portable C17/C23 container_of() for my own utility
library, I looked at <linux/container_of.h> for reference and inspiration,
and noticed several edge cases in container_of_const() regarding macro
expansion, -Wcast-qual, and qualifiers propagation.

These two patches bring those improvements to container_of_const():

Patch 1: Eliminates multiple expansion of @ptr and @type (reducing
         expansion count from 8 to 1 for @ptr, and from 9 to 1 for @type),
         preserves const qualifiers on the intermediate (void *) to avoid
         -Wcast-qual warnings under W=1, and propagates const qualifiers
         present on @type.
Patch 2: Extends qualifier propagation to also preserve volatile
         qualifiers from @ptr and @type, avoiding silent stripping.
         This is kept as a separate patch so Patch 1 can be applied
         independently if preferred.

Build-tested on x86_64 with:
  - gcc   13.3.0 (defconfig W=1, allmodconfig)
  - clang 23.1.5 (defconfig W=1)

Note 1: scripts/checkpatch.pl reports known false positives on _Generic
        labels, macro-scoped typedefs (using __UNIQUE_ID()), aligned
        pointer declarations, '&__member_of(...)', and the volatile
        qualifier check in Patch 2.

Note 2: If Patch 2 is applied, the name container_of_const() no longer
        fully describes the macro's behavior since volatile qualifiers
        are preserved as well. Depending on maintainer preference, a
        follow-up could either introduce container_of_qualified() or
        eventually fold this behavior into container_of() when legacy
        call-sites relying on qualifier stripping are migrated.

Butsuk Danila (2):
  container_of: expand ptr once and preserve const in
    container_of_const()
  container_of: preserve volatile qualifiers in
    container_of_const()

 include/linux/container_of.h | 80 ++++++++++++++++++++++++++++++++----
 1 file changed, 71 insertions(+), 9 deletions(-)

--
2.43.0

