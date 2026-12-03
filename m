Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282993;
	b=TiM3mRmMxsrOsQ08lmloNdKDXe4lAFr2M7LmG9Qdqmk0dm55wUeDmjWg/8DPauFKAs6u
	 kXOJb3CHBz8oH6lA8TMbYs8srQMrB82l5OzDQJtjSj5QbxE2fQswpFUEJmdWye7LBqnW7
	 cFOCQ50npOPCZd4MrGvXHFmy1eLjQWIcJYJUMciP2z6mThEqrXLWEegVZGgt/kLVqatme
	 cBqf+YgkrWTAgkm1Li5rSPsbtw9GKWZ4O3SzP3n1hzBv6mJWWGgocABv7qKl6TlXqvM1h
	 aAAtt6muUKCVaKQhPIVDvOuu3ouF9d3AsmX3QUEH+jKy5DFqbaj1rSW1y1jG1aETWOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282993;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ml9VX+BcONzkrT3Lcx7+UC8fPlpndorF5VtXmB1V+zI=;
	b=MwuaCJORS3nJC+sIEI0Nhqw0OcihxYGGgVWcyDADu4YCV7vf2IrEHkREiptesHw85XTu
	 zCNwHwC4YK6wxXF5psjn3oBOigjBSDgwSYwVpmzn83qw5hIR0AcisVZkl9trPRlSrZ22V
	 aZBPY4OkvMtQG0cH3bd8x9o0I/pjPhF6i7ejXMeX2td52LfDIyQVSfHIo1SKfeMya8zyo
	 WDj3AfgwXUj0+MeqAtQvNdRMOJ+Nd+xarMxcNCvRJ65anpV6esCTvOwhfYDHT5i8xifdx
	 tclioMl+swkqpd7SllEV8BSGwj0qr4BgA+x/ckTh+qaF5tPFNosl/5Mh7XL8bSStP3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u5LW5CuU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38D6606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u5LW5CuU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B77F11F000C1;
	Thu,  3 Dec 2026 07:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796282992;
	bh=ml9VX+BcONzkrT3Lcx7+UC8fPlpndorF5VtXmB1V+zI=;
	h=From:Subject:Date:To;
	b=u5LW5CuUPPmfg0gr8wnIzw8jvy2dpPowkZ5ICJhvB0n4/wwtIlzlV9+sVWVLEM2tL
	 302zrppZoUoYzoXUVqtVmsCB46WzmKrnvKPOnsbCnxQxmOwfrm5YQ7mGuCMCEHqSIa
	 +p4/79l+CgYT/KBJ00dWtALCal/nIJhWcPS+uBkI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: [PATCH 00/21] lib/zlib: start to bring the in-kernel version in
 sync with upstream
Date: Thu, 03 Dec 2026 08:29:40 +0100
Message-Id: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNj3aqczCTd4sq8ZF3DpLSkZIPktERzi2QloPqCotS0zAqwWdGxEH5
 xaVJWanIJyACl2loAhFNm620AAAA=
X-Change-ID: 20261203-zlib-sync-1bfbc0cfa78c
To: linux-kernel@vger.kernel.org, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
X-Mailer: b4 0.17-dev-73bef
X-Developer-Signature: v=1; a=openpgp-sha256; l=2488;
 i=gregkh@linuxfoundation.org; h=from:subject:message-id;
 bh=Gr6v1Q/W3CoBcuet+SuxzDqKzlX6ldRXWLuQfHy1Hnk=;
 b=owGbwMvMwCRo6H6F97bub03G02pJDNmCUlnPDjKsmr/IvCeDbaPk4aTr+VKbniZZcfNdjP7qt
 oFncp5GRywLgyATg6yYIsuXbTxH91ccUvQytD0NM4eVCWQIAxenAEzk1ASG+alJToUai4P1rFKE
 5y5Xf3dB3KN2L8M8i3vGb1PmBEnMDZFZkpSY0skyd5E9AA==
X-Developer-Key: i=gregkh@linuxfoundation.org; a=openpgp;
 fpr=F4B60CC5BF78C2214A313DCB3147D40DDB2DFB29

The in-kernel version of zlib has not been updated for a very very long
time.  There have been many fixes and updates to it over the years, so
start to chip away at the differences between the kernel version and
upstream.

This initial series is just some simple version updates and other very
minor changes, along with a MAINTAINERS file update, so that I will be
on the hook for finishing the sync "soon".  The overall number of
changes to bring the kernel version in sync is well over 100, so this
will take a while...

I'll probably route this through the char/misc git tree for now as it's
simplest to do it that way on my end.  Anyone having any objections to
this, just let me know!

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
Greg Kroah-Hartman (21):
      MAINTAINERS: add myself as the zlib maintainer
      lib/zlib: update deflate to zlib 1.1.4 release
      lib/zlib: update deflate to zlib 1.2.0 release
      lib/zlib: update deflate to zlib 1.2.0.1 release
      lib/zlib: update deflate to zlib 1.2.0.2 release
      lib/zlib: update deflate to zlib 1.2.0.3 release
      lib/zlib: update deflate to zlib 1.2.0.4 release
      lib/zlib: update deflate to zlib 1.2.0.5 release
      lib/zlib: update deflate to zlib 1.2.0.6 release
      lib/zlib: update deflate to zlib 1.2.0.7 release
      lib/zlib: update deflate to zlib 1.2.0.8 release
      lib/zlib: update deflate to zlib 1.2.1 release
      lib/zlib: update deflate to zlib 1.2.1.1 release
      lib/zlib: update deflate to zlib 1.2.1.2 release
      lib/zlib: update deflate to zlib 1.2.2 release
      lib/zlib: update deflate to zlib 1.2.2.1 release
      lib/zlib: catch code up to the real zlib 1.1.3
      lib/zlib: update deflate to zlib 1.2.2.2 release
      lib/zlib: update deflate to zlib 1.2.2.3 release
      lib/zlib: update deflate to zlib 1.2.2.4 release
      lib/zlib: update deflate to zlib 1.2.3 release

 MAINTAINERS                |   8 +
 include/linux/zlib.h       |  35 ++--
 include/linux/zutil.h      |  16 +-
 lib/zlib_deflate/deflate.c | 496 +++++++++++++++++++++++++++++++--------------
 lib/zlib_deflate/deftree.c | 219 ++++++++++----------
 lib/zlib_deflate/defutil.h |  44 ++--
 6 files changed, 508 insertions(+), 310 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-zlib-sync-1bfbc0cfa78c

Best regards,
--  
Greg Kroah-Hartman <gregkh@linuxfoundation.org>

