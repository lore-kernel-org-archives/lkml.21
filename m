Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969468;
	b=cM1w7F/Ra6i4i+yHnIPswI9DFtJ4lhysmF6Y9EkCYbY3UDfa/LXChNIKBArzoEc/3doN
	 U8l/8xBM1+rJXsJE5n7EM2unJhMXdyWrj7TeCLsDBf92W6rk5C+Mnm/JnSykfhHalkMfW
	 9EEn2HL5w+sfWNPSYulpt4rclEp8NDtcfcGdj4k0uoNvlbyJe4NoAaux919tKE1pyWlaH
	 602rgXufvFboSJ8mzX8EfcFIbDlYIQApINgq0VL9xEBdYg9UDhFVB6Cy9fHIrao0jm5Uc
	 z39y6c+kgXCq843HyA6bbYVRWpsph4el97fXMobdxg6QDFkTHTlrk3BwyCZYcIl0ISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969468;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f+tyCwCelFOHqUY70XjoFgN4UGLVZCJtTU/8yrJV3kI=;
	b=P/vYsJQpbDXwYEGvMXVcHVU6LAv5+LI4a+lqfQSVXzMl3dq3g0MvKBBsL4mpUjZWKZ6A
	 4p9JkBA/ciKD1cosvcuFHhj0pYK2W5S11TtWgWLgWmSd7/ZmhIbGcjmS2yW1h6yWghlw2
	 ai2DSx7w/Lhiihm7iadEAhHC3DvDFLVwb3B0EAdXkZXw3b6Sp4WVr7mkSA/TzVB/S8KyJ
	 SwAEpU586wM9Y1bgd+FbsRVmrs64kMZ8aRqKJ2xM+iJmjeV7nWBDFPUIoVCs37AflogLu
	 QIPI76eQReyZrksZXN4DeUknsAQEhpoA6IBS8XFftYnEZ2bFK5idqxJPlCHLcQCdwRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMIpo9BZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5695F606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMIpo9BZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D5791F000D9;
	Tue, 22 Dec 2026 19:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969468;
	bh=f+tyCwCelFOHqUY70XjoFgN4UGLVZCJtTU/8yrJV3kI=;
	h=From:To:Subject:Date;
	b=ZMIpo9BZ3l+lkk9PR4daDlryKK6JzGjlSJrm2FVnZK+egUBeaWHbpsBm2ckEvUR3n
	 fhmA2ZDNEknZPP6wVyUGqmmDf+a7cSH6YVQIo2RgJVt79VtgH8FhrV0CegKH3a/+9c
	 b1bEYTB1FrqoiQnGjL02yKamUswzGZ00/nvwafCsIO+ljUymXi9NUUSP5JVbhoT449
	 bGT60eURWgsNj0ULNykSz6eFD9W6gr7/nxOYwhn/PXer9VmyeeV2wJN9QjxruvVxD9
	 rQdOlaHMYC+IslrusLhE0XrWWQ0KmIZi23565u102J7IzsQMkLo85MagayspPvhfCA
	 ZEQkr4/wNYKFA==
From: Pasha Tatashin <tatashin@kernel.org>
To: rppt@kernel.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	baoquan.he@linux.dev,
	tatashin@kernel.org
Subject: [PATCH] MAINTAINERS: remove Andrew Morton from KDUMP and KEXEC
Date: Tue, 22 Dec 2026 14:57:45 -0500
Message-ID: <20261222195745.1699770-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

Kexec and kdump changes have been going through the dedicated liveupdate
tree (git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git)
for several cycles now.

Remove Andrew Morton from the KDUMP and KEXEC MAINTAINERS entries to
conclude the handover. Thanks to Andrew for maintaining kexec and kdump
and helping with the transition.

Acked-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index bbd8d7748bd7..bec10df2bb02 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14423,7 +14423,6 @@ F:	lib/Kconfig.kcsan
 F:	scripts/Makefile.kcsan
 
 KDUMP
-M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Baoquan He <baoquan.he@linux.dev>
 M:	Mike Rapoport <rppt@kernel.org>
 M:	Pasha Tatashin <tatashin@kernel.org>
@@ -14772,7 +14771,6 @@ F:	include/linux/kernfs.h
 F:	tools/testing/selftests/filesystems/kernfs_test.c
 
 KEXEC
-M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Baoquan He <baoquan.he@linux.dev>
 M:	Mike Rapoport <rppt@kernel.org>
 M:	Pasha Tatashin <tatashin@kernel.org>
-- 
2.98.0.rc2.307.g244b56dba8-goog

