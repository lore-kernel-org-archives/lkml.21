Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647871;
	b=SBikErGCZIj+NtWYfSLwlBs8YT7dv9/ldpAn/6wgf8Nyd8GDsfwlV5OheH/ftFXahKvv
	 sQzs61BM7Pfh+XmXOZjFwksUFF5sHerNCpaGGqK7kGrklH/BosGQ09XndmSr9VbwUFUay
	 30G2/59UbVyMVGm0nijyPyV2+zay5vvIMTvB0PYNqYUaXHZKw7LhHq2GEC+t4i8R87xkK
	 I57lz2BG1rTz+MEgaWBJH4PtPCDg6BmAYRPFxFEw81ZcrwijjA03eWnZ4CpWq3gnI8XUu
	 2NPpWGOfseqxyfquMtLsGocZ7VkraXstkXf2fJXlByO7ONdswMgrUkFiGbBQyMKT/qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647871;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=avtsrYvQHx1cGSeAgLk+O/75627DPO4WHIXTSTi24JE=;
	b=H//MNqiCranKBV9978Mdd2/Pyc1FIZipfr0euIm7lveXfy/kHc94PqSnCI53ee/qlpG5
	 oEt5id5R1YEDOROUrRB/JgXG1OzaBp+R/+n0KCBAXSJKoAa+AfMVtYTzQEfqv4m/DTB/j
	 hDFnXKPJDFB6THbD6x3V2Cp4EbqnjD64Fh8mI1ty+6Xn8kF5l03dKbQ/2mj2jFQdC+ocD
	 igMIZDG58tWqY1Ity3BIzYkWmo3T2he9HNozCtAgJtRcyzbkIvifKye3RAlrcCJJRNV3y
	 5CCGgigs+tiguIOj7ORdNZfO6wvZPww8xcJjMX4OTlhIk0H7/0wOYq1kx0+xtaMWcJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=cc2QMF63;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE66E606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE66E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=cc2QMF63
DKIM2-Signature:  i=1; m=1; t=1796647862;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:FAwPffo2gevrZhtZilggTJByBlOD
   uABXUXncn5P50b/YI4YPJudnoWi7EriDe/j+iHIi40drdUT9zDIrUNpmOMdR4wXIl4Jrd32uW3c
   E3uPKdnzEGrhql7zUlb5rX4NdwytvMdG/ialiZC3vvkeKEQ0/OmwtmdW2uyYPE/CFnK0XJ6orFT
   SXKzdPDyQxgaIpfDPYNBCQ5rGR3N1ZVozh7itqDCgB/Bw/aQaXq+yIFmBsQFGW53dWogKr4OGpf
   hOpASYfo2M6+kjXjH7G17L6uVFD4cFuCZl/9gFHWOBSa8G0317s7jMKU4FIN7KRIVL68u1lWHvS
   Pdam/W2prSOUsQ==;
Message-Instance:  m=1;
 h=sha256:
   U1fpWH4YPuPp+edvly/Z70Cdpk1nyEBtql9i5qooHHg=:
   X1qPMIMi5sFTQfOGWGA2Qk/XAwZtgPvvgDVOgO7DDcQ=,
  sha512:
   YGqnXuswrP1D7O+ugCgwPYI9aYtAATe+rhyBHMdjfCa6TxD60Hg6ji/kHcbLG6oJDL194eO/WlDZHncGjghRjQ==:
   pAZZt7onmK0EMLYm/3gpSJDsVK9KFJSEYPEbgbqpw2QFXZd0Oqbh4FOQYsXJ/s72zgD/yn9US7q69bCr/OmNQA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796647857; x=1797252657; i=markus.elfring@web.de;
	bh=avtsrYvQHx1cGSeAgLk+O/75627DPO4WHIXTSTi24JE=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=cc2QMF63fOEHLX7v0lVg801udcMfRu2hVAsITyLeAzghPoaBffkm8sRvdV/e/53h
	 UL7Qt0zn2K6uvWS4nyqZ2lyefz2WI2PsknzqYk0QLrZ4E9G+1o5vqQeYCGnFhmY9T
	 nT4qtDIa4WmLsKef6GBcyOeAq4jsDBJmELJ1uNteqe3tqQRWAJstfchFT+xIjoXM5
	 t4YbVF/wr/tiZWVJ0SEPiH5XfttcP/vNozkwg1Gol8Tt4K12D/ycDH8Fx4bXTJREA
	 gANZKY7juqK4jH6saK/ob3VtXS/u8aSx/cN7B4PTh3tSfknJIV+YNg8OkwWuiHZrQ
	 JYuB7QeazQMBhkns+g==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MLARU-1xrfMJ2GCg-00VhFI; Mon, 07
 Dec 2026 13:50:57 +0100
Message-ID: <efbb0d4e-80c5-46c2-ada3-c8f5f885e05f@web.de>
Date: Mon, 7 Dec 2026 13:50:54 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Marco Elver <elver@google.com>, cocci@inria.fr,
 Julia Lawall <Julia.Lawall@inria.fr>, kasan-dev@googlegroups.com
Cc: LKML <linux-kernel@vger.kernel.org>, Bart Van Assche
 <bvanassche@acm.org>, Nicolas Palix <nicolas.palix@imag.fr>
References: <20261123104616.226112-1-elver@google.com>
Subject: Re: [cocci] [PATCH v3] coccinelle: locks: Add must_hold.cocci
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261123104616.226112-1-elver@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:mVG+yX+YTDPKOmcSeRvVDvtNIrB4tTy/i5hvDijMDsUU8Heb4FO
 8gM7z5SFcQpt1ppFqOLMPywIREcFhN3ok/boPDKlEtTXBdyd8QzvRHu2Gumubop4vpOfGul
 xLJFkhaj8+oLCDiMmwPnUcGoGghOs/kBxJFDr5H9dh/ekunojafwTWdqfav/1WfX1VI6FOB
 J5Trdf9NXNOGLKShY9hrQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:6sDW9Z9fJI0=;uxrXnut2UePMRSkWYItewCGR7n5
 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

=E2=80=A6
> +++ b/scripts/coccinelle/locks/must_hold.cocci
> @@ -0,0 +1,149 @@
=E2=80=A6
> +@initialize:python@
> +@@
> +
> +import re
> +
> +# All of these imply that the lock is held on entry, or disable the ana=
lysis.
> +ATTRS =3D re.compile(r'__(must_hold|must_hold_shared|releases|releases_=
shared|'
> +		   r'cond_releases|cond_releases_shared|'
> +		   r'context_unsafe|no_context_analysis)\b')
=E2=80=A6

I suggest to refine such a regular expression another bit.


=E2=80=A6
> +def missing_must_hold(f, a, E, pf, p):
=E2=80=A6

Can the Coccinelle software help any more for the implementation
of this function?

Regards,
Markus
