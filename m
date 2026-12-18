Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632546;
	b=n5deREmbEW8TfaazsC1M4GXCpRF37JlzG3CGrek5ejgxnygclPfRlgHDY67PfJGmoNSk
	 4Vble/Peyrb5TlqbpVvDsmgPe5XTPDxv5Dw5WhhSxd6/Dn5Qxwc2zsF0DhRtYDx15jiln
	 UgIdTrV53a7fZVcm5zYsjhGrf4mq9aM/AJ8uAGdemwnE8RPvxiWkQoxJPD1Ll0qh2eGmt
	 N7jPR3ip1Y0az6MCxOHJD8D5NFjh9RHyJFBUdd4Z6xcni5/tDw6ouA4HheS0FPD2+quqw
	 Zw7uqLj1v1JL8/bzWXhUCnvtpWe9+1aM19cTSsDVadPWYWV5fSngfiaLv5v7B5zgmEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632546;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/zMS/iKbT3/Z3OXFfjZpmRHmxm1lID8uc53HtXmFisw=;
	b=3ZiKHqJj0ihiBvAdL91GBrPL6+KDPXhNr3RMDpDwIb4NIjc0BXuABvl7rZOc23pVQBEy
	 73wwZlFyCpoB5GQisBLcdiqo7rGM+VVBfC0cpTP7WCIELCByCeZGso2x7mQAbxKPiCL+7
	 y+tO/s7iAVGev6vmZq6NYRkGj0tYBH6JxDdE1GPMrpVgcmBl54EAUNVme+Ow6fcM7XDWo
	 OhycOddI2ExJ85h7X5d9mFSMceax6pj17W37MnqburhRrSKAvdzsigTTPOIkKYgmhSBEi
	 9rRqaqTjXfgghiOQQ99Yy4ZP1G00Aga151TEa+yIcFRqcjWWhvP0+U/62iHRWUUwB5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=xSMEOTlD;
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B627606A684
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B627606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=xSMEOTlD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797632543; x=1797891743;
	bh=/zMS/iKbT3/Z3OXFfjZpmRHmxm1lID8uc53HtXmFisw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=xSMEOTlDPz9IExc28RG8jqQ0mLasLqh3bMLZMPeuBl7EE0Qyz3KliFtsKpiXEVqt2
	 mEhxQ/5J5hHIyuhJEJQOtsQRj/2/cah3ciEeVjlNVcpYr47vGIBCtW2hAywLX7AmJ1
	 oA5HENrsImLf7nTlpGfAQZX6BXGAK1VVM5aEgB1AJqHdyNkDXvIl7e5YCtnPC2bFSE
	 56nh3pWcA0yPVz9J/U46PJ2p8FZ+NISdvp5T3IaYlU4xeid4yW5i5184JsnHXi2Otu
	 7qIqErt/rHvMdGBmIhOUCRZzVsBLCoGaIGotqw5n1eaNZn5H14rxnZRYBdQnKxOK5A
	 TUPf5x2vXpnyQ==
Date: Fri, 18 Dec 2026 22:22:16 +0000
To: =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>, =?utf-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>, Fuwei Xie <12313607@mail.sustech.edu.cn>
Subject: Re: [PATCH] platform/x86: huawei-wmi: Fix charge thresholds on the MateBook 16s
Message-ID: <2GSzM1UrtqrTJCvWs9ZZxMRRH_ficmlEn8GVHOLObWhW0oY1-GmXDYle7aQrgIcTxN4Y9cy7biONhgyvK962jHGoX-CB5c00lM2JdgoXUVc=@protonmail.com>
In-Reply-To: <5e119452-098f-f854-08bc-1984b4774069@linux.intel.com>
References: <20261217-charge-mode-fix-cref-v1-1-a9f322259551@protonmail.com> <5e119452-098f-f854-08bc-1984b4774069@linux.intel.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 66848c70125abf190514549543ad5639100655fa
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
Content-Transfer-Encoding: quoted-printable

On Sat, 19 Dec 2026, Ilpo J=C3=A4rvinen wrote:
> I decided to just drop the commit from review-ilpo-next. With the merge
> window pressing in doing last minute fixups is possibly gonna end into a
> disaster. I don't want to spend the next week sorting it out.
>
> We'll try again in the next cycle so we can get it right from the start.

Makes sense, thanks for letting me know.  I'll send a v3 with the fix
folded in after the merge window. It's the same code Christoph and I
tested, so I'll keep Christoph's Tested-by.

Fuwei, v6 is based on bc1e05a16227, so it will need to go on top of v3
instead.

Thanks,
Eren

