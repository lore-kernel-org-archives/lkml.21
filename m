Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455403;
	b=2okGSrzKyoLRtqlw+rt1b0p+RLlgoSjgkavUk8xK+NQOrR3wks026U0MMmnMdkDlNIbU
	 2iFNMyijdgHp1G+JevSzza3I5+Awdcm01FaEkIPp/+zp+WSjNFsi6EAAZS/ruIenPdIbc
	 ckcGYV5+U1DtcuwukWHRkMSbZDkxn+hxcYYhgGWkXPntOC1lPChXf8OZaBZDrj1mD7bR2
	 ILHkzShXOGOVVZSEZAp6yGSHw924v2GuJbKDbqTzqIXj9ZsgIK0KJQV2j3Q3VBNOBrQYw
	 cuDbpFFamn+4z2hqgLnJ6QbbVYwKHswLV0ZkG4Wd0Yvqihs2gyUN/0rNxWCb1ReP7rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x21WjGoKB667O3y4eioFA+NVG88PLmjT0wfGdiowIes=;
	b=CD1dkosUwsogXlQNNFqjgMPS76bX4Ir7mBSXQiniSqWP9ilTfB6dPVN42hOe2kFepvWP
	 AEcchCKq1qVH6FPsAIEuJ3O8x2t4rImzUS9XogE3OOV08tEqtjDPyYQBir8Ezg7KqsmDo
	 KkQLpD517geySgn56FF40KN5oSTok35VJsTqDH8K+7rlzwhjxz7MhKTwP9UFtUc9KMALz
	 8RSeRjaI+Ij6FNg1VvAsVjnYWC7E7bdzu4WCr/HEMvbMN8UExyCinwIazX3fXmsVKD4BS
	 mBn0/weaOWMXTk2X8DQAHhbbw95xgWuYwTjUaIjYLMB6oCNjqx+b7Ir5K6Hcm+6wumw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaP1EQjn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB5E606A69D
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFB5E606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaP1EQjn
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5602618c178so60639361cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:56:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798455402; cv=none;
        d=google.com; s=arc-20260327;
        b=Q1m8VINoPGlRL2onIFikIDUBx7iEBasjIuaMXDd/0dmYXIk0bXHtaGKxN7xI9fZm6f
         p1wLFvDEGzv7+PyqsC5jN1XvbSRdpco78nwlgmlQe9JdTNZnkc9nZYuVctWE2Fc7R2Ae
         sQBo689N2l78et5t+6rl1VrO1bQxtVLWcizBn9f66WMAkJRHXZsxvmubGy91Kayv9QB5
         26Kwzy6p4isKL2HG63yuqBWoff4h/DNQt5ZRzBZRjLJhIHPW6YT3xZE2+R897JlPbQQN
         lBiJPvsnbmb6NvaOA6ppRT6bKJR8gSz9pWdo7EXZ5jgehRjuKjPqT3SNvJXeV3Na0izF
         O8Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x21WjGoKB667O3y4eioFA+NVG88PLmjT0wfGdiowIes=;
        fh=XcIdWdiNevPDjv0a5xLIlJj9ewZcjoQl3Z1R9sSvy6A=;
        b=SrMT3msdU3ORzn+fI5BY3jQrfR9SUE+tOzvth8NxR0+MiSolVCeUqjGc+tBXMarQ45
         MyYx4Ma3x8cMjCshAAy4qjVcsP/BbsZSrV69jvUPIq/+cdY/FGOrEH/Tes4ztWAHlJWt
         BBAWqhC0TkIu74iXvCN9W2C7yOYnVfwF6AhWEUjJ2GGGZNqzPAXRkxjaACuMoCq2jsCH
         6BgWuMq0YjPuav38VBnalZIrcnVugsryEOFCoQv09Mod/N7pW47pJQTY4u0Wqb4mDe/m
         2pFAg8mfZoOGvDnpIGVFL+0WrkLSlQBifteF+QSn7kAGQMW9wp1PGt7wXkd5FRl9TMzD
         k44Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798455402; x=1799060202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x21WjGoKB667O3y4eioFA+NVG88PLmjT0wfGdiowIes=;
        b=OaP1EQjnqzI1uIIdGtkeJlmJ9xNigsYNZn8IEnnN1Q2i/ycWX25ge0FbG9OFHaD54C
         Ivmxw+kLv2d7JpP7Iupr/US0dMVv15oQEZJm0N+qIxwO/ev8inluHPxSTDnqg53rwjY4
         NvixsnA55gtwYGrAfb54rqde2Mo8la6OwQ6M4XjL0X40qKFkifuWi/6AU+yq0IKWhfd1
         ftOpmKzeBoX1eIjw0ReRv3gPhmeaul8F4/6WKLIQWx3WEZKYRzVhSF/xf7fUFnxltbQD
         0f6nSa6dFn24GBW9FFNBe2bx61RULLBDg9jIMPRODmWLJPIp2wgGb264HMuYsmk59vvV
         uk5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455402; x=1799060202;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x21WjGoKB667O3y4eioFA+NVG88PLmjT0wfGdiowIes=;
        b=H29Ld8gFFK9EZ00Vc5rDHNKUs/9nqXNlbDovakFbxwdD4Pi0P6LC8qN69Ve8rGeB/n
         VkG7C4L7C/aWqY48wjNkzHlCdrDKiwG8iHgVI0xshqBIkHaYEZQn9+bqf98SZBncyuXs
         Rt04O1hLWXBBU/gokENgsXk6Ea11S61vqXF5RbwrCMrThPVkqCzaG6ZTONAzDSgLfo/a
         vE0B4S1gy1qKzHnT+JZeVnEie3sdciXxctu5kR+9AL+u+csFIi9NtVEsowEhxOKRvx1s
         zGmxn9UhcEA3To0VefwLvddO7e39ieKtQjWZ/gVvOv40zgnxXYBmqb6PVp/9PKT807hq
         1Z+w==
X-Forwarded-Encrypted: i=1; AL+hErGceI+mkS3SfzUVnOqDHLKODBbK0Qyeo2H6epRK90ohXC8KwLz1oxoLu18KSy3+wa1B/eVwWg12SVTyHfQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIBk8JsNHksIBFl88+C8jfQirkYjFFE7doGsPwmkzBA1Tr5pfG
	6F8HuyTOP3oLwCbMN59WtfxoarnYYNna5zXy/nP1WUhVVNjGmzt0tqbT/0O3A2bL5KWktJ3Cb4u
	VRhZnp8EJuv5ZWN9rW41DMPN8Bsla60wp6kHATYyjdw==
X-Gm-Gg: AZFdTZc8J3NtNgzg4oH0H4uIxYCti/IsmnCNBnBD8OfhLrH/Nf2bD/dmxmkzX9MUfEk
	BlLp+lSI9ucA2JviImUq0TZIaPuIa3wOHiNQpNj03wFkwQusW4wEnhlBjJEnK0FRJyTlbnzq/wA
	rnlG3QBNeyae9+vfToCFu/fC/pj5NenfgmkmbyexC+ymN5Ze6qjLOaYudhEOyH1+ZdyMoR4aeBp
	b12Wivp4zThLw4b0XvboFNsJbcKik5nyo8OPUzwMIgU3hbFl/1EZqdF2rL5z15pD4o8CEAGtCoG
	mapC7YNc7WWcxouQEKb2jNPf0ritMBG6vmYSqh72b3VbuXuRhHowjPpzljcHbzwNVKLAz2k3hne
	U3L1dkbqwIHMBP9PQq1K/+8HAjyIsxm+qqN2znOlpVTeArqjZOlRU8Hfwiw==
X-Received: by 2002:ac8:5716:0:b0:560:7b86:143b with SMTP id
 d75a77b69052e-5608f50efdamr342358711cf.52.1798455401530; Mon, 28 Dec 2026
 02:56:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227101045.1829312-1-r772577952@gmail.com> <de2097c7-69e7-4b65-985a-f53c3cd4b717@kernel.org>
In-Reply-To: <de2097c7-69e7-4b65-985a-f53c3cd4b717@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Mon, 28 Dec 2026 18:56:05 +0800
X-Gm-Features: Aa3M54rskyF871Zupuyk93u7EBHCwzHTPSb7evhsJEIpdolTr6yQgoGPj2PxSEU
Message-ID: <CANypQFZ2WczGyZ8PGO468zjLqOw_wJqBm9o1GHxWkbCPs0Q3ZQ@mail.gmail.com>
Subject: Re: [PATCH] mm: annotate data race on compound_info in folio_flags helpers
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

David Hildenbrand (Arm) <david@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=
=8828=E6=97=A5=E5=91=A8=E4=B8=80 18:42=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/27/26 11:10, Jiaming Zhang wrote:
> > When CONFIG_DEBUG_VM_PGFLAGS is enabled, const_folio_flags() and
> > folio_flags() verify that callers did not pass a tail page by reading
> > the low bit of page->compound_info:
> >
> >       VM_BUG_ON_PGFLAGS(page->compound_info & 1, page);
> >
> > In struct page, compound_info shares the same union word with
> > folio->lru.next.  Memory reclaim and LRU helpers such as
> > lru_gen_del_folio(), shrink_folio_list(), and move_folios_to_lru()
> > update folio->lru.next via list_del() and list_add().
> >
> > Other threads holding a folio reference or lock may access folio flags
> > without holding lruvec->lru_lock.  They call const_folio_flags() or
> > folio_flags() and read page->compound_info without synchronization
> > against concurrent LRU list updates.
> >
> > For every valid non-tail folio, bit 0 of that word stays clear.  This
> > race cannot trigger a false assertion or corrupt memory, but the
> > unmarked read causes many KCSAN data-race reports.
> >
> > Annotate the page->compound_info reads in const_folio_flags() and
> > folio_flags() with data_race() to silence KCSAN reports caused by
> > list_del() or list_add().
> >
> > Fixes: 4de22b2a6a74 ("mm: open-code PageTail in folio_flags() and const=
_folio_flags()")
> > Cc: stable@vger.kernel.org
>
> Stable, really? :) I don't think so.
>
> Note that we are in the holiday season, so non-urgent submissions will be=
 ignored:
>
> https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org
>
> Best to follow-up after 7.5-rc1.

Sorry for the noise.  I will drop Cc stable and send v2 patch after 7.5-rc1=
.

Happy holidays! :)

Best regards,
Jiaming Zhang
