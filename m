Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279117;
	b=MkZQg85dds+VVAsl1ETF2w7rqk19nppNspuwY2aU3CJHuHnXKagOACkM9rYMB8X96pbX
	 gOvSpfkU5YTCQeeeI+Q/ZR2JCCZyOX3VYSNx2o+r7Y6bhhb/6hYqw43fr5RleekLMrHmp
	 RUqlAOJualvJ+/CGUo0V26YZb6xm7lcTsSMzsIx/YIqKTouexQa19zIeSuK3Yh/iGQXdR
	 HdAyTUDCor/eP1Kdqy5LVM4BViAPwdzHrvvpWKOhOgB3PZf0Oc0P1fI3XgRTjx8GjF8OE
	 4Ynwt4PaVtXqMeBUCu4XZ3BIxDcaNGDEcsAKE179x2UE0gVW+7DGuQTEU0gpHJOqM8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2TzHSJ5m7y9FB5HNbV35hOZQ+iZN+Q+zsT70QMIM6IY=;
	b=M5PwS7WdfuddysXWAf0lZwOeJeyt8PkcgCKPadfjxldbnAhOZne88co6H6V8x4nxlSb9
	 fzkPMfmbTzIwpHqZFV/1DziNYtj9YD+jg/LzjYdt22fKjM9dpDo8k5/JJObZAhy8PCKaG
	 ph2SXPTUjGWI+jO7mff3+47sUqnQ8LO3VlYJJL3KKkUV+JjfispdnnzsbIrlP0oJC61ka
	 F5sp/GiP75GLgOn4rZpKOzrsm3M2IqqiYrVci/zc5OWwXtCIfx4P/+CndAPPAmPVF8Riz
	 tevUYZPB+7Ne5s2jTRViiqosA6Lga0ukJo7X9h6QDHo02fQF+zBlbGE9lYPPKlOXhUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWsx4eeD;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD504606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD504606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWsx4eeD
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-53664b4860bso43722541cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797279116; x=1797883916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2TzHSJ5m7y9FB5HNbV35hOZQ+iZN+Q+zsT70QMIM6IY=;
        b=IWsx4eeDVe7EXo4vBeZFXdCIS0d94a9npPmTcfGg9w9vgMG6vEsq1wIwhHa65p75q9
         szlysrudsqJZI9UGUOcvqkKC5LpIVGSS9VR0RtlR4RjRvncqyePKlD8NO9jADCU24M7k
         6GY3v9tpGQk9WYSY0suVYsJB6m0OIdrd7bQt+v+G+7oISXfe2X+zAYxlkvMOzCzrgahn
         3LXuOIf9zBvFfRd+I+eIKjB2BqWSbp4Us2PMAUF6BxMMdBQNDzsxdTi6jHfmFZZAXK4A
         Ry47Xtf5YTdLD0zVgaWbmLCEC/Ed34cs3QiO+Zq+TmkVXomcT5t2m7SnVa+Ud2GGW80a
         T3+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279116; x=1797883916;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2TzHSJ5m7y9FB5HNbV35hOZQ+iZN+Q+zsT70QMIM6IY=;
        b=RC3pKz+KOgmHlsrU8u1jvTLGoe+hMb64QiMLrTko1rVU/hW0R3qziC4yhLVBKDskAd
         zjRdiEUcAQ3sAuHMa/T9ZA2X2KOiv7bKjyI4k00C8KI6Ci7f6lQm7Sf2EYjq5STNwaeu
         Rq5h1dSQDskVW6ijufYWXKifcChy14ojFRG/2iZiLv57E6C9KJKN2uW51dktCJXH2+dc
         nHYack6KDD+TWdLdqi5YJIjVlQr9oxFVw6hKHz/hBPkbkde6hukQdMwk4vIUKWZHx4ev
         0bPMwa5CckbmVvfFN8ZoUT3C4L/5TGr3sO1Jnb+bSZ2eGFTBzOADbNiY17lf+KI0EL2D
         a5gw==
X-Forwarded-Encrypted: i=1; AL+hErE3p0xJntiTqTeaHxbHfPoHE6U7qdnYwsPafLJjOhRkYq+XDo1JYHatxMXe52HgsXxQxP6HQPGjc0Yqf1Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ygFpNbcMgKLhwpBr/CO8LpoaXQ8Oa12F+V3qPxE/rn8YPn3dk
	c2Ax2hPBBgscKOeuE+IDgQQT//iNJCTlgBB1LhfZd2NgnjenCYiXz3Gz
X-Gm-Gg: AZFdTZeWmkIOhj6WU3CyjFh222/GW77LQVeoVwopF7eUr6Li/vDhu5ANysAuu/96Dpc
	dp7pqqPVgx6gka6Fhw7bbDOq8n/JNvXDipYku9P8K0pXFh+Z/AKRASuEAaFY4ffnHQ6hWTnONLn
	qiICW6+aa7xV8bgWKIxtlSGxrSGa6A03qHkzFLSarARYRe0+9ZFMw0wyij/CyQChQbsRuhRuGfY
	z4lXWSyO0t7qFhUUhAIuXkRu22m5SFIQGN4zm/udJmrX7hpCGzVIpKyqe5Yyxff+X11xOCZYWev
	vO+q9s6PGQ075GKcry8LEv6bhU+Gd2T3Kg1hJQHfoNkWOaoenifqyd5B9YFIapBJk9VTu1/X/+6
	kYodRT9p7wcCc1reGTbWyq6ylHiVzf5HDnziEWd4MnNK/Mg4RTOJ02Vz5mnXysmIorcNu+9w60V
	8dXMTCDgLDtbq8ZbGJVmqsNgTwdpolZiR3o8eOPvneqL1zX6BI+hLKlb3dFVCwdPL/xgC4qXpXo
	XIbrlkawlT647md3gpRf7feI4cz+SzclItOy2fOs5DPPUUVksIpv5mqvfpuiyxQ3E2APg+xTFQv
	SJiAC07R5Or/zkKl6qH4RaxsRrpUu3BgXE4=
X-Received: by 2002:ac8:5a14:0:b0:55d:33e9:59c with SMTP id d75a77b69052e-55eab58c6ccmr141554591cf.15.1797279115491;
        Mon, 14 Dec 2026 12:11:55 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-55f2fd28c16sm50081081cf.6.2026.12.14.12.11.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:11:55 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Yu Kuai" <yukuai@kernel.org>
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>,
 "Li Nan" <magiclinan@didiglobal.com>, "Ni Xiao" <nixiao@fygo.io>,
 "Xiao Ni" <xiao@kernel.org>, <linux-raid@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] md/md-llbitmap: make dirty infection opt-in and sequential-only
Date: Mon, 14 Dec 2026 12:25:43 -0500
Message-ID: <20261214172543.b00ed00b0826cf8a@gmail.com>
In-Reply-To: <20261210085356.413116-12-yukuai@kernel.org>
References: <20261210085356.413116-1-yukuai@kernel.org>
 <20261210085356.413116-12-yukuai@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Linux v7.4-rc7 and stable v7.3.9, creating a default lockless RAID1
array on 4Kn disks (or on ordinary 512-byte disks with
mdadm --logical-block-size=4096), running a short sequential write, and
stopping the array corrupts the bitmap superblock version on page 0 so
reassembly fails with "unknown bitmap version 33686022" (-EINVAL).

When io_size exceeds BITMAP_DATA_OFFSET (1024 bytes), block 0 of page 0
spans bytes 0..io_size-1 and includes bitmap_super_t. Both
llbitmap_set_page_dirty() and llbitmap_infect_dirty_bits() iterate from
block * io_size to (block + 1) * io_size, overwriting 0x00, 0x01 and
0x07 bytes in bitmap_super_t (including sb->version from 6 to 0x02020206
on RAID1 or 0x03030306 on RAID5) with BitDirty or BitNeedSync.

This patch makes dirty infection opt-in via seq_infect, which hides the
bug by default once merged, but does not fix it: the bug is still hit by
default on v7.4-rc7 and stable kernels, and remains reachable whenever
seq_infect is enabled with sequential writes in block 0.

Clamping the scan and infection start offset to BITMAP_DATA_OFFSET on
page 0 in both loops avoids touching bitmap_super_t.

A minimal reproducer is available privately to maintainers on request.

This was found and reproduced with AI assistance.

Peter
