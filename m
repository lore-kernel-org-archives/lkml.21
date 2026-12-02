Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229679;
	b=YknMMfxfp4xhJO0RYvQPNkC7jCWq6cjp10gTF6+tne7TMD6ieu+d0iLhnzuVxy1hMw4q
	 rQpkaE986kywujfLYO3ANtEJ6uf3d1KMo8hVMet4ycumHHB4V4hivwsRmS/FVZkqUCPFs
	 t9QUOy+Nu9v4Yd31INQiifgztUL59yOVIUvdWlS6ISKaNZptnUkiu7u6BZ6MG7J54IFFK
	 ttJOQLv1kmCzAbwyzsuzTfyUaaDFWFNNbzca1jkeQl0ANPR8uoNt+OXGDySUCmxxPJh1R
	 YYAcEVji3YE9Vl7EgVjowHyPIHtdgHsIT5xBujy0iTYcR8Ya6ytsm0Stwyb6kv/QFoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229679;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=AqQ0+9aD43BYPzdF7ffUcL3OkihBnl0dC3O9Wg3MbFQ=;
	b=mdb9R+lIZ0/wRNrgQ73Mbybh9vbXr0lMJsXcZWBWigzQqBqTVEU0/+Q6dyEM6tuplVac
	 TW+sIxX82qr9xfKHXDbNAEdlu8gYYO+xNAdL6AHundTyx0EVtcCKQicrgZd8mMFNXETV+
	 rYeqJgNq1AWyAeop9VQBfMgqUFNViBWtLmmidw/9CeintA2e2Bl2v6hptcr/Q4R7ojDLl
	 mVChU3l+wr/A3CGIpCTaEiIeepVv0LT1oZHgj5AwC2khWmVuAnRK43g0JFj53jv7kG55b
	 6ZR4iAXDGim1d/KuMyLO9Al9cTnlmj0Xffp3/o04Egbh4yfcnXmFLnCOwtaUnfoLeHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="f/sKIdV8";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PT8uracX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23E5606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F23E5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f/sKIdV8;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PT8uracX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796229677;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=AqQ0+9aD43BYPzdF7ffUcL3OkihBnl0dC3O9Wg3MbFQ=;
	b=f/sKIdV8HvOshmaHbTnbCDrbzRepkam9+YFvwBt4g83fKZ4QDmGvMCGp+WlkXC4rzOmisx
	H0q/ZSRDviH6J8UP+NCzIDUgF71BOzIeHjOECOeAxacSGe55DuyaFVfkZ/BJm17qj67C85
	3aa6U5bAaWq7HEp8G0RGcHNLrOlaON0=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-265-fKUU0Z6aNXChPqCgo1obiA-1; Wed, 2 Dec 2026 16:41:16 +0000
X-MC-Unique: fKUU0Z6aNXChPqCgo1obiA-1
X-Mimecast-MFC-AGG-ID: fKUU0Z6aNXChPqCgo1obiA_1796229675
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb8da397aaso78925e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796229675; x=1796834475; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AqQ0+9aD43BYPzdF7ffUcL3OkihBnl0dC3O9Wg3MbFQ=;
        b=PT8uracXCa0AlYq5Mzf3WaUcScHzq4jDzN3g4z1FrsZsPQrTLSoxs538nv9fFLg9Gv
         E1s6GQU1AQ0IqgB5zgACF0+kl+2WyaVe3+fAPRcaWvv88li3WAXLGW6aYelhuYKVoj7Z
         Cw2ntrgQ+yj/HNnRRYvtq3b2TVdzu1a3broq9TINn0XSFEM1N8UDk/q6R6aaCW1QYz6F
         wijTLEgtFnf+OsMC2rkkFWUr5hRYWaRoy9kLx5/lHpSPvlOTixmagqShvaXFXYOnAY4L
         EU3m3uJzaFfGFyVGoTgAJvolNZurK9x7Ww/AVMzm1tHd1sa34GT+WR4zPrfe8svJtfxM
         gh8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229675; x=1796834475;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AqQ0+9aD43BYPzdF7ffUcL3OkihBnl0dC3O9Wg3MbFQ=;
        b=0l8sbTLOAaUBr0rDFTMBQ3MdJetPB94yX7022ns0yVZW/CuwTei6BgKY+5pK6+nwBN
         /wWoZngtON7ZYsIbPTzE3fZQPEGCV0Ewe8tVGHIs4PLk78/ipP/FojYrRiMQlG0qkh96
         DA2b1dzuDz0MS2s1/ZSiPlN/7jnjlc/cdsWjaBu0863zIxWjk92srYovY3Q+/xdtiw2w
         sXCkqv7Cxq/XhBrhrt1jjQHfBw53X04CsJGa4Bfqahcr6GOk7YM35ZJwUapnvt0NlE2Y
         CR9O991QmByNe1FTit1jBcdDpxffkQbNtJzU5Wi73JOn1pGXWB6IgwGaa0P1z0FiFb58
         wZng==
X-Forwarded-Encrypted: i=1; AL+hErGp9yrn30c4PV/4WrES25MFr6PGCAk6jzop6Tp64hnmNVgNaqXOa1Ej/I5QrKcBP1n27A1BjgPrKsWKZfI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vrNwYkhMTo1x4OU8y5CvPN7p9xT+pGZ4DLFL0hYSgmVYivCel
	+n2hKPJn6jg/o3l9jTYd9xrxPCL/PG9iwSwI24BA66bQB0hdtpDYLX3W3nnVNRJNGHGINYaZtgL
	5HhQ4HnDUJd37TLzzxNhhWMQgimpmeNlyrtz6MjHVP9KTqMxtak/8GldslbymAAGE2w==
X-Gm-Gg: AZFdTZdgs7Xtky8X3i+0n3e8nLn+hXXKmit5+U8zR4tEX+FWuD5kbnI6JJVgAVaxeR6
	CLGiLeS6iHgv0HsBP7YkZgkLg2ku42JWPyTXmXHho6WrEYlZwP4ibYsbBxo9bMpZQmIJAY5QDo7
	/nHViS0FsospumBuGtcE5lkLo11/fg6oPEt6u3zYMH/L3NwLT4I/TjE6VK+lGzhG542375yUiGv
	JNyv8TqXkZTzPNFJ9npvr7d7w30dMvd+Xb1r1dtETrQMND5YrlIoPKbY9sAOFGDrMdsW/lMpRTx
	w3/+aP2GGyzunqsoQrjvPeu8EY43j3iiH1FAnoMp6+M6nB/UEHRB/5E4XBKVbbqrDGWQwmMduw4
	Nw4KtcmDD7oEXsEzC56FplyaXC6cRNs9R7kbP0HarH6KTUfAT/ycYjSPXPSQquG7lt7TwlLBt+p
	DcgA==
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a59 with SMTP id 5b1f17b1804b1-4bbdb7730a3mr29617115e9.14.1796229674826;
        Wed, 02 Dec 2026 08:41:14 -0800 (PST)
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a59 with SMTP id 5b1f17b1804b1-4bbdb7730a3mr29616565e9.14.1796229674457;
        Wed, 02 Dec 2026 08:41:14 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1747955055e9.14.2026.12.02.08.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:41:14 -0800 (PST)
Message-ID: <7d3ff99e29991dadc6630acfb2dfef867334c66d.camel@redhat.com>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
From: Gabriele Monaco <gmonaco@redhat.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, 
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
	 <mhiramat@kernel.org>
Cc: Nam Cao <namcao@linutronix.de>, Wen Yang <wen.yang@linux.dev>, Tobias
 Schaffner <tobias.schaffner@siemens.com>, Viktor Malik <vmalik@redhat.com>,
 Peter Zijlstra	 <peterz@infradead.org>, John Ogness
 <john.ogness@linutronix.de>
Date: Wed, 02 Dec 2026 17:41:12 +0100
In-Reply-To: <DN9PPGBRV63F.21DUTL1IQVKIV@gmail.com>
References: <20261126130004.127155-1-gmonaco@redhat.com>
		 <20261126130004.127155-6-gmonaco@redhat.com>
		 <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com>
		 <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
		 <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
		 <08aa4bd5bbe71cd546f17fa9240154d7de32966f.camel@redhat.com>
		 <DN9PPGBRV63F.21DUTL1IQVKIV@gmail.com>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-01 at 21:25 +0000, Alexei Starovoitov wrote:
> Porbably no need for copies.
> If your names are in rodata than __str suffix on kfunc args will do. Like=
:
>=20
> =C2=A0 void bpf_rv_da_event(const char *mon__str, const int *id__nullable=
,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char *st=
ate__str, const char *event__str,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char *ne=
xt_state__str);

I tried that but since the exact rodata string isn't known (I do something =
like
states[id] with variable id) the verifier didn't quite like it.

I'm not too familiar with the verifier so I should play more. Or I can prob=
ably
think of some other alternative. (e.g. let the kernel know about the list o=
f
string in some RO variable/map and pass only the id). Or again, memcpys.

> > If you don't have anything against using kfuncs themselves and passing =
a
> > bunch of (structured) strings, I can start drafting that and see how it
> > behaves.
>=20
> No objections. I still feel you're too attached to printk-like output.
> You could have used existing ringbuf and passed binary data to user daemo=
n.
> With event_monitor(state, event, next) you kinda doing one step in that
> direction.

Alright, fair.
I'm going to try that way.

Thanks,
Gabriele
