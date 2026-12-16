Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797404480;
	b=o/+6VKN6g++a5qiatm41IWUn2hj69s1eWNB8V3v+QPjXUSvFqLHAByFP7DgjbVu74EPA
	 XSXLLc+J63ZVS3iheFtZIP1/3OoGOkGyxluiBqY1Wvyt1bB9xFrBq1Sl68vwXt1kZzFep
	 eG+AHSYfFRiiQZrigWMscwIDG+qQgKF9qiDg9FmjIMgK0o+S3LQF2MS4E3YzaC7cIJOm3
	 4S/sTitSm7H7xyM8TkF6qfXXYgV0mcL8TxcIyzapiD1reL/AutLfftzbxkoYLWqtGHOhy
	 N5yvjZ/q6ehlwYpHVMCZJwqZGLipX4haYarEHc5uA1eGRtjv8F7HdKjMiejmv1BmEkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=M7tkCuSPpaJcx0r3dKTM3dIIGc9fRGJqX2eZFGtWHtc=;
	b=C5rbu9u0Z+0FMgkb2+dcDlSR7Wn5vmbi8TRYgy0h4Klawir5pOu175TWsmgbGI1k/6LD
	 6uOf1HIlgQfOhBXKyWenD2DuVNLvATJC5qk7je/eDBDQJspB4xXsgnQ68yO91fAZE45ir
	 5FxqKQylsYX24bm7o/CS7K1DuxPl7Fk2NMcQP/tEsUqBiHNZrbY2in63uvckFu4PVMjRo
	 Lwn8NJO/bzlufMZ6DSgYr9HSn+G8yWpJXwJEVZ5jlQoEBMQw4NUaqpO1ntSIUX1M2TED5
	 a8vQEH49A73XWgC1VcuD54qnvqcwF8Zoho2X4rOYHA+f1v1ihF5Bjo5Y8yYPuesvsCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mqHNZwyg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB45606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mqHNZwyg
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4f4095a7aso19106947b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:01:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797404479; cv=none;
        d=google.com; s=arc-20260327;
        b=P+PrPihdKkjisc1oqFCveJ0kazKADxEJAehyDJ3WiPywUBb1ILTwwf3vSde9Ml8ZVD
         4CFwS0sRL3Zzf/dgFmO5apUOuKbaYIB0lV/0RB2BfXQbJfkmg3vNoKz1jo3u1O/9HMyM
         PjZXEcRaXZgc9Ul4zn/PcYL2dMp95qcu55QQpCjTpVj+fWLVIY5RjJnxZiivBUVFINLZ
         RKxmtrGbsIx4mdxfGZe4CmnEBL1+XjvrXBEUIqSn1l524AUqGxI3uCVqSsffMlAJGDmC
         6yEh02scyjmW/brp1uxXDU8Xsz4RbUQdOIhrINp18X3kIMX4XdbDBBQMvkyF+aK51vNE
         wcdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M7tkCuSPpaJcx0r3dKTM3dIIGc9fRGJqX2eZFGtWHtc=;
        fh=9Rzvkf5aKcUV7jNS1gGjLbw5l+XG4PnIv1YO5OU5I6U=;
        b=hKtm8cvsaeoyxh4zsqOWMrI3WMZ/Xd4Qz46vNZ4xUQEQJP1KYJcXJ5ZqmH/WGcNbvt
         xnkBkA1QnsTcrMAd7KTDpfBkpATabQ9eUV2MBDFj1S4OiUoRfdkT97b9wrJWU6Gp3W3J
         Jh0twVvy/St6FKMW+mqObpzbMtI//HkPrSAVhDjXk/AGZWda/DIOEhLhwyOnj0l5cVmC
         4TVZG4LQXQDszLwzrrznPAQdMOiBSne4xcd4WWHMJprI8MXF7qUyxpr5elfh9eNVceun
         xNaEz+dHPKb5PAO0g4SfsYE6FMeJedXrp1HAvDuJqNnmIMsBrS/VNEohriZ+0tka4vsX
         zdig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404479; x=1798009279; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M7tkCuSPpaJcx0r3dKTM3dIIGc9fRGJqX2eZFGtWHtc=;
        b=mqHNZwyg7g1Zsy5xW+E9aFQy3sGh2MD8KFtHIAet0rz/EIbQtn4LjVKkFwd6JQhKCR
         UV/Z6m3yGpDr5Jk2VHZLzWNHTizslvdA/owXSC2YaJDaVmWN0mCuJ9mumZlJHNCHnLw9
         ncajSO83eicwoZg0v1f3EVqtClcBqi+GJHgACyNH4hcYjcC43jPhCTPFxIPALj+WkkXJ
         MZ1m+yXrdrde3NNk3qTkcJMvgAfMgPHMfB5GHCc2eyR5lwXtrtIcabElOoSSI1FlLDob
         a6svjnARFnVHL1k/4XmQyorl+RtetTo7w43XC9yC4u+My/HWWVtdzb92WNAkgTYGHEWM
         T0yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404479; x=1798009279;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M7tkCuSPpaJcx0r3dKTM3dIIGc9fRGJqX2eZFGtWHtc=;
        b=WwXvJ0Wli6oM1ptaIQ63MaUVoQ2Q5cxyWAZTAeC35a1KgoGs80tCS6zuM3qSFQZnIU
         qmEo+MOR8P5MJAYG5iwwVy/I795ik0Pp3JPBKW1hQN/1zsWjArIRfa3o61ScYT847CWd
         ztLWpv3lLWcTld19R/w9n3dIDssTpoOrNqsbAQdvVvi6LVkZdz+Irkw0Hn6TSQocyp1t
         KECViexQ9p+joLH3rNWL8IpwPUoUbaXkg3LGCTqA/84a/vZKVq9GinKzCAsgz5175XgA
         UbHU/Az+wWqBBJ3QS0eV0LE7KjVmMw5nVWHCIWkPplMInygXSQ8KkKcRAdNEF6zzWjjF
         A20Q==
X-Forwarded-Encrypted: i=1; AL+hErHsYnBR3duIQ+MiLYGXMUPjLqN278fi3md00rDltZy/sYQbewmRp0hX2Npdd8mxx9kgk08g23607ixzOL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwIsD8I25sjn0Wp0xUDZgay6BUU2GZzr6B3hh5LtNHe+WpshU5
	pxxDDGB8U6fwK0DI52ecXSMauGhh8DJbpKssVfIfSMKXVV2N25TXmK3U1n6RxascEAqyQ3dsWSt
	GS7bbq+EbT+4JTNJo7z8AuVNn+wkAvmE=
X-Gm-Gg: AZFdTZeSmwViQnM05jq+YKZ934ibOaBMxJHBEpa55G8oHZLgmvXhfq6dpfFfaaNg3Nx
	qreWGMc/vJfWapgrwnG39tu0qaWhATG9aQhgzBKG34/hPtujAb9Nd6n+2JSDtEmtlpdcNTOhBWm
	JdL8c1u7KkFClM4h4z/FcB9T4j3v2aqRWoN+d9Iw2JuKvJyokHKLuQARQlwZYXFQU3zdJJ2pU8s
	mNX+FsxTR/HNoa+w98cmCAvWdCF9hsvjt5ZNKC5tGf8JmdStton0bAncyTp6VCdY9lMTZ066Skx
	0+F2ebPZYzq/A0euSNEorXTdZXJfBDJ8i5wHc/WpBhCp84lR6xjayMbdzL9Z6fB8/u1xXm2bPpC
	XdawzF06LiiDu2r8RBdOmdL20hDDKEGfVv/M7m2mxMRbYDi1ZVb6eOfo=
X-Received: by 2002:a53:d016:0:b0:677:d023:49e3 with SMTP id
 956f58d0204a3-680a44ab6e1mr592279d50.65.1797404478739; Tue, 15 Dec 2026
 23:01:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com> <66478b7e-d265-4842-b20e-76985341fb56@kernel.org>
In-Reply-To: <66478b7e-d265-4842-b20e-76985341fb56@kernel.org>
From: Jin Jo <jinjooo0321@gmail.com>
Date: Wed, 16 Dec 2026 16:01:06 +0900
X-Gm-Features: Aa3M54p72rackUrJA2ms5pSB90KEEftgUNCK89t8nG2UmqPuu9COKCC6b-bsAr8
Message-ID: <CAJBmuSizR_UREyFTY-rcRpA0D2Wj7LaCXZTJD3hmdcCJkGjP3Q@mail.gmail.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
To: david@kernel.org
Cc: tarunsahu@google.com, linux-mm@kvack.org, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org, 
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi David,


> BTW, is that also a problem with ZONE_MOVABLE or are we already migrating
> movable memory from ZONE_NORMAL etc to ZONE_MOVABLE when we are tight on
> unmovable memory?
>
> Or is this really only a CMA problem?

This does not appear to be specific to CMA.

A similar issue was reproduced on an unmodified v7.4-rc7
kernel with CMA disabled (x86-64 QEMU, 3 GiB RAM, one NUMA
node, movablecore=1G, no swap and THP disabled).

After anonymous allocations fell back to ZONE_NORMAL, the
initial allocations in ZONE_MOVABLE were released. Memory
pressure was then induced through page table allocations.

All three runs hit OOM during an order-0 page table allocation.
The last complete samples before OOM showed:

 - ZONE_NORMAL free:               2-3 MiB
 - ZONE_MOVABLE free:          953-966 MiB
 - Tracked anon in ZONE_NORMAL:  ~500 MiB

No migration of the tracked anonymous pages to ZONE_MOVABLE
was observed via /proc/self/pagemap.

Georgi recently proposed an RFC [1] addressing a similar zone
imbalance after memory hotplug. The above reproduces a similar
imbalance without memory hotplug.

[1] https://lore.kernel.org/linux-mm/20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com/

Thanks,
Jin Jo



On Mon, 07 Dec 2026 10:36:42 +0100, "David Hildenbrand (Arm)"
<david@kernel.org> wrote:
> On 12/3/26 18:58, tarunsahu@google.com wrote:
> >
> > Hi all,
>
> Hi,
>
> >
> > I would like to start a discussion on whether migration of movable
> > memory to CMA area support is useful for others or not.
>
> BTW, is that also a problem with ZONE_MOVABLE or are we already migrating
> movable memory from ZONE_NORMAL etc to ZONE_MOVABLE when we are tight on
> unmovable memory?
>
> Or is this really only a CMA problem?
>
> --
> Cheers,
>
> David
