Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442238;
	b=Yy3uIHj6PCJPY55/Yys75kW9kVHaBDTVwezSXP9ahX+sc8cPvr1t1XC0Cs2OnpxnvwGN
	 qHk0VJI3sQeVON8gEBba5MzszckFRRtK2yJ168ocob7rOu0MD1S4p/FKvC9smPGrsqwoA
	 SubJSRw0gOdNrXNPWnyBQ5StC/WfhxoHoYEeR74Hk56v82SgTb3cpWWNyTJ6e1hMJP5D5
	 sl78XKka3LqO8LWPhTeAFLbugCuFJxAfT8QxcGAFd2N68uFt3XtlB4YJ9JYssGvlcXECk
	 v2x0i5jWoS7y4SXShNIsfBk0Pu87NJauvkxpo/oV4/81uUi2QEkMFSdcTbLEsdu84JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JAYKazVQa5g5ALHCb3Y+uV3bpTKS1AJtBODvKEq2F/s=;
	b=hIuoKorFUZdghOX5gkzwL4MXXYheYNIh+yygvHRn044OffZae2plY7jmvpMmLEgx+LFN
	 tOB5A/5xLvtxhjcRTuNEzNHarew74IbnysH6nLT0oCgjjt9FUDhVprB5i4DrPFjC8Rhe6
	 Nbx8Hnspp7gmBx2ZKuUxjZLD0bYdtUWe8uGCv07ppyPPUFAG6nMoR/UMF1OrDX1fVscZw
	 lGqZtLfYiUoFkbq3zQ7CHGhK+MhB8nMz2AxnSsb1KU9ZKh0C6pTOXo37nsdGKaI3JTr5T
	 nPqoqCDKHhCsExuke+LCD/yHXAuu4TP1sHy57EozKxoqIhYEOh0jQYa4jHWvtoWKzGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUve0kmG;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E386E606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E386E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUve0kmG
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b7d067fa27so388937b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442237; x=1798047037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JAYKazVQa5g5ALHCb3Y+uV3bpTKS1AJtBODvKEq2F/s=;
        b=DUve0kmGhpdhmQfwMx19Wc+xsbBoXnyEw6+OXbnDQRlHfBTRIyGe+5RP0tiTp2HVAe
         1YNDnmGUJzFRhU92dt9oPkUeJDCAkcaJ+RUVQE0LI682xL/PRLYaLpBjvztxG/jvIZqr
         Pn8tISheFqNI/H8+BXM67hiLjcvM4baOesAUFW8CDs3G9oUOnnJnq4Q2y6TICiuVGeVx
         c7dMX3WN03AMoU3HGP8p8ku93Y2NxHK9BMk7B4KyL8Ll5PGUUtZ1LacUQtwVQ0uJnmsR
         GrI2Xz5XVe8MBTIJuRCbxenGUAJk4h7df/E8edMNyh4VSLVp1HxfrL82eqvnCmdrd7Go
         m7zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442237; x=1798047037;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JAYKazVQa5g5ALHCb3Y+uV3bpTKS1AJtBODvKEq2F/s=;
        b=rHKj+Ob+m6Q8A2f/sM551UanaIZKnzT5FveC8Y9Q599cDiE1fRG06vrQwz/12VMn7q
         wMyGCVvFhR6TKAOMOiwaQKMdXwDT8maeLwrksuNUc2+5VZCse1Dk17dBby3xrxm801SY
         s/d0SLPzQOVjm7/aPA0urXdwrBrGhef+YtiNZH/zhvudlW8wQlubW5USJt5UvXUKUGPz
         a3NPcBfo7yJv6f9Y+vgapuroE92y//6k/SUIUZpgUQUDkfPhs0hv2Yv1HSe6jbelkNm/
         S8fo4+agyYhVPhRm2iOlGoTmc7CX0u37CujJVCmNnz+UFsgBBP3m6buRATb5i5b3ukJr
         m5Uw==
X-Forwarded-Encrypted: i=1; AL+hErFO3qSMYbFDxIUzyW4bHZHhgwGLlssLbBgKM4AwllGZeVaKrox+1XIRNA+qOVVTr3VqpxMYBaT5M4+g7G0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPrqY6IHLPd2NSiutkmKVr5/8D3HO+jjFb3SCnLL3TJcDNDrRF
	tTM/qdePUmzxmybvI+NibhKg59yjxujDi9PYnotRFBSXvo3hnzwoWv4U
X-Gm-Gg: AZFdTZfCiXEeXZAFkbF8PFewrwgKuYUG/w7jvCMTsGaLD87irDeSupUDWcPA9ggg7C4
	4doxwjwbll3mZMKahmSfW43qvNh3ZUqAFIOQ8j68RiwXFyol3BEj42OKidVzRUkxNvktQle+wN/
	7UZB8wPJ84j8ohqD+2+8N3zkVHBaXywgHhYVz9KAjY0U5v0V6SOhQlhgZOxuqAV9yK8GGyz9sJY
	bAIqEgLnU3Ol4eCAA8OkHniGrGV5a6qlcCsiqhW/Ek07FtWg4LNZGPpCOWHTw1xGSFFWyk3QusS
	I0Qw+ppQqfAwv5KOR8zI8SOJBWjW/s0yvNwuCc2sur79JO0/+vpvsgnquPJVSDzax/nFzj9a/G3
	jio2F4cOsY5A6PEgJdDnURVCkRLcXwNwrY3v73LnOR8+/FlBVHgpoyVkAXI5tTXBM2HwvP4n41b
	N1RXf0Oji9YrbKXAljV2UQgYfSCOffdmiVhpMR8HfIF6MFvlsMfJgDMjfEatnwF9TPYIDTBxRoG
	FojhX/E2TSDunyTfeC5O42v49gr7/i8QyWzmi+z8G3LOi+3RIFawNSUDZ0+3QjtbNiA7SAi7nCh
	4lIFhZtb/Lg6N/ydtuaX5DTDmN+9yca6so/WQCvKsamrE832CvMpdQLOxQ==
X-Received: by 2002:a05:690c:34c9:b0:8b5:f473:aca4 with SMTP id 00721157ae682-8b7bf2b8ca8mr13946077b3.61.1797442236693;
        Wed, 16 Dec 2026 09:30:36 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a84834e8sm27092097b3.40.2026.12.16.09.30.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 09:30:35 -0800 (PST)
Message-ID: <f37570a4-b336-4150-8688-a4e21ba058aa@gmail.com>
Date: Wed, 16 Dec 2026 12:30:34 -0500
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
Subject: Re: [PATCH RFC net-next 0/4] tls, handshake: TLS 1.3 KeyUpdate for
 kernel TLS consumers
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, Chuck Lever <cel@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Hannes Reinecke <hare@kernel.org>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Eric Biggers <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
 Alistair Francis <alistair.francis@wdc.com>, netdev@vger.kernel.org,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <ayLDQy1TI9W8IYS3@krikkit>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <ayLDQy1TI9W8IYS3@krikkit>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 11:58, Sabrina Dubroca wrote:
> I'd really like to see something where ktls only calls the rx_record
> op from tls_check_pending_rekey() (which would either abort, ignore,
> or fully handle the RX rekey), and the tx_record op from
> sendmsg_locked if the threshold has been reached (and that would also
> fully handle the rekey, send a KeyUpdate and install the new key
> together).

Thanks, this is better. I have a prototype that works this way. The
changes in tls_sw.c go from 268 lines to 93. It passes the TLS
selftests and my NVMe/TCP tests. v3 will use this design.

What stays in kTLS:

- the threshold check and the two calls
- dropping a consumed record in recvmsg, splice_read and read_sock
- a helper that sends the KeyUpdate record, waits for the encryption,
  and installs the key

> > net/handshake is built in,
>
> But... why?

It is a bool in Kconfig, and I took that as fixed. It does not matter
any more: kTLS passes two function pointers to the ops, one for the
helper above and one to install the RX key.

> Since you hook into tls_sw_sendmsg via _locked, tls_device_sendmsg
> will also need to get that type of modification.

Yes. For now, the handler is only accepted on sockets with software
crypto in both directions. v3 will say so in the cover letter.

> Uh? There's one tls_tx_maybe_update_key() per iteration of
> tls_sw_sendmsg_locked()'s loop.

You are right. I meant no indirect call per record. v3 will fix the
text.

Martin
