Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196601;
	b=a1koasI0ShWpyHani0EhQDaG7HX7TbW0/360nCdq5lrQ89votGXndTw3oozK5r77X5Q9
	 rEMKgU8ICxR8uiHAFyuzek7vY44lGu5p1EHUhkn5+x3/9m9u3giwJJDs5GIKSqjr3E1HB
	 +lX1PCPa6s1uQALuz5ftjaVBNmJHagJaiifZRsx+g22iy1p2+wWU7RkQdPJrCj+zUdpaw
	 gqu2rJsDkcnemjN+5V+NB/X8TyLCgNL8NlilhGvdigwbMxe3ADYxxhdKYqu8PTVy6oI4h
	 f0iN4qYfEDqICgkdfJniyxQOG+ipUugEGtIDpf1je36ceqoCK6YPRugU0ivgcEVcm2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196601;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2RpUPeg0pcCGQpq80d638kfObIJFTIprngjfhtdoTKY=;
	b=PCWp8yjbtusGlEURzKupurd/XNb6UJZiHMMJ3dUJlUbHRc+bDKA0PGvOie7o1RWvIYQo
	 R1DQowrQ7mzUUArIz6z2wgcV3NsYwCO0HBzSJdHetBsLHadYq/ucu5AVxnnI3QE4A0SEs
	 bEhdVul2Z7uBQVMN0chW09Eb1VNUMlRHL5/pqMdWtFXT6HIfgU/fQJw/6M6e10MevaiFN
	 WRUuEHGxtIZ28jqOML4cFb++usAMObPJGwseOjNHAya53AZmlJhuiJs8kOz5uyQiF7W+B
	 FEhxRu8yFUY9k6XiBUXHSnPOEVh3hdNCLh+xX/r/Cz6YMt9DfZ2lWaA08mY0t2p5OTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=FUJNA35L;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5A0606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A5A0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=FUJNA35L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796196597;
	bh=szb3aJOBKM+4FAJKhVmLIyQ64DsWUV0Z0EZM9DDUg5g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=FUJNA35LUs6JHy3i74W/3TNY2Nl9Zw4hvHM6CdG/MhXZU34/O4QLaZwt09w5eaUDk
	 BVZTX/RnvwCYs2lgONpr4drEgVhHPnQElqqBygtJMm9Vxn7Q50Tl1UTA819ljn4Vsb
	 l133BzJ4kwJVbMngR9O1i3N3/zfnX7lWvv4DZ+Ps=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Wed, 02 Dec 2026 08:29:46 +0100
Subject: [PATCH v2 1/4] tools/nolibc: derive clang target flags from ARCH
 if CROSS_COMPILE is not set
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-nolibc-fcntl-v2-1-651ff5781baa@weissschuh.net>
References: <20261202-nolibc-fcntl-v2-0-651ff5781baa@weissschuh.net>
In-Reply-To: <20261202-nolibc-fcntl-v2-0-651ff5781baa@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
 Danish Khateeb <danishkhateeb03@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796196597; l=1317;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=szb3aJOBKM+4FAJKhVmLIyQ64DsWUV0Z0EZM9DDUg5g=;
 b=bTh+DEsVGckunIpUtPdYIIAVICB2/Px3cQPRBuXrsBSDTjBNY/+xXGqnnyX+QN9eTY//IG6ZL
 KZoU3BYzfhOBNCXk6miCa7l8J37ypislW8JEO9Csstxh56mSu7p77Rh
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

The clang --target= flags are important to make sure that the UAPI
headers match the clang's architecture. If they don't match the
header test compilation may fail spuriously.

Currently the --target= flags are only derived from the CROSS_COMPILE
variable. This variable may not be set for native builds or for native
LLVM builds. Currently this works by chance.

Fall back to ARCH to determine the --target= flags if CROSS_COMPILE
was not set. ARCH is always set.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/include/nolibc/Makefile | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/include/nolibc/Makefile b/tools/include/nolibc/Makefile
index 0880be0f6ef5..20160f3f9547 100644
--- a/tools/include/nolibc/Makefile
+++ b/tools/include/nolibc/Makefile
@@ -122,6 +122,14 @@ headers_standalone: headers
 CFLAGS_s390 := -m64
 CFLAGS := $(CFLAGS_$(ARCH))
 
+ifneq ($(LLVM),)
+ifeq ($(CLANG_CROSS_FLAGS),)
+SRCARCH := $(ARCH)
+include $(srctree)/scripts/Makefile.clang
+CLANG_CROSS_FLAGS := --target=$(CLANG_TARGET_FLAGS)
+endif
+endif
+
 headers_check: headers_standalone
 	$(Q)for header in $(filter-out crt.h std.h,$(all_files)); do \
 		$(CC) $(CFLAGS) $(CLANG_CROSS_FLAGS) -Wall -Werror -nostdinc -fsyntax-only -x c /dev/null \

-- 
2.56.1

