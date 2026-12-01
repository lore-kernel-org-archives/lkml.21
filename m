Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143407;
	b=SEamm2o8Z8jiDZHBXNTxd8gBk+shWXrQljxz6+6+DNHpgqNBuigHbMm7KCVeoRnmIi+R
	 jTkF2wZd+etbBSoSEebBBCDFCOeCDZ6HhUgYzE8Ekg+L0hNOo1QMIkQCtf+RpfG7kqXOw
	 LAi7LeIWKrNp1cNZX7teLmQIrxsa6ovo7l1+M2Eudyobr4NzRwE7z7qmo6ADRzAfA6Dwm
	 rRhqJBvSLWz1gVaEk4IUJefhx4ZP4N+e/64Idsj+PIwrXWWMft04RcJ6/J/TVojeyoQc4
	 +JVeUyILFpM8LjFR0OGCdDHh0INQzA2IwcGiFuqYCOx6aAduv64nFptsnH+L7MJ9DFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IsLKEfmTdkBXAfODfwa1qyNuRSSrkrnD32enz2He2Wc=;
	b=TNdKO3rc7CkhwiofmuXgc/oA3JP+9JlxP+xWG1+IDAsv3P4Ua1M61pgA3PuoSSW8FyMf
	 Gnm9JW2WrRR3vBUnnrX/lMif/mkJMCH1JVfDb5/BstTkdgLTZqe+U1X7REkk18xTBHyd6
	 OCDjd0hiQFH3+gM+kOvgN2YMi2vn9qIcQ6K4YpK+NhDDJdEgPypUn/SfyoNBBPdBgd3Ue
	 HWd0wLNzp0G9XxDS5DrF9Jw9Zyf/BpcEyiBI+4Gk8AKrzNCA0o9uhputOAsQBJadKyE/4
	 YvkmNcGeH4sIVns8t56kIiip7dAaGVagZ/2Exjc5E/jwBFiKylispwsP9pMCTKd7G9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDALpUog;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E06606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E06606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDALpUog
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1871958f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:43:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143405; cv=none;
        d=google.com; s=arc-20260327;
        b=GVZiowU5/A9hM5ildQSHxERXNHNTpL6KYIRoyABsr25/EN09giGPkM/IIlBDpGh+ea
         pMk8j5trnNKe7iVGwhE3EZQLHf6x4lRaJ2VLxH+IMwzOxk6J9YYfiJA+pGR2WhlqLxn7
         Co3MOfFFHlYxpbtqKmO/JuLtz94fwX4jXWfMMhNIWsDSAMfYFJoJbwbBOr8qaj+hUesK
         8zuOT/dblFoixpUdZkwjcGShNaeQcD+WGQemf9UbP32Kj4NAE+igRr3so5IWDHDvSHuX
         fLN5IHPx8T86nkrPNebJEo2qb+NXaw9eMnMMH0mE9ErAXckASILNkX8gJ1kSduXrX1U/
         DN6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IsLKEfmTdkBXAfODfwa1qyNuRSSrkrnD32enz2He2Wc=;
        fh=7m/BhnCaD9qa7XnQ9Fjyx3JfJlO8kwzZbcSNaCAc3Gk=;
        b=YlrveuDOKgke/h+fdBLrN3m8vQsx4ryZywxec7zFcAA/7ichbOftPNZJiLEzwflON5
         /gBAx3h0pjHsSU7npPNKh/W5Hnv3zXqhjqt50CgMnZ/UTE60fg78g5dzc320AnAchfCV
         QCGJloVNdfs96xTIX+pcPQoJILr1vQsjr6ETOsoSiyDBxqYRT2knlbjSt6j29fxPKMuq
         MIw786NjuycLTT5rqgKBAJAFbs+Jv0wv44eDvxP4vr/Qp2IDDyxa6EX1jFhwUDMDT2Ct
         Pw/Gh5ut6rmLdZY+eonKHg3puV9j9dhoirNHh5yZCaoAzg4P2U0aDuvHxds8S8Ng/jpz
         Nhaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143405; x=1796748205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IsLKEfmTdkBXAfODfwa1qyNuRSSrkrnD32enz2He2Wc=;
        b=uDALpUogfw+D2pvV/d8+ZK4o7s3v6c32RCW+D9JhD7T1LsbQiLQN6GMH1gtHX1gb+i
         QtfVc0/N4jqr+U6mAiPOwbODLllP6cokg6QA6UsL8eZIbNzVJ4i8iXX5ZbQET6flRToy
         unoXeynM6J04uz2f0shLYpoCEPC6wFzQkG1cihV56hmeDsCBqhFUmvAtqcQafeAkj8yp
         bsP2XgjQf5yVwMyL0INTPshO+tEllpaSshPa95f8+eT7fuCnBabmBRkBNn6GGLWQiLta
         edfvQXVKUasGwY7j+vkr3EbxqJgev3c8eUrrMhc5HopNGQ20+2VDNJFn1GYrNFio5LK2
         TVaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143405; x=1796748205;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IsLKEfmTdkBXAfODfwa1qyNuRSSrkrnD32enz2He2Wc=;
        b=bwehrkJ5aYgxj+71D5cQCOJ6GfPkMiV9qrt1/uQnnvf/y5vl7D0H4vtYnfoYatWG7S
         bThHwWuS1aTtRv6lHt7WTDAll0lT/QjCAxuLbTIkxK5B35xpqqqu3OsLAXGb69J8LA2Z
         mpTDJh+8hVOGVtKvIBHkx81caCphKBdUReJr7+QA4N7uS1u7ah0YZqUGdy63tK+n4uTp
         e+aBYwJE96P/utt6+OSOjAyFBuTVoKHDkT/xgcCLLIpNMkOqD3OyMRrL07Fr/493rltn
         ai1k6woM8jZKR0CeK0dDz2itCqZAQRPvYb4/nOgkGKczXOGqdrGft6ibLt+3+aZxucRz
         TsEQ==
X-Forwarded-Encrypted: i=1; AL+hErEzdtW602FUwT1Ba+8dlO2X/IsXVDEMU6W3W8tppcMZ6Sz3NodW2xBA5NgqdSepgDp1oeoEGC1t6kj+S7c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9q52GUrwHFnqyc0DBDtL1m9mceGL7qee6HtM06f4H73aZEfu2H
	B4SqGbrxLoKzbDsgadAN83Xg9yGXc6c2D3HDynanL3tyjc/oHo+SDHrdenfhRM33b6eUeHqsCnq
	Dg/r8h7MIi9o8v/hce8HrcBdPwQfK4o8=
X-Gm-Gg: AZFdTZcqs4PETgPqXK7axtneFzeKSiqAbLyfb8vtftfHTyOqsczYfE3pqz/RD8oN2Bv
	3xloec3g0VI/U5Pi+n9vkrXx1Uf+tbhOFrb55v4c5+J6a+mwdnFvT/VlKRYnPQh+L19cUYW53J8
	NLiCITDJC/C7ot+GoTfqQxm5IAQBxxmUnzhlZtkMdh03x6OhSpJ1LQkZunbS2TopRW0/laBA4KL
	0w7hyUB0CKIzVLc8wv1Inhh0TLpQ4m/34Ujj7eu3bxWq40G8WZ23382zM/Iu4JmT6frcJM6Wo8r
	bMA4Ok0sojTr/VUh4zuqUvhJRTNdPVWmN3ebWIlAv3lU9p+LWw4BVUDE9PbfwaU+dYkb1v1oeu4
	aKHT2ZG4vnMEO0PMsjyenTMjU7vgdFKNYZlj/WcSmtQ9KC1Ljm5lDoVPIVuHSYRpjYrRgVbcjXs
	I3beUtMZVYVkSR+ojjpf9koN7ySawzGihA5E1sTSUKJRKrsniv+BNh
X-Received: by 2002:a05:6000:3106:b0:48d:ff0d:cfa5 with SMTP id
 ffacd0b85a97d-4abb7787bc0mr78112482f8f.47.1796143404649; Tue, 01 Dec 2026
 08:43:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKEwX=OUt4=wqDLiPvYuiTnkpuZYnszkuNQScNR93hHhVPRRGA@mail.gmail.com>
 <CAO9r8zMMGem-LTJQseT5xSSBjfr3UX2gzG_ftpw6+KF8m9v5yw@mail.gmail.com>
 <CAO9r8zOY1E7gCYnJZAfKvyHcbj8e2WVuXMqsaPGPsKR4-9itsg@mail.gmail.com>
 <18e53459a8013078.3137322e32332e3235332e313736.12c7b6.0000sendgmr@google.com>
 <avVVRYkIAQnLC_Yu@google.com> <18e8fb5c1c4d127f.3137322e32332e3235332e313736.289d37.0000sendgmr@google.com>
 <CAO9r8zOtL4t5pwQOE=SAWeg=k2TkhtNXgV6CJJGNTwuTebKpBQ@mail.gmail.com>
 <18e8fc17375582a2.3137322e32332e3235332e313736.2a6db6.0000sendgmr@google.com>
 <av0L2-OtxcWpQ09m@google.com> <18e9058097a70f62.3137322e32332e3235332e313736.3e9981.0000sendgmr@google.com>
 <aw5X4jq174p6GMti@google.com> <CAO9r8zOz+fzXJjh-P4oE9oQxgFv2HENn1H05Cj=BOFpyGqoDDQ@mail.gmail.com>
In-Reply-To: <CAO9r8zOz+fzXJjh-P4oE9oQxgFv2HENn1H05Cj=BOFpyGqoDDQ@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 1 Dec 2026 09:43:12 -0700
X-Gm-Features: Aa3M54oWEQNhieZr8EXoTmYcUKf9kKmGa31MtZQGTbtkxSQdL1iSRr4EVu6WH98
Message-ID: <CAKEwX=OMHTTCqDNmu+YxMS_sURAw7K7Db+poa=W_aJJr8iqB2A@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: zsmalloc: make shrinker compaction budget-aware
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Chris Wiseman <chriswiseman@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Barry Song <baohua@kernel.org>, 
	Yosry Ahmed <yosry.ahmed@linux.dev>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 6:14=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> On Mon, Nov 30, 2026 at 9:17=E2=80=AFPM Sergey Senozhatsky
> >
> > Nhat, Yosry, are you fine with zsmalloc shrinker removal?
> > If so, let's land it.
>
> Chris's data shows that the shrinker doesn't help save memory because
> zswap tends to fill the freed slots anyway, and it actually hurts page
> fault latency. So yes, I am fine with removing it.

Acked
