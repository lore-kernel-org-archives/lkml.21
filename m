Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870129;
	b=bGXjrBgHnwxsh5CHX8NkQoo0yTY0M8xxaSN2RkBQp7RNfgM6zERCV3HKbdWVr/LG2hLI
	 RjvxryOXz6JFm0Qgh8CDI/wtiS7FTOEpw49WNysMHNxXxuChjsfnzzQrR4/hJ2lt2wik8
	 aouvwtwYLiuaZKXsZn7AOdl37ajQUXbPTMbYh+W/sxyvo6xBkxtsJf56K2xxy8kGGwwJy
	 9aCDmIwvAmlZWQfjUGesUe/icyAMNdmqKVuUezF8Lcrjy0dYfnMDhlLD+TO1zIjFHmUjc
	 dHvWlqD2/O7D5ND5owthYJZdfg3km1l7Qt/NXND+XafYtLEeiqlgEIbNVIVTIRsTgEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=ipU5Be+W46OYQnZrb0GvMw9Wfrp9sDY2n4+FzSkJ570=;
	b=0RnY5Di4YMNdEllomPzHyHMrKITDzBaDvyoQWSHkrXrM8KHrFEDr0JOsK8cxe57mf+8Z
	 FfLqmrPSFNWxcXI1jM+OelCAw1Rtle5y6CKeGKBejXOIxLALPWRlu0BASx46+MpYBn78x
	 0notOIQdb3R3G9hC++eMcE1OsEWqkhWRgF+sUCF0CEX+Va/cPt5Itdth1Prz9rmAUVjKK
	 irqA+yZkieyw5qRDUwLw39WMp5+ulgJSsj0MkbbfbbIDGCIH99jKf8wrd/vcvZS1lUXk1
	 IFtA9ooa2m96RrBBSqLLZQx2GZYNwYN1EupLRO4FrzGXLpbxuEow4SYn4jzx/MgV8IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jK+QpUYC;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C7B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0C7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jK+QpUYC
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f03920c477so11714995ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:35:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796870128; x=1797474928; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ipU5Be+W46OYQnZrb0GvMw9Wfrp9sDY2n4+FzSkJ570=;
        b=jK+QpUYC6HGau+2jFJp/vD/1VfSb6utuazVqS66cYURKX4gmmv+l5jU3Er4KZ1+UVz
         js7/lfglGxv0sTV2mb4bGMAZPytmEtNHBNvhga9rEmB8habnW0SM4vPRu93d2vJ81R7F
         PZOjsJhkmiyYlfyhZw5F6g2sBl8RCy1yaTw/vqv/F7Gh53SfgXBeuTO7NithR5Qxd0LK
         8iXU8MhgIpQoeHAww87jHtGo5myO4aYv5T2BbTUhp/13jjmGxfDpp4k+MpKSIeSRKTfk
         V8b3OpE6ISL+txerZdMKiKtJanAjOP0KMusrqJiqb7B7M7oK7fYuuPflP/3xVVELT6sc
         XVAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870128; x=1797474928;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ipU5Be+W46OYQnZrb0GvMw9Wfrp9sDY2n4+FzSkJ570=;
        b=G9nVYNmlgtBYnp88ydFkIOyoyaJ/UpRCFlsqXoaxMk29sC4/K9lgWWKNLdnpGG2QLo
         TVAyZpRF40J/++q5H3s8pIuVDtqCQVILwB+2WrU9xaaTQzeG1Tfpepd3Ih1ED2/zwOW5
         BNeO9uzZx49jk30vwIoZv8FX/hBRx17MUp8YIO1DPU7oXVPcGEnu9j2Cfy7kSNFjWlVe
         3IHRGOd4NWC6rWVjllnxxYAfQlYWU2Tz4qzyw1dC/qlm2TjBnmad5/bklvBNf2j4sDy3
         BoLOv6G2idUSyL8qSH6cbKnbzB8RePSrhEWqrVG+m1UL6qYdzgBFhng4j9Sp8BkM6iz7
         0mjA==
X-Forwarded-Encrypted: i=1; AL+hErFoyHENr/M0mFp5Rz6CjAikb9l+qaEuPVbJVBP7xcHfvbU8BNgd9kWB6NMysvYeGiLsRODIUT+Ld8Wr44w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+kJMI3hedyU9wbTAistVUz2eYgZpvR0wALP5EXj//YGndUwWP
	veYklG1gwjbUoYIxJnf5WO4pIwJ9F4yoiRyumVoYCeYvZVkOq5CDiDze
X-Gm-Gg: AZFdTZejphbwEtx/A+5b/u3SHSLY0Hhh2wC47v5w+qRvHEC7ibNe+Oxw/af/sj+tV1h
	sueMLZBoqdaxDkKhqS2VhzyyNcJU9ZZ/C+2YzuSlCQdhdyDhK6ywnmuN8bTdmbGp3asLT0PM+IN
	sHmKP6DPzKS4Jc+n9Cc41EUYH9kzzivo+49CKO1S0drQD4STiegqGNfn9mFVzKpvTbT0IKaQfaF
	u3rnCIfhb0Eiprp3mZ5fByqCe8sCrlGWc3SxkbzdjohfE2W0bYsZG6OtiRlihCQi5cTXrs2DIAi
	HTYaKBq2D04/ImHyE9Vgj4qX+cYyizZmT7M6AVreNqK/u4ip8j+dTeJ4Rj5BnOaPR5OPH81/KuL
	+Dj2Co+Itpyz0L5T7RHSjBF0F2/0/FqUSKyGp05RxC7RUV55E8lc/+a1QPKsE5njchlXEjFFIBf
	zAeHCCI5X+N3nMDzR1uba+wJrvKEbnxwD0XuTocNsnb2vhuteBVbwEBHZFIFv8voitNUo+srKfW
	wZpYMlwzjsAYKibTV/gx8Wbmr0iLjJq888nj4710KARl/0tThh3NDsYq3FxUXi6/q653yp3ERq4
	NjZpCwcrifGHqkq5FmnhNX8mITuJ/IdcdCxJn+U0mYML2ZJuaANiKu0XjVEePOOLGkz7uLHL/sF
	tiYwUCE3i0wl5dHYUkzx6Ga1PcXCixXDIylo=
X-Received: by 2002:a17:90a:2ce4:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b86f3c1854mr3875219a91.49.1796870127771;
        Wed, 09 Dec 2026 18:35:27 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1747456c8sm2535177a12.23.2026.12.09.18.35.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:35:27 -0800 (PST)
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
Date: Thu, 10 Dec 2026 02:35:26 +0000
Message-Id: <DNGPASIDQT7N.3MROT4Q5GP8LP@gmail.com>
Subject: Re: [PATCH bpf-next v3 3/6] libbpf: Resolve kfunc variants by
 prototype
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>, "Eduard Zingerman"
 <eddyz87@gmail.com>
Cc: "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Alexei Starovoitov"
 <ast@kernel.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Alan
 Maguire" <alan.maguire@oracle.com>, "Emil Tsalapatis"
 <emil@etsalapatis.com>, "Jiri Olsa" <jolsa@kernel.org>, "Song Liu"
 <song@kernel.org>, "Tejun Heo" <tj@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <sched-ext@lists.linux.dev>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261124224811.16134-1-ihor.solodrai@linux.dev>
 <20261124224811.16134-4-ihor.solodrai@linux.dev>
 <a5ece3a1e01d2557b4b39fc89670df677e4f3b0f.camel@gmail.com>
 <fe08250b-fd33-4bca-91de-f5307da63e01@linux.dev>
 <040361ba259c6910bcb6c5d598e88bfd7433d874.camel@gmail.com>
 <CAEf4BzZL+uGuvnEvHXLGW0=Nscknc9YH046_EV_Udu__P-gnag@mail.gmail.com>
In-Reply-To: <CAEf4BzZL+uGuvnEvHXLGW0=Nscknc9YH046_EV_Udu__P-gnag@mail.gmail.com>

On Wed Dec 9, 2026 at 10:45 PM UTC, Andrii Nakryiko wrote:
> On Wed, Dec 9, 2026 at 8:53=E2=80=AFAM Eduard Zingerman <eddyz87@gmail.co=
m> wrote:
>>
>> On Thu, 2026-12-03 at 21:51 -0700, Ihor Solodrai wrote:
>>
>> ...
>>
>> >                                           kfuncs  objects  kernels
>> >    kernel types before v6.11                  15       43  v6.1-v6.10
>> >      BPF selftests                            15       39
>> >      bpfjailer, libbpf-rs, bpf-tutorial        5        4
>> >    stacked ___v2___compat names                3       46  v7.2, bpf-n=
ext
>> >      tools/ and selftests/sched_ext            2       28
>> >      scx repo                                  3       18
>> >    bpf_cpumask_populate()                      1        3  v6.18, v7.2
>> >      BPF selftests                             1        3
>>
>> Selftests are irrelevant in this context, the question is about
>> programs in a wild. With selftests filtered out:
>>
>>                                            kfuncs  objects  kernels
>>     kernel types before v6.11                   5        4  v6.1-v6.10
>>       bpfjailer, libbpf-rs, bpf-tutorial        5        4
>>     stacked ___v2___compat names                3       46  v7.2, bpf-ne=
xt
>>       tools/ and selftests/sched_ext            2       28
>>       scx repo                                  3       18
>>
>> 6.11 was released two years ago. We can follow-up with bpfjailer
>> internally, I don't think there are many external users.
>> The scx breakage was agreed upon with scx folks.
>>
>> My preference would be to avoid accumulating name resolution rules if
>> that can be avoided.
>>
>> Alexei, Andrii, what do you think about statistics above?
>
> yep, scx change was expected and agreed upon with Tejun back when we
> were discussing this feature, I don't think we should be working
> around scx.
>
> Generally speaking, we expect to have valid definitions of kfuncs
> coming from recent enough vmlinux.h, so I think we should keep it
> simple and not do any extra backwards-compat work arounds.
>
> I'd go with the proposal as is, and fix bpfjailer and others with
> pre-6.11 kfunc definitions

Ok. Fine by me.

