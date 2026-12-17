Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797518430;
	b=K/Ktx0yFbaNcllu2N1GUZc8CPzj4AMH8NbBRwMn34aQf/2CTnwNR6cp4UdcZect0Kb8Y
	 ZfwU3baXw9FSSgFDpIUfarB+ek+iDCsOglLNcMoJFx6pHIyYnHXaeH+fcFOdFKmBXx+EN
	 pl69GHQhZaWyX8e9VNV8q0oIhe+o7DnRtpmwHayhbTZ/kHpdwTA0Ah/AbtHoytoG34UOA
	 Y0I1C0sZ3EDBVFuYn1vo08tkIox9HDQQZG3tHPezlOOcxIFPKtU8pbw1PCoyws3WN44wV
	 ZblmpEquID/qmLh4NinrMNfyUTGoimxvlYxYtDBLYOvsYdOluqYSszcOgQtbe9MJsrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ydL5w8uJxKR1WJ8Wk5FakTzAm11wgH6veN/fOVBEl04=;
	b=Zb7feSwxYEFAlIN3noUskm5A0SslSb0anLlNCAv+uX79SxL9qCWXZRwAcg/+2EaG4tH4
	 4P+wUyELgSJd5EcTz/DyUV7LH4i1p/ksvrXtSNpofAR8wu9sikTPLWl0vUomv3kgRTdn2
	 nfz/V75VDLu5kQLPKekJflH/B2X37euh0ruuHObN04SQiq0saDIjoBtlRjgvyMz1MxGbZ
	 QcSiLu71oA20nXuRtZwnZo1xFnAY3uHYns6GPYrK6VRGy5XDurYMXLD9FNwNMFtqVd8B/
	 4X/uNMXkGyGOHw3RIVgc0mJVgRIOcRplTNZRlBI8V1hdmSLYJh6KvilQn6Z64vFb2nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0XOtemO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B84A606A697
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B84A606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0XOtemO
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-680b4095e4bso743890d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:40:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797518429; cv=none;
        d=google.com; s=arc-20260327;
        b=LmLcqq0aJeM1xooLeHyaHdzTevP6jdl2HQkDgLqyi/H3l2Iu8Wn4IWZJ/PU3WueqVL
         NaZwo99YUBbBH4HhP422v6CWSX/iN3rrZ+v2oyF5DOyMw1isnRlX8y9XH3vxNLBuVoL2
         Bm29z6LK/YeiTexCH1p14Dhceav0lGwhIYxuvB3T+tOd/eXz99OT8QWhBGo6KpvL+4B8
         98ub0wiHYvWEpM4vAJzFZyeKKOFJpbL5xmZUTHSI4tBn/1w5nFJSVRur3C5LCf01tkOz
         m7f7BWZ/0DgdGj80T7+Sx3lMAv6DQ3DoQpLv/oHrQ+96pmaCaht8OCOn4V4DdqoLHLqH
         eLyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ydL5w8uJxKR1WJ8Wk5FakTzAm11wgH6veN/fOVBEl04=;
        fh=wi88s1DxxLm/ZBzN0F/NrE0tHFi6O/WRdDMBQg/RpiM=;
        b=LfekRFfOG7UUy5m54Uza7N4ivsQiA8JtTRATqOnhnxMRxK1mdO73KcXYTTAzgyT88H
         PeCXizwg0layn7357AOeDZKikOojKFH1a7HYeWpp1rghBwgu3PbBzyM2xXfE8fOvKYkc
         WHBiGiozX/b+MeuqN0QPlc+//qdt+HbZLRsQPt2673bB8VezWuRCFW5n8RK3zdOMxUu7
         WrVBlqxIY8CQLGq5nKpd/jQAz17Mk8vVSGf53Pjn1DfDRsfBR3OYqzyTkb+Oo2HtvgTk
         5KGkTYbopHY/o6eS3CeRwA8epNXwdWukpBGMJ5cyrZDanVQpRiQMD1lOV6iLJi0ApPrE
         8glw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518429; x=1798123229; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ydL5w8uJxKR1WJ8Wk5FakTzAm11wgH6veN/fOVBEl04=;
        b=G0XOtemOj47dlXlorUqxjPmFJblJJWVEodKt6y7ihxW3w7/mzCNWkCOXAYTGsk8oJQ
         3VvslmR05ieb21d0QlAbf7Sjys27MQFH2SQC2ptGJHSUPgo3IsNW8WHigfv+EK7QMlVk
         FMpWLf/lXBEQbnkts0Dq89l+o6z2vY6z/IK6J0lXtydW6ab7tldtIh7HAA/l2CdjWtme
         iUqP1u+WF7mlVr6X20Vy16gtXKh+F7spYJg+rKA7MCRokMBumGtYUMmcpQldLT6ZUy/8
         MXTVVNM4Qd/3YDT3qjra8LxoBUjrYQIRsvKxgdiov0kFX8WT0rPhJQFaO0tt32InkeQd
         hmnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518429; x=1798123229;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ydL5w8uJxKR1WJ8Wk5FakTzAm11wgH6veN/fOVBEl04=;
        b=hPoLb88rdHvHt+TvxezOu2rInreQubIhTp+p06hUf/2rBIaSvsKBpsnzrRqrcFbuzb
         DoL6whxmlgqOOEdvPPrbjivfZ4SaYgDgE1aQdYdVz26CsGk2tNXrTXko8e2K6JdNVa03
         5rhFT4xIjjL4aoLeWeKPR6bx4k5QwMnE1XM9nYO/Z+BctYMa0TzncavqMvtryIm8ngW0
         TDm/Mm7IiwzyqkiICWzfXzqb2+wWDWQPWGH+94MRcfNBbRcL3MCola8DeElweklPhV3P
         GVsEESX5Gct/VOnTFpGHrI3CCMOke8XLI5Ml6JPZFzn2MMTB1Ph3RANC5bOH9ap/LZu6
         D1gA==
X-Forwarded-Encrypted: i=1; AL+hErGSEsxPJ14gIGXJMgoi6uq3VtMzx7fzQXoycAtAyTkRLj6uVd1dY1umUPK9f4m5TXsOVEMo48WChfmhb/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFA1n55kqBd6I5D3dLX7WEY2Gb6qPLwe2JNrqnqXuFyzmJ1gebD
	0hI+L43ii5BfaPQNZ2IDA+uMiErybIChjW5uKhN7qOibRq59QS0rXFZnt0wjFudCbbj/VNZWkpI
	2oOC8ZyhXmUbSgwkvGVyh3R5W1vMH/T0=
X-Gm-Gg: AZFdTZc/SikAV8rn1E0Utds9g2E0ahsfytD9GkZxI7KYivTHW5U0d3C2iL/FbZY6DcO
	4CMez8mVgcDoFNGVPS5YYQ+5YY6EFn7oNyi/fvMxPlrrFcGWwBETPUiBOKXeQYbrv3fvZRDx9S3
	5DcmUHPUKms1VtVkU71QhNGCrYCEwOBS/DE0Cx2BSF31UOT7tZHjKzZQuZvwn6Sm0g3zAVagdVe
	TOVjRI2sexfu0itM9kC7PYA6aWOvjW8EjPVHutQUdc3jBBuvGYSe+VProl58tUF+4g5N4nwNi+K
	R1wPMQy0fM8Q4APHqdRVGMM7MWr5nnRKPLnxBhjX3zlzqwwCmJUcEngFCvYq60JMB8wvKOYbVHo
	kg2NbqVCJ83nZFxbwMHdPmWLsrcKFmf5GgVP81NlnbTrSvSzrfreAYlBYd6c+1A4CEOLN1BuFpP
	3gUd+1OwJHReUSatR7WcDM8b3tHy6wdblrOkojm7HeQ2yWEl4=
X-Received: by 2002:a05:690e:419b:b0:680:b691:4650 with SMTP id
 956f58d0204a3-680bd4b1ac4mr786223d50.44.1797518429018; Thu, 17 Dec 2026
 06:40:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214174009.95841-1-ekffu200098@gmail.com> <5e1231d2-6a28-4d34-a607-b09a51c476b4@kernel.org>
In-Reply-To: <5e1231d2-6a28-4d34-a607-b09a51c476b4@kernel.org>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Thu, 17 Dec 2026 23:40:16 +0900
X-Gm-Features: Aa3M54oZn6ezfWAjLkma7_2k9netdSzeRB9AIxPoF8lsAAmd8p_Au8lvoRVcUNU
Message-ID: <CABFDxMFJs1_JT1EYD84ZmhV1pi8qUs9hGbGH+GdM+bXK2GtWMQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] mm/cma, crash: fix wrong reserved CMA size in log messages
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Frank van der Linden <fvdl@google.com>, Jiri Bohac <jbohac@suse.cz>, 
	kexec@lists.infradead.org, "Liam R. Howlett" <liam@infradead.org>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Michal Hocko <mhocko@suse.com>, Vlastimil Babka <vbabka@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, David

2026=EB=85=84 12=EC=9B=94 17=EC=9D=BC (=EB=AA=A9) =EC=98=A4=ED=9B=84 11:15,=
 David Hildenbrand (Arm) <david@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=
=84=B1:
>
> On 12/14/26 18:39, Sang-Heon Jeon wrote:
> > Hello,
> >
> > cma_declare_contiguous_nid() and reserve_crashkernel_cma() print the
> > requested size, but the reserved area is rounded up to
> > CMA_MIN_ALIGNMENT_BYTES. This series makes them print the size of the
> > reserved area instead.
> >
> > Patch 1 fixes the message in cma_declare_contiguous_nid().
>
> IIUC, only patch #1 remains to be picked up, right?
>
> I'd do that after the merge window.

You're right. Thanks for the review :)

> --
> Cheers,
>
> David

Best regards,
Sang-Heon Jeon
