Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767665;
	b=LKTXQ711naTlas21iAXaTqqUec5qhfWE9pCDXzL3/Kyh3geREe2fBwJZDFZrkEwZF1jk
	 bSHYULohUDKVKAWwxF7ASYl7qeM7Pl0AlK5Pqcbb2laM6h4Eu+2LYhacmzrcTGV+DrFVu
	 j6jkUxhfmVtxootdPtK3nOQIpSn6QhkO+cvvuvbOR//0QSQiniUrpL3zY602Ym9nLjWbB
	 0jlCChC4RyVbxT7Eexenks4W7dhgzv98KySPnYR7RwC8lbprqRE7IPpb/PFSOHP+Wedou
	 kHpq4hbxaSsqomR9mTdxN6K8OqhRI7rsSI48b6IEAY8NIt9xqbvyX6WwQ/FP7Gxx5wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767665;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nrpsdv6qgvsNApf2VHgCS9dbf5RYPmwFnBXvL44U4ts=;
	b=zrpNPFqpDSHyD9RHDDkHAFj/1ICEaX1bBMPSFF+EJ66ca7brGqhshs+omnjEA2E0Qwki
	 2vucG/2a69oSVQr7Z7vtXGkfM8ep+wPTzz8tAQU5he2R3JHzvxX5njEsqhBw/CyPAUfXl
	 R25g8kLlQeXduG/T56waa4CpsZfpLrN5jdpGL18Cg5YXfNRZ7bR+LFsaK0URghw4YRSmK
	 QZSR+vUc05TSnNnAm6jPWxOUWRfQxu7xlG5VrJ8/VjYL3edIyPR4IBtCTOsmSW9VHTYK4
	 UlRfcVnUHYHYBxZ0n2QiCFLp4wEyhpiFxbV/EDI1LUO96W9qqyYSGK5+3gHrXKSSmcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+ZXopmr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FA1606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+ZXopmr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED7471F00936;
	Tue,  8 Dec 2026 22:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767665;
	bh=Nrpsdv6qgvsNApf2VHgCS9dbf5RYPmwFnBXvL44U4ts=;
	h=From:To:Cc:Subject:Date;
	b=a+ZXopmrglv7t+WwQCI3tDhSA1/iIQ/ElvO+7OIv0xH7Vpi1VeTgjIPbqVQdrrlLo
	 X7gLEmL56iClASGPSnTg3NwklABY8ECJ/m2HhCvoEx0F5sIPgazLJwQbXWgh/szeMP
	 c23nDBbGB/mDCZnp9eA0cwd9gA/cI4y3no/mLdg44vTxWvxTH9QauW5wWA3f+OCAZe
	 CZMsLe/hd3vjAyfdT5Al63JfwzyUHBAXs+JG5Q0WEcADEE2o2rWgj5irsK6fyuoKu6
	 tpK4EWouVDYA1j8RJOfNupWDd5xg1jGvqM72gvct6PVBP/Akp9V2tEpN2oBo/X6XrW
	 76NXAAryxgTLQ==
From: PJ Waskiewicz <ppwaskie@kernel.org>
To: akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] mailmap: add entries for PJ Waskiewicz
Date: Tue,  8 Dec 2026 14:07:40 -0800
Message-ID: <20261208220740.72118-1-ppwaskie@kernel.org>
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
Content-Transfer-Encoding: 8bit

Map previous work and current work addresses to my kernel.org
address, which will be my main submission address going forward.

Signed-off-by: PJ Waskiewicz <ppwaskie@kernel.org>
---
 .mailmap | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.mailmap b/.mailmap
index eea09e36f852..949f1ceecf03 100644
--- a/.mailmap
+++ b/.mailmap
@@ -789,6 +789,9 @@ Peter Oruba <peter.oruba@amd.com>
 Peter Oruba <peter@oruba.de>
 Peter Rosin <peda@lysator.liu.se> <peda@axentia.se>
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev> <pierre-louis.bossart@linux.intel.com>
+PJ Waskiewicz <ppwaskie@kernel.org> <pwaskiewicz@jumptrading.com>
+PJ Waskiewicz <ppwaskie@kernel.org> <peter.p.waskiewicz.jr@intel.com>
+PJ Waskiewicz <ppwaskie@kernel.org> <pjwaskiewicz@gmail.com>
 Pratyush Anand <pratyush.anand@gmail.com> <pratyush.anand@st.com>
 Pratyush Yadav <pratyush@kernel.org> <ptyadav@amazon.de>
 Praveen BP <praveenbp@ti.com>
-- 
2.56.1

