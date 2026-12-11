Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948229;
	b=1HNIMgw5jyNnlEYKXu+AO5rhF0v9Sdju4SP5NQD84ay5B709QPsx6SS4iMCenhqlslAi
	 L+Tovll25YYwLPstCH2qHmkAtJtJF5vNdKSVjIf3ew8Zg5cZKsJwNyTNBYf/J70h0Q/Lc
	 YUd4RqWco7eiYks+hYk14WmvFV7BlpSWz07/+kKJNloXvPNBXnAWOsJ91MrRp7kXUd7ik
	 loNpsM0VWGmLHCxsR+7fHziIDbBIFO1gU2VC/xaNc2YuzHE5fPOeZVV6tlVr7h3A+yw4P
	 wkLAWQsBpiAfvG7vq8y5TpJKvn5Hw62OPHU3NBp7IaHM/X6UZXY53OqM3bFIMozCXew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948229;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=L/uVdLB3E1MNfJMqkvJ1CIUOr45JrCUjXueucBpz2aE=;
	b=fVLz3dENOwieTm29TzaqVRbArI3X6HOtMmKJpwcH1xGaiyfBifWRVrc8vGCYdnbhWLC1
	 MsIVulY+DX3mci9wjG0iFf/lHP7uY7NgoN4ziUYVGiVEDQVHM6Wehx7CxdWzR63xCEf/S
	 l3EZTolSCXhvWUwxwyiqCo0np7FInWkJEgrtJ9v+0QUFK8LcgUlLwi2WXyQiqvV0VgJgF
	 mYLRfduWkmc84vT9iaKXxstEoyfl3+vsd28fiyDK/L2iiBhYbREzp96h29jZaKYGjPx8N
	 uCQNMDe57cutjkfZ4eKx0ebdrMSveteQVwLX16/3o/ODDIAnuUTfvZJiu6Rrc0cAcfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=jlujmU8S;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wOf9xPWE;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D291606A329;
	Fri, 11 Dec 2026 00:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D291606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=jlujmU8S;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wOf9xPWE
Date: Fri, 11 Dec 2026 00:17:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796948225;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L/uVdLB3E1MNfJMqkvJ1CIUOr45JrCUjXueucBpz2aE=;
	b=jlujmU8SssbOIvvXuXHX8XwGsr2mJrpw6ByTtpGSvtcy05E/Gc8n8zbScZIIIdBiByO/FC
	T4VHvUJDBNG+9RbYMekhVaxzPqtIgdH7Guxb9wjF08B5lxGlVTC0S5GCbcSo1xRoAxuVjb
	fPA1/cLfeFUznnHNTEhs9Ry6ki9+lRkZkwHmLSEjly1BGN9ZcLnKnUR/ECwEFz024Vk0DB
	IEXbGiDib92IzhLKWJ8bJ0HzxjlsVKa29m6HmgcGr/w5VowyXqsYftGsH+PLHpCn2W7ARk
	6cCQN93ckBH5qM9mvcvilNb11Jat733Yjn0dRtlt4gABkDRSO9IQ8Mtc/RIKLg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796948225;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L/uVdLB3E1MNfJMqkvJ1CIUOr45JrCUjXueucBpz2aE=;
	b=wOf9xPWEebfwDKFPkW+VQLbdbdnspGtrxBE3INXAURoa1tgP7j2SgMf/RrHKcq04otSzvt
	R1KOVWMv7n7jqAAQ==
From: "tip-bot2 for Dave Hansen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/tdx] x86/tdx/seamldr: Add space for tail pages
Cc: Chao Gao <chao.gao@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210135704.43196-9-chao.gao@intel.com>
References: <20261210135704.43196-9-chao.gao@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179694822534.3159326.12670585852821529008.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     c8f3f57ccedc34594f0d9aaa37017d8c5ec1e623
Gitweb:        https://git.kernel.org/tip/c8f3f57ccedc34594f0d9aaa37017d8c5ec=
1e623
Author:        Dave Hansen <dave.hansen@linux.intel.com>
AuthorDate:    Thu, 10 Dec 2026 05:56:53 -08:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Thu, 10 Dec 2026 16:05:07 -08:00

x86/tdx/seamldr: Add space for tail pages

Now that everything is in place, tail pages can be supported. Add some
to the allocation structure.

15 tail pages means TDX modules can be:

	495 head pages +
	15 * 511 tail pages =3D 32640k

So a wee bit shy of 32MB.

15 tail pages is an arbitrary choice. That 32MB limit will not be
reached in the foreseeable future, as upcoming modules are a little over
2MB. Small modules leave the tail pages unused until they are freed at
the end of the update.

With 15 tail pages, allocating 'struct seamldr_alloc' needs 64KB of
physically contiguous memory. It would be _possible_ to allocate the
structure with vmalloc(), but 64k of temporary space is not worth
going to much trouble.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Link: https://patch.msgid.link/20261210135704.43196-9-chao.gao@intel.com
---
 arch/x86/virt/vmx/tdx/seamldr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index a7539f0..7994c1d 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -29,7 +29,7 @@
=20
 #define SEAMLDR_MAX_NR_SIG_PAGES	1
=20
-#define SEAMLDR_ALLOC_TAIL_PAGES	0
+#define SEAMLDR_ALLOC_TAIL_PAGES	15
=20
 /*
  * The seamldr_params "scenario" field specifies the operation mode:
