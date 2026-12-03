Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318474;
	b=4QGjqZUR1kEm9aPgbkQBHdM5tFqaorpEScYOc6qdugYZtvSXMtAQXaJoHALPGwo9F/RE
	 GR8RN1QTB+Ts7rHO5lv22ZySjiARr8v+Wiw2g5M071yranMiGWqjvAqwEDjlXlIHn8KB1
	 YCdG+eGipf0sXsNS5+7C1GRBk1ua/RtjgU/YulPjNa18Omts4z3oxVFO98YQRgTzRjci6
	 5FdBmRjCGbvzow3nQmQh7zro9hygqMWzR+evQumVL8abjt68tFAobFJG5G369wRjnFdtd
	 tOHWwBOBS1O9zPpOcr1XFlkwoNvqXch+wEipqLa4WRHCQ1PWgJ5yZrvpoFx+Zs8WVbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318474;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BKTpCXm1UqfWSFRRkNw3YgMMt48aN3Wgd4t2t7RuZFc=;
	b=cjpFESeeVXgbgBon8WxGTUSfc7/tM8F0P2F+NgoyCKHxtt5gFK5ffTpQj548Ya99e0eU
	 Q7+pgj4Z86GMGAhrCNuUgsYE0rmP7dB9t+GNIlKWe8tPTMR9BZyQocozeh87N2uXvVT3u
	 16aznWyMB/BFbAwNviZrsMdBuMTEa6Pa4eQdwivF1KdqjYeFRuGe1FtsRoHQkfGZavWof
	 vLGuolN7tiOX/oCPOrXJN4t7fwoH3rHV0egx26dm1+sdt5q1oOWRigc+anJgE3ja9IE6Y
	 cVUcbNLL8dDrhaFEO8sZAOdASZyYYdxpY4tuxMf+RblFkrsPHOC6JPmN1TC/HtL+JEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMXFpFTY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C348606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMXFpFTY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416C31F000C1;
	Thu,  3 Dec 2026 17:21:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796318473;
	bh=BKTpCXm1UqfWSFRRkNw3YgMMt48aN3Wgd4t2t7RuZFc=;
	h=From:To:Cc:Subject:Date;
	b=IMXFpFTYJC+0fJnpcfsd/frobTNfzZdOJBHuloDcP8QiOY3GUV5mWPjtwiv6LvdqY
	 rvkjGv6QU7RfkqxbMNHRe0XpMc6Nh4vfD/BzrnLH86WZKypkVYWNrKLynrBPvd0wsJ
	 TtyIj/iHmY9d8MsdVGV9SgEETVGn+/pDJO/LegFo9NfRDhLnWmoiNLUdvONXWpNk53
	 C22C7DZu07bIhnrZPp5Vkea84UM2e/y3FHWuXnMvJJWuERvhl8Aknblq55kH3GyQ7e
	 b8OyowB8aFNuA7eM5uwb4fK2iQQ7f1mj4OM62Kqc0b0cjHNP1FaWvINOZMH24D3zyy
	 pF9xYG3pE7N/g==
From: Borislav Petkov <bp@kernel.org>
To: X86 <x86@kernel.org>
Cc: David Kaplan <david.kaplan@amd.com>,
	LKML <linux-kernel@vger.kernel.org>,
	"Borislav Petkov (AMD)" <bp@alien8.de>
Subject: [PATCH] x86/cpu: Mark CPUs with BTB context tagging as not affected by VMSCAPE
Date: Thu,  3 Dec 2026 09:21:11 -0800
Message-ID: <20261203172111.737288-1-bp@kernel.org>
X-Mailer: git-send-email 2.53.0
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

From: "Borislav Petkov (AMD)" <bp@alien8.de>

CPUs like Zen6 which tag guest/host BTB contexts are not affected by
VMSCAPE - guest BTB entries are never used by host code (including
host user-space VMMs).

Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
---
 arch/x86/kernel/cpu/common.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/cpu/common.c b/arch/x86/kernel/cpu/common.c
index 2533131621fe..a82ca23f6f19 100644
--- a/arch/x86/kernel/cpu/common.c
+++ b/arch/x86/kernel/cpu/common.c
@@ -1617,9 +1617,12 @@ static void __init cpu_set_bug_bits(struct cpuinfo_x86 *c)
 	/*
 	 * Set the bug only on bare-metal. A nested hypervisor should already be
 	 * deploying IBPB to isolate itself from nested guests.
+	 *
+	 * A CPU with BTB context tagging is not affected either.
 	 */
 	if (cpu_matches(cpu_vuln_blacklist, VMSCAPE) &&
-	    !boot_cpu_has(X86_FEATURE_HYPERVISOR))
+	    !boot_cpu_has(X86_FEATURE_HYPERVISOR) &&
+	    !boot_cpu_has(X86_FEATURE_BTB_CTX_ISOLATION))
 		setup_force_cpu_bug(X86_BUG_VMSCAPE);
 
 	if (cpu_matches(cpu_vuln_whitelist, NO_MELTDOWN))
-- 
2.53.0

