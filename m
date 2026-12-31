Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746778;
	b=G/bO7J/sxrHhkOw5lO5tCyJUJ8s8PlcHztHl9bVnGJlIhZXxqMXJIbnlWKo2Ib+8vVWh
	 fQ3oCwF/NxwVxeoR6wbsL06mrS74k1grgiq3trTdYpMqHtAhh44Sj2bNy5ePrh6umrM0s
	 /g908qSu/zAZ94Q0EVXoV8cMNiqMOBz8f8QI29OcL22iaYQZvUyaEcRy+1i8DxDuH8WPz
	 4Gs6o8VaSlUUYUEJo1u7qOwW9BANhVKcyTts/Qe24j+Nwc+hZlY+4563oVnQuLgEL+pWR
	 DnuvjyjBDKyON10kivmQNMFaT4JOkZvaBIe1fGMwTkzaDcZnBT4PX5cOa5X98AhMrUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746778;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=utN1qdj5ZiJFus068BEpLe5Y77js0Z0tajDlR3aC6D8=;
	b=ClvMK4HFig7X9L8Lg00yirn9JYi/fyP0QbeSr6zwoI7sDBjPWV50lVd++nSKyrXCfNX5
	 +awohDYkoeEJoRC+pMOH4AhuGfFUSSRpk/oXAkDU9JHeuoYV4R5aWqykgryyKHZaETdgN
	 eFVH3O7Pv65P9fDZfI1bquhbTFTVoC8QiKKOMxiPD5b3Xc3jx7K1M5bawwvtUlOwDgPR+
	 a8mfC8KcUarRvsiAGVcKQjGVWcHGF17av7wejwZEdgV6uP8cs3o4bNWpvGchFvScJ1Il/
	 CEyxW8+Iw16gNQVVdp/LglIdkRso52EOEdo6ssiHzJPPS9Ln/p/kFXkNqfHjRZr/T+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=bDMipd6t;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DD5606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97DD5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=bDMipd6t
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 34A7740E00C2;
	Thu, 31 Dec 2026 19:52:55 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id kQ5et9bk2O0u; Thu, 31 Dec 2026 19:52:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1798746772; bh=utN1qdj5ZiJFus068BEpLe5Y77js0Z0tajDlR3aC6D8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bDMipd6t6zuQvVoBs0eKA4K8IUaUxlOdXo25R7Ov4WUMKxehSFirW5XAcqdun6nhD
	 cXK+woHpJ5Iu+Nn/jqZxomrp1S3Yg8TSilp6D/JE4ijA3WeQV/q4rH6ePsyJIe4bpS
	 6506Cyf/SUe24HM3+eIpTUC/y99VQeCny+se/SXhMCGVXKRe2oaU0vN++ThbzyfYUh
	 +XJLsI3YItkOxlbI3XoF441VUX/vAs0NYPgctVwK9nllTIm3WpAPqsCKSQPAs+KKuD
	 wVIk7bqXxMeZXhXfjJm/n0zcHqsYxlUZcf/4O4HF5iBYxi1qdmXcVNZGn01yL8oiwu
	 7fPPNh+KBzUVWQEUY81LWcKAjIWmkNb7o0heYIZedhzsoYgxhx3oaDg86mUdWVk/sp
	 YW9swB5N/qZftotzT0JthbmygxJttD36xCjVszLqLonfN0luKKM9db4gwrvTsySEoS
	 A22EQIRNg8YlxJLF5MhYkwf6P6wkYODvKwrvr4pS255yA6wYDA4JsS5YWxSPIKFSah
	 p1+QjdjoYFiARVPhGziO9NXFq3/Nc5C0R0E6+LWuz1nz7WE8ULkLT9WFF9OkhldlzQ
	 Z831rqZrCFk4HaipJkmrtwzZVm/QBRmc3BOxqc3pgtWG0UtPOnYNmXCWmQBqbFe9GQ
	 ImmG5wEB4Q+sRdntLDUWF2hs=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id A080240E02CC;
	Thu, 31 Dec 2026 19:52:43 +0000 (UTC)
Date: Thu, 31 Dec 2026 11:52:40 -0800
From: Borislav Petkov <bp@alien8.de>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: dave.hansen@linux.intel.com, mingo@redhat.com, tglx@kernel.org,
	x86@kernel.org, baoquan.he@linux.dev, hpa@zytor.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] x86/boot: Skip mem and huge page arguments
 without a value
Message-ID: <20261231195240.GAazayiPb_td5KMbU7@fat_crate.local>
References: <20261230173409.3140822-1-tatashin@kernel.org>
 <20261230173409.3140822-2-tatashin@kernel.org>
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
In-Reply-To: <20261230173409.3140822-2-tatashin@kernel.org>

On Wed, Dec 30, 2026 at 12:34:08PM -0500, Pasha Tatashin wrote:
> A bare mem argument on x86,

[    0.000000] Command line: ... mem

...


[    0.000000] Malformed early option 'mem'

Works fine here.

Also:

" ... hugepagesz=1G hugepagesz"

leads to:

[    0.000000] Malformed early option 'hugepagesz'

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
