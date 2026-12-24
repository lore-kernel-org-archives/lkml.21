Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798113259;
	b=U63rt4Ywuqakzf/IJ9VxfuRT5KF18OLKnlO/8DyP7KBboaxL56VnxI0x+s8yvgh+01Ic
	 VGCzMKwMCL/nlI6sqQ12t6jdN52rFeEKM7sRzOXpQxsbin/OhhLGkLWJCkM60ciZFIBsM
	 mO812HrlVc8GMcL11pC77mJCvEpI9HM1Hw6O/HjIlZRS6NnRcu6K4Vd18N66qbkpIVJ8x
	 N/W7oCaexmGx3uxwi+AlQuNREieGnG9jlSF3/bOUemW9HpLQQKPuURomUCawH17BzGcCD
	 CNLEiBHaFQzWlfnaHQrfet3HqkvtgdyWIpf4UvHS3tM3pUF1gxWoLFaODxYFYezktNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=5sfxaVyZUYt2J30NfSTljSP7WmV8fngv5tua/rLcupg=;
	b=iT0PxSAvT0FcypAULNGT14qrnbx4kZj5Uli7Y8Sd7/gHf9/s3b9i3UBDL+Ly87OZvwge
	 9V5KiSQRr++SB+VeucIEKLC7bSj3E3UhsdoX6ZNsyMlkfTu2jNJn5R6k7Ue9q2FHuQgBh
	 X/dCOcbtflEduQdWMlhRVqAsOOzRmyz1uVZEMn3ttFdtsomykdkL8+8o5oC4PmgD4PNsr
	 kDbDyqms+ENc6Pjl8W74RkUaMac1wDyDl42lx2S9vS9xooHCov8yMuvRG9e6E5SCrur08
	 wGtAJfKbicknBhvD4nDWLutTTmXJySEnw4F53J3IMZMVP/4I8j+3zWHfpc9HhOPx4Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoieqTK2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E09AA606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E09AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoieqTK2
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-930c0f9c1b1so357832185a.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:54:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798113258; cv=none;
        d=google.com; s=arc-20260327;
        b=DhsRT20/2Ojb1ETUumG7td+OEdyYFTtS276yEcYi1L6HWL7x8+3N3GJ/EXIs6YKI3P
         aqUWRm2odoC2BnUqQ+icT1bGO7Xlnnaf6F4NFvSxa/729Tkw7ihkwKcm2bm2F6uGVBVt
         +WbHZQi451q31uQxUooKImtxOggISeCLqYl7IxQoLCqLDfO/KteGVn+K1sXLbyKngKHH
         i5GBMs1nNkyIDSOmGonpRXfo26fAuoqilHVxiCw50XJ8O1bS/EmxZ5GNHcpcNgmJ340i
         1Fiaxe51lM0XrD7vBvwE42e3LON2YSh0ZxNrX0HzieZrLKw0PpM03rTaAb4KGJSNwsjd
         MBLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5sfxaVyZUYt2J30NfSTljSP7WmV8fngv5tua/rLcupg=;
        fh=HpaYVo2k72HjOcLh9F4xzHsAfqbXRAbeEJiyGbZnJYQ=;
        b=ZJfMjhqUSTlZSXzRw2BG9kiz+LqreGbzdDXgJQw6p1gwIr/Tf1PgL02eeDDAgGiOQh
         qdruATHzAPBQcDcTLtQtp4LZGVvGg37QIs448VE8VyM4rGBXFtMJm0HS7pj8QpCMsTl9
         4JAjjKBmUleM6zDjOZIMrEEVMtJq68sCFJiHsC9Q35V4dRkQzxpxTiDZCZW372d0jjHI
         i5H/84cFT06+XwVOLOSDjpz4tbpd+RQdY5TTLVElu66hkpoyZyN5Hjy2alBl3v3WUMEL
         dkpPkjW167pm6LSiYVDQ/8w9x/ueS2HdzRFRTb4K5qkJRxj/HFHfm9sE2hOjzMrBpFlR
         FYEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113258; x=1798718058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5sfxaVyZUYt2J30NfSTljSP7WmV8fngv5tua/rLcupg=;
        b=JoieqTK24LHKIIUF21DOjAxEDvFp/pTZq5iQw6Bxkr9fpx47VKDDI9rorgquevs5dF
         qd3n+qBk+w2vPEieiinrPzybslcyeFq/+Gxiv+KjkAIwS0PaewCglEDGDIgo2SHX7wxw
         ls1BWDndYnPUwY2lAOG2HbdNEfSvpirpNtQHZVuQ3I+AJQYAWkyLfg1N3J9SIRa6qIax
         jMDBE235WwfejSFeemaJZW4rSO80kAdUD2SaBVcDEga82o1TvEs07i+bsSirqTOqQ2ue
         2aUpc7q9XJuWeRIqQg5YYCKhPMFeEl22qev7ObNAa9Wf4y7dE/pHHR8gpIFvF4hMePkd
         eNJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113258; x=1798718058;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5sfxaVyZUYt2J30NfSTljSP7WmV8fngv5tua/rLcupg=;
        b=tjbUWO/4syGvdEDapHNw7OS/XWUdCSH4Ae7JPzzVlfwHzwSrCQ1gBrS8V3jOqAlIt9
         zHKD7lMa+c0/ZVhgv59dlJapxDj9JkhwQpeyP6EzfOD4tigy5iyTLpyEELgDjkfCPR5V
         0CrhzZBu2uETynHQZc57mc968q+q+KtMwApPT5mH4zz+O2SWx/SqW1tZmqqdlc5vrHHE
         6EkbK1LS8r7LsVcLvovUWAR1yIk9R6gHCqhNvG3r9JIE3lNzgz8lKoQ5F9ggKGgZ6M21
         oIv4OxUEWQKlMKaFZwHv/gzKQOEdTLCo+9AOstGxn6/kfwDHK0FV4JkC4gbdMRJI4MlA
         wguw==
X-Gm-Message-State: AB4q+uHODG/ggbbyO3Td22TM4MhNkd0EP8X+0pGCDlyDs383qPPD3C56
	TU4GdIeckaGRFKMe4dvjHiEy2PMZxgnweK11iMlEcvkBsmQsPGMLEjDEy/Oh86T2HlsnwahvT6z
	o0lx7vq6XQlfzM9cq0pyw787GADCu4rE=
X-Gm-Gg: AZFdTZeAyqPNqYt16B3q8H6XCYsUxHECTNy3QfZL32l9gWQvz2hhuBIDplZYgp94FGA
	HaZsvPgmOrQirh/0ajQnWsn6fxe19tk/rKeaEpP7qc0zLSeOhhBRvEVZc4gpK1PW4odK5r81vRN
	z9Sk4DCHOG+jwvSRJDH9aSLCkqy+pt90e304cfRshefTcCiWUSfRVwSSQN8UbZQG5zOs15aHv8z
	M9zyoEgSwGDkDHYJeIR9P4XMIK6KmjEnHXPajdeoplLqP/ULBRFY/dEowkPMOyHpGS4l+WBAg0E
	jswgHxD+jSDkPUZEpCa0rQXRW+d3IcxKgr4YODBcqe4OCYXCg6lFOWdfYtkXM2MpAWfkel5i85A
	YhPAwoU08p4Gf4eBiDuH6jMZZoedap+TpdWuAxD7JGeoNs6iK3kLzFcsOyrwfz2DRWAcujL4hxl
	tf9ZWIvm4pcd3fNEw=
X-Received: by 2002:a05:620a:44d1:b0:93c:2c0e:7ac with SMTP id
 af79cd13be357-9562b365f95mr1609150685a.53.1798113257732; Thu, 24 Dec 2026
 03:54:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207151400.91251-1-jiangshanlai@gmail.com>
 <20261207151400.91251-3-jiangshanlai@gmail.com> <ayxA88_sfQibLBTy@zhexu-thinkpadt14gen5.rmtcaon.csb>
In-Reply-To: <ayxA88_sfQibLBTy@zhexu-thinkpadt14gen5.rmtcaon.csb>
From: Lai Jiangshan <jiangshanlai@gmail.com>
Date: Thu, 24 Dec 2026 19:54:06 +0800
X-Gm-Features: Aa3M54oEsObwHcqghgyu6jiULKDhrOjsR3nAfyy4iAIh55zc9vPi1VxdfJlamZs
Message-ID: <CAJhGHyD32eU8cAN3cvV7eoTvPQdsfomErU62-DpFrCyJJhoqHw@mail.gmail.com>
Subject: Re: [PATCH 2/2] userfaultfd: keep unread faults on a separate list
To: Peter Xu <peterx@redhat.com>
Cc: linux-kernel@vger.kernel.org, Lai Jiangshan <jiangshan.ljs@antgroup.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, Andrea Arcangeli <aarcange@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello, Peter

On Thu, Dec 24, 2026 at 5:45=E2=80=AFAM Peter Xu <peterx@redhat.com> wrote:
>
> On Mon, Dec 07, 2026 at 11:14:00PM +0800, Lai Jiangshan wrote:
> > From: Lai Jiangshan <jiangshan.ljs@antgroup.com>
> >
> > Reading a fault moves its wait entry between two queues. A concurrent
> > waker can see both queues empty during that move, so it needs a
> > sequence counter to retry the lockless check.
> >
> > Keep each fault on one wait queue until it is woken or withdrawn. Give
> > the stack waiter a second list entry for unread faults, protected by
> > the same lock. Insert faults at the head of the unread list and read
> > from its tail to preserve FIFO delivery. A read now removes only the
> > unread entry, so range wakeups can check a single queue and refile_seq
> > can go away.
> >
> > Unlink the unread entry before publishing removal of the wait entry
> > with list_del_init_careful(). The faulting task can then use
> > list_empty_careful() to tell when it can release its stack waiter.
> >
> > Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
>
> I didn't see anything wrong, and it looks like a good cleanup to me, feel
> free to take:
>
> Reviewed-by: Peter Xu <peterx@redhat.com>
>
> I also cced Andrea in case he has things to say.  Only one nitpick below,
>
> > ---

>
> Removal of mb() is implicit and not mentioned, but IMHO worth mention
> commit cacd9ae4bf80 ("poll_wait: add mb() to fix theoretical race between
> waitqueue_active() and .poll()") in commit log to be clear.
>

Thank you for your review, I will update the patch after rc1.

Thanks
Lai
