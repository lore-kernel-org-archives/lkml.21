Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354711;
	b=tY+Fy7IYF0J17V8rjf6Fgav0vwr3cJKM1lmkIabxhLt91FkNMkafzqRpLM8PekxjM5DQ
	 TxvlPpdhSp5138NYOvBBqtHgA1g+NF1JLaBpyq6fgVbt4yIQ7VgePi95EDQCalj0ciz4b
	 J2fMCiL/CDEzGiQCp27/kLiaScGaaxNI4Bil7uadDHRqP1qi8zf7eI7Gr1VOcScm3qF0x
	 nwDxntntHdOTsXQ6aacAScuOlhcX7NStgwW/tCITtInymcMvFordzLbR54OOi+qZ3yv2i
	 hFj+1QkvpOuDMKcnGkx07rn31aZprHmSAKtmCydF2ViDDYVz1C9tkLX2xPRsayNYB7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=hAXBwdJN3runhbzAiftzaykJt1rTkifEBe0aoBh6i38=;
	b=sPsuRgpzv7SLEwyJOyZNqaauHJ+gBbhuq8wdxpgzBXH818JkkE06PL1inKdMUD3GAgNR
	 fPz1ScafmcTWfJ8GOreIrJugh/P098e1Fd/eMbAts1U154UgHaq6xi4IdB0gNq+NmOg8U
	 XOQhi3Q69sSmAtGEiYYNcVglG/ohkQhOiJnG+XCWMVfmyjV+drPDu5RUQ4HLD6FxHOtpc
	 2Qj0PbHbzdDvSI7TYjp63soKKe0iNtZbzk1ZQybLQ1VSE4NEespfF54FU603RR88xUyL+
	 gtC276IzKBX+60JRWHR3+oUczYwLb3YaMAT5NbhL7dAD+Vh3+rzaH/75kImqF1/zvrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+qzw5HL;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D61606A688
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76D61606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+qzw5HL
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso374532b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354711; x=1796959511; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hAXBwdJN3runhbzAiftzaykJt1rTkifEBe0aoBh6i38=;
        b=R+qzw5HL/PxLNTNcpDjD8C22ePw0IM6sTnIo66Qwx18uObrMAYgq1q1ezolrlNPAkX
         UovB1Vzey6t6E7iZKUz2WJVwFSHTdu+3hGzeY3jUQ28e0bsrVETI/PupuKxycLtwNnqf
         C6+Sqd2q74J++0ixMZvmWH6sC5Fuxmq2zbLr4tCgPhxNkrbSyW5hr0IIsNFVjqj96ft8
         JbmJ7uKGccA19Iu4o0Ax9ouAoJikqiJNR1DTwSsCJ8AYQI26lDXi3fzq8D6HY+sAyfCD
         uc4hWoaOm38Pd3ZGg4f/cEnZoPspoZre9Il4QnWTOHAXpgQh44CO6ABm45lxxfHBsP/T
         ALyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354711; x=1796959511;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hAXBwdJN3runhbzAiftzaykJt1rTkifEBe0aoBh6i38=;
        b=TNeaQdGdKLfPs4WZcj0Uh4U8vLzTl5EJ1dbOp/ZOHOkSv6vImdEF9xsoDSEMH+Rc1s
         KMMXq6nxwOpmSBGzLrDxSjxo90/R4tyREVfcVZNFjXJCcM1or3P1u3xNOt5ef5tKVia9
         aJO+k6RvWU5bcmcUBvWugDilFFdZCmCCOe5tfgv0Hou7m4IDmZCsc5zFhkDChGsuKpz1
         LINEtARPQ7L9uWneOIE9llV59TKrgXOHzaFcTcEfqMwsf6AIacrtAHrd3OsQPsrhnrjP
         e586CgJUBcktUv+MtwfxivZz8xdtsGlvEkIXotj6+zgJxG+p/pkboi3/nCiY9X099yiP
         8p7g==
X-Forwarded-Encrypted: i=1; AL+hErFt16BQS7YQ5JewYNFBOjW3odAHW/hTTKy4iLYRffxtaDVJjeY7zQFauPxfsK91vsnhp4DLrcJ3c78pcdg=@vger.kernel.org
X-Gm-Message-State: APuU4Z//nKKfDsqglLRA7/ZDTJyPlo/Kj0tKmkH3391RQxkxoPcrFuyN
	fqkOlVYleVnl552Ru0Jma0bNaWJcubAHwos96ETNWYY9QUvL3InmwsU3
X-Gm-Gg: AZFdTZftQDhZgpkKCcd5ntG3nvEf0RCVRi+L6yq4sOuYuhtAiBtwWUGfqJr5fV0WLTT
	/oVwxaeR36y76/I5SBSNef9JW9+M4DD+oDCaY1aFcEarUWWmgk3vxAcf9s3JRsSQ49UChHGEvu5
	456pDV4ru0n7PqiXseWfupQlnW2qpVujdms4aMp1AK/SsCXnvPpJF9xvpGGzMTKCa3XrxtLAUW9
	WMmGrQcJnmt8zux2BsuyLSMb8f1PTX48qPQFN1eaPzgkzj7+qokp9409DiXHfgnCpaIAkGFNwNt
	KpbsgBB/VLT56F04rGp2tQccGt5kuF+52XdLZPOwFWFGGlAFewBqY12zOyAUhDQ0SHgsNQlePb9
	X5Z5OIu8/w0fDdbas7uCXfNwEOaZsr+C1LQaSQckI5um7l1IG27sS4n7kJcKn0AY84Mj5khgbxJ
	I3VtA3ct5nv8YDjMl8MdepQBlf9YuizNa1viqkwgdojS1pEr1EpsSjamCnV9tcKuVsEQMFMmd/B
	dMaxkzY/thwWG8glcGNLORP0H+T4Hrr3T1RlVlBD1EyE1RiIU55o+hh23bpTBjYPdVXWmrbUH4Z
	EYfMdfsRwh6cEHCWfqYnT+Kg5gBjKuuB+rYdVEOd5BIgnmCBCRuAr0HlU2O2HgCeMtUECU5sMf6
	q0iEAKFFz1tNPvMK2vOA8O10tv9r5c4CEBQ==
X-Received: by 2002:a05:6a00:4aca:b0:893:8a6:3801 with SMTP id d2e1a72fcca58-8de2cc49c50mr731042b3a.24.1796354710404;
        Thu, 03 Dec 2026 19:25:10 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12abdcbdsm568677b3a.31.2026.12.03.19.25.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 19:25:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 03:25:09 +0000
Message-Id: <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Roman Gushchin"
 <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>, "JP Kobryn"
 <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>,
 <benbwgardon@gmail.com>, <bpf@vger.kernel.org>, <linux-mm@kvack.org>,
 <cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261202210415.517651-1-bgardon@google.com>
 <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
 <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
In-Reply-To: <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>

On Thu Dec 3, 2026 at 6:16 PM UTC, Ben Gardon wrote:
> On Wed, Dec 2, 2026 at 5:24=E2=80=AFPM Alexei Starovoitov
> <alexei.starovoitov@gmail.com> wrote:
>>
>> On Wed, Dec 02, 2026 at 01:03 PM Ben Gardon <bgardon@google.com> wrote:
>> > - Patch 11: A systemd-oomd style BPF OOM policy example and selftest.
>>
>> In v3 we agreed on a production ready policy that users can enable
>> without clang and kernel sources. Roman agreed in for v4:
>> https://lore.kernel.org/bpf/87zf5x1tqx.fsf@linux.dev/
>> but this v4 still doesn't have it.
>
> Ah, my apologies, I missed the commitment to the policy being ready to
> load without clang or src. If the systemd-oomd example is acceptable
> for that purpose, I will figure out how to make it easily loadable.
>
> Otherwise, the first application of the policy we have at Google is
> proactively terminating processes at a global free memory watermark,
> above the OOM threshold. We use this to prevent low priority batch
> jobs from affecting other jobs. If that would be preferable, I can
> include that instead of the systemd-oomd implementation and make it
> auto-loadable.
>
> Please let me know which you prefer and, if you prefer systemd oomd,
> any feedback on it.

Not familiar with google one, so which ever is more generic is better.
