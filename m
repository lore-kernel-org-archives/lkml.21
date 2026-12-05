Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796495042;
	b=QTgobBQOTTEtAzz+/m6+0JjL/+gxrJPTS74wp7m/e0TVLtlgwOAhweyvMz1RY3OaJgg6
	 5ouM/7I1OKxhAjSKhkPW/eLIjJ/Wn11h8TNGKQl1GBx6OvH5Yp+oEPAoOBjBfGZX71Ogu
	 yJ4o6FRLf0D87ASlmXk73x7YZqCUoZWFUo3IqmG1EOpeDF3uSIkfckW+FV6RlhRvV7gWm
	 iP2jayBapQw3+ZI0xlLb/qBwlx363xK1OTy9I17a0Z1UO6BCU4XGh6U8nkuBbrQ0xRp0Z
	 PPJyGe6xG+0QpG30aU+SdNyonZ+40jCaHSRl6N1qCozYkHjMjugU2NY2QEoXsQ1wY4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495042;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PwB7wX5+2TslE+f8G2f9raWOu0Q/tQVCPsqHwjxqqQs=;
	b=1Aimq4oF/fKw3lnW9aLuVSmRgiqsj68HK9C3dL0QOvFX56T5EDc1z8mGjaL8Z25Fgocx
	 6p6ADmOZwJUWIE6ZWH6Q6HEEmY0YpXtkW8QNlRc9kAG/h52DeAxw0/NQ1Fn9fVmCvB+CX
	 XacBSwsuVN/CwQBJuhK/LXGwvViOSfy6PqxIK9y+EKZIM6ncDOezntkT0+yD9FgCwGASW
	 aVL5vwfwf+VFkB+yilTeKPK3xtf5uGzvY+DNQQ1f9PnrtkmERXkaJtkWgfOtzRapvdP/n
	 Vz4SkHQ3frhtRKsBYMK1Kfd/UPJsJGYUnpNmncSeiRHPsYzzH3mLqRyoS2BVdAoTM/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=S0gBf50v;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13AEE606A31F;
	Sat,  5 Dec 2026 18:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13AEE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=S0gBf50v
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 41FF840E0222;
	Sat,  5 Dec 2026 18:24:00 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id uHlm0x4I0ERC; Sat,  5 Dec 2026 18:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796495037; bh=PwB7wX5+2TslE+f8G2f9raWOu0Q/tQVCPsqHwjxqqQs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=S0gBf50vdbA0SBjWDmhUsBfwfmH/Rw5+1fObGqCXaUNFVBZCF1PQPYD9TXDg++uX1
	 hEyCVUW6Ej9bzxyhQc1H7OMWWhBBm2iPeI3wi1Pr5x6b8Si78W/xBT03Qjyx/xLM7y
	 Fq/F2INg7YQWS3OBrAtbakwboOpQV0I70xcGs7OIt2tYZ4SLkw392IMNyNTHDirixn
	 wqxNbl7EpImP+zjWVTEOZ3c1n4CMODQVpNB59EpGo/imHeRvZpgFKGJg9PkcKuRzph
	 4AGHkOvYsWXFdkgAdb1P0/0i69NV0UsB7196V/T4WUKWT1HCFfChOYG8eMoVsb/+x6
	 AzWb//fBB5LsbiR7i3ndudNxkR+sLch2Wl1GIuHiORNo1ZxHNOt920I2myTqnWaexv
	 wVx9Dmt2Ze9H2z++tnqg+q978+OVb0CIAOyoTD3S7m4u3iF4kr+VdqMqoh2ZLBpinm
	 pOyssKnyAQOD6F810sE04udUBIuevpHtn5TmRGHZofWP6KpvUSXqUP7eI4ea/7JHv+
	 k96pMZfE1t8rLRBn0ojIgGgNR0v9eUTsfZYWeJBzyiOGwRs99JVE9TDyp+9xQwYJ4M
	 IRxxCpcLRwD43XNY+C+PRd3He2seMwiMiU6Kio7t5m1h+sllk+lXI0S3iWpLno1EzX
	 OulaC+mSJU1QpHuiJYipZOSI=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 9F57940E021A;
	Sat,  5 Dec 2026 18:23:53 +0000 (UTC)
Date: Sat, 5 Dec 2026 10:23:50 -0800
From: Borislav Petkov <bp@alien8.de>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
Cc: linux-edac@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] EDAC: enlarge the DIMM label buffer to cover the worst
 case
Message-ID: <20261205182350.GBaxRWtrkr9ovY8Ntb@fat_crate.local>
References: <20261202211435.GAaxCKO984UgP1llg5@fat_crate.local>
 <20261203021349.462-1-chenaibing@cmss.chinamobile.com>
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
In-Reply-To: <20261203021349.462-1-chenaibing@cmss.chinamobile.com>

On Thu, Dec 03, 2026 at 10:13:49AM +0800, Aibing Chen wrote:
> Given that, the options I see:
> 
>  1. drop the patch - the labels are fine, gcc is just conservative;
>  2. use scnprintf() at the two call sites, which bounds the write and
>     does not grow struct dimm_info / edac_raw_error_desc;
>  3. keep the EDAC_MC_LABEL_LEN bump as sent.

4. Turn off WERROR when you use W=

Reason: W= enables build warnings which are more likely to be false positives
so failing the build with an error doesn't make any sense there. You want to
see all warnings.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
