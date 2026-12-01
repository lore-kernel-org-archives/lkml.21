Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094500;
	b=OD1zeY39jRciIvXJPg1+xJdI61gWZjsuEWgCxcPwe6wXW9xTHQTSovsz3E5/qgsMjQxt
	 J5rcF21yF0L9k0lLlAN8GcpsuqmH5DFcLmB2dkgk7GY5BXlAPqMuNGKiGmBX3K+CkLP3u
	 pdgWBe7oSFenWk31nx9DuoRkQZNuRZuCLldIydtykzsuMG9UyrizOCQitSG0Im8cVMve1
	 22fMU/1tTN1r0YQSAdL/PI6IGagKkKZwBqW3qQb0hIIaW3cBIK8m1IGsHebWCOGFztK/F
	 6pV5oLhCo/OCH2Q7uC+MuShtd6akkIxow9eWwdciM3XQJGKxrfFf/KPgCl74R5cF5cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094500;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=NMjZUT6iRUzgUYxkze8l6g16YnDTp0p1LCM52Ul6/M8=;
	b=J6wag3SLPRksKz0JJnacugaPu98E/InjShj5+mVMgtfmzpdYq1nDvEeVkfQitnc91ErM
	 YxbgudCOS8NX77JU8EWYULIPgy0e4zrlWO2dCeYYDx+zrxptluAQiwhNfv+idK5sDHdbU
	 U0YR0x9/NOuugACuzEALR7j8z4skpIsBYOt/ej9RguNwFfeiVyBa4VmfBhh36OO0Y1Syd
	 eP/ZpYYL7J8BwOCU7HAqgeDDpg1gAAx5/uYWK8bX/+A1aKEFoUDlyoV1ZMdY8UgJG6Frx
	 DaE1iRqzXUnGl+YfpunwBQn+BsAxkCTij9ZdkySG7e8c5ZYyNOyBFD6q7jhoDKe/Lvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47DC5606A31A;
	Tue,  1 Dec 2026 03:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47DC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 6DADB40E0219;
	Tue,  1 Dec 2026 03:08:18 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id sTu0nwVVHpSp; Tue,  1 Dec 2026 03:08:15 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 5303840E0140;
	Tue,  1 Dec 2026 03:08:08 +0000 (UTC)
Date: Mon, 30 Nov 2026 19:08:05 -0800
From: Borislav Petkov <bp@alien8.de>
To: Qunqin Zhao <zhaoqunqin@163.com>
Cc: tony.luck@intel.com, linux-edac@vger.kernel.org, chenhuacai@kernel.org,
	zhaoqunqin@loongson.cn, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 0/4] EDAC/loongson: Improvements for Loongson EDAC
 driver
Message-ID: <20261201030805.GJaw46FfkSF5sHlp5E@fat_crate.local>
References: <20261118030330.25779-1-zhaoqunqin@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261118030330.25779-1-zhaoqunqin@163.com>

On Wed, Nov 18, 2026 at 11:03:26AM +0800, Qunqin Zhao wrote:
> From: Qunqin Zhao <zhaoqunqin@loongson.cn>
> 
> This series contains four patches for the Loongson EDAC driver:
> 
> Patch 1: Rename driver-local symbols to remove the "edac_" prefix.
> 
> Patch 2: Encode node and MC info into mc_idx so that on multi-node
> systems, sysfs entries uniquely identify each controller.
> 
> Patch 3: Get DIMM size from ACPI _DSM method instead of using hardcoded
> values, enabling correct display of memory size in sysfs.
> 
> Patch 4: Add CS4-7 timeout filter for cross-node access on 3C6000
> multi-node systems to prevent false CE error reports.
> 
> Changes in v8:

Ok, all queued:

https://git.kernel.org/pub/scm/linux/kernel/git/ras/ras.git/log/?h=edac-for-next

You can do some more testing now, while there's time.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
