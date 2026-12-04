Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418470;
	b=Waadpw28AFLvFF+JkpMaNimuHsfiK2KTzQ39h2KFYuuiR+6hlZIV/DSpSp6fppfK9gru
	 RqDqTErso/vdX7uebV6wN66u4/6w2cVExpdT4IffMuxVDppVWARmaIrzQxoPEndsDG11h
	 StuP4VZqehHVOIYlhLpGps9go/NH5qS4Oud5mkiXgeeYOwGxzDgdskRvV71xVMb1HqIgW
	 VRj4umkgBBnj/n8FQ6DsYOPr0TtqywkEcm4C4oSu7t1v6DQaYrrc/jGlYtoIFMVMGaSsh
	 hsNM2DGQKOg1Pz+kMLbyg4txj79kAkJyRvx79HWOKQg7Ga2f5dbzyQCZrB/RK1rGLfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=7W3rAHJEsS/5rAyB5OkFWxHPIVGDXzLcXtZD90gV8VQ=;
	b=u23l/dWELJSvndu8Si5evgNgb8Ki2YuDT25vTFSoLtBHpKnHHC3stoRDUwqK0nFq0lwp
	 MacIWPPLSJXC11jGQR59iufHVoFrII1s9kJ3fzIWcpHZFiJ+/YBsDp2ghai/9hpsYT+l+
	 MCe+pQ5VQXUtgpTGvsy/PbT6C2NcH7uLStRLm5pITwFrfO85s8oCsu9hZxy6qp4HzMaMX
	 4YjFqCENB1M368sGnsKfS/+Ibq13oBUOIKHCbPVSLo1qhAOb9lMO9vo/3jtNRhBo4SyTf
	 Nt0tLG4J9P+98yWfW0WAO1uMfqLZDwDQXEJNd6XOcNKsUc628K1cuLuzwTE2ScoE5aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xEXmuT1Q;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4D9606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA4D9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xEXmuT1Q
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b402824d07so837220a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796418469; x=1797023269; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7W3rAHJEsS/5rAyB5OkFWxHPIVGDXzLcXtZD90gV8VQ=;
        b=xEXmuT1QeHNV0c1HoxCUi40OLX9ubquKtA98/AlHp+5eQjkeqB29D40aLsu+x6wyYD
         kfnNPrvHDJPxgQ+Eg3wiQOzRl7qWtT5+yPJAKDsQPGl9h8BxemhBOw9iqcrArVF3P5tF
         VtBJ+UyMbOUREOtWKN39NoZPAmvbuFQ/2by/mq46oA+Ftrb3zDKpQ12aiMj8qNp6numo
         jstBSELDWUSwjtzaKiVIb8lHfsYogdK6vPy1gp2TWE38s4k+9qwLWuxjvDslBtJ7Dry6
         QT30rojwhkmHfhUTmtXSjYxLGHh1pdXEvgramquX2VJhBEwuOILytoiOZAbBg8mRCwKG
         EVMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418469; x=1797023269;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7W3rAHJEsS/5rAyB5OkFWxHPIVGDXzLcXtZD90gV8VQ=;
        b=RpLM9CnrxMn12UWZmzSp9JM2f/qCnMHS0y7Hlt/vdZZsOrpaHd9dB4xZmcBsq52r/v
         Gd2IANuBjqHMAhHiQgsHZZhZxmRNyp+6PJMSzykAB88VQuIQCL6/wjprQlGQoLzj3dx6
         6vPur9tfmFSPx/F47wL6ZAWgYjgj5t0nwHF66z97zRBBGCS33pjbYDUVu8Xtlo9rt+4J
         dKPQHUQh5sxKzsKr/wsGhjSpsSAMvhPkt2j3x1QCBvupNZKH+BamfwihTsr3IedtJ5hA
         KcIa62/rL7U/qSlasqlW+52aS1IaqchrjSCIutpp66LKIBYuVGxlBIhXPS7Q97YfNSmN
         sE3A==
X-Forwarded-Encrypted: i=1; AL+hErFKFMCFKdjJMtP4RMopxwvgQIh7MY1/qj9qEM3Y6vIXjfxuXUeAe3wPCzl4UPhNCst/Njl6FxKBxG+tDzY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWUmkCmIGA+8E7aG6PlvrC+Y3NEh3x3AYlEjP3L2mZk3aEPa2l
	6ZDOjkN+gJBKUACR6hZl2nx9UaYvugj1H8PUTCxqc+5pZPP/XgbkZvFtJe6mXQ==
X-Gm-Gg: AZFdTZfhVjtoU0WQnZSo/xC9ThWSNus3+Go3FrPdIDLDVjWKhAN5/3Ns02QKPng5QRo
	EE0/AnDY7xLD2NdeG4NiJK7GkzKM/IA9aRjslyDYotXeB24j+JQVwpgxAyxViAdUnE5NoJJDyap
	G7odiQFDGDj0Fudt+9GNZVmgvpUPzdY77E7kaOVs8Zs9Y+gZfPaCzxRrovH04V8RS16xuUckkeY
	t5py/1u+o2meVOVBYPVcdwKOpnR5cg8pjz3sjDBWsa86v91ZZL+3023rf6wW20PVWqaEF9ll3Zl
	XEZ3owni1pkp3eUk1L9wo4aWAO4JZ5NScekNTtKMMMGU6CFpHlCmgSOUGs5mVZyOYChIjt8YScX
	KrZwu6Xz1g+PMti1bEH6iNIkAfBG7EtL/uf9Z9YC8kEeElz7obTqNzvO+GKUXNGCztNHi/qVI1e
	y8IpURKTVdXaPcQGWJ8Er4fXCkGGCnp146hFJVdWUzaOwnaByLXpw5yzpUbMff/wgLlmkQrtWje
	N9i1PPGVuPYbebZ004QdV0xCj7WDELf75lwmrVjPHh3Ogwis8o1BAXFJpNio2m88ocDLQS7Wb6z
	qAgcb/HMK2k7tMjDVOimW712eSjZQB0+SdVNc5NErBLilCttbNKhzRUSK59XSLi3B3VSByCgeYx
	5ulOIICe+vNBuBwL6U5xu8itPH5O/wrjhMro=
X-Received: by 2002:a17:90b:3d4d:b0:3b4:1aec:3a43 with SMTP id 98e67ed59e1d1-3b5e06628e7mr2672453a91.25.1796418469228;
        Fri, 04 Dec 2026 13:07:49 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm2267834b3a.48.2026.12.04.13.07.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 13:07:48 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 21:07:48 +0000
Message-Id: <DNC977G2R8GY.14RSSH4WFQYS6@gmail.com>
Cc: <dennis@kernel.org>, <tj@kernel.org>, <cl@gentwo.org>,
 <chris@chrisdown.name>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, <andrii@kernel.org>,
 <daniel@iogearbox.net>, <acme@kernel.org>, <yonghong.song@linux.dev>,
 <eddyz87@gmail.com>, <martin.lau@linux.dev>, <nathan@kernel.org>,
 <ndesaulniers@google.com>, <morbo@google.com>, <justinstitt@google.com>,
 <llvm@lists.linux.dev>
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
 declarations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, "Andrew Morton"
 <akpm@linux-foundation.org>
In-Reply-To: <c9a5f5ba-fa01-4dbb-a60c-f93abc5da909@linux.dev>
References: <20261117220824.609017-1-vineet.gupta@linux.dev> <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org> <DNAI9O880A4Z.3AT1X3EJ6KHCM@gmail.com> <71419c88-4411-4962-946e-d01968e44cfe@linux.dev> <DNAPMU4HJ0JT.2GRZYJ1G9KU29@gmail.com> <c9a5f5ba-fa01-4dbb-a60c-f93abc5da909@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 04:00 PM Vineet Gupta <vineet.gupta@linux.dev> wrote:
> The verifier would not use them anyway. It finds a per-cpu variable
> through the .data..percpu DATASEC, not through a tag, and it reads the
> percpu tag only on attach function arguments and struct members.
>
> They come from typecasts: the accessor macros cast to the type of &var
> in __verify_pcpu_ptr():
>
>      const void __percpu *__vpp_verify = (typeof((ptr) + 0))NULL;

I see.
Pls explain that bit in commit log.

> So it would have to wrap each per-cpu declaration of a struct or union
> type, about 650 of them, at which point we might as well do
> -Wno-attributes for the whole kernel.

fair. No pragmas then.

Pls respin as [PATCH bpf-next v3] and cc build folks.

pw-bot: cr
