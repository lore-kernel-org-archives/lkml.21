Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679903;
	b=G/4vPaMPRuMJdHvpYPYIAY0sYCh0f2zn4IjNLNjW1RGBoUgQ4aDUR5mxiweFFMfjO0jv
	 S/Lf9FlfkcKLyZUeMvDf1BYrEAqVGqVQ1YWuFHd9gVyAXmMhG8qkTGYI9HRfw3NAOkept
	 r9FFh1+vI/5ayWWE6bec1g4u8YPrZ3Ufj698xIdAc0MFv2sTkuhmurvha0lyXMtGNgZWt
	 fCxMlBYzsj/cweoYLvsjyrofhnKpDI8abBV91XuPs38NwjYLVaX6i7cgmFcHZYR23A69Y
	 6KmrRD3QP7pnL7j+mor9Yc7Rkiy9wbxQAEMNf5i3ndfyIkx6r0vPSZ6E+jyUQHMCO5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679903;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gGeu9qXMnpjP4R5sKWnsSUwiTCYbjF8EAvtKns+aizk=;
	b=VrH19lO+L91PRXAM3LQqRDffyfGQN6OJpdDQ1tQiurwE1GKshcuLPtRbb80+Z4l2LdK6
	 Y2VjqMNxDogS0ncU3hV+On0cbGnOST5Al/Rasws8V1/3BzlcTYQ7mZ0J7xeApvIM9DP16
	 e1/21pSmlXnMI3eq5s8PoRCUnAeYBnzl5/UdcqATUh1x1CtkyG0Z/bM+qgIkOuyaA66Td
	 cYLVFU6+5yg/OxrnTbB1C2p8y1RaiWeMRuJGrmtR0h0gZuAkMQ4xsPa4M+sx8omSBKMqS
	 x1jC8KAWrhGs8Z6dboC13NtwXPCWw2eQdQ6z+974MTIFLlmONV3xnynGWtys1pf8i3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=faxBd234;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D7B606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52D7B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=faxBd234
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 04F6240E04AA;
	Thu, 31 Dec 2026 01:18:14 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id VSqzsOQcmi3O; Thu, 31 Dec 2026 01:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1798679891; bh=gGeu9qXMnpjP4R5sKWnsSUwiTCYbjF8EAvtKns+aizk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=faxBd234WVuuYpaKMkXDGmjzuPAiyHHK3pnW6V79aoOILvC3enR4dPOfI21mkfHSM
	 meNV9tVhQNH/Uf3PSAzdXWZDBSLKGm0Z7J8OfOETZ7zPP29rlS98Qg03CwS1pe9FJ0
	 WlPmv5vkDoYvy0nr0932smzVCfXM7B67vcrNqTTXfAfww/6+U1LfWpKOs8M0ea9TAo
	 Uscckq195Cs6yZD4KWyj5nypAmLz0rZAsKgBy3O5AgTyrmAH1C4XCmKTCWHgxLxfEa
	 UB0053RDB5SmKqdRQ4bqcd/eBtx3MDInjzekQgFQYvEcPRusC6z4mrtvFLsolNyorr
	 PzVeFVoaV7wiDpEEqqvviG7bJYNwPsn4bJsI2afe69tmtHTh/eXkt6yJAKAexXpsHL
	 F3ap0mbXGS6dybPUy7MwD2mEgEoa+BkZcIE/rciRzDSbm4dr0I1whtYP2QwQETuXDV
	 PRCrIPOVIeomG2gDvhnYIfGDbGZ/MR7CiFQTsVETvtGQYQRH27xAjyg3+xkF0gWE3G
	 3m27d74+87ZSt5ZpPL1hyVeb+3jTS4LRrY17zsxoBO/+qo87CB+IWXxI4dT/rnUoDy
	 w7bQB516UqLscvAXyEHMBusB7O7YNPTqtgro189QI5Q5PhFnr/Kp62R9UAwaIrpiAp
	 766++GfKFA76qP+VFoUmXtbc=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 65C4440E00C2;
	Thu, 31 Dec 2026 01:17:59 +0000 (UTC)
Date: Wed, 30 Dec 2026 17:17:56 -0800
From: Borislav Petkov <bp@alien8.de>
To: Eric Biggers <ebiggers@kernel.org>
Cc: x86@kernel.org, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Kan Liang <kan.liang@linux.intel.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Jiaming Zhang <r772577952@gmail.com>
Subject: Re: [PATCH 1/4] x86/fpu: Check for missing CET_USER xstate component
Message-ID: <20261231011756.GEazWtRBpJ0u9mGsAq@fat_crate.local>
References: <20261206051225.298193-1-ebiggers@kernel.org>
 <20261206051225.298193-2-ebiggers@kernel.org>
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
In-Reply-To: <20261206051225.298193-2-ebiggers@kernel.org>

On Sat, Dec 05, 2026 at 09:12:22PM -0800, Eric Biggers wrote:
> If the CPU enumerates shadow stack support, verify that the CET_USER
> xstate component is also enumerated.  If not, warn and clear
> X86_FEATURE_SHSTK.  Also make X86_FEATURE_USER_SHSTK depend on
> X86_FEATURE_SHSTK so that X86_FEATURE_USER_SHSTK gets cleared as well
> (both here and if XSAVE is later disabled).
> 
> Previously, on a buggy CPU or hypervisor that enumerated SHSTK and

We can address this when such a buggy CPU appears. And if a buggy HV does
that, then it needs to be fixed.

Not the kernel's job to fix some otherwise contrived cases.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
