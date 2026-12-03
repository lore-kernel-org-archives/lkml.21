Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327992;
	b=mSUJ64x07RCxAiKEHC5SzYKwbWfm+I5AjiXalQUYNpiP8WSMF3vT9xI7yOxLXry8aG2E
	 aFk9XkrGNTXU2HYTOpHdPmgDgp4uyFpN/TrNpfv5nSZ5M0rbdH9siveJgggFdL6zRF92/
	 i39MhjiLdVccfJhlS0MiuuU85yZZEXfzIymo46WhTVtwG5nruP/X6M1LQcxYZGcs8N6Y5
	 5w1nej3AYCaIrsYXzQC3/9fSzRGwnMsK39770/+8BJ+PgNveLz3oLOu1eySIbiYYGNZqk
	 0g353fVUBubgrL54+2pzacBfLIiZCPZqNpW3Awn25FiiJ6RQ47wJZXc9oeP9NuVMINA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327992;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0sIceae9xwdx4wrlOf4xaV+WbXFjgXiNkfmgluFeEp8=;
	b=Ky4zWYWfuKBOdvGH5SsMHA+H4BQ9yWWJZNfXKFsaUDWP+xnPouLMaFzhkZB5vHbFl4YX
	 beszdgFHVM50Jl8r7/xtmKjidzXHAjlhCv51iR+2VbFJwkgDeU75txQPJW+fAKTFgaU/w
	 eoHHd88jclM5h0TbLCkJpnz1FkhH169TrsCN7VpqNSUdBnQirvY1N+qL5iTllEU/dKr4w
	 Oawl0b1Qz+vEZEEO9nKGyZyYYL9afbTujjeKRoiUeR8GFStKS/vq1ot6WLzOyQtaygPn2
	 Iq0mw2Rbr7xdDELmEFmRFrkKEuRojuCHl8LR/1G16/soSM26z8rMTJbi4w8M9fMieyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9XZbmKF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E387606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9XZbmKF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6ED31F00A02
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327991;
	bh=0sIceae9xwdx4wrlOf4xaV+WbXFjgXiNkfmgluFeEp8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=L9XZbmKFEPNN6i1+dEpT2rSffIfIln526IH4QuJmdktm9qH3kXcwYtbfkS6OPbxbp
	 qMtbfXsMdwYkOzsiP/3ZXO37WSYgB1ffNy4z5OFAryMytOPpLSA17sX5P59hLpEA7j
	 S/3TpANl4V5GxgyhLeclKjuYoMyKyimVJZ/tj/sC2WeZ58b5kWJgWxyI2zilEyc/MY
	 oJlMba3kr/LcpCCCTBvlKwDgooLFdNuEuPC4jWc3e23fQiMJLFe6UddaTEpz7Mo1BH
	 ytSniHZfwhPc8hNlBaxmMEab15KZJxVvqsrGPVbYNUg4FHog8XHzO3DKlySjJpXppH
	 nHPDnzCAjajWg==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5127c7abd5so43056466b.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:59:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGQepLPnH3cidYhTbNVpFT6slYQ7q2rQZFdX7mAOhzXNQb/pnva34CdvAZtcDb0J9R/HnCd3Tpk+Xj9TBA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ma2ogiTO9zZwU2EyrWvcsHVapLmR6HPWzdTStRlaEUODUHzkH
	u9OZJgat4d7ms909K7wa0LkEUnEdk8VMtFZjtAyxf4n2GEgCNxKfoa4qJOaG4fQCWEy6x3rABkB
	pcBCBu/MFVXRgACAe+/2VfOHN3w7SGH1vbmQQF1t4Cg==
X-Received: by 2002:a17:906:c114:b0:c52:490d:70e0 with SMTP id
 a640c23a62f3a-c52490d75a2mr266525066b.37.1796327990808; Thu, 03 Dec 2026
 11:59:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
 <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
 <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
 <CAEmasaXiZ3-0d82pWfwxuVJGURdGB0o+FO0KDGfk0er2Zr3X5Q@mail.gmail.com>
 <CAO9r8zPkSR4jtC6g9e=SavuFSB==T8Ft2zxF+7xEs55jU==pAg@mail.gmail.com>
 <CACePvbUJ6Dz44TOy3PR8drF4=5hYL_mQ+3jjPR=--CZO_ZVhyQ@mail.gmail.com> <CAO9r8zO4TgsuJZw65PWTTAz2PvRwiJ_0YGFO6Z-dgGK3_Lct8A@mail.gmail.com>
In-Reply-To: <CAO9r8zO4TgsuJZw65PWTTAz2PvRwiJ_0YGFO6Z-dgGK3_Lct8A@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Thu, 3 Dec 2026 11:59:37 -0800
X-Gmail-Original-Message-ID: <CACePvbXWTsz_Hscu_BHnf_y2wFykG1RAdsw-HpP+QP8kq7fwGg@mail.gmail.com>
X-Gm-Features: Aa3M54pqPNAtjLOgGP-i6jpF6BGaHLacx56uTHYH1rmn0PqXejwdsXsvscLVzJ4
Message-ID: <CACePvbXWTsz_Hscu_BHnf_y2wFykG1RAdsw-HpP+QP8kq7fwGg@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Yosry Ahmed <yosry@kernel.org>
Cc: Alexandre Ghiti <alexghiti@meta.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 9:01=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote=
:
> > Previously, I suggested reducing the zswap entry size -8 by indexing
> > the pool handle or something similar. The idea is being pursued by
> > someone else but the review got stalled. So if you want to save space
> > there are other low-hanging fruit opportunities.
>
> That was not stalled, it is already merged :)

Oh, wow. That is great news. I somehow got the WRONG impression that
it was given up.

Chris
