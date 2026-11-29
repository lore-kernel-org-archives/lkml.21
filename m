Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795948096;
	b=I3kPdITpaazcH4qqebeLXOjhLcJ7yyTuY1OLOUrlhd0L4UNJvzgLrsbrESPvWl1u2yaq
	 XLYC/pUdQFH0c+m8221bMYk4vm4hWwTMc8a+6Ac0fqm4JIr5LHQI2aSR/EWjwqwxOOnWV
	 zTIWvxphX2X48oGN5jENuN+okp0/Y9pKQp9kitsNoFWkMxPSB00lV1WzUz1MWxs/+CNo4
	 Ubvd2rwrh/ygPCg/V7XXXOiUcSMPoe5FoGfnUV6R4E0DE3Go2v6b/umZNDGTZ5toZ7DFb
	 P1F3bgRBZmmxPR3Z8FXRuZoYzASEUXD+ESb28xsZGWrqLuS0RIVovvtpsZ0zpgZu1UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795948096;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0xdCC6ko0JgaPNwY+anM2tha/Zi+heGCqn23eR8lM3w=;
	b=PjZBtEOWbZmhO17oVipkMSTni5PBw8vlugL+iYErMRiO4n4DuuixYx6sNAUmm+1/Z6gK
	 15R98IM5xe5AX3MVpjbJD0O3cgs081S2LbksUM39KFALdSJzq+HnKhkMBcCdS/Jt+EICX
	 Im5Qn4yDuSZE6SRw7dh9TlEV9ZLZQRdYjKySl0dQ9aLdLszLm0SbkEfpHp+pufy6gypp+
	 g7xOqBy+O8blm+7xpfyJyUWuL+k3VJGrw/MM+kSFM7Vk/478D1OdOzibY8hTxFaWAIkfP
	 QEV4ZH004khuWYjqzVGGv/N+R1q7XpK6UlPkvvfGVfoT3c5wAdeLiKqesmmqij0tiyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=wdbNgkbu;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A70606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A70606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=wdbNgkbu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795948089; bh=0xdCC6ko0JgaPNwY+anM2tha/Zi+heGCqn23eR8lM3w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wdbNgkbu+ATeI0uOKNkhQyuYvteCqavc3W5l12Ka6MSQyMYDgvlCnTOR0DY+0MK5p
	 wHimZ+3xsddJ4KHJXWaMJgGKDrBqGt8TQgjeS91WVoayL1tHM7SX5/BZjEAFejrhGu
	 2ks+Ly/hAsCCgGbmtnj5xxitfEzJakwCreDNasxY=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 70412497; Sun, 29 Nov 2026 18:28:04 +0800
X-QQ-mid: xmsmtpt1795948084tlpqr2u87
Message-ID: <tencent_3933771EDDEC0A2D216B7836B4991698D307@qq.com>
X-QQ-XMAILINFO: M0vdiI0AC4YkgsXF6Ec7CauworIuHjVwjoIq7ngzvJWPl/X2aRJs6e7q8DcNkM
	 E5V+QZn+cnSgpS9LUzbNmSmAYewvtRxBfwJn3TYT9qoKUWVYhhN64yWt8a904YeM+RWbPbhwNTv8
	 HycT76+ylPM3IFrz0yrvQhxBFgKVP2u4NuJAW4nhzOeer40n5nP14m0LVdGNvtHXoAnVddb93vh+
	 QGSs3u/9jOiT2bpE1cFGwMuIoZR+PwaSkHi/GO7mhpb8nJHSx/wI7lbZ7WvPc+ia6L94Eibg0eYX
	 EZyMTISt7lzN4FbiFdWTIJaPqlZGZBQIJhgt8evbXgDrOgpgw7w7mmL63Z9OJ8+rIvtvZHCr1pfa
	 IGdrdMyg8igkWVXuFCC21WL1Ns0moWsiwyY4pjhzAU9dEBHC+j2hqszCQccG291wGN+Nc0UtjTkO
	 YRBHYkzKH0KOjvgmd9bZISP91SynMv4LDuzIZPfE7R1CO1GsJdaYCmoOP9YyEeMEPihoejZOTUBz
	 5NyZMfcX85srOzD/r/P5r1py6pOMzLveleZk6PpMOGYNw14+9OOv0TqghY0+xuB2nFPM5D/HFS6m
	 s/fvQe9A4cSeQv13ZtL3OcJkQ8s9cYBj/kOJWF2gjXQM2H0smasHfP/u/mkYYUdqINIkNaBuzCH6
	 6ed2KmrjFCNNGw9SIjZ8Y+X3FdJjVEGPGQPo65q94EPHi3eNHRK3pEX/id+/pfk6tfVQ1JZ2TXdN
	 4u0XXr6bysQkTr5Ye4JBN3VmMM4sbogaVU2Ag5xee6Is2N+BWk18KTOJ61H+rl2cX/YMvSMXL72b
	 TD+VZOfpUR/jX82WCZD4f8PnUtvuyoVIYPLE+Q+0/w4J0LCwf+VQUgM/ByAmCNDq0HkGiyXIhjcZ
	 JRx5kTITJCDd6IJO37XRO19s+4Ti1MwxXe75Jxh6xrKYt9zen5hJ25Sl+AjOknNPTOawgKr+jQo+
	 hfYrofqLRPKaoloygunuLnpCY8H42jfD5YRo2s/mFhY/vCsbraMunF34e/QiAuzXFscxMrbLf8R+
	 hprVHiDN4eEfLxUakuiXfM0d376BM=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Jingyi Sun <1045704958@qq.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Shradha Gupta <shradhagupta@linux.microsoft.com>,
	Thomas Huth <thuth@redhat.com>,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Pingfan Liu <piliu@redhat.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	Anton Blanchard <anton@samba.org>,
	Russell King <linux@armlinux.org.uk>,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] kexec: use phys_addr_t in generic crash_free_reserved_phys_range()
Date: Sun, 29 Nov 2026 18:28:04 +0800
X-OQ-MSGID: <20261129102804.1007-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <awv3eVjAiS-5bdk2@kernel.org>
References: <awv3eVjAiS-5bdk2@kernel.org>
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

Hi Mike,

On Sun, Nov 29, 2026 at 11:59:21AM +0200, Mike Rapoport wrote:
> Which helper that would be?

An architecture-specific crash_free_reserved_phys_range(). arm64,
powerpc and s390 define their own; all other architectures, including
32-bit ARM, use the generic one in <linux/kexec.h>. I'll spell that out.

> How is x86_64 related?

It isn't, really. I only used it as a control run where unsigned long
is 64 bits wide and nothing gets truncated. I'll drop that sentence.

Thanks for the review, v2 with the updated changelog follows.

Jingyi

