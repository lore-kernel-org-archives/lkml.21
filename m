Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948231;
	b=o5ffe2RMqqIDeuRibjzc0MvWTIdpLv1yGMdJuftGqfFpQ6BVC8JUHQoolTpunsDI9OIH
	 caZa2/HByItlJddZknWPh8hHaKfGWurhXDqlJJn63/2Y8eccG09BsHqmO19qgK83NexFI
	 JNWlNPxM4FalElk9MKtU3GsZgYuiJXyp1OQuTmccnGiCjZKj/5jjSUhzJU8sxnYCt4Q2u
	 DO9r5QXdvhrT9M4EMRJFKBjqGSvGhyernQhZdQqQSRU7RjKgFGx6x6m+IM9d92+tECfKE
	 jrCxdcam9CGKmdUXBebAex4XKd7XNhjHssHnss+oHlX19WsVTaWIVG+VtRiRoDKbjrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948231;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=8CPkGGaeTo+QZvL0ybpqQniAznYxR9c1lujTalpdh34=;
	b=aZBo5Qc8ufMjEEGuRpVycZMZt/QxK1v/1Yhn9jToQwQtakqDWNU3vxy7Vw8Izm3xFRAP
	 lUAghh8UsgmAiMpPVFHo9KnA0tABjNZpIjFiVf+/YC2V4bdc+cZ6pySHIKUCeC3Tsw7Dn
	 bPhLHwM2/D+euu0zHR5kxCtgmtpEQyblfAXNtRR+/vs8/c/zGjSib51b7QfWlx8FX2ueM
	 al0gUEd6VoLDzrACbjzr8maZoaadWomH8qyAuViEK1kGqedxvWvkgw077vEzxMXB49dQd
	 +uF9wsZsOK1sX3b9xcfLQrgAHmk0oCLhEiLjYzJEjatP2WtQOsex4C0WITEP0NznCuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Ygts7Isa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="wT/LFQ3V";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67177606A69F;
	Fri, 11 Dec 2026 00:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67177606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Ygts7Isa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wT/LFQ3V
Date: Fri, 11 Dec 2026 00:17:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796948226;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8CPkGGaeTo+QZvL0ybpqQniAznYxR9c1lujTalpdh34=;
	b=Ygts7IsaBgkqt8EcWrkg04ncxXtDTdrDL39F3JMYNVhRVQ5zO7p9rr2LDdZuDuchB+2o/Q
	6vBOgL44E8eptmjq7+Yox+VgOO8+ItxpeDODLuIJpwu9t80eNnyfxyn78S/9uqxqQzeUCN
	VCXZQUj1nwGXaVhJm7qbeVX7JvQWsSrQkKdTyz1IIWa7p+0ucD8nvbJwxToT3qcyjNLeu1
	hOMsPugSqnYx2N04s0ZT278V4LNJfw1myqLimtccG4k+FtesAmEyZUsRRxgSP2UjOjBYBA
	J7+yahoPMyhu7G3N68JGmIaPIlmBCCUjQ1T9WxMH5BiZcyPGV6gxnjOxlFwvhg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796948226;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8CPkGGaeTo+QZvL0ybpqQniAznYxR9c1lujTalpdh34=;
	b=wT/LFQ3VJVT7zwL2tWziPso2eOUybQS5mHkeaUfHEJONMC2ze1VZSVYjFeaNsB3kyVEvtw
	CSH/0rswHATVHRBA==
From: "tip-bot2 for Dave Hansen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/tdx] x86/tdx/seamldr: Introduce SEAMLDR tail pages
Cc: Chao Gao <chao.gao@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210135704.43196-5-chao.gao@intel.com>
References: <20261210135704.43196-5-chao.gao@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179694822616.3159326.4990352197912985295.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     4eec4035505fcaa5b70693785f6863d225409c3f
Gitweb:        https://git.kernel.org/tip/4eec4035505fcaa5b70693785f6863d2254=
09c3f
Author:        Dave Hansen <dave.hansen@linux.intel.com>
AuthorDate:    Thu, 10 Dec 2026 05:56:49 -08:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Thu, 10 Dec 2026 16:02:26 -08:00

x86/tdx/seamldr: Introduce SEAMLDR tail pages

The new TDX module loading ABI links tail pages to the head page to
hold more module page addresses.

SEAMLDR tail pages are a "fat" linked list. Each page contains 511
physical addresses, plus a pointer to the next page.

The old and new structures are something like this:

	Old layout:		      New layout:

	+-------- 4KB ---------+      +-------- 4KB ---------+
	| other fields	       |      | other fields	     |
	| other fields	       |      | other fields	     |
	| module_page_pa[496]  |      | module_page_pa[495]  |
	+----------------------+      | pointer to next page |--+
				      +----------------------+  |
								|
				      +-------- 4KB ---------+<-+
				      | module_page_pa[511]  |
				      | pointer to next page |--> ...
				      +----------------------+

Add a structure for the tail pages. Rename the head page array length
macro to mirror the tail page's naming.

Leave the number of tail pages in the allocation set to 0 until
all of the infrastructure is in place.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Link: https://patch.msgid.link/20261210135704.43196-5-chao.gao@intel.com
---
 arch/x86/virt/vmx/tdx/seamldr.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index ad80ce0..bb64588 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -24,9 +24,13 @@
 #define P_SEAMLDR_INFO			0x8000000000000000
 #define P_SEAMLDR_INSTALL		0x8000000000000001
=20
-#define SEAMLDR_MAX_NR_MODULE_PAGES	495
+#define SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE	495
+#define SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE	511
+
 #define SEAMLDR_MAX_NR_SIG_PAGES	1
=20
+#define SEAMLDR_ALLOC_TAIL_PAGES	0
+
 /*
  * The seamldr_params "scenario" field specifies the operation mode:
  * 0: Install TDX module from scratch (not used by kernel)
@@ -48,10 +52,15 @@ struct seamldr_params {
 	u64	sigstruct_pages_pa_list[SEAMLDR_MAX_NR_SIG_PAGES];
 	u8	reserved[104];
 	u64	module_nr_pages;
-	u64	module_pages_pa_list[SEAMLDR_MAX_NR_MODULE_PAGES];
+	u64	module_pages_pa_list[SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE];
 	u64	unused;
 } __packed;
=20
+struct seamldr_tail_page {
+	u64	module_pages_pa_list[SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE];
+	u64	next_pa; /* Points to the next tail page. */
+} __packed;
+
 static_assert(sizeof(struct seamldr_params) =3D=3D 4096);
=20
 /*
@@ -60,7 +69,8 @@ static_assert(sizeof(struct seamldr_params) =3D=3D 4096);
  * TDX Module. Simplifies allocation during module loading.
  */
 struct seamldr_alloc {
-	struct seamldr_params	root;
+	struct seamldr_params	 root;
+	struct seamldr_tail_page tail_pages[SEAMLDR_ALLOC_TAIL_PAGES];
 } __packed;
=20
 /*
@@ -70,7 +80,7 @@ struct seamldr_alloc {
  */
 static int seamldr_module_pages_limit(void)
 {
-	return SEAMLDR_MAX_NR_MODULE_PAGES;
+	return SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE;
 }
=20
 /*
