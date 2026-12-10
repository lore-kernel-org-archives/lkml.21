Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796927262;
	b=Avm86tnQVGpIkKUsO3UADA4S2wCH6SXLpHsoFcS+iGUr1Ha6ruS3XV82Nqj6Lw6/qGnC
	 PzF2ZpKIuwi9DaRy6bS1booLNjYomFYzg6dPs7qFrW0SRoZ2KZKJ+oD9eHd5W9IU/4RZj
	 EkZJxQX1/aOqJEB66I6qVkT5oIilCaso9e069kBGlh8bPVTGXw1dJAWIND7XM309wtBxU
	 pR5X7eMt53OuqkIcLoqZf6yQC5Hib9cRFNjn7L8Y/rmHXqzljU2HRx89kiSLhfr/fVJ1y
	 pF+ego5/ptPAmP2aH1PvyXKr3taWPTIfFTu85PZxsy0aWt0ZUTPQvyrkllWKPjXsEew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1FaNUXktP5vxFIkpifXTU76Ogd/pO0ivMg8K9WI4M6Q=;
	b=U8ZbDZdIuf3iIE2BW9svlzNO4cUOeNPrXRO7dMSvibP+T/PdIuZuhaNqlm+C63JP7BI3
	 2Y/X7YItq1BwD12qneZNG+t8iAwvr6yRXDfPs65CaSfFgre+xWJOX7kZL6Kq/4kKRVRg8
	 yFy4Bx0kEkE8OHRmXxlJ3IqMxnVJB/+gAcv/RsKC12f4ZUa5VJRc5Q3Qx6ykInBcqpVGd
	 uitPQ2oFzorooOGmqp6/Ru11eD5Fvm9zA1kcbYQxoxUFfgM17kwB5++tDdXRrh5aOGvOZ
	 p+BvfK6Pi8EnhBowJKz+yq/Fu0tKZHEguAZyZr23ul/Tw/MGbL8OkQ4/94e6E6mzGhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMvK9Sph;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E25D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E25D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMvK9Sph
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1234674b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:27:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796927262; cv=none;
        d=google.com; s=arc-20260327;
        b=Wgi+QzAViU/H1Uajt6seW3USK+39GICT54XNq8NOC+c9FEcmPgLNWiA4CQ/gfSq5vT
         s2IXJNIHtiDyf8Z/0wZlqNIbOaJoKHXtxrY2yGvgLdYsdgX6qG8HS4WFK58LMu8cZf27
         Q/UNxABQr5qF3COuMTBKzdnj9c55iXU/Prx1nEVOvQCpabHC1gbJbosRdgf/hlJwdq0a
         0ve8dhgXpLjHEe2kQZn/MixzqvoR+7g8pX58XUQP6XIUkk2rG1v2LZ7OmM2YU6xWnzku
         5uxkc6KvFexYiTEhb9YCDjlrw1HL6eB572NAaJe3JajKCzjqD5j5G+/kh0FhsE2+fdyF
         kUwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1FaNUXktP5vxFIkpifXTU76Ogd/pO0ivMg8K9WI4M6Q=;
        fh=6+9bQBY1pvXbgF9hbBFomC/iYlL5g2BTJztOduvAIXw=;
        b=axlyQkN5E0RJZBlVD6IJcZdD4Rk/ihi/XMWj1gRmghqLEKGRVGI0PEIulYLRTmekID
         gngNBkrHemEFP/gt73B5739Apzp3XV7AIGAddPAic8mYIdGX/+M3TY1tqVJlmrhUke5D
         LjdbB/My88EusptNqnxrngfh6Gd81eCj9jpg+cvx2fkdlqZ9cURFY7oFh9Ec9QcA5QJB
         5evnZRjhEhm1itygj4RJXDHRRF03y/kXyhfMlUi0b9uUC4qsjqkkBG+QUjU+P5N+7Pul
         AOsoHTQuMJyvkA+hgsQXeJT2Zo64BeRt2jxNzCdi5Aj8mLuG2jyO4Mr9QFV4XvVy1wRW
         jOtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927262; x=1797532062; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1FaNUXktP5vxFIkpifXTU76Ogd/pO0ivMg8K9WI4M6Q=;
        b=dMvK9SphB4ifPOsORU2/amFZwof9eFOhHmq6jn1BkrkkYbe78KIWz3LiX2Qq7+/NXU
         wQedmE/xuZsmDWGVBuKXcC5OUU1cy2aYgF00IOY1Oo5Ctrec/WDenY7xew+8IMK+NI5n
         FMzkAovz505pi0fB5VxWPMsbsRzHvezLiwAHST3u7pvYzk71o9RRt9/Y6sSQ/oX1kR48
         aDN/KnTRZf+gTKmHAv9mP7pEYd6O8tKwYukBXXcvJJThr1VEX2mEkhipS1rhWkFq3ITp
         A3dprMc2tTWHO6qJBmxaokjzd/PzfM/YWIPike/OnqObtb2g/LVjEJnvbHEKB6YXbdY+
         IaJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927262; x=1797532062;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1FaNUXktP5vxFIkpifXTU76Ogd/pO0ivMg8K9WI4M6Q=;
        b=pZbd+JXgYyNYKjz1EuYCo8olfOIn8TSxprN/NjHrlF71TQ+0ltPjnIe50YDWSqOtOC
         fn5glFBwTH5JbrJEa++6qGucgCx0libyuXbjTlQ81pxsXiq5Jb2hmCLYRx7LKtpfyvgj
         bm51jAVqELKEM0Tvbbs06Cr/+qTkIoBcLKvmfdAxkTODdCdIjntYgMqO2BAvh2L625Gv
         HNTFRKbEEe8m8Rr5wvDRpUjvMMPfdstNHhGVzD8UQt/jOBC0YZIl8oq0MyrE59YRJHAd
         9+8xewBIw0ZZdimWJA/AarrsGwzIiuj2xaT/Ml38YcUsMhFJ+2Xu7zjYIi7ntmmQi5EX
         N/4A==
X-Forwarded-Encrypted: i=1; AL+hErG/rI7K9fHC3wQ61IKvodwYbV/Tuy1cSXbbQABBzeENLjim+HhRcXC45tO5/WbK0RcEYYRYlEj2i8AgwEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/eQkKShD1LdNlJ1Vh8XbOSWBJJ40OZOhAFtoS1etqPboM8eZO
	POtoJuJleaZEX+/Ewmx/H9uuFNjg10AIJRTmfGWITwxJ1dC9xg9jR0tgW6LUqD9BwpK0ktemZdY
	W1IdJUG3yYs9MTb462vmDLB4aVOaQTu8=
X-Gm-Gg: AZFdTZchPrL5M5U0m6vNcmLYvg7UoNwtVZCcNQquIUIIN7c4AfzCX+WU5rgL9DPM2Dx
	7z6Wyar0khsmxeFeK/m5coHpe25UMSONIfXh2Pl39xe1g0QkGUABC74Yy3LRbnrLY33afADVfnu
	RGk/9WQaG0Bl/3HwZAnlAy34Sy5Imar6MTw8JP+Kuw6dTTt25WN+dpVAL0Kj5FsPxTOT1eXOtK8
	T7WGO9V7ZwAluJvvrBRp0vCshsvowz2kyZg61gRBgbkboNENr14x0FZYF+P5GE71s+coj73VSsP
	pDaQA2FSWQJmZ+lsb9GJTIpZYHZYQhja9CntUfjD9q1pdYlRG6y+jwmmKu64vUikGOde8bFd12N
	vzPITMX94SIEhEzMSfexQ97dvd9JXSDCVXDATZ0+PqLPUuLRvXo+pZWtaVWAmiUPCi6YUlA==
X-Received: by 2002:a05:6a00:4f81:b0:8e1:6fcb:ebfc with SMTP id
 d2e1a72fcca58-8e7c8c51130mr348517b3a.60.1796927261778; Thu, 10 Dec 2026
 10:27:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com> <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org>
In-Reply-To: <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 11 Dec 2026 02:27:03 +0800
X-Gm-Features: Aa3M54oCPKtGGoYkbl-Xlg1yCNgG74NYVspLfXcKbBKpkvplVGdfag_HAUw3CnQ
Message-ID: <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio accesses
To: "David Hildenbrand (Arm)" <david@kernel.org>, Aveline Noir <jm5905938@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Mike Rapoport <rppt@kernel.org>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Qi Zheng <qi.zheng@linux.dev>, 
	Wei Xu <weixugc@google.com>, damon@lists.linux.dev, 
	Suleiman Souhlal <suleiman@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Michal Hocko <mhocko@suse.com>, Yu Zhao <yuzhao@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org, 
	"Liam R. Howlett" <liam@infradead.org>, SJ Park <sj@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, linux-kernel@vger.kernel.org, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Steven Barrett <steven@liquorix.net>, Vlastimil Babka <vbabka@kernel.org>, Barry Song <baohua@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 1:45=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/10/26 18:10, Aveline Noir wrote:
> > With MGLRU, folio_mark_accessed() returns right after updating the LRU
> > refs and never clears the idle flag. A buffered read of an unmapped
> > file folio leaves no young PTE either, so page idle tracking and DAMON
> > paddr monitoring miss the access.
> >
> > Fall through to the existing idle clear for MGLRU as well.
> >
> > Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
> > Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> > ---
> > Depends on MGLRU-FG v9 in mm-unstable.
>
> In that case it should be squashed into the relevant commit. Usually we r=
eply to
> the relevant patch set.

I think it's not related, it's patching a 4 years old commit.

Someone posted a similar patch years ago and got refused:
https://lore.kernel.org/linux-mm/951fb7edab535cf522def4f5f2613947ed7b7d28.1=
701853894.git.henry.hj@antgroup.com/

And with the FG helpers I think we can do it in a much cleaner way now.

Hi, Aveline, I think we might still have missed the page table walking
part? Maybe folio_inc_lru_refs* can handle these, but adding too many
idle flag cleaner/setter looks kind of ugly. I'm thinking that with
FG, will we be able to simply get rid of the idle bit, set idle will
be just a folio_inc_lru_refs with a special flag as parameter (lazy
promote that folio directly), just an idea, will that work?
