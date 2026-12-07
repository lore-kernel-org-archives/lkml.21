Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638761;
	b=qJo6wssA0nRKrXPIXNbxOsjT4RM9hwRGF9mm6v6GQFWRefGkSPCtlej8Ahc56wA0nsfJ
	 +IS3Ml/wXmDTOsToV3hiFOvgBunIVIZlfRIeMFyMU3M0ig+OQYiEnhJfCXDjKAHatjPlf
	 dLMbQTTfKdgDtzLZC/cgoYua3Vdolon15zB3UB9JetAtjaHkAKyEIg+u9hnc8fPli3jVe
	 7VDQmN4CE0sD1G7mgpJ96o5NskQWLHdDh2oWPPWoMA6hGGgJ0ynN1ZB4z88naYVn49GSz
	 jsSAz8v1qbNDeXtFzVmx87MwzYt7yGCeMFpitu/XmdDX10hcSfHh8N/1Av4El5jNnsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638761;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=06CZm4SuOmgk5IBNUgyWAk4qUXEsSzACqX35frqvArE=;
	b=oLPkYuAXMHBDkAqKg4mnmM1pkNdLNWGaYUCbn9IP5R/3brkxU9cmMOoMn+Le6dAjnTYI
	 1d6WNS3b38Mn3gsebdIhDnmrUXmNpm6Cz7a2/E6e2TdL1jStRsaoRdUFsA6iuf9SBhyyT
	 FYnsDuHu05A5iEPXf2kMhiMA6hUGcrNtnBjnWe7hykOQBH+TPk8TW8gODbSVEZd3y2lWX
	 cCgkmOe7f46FZOtvuO4hcOgUEcQzDDAJDdWG+GlMMVKgx/msdpPixVO5Vu3G1U49ryzsc
	 YxckzbEX7XTBoA/Hs5B8BT3sJnpcuZFXCBG0RFTR5qXggbW7/BzGtlFUcPA1y2Ezakw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asJmLSSy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D20C606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asJmLSSy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39BAC1F00A18
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638761;
	bh=06CZm4SuOmgk5IBNUgyWAk4qUXEsSzACqX35frqvArE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=asJmLSSyILzGE0SeP2Ghn/Qm4ivurVYiVg7Mz4TocLHbCA/SRysLzHFHFtL0M5i6Q
	 /kiB4tjpepYVft04kswByclO5REvu4VJlDidwT/+bzGWrSm1qJgQCnqY9EZSdj2zxA
	 6oLf6oc4bEAhqvqjGwTGKyF9TOf3mZBMkMeQzmX8c7zBOoE2vQQaf0ccMNFs7jkAnk
	 XoEILejCpySZheBAV+3NNUoo0bnqb0XUo6QJ9i04HgtEvpUwxjt4sLU45NOl+PSX/B
	 GU/eEnlkCKPp86SjLRc/dklq4yGa3U5diTd3C0N9VDp07Vrk2iZD9Q3IhcIEtXnS7I
	 7gh43YtJiktrA==
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92110499585so29744816d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:19:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGHdpCKn3rFgAqnqeGBkgKIA1T0IkW+ut8kEcqWSEowZeGQWAIbW/XAYD1pmw7H22f/6lzsl9l3BdTBxkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHApfo0ECyaBV2Gz+wgDJdOeKGWnnvw41YhDG8PQOKvR6f9siV
	dAF+OE8Xob8gZsZ2b0r2V6r10cTQCRw5UINAKiIdA6KNaezYPpWA200Xc7NqvjcLBJpszz77ean
	EDU9PBybT7g2hGyXv1v+nTS6E6rN1VZ4=
X-Received: by 2002:ad4:4ea4:0:b0:921:dfc6:5f43 with SMTP id
 6a1803df08f44-921e23b0815mr155166776d6.7.1796638760631; Mon, 07 Dec 2026
 02:19:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
In-Reply-To: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 7 Dec 2026 23:19:07 +1300
X-Gmail-Original-Message-ID: <CAGsJ_4yz==eroo6ioGnPDNW2n8Fabg8xW1QBBb=7WNOTHO6ENg@mail.gmail.com>
X-Gm-Features: Aa3M54puEXoo7Iot8674uM3A369nuV9rYLtVRmTSDjpvh5a3jYNLkEb8gQJxdyA
Message-ID: <CAGsJ_4yz==eroo6ioGnPDNW2n8Fabg8xW1QBBb=7WNOTHO6ENg@mail.gmail.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
To: tarunsahu@google.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org, 
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 6:58=E2=80=AFAM <tarunsahu@google.com> wrote:

[...]

>
> Questions for Discussion
> ------------------------
>
> 1. Are others seeing this in production or testing (either with small/
>    moderate CMA like 10% / 64 GiB or large CMA like 90% of RAM)?

I recall discussing this issue quite often a few years ago on Android
systems, where physically contiguous DMA-BUF allocations were backed
by CMA.

However, I haven't received any such reports in the past two years,
probably because more and more devices now have SMMU/IOMMU support,
reducing the need for large CMA reservations.

Thanks,
Barry
