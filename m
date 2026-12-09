Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849814;
	b=c8EXhvX+yCRP8XNWJ0hkya+8lK/Z5Ts8rB+Q6hfr3j4LRHAiSYhcO6z0MPqKftZhnCSl
	 KtT2uxjs5Nb55IJeT1qlXopCirdtJO4yh4sYPe37qIrt3zEGzdupnirkAidPL3TqcjNOW
	 UqQvXRyQQ+G0i88sGnDFCZLMvl6brXmjX6xs39vlCm+RoQ6VZVXRAxvbElrMkVZMOE3Z5
	 pUoCHg9v/MmX5dEH2exI0X3G1lijjTc6Sxh3HH6KW5HzezOP93z3oscERoRlR49kMIWXL
	 BUBAvYdAfOfDCRKamUAdWzzfLx2mhCsmGe9ex+JV3gO38ZBOVCImzGGnsf2x/xbWsbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
	b=frBFY2dLvNYPH2idHQQ499t1TMDx++dGoT21SSEL0gLwOR7/92d9K+XXAPm12p8N9hKC
	 gv+fhHkicjJLvpQM2DEEoxO2ywLZqgizSvpfKJsUzdsqdZvjGRkjqVWK/jVojh8Daqfy0
	 gdgw9tqhDJPcAorvzA4NgxZKo8UKfKzmkPjOU+m5RyH9ezPVKwirp1dqqmSv0KTTW0nMr
	 9SjOghnxWYi9gtEb9CSjiB2ACjCc0SF4wMHZ6wY8ReacNnLnlmfoTzfVktSsJJIy9QYp+
	 tpaRVRUqPulq5iaLh97euxEhNmfcLowsFiahkVp93BkgIBcCgnpvtcB+/iM7yosc4qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jHK6K7Wj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D26606A327
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D26606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jHK6K7Wj
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a357b1c649so890722f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:56:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849813; cv=none;
        d=google.com; s=arc-20260327;
        b=Sd6kFmqBvDFE9MMlaKUYhGdqWVCOoU1lNL3HYFzzktGk3ORwMJRNlGFr9cwVYCoKtV
         Hqei/oEdJLeGxBb3n2QTwjfDFrUvDdNkn2JzPElY8k8IEAJnHSw3tXAk0DoSwD+LwY10
         LIqw65Yi3mC+4IiufmaLk8SPRIy3qZi9KdpItNSUiZqgp7q8WfOppEldHBBKvgHpZtPw
         V/+zS+OkOrNUOvHXkTEjQESH0MJ9E6E/PX10NiTn3l+8DdXzVQts0Q23rKJJ+qFchWuJ
         lWqJKi0J+Kbov9vDqCyz6F3TQQs3I6pXLWH46LQ1r68qzOqLQnmD+HmRqJembEk+RHYR
         jpdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        fh=aO4IxaGS5ppXfJOerat9N/PVWScGuZD0uD4XMx8kwys=;
        b=MOObAbtnEzPFvNOmmVwfpam9UTePq0q+14CI5p8dgxtB4uDjEbgBXWFaa8opGYfbQF
         QMuQqK332hH6RlgWnC/wukhsf6/lImqGimDDJKngd6dIBHeOfB5uo4jhOxLLF7fgP7DK
         IAG2dASc3oYgD/cHCgChBEbWU0yUg7a7IAsE9Bdy5Vl0pDTKLpR1giz57HQYWpg8FNn9
         8YGgx8r+uniI+qf4np7avlrdDy+PXbDNEiPvHhIInYj3SLrz1G9BC0AH67T4ffVxVerK
         sVVrTgalyLthSM0X1OoI/ZHVxle29rZ2jIWRBDIVoNCfyvftVJojjeqk5YzEXr3tfHhM
         gfBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796849813; x=1797454613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        b=jHK6K7WjmKDY7jUX4WSmarFmoJfbZbhWBshNKTX+wTkDfiF5Fc1TPV9OOllRMwNrRL
         q18BXETi07dgHbWWGaEl7AKMZKxHq9XOeDK2OicyheGxDWi7T3FD7Yzm18QqrMm0H+1f
         /i19odcr2Kprm9YOc2Pc7yiMZ7cuCw+RZ3BvIHbBCvYE5yE0gx/1/Q3u3jKxNWrcjNoS
         F9L/TvFW0Q4gDiDOfPEkVo3qXOFr7WuoLPSbxVvfgI3LqCwQ+WDZa4L/tLL+T59i2Lyl
         GuMm3OzT+WIJQjhrDa+irwaVyxKp47rsAkJbuKWpR5pR0e1FTXmv/Pkz5HKnQOdoOP/Z
         gcHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849813; x=1797454613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        b=VK7kHuOjIhHkmRt5X/6svKAZqZTXXwQ0XO8qL6GFgi4kIW4omE1ezVCT4+OcJBk8Le
         eHwLnt4KCn9NdP9v2pZhw4HFDDXLCd5yyE/VqXKWdbbaUygeot2c+08ruhGWQGegGm+A
         CTq2ytCEjKg0pm8A9m3bxbi9zHWehvFutM0iIl+LDZpw8XYWykKpGbr9qMVtJD3NTWME
         E4gDTvpvuSgPXlnmdBp8zF6cmPcs82VsiB3dIO8R8bOJV7TxZ2KhMk5x3B8Qtt9ulnKt
         ViFL43tiW/LwqGQBi0onF2gh984lU+y58zHsNDHnmRxWg6vc8CdDgJFNDQS0vI48ihDT
         jq2g==
X-Forwarded-Encrypted: i=1; AL+hErFbD804E3X/md0fmke2GafN2+TzZYt90qjqlAwmGCmP/Hr1kHcFbd8xWo+KEyQp795dp962o26LdZh1FBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj8XM/OXWzN/OGT2A21G49/bDWq6rK2ZTM0oOaEXFYd602lCTD
	9qSp5MFCSsPj0XFu7kNF7VGbPAmXV01F0cJ5ud+/YGvwRKY1A6mmy0PCDddvLYnn+7iuCSvsx9n
	lgsDEY7ys/MIZbImKoqOnRCRQg2nTWVeIHoWrJL0s7PCP2fywzSVrqrI=
X-Gm-Gg: AZFdTZf09n4jYYBieC22nt4Wmejc8DLIHIdClG+Frj5YaUUppxi+ZysoK+lD51IA4JO
	2fdMAo9czykz4dzrW2ei9ocC1nUb65PCxwz6AMAZys8L+1JWKCNmAVn3JQcU7LpniI7aJvIptDU
	3xCr+SSJOw7gSoUHrY5HoZpb3JRIu1QVNbpse096C0LcEEwfQeHa6C3CLs2CdzIyQTrxmrEHVKP
	d8KH2NVMW0SmfwXVKed1wRSM0WCOwrzC+bKB4RHiNtPh+uwTVfGGvlrH9qSRoh8gsU8Fork73oQ
	9Sv3W9WmeLyj79BHLyTnHDObBcgCmvBUk0rtNp5xlMD8MSeQJ/GQLkka4Oj7d0oBVHdPA8pK/dI
	8KlDxbjGmcV32A0txu8GgtSKRzKbNLIUeqysjy/UWC3IeU/MxmMAs62vMQQQg9Aho+UYdlLciJd
	Q8Kl7Bk2SoFtIjPmAiJW9d3CdZnOlVCI1TBPMgMhGXM/h1YnEJPtDC9f26J5lu7mb3hPvmDt9Fp
	0CGQ9+I0eo/XXVsXKQyEqzwHyxiFw/fQX/C5Usd8hn4kh9CPpbljONIUwyxnHkpihrT9c4B7QE=
X-Received: by 2002:a05:6000:4b06:b0:4b7:75cf:37fc with SMTP id
 ffacd0b85a97d-4e047fedb77mr7690642f8f.52.1796849812470; Wed, 09 Dec 2026
 12:56:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w> <20261209183228.1312235-1-liam@infradead.org>
In-Reply-To: <20261209183228.1312235-1-liam@infradead.org>
From: John Stultz <jstultz@google.com>
Date: Wed, 9 Dec 2026 12:56:40 -0800
X-Gm-Features: Aa3M54qQSDL843Tl_WeqcR2vmInQQ3twCF1P94l5iJdM2U9sVP8VZAR3Lkmoxgs
Message-ID: <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/madvise: add MADV_UNFREE
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org, david@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, 
	kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, 
	hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, cgroups@vger.kernel.org, minchan@kernel.org, 
	raging@google.com, ishitatsuyuki@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:32=E2=80=AFAM Liam R. Howlett (Google)
<liam@infradead.org> wrote:
>
> The volatile ranges RFC [1] wants a cache to be able to give buffers up
> to reclaim and take them back before use.  The replies pointed to
> MAP_DROPPABLE, userfaultfd and MADV_FREE, but the only way to undo
> MADV_FREE today is to write to every page.
>
> This series adds MADV_UNFREE to keep whatever MADV_FREE has not freed

Very cool!

> yet.  It marks the folios dirty, which reclaim already checks, so there
> is no vma flag, no vma split or merge, no TLB flush and no change to
> reclaim.  Pages that are already gone can be found with userfaultfd
> missing faults.

So, my involvement with volatile ranges was about a decade ago, and
the userfaultd work was just landing back then, so forgive some of my
ignorance!

I suspect it might be worth adding some extra explanation here on
expected usage with userfaultd, since a source of contention with the
old volatile range series was around the different semantic modes it
might provide so that userland could know if it needed to re-generate
data.

Initially it was just a binary return value when the range was marked
non-volatile (UNFREE here) if the entirety of the range was in-tact or
not. So applications knew if they needed to re-fill the buffer before
they used it - lets call this the "simple" method..

Then folks proposed an optional "lazy" method where you didn't
necessarily need to mark a volatile marked range as  non-volatile, you
just used the range and we'd hit the task with SIGBUS if it traversed
a discarded page. From there in the signal handler the application
could mark the range non-volatile (which still would return that pages
were discarded) and re-fill.  This method seemed very useful, but also
was also pretty complex to explain and seemed to give reviewers the
most pause.

It looks with this series, working with userfaultd would require the
common usage be closer to the second lazy method, as (if I'm reading
it right) the UNFREE doesn't seem to return any detail as if a page in
the range was discarded.

This may be a little more complex for applications to utilize. As it
seems to require them to always have an async design around the task
being stopped on a fault (potentially even after UNFREE was called)
and having the userfautltd thread to id the buffer and do the re-fill
(or I guess have SIGBUS handler with UFFD_FEATURE_SIGBUS?).

So I wonder if it might still be useful to have some return value from
MADV_UNFREE to signal pages had been discarded?

That might widen its use for folks who are more comfortable with the
"simple" method managing things on a per-buffer basis rather than the
more complex page granular "lazy" method.

Though, I may be just reading this wrong, so apologies for jumping in
with a very out-dated and foggy memory!  Either way, I'm excited to
see efforts on this sort of feature continue and very happy to see
others make progress where I couldn't.

thanks
-john
