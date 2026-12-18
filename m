Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559427;
	b=KABWfc/XFOC2T2jDBJiptM075dcfLF4zm1ibtObXnR0Etz0VAd/Ldvs31x/mIxqXmVyt
	 lZmix64B+L9Xkq3qFm3VWpMnl0hfn4dr8W7wwga/jV9kaqEDTvl365B+JZD9RVP1e+fzR
	 w6E4fgL592Y3eOB+tSsGY9QBv3rj19ir+NbtjnjcrULFcved+VFhNQLRK8xjDGH+z4XKu
	 ED3owU/lBhrwOKYS6NRCQvUzwGq67AdGIrxpLnvX77lby0j+x5WEfScwXM8dS75NlfLBA
	 jTyVdkRdjOORV5gXqgSDWTtXCA4lomygKzfvgwNl+jI14n0qd2or140noBFdCDjJrtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559427;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jseQtjAI9egamH6CnqkBg/HvFDxIiDE3EuoJflY1dYI=;
	b=DpIR/QFODLnzq6oIGVI721k+N3fA+AN6nwpdCDNSxMIUKUi47LvOMtO6FXJgOn8qxS62
	 Ymz/xKYI/mVqLM9GwxXpdnEGEraUgP6ZwLndQThQpLn/zWLpsPHo0EmmeNnU4vbJMzg43
	 XJJhKQ+CklonjUM/hSrZiq2VAl/P04jLKFaQjKnOK+fuYBkUPWV74PdPcB5ZV3bP1/HOl
	 9s8H4qdEHsHeDtEG1zwBjOV4hbrbYaOxzpKrTGwjNdgoyy/ixOGIhdOv7mXwcMGUtnke2
	 11ftGby8JItPCLfu9MaQL36+VtTOWZAN+6aukKcy0A5V8H8KrrXyXv3rhyxcD/KJ43Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fs8cPCQ3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GtZRXWmD;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E73360A2604
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E73360A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fs8cPCQ3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GtZRXWmD
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797559422;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jseQtjAI9egamH6CnqkBg/HvFDxIiDE3EuoJflY1dYI=;
	b=fs8cPCQ3QFY6bqc8w+yEbgE/nLN38nq51SW9yVObxqpD9tTMgLrZRMWFdGrQsclT+SG1gL
	RAsgVlNSU8Wc/JokNO2Ox43ydUxEKOKm6n0XlGz63rEeQwAZFWs1yqhBCpPukQbiqa/LG9
	Tpv6PRZwogv7q6xdUzl67fpht4dk++5q4YRuEH5nLPXGPsjX5jPPIjppb35Mpkqe7adXQ6
	8UhRkU0LuEDV6oHVrqSmzxAb+NWmIcrZikQhJ2iDAGGqLNuDaDNmectWtQf4BasosF2Si0
	lbwPrw4PewJgB7lxBrbh11ECsTu3RNPsR84KEAtibm7hSRJVSu68Co71hjdQxg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797559422;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jseQtjAI9egamH6CnqkBg/HvFDxIiDE3EuoJflY1dYI=;
	b=GtZRXWmDBBPFWiaG16UZicr5akmkRyuwLepw+1zUOSAHpGxqkcaRe3NPRYPQmR7LScaqtq
	JBfV1Tm9cGHqxEDg==
To: Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Ingo Molnar <mingo@redhat.com>
Cc: Thomas Gleixner <tglx@linutronix.de>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Christian Ludloff <ludloff@gmail.com>,
	John Ogness <john.ogness@linutronix.de>,
	x86@kernel.org,
	x86-cpuid@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>,
	"Ahmed S. Darwish" <darwi@linutronix.de>
Subject: [PATCH v1 02/11] x86/cpu: store_cpu_caps: Snapshot the CPUID table
Date: Fri, 18 Dec 2026 03:03:19 +0100
Message-ID: <20261218020328.438216-3-darwi@linutronix.de>
In-Reply-To: <20261218020328.438216-1-darwi@linutronix.de>
References: <20261218020328.438216-1-darwi@linutronix.de>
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

store_cpu_caps() snapshots x86_capability[] before calling get_cpu_cap().

Copy the CPUID table into the snapshot too, so that get_cpu_cap() can use
the CPUID APIs when reading extended leaves.

Signed-off-by: Ahmed S. Darwish <darwi@linutronix.de>
---
 arch/x86/kernel/cpu/common.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/x86/kernel/cpu/common.c b/arch/x86/kernel/cpu/common.c
index 7e4eb704fe70..ff0535b13f02 100644
--- a/arch/x86/kernel/cpu/common.c
+++ b/arch/x86/kernel/cpu/common.c
@@ -2537,6 +2537,7 @@ void store_cpu_caps(struct cpuinfo_x86 *curr_info)
 	/* Copy all capability leafs and pick up the synthetic ones. */
 	memcpy(&curr_info->x86_capability, &boot_cpu_data.x86_capability,
 	       sizeof(curr_info->x86_capability));
+	memcpy(&curr_info->cpuid, &boot_cpu_data.cpuid, sizeof(curr_info->cpuid));
 
 	/* Get the hardware CPUID leafs */
 	get_cpu_cap(curr_info);
-- 
2.56.1

