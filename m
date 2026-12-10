Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932920;
	b=VNKV74tuv4wzl81sG8myL0ChwURXNS24BI8mDUJd/fvraf6MIAfWEmIAcrIXvqQefScI
	 9wBnc4NOqxU0JmYVkSCZmUFivUjd/Fdtm0ASGvxN4I8Pdj6/uMAvKBXiKUYuQ0rB5iS+p
	 /H2TSEtjDryJ5bD8GuyiiFmlSCznCbrc9Fw1vukGajimhTANb4jDEsckpF0YFWUG4TFHE
	 irntWhT4sfjnWxIAsevxzEziprYYqQYkv6fguUslZgrpyzei9moO9iSR/zPQkm6+T8ovH
	 GlRLLWDLyd5QnyRxZXLRWrnirnjt7/xgJJCNWSH4rTaWtSSW9ziduthmcz0d5H0ekgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932920;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=hy2xXJPBcz8OK+OWlf7pkhuU0N2ppqi9PFiWIMFq3xA=;
	b=Gy8J5PDmUKxXKKk4jnTdn1/SAlQDbysRtQXNyQxqcXCaYbXS+ewa5WYYxLZTTwq6UNTl
	 o/FoGhsBVB3GPZwSYO3nbSNCl2myl4ognQIW4ju36L/1nXVum7oY0WkFuS0PSTQX2LOax
	 UsaFZlhzi/nKDl6UpPPTtreq5T2PjKw3LVZOOc1knvGfSNxUOfKn/j8sMtsV5/qneZ0vr
	 QSfD4em/j7dULaym9NjjFV/w3qsRPQX6SATSH1UAWq2ByyxYRS23u4YtFW7aDvv0lOdTO
	 7sTSWzNp+vf7VVASWsBVQky/aXa07WaViowBkv5OBStL2nIF47OqyDvk6R6xqW/6YtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eYOmkeDz;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F2ySw3Wl;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB21606A685
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EB21606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eYOmkeDz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F2ySw3Wl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796932919;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hy2xXJPBcz8OK+OWlf7pkhuU0N2ppqi9PFiWIMFq3xA=;
	b=eYOmkeDzv5EhmI8EAxs004xeOsTZ4cDRVCd98bBTaWZRD63RMsvS/ui8TcOjyMhJnN6B1w
	RrT8SjVbIOhJ2x96NR2PCUu56QQXKVYxtcEGhCCivFFycWB+7w/zz6wH4dgr9Grln30y8h
	bWHdw9zvGSmV6K3Z4OHZkt/i8PJ41yw=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-114-iNlnZVzRNDS8NFypdvIYTw-1; Thu, 10 Dec 2026 20:01:56 +0000
X-MC-Unique: iNlnZVzRNDS8NFypdvIYTw-1
X-Mimecast-MFC-AGG-ID: iNlnZVzRNDS8NFypdvIYTw_1796932915
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so131671eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796932915; x=1797537715; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hy2xXJPBcz8OK+OWlf7pkhuU0N2ppqi9PFiWIMFq3xA=;
        b=F2ySw3Wlzpb485n9kJE2rdCHi6ZtJC6WFG52XRFACxK/mMgbFNfO53MuMTxwIFga4V
         GKGQFP2eiMqkEFQN93QNf2IcExi1Bn55WW9Y2ng+quwopVdI4VGcWOk/QboebCRXx4MP
         1kYnt45aAoiW16ACkhyZ3lFUwiclupbkBQKDGJK46CefSR0z0Rk/i9/FFm4uTrFG/ht4
         ejS0f1HnzE/mwK0X8i7PTcqtc2UjCuiD84228mdQwtKJXo7ZqU5aYFOnaB14RpWaAJR5
         EvjCFXbYdai8tn6PWA1Loswx+mOfhrKpQ/UD8qvLMIF1nntxX5YnI/7FycMotX8/+zxq
         yzpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932915; x=1797537715;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hy2xXJPBcz8OK+OWlf7pkhuU0N2ppqi9PFiWIMFq3xA=;
        b=ebOcvN+UGxxo9VYztID5vk2klPK8v6QlsQpNDD2kjBTgbzzI9VY4GwuRgOsOUcQkga
         8AHIX0G0DeIP/Vz/zB1hiQdKVntPEmcx1tpFMvC9ZDPXqR4XKmcCFk0X4NN9FLrqGlIi
         rsF8E21VVpXSkjogsV11kMeRFwgQMuMJPtV2wB3Fpks7Z6vKJy0e+bpv6Yo5ovXEQGGo
         4Jo9fTsJb7E4P4JA3OWYlNfYaFH3kiv6hL3V7gLHLCwgz5PY0h++LAPEx4NrrblJYfs8
         YZ/WhGrQEi712xdS5OerwyQ12oJcy8x7Q/QgtvPyf7zPBPJKraD4ni+5CX1Rn5e0ngX+
         UPRw==
X-Forwarded-Encrypted: i=1; AL+hErHFhupfXUKvWwupQJJFhWSQWEdrPKSdNy92faycYRciAIxQWB3981QSBowDedMi0hPRNQ0iq7YdE6xVANI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCaAlX6AVTq9WBi1nTxIIZwHEsm1iRJb4eihjOaOrNMpe4+yDe
	vOwx8DU0vz+7NZoh9YuGvjRTNvn6iBz1C865gM4RCuj0DOvAKNhmgPlrqdYsZMtwODNkselUmWB
	UY+k14a3Fp7mQc3QoGR/LcnkErL2hN+hsF/ZbUNtQcNYu9tO+UobtT8NYgMUfwBEXAA==
X-Gm-Gg: AZFdTZcqcepBrcv+8lqxLJt41aQL+1In/ADPLFh9mcLxZouQcu9MIWpuycqNnD1dHV/
	u0+wmXLkAYF4S1UqL3N/vR8CESYClQzBb9oEMxzVVUEnVHNvxLPSsC/79uOpR96GobYTCgz5KU6
	O0U+ec0cJy2vPQAHifMRhe2Mrx1yyPAoojiek0rR+xhPn2rQMRdc+1OGZu5fjsINfAkijvlWx27
	+s9HPzjtC7lkwsCsQD3+oIdKipmMr9JQghlfimC/xksoZ7QWry4GKgwa+9EAiGlptUSgDgCKdE/
	c0RfxICyQ1G1raiOPFqUShi425CNgzP9WXw15AIl1RcO+eK5NHBO2j8DgscHxS7PaW74IR2Au45
	SeaHtuKC7TxzYQhBa7xYWJWjZDw1kLSs4ZYhzRmrB2pCVB2dhY4c5Z1v+FuI14WNnKrgP
X-Received: by 2002:a05:693c:880f:10b0:386:d466:51f1 with SMTP id 5a478bee46e88-389e39d633emr93357eec.4.1796932915094;
        Thu, 10 Dec 2026 12:01:55 -0800 (PST)
X-Received: by 2002:a05:693c:880f:10b0:386:d466:51f1 with SMTP id 5a478bee46e88-389e39d633emr93322eec.4.1796932914402;
        Thu, 10 Dec 2026 12:01:54 -0800 (PST)
Received: from smtpclient.apple ([24.5.221.194])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e3558c7dsm444075eec.11.2026.12.10.12.01.52
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 12:01:53 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.100.1.1.12\))
Subject: Re: [RFC PATCH bpf-next 2/5] x86/fpu: Implement user SIMD register
 access
From: Derek Parker <deparker@redhat.com>
In-Reply-To: <3fd65f55-2656-4c9e-83bd-d0036ab57e13@intel.com>
Date: Thu, 10 Dec 2026 12:01:42 -0800
Cc: bpf@vger.kernel.org,
 ast@kernel.org,
 daniel@iogearbox.net,
 andrii@kernel.org,
 eddyz87@gmail.com,
 memxor@gmail.com,
 tglx@kernel.org,
 mingo@redhat.com,
 bp@alien8.de,
 dave.hansen@linux.intel.com,
 x86@kernel.org,
 mhiramat@kernel.org,
 oleg@redhat.com,
 peterz@infradead.org,
 rostedt@goodmis.org,
 linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <D84DC964-B60D-451F-B9B0-F60D2441632B@redhat.com>
References: <20261208213000.2441599-1-deparker@redhat.com>
 <20261208213000.2441599-3-deparker@redhat.com>
 <976d3d02-f650-48e3-ac15-79f15cb8bb8c@intel.com>
 <0C0F079D-5C75-4817-930C-FFB061A35426@redhat.com>
 <3fd65f55-2656-4c9e-83bd-d0036ab57e13@intel.com>
To: Dave Hansen <dave.hansen@intel.com>
X-Mailer: Apple Mail (2.3901.100.1.1.12)


>=20
> On Dec 10, 2026, at 10:04=E2=80=AFAM, Dave Hansen =
<dave.hansen@intel.com> wrote:
>=20
> On 12/8/26 17:59, Derek Parker wrote:
>> Sorry for the mistake, and huge thanks for the quick review, which =
let
>> me catch and correct this.
>=20
> I'm curious, though. How did this mistake happen?
>=20
> For you, this might have been a one-off. But maintainers right now are
> seeing a collectively large number of these kinds of "mistakes".
>=20
> I'm wondering how we might help contributors so fewer of these occur
> since each of them takes valuable maintainer and reviewer time.
>=20

I had this original patch series around from utilizing an agent to
quickly develop a proof of concept on the idea of reading floating
point registers from an eBPF probe for tracing. At that point, I had
a script which would send the series for a quick internal review and
sanity check of the eBPF side direction. Once I eventually continued
to develop past original POC, removing the obviously wrong FPU /
other low-level code in favor of simply using existing higher level
functionality already utilized by PTRACE_GETREGSET, for example,
doing more refactoring and cleanup, I intended to send the newer
series out for a more formal yet still internal review.

I am a new kernel contributor so I was wary of formatting things
correctly, signing off correctly, and essentially trying not to make
any faux pas which I clearly ended up doing anyways. Due to an error
running my script to send a newer patch series for private review,
the wrong series was sent out for real. This is my first contribution,
and as such I am building the muscle memory of sending out patches for
review correctly, whereas typically any repo I am working in would
have the flow of pushing to my own fork, deliberately opening a PR,
etc... Not making any excuses, but I will be sure not to make such
a mistake in the future.

I appreciate that it takes time to review patches, and with more than
ever coming in lately, there is more noise, and I'm sorry to have
contributed to that. I should have caught this earlier and sent a
reply to disregard as to try and prevent the wasted time in reviewing,
as I would similarly have closed out an erroneously created PR/MR/CL
to indicate it was abandoned.

I have sent in the correct patch to the correct set of maintainers:

=
https://lore.kernel.org/bpf/20261209182601.2492487-1-deparker@redhat.com/

I'm wary of filling people's inboxes with even more noise and replies to
this thread, so I will end again with yet another apology for the noise.

Derek

