Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797892454;
	b=ixXMn6mj0ogVOPUrKaKeeF23H/jqwKoXJnlA82oghJdFWRkhpLq1aWwu+05+o1bxrrrq
	 lEClK2LMzYBQ2vGBrBI8n0AKH367N924luz+IXUhehK5ZiIMowKhlltWb/lRSsFatKZqJ
	 zH5b+PvEeSU4BUb8YcszgjCKnD356vbukaWLZ6dbEBNWiTfhuTyjxr9zHVYyWrMs1FusV
	 j45Ylh1xJFQnzss10aqbYXIR9hfFL7LusXUdKB7eSenV5Gk4lHvnsbBA6cLIya1ew0DWW
	 VvtUMojCjxNEh3iKveLD98I2TqiB/h4bZLq95dG1M9JLH9kxgDV5vyaX9lF1YNW20nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x3/eud6y/Vf8yN4AzT7eynHDZQA44xOb5ohpM4EKjHM=;
	b=OAX8wujmy6NHgBz9XQFnwsGEI16Wq2kBCCeauYeYoioe9LmKIXvE8lXDmHLvDbYlRrDK
	 pFUkK01i5zjw5MKDe5AvLziaL57BsSQXnxKBof2hMmlXKLrboSC9t6MG97oLezBLt7l5r
	 361PzAzIoRJB0eUGQ00H3F25/tCoGfH3+ueGoVRveJrKTR1jzPsZijNqyCJtUWD4GKVn9
	 nyDi+0jv0gctfJomArqKQnJVmaljaW4W+8sXsmdi9YVRLTWs0J/gcZWujtiMpkDYJQbAm
	 wePl1Q+5dAw4BL4mJm2fMUYoqOsPnVMl7mZVj9nAY3K6jhA6FWtGumLtXxjN1QANd4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mkGyVSGZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815B0606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 815B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mkGyVSGZ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so1917115e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:34:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797892452; cv=none;
        d=google.com; s=arc-20260327;
        b=Kp00VeMf6XZeHpUJz2rzBD5Evwn1Mjfrx8HRpWW4g3v4t1m/ZFpIeuUUBPLWoDpVOT
         Nu1P0QdcHSdGgc2YYxQDbkTGNH5RKy1ulKTTLW79eihqZnIcnRHOSe09lgX6F/Xqar5X
         YbBFuMPXj6s/EjBE/FTQqN5zEb8DV3CmdcSeJ1jWgZYkHr8ZGB8+SJidwGVVXKf1Aaap
         wp+mW4H/JrOWTI8hnb4/4tGsI9FL/Sq1OJCnveqq0IxBgWAj0Mjw1Q1R9euF4e3kw5sn
         +AUkSSGzYjN4J40y/pC5XMqf/kqHyWXAZxXqgRJMW4Brd3OBE0nlrzJ3gAT69VBrGE43
         X9Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x3/eud6y/Vf8yN4AzT7eynHDZQA44xOb5ohpM4EKjHM=;
        fh=PQkCbGs0Ntn9kc0u3l1jY/YRkEk09IRBEdlTCh+CFvQ=;
        b=nXfuyTDbzZpXqO/MXCBVfeGZWk7vw8v+UGRogGlnlV7E+voipxB3WMJm7YEg0UXB+q
         iuIEg8O7p6fdqFGC+y1CsJPNs5uLbqLbIdpdcBXEL8er5t704uwX4EE3N5s58AfwdMr7
         KaSiV5ItrFRAB1GVVvj67uwt/AKQ9sDveFEez9aHkKXQQRufNNiq3unumyj3vE2dsYwn
         I+qg7YLI/aBn0xW/jJ2fYyGTmbUvDm33r3dDjk5OJ1p5a6XHZ8LtLRTucE0i6alRcuOZ
         nAPeHB4Fjud6ZHVGK3luxx425OrtefNdtIP7FCVSRB58W+Ecw4E8ZEB5Wo0qmvZjc3Gx
         WwIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797892452; x=1798497252; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x3/eud6y/Vf8yN4AzT7eynHDZQA44xOb5ohpM4EKjHM=;
        b=mkGyVSGZ+OE9U5iO572ukzviFmxV3h1yWviDKfEk8bQU99JjS51PBG95lC6JrSNUF7
         DOagpwW/LStLDOEBBAKAdxofgzM/vqw3MWhq+khqW3M4TV50hkhcqe0BQwsseNl4lCHE
         7FlK1oDlRGVkGn8tM2BOlw/Rq2WFjJ71EP5rsaVEAwlm4yxaLNJ6spBYdqW0guYD+iXI
         DsFDvRGIlG0GTQlYqbJHypQai7ISz5A4hXZXYcW3RLVE0EehcfLuvgoDcn876hPdO7hj
         4f25Pmo3ua25TkOxzLDNDwlWM4cH3M7aI3elkZwraUwNciLi228Fsb3E+FixrPRs35Ur
         Fbvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797892452; x=1798497252;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x3/eud6y/Vf8yN4AzT7eynHDZQA44xOb5ohpM4EKjHM=;
        b=J3A28m+4goRt8J5aswL0gQzp7RuknmRe0Q3cuiA5DtVxyIOcDFHC20M4aMJ4M2tZtb
         sz4slKqcpsrqAOkNLplQQp6yWAa+PeKWYpB6lUVbcYOjMPEkxRIxA1EOw1e0u/jbIIGh
         qd/Sax2lbjOptIaqBov/s0aBbPMWNyf3+0gCmApc4bRRM44AterGjvHckZMiu/q/AY6B
         +c3bbkvKNDQa1CXI4hSNrM5R55cjeJW4Jdjd0C1Y3uNAHTI2V40a8EMG364BXDI++x0L
         pBucplO824JgTxcLvYIBnVQdmaAPTQUpm8bIioSFloGPoASpJin6kLxvzm5eHYG194d8
         52SQ==
X-Forwarded-Encrypted: i=1; AL+hErGuXly6wVNRC2lmiOnbq2InsiByKXekJCCtMNqBkGKfILpxbKZkcRBnHRN0lcUvT/unL/L26k6WbXceFVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTTbQ/CJzGNrikGfV4sUEh7wBLIcHPgbso0JfjnkoKN9kWcBOX
	5+KXwYbiE4N8EW4eW3XU+APpLZZmqtxac1ZVF46llPr126AAdntj5Vb+f8YuJFdD9RvSH40qsT+
	f5tuvKkJlHo+PwWvBh4gxM07TAsyl2vseJFq1eR8KQPR6TB93MXNqNFBxLgY=
X-Gm-Gg: AZFdTZex49GGex99RWGc21jsKz2SNZSiqZI6mzdM6AJu1xR+FcMOVY1BbsFYk4Jxunt
	SFSr6qLSQz92Mfr/t4ER+RFwp+3kuYOt9dOrQasLPJYyPxyA/RBclNidvl1b3HFRUAxmyTWXUI8
	ai9KR+zkdUce3RKDlPUDTH69koe6qvDXygh2PQYOVhfD82RfKa37DsUZ9u1GZj7zdwxsucy1MYL
	dXsBLDVNXPsp7/ltlxp4qH0Po+ZE1JcM9hlnfHHYzkplnM/CvRAx+0M2suY/q+v3puAzQxeATOS
	7ZQzpG3FZ20hNeDm41EVCYPhJ0+Hb2tSuuW3DmwBuhJqSeSA37fr4bHkuqsxVOuvo3adAvp2RBp
	IFLZAtsGKgBwZl/nYCJLSxiFliK5yv/6coTAYefbsB+wwbnInOzrx2YGMUcWpxKnF4LhjngR0jj
	vVDPe5kSFwsH68UOYMMSSAt/r19/cav2/apsMySs+A5smQzQxt
X-Received: by 2002:a05:600c:4fd6:b0:4bb:7581:2bb9 with SMTP id
 5b1f17b1804b1-4bdcf8b1971mr3710455e9.22.1797892451533; Mon, 21 Dec 2026
 14:34:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209223459.3959288-1-weihsu@google.com> <CAAaw+0XPrRagpm0uHx=Lo5hL9VK6kYpnyt=-3_BDeXvLe5jJDQ@mail.gmail.com>
 <1797546499.250ce2131ecbbea3@kernel.org>
In-Reply-To: <1797546499.250ce2131ecbbea3@kernel.org>
From: Wei-chung Hsu <weihsu@google.com>
Date: Mon, 21 Dec 2026 14:33:59 -0800
X-Gm-Features: Aa3M54ot49eKJYazMDnvF8pKuEtNFOpBySI5kUj5oWkHca-52woPyVpDvayRbeA
Message-ID: <CAAaw+0U6ZYn-nNKs7juOE71UMzq16rQ6BnUtzs1TN7BMUnj+tw@mail.gmail.com>
Subject: Re: [PATCH] ARM: ptrace: return -ENOSYS for user-issued syscall(-1)
 when traced
To: Kees Cook <kees@kernel.org>
Cc: Russell King <linux@armlinux.org.uk>, Oleg Nesterov <oleg@redhat.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	arnd@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 9:37=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> On Thu, Dec 17, 2026 at 02:13:41PM -0800, Wei-chung Hsu wrote:
> > Gentle ping on this patch (+Cc Kees and Arnd since they were missed on
> > the original send):
>
> Thanks for the Cc! This looks right to me, it's what arm64 does in
> el0_svc_common(). And I think it was me who broke this:
>
> Fixes: ad75b51459ae ("ARM: 7579/1: arch/allow a scno of -1 to not cause a=
 SIGILL")
>
> I had an LLM try it on mainline, with an emulated i.MX6 board. Without th=
e
> patch, syscall(-1, 42) returns 42, both with a seccomp filter that allows
> it and under a tracer that only looks. With the patch, it's -ENOSYS.
> Filters that return an errno or kill, and tracers that skip an ordinary
> syscall, work as before.
>
> One more change that's maybe worth a line in the commit log: a tracer tha=
t
> turns a syscall(-1) into a real syscall now has to set r0 itself, since
> the first argument is gone. arm64 is like that too, so that's fine with m=
e.
>
> No need to resend for me. You can add the Fixes tag and a Cc: stable when
> you put it into the patch tracker.
>
> -Kees
>
> --
> Kees Cook

Hi Kees, Oleg,

Thanks for checking and testing this!

I've added the Fixes tag, Cc: stable@vger.kernel.org, and the note about
tracers turning syscall(-1) into a real syscall needing to set r0, and
submitted it to Russell's ARM patch tracker as patch 9537/1:
https://www.armlinux.org.uk/developer/patches/viewpatch.php?id=3D9537/1

Thanks,
Wei-chung
