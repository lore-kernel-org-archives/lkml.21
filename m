Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528676;
	b=Pr1k1FryuN6GwMnfmbuRMfGN/oDCYq3kUKostR888dOCExuH/wCiZAKbd37p3rZpCIEp
	 SnFlAwZMvFmsjxEnAhJrUcX6zEBJGfcr8nt+0PAKleAcW67Ugwsc1BwIfOUZeGvbR1X5c
	 69gXYTQaVouASqNe9jsd+poa7FvpuA3v5Zf44T5bDfda4/4vhN6R/1X7oPYAvm3cfetvu
	 BAZKhiwRBJYE270lamINe2zlDA4V1CF/97aeYZ0EW4CpFxs3uIdkSIGJ9obmkcyRZHjoy
	 uuk/iPD77lOcNmtnEH5I6rxe212nllHHyWsDlbqITFFp0kR5QkbiDNF4d/3n4hcAkGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
	b=XVap2/w/1cgxarvTVVE0aduz/vD1GmV6zTqvHaTPSoDr1Mqn77bCZDkEhHGbk5kfDIRK
	 6AjoO8yX+C8qpzypyuo/SVh+6XQRYfFI8x8YigqD4h+Y8VntamCymIeSyGWNNsgCR+HhG
	 A2iSSkbabs7kVadkKv40ObIlkFAvMEQWe8ll79MIL5SZGdUbaSd/m53zZd97oXynYRc0t
	 mZ5Ev1ex2Yz55jNksz6ow5f1XXwf7oS2gVYSVMc2Zt4aRM57TQTIHkvBUf3rKhp5sWz6/
	 aWdZnGQNDUtBXSUAddBpa/VyGXExLXDkWMMM6X7V0+G0eSH6tw6Bys+VMmrkO2evCNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aoCJVjth;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51597606A691
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51597606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aoCJVjth
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c525b413cceso190407166b.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:31:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797528675; cv=none;
        d=google.com; s=arc-20260327;
        b=s1sU2mVF5uLQZclqv76WzCCwcRARi5aWtSPW6bt+40XhjII8KNHoXJ0EA8hDIZurLF
         GI5xWAjMYOUeRlMhjsRyk82Vku9JYksr5bKtU944MmuL0R2UYcPWOlZ7qPGrsxSCsRcP
         51hYJ4haExJzozU7JQReLgbOlCj/wVATFfOxmtweV8y0ifJxV/IYwh8uY7TpCj+sUrC8
         KV8xeriQ2AbmbxHU9DXfADhot4Hz/rWWE2OFYjyhKUzR4E9NUlIJ+Xf24Z0h8ffnhBav
         mgiSuHghIFZd2Hr9li+p5vwakeUSg3wGghT1T61ODWXL0adJjvuBvGmuKWC7Q7HJUGGk
         6bQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        fh=PsMMSf7rCGOZovW7bRrlE+a5PxMb+nw9dTHKIPkOmCc=;
        b=m3uoa3EkUQ/JQr5T6QfeIVYndgwQxdpaEfc/d3B6EPH5SsJwarHBxmj5E9s8uemIVf
         Up0tO3B4mbPON14F1rbabVipDSTMYZelH2IKcjecq9A8Gl2zVcgbqvAv5EWB1VRXxS7r
         Y/WYFgQpM+fufaXnqUdbDr50dPRqDI0dRv3ziKXTEuaAe8EqBUMztcWnjyYNjf9wBzCX
         QNDUCAD/v/jwihKqwxTba0xm7fMmuRbrFdshAx1DnqGfMqv1DRjroqx5alYe+M0OOEUK
         8fI9EU6WMiTDDSGjEOCbQf/ZEFL9FMS0w92uMWIoYZkpyH2IXFdw0qma+vplDzERNuH2
         BJkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797528675; x=1798133475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        b=aoCJVjth0aRjRB/KNE0rrh5sQQqMc4Cje1w4+vybNHP6T33FCLGL2PUmInlhIb4H8D
         hptcbWlNxAzE8Z/CaWPyPmwUCc8NSitEvC8k+HUV9Vxc1h2k+BKc9HuC+zoVq42TNJCN
         B27gb68Ac2RuRWYwiPwyVmhRitmKGyCYTDe0AEPH5MTWW27LVjLpvvNGZ1IvlHi/Vohn
         q/skAdBm/qHfZQ2FkrUTMiEMPVrATy8N+22d675iiS+LKTYIQuaqE7X3uhW0uqmYxgHX
         4lxnwL2K2c8a3CXKnx/TDZWX9Av8WZsqxr7W7/Y6Er0h5r5YX2vb5xPVk7LfvEsjv98h
         VQng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528675; x=1798133475;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        b=X4Bg4tiPnNoOVJsItkuzXzR27JCj6TYxNovnio1A/U8lJjgmGJNrkQdC6hLtRke7tC
         oOdYngVkEoeUeMuAKNku6dhwUXkUvC9c5VlfY3wL/imb4y1jsGczUdvEB5zJrIdTEDO+
         gzim1Ik0oWo7ujX6X01q2/RKQXU3YX9xP92AOjd8134NUd8R5PPT04IMXZzFQFLA279V
         hnp+UC9yUivXG+j4DaJvAcjMnygIOBk8j0/knDpnUPtrjGZ4fzVPO9O4veNXfppZllfK
         yYMyi8X0wJzgjRahbAWJ0Gv0byw73RFE0hSDvSAFjFzKiiH5kyjBYw50OGjjfcf/XVhF
         xqgw==
X-Forwarded-Encrypted: i=1; AL+hErFxnS5GDKnBEzYbw00qHNV1bcDxo0d3zIUaae1zFj8e+n9glyScqiTJJLcx3uAgL232Yqi/erNHkLvukgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaHbtDRTDaxzs9eicXxolKUMU2CzbQZZdMk7In44gbVXeALqcn
	ctSoAQ7Zk+bezvdfeyERg78hn9Z0UXwiZr9UqIb8I3C2yoATUvFyToC8CJ+hlsA+filnt5ZWBdZ
	SvjdkN5NgCIghivn+hlmxtc8p5lwhnUhWetX1/+Ud
X-Gm-Gg: AZFdTZeEByrOzHlxSqTl+b/Ax/DEmbcoO19A0KwZC0mKvZgu69cwvNbGEBCZuEaDRjk
	vTEZYM09Rv6CU3FPUVEBSF6uDMssB+qRzsX9XmOxxzqJP+SXj2tmbPwxk33mMyWsmVli3j0To15
	OS9n8B2mfgIjAg0a1WKspIbQGlMqSuDZOYlkjGF5IvJBD6N5YNY3VE+Tz0kvIOhtflaW1FkrzbE
	XyGOgzeDvooqzUecQxwCi7zbaTYFNAJaknCxbBPv3my2DwWJn3DDvORqUZNc+a/HIMf1l/QXwFa
	V8errx+FreCuamzRld4i/XDk5sIlnj2EBpvNaxXCjcZtQAeA5+UUkn5AMhYy4jKE8uqbopdMLp7
	2aYQRNnP/v35w8bZCibsl4veLIResN91LsktcrIGIZ4TAY8/YbBgAE83xUn5PHYwhnOaKICfpov
	Uswqn//64p0i59
X-Received: by 2002:a17:907:3f9b:b0:c55:8918:ef26 with SMTP id
 a640c23a62f3a-c56a375b3c9mr187453466b.36.1797528674005; Thu, 17 Dec 2026
 09:31:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
 <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
 <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com>
 <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner> <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
In-Reply-To: <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
From: Samuel Wu <wusamuel@google.com>
Date: Thu, 17 Dec 2026 09:31:02 -0800
X-Gm-Features: Aa3M54o3g6DF4GvVrw2E5FnHAiw6ydfxfp_fhsxOUdOQMZh0hhl9mnYaFdQxXJM
Message-ID: <CAG2KctpD8h8vZjAhQ8SiQ9eMXJvxTjN435d2GhrP-0oMvtt6GQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>, Christian Brauner <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:27=E2=80=AFAM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel=
.org> wrote:
[...]
> >
> > Let's split it instead. Please rebase 1-6 and 8 onto vfs-7.5.procfs and
> > I'll take them through the vfs tree. The rest can go via bpf-next once
> > the kernel side is in mainline.
>
> yeah, works for me, thanks!

Hi Christian,

Friendly ping- I split and rebased patches 1-8 onto vfs-7.5.procfs in
v5 here (includes patch 7 since selftests/proc includes
tools/include/uapi/linux/fs.h):

https://lore.kernel.org/all/20261211013215.2443888-10-wusamuel@google.com/

Thanks!
Sam
