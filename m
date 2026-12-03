Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262621;
	b=indPNeX6WYnv/TicTVRnRXYrJc+kB/7XEcB7Nl/CUCGrV3ktvcFGexWpTS2RXwkhgMwB
	 3c9N+CwzITb/n3EPw8jxC8i3TT5LNoe5qzqeD6UzCtdy0B+OVOxRaejW7vdTXkbYkDtoo
	 4NS2kqVrBtHkuwe1KZZpC8rqWjS+LCIw9U5ALYTV4hWw4rT8Fk+u7DMSLln114Hx+kzuw
	 fpaJ1ezRdZHCfiQFta+TyqXFGawrvbqB1+oXZkHR0O9RQQDFso6R83hDNQcenJOUewWsl
	 xndPrOV+IOl+9hLWK4gt1mUJmEYSsiYaFP+1oQZMD2ufbAKnrtO1Ttx287lZsJH5iaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=HH02JO6fVJYaQZ0UK+Xtjbu2ntx7UGaxFh/ZYexmuRg=;
	b=BVjV0fraA8nt7uA0CorAeUPkNyzYrjbczey9YklwJjjbHDt+RUwvYnLgKlHKBsg1rf3G
	 XKXnyaPG33KmKc055PVnz3aeiq2c1B2kBTnfMv8lneHKzgyX9obAnVBEddSJS0F12i2+f
	 we6mC0rZeLr+slqLYylstvE4C2i8iAMKmTj7xr+ogkvTGbG/fyGvjGcyQdm1RVU7BpLF2
	 orjHBFpUNp50m+eDpTbSZFGtktAqV2f+CoLzwp46Dm8SP1/2c4MwjUwGjkJKMKOd/Z0Vz
	 vXa9uHcEKoza741VmKs2qQpsfAV+mJh6rWzm0lobAKyGqAXiNiX9EPXZldf3KocWnyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eneZvuOQ;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A29A606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A29A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eneZvuOQ
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f037bc348dso107560775ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262620; x=1796867420; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HH02JO6fVJYaQZ0UK+Xtjbu2ntx7UGaxFh/ZYexmuRg=;
        b=eneZvuOQHHzyIAhTGsy33c8v+dv29LgabUI1q0BigRreGjTcV9P+B+NS2VIIi1IAlL
         B69mPQqwFHLtoIayez5herT5XRiQJvFDrB7NbMdOkAr9yF2r/5exktuY7sl1cz8uvLhr
         kjlDpit1CEj523DfxllP/RRvplCtrdoBWUrTf3ZjCsZN7/6GpOpYqt5juK8TUWOzfzKZ
         IenMT6VcJ0oNcQrMm7Y+IzBpAgNDF1zEVyCe7RCHHGsKe0z1XYJTiADX1RUIgd95w80k
         1faidqarEjOmsZ8IdH/D5efj1GYKJJzThk0lEmw/JnOyP1J9ROAX9eewaoPfqajSkJn7
         28/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262620; x=1796867420;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HH02JO6fVJYaQZ0UK+Xtjbu2ntx7UGaxFh/ZYexmuRg=;
        b=tdqSjMj5nDjhHXfdqm7LqjSd7Y8/narvVp0Qib/7BTtxtqyqYcAiuFKZGdBlBHJNUm
         hyD/OoXSYz48SRsuFXyggHBZOybwDs1KCxzVAqgKWsVABisdqKR2oHbuctoO0rT7Nlog
         If6clNuat6VzpcI+TaLPDsQC73botyThhQEc7TuKcER2sYpHPNNx28OrcECZGlkWGdOg
         iN5eF2NUvQOtgsdNAZgnq71+SNH3rC7tmkscKQ8ZF9N4an15YcAznmKdOhyL4YKFlbjm
         N6d53NkQeuT79pTqyvkpgSh/XxeCvQxe4wMHefbFtenfdw3ux1ZyNhUeenQG5AlbXgld
         fgYw==
X-Forwarded-Encrypted: i=1; AL+hErG8qMPkRvrTdxILlD3+EtlM6tC55LvaS2GFFwwogcsYFFwdD0YShoK/iJwyc3N3Mq9N2hojWnw9fz1sm8s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WS5qx1U+rrPAqSdR322tqXPlVcGG6Y3SfQ5sgbwniuf2YKX8Z
	SJUt0UJJB7bJjrPk+CUChp9g+tK53CnJg7u0uIssg7BWC5N7XhscpEWU
X-Gm-Gg: AZFdTZdZ3Pr+qNlGpCXUYgL5Eszh/jP71O1EFnCn7yc6k2miRzoXsZihmK031YnWWIe
	2pUmo3mfBVXPZ2LozPkrVLGtPs6rminJSVz8gf3SWAb6KvHDhR5gu8scWpjJh1g4ESZOZ//ZIki
	6Tn2CsH6Ehd+qRbxmPsKHRBwMdIsU/BU4vz02EkrdevyC00gdBP4xICmz+e/MbBdu4nn8OULwR6
	5hYcfLF8q2WAxVNAw8KNAsGxalOPK4juW85V5gnboiNglpv6P6y3uza6/Fcmtm/IUQTmx20zg8I
	C+U6zrIO50dbaqEa5DD4YqGqgnL2tIjaNdhfX9Z1Q+J1rdndFR5v6wRFLQX2iEL1spyfU9Pss3d
	6ZN19E8GnXrYOP3f3Am8RuDwYe/DR8gW9oWxaEmQTLGoLizoEvV9qVtN2c/GDuLHJA9s8rmh8Zr
	94I8Aesrv2CH7LH3imqh/oqgLZ6e/pcUhf1pNP2KRfP2eL/dlr/+oCZ2Eeg4TeJKhlWnD4EF4HG
	iLb7c//32NfO83jVuV9LPMO9UNq3fl+c2werCkAvGAKIr6vpW0DZrkKLkwFauwGHtD44sE75o7T
	1X57pMBlxNy5pVdTXUUuVm+J7Lw8ZWGTFKc8XqOjWwhcBn+LJM8IAwRw+QCppli9blzs2XDQwE0
	be7IMBYb5mYyC7DaT3pkYRFL/v2hR7UNaCw==
X-Received: by 2002:a17:902:fda8:b0:2f1:1420:24d3 with SMTP id d9443c01a7336-2f1142025famr217539125ad.52.1796262620347;
        Wed, 02 Dec 2026 17:50:20 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1f2csm212378275ad.22.2026.12.02.17.50.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:50:19 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:50:19 +0000
Message-Id: <DNAPYFJQ1J08.3UN9PFKUN2OBX@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <x86@kernel.org>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Quentin
 Monnet" <qmo@kernel.org>, "Alan Maguire" <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 05/31] bpf: Add bpf_get_btf_vmlinux_inline
 function
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiri Olsa" <jolsa@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>
In-Reply-To: <20261202123035.10335-6-jolsa@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org> <20261202123035.10335-6-jolsa@kernel.org>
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

On Wed, Dec 02, 2026 at 04:30 AM Jiri Olsa <jolsa@kernel.org> wrote:
> +	env->log.level = BPF_LOG_KERNEL;
> +	btf = btf_parse_split(env, "vmlinux.inline", data,
> +			      data_size, vmlinux_btf);

btf_parse_split() does kvmemdup().
That's a 2nd copy of vmlinux.inline and it's never freed.
It was 9.2 Mbytes in Alan's numbers.
The original stays in memory for both =y and =m.
can we parse it in place like btf_parse_base() does ?
