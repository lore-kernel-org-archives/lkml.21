Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796309604;
	b=q7FU5forpnuEgCC0kH5kbSOvV8YAvRjcqVUJK8dUIwGxxCcDCJibbYWq/8RtGFVSZFft
	 KJTmgTtFOxI4mUEbz59BhEu52SbMG1B3xnJh4xDGimXlr1nRueNgpl48BxI8VZQfb6z1s
	 D/zBCAze5IvNcih1IJp6ihOq5coPQBpTmWxL1CRItnbLOPDVZjZgdq3I6GyEh9IMhheOk
	 eG8SO3zTUtPlJ9mOIovJGSdIFQCyjc/Kafv97HZMHWC1w16hd2E76y0YeX5qSV5CdO0YT
	 ayMiXNQMiFXEVkHNuMrffAnhsIf+uB8siTfGXELVvpdfkqJBHsCYrOJNuzOYH2ZJA6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=x+JR1TVtbK3/dYOwrwmZOJS0XzoyP7tdloUPS9O+OkI=;
	b=IoMd5GUntGk2rOqBhi+u2deIV5VvWGZqMIchvSbebQuynrXx3jTrluRBb7+whqGdKXrg
	 GuCodz0w6Wq4Jn4mcDTqWhUX9+knMwmisb8M7umr+uOMV2pnTQds04lA5lgyHS8M4CH7G
	 hAGh6EZY/Ovi7pjsx+rpuSy8oVpBaRMeOEaybhUzX0qOSMCLlNhxnjPpuyfe2X0SSbL5d
	 PvdJqFyxRozhhZNNO8sbpm0Ng1XdW6+0J0C3LUHTy+jx5YUqdXFjM2+KOqNTu4ykJdHZV
	 eiCxCBpxaDexOZc/HQyBE1NGmy6GDLoXMl+EqaZGjdcMyzzOfuUsGuqKxXsaEknOJSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=UmIztfpY;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7316E606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7316E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=UmIztfpY
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EAUCR1147629
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 06:53:22 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=x+JR1TVtbK3/dYOwrwmZOJS0XzoyP7tdloUPS
	9O+OkI=; b=UmIztfpYe32xPRCU37IE72pbS7Asx9BP37vObZmdcAeq9MLv7i9KU
	Q2RILNq6dEBcEYkWpWlFb+xMrvjeSW3yoqj4l3gRU0HP7oOkqgKb7JQhj53PtF0A
	R07yJXAj3hw3bu4X2g8RyRmEpa0oautdFZjTB5+u9axoshSYLwscgbNt9HqsFu3Q
	HsOBn1cTviWSAJl13c4jCV5nKTjTgWfZzmZ1WYiI6aHTVCgdJlW/lgSm/2axfPeR
	Qmq+YukeHJKCVfD4whfq4HfOrkOFGWdSo6y826fgv2EgJU1egvcYlVvJhlMAZpXc
	nrP1Bal8UQb22CGwfarvYAq4WXbe8bZsg==
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4javyucd8u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:53:22 -0800 (PST)
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c50c9af44d6so151431166b.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:53:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796309601; cv=none;
        d=google.com; s=arc-20260327;
        b=TWVzwVts/SB5aIF/TD/hooJQ1arsXFyiCmOqVWYRSO3LwNPxM1gZuluzKY01FKFmyM
         7Kjwea3WBTWF1CcySH9OkjMrYbYORwH/R7Ns669z5y5IG2cP/jFz/mb3AEJIyoq3R+Zf
         1RWC/AGW/9KAOYtCQT7SjyZCO50WKvYePA2+yJklQ6p6sAR5V2kIbfdFSTkuCi3ErZrw
         r4JgRdlA5jOf92kWEwudZtQEPxfZPKCvk0p2t9JOTgB66XE/cYcN3SPcEMp5CTalNIXb
         8wC18kcMHM3ebkI0xrum7ZHUaW3ArjNA+trqh8H5G8TwejRXo3H+1zY6tnlLpI0C+pue
         icvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=MplqkUDBXMEpolp751aaE6eBp5N/ltOFXdniBkW+Tss=;
        fh=K7/bBiJuS9DT3vBa0Ws9epMMW/OYlGZdUCLRYPeD/2I=;
        b=ZSDZmbYULKdaRcJbyw8XpLXBmWdZydLccMYdjo6R2lb1IIbbpIHsm7l33Uy8oVFK4C
         RObIe048SFs7dKndU07SYchv4+OzL8VMiK80uW1Yz2WLYOLe5L4MJSxoXbE1clR9L5Bx
         UaRBymUovlPuh/+Adie7h5AFeWyvd3CjFvPKmkraen0/NkJO19xS0B64dj+qa7HIi6h7
         Kp+0uOGioa4j1pRTEZtK9dDeaHZWH43skzSi3I/tG17RCH4lpeNiuIFTmXv02Gml2k4k
         xzpil9l2pwIBenA/rFJylybzZQ4SkCztStyiH+byfQVqd4NJv3DXnBHztSj2J1nB1KoX
         9YRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309601; x=1796914401;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MplqkUDBXMEpolp751aaE6eBp5N/ltOFXdniBkW+Tss=;
        b=gV3S7ryRiCb961Ht/DppAEU4LJBo1GEfJtLNhVydIWm9PRRD63s+3+rcOU4DHienTn
         yVQCtZ7f5tclORI9xknHsGT8s6YRzG9wHUasgLWqGLi2QGgXByvD8yZ3G/c8HR0rPFK3
         3ZMWdcax4Pr8Fe262DrK4Fg+qy8Ad7mHmxlF/wzh4MJq9zQPrYyB4B6lHg5OHYvI4Ffd
         XYFVqYMCV+/Y/Szpp3e7UNnr0dEcZiuqR+sXoPIsxoyKo90PmCv5a6/oObIC+SaLD9jz
         gDySUmsuEd3tKhrXCe4mGGwOU1N+Pk7whvmHU4qqGnbaRB4S+rl87Ys3E0LDXjhwyX2+
         Nbvw==
X-Forwarded-Encrypted: i=1; AL+hErFfvHo5LtuCU4epFcK69BVf5sOYp/wl7jtkYavcF7vNBfR/L0yncFzVNuznJNCQmcGy+mLbnIHZqkogJp8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+cSjM3B3N0VYOtxFQIaDRFGnxa95+xZaaRZWaWvy+AOF1mAOr
	sE93ApJllDxAZo6Rc4kEykCTU9B09CScTGkTmR3SgehQL1aLAKf0WjrVnudAcdUbo0DeZFnrtmD
	8bfWaICbj+1fv3yi011tiFoG+cFTCquyVXeBZUto2JsAhXzP4lYzavcPbLpDD9ZS8AMhbU4+uff
	3/8+5oOg5pYbwFgdwdaqLuvHEAQ2GojyfsEuSjnyE=
X-Gm-Gg: AZFdTZfK6dAmLts9mIPT2hZmEhKMUex7/K2NuQ9ekp3eDekpXEO9/Tq4YJ94O1pWhof
	ViRDtcSNtFXGxkvlcGUDbXGGGbcRBw8KI5jilju03oWynvLAK4yWrzij21kgrcnLYvsOvrpV1G/
	4M6BZH74xXircBISQmEjBser1SMBJZ8vlil/HVggE10JgcylDlLijpO037wuaUT8V00ehhc8c2t
	rB3vCq3FIrdSH78XA==
X-Received: by 2002:a17:907:7b94:b0:c51:369a:4263 with SMTP id a640c23a62f3a-c5249062439mr199104166b.10.1796309600909;
        Thu, 03 Dec 2026 06:53:20 -0800 (PST)
X-Received: by 2002:a17:907:7b94:b0:c51:369a:4263 with SMTP id
 a640c23a62f3a-c5249062439mr199099866b.10.1796309600381; Thu, 03 Dec 2026
 06:53:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202102818.1317130-1-alex@ghiti.fr> <axBclzdTGie9Szz2@linux.dev>
In-Reply-To: <axBclzdTGie9Szz2@linux.dev>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 3 Dec 2026 15:53:08 +0100
X-Gm-Features: Aa3M54rMXTzPBjTW0F1h6H3AK5w9ss40xIJZZ6WDjB-jOrmy5tw6JJ4ks0_8JpU
Message-ID: <CAEmasaW1OYAiUaeDHXzK+sxsD_bPFD1wo-+dPLJ4BzNffABkmA@mail.gmail.com>
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP MADV_DONTNEED
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
        Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
        Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
        Kiryl Shutsemau <kas@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
        Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
        Lorenzo Stoakes <ljs@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>,
        Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX9HCY2jrUj0Yn
 9RjZPHP2zmOyXfGEoQYe99Uy25OvuaEyZOf7DghyJAFaICo54HU5eYGt2q6uteemtnpK9kTo1xo
 Ok271ajNoN2mNdn0QP+11h0bd/sFZdM=
X-Authority-Analysis: v=2.4 cv=bfr+w+PB c=1 sm=1 tr=0 ts=6b118262 cx=c_pps
 a=D+UBI74RbQA8i2EYnbuvxw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=wpfVPzegXHpEFt3DAXn9:22
 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=d4qf1bUFZtz9g2vtEu4A:9 a=QEXdDO2ut3YA:10
 a=PsfoTyiJ_72bb7xyA04f:22
X-Proofpoint-GUID: F6JNkVRrAWqYlu358pIKdJJP4lhoVnh5
X-Proofpoint-ORIG-GUID: F6JNkVRrAWqYlu358pIKdJJP4lhoVnh5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX1LBGNG9l1Xkn
 7/cMA+MWikq6TLbJOxU0g+fkeszO7XAjWU2R65mKXbyJ3r9ehteCZtaEdO8Eogkp7t8+7KZwpIs
 xUqeQblqFWu0SdwijNGOTqAvm5VyakXTqSwKuN5PDbz+5zT3dojNXTqVQZ0zaxkFx0OHz7xZJzS
 vYUpXye1V3KyC3ijFzZwAzE6y/0NqjDOxvHRNlb/zI3DXBqKnlaQH7WV4vHjXP+HV2+ifcC0Khd
 n/bJsdiA8cpg4x2oK9uFJPfakCqnZOReYV6zhnCzQ3G3bH+Os+13E2CcLCf/P7mEoS2v88RSYGf
 BFTFhnG8xwRiVvEdkZO4kPs61uTU0cYbdsszsYwBXU08UROXntgAReyMONRZ0DAlpVIURaRpYkI
 6uwf3qpEFCZWRVB5PRaK8/lqc1PdJpjcJnBUFWXXL+5EF8Y2XhBkbVmdzBimv4+iQaTWxhvbfGe
 NstlztBBmLyydspNEBw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01

Hi Shakeel,

On Wed, Dec 2, 2026 at 7:04=E2=80=AFPM Shakeel Butt <shakeel.butt@linux.dev=
> wrote:
>
> >
> On Wed, Dec 02, 2026 at 11:28:10AM +0100, Alexandre Ghiti wrote:
> > MADV_DONTNEED on a range that covers only part of a PMD-mapped THP spli=
ts
> > the PMD and zaps the PTEs of the range. The THP itself is not freed: it
> > stays allocated and charged as a whole, now partially mapped, until the
> > deferred split shrinker splits it under memory pressure. Until then the
> > process has lost the PMD mapping, and the TLB reach that comes with it,=
 for
> > no memory benefit.
>
> Isn't the actual problem higher and unexpected memory usage? Application =
or the
> malloc implementations do madvise(MADV_DONTNEED) to release memory and ex=
pect at
> least decrease in RSS. Why not fix the cgroup memory usage as well by
> synchronously break the THP as well. See
> https://lore.kernel.org/all/20211120201230.920082-1-shakeelb@google.com/
>
>

The memcg charge is not the problem I'm facing (though it exists!). My
issue is that the allocator leaves many partially mapped THPs, even
when that memory may be reused soon after (which userspace can't
easily know), and the TLB benefit  goes away.

If the allocator stops purging hugepages that are only partly free,
the THPs stay intact (along with the TLB benefit) but RSS grows
noticeably, which is also unacceptable.

So what I'm looking for is a way for userspace to tell the kernel
which parts of a THP are free, so that the kernel can reclaim that
internal fragmentation when the memory is actually needed.

But since David says MADV_DONTNEED means zap, I'll try something else.

Thanks anyway for the link!

Alex
