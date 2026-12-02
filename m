Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796216073;
	b=ecRDet6ML8VS5Io4KqBX3l5HcjHo9sOzqJyRRrbrYYHRF8Z/exx4QPZEIM/2c+J+5/9G
	 utVUjT1sZNDrJ2o+hflWxADZ+vrexNZ/dDnjHsZc/biCKRIRFch+S9bbq0RqhBv6XRr63
	 tSo6jV/LaG1R71nApwhU/8G2NRSoT0Sc52zahLuFnceYvaoUexaxO84qvKX4kK9ebHZqW
	 9xVekuaG0/OoI7wNwriEPgZ6+5zjONR4p15OxF/ka6MXjWaR6UTiLhNcpIB5p7k0UNqnS
	 kOMEoozwT5VgD7GUtA970joNWqs78pkbseobEo1gtv9vhYnWUAjHm5XbGbKUOdqnWUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2pedkmjzf1fel/TK22i7rf3qCZVfd2GFfWR3BBAof2M=;
	b=NxqkrYdKg+2zXfSsR8qa7vffaar+TjrX0fCqgKq8lJCZKfXc6UJlBIOTHXgffUa+6FV6
	 IMg2eLEyavMu2ly/cZMHX7+oVOj+ere2Jr76Ek/alCGlVIgvhANbb+XkimMV7jld9ZaE1
	 ssaXcitsaRda+lZVwxN2TyAMI086UFlNwHXD+ohI6WN8+nGgHJx2+azIZu8Da8s8DX7lT
	 RtrEOF7/P2zlXkrH1US81nDa+YbNeiynI8PydNh6HTiLxyOSLtanPsXvdq3QHL4wiiNOa
	 kAFTlmsAauIUSIYELR2WFLVlLdKlUZ6svR84ScGwoj875N7kO+ecSzEsUUJyUMgtBRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=FYQLU9XL;
	arc=fail smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C33606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C33606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=FYQLU9XL
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c51d158acc6so862966966b.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:54:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796216070; cv=none;
        d=google.com; s=arc-20260327;
        b=frMYXN7f94wGRwDeQBnw34rNXDoxZ+bfknDnYENwkBvLPevzbTJhtsytTN8TMAiQa/
         960rfinzjOtWkHoWTJqfIcpxGg/PM1R6BgwKuVlKVMexbPKyHt1jPGyjogtUhHgZiwdt
         BikwtSq/TFWyrTfzV6RC2h2DVzdAeOZjZXMGM/eX7OAVhMqg4iEyfbxz1Hxq0gg3b1rH
         /6+3z+Fia9DOIaeO2m4Uz4sVBrnIEPt+WYxii2hvmt8wJww2JwCM522IM8mc+DFlUtK6
         5nv77QwYt7YaCMPvi/hZNBOVOtM66mpvXz+tb93ETKvQazQiVgqz96eYO7AzY7LBxjII
         PCqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2pedkmjzf1fel/TK22i7rf3qCZVfd2GFfWR3BBAof2M=;
        fh=SzNRV2aPNz3kXYEUYgOMg3YFOfLq8ByJK8gtbIAUtms=;
        b=elOH89V/xODeMZiFyCnmKDehjsklw4z5xOWBmMd9sTaZWZv57aUC58nZqTsVWQGcZb
         c3xwviukrVUYrSVArjo/Zv1JKFjfh45V6Ckql1TW+vPJKUhqEA3rri6Qq3mq2g4mwAaJ
         B/UhjdrdBuU9FO3TA2g+PDMgOLezcsaubnuhsAuVY/+S+j1bG7JbV53Gq/Nso+3G0Ai1
         BP1FT4Rg9TDGS3YfrWDGYu3Fu4eZpWYO7doPz0RMNPxnIz+VHCoGkDRqnYxlIbGzoanh
         62t/9faVx5Ud44V8Lj5TaQhp73gWB3yUMGXEhxliino4MNZmZIJ3x+pwbWN/eKN8FPsN
         E8gQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796216070; x=1796820870; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pedkmjzf1fel/TK22i7rf3qCZVfd2GFfWR3BBAof2M=;
        b=FYQLU9XLXmu5fx7g4GlYTmp9SeXgOwzJlmJ01W/UfS4KgqGhH+vRy275wIpg8blXnz
         8ypJGBfIwZfV24q/Sm+Fge65w+0QG7WLkvlIYQc86v4jibqFHTrvN01giXSXDFMf66nW
         UHt090W2QO1ZFQBrZBUpxaABHOBwE/FvCFUCtutsnQx54J8rU8X3j2cEkwxDB421dL2B
         jtM7GIwJwtRmUqtAItB3z+mEa+vAxfoETTpNkFo25R27D34kcBHSvq11mnAPI/T4ULO1
         T/nf+gNGLhNtWNwY1bWpDiYC2zgbbSCk+s+fSBNIkUHJ1LetXmJS+TfrGOfTlf2WGpTr
         CtAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216070; x=1796820870;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2pedkmjzf1fel/TK22i7rf3qCZVfd2GFfWR3BBAof2M=;
        b=u/gRFou1Qiey+6d45qDQnd+E/HOqZYbkW0BfrBYknSQIrcuJGhwenfNBswI0xZyHWJ
         N6C5rSLtI/tik5xvxto2c0B+KfSUC7H0BhnX4IqxhZRG/oxyfh/2awfKHrYGJ6y8N0gH
         GRFn7bFbQc8wTafwIXMgUSs9mOxrz88P1A2S2EKfH4BV72eWUEz0BaW8svzO2TCy7v7y
         WlchDhrUGe6uy7LKKoPpVVvxx5FUdToRxyeSarCoxazw0K7yr2ubzVAP2aGkZgWlfFnb
         GNyxxFBLvpfTTWkRJmFjFKjuQ7+fYrvi6RPVq6iWm9ezNK3OE52hgRqwshEo/eHY9sDh
         E1jg==
X-Forwarded-Encrypted: i=1; AL+hErGWhBxe4K7uGDootajLfhJ6tU3AWyUve57ooGm98ZGmYAQxJovBiklE3WqtSWDuOx0kDWJ60l8RXhN//AM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6aKCOXkip5wCms/a7wms9o8bMo9awMMRaGVVYCGQT+F+QzSHl
	FBhRk/vbHMePvWY0ImKlWmADsliFcZrWIYqDtOH6vubCNog2Pb4Vwc/To/cOUe/RD715C3NDSb2
	9F6KSWvgEVslydef2x/iyKhRDXLyshftNtGJWrmzzdg==
X-Gm-Gg: AZFdTZelWzIVwVJTbL/lCHQ1lZID1pTMQDGJioyxS1IKFMQEyxP57HNWmiyJnLqvpMl
	v4LTvGuLYC08/yvdYWL5E5HcOSSTg2jjz5mtcc2K0OxXaM7Eb8rOwRJGtp5LTsdj7igttiy+qRH
	mB3974fi2VhcQlHuy8GohmJfqdHNNvvAHZUjF7cpd4kxVUl1KrO0fHtQq8ipN5BdWI0HN+0CfVl
	m5+b8OaXaN27vC/zJ5EZfqf4MtbbprU1kWwcj3u1OhHVW8um8uBZMFegTFDT0jhi+Yq7szmtzep
	iw7sEu5wRVYQXaeeHWOe9eaXsVX+59uOrprLy4SmTtTGrUaO4zsbvQe3Mv8vApbNZdO/TJg1gEa
	OtCXOFuaTIZUVK2EEnP6JVLaEZOhs2A/T9SmlP98+vm60WlO+G3bLNyxou6TQiT/qn0T9Lfq4DH
	VKakSbT13RJI8Edajg7BVTjnGqFrY=
X-Received: by 2002:a17:906:bccf:b0:c4d:2888:f373 with SMTP id
 a640c23a62f3a-c513aac3edfmr2518483566b.41.1796216070377; Wed, 02 Dec 2026
 04:54:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-ceph-append-excl-v2-0-e8707d123d77@clyso.com> <20261130165433.97991-1-amarkuze@redhat.com>
In-Reply-To: <20261130165433.97991-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 2 Dec 2026 14:54:18 +0200
X-Gm-Features: Aa3M54ptQUG7o0yD3ttP6T3wTGNlQ3aV3bzVj50b2BIZ99vd04fEG0o1G2OkZ5Y
Message-ID: <CAOJNxRJ7naTmG7v+2ZKtNzR_Vwzbf13o-C_U4hdx_7s_jg7ahQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] ceph: serialize O_APPEND writes across clients
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, "Anthony D'Atri" <anthony.datri@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks for the careful review.  I could reproduce all three on a vstart
cluster with the MDS side, two kernel mounts (KASAN + lockdep), and
they are fixed in v3:

> In patch 1, if allocation of a size-bearing cap flush fails,
> __send_cap() advances the ticket without queuing the update. A later
> cap release can then reach the MDS before the size update, so the
> next appender can get the old EOF. Please keep the release behind the
> size update on allocation failure too.

Right.  With a test hook that fails the allocation of every third
flush message, v2 lost 4 records after 5 dropped flushes.  v3 allocates
a message that flushes dirty caps with __GFP_NOFAIL, so the flush can
no longer be dropped and the later messages stay behind it (the same
hook then only delays the allocation by 20 ms: 136 delayed flushes, no
record lost).

> In patch 2, if the MDS revokes Fx before the waiting appender takes
> its references, try_flush_caps() and flush replay can acknowledge the
> revoke even though ceph_check_caps() would preserve the reserved turn.
> The appender then has to request another turn. Please make both flush
> paths honor the reservation while still allowing the appender to yield.

Right.  It needs dirty caps while the turn is reserved, which an mmap
writer on the same client gives (page_mkwrite does not take the inode
lock that the waiting O_APPEND write holds); with an fsync loop next to
it v2 lost the turn on the flush path in every run.  v3 adds the
reserved turn caps to "used" in __prep_cap(), so every caller,
ceph_check_caps(), try_flush_caps() and __kick_flushing_caps(), keeps
them; __ceph_append_turn_caps() returns nothing once the write gave the
turn up, so it can still yield.

> Requiring Fx can also make the appender wait when Fw is already
> available. If EOF advances during that wait, the write can exceed
> RLIMIT_FSIZE because the VFS check used the old offset. The old EOF
> adjustment had the same omission. Please enforce the VFS write limits
> against the final append position and count before submitting the write.

Right.  With a 4 MiB RLIMIT_FSIZE and the other client appending 1 MiB
chunks across it, v2 let 3 of 582 writes end about 1 MiB past the
limit.  v3 calls generic_write_check_limits() for the adjusted
position and count (SIGXFSZ and -EFBIG, or a shorter write), so none
did in 596.

The mmap test also turned up an older problem, which v3 fixes in a new
first patch: ceph_filemap_fault() faults pages in also with Fr only,
and ceph_init_request() lets its read-around through because it has an
rw context, so the neighbouring folios end up in the page cache without
Fc.  No Fc revoke ever drops them, and once the client gets Fc and Fb
again a buffered write writes such a stale folio back over the other
client's data.  With the turns of this series that happens on every
turn change (62-88 of 1200 records zeroed with an mmap writer, v2 as
well), and none with MADV_RANDOM on the mapping, nor in 3 runs with
well), and none with MADV_RANDOM on the mapping, nor in 3 runs with
v3.

Thanks,
Xiubo

On Mon, 30 Nov 2026 at 17:54, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> Thanks for adding the fallback when the auth MDS doesn't support
> APPEND_EXCL.
>
> In patch 1, if allocation of a size-bearing cap flush fails,
> __send_cap() advances the ticket without queuing the update. A later
> cap release can then reach the MDS before the size update, so the
> next appender can get the old EOF. Please keep the release behind the
> size update on allocation failure too.
>
> In patch 2, if the MDS revokes Fx before the waiting appender takes
> its references, try_flush_caps() and flush replay can acknowledge the
> revoke even though ceph_check_caps() would preserve the reserved turn.
> The appender then has to request another turn. Please make both flush
> paths honor the reservation while still allowing the appender to yield.
>
> Requiring Fx can also make the appender wait when Fw is already
> available. If EOF advances during that wait, the write can exceed
> RLIMIT_FSIZE because the VFS check used the old offset. The old EOF
> adjustment had the same omission. Please enforce the VFS write limits
> against the final append position and count before submitting the write.
>
> Thanks,
> Alex
