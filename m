Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.67.55.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182643;
	b=2+OvRZCVumGTnbxSwKzbfk3sjTkGWADWvhW2JwvKOoeOeEmtqmfzGbuZCgyS2/u7pHIs
	 5SO2SPLDqvPo8jkb4r75+jnv6kKNv/BAfHsnhZ/bqIquKBjK5Nm3nmT1TViXpvApOXtNH
	 BAd2VEnOrblpkQM5R+HTiSOA+DaC9K/vOY9wicrjSplEewdM/qDQBaA7CsboUnxDKdU+3
	 cihFiE7oVk78cGIBYFPIxikYaiWFSRoZG/lJ6SD4bJysodE5ccElkT+lOhHSf/QMFio4O
	 scb+IL+5PB0yEue9J1b4LCAfMvyfZAUvJ2nX2ClL4iApgCMWWHwy95EHhvA2XW1ZT/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182643;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Ddwo/gm9XrdDhMlDPvwiUiryLqGfV1b2T9SzZAfcBm8=;
	b=VVXmR3ZRZ1fPXgSwosXDEHKMUcNugm2wsYlPJQpWbXFNHP5tcbK0Zv3VW21h/4/7+Ts8
	 RcWntD3hhonmlQ5anOtHu6no02i3LTE6effic/ICd7zZTHRtgV27BdQxK+ojrDcfvQL0X
	 nPc85U3lFWKVxFBizzuNJcPai00RdnD01fN5Bjx2BJhoUaUNXysz0B1+pjX5Q2C4NQbaD
	 SF3Ji42Me1h1LCp9sIH01TI/9rE6FpTzeGf+Sne36Z6p2IrjG/1AmqQ/hQBqB2YMYjuoZ
	 i6oe6Ptg5oeC6HooEtpBWrYOnvDamReNyC+1iqb38cBLAO1xjR4d3IY+zrCAmQari2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=surriel.com;
	spf=pass smtp.mailfrom=surriel.com;
	dkim=pass header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=jbs+lU46;
	arc=none smtp.remote-ip=96.67.55.147
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCB9606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CCB9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=surriel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=jbs+lU46
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=Ddwo/gm9XrdDhMlDPvwiUiryLqGfV1b2T9SzZAfcBm8=; b=jbs+lU
	46jfSrWDdVL3PrHWBwR1eQwfKZCg9Xeu/iikdqnf9jCZoRWrd6tH91u1Ae0yRBN3oWY4J6gYSE9Xf
	do7cCq+NS766JCzVbgBIpA8t1aXyTrVPUrRJGR/hsAKAbcckGStybnavAFLdIPP9oYH3GLdRhlEnT
	RyNMqSjSfEBkNPECKtn1W4MKLCPf4ta5uV4nik3QEbfEop4TZWU3MmMLoXIWoYNXQdHYWeMZPC00I
	/6zr1+GBihwsyjNV2tTL9L7B3SuKroMbbwrjM/fn58d7f2/crVWgV1pD10PIjVRkx+OqEwd/eb46x
	WvApToloMdJZHiaqXc35e32hfyfw==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xYb7v-00000001kOQ-36rL;
	Wed, 02 Dec 2026 03:35:27 +0000
Message-ID: <8292b17b1ba085c97a62be401552da0d10ca2070.camel@surriel.com>
Subject: Re: [RFC PATCH 1/2] x86/mm/tlb: Skip batch->cpumask updates when
 X86_FEATURE_INVLPGB is enabled
From: Rik van Riel <riel@surriel.com>
To: Bing Jiao <bingjiao@google.com>, x86@kernel.org, linux-mm@kvack.org,
 Dave Hansen <dave.hansen@linux.intel.com>
Cc: Andy Lutomirski <luto@kernel.org>, Peter Zijlstra
 <peterz@infradead.org>,  Thomas Gleixner	 <tglx@kernel.org>, Ingo Molnar
 <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,  "H. Peter Anvin"	
 <hpa@zytor.com>, Andrew Morton <akpm@linux-foundation.org>, Huang Ying	
 <ying.huang@linux.alibaba.com>, Sebastian Andrzej Siewior	
 <bigeasy@linutronix.de>, Juergen Gross <jgross@suse.com>, Hou Wenlong	
 <houwenlong.hwl@antgroup.com>, Chuyi Zhou <zhouchuyi@bytedance.com>, Xie
 Yuanbin <qq570070308@gmail.com>, linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 22:35:27 -0500
In-Reply-To: <20261103012626.2699661-2-bingjiao@google.com>
References: <20261103012626.2699661-1-bingjiao@google.com>
	 <20261103012626.2699661-2-bingjiao@google.com>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-11-03 at 01:26 +0000, Bing Jiao wrote:
> Commit 72a920eacd8a ("x86/mm: Use broadcast TLB flushing in page
> reclaim")
> and commit 0b7eb55cb706 ("x86/mm: Only do broadcast flush from
> reclaim if
> pages were unmapped") changed arch_tlbbatch_flush() to flush all
> non-global TLB entries via invlpgb_flush_all_nonglobals() when
> X86_FEATURE_INVLPGB is enabled.
>=20
> However, arch_tlbbatch_add_pending() still unconditionally ORs
> mm_cpumask(mm) into batch->cpumask on every unmapped page even when
> X86_FEATURE_INVLPGB is enabled.
>=20
> Guard the batch->cpumask update in arch_tlbbatch_add_pending() with
> !cpu_feature_enabled(X86_FEATURE_INVLPGB) to avoid unnecessary bitmap
> operations on every unmapped page.
>=20
> Signed-off-by: Bing Jiao <bingjiao@google.com>
>=20

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.
