Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002759;
	b=VmDHrBZ4jaazJFDGHGrOV4Lh25o2OwhqVlb00M0O9DwEhAxPViv5nx3IKswzmYQvGaTA
	 5omDhNAi91AI27qEUg91HuYPzuzDJee8KXx8l3I0Mu+lMjWY7TNKn0qzAlzFQhj2chs+d
	 jde9IxamGYfkjmKFrG1nVLewOKzPG0j4kOWvgzvJhCm6W61v0qQgU7unyP21dbmGobgCZ
	 EGSwMTf2MhaGu/XWPuK3GO4Wsy7TWaTsFGn2+btN7shyJjbwZMf09kytOd9SGFLiyAMJz
	 QC9UrrPKy4kqKR+sk77x91kKOq7gl3GsPujg7/t30OUQs0K1B0oUfV3xsvs49rX40iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002759;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=lx6nzDjyU/v6f3Gf/3IcgTnm3WU+YNWu2pyq0pZNTXg=;
	b=sU6WqShIt982RpEwMoKBFyaSA/rGBt4JFyRv7G8Ml2QPo9mzeLLGXIo0hbIUkl35qBNt
	 i+unFpgiHh+yI7erjno79CdcChlJD5bHDsKyJ36hWDOkZW2FNzFUC4EeRu5AhkufVtXKw
	 pAh3ynxKRhrlC0QjQc57lGrchbn11g7T7VTCbbTFRGkEH40gsgIO/VabUfbwoJyElOSsC
	 eFcvDFWZ9a2ttsCskXs6eKjfebugezARDDQi1kckdU1+8zxP+16729zdCgA/Jj+1mQC7H
	 4De8cbJSj5TMnQtyn0TGYDAhC5/Ril9jTKHFtp3lIiGUHzIbugp/zyfDKdw5X/bOUDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NxbE3M5H;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=hsvUkZU5;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A9B606A331;
	Fri, 11 Dec 2026 15:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A9B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NxbE3M5H;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=hsvUkZU5
Date: Fri, 11 Dec 2026 15:25:56 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797002757;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lx6nzDjyU/v6f3Gf/3IcgTnm3WU+YNWu2pyq0pZNTXg=;
	b=NxbE3M5HMsB2QwfTFXePfgBJw1XsGrLEehX4nVhWyGJF0u/kjYKIVidGW4SJ6TPbJ906Gp
	5gPFjaggm7tMHqGEabS1lUJRH7eT/jlUh47j4vMGyEAQAsuBEWV0DyAwChCRn74DIa+GFh
	f0OEwfzSG67Bz/y9DCuQW1DIOtDC0zJT0osUmBFhXLWJ/E8lNuQDIJRryrLlgeefZqAJ9f
	KNJY4oTkiEesZFHkXd6eML/NZvzBTyP1DMASQi7WyFhD7VhVPpRgLawOPclt9r3nAB4kVq
	a5pxgJsmA/W49ea0/iXUIsKgpbYb1tUyUpgCtsFeE6/X1zJlsIjhsY5yz5ZKdA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797002757;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lx6nzDjyU/v6f3Gf/3IcgTnm3WU+YNWu2pyq0pZNTXg=;
	b=hsvUkZU51hDfvUNevDBOwNYE3SBg3x7pWUXxOs6Hy0NCNHGDYqiHeKg0NzZX1gDQW/VpWT
	MRRsWHi25ejD3qAQ==
From: "tip-bot2 for Chao Gao" <tip-bot2@linutronix.de>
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
Message-ID: <179700275699.3159326.1394470199880474668.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     00e3c4b998f59e65f92ff6bdfdcfbf3d6abf01de
Gitweb:        https://git.kernel.org/tip/00e3c4b998f59e65f92ff6bdfdcfbf3d6ab=
f01de
Author:        Chao Gao <chao.gao@intel.com>
AuthorDate:    Thu, 10 Dec 2026 05:56:53 -08:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Fri, 11 Dec 2026 07:02:17 -08:00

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
