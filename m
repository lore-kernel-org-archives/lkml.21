Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002761;
	b=fKNaOj5ovC3Jq9w/7D6h4B6GC/nf4IBK+fGf84zJMXtG8v1Mdwm27lBRoZSkV6+MyejL
	 6ETs0hsV8Dgyms87i+qEsq5tys9dDX1mgWUMBYmifk8cd+GCvQovFxAI4Jh5sScFqCnNy
	 JpKfjmzIuBA3Lu+3jE93ThXrIw6LW6cIzPNVjJtwFupjUyg9CwLE7X83tL9V5cAp0vf0g
	 JiPzMZUGAGE7cprgK2cgyoWcLU5hnEMsXE5nMPAgrmfz4XUbsSXj0Pjtt2F9k+cxModzT
	 I1m3F3sByapRfAL+4lAb1soRM1c4ScTpzc0JqyEFVDueEIhxMyjFoPaS/v7OnYPXBtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002761;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=gnpgPMSAFAmuWGNvjuugu6H3+NRclqCKzXzXYFe4oH4=;
	b=dSPnRFLYOR4weadquZ3Y+rL+/Iv3KHjkiWiwlITROzNatISjjdRh4STW4hBN3sQyc2Rc
	 RvKBA6vQHI0dsuo7r491uGi5lrQ/pVvX/wgpBMfasM7JWLI19vkHMG7oXHAi1rpQZCjJg
	 a3JBTN/bR3uSV6oCCdFp4GW8xjoOO+qAMiO1khbewp/8BFiXzopQXhy6DytWH4Si1xgma
	 1qF2XIwyKxT1Gyyr0fJ3xvp57MLB9plypApFsPDK0wAQeqjAMNJTq4pKQ4Objc7DigtOB
	 vovdblHMkhdwtKDPPJBpEq9yzkOvA80rBoJqIGXOXwWQw70ClJBI2ZSiGeO8XghIDOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=zHw2boVt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UIiM5EON;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D17606A6AD;
	Fri, 11 Dec 2026 15:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D17606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=zHw2boVt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UIiM5EON
Date: Fri, 11 Dec 2026 15:25:57 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797002758;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gnpgPMSAFAmuWGNvjuugu6H3+NRclqCKzXzXYFe4oH4=;
	b=zHw2boVthIozXKmD4DVCq+CdgYrFqhWiKAQDujJNTauC6eLpDQbfq9fM0PmcnEDb2Ev9i0
	7NKACRwTz7uQVLsqJRCigWZsB//WnRZ+7bCzBZngtegjdE5nf8s9589tS05qHIL6Ef7Fxr
	cZQH9/opbh2x6ZA9OB1eLqwh7ToW82m99EkzgUhwFHeQ3B1QULAvzU4GdL4XaJjovT1wOy
	leSYHlYL2FWGUjGsMUw5NudRYc2ff6x4oCdjl35xVW0hxxqZPxMtFzxYc6yZi1JByN0exA
	90C2fS7YXRmz7IuKZhaNlRljZTduO79sjGGUPqrKS55ZT2OjFL5XbJx/mvAJcA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797002758;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gnpgPMSAFAmuWGNvjuugu6H3+NRclqCKzXzXYFe4oH4=;
	b=UIiM5EONyW8JKdFSxzz94dsxFbfVS9wez6dThTJ9awiMh7mq07g6YO+gFtt6k7aFdsbE1p
	1y89Pg2MDFY2/fDA==
From: "tip-bot2 for Chao Gao" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/tdx] x86/tdx/seamldr: Rework structure assertions
Cc: Chao Gao <chao.gao@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210135704.43196-6-chao.gao@intel.com>
References: <20261210135704.43196-6-chao.gao@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179700275753.3159326.2724693005237291615.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     fcbd619da45e33c8e802cfc119dca5e207520294
Gitweb:        https://git.kernel.org/tip/fcbd619da45e33c8e802cfc119dca5e2075=
20294
Author:        Chao Gao <chao.gao@intel.com>
AuthorDate:    Thu, 10 Dec 2026 05:56:50 -08:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Fri, 11 Dec 2026 07:02:11 -08:00

x86/tdx/seamldr: Rework structure assertions

Build on the existing size assertion for 'struct seamldr_params'.

Move over to PAGE_SIZE as opposed to open-coding it. Add a similar
assertion for 'struct seamldr_tail_page'. Also assert that the
resulting allocation structure is page-sized.

Group all of the assertions together so their similarity is
obvious.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Link: https://patch.msgid.link/20261210135704.43196-6-chao.gao@intel.com
---
 arch/x86/virt/vmx/tdx/seamldr.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index bb64588..f82fbae 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -61,8 +61,6 @@ struct seamldr_tail_page {
 	u64	next_pa; /* Points to the next tail page. */
 } __packed;
=20
-static_assert(sizeof(struct seamldr_params) =3D=3D 4096);
-
 /*
  * Linux-defined container for SEAMLDR ABI structures. One of these
  * structures holds all of the metadata for the P-SEAMLDR to load a
@@ -73,6 +71,10 @@ struct seamldr_alloc {
 	struct seamldr_tail_page tail_pages[SEAMLDR_ALLOC_TAIL_PAGES];
 } __packed;
=20
+static_assert(sizeof(struct seamldr_params)	=3D=3D PAGE_SIZE);
+static_assert(sizeof(struct seamldr_tail_page)	=3D=3D PAGE_SIZE);
+static_assert(PAGE_ALIGNED(sizeof(struct seamldr_alloc)));
+
 /*
  * How many pages can a single 'struct seamldr_alloc' reference?
  * This limits the largest loadable TDX module. It is a hard limit
