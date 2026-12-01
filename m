Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139743;
	b=EGJxAGdwuQXva+ICZVhiZNlLiKf/puFUUAC7Td5EuowtR9oFm1V3IYMXNPE+Hs/onbi/
	 zBRHM6JSv9X3zehfgeq8Dpf80hVslYjRnq/jYyKGjPb3K0J5+IQoL3nAy4yi7vt4EeB9G
	 63sds2uMahfIknVe7xxUVOT+zS3zIsoHewIvtYO6Rndi2dzB1Jd32PU2VGhq9FJyB2aqI
	 elfK2gViLHEs6Y67zq8gnXhlt8dzsC4KdqkRr1lsQ7ClV6D/ZJDh/61pQHG4xIwOXUkx6
	 D4xtrFMHxxln5atSeJMSR3m81vWlpk1Ieh4+eCTnXIwjvND3AX4SoYb+rRU07we4Ezw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139743;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=SHzXKZT9gFcAVYxFAXbZbfU0BpgwM2tTznTQDpJkWFU=;
	b=iopurvOAZnxc2ZKla9rgfB867X3KE2lzH6UYLaMQn/2Xm4tfy/15qD/96J4ScnQ6Wgvg
	 EPPyiro8/CcYlBhrEihSKmjzPFK+4heithL/fftqS32sIRQu3WMuZ1vmWH/1DHtEq/vaY
	 zgel4QtyYuxnzzeIFr1/a6ZcTNvTkwqWGUTEKl4hT9ziyjKz3YdB7+SmkhrIHJzNI4vey
	 oD68YoxbIjbuiY29gIERObEF5DzMyhdMX1/Kqw+jtbEHwc47453Uhw2oV8+vHbzCUUMyo
	 bUY3Ogtnt9wRYBzlMue5r9m8cldaCTd4rNsdLxjetoE4sxIQyGAcW9/DxbOXvxjRvQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JgJ+jH1v;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UHHfJie+;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5D1606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF5D1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JgJ+jH1v;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UHHfJie+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796139742;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=SHzXKZT9gFcAVYxFAXbZbfU0BpgwM2tTznTQDpJkWFU=;
	b=JgJ+jH1v7T3QAJXvYd9km+XkKKQhUNOkzrmC+k+TdCSgSE48nFW1WWkowgp+i5IOBafD1Y
	yB4yA1wsftUmi005k57xHJDdN1QLU9PRQKVMgmLNQf+NXqIgpneiR0gVOe5EsiSkucEFVK
	MdWUVXKkC+uy4hGiJnXobUEdkbG5/f4=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-346-q-7rtxfYOfyzcOBW3ArGBQ-1; Tue, 1 Dec 2026 15:42:19 +0000
X-MC-Unique: q-7rtxfYOfyzcOBW3ArGBQ-1
X-Mimecast-MFC-AGG-ID: q-7rtxfYOfyzcOBW3ArGBQ_1796139739
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48e011829easo7209505f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796139738; x=1796744538; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SHzXKZT9gFcAVYxFAXbZbfU0BpgwM2tTznTQDpJkWFU=;
        b=UHHfJie+oFhaAcoUBj1JFoK8CwZ1H5KBKVTIqKT7jmfldXLII6aeE+wwmqLO3l+hG+
         7NcYkJD510fydzCx0Sqemkz3iRvjbcwztLILINRMQ3Gt6tKhn0bqIemtczrtNuMzKLVX
         QiTaCPxKnYdxpUYb2vtrAsAjCzuRaIAvrWxAr42QYMDSby66+/cTpm+Ejkippne8uB1r
         fFne4vhsVxzmOYd80EzTttwJH0XYNz+/uzoyoa8zyB+74ZDAnR9WkY41LwYRLLgK5xNL
         rZ46xauJ11I3S7xx3tBW8FFRdqwoWrP0uRftu+g2LGAzTPkmRxBWHJdRqkoeAIVayobx
         Nw/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139738; x=1796744538;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SHzXKZT9gFcAVYxFAXbZbfU0BpgwM2tTznTQDpJkWFU=;
        b=BcYCUDayuG7KvJTVsPRh+aUq5tsiLIu0XMu5FkN9LOaRs9UdRdGvOOEympiklxck7J
         s7p8aZ/EuU5OMYpKwGU6vH45Rm8+b1RnfB25usQysEmLLvW44vVMhDRaSfah+lecQyEz
         69/gFUunL+pTfoYpEjBAAyBfgKPa3dCWxJ4JE11CN1vJA6xJCbOegVZzEwG3FXBTgJAs
         gotbqna6m4IuPrDUVv7bupd3QKp5oT2zc5hgNj4OvZsClmwQRETR3DxdKAGki7GdneYH
         vbcfy2bzNVMXkmo6BtXcNKnUh5WGQXV/b5PeTBNj7Ru9UPNG2CZuj5h9myKPyeRpIHCY
         auSg==
X-Forwarded-Encrypted: i=1; AL+hErHWkdCEmRa8s5+8tbtC64xonzPsEbjr5npLmpJ96+aUHCzuMaFOSuYb85Z0NeoJVMBMQ3dTZ1dD0OpuMy4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+NJD50YwRhKdMS1gvCkHFsHryyPVoArT2ZxQIlt2ZmnMpRa7L
	sOLD9iTXBF7Mp7+GVPdLfVWnTKZO9UkhsSc92RBYORJlqYP0enPlhY6E8pGz+17PGGYNmn8dWbc
	6zxvYzebS6qSWfWJROoia/YJMeNWJl0Jvt/cGU2VGQ2L+70goaatDgZURQ+MhFFrIGw==
X-Gm-Gg: AZFdTZdeF8vdew9NcKE5w+NjHRGsodOMOdp8XW5O9jiWxVGvIp2jiWT6ClpiVA116/v
	AA1Dv2IwC5+NrZkoaeg3z8QbcQNerMqQbWirFP7A8YS1lLKM45WIzPX3NU4W9py2wyiikqoHkKf
	SY3HvuTKcyOTMzEiUe4nvrMj8Zx/NtILXuSWMWtgK8Juc7uM8xTQSn0iu/qr4dGyrE6DAj6szd4
	pFxXdQdcl2DfEi6Yhyu+dk/KiHe8RkNhfRi4f9OFhSjq/WkgNCECzWLJC2I1UQVMNNREM1kRs9o
	Dxu1/IYN/9eC3HbzZTFBshEE5cV3IqGwwwgQ/kBSxHamMhAuIPAhbqXsvU2J/OaTdXKY4GRaOm/
	jx8K8C0HMKg1a+9gfm8HMJMyOQ+V6g9ymknv0cFOOluGFpC0NtcXgyq+9cYNb6wRHk34fMj6V4e
	dGYA==
X-Received: by 2002:a5d:5f91:0:b0:48d:f9dd:e3df with SMTP id ffacd0b85a97d-4abb386134bmr67452932f8f.18.1796139738628;
        Tue, 01 Dec 2026 07:42:18 -0800 (PST)
X-Received: by 2002:a5d:5f91:0:b0:48d:f9dd:e3df with SMTP id ffacd0b85a97d-4abb386134bmr67452889f8f.18.1796139738246;
        Tue, 01 Dec 2026 07:42:18 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe48sm65909889f8f.23.2026.12.01.07.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:42:17 -0800 (PST)
Message-ID: <08aa4bd5bbe71cd546f17fa9240154d7de32966f.camel@redhat.com>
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
Date: Tue, 01 Dec 2026 16:42:15 +0100
In-Reply-To: <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
References: <20261126130004.127155-1-gmonaco@redhat.com>
	 <20261126130004.127155-6-gmonaco@redhat.com>
	 <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com>
	 <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
	 <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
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

On Tue, 2026-12-01 at 05:06 +0000, Alexei Starovoitov wrote:
> bpf_printk is based on ftrace/tracing/ring_buffer and it's definitely flo=
od-
> proof.
> Last time I checked it worked from NMI and from page fault handlers where
> normal printk isn't an option.

It may not break the kernel, which is good, but if rv floods the ring buffe=
r
(unfiltered), it may as well drop more important events that relied on
bpf_printk.

Another point in favour of separate channels is that it can be interpreted =
as a
somewhat stable API, we can attach handlers to these tracepoints and implem=
ent
some generic reactions.
Having to parse bpf_printk works too but is more brittle.

But I agree, in its current shape, the tracepoint really looks like printk.

What I'd really like to have is a structured version of this, e.g.:

  event_monitor(state, event, next) -> fmt "state x event -> next"

This however needs me to pass a series of strings to the kfunc and the only
meaningful way without exploding in number of arguments is defining a struc=
t
uniquely for this purpose.

There's also the other issue with NULL termination you raised, so in the en=
d I'd
probably need to do something like 2 rounds of memcpy to ensure data writte=
n to
the ring buffer.


If you don't have anything against using kfuncs themselves and passing a bu=
nch
of (structured) strings, I can start drafting that and see how it behaves.

Thanks,
Gabriele
