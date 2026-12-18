Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797623587;
	b=uJFMiYYevPIBkLVW4Fy/G/Q8y0J7z6AsWlALWmv3GwP+C0lSM/rhNTKTAmXqqKfX7gJ1
	 al60pFUdp7RaA9cQZQFuV4o62hjA3CXl6sfkYOMZMYft2aZlOM2VzbRhoaTRxi7tbysFB
	 EmDIuICBVjeRH3TWNG0I33Ydmu29FaMQeBfIPZBrWj0uTug/+KJKp/JhHA89CdjqOR1Ra
	 IRZna7MOiy5fKpANJold+64UL1Knviv+pbN2forCNELEDTK8l0r9/JqAolMzz6xGWv6Zv
	 ifvprqDGA3d3mDo/jcW+scaR3UsVw9xgP7uiVetcHxBYgGI0rlAQDmc80Ac+NCscHKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DR1BtXMkFBvlkFMM39mn6D+lt2Vy04858+sDPBBy/Ic=;
	b=bB7cNcexV6WgFHYEdYTS8+BOShCYgaSf/3PE0J+vBzCwfkdz4Mwdw8UE3uMr/btChkjS
	 oL9iPfrz5aAGk0lj9qvGlBYpHQXcUPNJCaitBktRaUyKYLNetGwKhuBCLIyMV9UouWd9E
	 obY/pDG3S3ADvLN0R/udDtzaP5+fGkIYdq01+4WAbBBLA7zBVsElGb1VD5vmuC1lMWaiU
	 pyc9RZKkmxxLNnfI36ezr6rgEtNo8FR9vRlwGHLgQKJv8BdnvyZMq1uKNBcPRM4py4wfx
	 mQEXnlWSU+ylCtSwLkiaxKgqXJZz4Y5nvwrcQJ5zMM+5XN8nHnsci1+kLhtnL2/4DlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wuid6MXb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A653606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A653606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wuid6MXb
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9245325b810so23203126d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:53:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797623586; cv=none;
        d=google.com; s=arc-20260327;
        b=MXYuE5Ip0pOF5BT6/f1nYU23fp9EOMKlLnoIMrC9sOqkoqB4/UMHdIwJ1PKhmhK8To
         M6VuZsy3VUfN85XD4Wo90nqAk35cbuHAE7vv7aLHWQpdOI8AhiB0qf1UtCr71yvcZCkD
         z+zOczRrm5wrc2eUHhH53pAW+RigeOD3sY2UgPyHW3uWbY+zcdQcdUjmATISgOBdJuTt
         sp8BUJtoWWBSZLJdpcA2oRnJ/jJhCv0dm30Fej8Vk/V9po8awdnvTZGng9XvgwhL1Q+f
         JP12AvySPYiprl/M5IvN0ihIlxP+DLlD71YEZmVlbsXlZMugoJMAyrmOc4LnhLREpED4
         rdyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=DR1BtXMkFBvlkFMM39mn6D+lt2Vy04858+sDPBBy/Ic=;
        fh=rDkPDEMDuhwhzY3g+U0xVf+rGTzyI8ZKfLAba7aL4As=;
        b=BxzY9g6AGTSOwC8bLakEWj7YGtdzn3DUzD1uffULe8MpKp30HCBepvowieZMenFsBY
         TzDkFVUGD62EzGJ4OeQJOy6770VTWx5KV706hPGLqe260zrjoD0ZPde1KJMUV2l1elSC
         K84nddE/bd2UrOVGlk1nHYmfzwrYD25uSISYOQRmwbSfVeOPqVnpVmvWLZ/MxBSSoP76
         4G5JNFd6X6NGISyxphjpJB4d1CofMUyrrtV+93VFFzyWWgIoD4P+WLTflonRP84W6ehJ
         DIFWUZm5MkfSdCjuuLUnQLd/sIP4+c2d+lcc15+deXkTJFDoko/5p19SAamYKoEF+gxo
         sX9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797623586; x=1798228386; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DR1BtXMkFBvlkFMM39mn6D+lt2Vy04858+sDPBBy/Ic=;
        b=Wuid6MXbRPYKT7HSL7d0yzEIv7t2pTGJyd2nLu/bOJV/36H+IXp3aIYji4jVQ34zjd
         Z+nLKzLY7Zew0NqkMnOdkpoUICVXyg83Eh8PYNtpDRyLVfjtdw2dvJpkJiZgu+j+xR62
         AcSRINxXa+ZuYvVbgfcyPfpTXgKhCHIdwWeOqt+WQ3JFClHyJno2zw034lgiIzW9XRas
         bNnfFPQr//+vr6De14oZclqba7V5x76Ido9xf4yEY87emV2HRGbzVxr6tZxbl36ZetXG
         8tSJ5Qt53vTwk6YTHmYeT1rhIuCQcPVvG4MrvraPHRF4H7prRdCMjPr0J9vLobdhI6hk
         4iAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623586; x=1798228386;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DR1BtXMkFBvlkFMM39mn6D+lt2Vy04858+sDPBBy/Ic=;
        b=I8rLpvrma1iMkm9pCHLz9qJMj7VHNOx04etjseU/SP4HMIzBXqkUj9GgLZ6/GWkKzp
         bIk11riSxV7Nk7TvHIcUyZdpCN1zEiAf0ALGJG2MSbX8le9ufaKC4nCp7l2snoAN7B6L
         Bi9HV3ZxVihP2rD8LnSmRNI9L2ApFd6SX5G2Tk+jrnKwXSy2nnGCYKy+AUuWOxaIPYjv
         2xDG7GXdDKo+s/tRpMuawVUuzcV/lTZpGKK/H20UKIrlsZt/rVPFMl7nasAJQIz0Ts1D
         ++wa4TbV4zqPJ1qYCYL6P/KQLIkGc9HShC3T9ppBuRwA8AHavh2tr/WTleqCXEOSB+XE
         HQ2g==
X-Forwarded-Encrypted: i=1; AL+hErEtTjQaZGoIfqfr3zgYlYM+JjfzkCJubvOwPqAPcBzjuNaCbCgUmdp0IZaAKtmEuQHsMc03kTrL/4tWDFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPPFb4JEpe9C3dmf9pSDucIE7mHT+O4E4zH9Joe5cZiR8WxFkE
	ulkZVDEGPCbjrvpap2f4xWMSSKJ+VOA4u+wOrlWsbtK0pUQIJYP57HTef3tMnmi0KyCJyvNHzPP
	4sU/lCaJky1VwyoV5FI46aGuTAEddwAiWn7Js8iTT
X-Gm-Gg: AZFdTZfTCBb7bSy0RR2Q9hNWHx+Z7RgDHBEPHEKwSVa0nwzyfotUdnkaRhg4nWkiphe
	1GuLdHWzBR8k24PLWYOhb/cIinzGptWZTj5IBtMztKtw/kCcZpYcEXpdne15ALPfD8nkakSFiWe
	h/etrjc8hXuQhLy3Y/qaXIhXmVMikRIU7HlZwmsrc3eElMG8QeuryK4YvyxAxuTs2eqpWc3tePL
	/F33jmQb+rEWKfbaV0sacmA7/xub0YsUkNmbsM6NxYkmv9vkM9j3eoEUdKlek4u3QXnQMAc/PbO
	dqqHrbLFbMSByfxSOBOvMB7pkwBJ3pX0TY8u77w7U9RAbNBFbc7FviF2OOZgxg6EA2FDAor6PZ/
	niM8lIdm8SWGQFbagcBt7OatCXXWRnOpLjpnR/pF2trj3BpabWRRfroEG4A2/GG233/PnV6n++H
	Ja15kst4eap+1sS+vh7PGNKUHVR5LzhwOveeLgciGHE246
X-Received: by 2002:a05:6214:5913:b0:921:69ec:ebb1 with SMTP id
 6a1803df08f44-9246044a5aemr59897586d6.12.1797623585272; Fri, 18 Dec 2026
 11:53:05 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:53:04 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <d3326f16-8703-496b-bd98-30c30bc28ed4@gmail.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-21-643564f4f9c6@google.com> <d3326f16-8703-496b-bd98-30c30bc28ed4@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:53:04 -0800
X-Gm-Features: Aa3M54rq6GyVmhWFa5ek2Rl1qplzP3LoWNN6v6Q9Sqwf4oftX3sGufSsk9Am9HM
Message-ID: <CAEvNRgGM8o2s8xrvzQH6tp_CsvRV4ue_ywfMJ8YxrCXRDcCR0Q@mail.gmail.com>
Subject: Re: [PATCH RFC 21/21] selftests/mm: add shared unreserved allocation
 rollback HugeTLB test
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>, 
	Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>, Gregory Price <gourry@gourry.net>, 
	Hanxiang Xu <xuhx@hust.edu.cn>, Hongfu Li <lihongfu@kylinos.cn>, 
	Jianyue Wu <wujianyue000@gmail.com>, Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
	Josef Bacik <josef@toxicpanda.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Kaitao Cheng <kaitao.cheng@linux.dev>, Karl Mehltretter <kmehltretter@gmail.com>, 
	Lance Yang <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>, 
	Usama Arif <usama.arif@linux.dev>, Wupeng Ma <mawupeng1@huawei.com>, 
	Zhao Li <enderaoelyther@gmail.com>
Content-Type: text/plain; charset="UTF-8"

"Jose A. Perez de Azpillaga" <azpijr@gmail.com> writes:

> On 12/14/26 3:56 AM, Ackerley Tng via B4 Relay wrote:
>> From: Ackerley Tng <ackerleytng@google.com>
>>
>> When an unreserved shared mapping allocates a hugepage using a subpool
>> minimum reservation and then fails before instantiating the page, the
>> error path removes the reservation map entry while leaving the
>> restore-reserve flag set on the folio. Freeing the folio then
>> increments the global reservation count without returning the page to
>> the subpool, draining subpool minimum reserves and leaking subpool
>> usage and global reservations that survive unmount.
>
> if I'm not wrong, with the flag set the entry stays in the reserve map,
> and truncation gives it back to the subpool, so nothing survives unmount.
>
> [snip]
>
>> +	nr_rollbacks = variant->min_hpages > 0 ? variant->min_hpages : 1;
>> +	for (i = 0; i < nr_rollbacks; i++) {
>> +		uffd_copy.dst = (unsigned long)addr;
>
> all the copies hit the same index, so the floor never drains and
> min_only passes even without David's fix.
>
> maybe use a different index each time, min_hpages + 1 of them?
>

You're entirely, right, thanks for your review!

Even after hitting multiple indices, min_only still passes because with
min_only, statfs always returns -1 and doesn't expose the subpool's
used_hpages state (which is what caught the error for the min_and_max
case).

I'll be adding an additional allocation so that we can use the global
reservation count to expose the accounting error.

I'll hold back on sending out the new revision for now to get more
reviews and opinions on the direction. :)

Also, actually imo this test is a little too dependent on uffd to
exercise something deep within the kernel, I think we should probably
use a kunit test.

That would require more refactoring of the kernel and the accounting,
which is perhaps the next phase.

I'm thinking to use this test to check the process of refactoring
HugeTLB accounting, then as part of that refactoring, also make it
testable from ground up.

> --
> cheers,
> jose a. p-a
