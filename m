Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854403;
	b=GqCG/hCGHWKlrrrxKH9mOPgI2EDWYyJz5unTl6AsIVZ5rO/3fApDM3QtWsN73rwvpkWD
	 P83+pqX/AXd5WmI6EQC+NNm8Vr8/HkMWB6iUiyGj71+Em4jnFlgaoBNXzajrXcrdGKJ+2
	 9jseg+gwZ+BcN4N49M+QXJ7YVLb4GS4WE0+Wh4C47OBsmxRrbku3L0pWnqRXmnE3TbO/U
	 BfLoLNLqKKvETUpsJxyyRmsBTXLZvhnH3jnz8haBE3rd1LBeOQFleA8GHR5f8lAngdz5w
	 YpuSq9EJNgm81Ofs8RtR+BmtyRRdU2rdu9XP0qEv+wBPDv+msgnCS/K6wjgBGezHtJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=ldqJQfTaWYplhmTNckHGSK18++67BNZGpU0EEkUz5yI=;
	b=dbc4+R9N+OKtdJDtrFz4euuxZcYUNalxwqPb88erkxLMsUNr/SZlw3f+vudxyMCnjHzH
	 t5zRZF2d5G5M+LddPXS9DWbhQgF9xeyubm3pEHquUqtvHe4kVY6I47sJH1m3Y+vuF/FvM
	 S046sdoLHJailzXr0uEWQ/3ddtMzCt/Rv9mjr3ya8RRjIOgH5I1sb+JBRpfiJeEkMQ+SR
	 7nIcBfyHW5IlgGsjlADD90W7qLQHCDl+MmF/mG5u0lRPbNtuhmfqX9BFBDaROiY9PeRAa
	 PhNMp6/+C0Uqp1lftP7LpA4rlz2n8W5rCH+jkwiTpGcDLxCLRRHtSjyFF1AtoxQRGlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4zsEpO4;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D900606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D900606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4zsEpO4
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so698015e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854401; x=1798459201; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ldqJQfTaWYplhmTNckHGSK18++67BNZGpU0EEkUz5yI=;
        b=v4zsEpO4iK4wBAlFCVFmpiMp4/qyDHXGiw7pGkzs38DqFJ//iZFS3US6TNqIfVdcOm
         rKIiBG12mZSoRRO2rXwy0AEKXcUGH+UaoQ0Ti9yGeAWxm/hckfQb+jN43/nvHb6Qw0id
         KDDIwqM/9CCCcqfF+G9MZuPY9EGM4PkXtq+bhH95M/AE3zDaimjoO9FtnGBjvB4L4ZqI
         s12CZrP3t9r9QiLQLJ+bJI+/ddh3no3HKjsQbpVWr8EVY5yLJl4kk4rpuPFnaBlC9pAt
         W7DeAUjelDslWp0AwyFPFDcC/LbXDrz4+tLBHfZGx6i+9ShT8/00GrYBUlDbFxoehRUm
         kbKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854401; x=1798459201;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ldqJQfTaWYplhmTNckHGSK18++67BNZGpU0EEkUz5yI=;
        b=ZmZn7evhhrt8TeBS235+wMuH8alhHMkEGLSHPxWLouciMf1amRNGyuJBwIxbhRttwQ
         dG0NRuNxFNR/ecR7ZNrh4oiGqzWX+/K0rwFPjksidmWwb6mdjopJXaX0zw02sx8hnes3
         S9qWKd83wElTu+KLIaczTtwt/BYEn2GDy403t3ErWM0ok1WpKfI9YbljtYjAnJP9TnKX
         6AQVWeWlbX1VTfpW/0P6Wg0dwKQB0fDL4H/VSNZl00IH3vvl/fWuHpMAXt5FcyajPddf
         E4jjeSNx7+K8RQyYgGjETtMBlBreX344cjpLFsBAbnwL85IOKXCZRA9xojwq2lneOt4r
         lGJQ==
X-Forwarded-Encrypted: i=1; AL+hErGmci+Q0O/ErGFH3l1bSy9F0DmTmwu0uENC0FnwvdlDHuIHNq2g1jUHT6pc6bH33dSw81M9acn7/FvkBr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF37Bu9/ePdRGAziRX6XHXOTZi2GfN8R+y0A96/EwmpMO0Rwwnv
	cLzMVp4zYvCYE//8T0D4vPvNLQanOzGFmx8zugN0ks/KB5s+sgxkAm0QRGqYXw==
X-Gm-Gg: AZFdTZchZPNJzHOll7HkEIguXnshNyNmDUK+7ML6CGBNEsaQvBCJlaJ/+gLIckzuMx4
	BSev9sgBzFy+U3GhHZ/+DiTptZFE9iluR8r1Gtgxr0GttejrUAdoITabgzuv9g9+zDqayqePnOK
	G2zzI89E6pBH8xCNlYMSUu6q+GNoJ+0dapj/loBOzOyXdx++xWhZF2YaQb/E+63fyO/kb+0LyAK
	cbNqsVnxEYv+EWNwLjsd5xwXS+id1i8aEKY3EIFNvbJqejCkvEZsg3BvnEz2KEbJcOI4s8w9da6
	Alwj8BLEZ204YwT6kjeV8TAojwYs9F89Hda6QlJfKjP4XhkcSoUsYhklTyNfGokjXnKrm8XRPGq
	luvxnKTqbWpj0yTf+ORzuarYlk/pcYGW9BoKZX1l2uxc+CAwC7PP8Hs+wwY7nztdVDKNQktyvzk
	biYuOfBqUOMdJHZncp+LAN388R7/V+GWr+e0y1NC3jxAlykf5iCUYWpKid3POFXZZFKC7tH92cV
	mVVAh23uk2GIox29wg8PfedGORvEcM4RIFy6RqkblUoCBVluz2dx1tVST8wyhHWsNTjYhlf6a2A
	wFiuDCKH/fbAzUuSFvoo3R7WIUUdIIvexuKpvaTBr6wJf3a42FPbiizMb0uf2Kc1X69nAKULfrQ
	=
X-Received: by 2002:a05:600c:678c:b0:4bd:c62f:a9be with SMTP id 5b1f17b1804b1-4bdc62faaa7mr35347005e9.9.1797854400608;
        Mon, 21 Dec 2026 04:00:00 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de66esm16087885f8f.39.2026.12.21.03.59.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:00:00 -0800 (PST)
Date: Mon, 21 Dec 2026 12:59:54 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 11/27] selftests/landlock: Assert helper results that
 are used afterwards
Message-ID: <20261221.e385d3cb27d8@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-11-c52f23f7ce33@gmail.com>
 <20261204.IeToh1phai9E@digikod.net>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204.IeToh1phai9E@digikod.net>

On Fri, Dec 04, 2026 at 06:07:35PM +0100, Mickaël Salaün wrote:
> On Wed, Nov 04, 2026 at 10:08:57PM +0100, Günther Noack wrote:
> > Some helpers check a result with EXPECT_*() and then use it:
> > cap_get_proc() in _init_caps() and _change_cap(), and
> > landlock_create_ruleset() in drop_access_rights(), create_domain() and
> > create_fs_domain().  On failure they pass NULL or -1 to the next calls,
> > which then fail with misleading messages.
> > 
> > Use ASSERT_*() for these checks, as create_scoped_domain() already does.
> > 
> > Signed-off-by: Günther Noack <gnoack3000@gmail.com>
> > ---
> >  tools/testing/selftests/landlock/common.h                    | 6 +++---
> >  tools/testing/selftests/landlock/ptrace_test.c               | 2 +-
> >  tools/testing/selftests/landlock/scoped_abstract_unix_test.c | 2 +-
> >  3 files changed, 5 insertions(+), 5 deletions(-)
> > 
> > diff --git a/tools/testing/selftests/landlock/common.h b/tools/testing/selftests/landlock/common.h
> > index 6c2aa913ff11..a662a68bee7b 100644
> > --- a/tools/testing/selftests/landlock/common.h
> > +++ b/tools/testing/selftests/landlock/common.h
> > @@ -55,7 +55,7 @@ static void _init_caps(struct __test_metadata *const _metadata, bool drop_all)
> >  		EXPECT_EQ(0, cap_set_secbits(noroot));
> >  
> >  	cap_p = cap_get_proc();
> > -	EXPECT_NE(NULL, cap_p);
> > +	ASSERT_NE(NULL, cap_p);
> >  	EXPECT_NE(-1, cap_clear(cap_p));
> >  	if (!drop_all) {
> >  		EXPECT_NE(-1, cap_set_flag(cap_p, CAP_PERMITTED,
> > @@ -91,7 +91,7 @@ static void _change_cap(struct __test_metadata *const _metadata,
> >  	cap_t cap_p;
> >  
> >  	cap_p = cap_get_proc();
> > -	EXPECT_NE(NULL, cap_p);
> > +	ASSERT_NE(NULL, cap_p);
> 
> If _change_cap() aborts during cleanup_layout(), we never reach
> audit_cleanup(). Could it return an error when cap_get_proc() fails,
> so teardown can still try to clean up audit state?

The intent here was that we don't accidentally continue using an
invalid cap_p pointer going forward, but in this specific case, the
functions below are dealing with that possibility gracefully and
return -1 with errno EINVAL rather than dereferencing a null pointer.

IMHO this might not be worth the hassle; the condition here is anyway
only reachable if malloc() fails (I read the libcap code). -- I'll
revert that to use EXPECT_NE().

> Also, cap_stacking.two_layers can pass a negative FD to add_cap_rule()
> before checking it. Could you check the FD before adding the rule and
> keep the check for the FS-only branch?

Done.  I'll make it part of the same commit.

–Günther
