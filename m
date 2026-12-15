Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296091;
	b=qn4KBDRFNcoVdiZfDyw70pk4SFf3+FD/Is30BsQmtgHWPAY3a1vC+bAEzKwbT2w2LtuD
	 XcF13HBYtkcqFnK8ZHUVoopSeMGiK5BtoO3uuBkV5xHqrR409ZUkiRDTjNddSFjU7CLP/
	 6PxNTIcluF9AH385Bl0V1Xrm0Ij0/NLW2IhCaFhkKVSwUXgxdiiNjbXZeuwQw7mcTt7wZ
	 Zy0v9vHeHgIre1pbCsd/6z/4Sh0tcthYKC6ffs5yD5BuPVzmzEfHbCJnMIO8UdN3Piv2C
	 bn9Y431tv4ZculkzT/QO+WKZiqQOwQt/oDSKKJIhuuLJNDFVUGUvdKMtj1yjVK8Jq7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=7eXyYIjAr5LMyTfQZWLnVDnW1J0WVp2HitFuHUul9n8=;
	b=AW2NUGDAc9dtDpCKa6RTxT25NM6xexF2dJ/Bv+CcMakmBoE8fKfoIbauJY/YlfIN1nbz
	 oNjoRXgO2JYe5liVoPmHb/rBIFnllAkCZiofw/PqwBpIOYfCoxoyBHCoyYwqOgex5SjoS
	 snSszeFDB3e1qrnUPQGwOEoA4xsmCS8k9O7cjP9wVq8QHN+CbXh7zyEEm1ENsMsH7HG6S
	 SXBpZZC0NygrEBncXUVDT48Yl1GuagOd/QHPUD0Q9rNHoN1jn2Fhj4v2CCQPZNWajVGAM
	 JVZ+U8eiI4Z1Jn89tuSYhmYZ2Mo+7wjvZb5xjenN2u+sdIEI5W+BRRnmau8cLHEbF7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Yew2G3Rf;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FBDC606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FBDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Yew2G3Rf
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94ca20396d2so21601085a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797296090; x=1797900890; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7eXyYIjAr5LMyTfQZWLnVDnW1J0WVp2HitFuHUul9n8=;
        b=Yew2G3RffM90X6rWeIypkdM6Socq2OIXmDHeHnFmDAT9Mz6u8zFMRbJhhfDPA7Euhx
         KGLO6iSWH1Jikt9Yt5awB4HNpeUNqfD6KxWTCJ8b5jCQCZVnVAil1Divt5TXDDrhNvPV
         z/eOHtyymu2URce/xdAhJV+qOQ9norg0XYegkIxaSlISHY9BsPjf1VINnqai4o1nnT31
         XfUaN7LTBDDtMvrIymwtJiZTXwbDiplZCB8/Q9qvIgmIl5n06J9UEx6c0J0N2T5x2MFm
         dF8jYdG8aLIpwHqYOiMlTF0F1MDq/upMVNYQ7GYWCOWmnLUxp+0Kobh1ItZBqitu9ifH
         aL7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296090; x=1797900890;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7eXyYIjAr5LMyTfQZWLnVDnW1J0WVp2HitFuHUul9n8=;
        b=hYcWeeXB9Ooi5SSZzFlTEaY4qxVB6M45zBXqtSwRvAmCdLDg+YVU7QaDL+TYzkJSf2
         Nys3nRsKHnsSbjhgTFWgh4LremhbFW5Dkb/Ne0PKZj636xooCALx8+F+REyYu3uLzTHP
         5DN6DB0LDBk6MT++sQjSP8GTY15arJfLsyEMt+u03k3ua/+7nX1JmI61KzB9plEU/8r6
         pMzkCHXbX1QKpsLsJ2mAR0pCz3DhcPHqD60ukL/qfj8KBDnQpMcTABns0AnhoKyNn8G7
         bPOU92Sk0Drh/KipkTdihjl8X+JSafK5C+RAoudPdNwhSUHU6aPmlgLR9Ijh/iWx0UBN
         tT/A==
X-Forwarded-Encrypted: i=1; AL+hErENwbReGQ+I2AayZkvKLeHJYt4YlwDGdH6B1Wsn4abQQsT7LjubjxYvX/tWpGoIYMgFXThgAL6Ue8IsM+M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vV4U53MkxJens4TNq+zGS4J8YZkUFQdRZo/VuWLsMvSKeHx8Y
	UwagJvZ+gpcSkmcIXRX9k0j5pX3KICO6PgFqcnf/9yh+nEtBFuEqZGB+7BUQ16IhPI0=
X-Gm-Gg: AZFdTZfkSI9uKUL6GXlV1w+YvgZ7dId1peg1AJlfQTBsAVphg0Q6Ub4VQkltgxDf86j
	KVplV+KZeL0rSJS6eemQJhOuKRnL2jFnd54wTh35W5Dj1TDJ7hfx1G2XDCkfjUffN6Lfm/BnMtw
	x2kt52hxMmzDV63p5flHe1WyuzgRZ7aIgEGXRUf/oAV3vr4L5Ldi2DB/eGpd8DBLHcbWu6KKrbj
	VnVzK5WGwRgtytaoep0yIevbfJmZXs/+c++fiS/EPn4GLLrg924cRAYwAqmYoJxt1StXWm+1cvC
	KqkEKU51uh1T56y1eZh1WGiFFF6fr7kurYcixUCAiOxztsFiYQ7MorxbKkX0UYZ2dAKEUb6gJcK
	qGBRjPq0i5QV8NeN751PkqHHmTiFJ0QxFWJnqVFT4ZuORZHCafUqtVcHkPjUGA2SSOmg37AoqxT
	M+aMEuE02oPD9jgOdgE4CiUPogmTUxVdTFwv/ZwdHAae+sTP73j02a2VeiXpSUimLhLpu2gYsi3
	iZ3Z0tWKAi6vnS6qD9PjHB0mtwUPORlgxQEzSxJCnbvYCfwzNaJ6iH/yiG5nM13zvS3YiN2gIEn
	bfcxkCOFRy8cFg1vvJRNjj1/35rKY35FE1sephIsEe+M5bv3JdARK/45yDiiomNvk0eVyxienmF
	qW+RfNA==
X-Received: by 2002:a05:620a:4553:b0:949:7b40:5678 with SMTP id af79cd13be357-94b002fd561mr1604915185a.53.1797296090276;
        Mon, 14 Dec 2026 16:54:50 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cad757aa1sm49833385a.27.2026.12.14.16.54.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:54:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mailmap: map old mail addresses of active MM
 contributors
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Balbir Singh <balbirs@nvidia.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Breno Leitao <leitao@debian.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Chris Mason <mason@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 Christoph Lameter <cl@gentwo.org>, 
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Dennis Zhou <dennis@kernel.org>, 
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>, 
 Hugh Dickins <hughd@google.com>, Hui Zhu <zhuhui@kylinos.cn>, 
 Ingo Molnar <mingo@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Josef Bacik <josef@toxicpanda.com>, Kairui Song <kasong@tencent.com>, 
 Luiz Capitulino <luiz.capitulino@linux.dev>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Muhammad Usama Anjum <usama.anjum@arm.com>, 
 Oscar Salvador <osalvador@suse.de>, Pedro Falcato <pfalcato@suse.de>, 
 Peter Zijlstra <peterz@infradead.org>, Rik van Riel <riel@surriel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
 Wei Yang <richard.weiyang@gmail.com>, Zi Yan <ziy@nvidia.com>, 
 Pasha Tatashin <tatashin@kernel.org>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Dave Hansen <daveh@kernel.org>
In-Reply-To: <20261212-b4-mailmap_mm-v1-1-b055c6e0c1c3@kernel.org>
References: <20261212-b4-mailmap_mm-v1-1-b055c6e0c1c3@kernel.org>
Date: Mon, 14 Dec 2026 19:54:48 -0500
Message-Id: <179729608880.3801479.2711097374050691682.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-12 18:47 +0100, David Hildenbrand (Arm) wrote:
> We are missing a bunch of old mail addresses from active MM
> contributors. So people get "surprises" when just using "b4 prep
> --auto-to-cc"/get_maintainer.pl to get the initial set of people to CC.
> 
> This seems to be especially relevant when fixing decade old bugs ;)
> 
> So let's try to improve things and add some more translations.
> 
> While at it, fix up one of Harry's entries, which still maps to the old
> Oracle address.
> 
> Acked-by: Dave Hansen <daveh@kernel.org>
> Acked-by: Balbir Singh <balbirs@nvidia.com>
> Acked-by: Alistair Popple <apopple@nvidia.com>
> Acked-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
> Acked-by: Usama Arif <usama.arif@linux.dev>
> Acked-by: Harry Yoo (Meta) <harry@kernel.org>
> Reviewed-by: Hui Zhu <zhuhui@kylinos.cn>
> Reviewed-by: Pedro Falcato <pfalcato@suse.de>
> Reviewed-by: Ritesh Harjani <ritesh.list@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
