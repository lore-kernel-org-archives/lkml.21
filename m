Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049175;
	b=DKrCbfV9WqaTjQkfetyKPytlvIBZB/q75vNsgz941W8cQwtyxJ+xU/zCkGYbGfqUUkYC
	 MrVVTJBpzzWBNpBUNMRC2Ps2ROixHarHxcIolMgACwFjMgLb/luIYmBOJFQVCye7ALlJo
	 kz5M2pUr0Rh3A6JQi2NSCp4mP9G75LZakBO9hxivJ1oczA0epQscyKZX+Yr5BYNeWZ4Qv
	 t4RA33UBdzetKmLU9+Zs3Q8nWKoNqE90+tQs6wnaDNyR5Qp1pzvu5Q7ouWe2LcRRSHCXw
	 QJX914mulb2xxaB2MuPr2O8dhpZtPZz/AuNaEtxz3AqLWO4jnGHyZ2fP2lXHFIiVsqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049175;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=5LWvzGDX31OuwEDVdw8xKyW9ZLdMmsIu2JxjK5412no=;
	b=sG/eKboDguyreTNuu1lGMDAETWQPZaT9c6Ola5qGmyJCUe/qyP6QlfXPtyZb4PlZyu5F
	 waS1tZDno5l0iwS81uRzBQZdMCqEQXgtibjbWSEFBhc8ccegi1oRf9SAqB+O19fODI31T
	 t/UcVAae/Ay3E8NWD8vZHBLucYrZ8o5j9pclthcVAzKxEI0mkixkGv2wy4f78yg+Nlwza
	 whC4RHUnG8NLeTWj8NFMybRFhWKEFcjGvN92+cnAsXnLtzlPieoOfmZKWZk6bFVUmQh5R
	 4Mjx3B6v9wxZfcj0hhlzK5DbFA80qvAkUbnp76es3ggGiIK3QV755UWRZPAClO8QiLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2Ofjqsrn;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2eihvmI7;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FF4606A692;
	Sat, 12 Dec 2026 04:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62FF4606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2Ofjqsrn;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2eihvmI7
Date: Sat, 12 Dec 2026 04:19:30 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797049170;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5LWvzGDX31OuwEDVdw8xKyW9ZLdMmsIu2JxjK5412no=;
	b=2Ofjqsrn64cCmFYQu4Be1azGeUL2HXrF4oK5lmAqyC66lqh+dnTdmfsMeyFRRWKZAwGkJz
	go/JvnjvsGti1gT/yxNFurUdumjzSJqvg13NeO9Se2kk+/cGpADGeg2XLzc9nR9sBM2jOO
	G/eOLALAKrPPHtI8ROwkbWTYgDLw/V5p5b/52qjzkIjDQ4nhbBGZdy9+pu+nop2DRA0jxG
	a6DKyfLOCi/kLezQywWwfwxIK7pgD/zuMLBRPZDbBDs0gNiVaJqO3ori5t2mkphdzvgfo2
	c9ndLYStr/d37ZrDC2hk+skW++lBN2cBHmCUeCEIte1xudNZ1oRTW/RhxOdGYw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797049170;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5LWvzGDX31OuwEDVdw8xKyW9ZLdMmsIu2JxjK5412no=;
	b=2eihvmI7dJo+3eb+Z1k8SQaYHrbqvRqA8lXb4Ekb8PXmsQFZ2R4BTy/tMuSRqw81muL8Of
	CnowwqJXLuXLXJBg==
From: "tip-bot2 for Tony Luck" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/cache] x86/cpufeatures: Add missing CQM feature dependency
Cc: Tony Luck <tony.luck@intel.com>, "Borislav Petkov (AMD)" <bp@alien8.de>,
 Reinette Chatre <reinette.chatre@intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261019205031.16977-2-tony.luck@intel.com>
References: <20261019205031.16977-2-tony.luck@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179704917039.3375513.16959715875364186999.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/cache branch of tip:

Commit-ID:     f85207e65f0504bbf2bd3e5d7cbd5d06d2c0f8c1
Gitweb:        https://git.kernel.org/tip/f85207e65f0504bbf2bd3e5d7cbd5d06d2c=
0f8c1
Author:        Tony Luck <tony.luck@intel.com>
AuthorDate:    Mon, 19 Oct 2026 13:50:08 -07:00
Committer:     Borislav Petkov (AMD) <bp@alien8.de>
CommitterDate: Fri, 11 Dec 2026 18:38:57 -08:00

x86/cpufeatures: Add missing CQM feature dependency

The L3 monitoring features are enumerated from CPUID leaf 0xF. Both the Intel
Software Developer's Manual, and the AMD64 Architecture Programmer's Manual,
say that software must check that CPUID(0x7,0x0).EBX[12] (X86_FEATURE_CQM)
is set before checking for monitoring features in CPUID leaf 0xF.

The CPU feature dependency table does not record this requirement.

Add the missing dependency of X86_FEATURE_CQM_LLC on X86_FEATURE_CQM.

Signed-off-by: Tony Luck <tony.luck@intel.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>
Link: https://patch.msgid.link/20261019205031.16977-2-tony.luck@intel.com
---
 arch/x86/kernel/cpu/cpuid-deps.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/x86/kernel/cpu/cpuid-deps.c b/arch/x86/kernel/cpu/cpuid-dep=
s.c
index 99801e8..93d45b6 100644
--- a/arch/x86/kernel/cpu/cpuid-deps.c
+++ b/arch/x86/kernel/cpu/cpuid-deps.c
@@ -67,6 +67,7 @@ static const struct cpuid_dep cpuid_deps[] =3D {
 	{ X86_FEATURE_AVX512_4FMAPS,		X86_FEATURE_AVX512F   },
 	{ X86_FEATURE_AVX512_VPOPCNTDQ,		X86_FEATURE_AVX512F   },
 	{ X86_FEATURE_AVX512_VP2INTERSECT,	X86_FEATURE_AVX512VL  },
+	{ X86_FEATURE_CQM_LLC,			X86_FEATURE_CQM       },
 	{ X86_FEATURE_CQM_OCCUP_LLC,		X86_FEATURE_CQM_LLC   },
 	{ X86_FEATURE_CQM_MBM_TOTAL,		X86_FEATURE_CQM_LLC   },
 	{ X86_FEATURE_CQM_MBM_LOCAL,		X86_FEATURE_CQM_LLC   },
