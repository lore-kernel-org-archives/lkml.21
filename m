Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323542;
	b=QZTiqkwAS+KEYaoOKbdIVZhwA1eGXPCiMyiVTVeBNZh4ee1GCzPq473q3pI5ZrpStul8
	 7yR7cjcLDDA1nFAnPuszt5cqgbUQkpbcgmg0adHAKQgNK7mpPsa+WEiLKUdp9kJTq/qNp
	 YjZyGX0f+P9EBOiQLi4T6kUNTGUnBfVjwV8e4Nq0rDz1OazKqHW5XyXQG0JSsLj2FefGP
	 uPkd+vfezInHhvZMsYhsZfRqPc23P7QGQt+xvN/YSniLXeAg3hc1oTFMvA/Uw0LOjNFZ3
	 9Cw+kQHG5432brw3R/VMvy53DCsqXy0haoXtYXPPOUqb7nIoauF/VNWSRV5BbNdT2sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323542;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=qSBB0aCMmlQu4p8j0mSGS1cW6SQb+uN3HHP9z52KBdI=;
	b=k2c29U5BinS2wOleU35b5dQp56eYxQOKNpZHZbNnN92VGLPFCj3RvHlHklwgGoUaNaMt
	 QrQUw36UkwA4P0QhqnOP+rfRPiBpvnuEUSqGcaUxOM08/IyEk7QLZFjmTFrXaRPK5n2t5
	 OZlc1hlHYxVSWeE/iYFb6KSXxP8woW/OasARkc47NiRlBN6BP/UT0RmYC2YCGluF4Q6Np
	 rMzY9OmxOVwaVN3fvJ1rJUULzY94UFbl8mgDdD9dxX0r/ttDuEPzm9zn7Nulu+11cT0Qj
	 THyyyZMCDhr1baLgCFgxULaEgLtF+kqied6m23XfyLrkmDEwU7Xtk3y4T10beqpaoqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BhvXVEbi;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABA8606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ABA8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BhvXVEbi
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 0B15313800B8;
	Tue, 15 Dec 2026 03:32:19 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Tue, 15 Dec 2026 03:32:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797323539; x=
	1797327139; bh=qSBB0aCMmlQu4p8j0mSGS1cW6SQb+uN3HHP9z52KBdI=; b=B
	hvXVEbiXuiU5aiVh80nXqYugawFZWhVrxI2+ONPA8LVTCDbfcuNIcbvUSCATfs8c
	ISO6jdXkzyeZtszrxD8G9tGxLeFkHOuvYGVBcRum8lghfxr98d4ptgmKy+TQV75Z
	cq+Nwnt1f5BHDgMRsvrMDSymvnMaaX9UTLnyd4pyrEFRWUyOaNb7sorS+fTWOK3p
	RwNEy4wbstm8TjMoiAh61BdlxpjcoLDmgW5XXx09p5iXHQuuClVqpO08S0Iwlmv4
	gjMyeJLYB8Qgf5ANZzbD6WhHHWT2RfQb4w1G0fXvYeXTNBLwl5lBnDBH1+dy4hLL
	7bY07WxFMNx5CfFMhjPfQ==
X-ME-Sender: <xms:EPsga4mAS2yaiL4dSaSTSXj2ipa0jquaBYei5hgCE0H2tGAgFApYPg>
    <xme:EPsgayqkexlvX8K2FwN4VeC-craHXc_YNtGumME2-BOk1LSnX78Dz9iY8FiW9mJ6a
    0Seh544Ib7BMqWGGFx-aGdYzzckJz92MlCLRY4w23Il9OxES9TVWg0R>
X-ME-Proxy-Cause: dmFkZTFjXIyt10Qr9/x0yXXX5tsoosJHYBCqR221e2CKgtkNamxfDLwYe3OzekWwy2wQeo
    +H+KLX3qPPW1FGP1LDn0tL9ovU/CMCyvSReN0WNUU2LzH0Y24Yp0xm5yzJ+sFmk4TGuZ5U
    qv0uJrxDNEWQgPOfc4VJyQs3k4hUH/NU5nsiFJbPPGF8ShYe4Btjm5Aju5uphKbOdytt7E
    tvehMj9SOExrjhMsKK+wEkW0/MCueVJW5jQ9DIezPLb6JV1P0i6bpBhsvQaI4iQsoGxFAn
    snwE2qSA1pU1LRjNeiJKlIvLNbfIV+2FfI/PXFx3rIfJ7ulA+l7Ib65W6fEUH5ddVrW0KT
    UDwhnktfzu1hnzNVVhE9M4ApATlsFY6C3LDNPifIKIJJtoirfoT9yhqExpVY2xV/zC/q3T
    Y0/cuiTFxPNxD2yz66LQt0f4BZ8v1sJmr8TuX6Lw+3ttl6LWMoDqPiGtBkzR8BlqDybG+e
    I2/W03w0bE4BIb5H0oN7/bE9py7N9u19p2e1nZv+O2PEbqwL16vPaIIIU/j1wx03ijkGf/
    KqrFs08LSKQWcMGUm+5FnwgCN0qLOs7mO9lnSDFy0ieaiQ/TVn0nCo30XO/4Z3L6Au6ksr
    AZR5c/xFNCmjOFTs4iV1Db1xde3BkygschbaepomaRHycP6frKTWgw78TVyQ
X-ME-Proxy: <xmx:Efsga9PAcqVJMpmvZANsiPJ5SQD-8GVVB3K_cC73uaTWYcJo5o6Yqg>
    <xmx:Efsga97z1p2WNXgktYfhSyzBq_9IYj9LO5ZPBhLukbzdE5jSVsF36Q>
    <xmx:Efsga-mKuJ8OmoiS5y0PNuKqCpjkeoIfXKhNVfskQm0UkQ8aikLi9g>
    <xmx:Efsga-TV7zM_LeTjLgFsDzD9y8TVPuIL8p-qzklv4EjdA9e1npH5BA>
    <xmx:E_sga1LGWsg8zDisN0M6MQL-GUJjrCC8bqXFdSZD0FJoc_z5xHrMn1Ed>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 30A96F800AC; Tue, 15 Dec 2026 03:32:16 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Ac66QaWaol87
Date: Tue, 15 Dec 2026 09:31:55 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Thomas Huth" <thuth@redhat.com>
Cc: linux-m68k@lists.linux-m68k.org, "Daniel Palmer" <daniel@0x0f.com>,
 linux-kernel@vger.kernel.org, "Arnd Bergmann" <arnd@arndb.de>
Message-Id: <bcfcca38-3f35-4a50-aa83-4579306df6d9@app.fastmail.com>
In-Reply-To: <20261215073249.53046-1-thuth@redhat.com>
References: <20261215073249.53046-1-thuth@redhat.com>
Subject: Re: [PATCH] m68k: Replace __ASSEMBLY__ with __ASSEMBLER__ in the m68060.h
 header file
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Thomas,

On Tue, Dec 15, 2026, at 08:32, Thomas Huth wrote:
> While the GCC and Clang compilers already define __ASSEMBLER__
> automatically when compiling assembly code, __ASSEMBLY__ is a
> macro that only gets defined by the Makefiles in the kernel.
> This can be very confusing when switching between userspace
> and kernelspace coding, or when dealing with uapi headers that
> rather should use __ASSEMBLER__ instead. So there are currently
> some efforts going on to standardize on the __ASSEMBLER__ macro
> that is provided by the compilers, thus let's use this macro
> in the m68060.h header, too.
>
> Signed-off-by: Thomas Huth <thuth@redhat.com>

Thanks, sorry for missing that.

>  This fixes the "m68k: Add helpers to read and write the 68060's PCR"
>  patch that is currently in linux-next. Feel free to squash it there
>  instead of picking up this patch separately if that's more convenient.

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
i.e. will apply to m68k/master and squash into the original commit for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
