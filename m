Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948231;
	b=ikctLsQW0jncnJwq1jrEFrnHJaaqrqJNzfJHeXS64AZ3XEg1XzQBD56d0TYdCZAhmv/8
	 pZJ1+CWMMUybu2Hc7+igN4qquahPag/thhNnZGKMuWmz3+UQoa711EtQS9oJqRSeMhePW
	 n49PIlF5WAhH5qPztGxM8DSiZ104pg+KlfAKFwwRrzlLZ1GgKWEl8XMnkX9omqSSNaa9C
	 fd+u5qN+f7K7trN1W9Zqro+0iD/doTqoYJIOgxh6CObhMnRe6jtYX5ZzLVyZrYZWY3+dJ
	 elNppKrpbv47n+p3rEdK8dGt+bKcApjnTFcoAcmqpx9aHeuWCIdzQGPU2UIe/ZeG8gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948231;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=qwFnDQPN9/8fPeHz08BG+ukV/8jupNHjYM4fJOl/0+4=;
	b=K4iiMmj263MwnCKqSqCm7MST/CS1tflgzXJSWyYcANfU8YfzMFXJ5qoEoLkDLqDy2nFp
	 V86HIbATfgtlOcYWwvhJUtUdfDb4GaEb6rPytJkuS4VtsrGXI0X5EvC986LcjXf576+oI
	 khbRGboywlpJHqHGJEdBb1Sx3wxr2y+b2gv/abLxViM6znAdCVU9fNEltrzJnuupiRhcr
	 s0draa8m07sNN/pemUGDcZs3hsLVdIpKMadrq5aACb09UnMoK1V0nJdd4cIJMvDwMZ3V7
	 r3Eh4AxT4pt14WCcXqIfowFLRnyZ/ieXK8GNAtc6Cnf/WimmIc7Potz2GcM1EoV3oEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=faBomLmO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=9gSVOPtR;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670E0606A69B;
	Fri, 11 Dec 2026 00:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670E0606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=faBomLmO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=9gSVOPtR
Date: Fri, 11 Dec 2026 00:17:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796948226;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qwFnDQPN9/8fPeHz08BG+ukV/8jupNHjYM4fJOl/0+4=;
	b=faBomLmOFMjOEciASKW6Z989/SYKa85HVMoMdElabSJx2V7dbr1wNBrYkWVN1F9X4DYUd1
	qR48VKe6U0RtliyCn0nMLunVQxBG/LNrjAjLYtZLe8gHFVOEGS5GEFOxd5CC/VYdQQ02pV
	kasXp66cO8kIcloP6xHmnSpA5beVWoW9Fcx8ywUkkgJVu4wtBTCblSbgmEBZqRxEtXtcH9
	YRkmnN1vzphLXBFumw/wwSo8IxSdaO/yDUF3OOE1+025UVQFNNJ3/nLo+K5yulatuJ11Y+
	r8dVnuVAyOnbYOlCPsVlArsD0zL4EcEXXKnU8OYA2q9Q5N7n/G8qvkrbK4eevA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796948226;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qwFnDQPN9/8fPeHz08BG+ukV/8jupNHjYM4fJOl/0+4=;
	b=9gSVOPtR2Z9BqQmGoGvus2pP3otSgZJD/EASHyleiQkHSIelXcNfxLOjXM+hD0+6hE6YAa
	1LIupUJ5dQxHXGBA==
From: "tip-bot2 for Dave Hansen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/tdx] x86/tdx/seamldr: Add helper for module limit
Cc: Chao Gao <chao.gao@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210135704.43196-3-chao.gao@intel.com>
References: <20261210135704.43196-3-chao.gao@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179694822656.3159326.1620219798523920074.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     b42cc4a7109c4e1276be7ef03a6ff92152e6f92b
Gitweb:        https://git.kernel.org/tip/b42cc4a7109c4e1276be7ef03a6ff92152e=
6f92b
Author:        Dave Hansen <dave.hansen@linux.intel.com>
AuthorDate:    Thu, 10 Dec 2026 05:56:47 -08:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Thu, 10 Dec 2026 16:00:37 -08:00

x86/tdx/seamldr: Add helper for module limit

Right now, the module loading size limit is constant and fixed in the
P-SEAMLDR ABI.  It will soon be more dynamic and not defined by the
ABI directly.

Create a helper function for the limit. It is dirt simple for now but
will be more complicated later.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Link: https://patch.msgid.link/20261210135704.43196-3-chao.gao@intel.com
---
 arch/x86/virt/vmx/tdx/seamldr.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index 9c04f1b..a7cfdc8 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -63,6 +63,16 @@ struct seamldr_alloc {
 } __packed;
=20
 /*
+ * How many pages can a single 'struct seamldr_alloc' reference?
+ * This limits the largest loadable TDX module. It is a hard limit
+ * inherent in the P-SEAMLDR ABI.
+ */
+static int seamldr_module_pages_limit(void)
+{
+	return SEAMLDR_MAX_NR_MODULE_PAGES;
+}
+
+/*
  * Serialize P-SEAMLDR calls since the hardware only allows a single CPU to
  * interact with P-SEAMLDR simultaneously. Use raw version as the calls can
  * be made with interrupts disabled, where plain spinlocks are prohibited in
@@ -197,7 +207,7 @@ static int init_seamldr_params(struct seamldr_alloc *sl_a=
lloc,
 		return -EINVAL;
=20
 	if (header->sigstruct_nr_pages > SEAMLDR_MAX_NR_SIG_PAGES ||
-	    header->module_nr_pages    > SEAMLDR_MAX_NR_MODULE_PAGES)
+	    header->module_nr_pages    > seamldr_module_pages_limit())
 		return -EINVAL;
=20
 	if (memcmp(header->signature, "TDX-BLOB", sizeof(header->signature)))
