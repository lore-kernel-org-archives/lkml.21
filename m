Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796179810;
	b=Lp43LuzP9bXENZpuxEwbzzyBZERdURXtLRVVwGNb8YQTL92Sbbi/BufnXpJrXa7k0piM
	 zzKE2Lqs4cB08HKxJ6Qpz+QdeYrfxs8J63K7eepAsqNCjZxtUynLe4PYka/f1gn9aUjU6
	 X/WzARn2hiRslxCTFo1FeBSv2sIBiQB+jBYU9SyKOyWozL1qHjhgHasXORXXzSm3WAGd2
	 Tr+/REo9V07VeAwW57Rj8FvnD+QPprrFpasKox7GqveK9WsI+1Bj7o8tFko/e4KbftNAn
	 kvwOX3jzEZq5GpdTD0UKNiwbidwkPRqAjsx6veUU5fo0NU4aSjexNC8WUaX9YEmK3WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sXHjAE9RAj95ndRe2x2wRIyt8Hje/kTGGx/vGkaCuzI=;
	b=VKK2q17G8sUyNw/A3RqJ1GGwQFEi5VNr/D/ZAvO29dI34YX+0MxwaVr4qmqyB2UbP/Zk
	 d/OhSsUb7MqXtT2M9jc9iWS//0h3jQJTZKDCkFQ6MsAEqhQ5IK/3+A6vPEviS12C+H+LW
	 ms4f92E2Az8cI2L+D2Ckfq9M5FFTtRfdLtPG0tiTcv7fJ+UbpacugM7lZBOLl9Dc1giOh
	 pKaF4M65pOaF2Cv0ocR2YfP/NeIQcGWtE4dLfNtSM/7KIwxhLLH5gV3Qm4qXVGywl2NqS
	 FVRx8G1wuWtBKvDZHTcsNRBQv+cqc+VMYHYzFW4h0Epn+X0rhqAEAqiF3aY3XCXzz8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="TVtU/eox";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B12606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 02:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B12606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TVtU/eox
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55c7445cf85so56781cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 18:50:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796179808; cv=none;
        d=google.com; s=arc-20260327;
        b=mKn3p6QvcxeBkij/TBrB/CbndMLZhei33ecWm6F3Qy0YfXGQbqKs83X4JscafkIj7m
         /CWdkwwwzybnXfu/37BRcbEH9zN2CNOWBLbJD57o+/qR0C6AxEPGd+K/3mrFNrgrqS9y
         a/4wz+eSENjurryNFyMLxs/kO6NEQ+XYvKcGc6mHTlhroSKGBPoqf9YtZTF85Iq5qH5B
         NrCcqGAp8s/PDf5WMsPJtdfoQo4HFg0nA0ySiO5jWbuyI3j/lnWDGXxZPabv1EW4RLzo
         O7Rac4KhuQVDzQNKOS6VR8UKPT4kEU/bb2bN99KWcMtyhqqdrY84CdkuuXJ27/ch3QGe
         FKDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sXHjAE9RAj95ndRe2x2wRIyt8Hje/kTGGx/vGkaCuzI=;
        fh=xbRxt2NRKs4SGH/MCPon4/pzzMJN+JRPowBPkeg87kU=;
        b=QOu17oKxgPJ0P7gxODTBTNe63F/qhKrry5kM7BMahrrg31/ffNGJjmX6S+d/Ecp/3X
         IvC70gfK3z3MnUs00DdNSQ7Z808qVNRhtrS0MMdz3/6SD0fBnzTca5nUl22vu94ZWtfI
         VtoQhWLJm7YapGwqTPznVkosC+rWnqRht1/5i5/+nXrpGtzBZSXr96/wPd+ERfZTaLIN
         cryw/Vme0VSDDhV0NZbdb6jbqdxwoiLeVpiUJT/iKWut4weliNw6J0uhqm6waoLthItF
         p06SDH8r/dwZtBBjgNY32DtjhnaVtLQXa2y0bO93rLCUw7V8Q7tOqACfaBuF1Hom5vae
         l6MQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179808; x=1796784608; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sXHjAE9RAj95ndRe2x2wRIyt8Hje/kTGGx/vGkaCuzI=;
        b=TVtU/eoxaBt/3dzuMrKLl16figxjerU5BFb6StHtHCKFF6dijEBBA49RAULfI0U9Z9
         BUnc9J/G3zlD0RTKXrZllTuRw4F76jL1ZwfPS8eQaWIX9DgqV7RjJiRTM5E+2Qc7kskc
         YTI7o6hbOqJOllDCyh+8Vavl+mDJktv/0MD5czVDAf5ZVPCyjY8x+1Y/b0AnLoTG8BD5
         vy0zX+pa98BW6L97uPV7o6LT5Tw28OjDGiWfyFi/64NYI4cbaqCHRRLXd81RMfSGFszj
         41YjiSetUy5Jrno9NhtcQvWsMSj8C/omYEwTtP+S5IlslevsNHqDlSKoL4A00XkOaqEc
         W1AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179808; x=1796784608;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sXHjAE9RAj95ndRe2x2wRIyt8Hje/kTGGx/vGkaCuzI=;
        b=asxVfkNZtYH+NgbbPxHEHqLHcdzSvPsKuo3Os3IuYMPVNBF89o48Lxzs2AgwIswJxG
         tCsvk9q8b4WE8KXHmxKiA5LaFyIBivcUQwQnpvAv2Q7OPm2ejP46dNNWZM9CH1K/B4wL
         YTSBj7vTtHo3S1CGr49eneDy150jYIdeFvzK70aXTpSpAWIhIbA2rtvX+W4bRc9jeAj5
         BLjLlyYHENihJRMvAzyayrrc6sUK5gnuVvx3Ly3toSj4D53TtjlNsKceUNH5Wz2uR1Jn
         cCV1s75nP3xdFGuXTN1ZrZbnBZpDWefgG7W7ERg2/Y5WfHlqitP7vwKATNmOCWGRS+AT
         vxKQ==
X-Forwarded-Encrypted: i=1; AL+hErFpKiHBLqUuPyIHSmRaZUKYiqJZdDbNN6q4E6hFmS2YXIAjrusGtLXOqKI0ClecxlAgzDW3mpsPTgoTtn8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xfpT5Y3mNPJ24bGbvOizbKM/U8naG/WnfERaBV2RR6dKxk67v
	NpS4+XAzQq/E4JPObtiEY3VDxLAZLz8B+fCh4UrC0/ZzOjcZTJngmtvrJa51DDvqG4ZSp/Z8VDt
	+BFC6evLG6wdrGBD1inwPiC13cJYhLylz2O5iqfqf
X-Gm-Gg: AZFdTZdf/Q3RVafVuZVjslN6muX7Sli/pxKDmGhUVzHj9aXTVgmf06DkiRDl55i+D84
	LnSNPUY2npLa7mADwOUVpzuP7qCqzhUHZV79s5bMCN4ZO4Tf0CrxFGxmbNoyTsEhxPCyLd81ZTa
	qekiNnWsQYhG7rx5K1Pj2cEJdQ/UilHFl+OdWoC1V++fosXppwK7OR2tlc5gwphpjXv7vQhtKnJ
	Bl1pTenUhalH1SGf8PtoAesJP1VIb20J60vb9ym2Z5qCKmRlzVj1uUHjYVFexu3nWuiEYiQojqf
	Jx171pqNRhWW6UkexHIYjJgpetZ0Ef5LnW0vEhGBHduASH07MaMEo/h2XRO0hkRV8YgoXNdMHkM
	PtnnX9xa9/ETG3bNtSiGsDnFnjxb/DLIF2dGq1VytKDZwu1x/+QOqW8jr7jTY99NdLTCFyz4=
X-Received: by 2002:a05:622a:8883:b0:52f:8389:29e0 with SMTP id
 d75a77b69052e-55e164ddbc2mr7354341cf.0.1796179807901; Tue, 01 Dec 2026
 18:50:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
 <20261201131135.2914944-2-hanchuanhua@xiaomi.com> <aw7IZ8i6pz9yHEYH@gremlin> <CAD0eUrbpyNFB7nRRb5g-SothGPj41CScx+FL+_W29N++OSbOcw@mail.gmail.com>
In-Reply-To: <CAD0eUrbpyNFB7nRRb5g-SothGPj41CScx+FL+_W29N++OSbOcw@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 18:49:55 -0800
X-Gm-Features: Aa3M54rtggn3xhODEoqvseWM0UEyGrCFP2ym2L3ZLF3dvc6XI6Zu-kobQnjUkQk
Message-ID: <CAJuCfpFP_Zno2pN9GkUGJFKpjbe1=YRF8Qk5tWLck3uadgKFWA@mail.gmail.com>
Subject: Re: [RFC PATCH 1/5] mm/mmap_lock: add vma_start_read_rcu() helper
To: chuanhua han <hanchuanhua802@gmail.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org, Michal Hocko <mhocko@kernel.org>, 
	Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, linux-kernel@vger.kernel.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:24=E2=80=AFPM chuanhua han <hanchuanhua802@gmail.c=
om> wrote:
>
>
>
> Lorenzo Stoakes (ARM) <ljs@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=881=
=E6=97=A5=E5=91=A8=E4=BA=8C 21:24=E5=86=99=E9=81=93=EF=BC=9A
>>
>> NAK. You're not doing this. Any of it, sorry.
>
>
> Understood, and thanks for taking the time to reply.
>
>>
>> On Tue, Dec 01, 2026 at 09:11:31PM +0800, Chuanhua Han wrote:
>> > A later patch makes the MGLRU aging walk lock VMAs one at a time inste=
ad
>> > of holding mmap_lock for the whole mm. The walk only tries to read-loc=
k
>> > each VMA it finds under RCU, and skips the VMA if its lock is held for
>> > write, rather than waiting for the writer. It does so in two places:
>>
>> No.
>>
>> >
>> >  - While iterating the VMA tree under RCU.
>> >
>> >  - While holding a PTE lock, inside the RCU read side critical section
>> >    of pte_offset_map(), to hand the VMA lock off to the next VMA in
>> >    the same PTE table without dropping the PTE lock. Waiting there
>> >    could deadlock: a writer such as mprotect() takes the PTE lock
>> >    after the VMA write lock.
>> >
>>
>> No.
>>
>> > vma_start_read() does not fit the second place, and is awkward in the
>> > first. When it fails, it leaves the RCU read side critical section,
>> > which the PTE table mapped by pte_offset_map() depends on, and the
>> > iteration has to look the next VMA up again. If the VMA has been
>> > recycled for another mm, it also mmdrop()s that mm, and __mmdrop() is
>> > heavy enough that vma_start_read() already defers it until after RCU;
>> > it should not run under a PTE lock either. lock_vma_under_rcu() and
>> > lock_next_vma() build on vma_start_read() and, on failure, retry or
>> > fall back to mmap_lock. The walk cannot open code the locking, which
>> > relies on helpers private to mm/mmap_lock.c.
>>
>> NO.
>>
>> >
>> > Move the body of vma_start_read() into __vma_start_read(), which stays
>> > in the RCU read side critical section and returns the other mm through
>> > @drop_mm instead of dropping it, and rebuild vma_start_read() on top
>> > of it with the same behavior.
>>
>> No.
>>
>> >
>> > Add vma_start_read_rcu() on top of __vma_start_read(). It returns NULL
>> > both when the VMA cannot be locked and when it is detached, since the
>> > walk skips it either way. The caller mmdrop()s the mm returned in
>> > @drop_mm after dropping its spinlocks and leaving RCU, and, as with
>> > any VMA found under RCU, checks that the locked VMA still covers the
>> > range it expects.
>>
>> No.
>>
>> >
>> > No functional change.
>>
>> Not true, you're creating a brand new API and expecting VMA maintainers =
to
>> maintain it indefinitely.
>
>
> Yes, it does add a new API.
>
>>
>> Also to give you free review time.
>>
>> >
>> > Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
>>
>> No thanks.
>>
>> As VMA co-maintainer let me just make this simple - I am not interested =
in
>> changes like this from unknown people, at all. Sorry.
>>
>> LLMs have changed the landscape. Do smaller changes first. I have no
>> confidence you understand any of it.
>
>
> I did use an AI assistant for this series and should have said so, sorry.=
 I'll start with smaller MGLRU patches.
>
> The mmap_lock waits behind the MGLRU walk do cause frame drops on our
> phones, so I'd still like to fix that at some point. If the MGLRU
> maintainers have a preferred direction, I'm happy to hear it.

I looked ahead at what you are doing later in the patchset and yeah,
that's definitely not something I'm comfortable with. Lockless VMA
walks are quite complex, just look at the lock_next_vma()
implementation. Speaking of which, from a quick look at your
walk_trylock_next_vma(), I think it might have been much easier to add
an option for lock_next_vma() to not fall back to mmap_lock, which I
think would have been enough to fit your usecase. I didn't spend much
time exploring that direction but it might be a much simpler change.

Also a side-note about drop_mm part in this patch. In [1] Lorenzo
recently changed vma_start_read() to use mmdrop_async(), so that
"mmdrop() is a heavy operation" thing does not apply anymore.

[1] https://lore.kernel.org/all/20261124-vma-read-lock-mmdrop-async-v1-1-25=
7f99f551de@kernel.org/

>
> Thanks,
> Chuanhua
