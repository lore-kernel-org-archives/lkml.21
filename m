Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365785;
	b=d6jAExtReWF1/w6MWYTACBNp4hk6yI2+9hWanG/UPLrWTGabv0LVMxQLN6mK+Z+HkfX+
	 AlanJrRneQOntCY0/wrpmEEgOC4+vFM48nP9a4Mu3NFW5cc0Qt3cYfnhtkKIN2vzVeNx6
	 7FpAFldL9FKsRjBEONHe/ZPdFHLiGt1hsOdfg6LP4anOzAgn/PrT/epPjzhHHFJ2eLK/S
	 wOeaJwK8B9MvFbGCMqPzHM7QPJv2TPEnVhEnjJi/CrhazLbRFu3Tx2GZQV90zwhvCZLf9
	 joGqfkotan/RcirZPl+krKu7OdKhPbleYtPTc1GznCMAzHgpXSQXxmjMjo6VUTCXKSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=K3Hc2EpRv/gLs9O3igJEywlNyVII4Yk7wG1kBBy43dc=;
	b=XqIED6jvbZvQyOzyE22VcgDRu5R8FJf+Q1+5h6DtkscJ1pJbQG3z0FY0ExhqB0XsUhv1
	 /cGxhjwJbHBnHCMKxsL7LNbH4IejILmaVDKHyYpsuLePggKRyffejSZ9L/AMweVdoQ+Ak
	 1nP9EW4SQCi7X4umx4NfwyZVivK4fN48tQ4Tx5wGihgq8GndhZ/jXp4qQiBo3c+NB0bUw
	 oj2WhMEI1kpen2k2CJyuBaYJjWWxBKQPlJeJqEdMYBBNGEeJZWtMwI8FIRUm+0/7rnW/F
	 e+AtBJ6sAhCkePA1/CK+yEpDE58lXQsJsBGDy4eaJCfYnRvuIEGpE0gcmhoaVcleceA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=E0s8bJXl;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED955606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED955606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=E0s8bJXl
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c559930c761so177626466b.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:16:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797365782; x=1797970582; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K3Hc2EpRv/gLs9O3igJEywlNyVII4Yk7wG1kBBy43dc=;
        b=E0s8bJXlY/p73S5VT+wtwaqgya5UUhbVQQeBn7wdmfimJOd9v8nM4l6QVPTDHLrw6r
         oRuGjWI4CBltyzovRvR4GBXcSbWwaGn/YN0OE69H3jBdJBPqpdH25IMHgr751gdJJYum
         rOnTxp7ucWk3NPshRsT2hcit0FMWsL9lH+xxw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365782; x=1797970582;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K3Hc2EpRv/gLs9O3igJEywlNyVII4Yk7wG1kBBy43dc=;
        b=wIaQcB7Pm2cnMm9VDLSJ+q1yPVHCdcthJ3enrhZiBCB8i2JAbo2MVMQAK4rhB2+m++
         07g/K+nJjygPHensLc0HQ3MDoUq0Fnvp5ay9+e6yungc4qVj7ICS1jndsRhE9zzTFNhp
         tpRNyngDp9hutll96ACET+2N4Erb0BEDwu5X/Dqe7hZuNpirgifzPA+Hx/x9/w63CVNS
         NssNmuvK6izluMjaMRRCRvmyfYNzLjrqiWLmxFL6G9MBYicft29XH+2oMlf4E9aqAvjs
         SO1J3EME2X36WmD9rOYr2Zb0NW9vC2N/BvP+7wA7xqIrBQyXU59IR5uLcu54fJsNAC+R
         N1Ow==
X-Forwarded-Encrypted: i=1; AL+hErHMed72w9BUZtmEjdGQfnzv9nLwZzUDn6GwkLG2RH3cjCAjzsCFOn153Q503bMrDOkkDzTk1LEL1WH29Lw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH52zqfLrDolOPorn/1XJfgqdtGxbCsx85p1v7Fesp/LSnx1cdR
	bLk24De7m+wLAMSl+sUJF5yrFSrqp6BP/kzGz0pzvoWpHEOMyjiIlOOmrPGvcnlOkfLRyGkQry2
	asqrZDNqlQw==
X-Gm-Gg: AZFdTZdmYrfe4kj7i+y8E9T0oeYmUZF0na/TpbfZAcgcy0D6nyqDVS9Oam2aijl3dQs
	Bl31MGKOCfIsSogMeT7tvktEk50RPPwFXXIctQbhsyq0v7jeXDWPVv+//35a0xgGRKweE/FD/yD
	hTin/UATVFUn1M0oHSaHsT5IjAhO1DZWU7Lp68d3ruVOyYKYc2wyvjv4IlC1kQdW3V7N96+9Y8+
	N2ysFKnsYc3E8K2Ia38YU3aMBaDJFcKDnONmRb4uEtXToPd0Zkoq0jtEkksULmnGbYTWn5KWbKX
	cL12hHOl57wA7F8JufCLgg+At18aONNfvrPGqt6sqETrzTfu+kxSqHeN1V0n/iykec/yr5A8pUu
	e+P3+QUnAQcp0hr90Nr45YAe5LsTXbRJZAHKUtrUw48CkxZlrP0LFGPCVmCXrMEHefKzUlaVlzk
	xDJQ+50wDfzpVcVcQaCvxRRtXuAYCRnHDPrsKPEYYafTwTBCG9k3qGsUk2CBoHyG566E80aXwil
	YrU0AenFhxrp8kycVnSf26JjrZSrTn/SW2jtgDA5cRJr9mXwo8SOEnCmXQ96WTfGtko4H3qKxQn
	HJ3ZHPTpwNgRqeDpWgkWfChp9DrHSGqjlUOJyWZLRNmcNkzUjwzZqttFo9QNFjOjFru4808bqIG
	Ohak=
X-Received: by 2002:a17:907:d9f:b0:c55:5357:6082 with SMTP id a640c23a62f3a-c566e6023e0mr62174866b.14.1797365782009;
        Tue, 15 Dec 2026 12:16:22 -0800 (PST)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com. [209.85.208.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670efeab4sm10075366b.81.2026.12.15.12.16.20
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:16:20 -0800 (PST)
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso1415547a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:16:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEy0JY7InQIy5Z7ARlG29Iz1eVKgBgAuc3KEJnQ2qJtBWTmBZPHzTgdvZc1wuH5fzcrbQLTp7zEksUr/wA=@vger.kernel.org
X-Received: by 2002:a17:906:7946:b0:c55:8c17:377d with SMTP id
 a640c23a62f3a-c566e42917cmr50411966b.4.1797365780067; Tue, 15 Dec 2026
 12:16:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215141331.35341-1-mason@kernel.org> <237b298f-c55a-4b28-b4c7-de532875fb77@kernel.org>
In-Reply-To: <237b298f-c55a-4b28-b4c7-de532875fb77@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 15 Dec 2026 12:16:03 -0800
X-Gmail-Original-Message-ID: <CAHk-=wi4OpR2ea+EsGz39t74w-MZctBrf_fFDj1pZW1yBskBOA@mail.gmail.com>
X-Gm-Features: Aa3M54oX6w4fLNkrbns2mu7FDe0_2roTtSGmyD8Hgx6-CL-07wuDqwCDWVePYFE
Message-ID: <CAHk-=wi4OpR2ea+EsGz39t74w-MZctBrf_fFDj1pZW1yBskBOA@mail.gmail.com>
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Chris Mason <mason@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Kairui Song <kasong@tencent.com>, Zi Yan <ziy@nvidia.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 11:02, David Hildenbrand (Arm) <david@kernel.org> wrote:
>
> Okay, that's would be a 7.4 fix .... we're quite late and the fix need a proper
> thought.

Well, if the oops is reproducible, and there's a simple patch with a
fix, the answer seems obvious: apply the fix.

Sure, the fix may want an improved fix later, but right now we seem to
have two options: revert the thing that caused the problem, or apply
the known patch now.

That patch doesn't look disgusting. Or rather, no more disgusting than
the migration code in general. The amount of random ad-hoc list
manipulation in the migration code is clearly a problem. That code is
inscrutable.

That said, looking at this code, I also hate that
"list_del(&folio->lru)" pattern here.

Yes, it's on a local list, but when you use just "list_del()" that
doesn't re-initialize the list pointers, I feel you should immediately
either

 (a) put it on some other list

 (b) free it

 (c) explicitly mark it as being in a state where the list entry is
not valid any more

not leave it around with bad list state randomly and depend on the
list poisoning.

The other places in this code do something _proper_ with the LRU entry, eg

        list_move_tail(&folio->lru, &pending_folios);

or

        list_move_tail(&folio->lru, &unmap_folios);

but this place just removes it from the list and leaves the lru list as garbage.

And no, I don't think that's the reason for the bug, I'm just pointing
out that this is an ugly pattern wrt the folio lru list in general.
Other places do that same thing too - the LRU list is defined by the
head and defined by the state of the folio (I realize it's a union
with other uses), but I have to say that it also makes the code really
really hard to read and probably more fragile as a result.

IOW, I wish we didn't do those random "naked" list_del() cases at all,
and that it would be a much more explicit "this turns the folio
unevictable, and as part of that it removes it from the lru and sets
the mlock count". Because looking at that patch, and looking at the
explanation for it and the code around it, I'm going "yeah, that's
clear as mud".

So *regardless* of how we do this, can we turn that "list_del()" into
a "list_del_init()"?

Because no, I don't think that "but we got an informative oops because
of the LIST_POISON by list_del()" is really much of a real upside.  I
think we'd be much better off if we had stricter rules for the LRU
entry, not "oh, it's not on a list so if you get it wrong you'll get
an oops".

Would using a ldu_del_init() in this case have just made it all work?

              Linus
