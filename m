Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205168;
	b=bSxk5YASkDbECRs/hPKqH7TSy9IV3Kg4Sy2h62SJxeMlmB6yUPB7SM7pIy84dH4Oh/Td
	 mCdNck1HcpI0a4RW2NnJ0J/ILaOAppadmLnIdeYvGdA/wgCI6IKCzPkIiMIgczHo8txww
	 jkpPcxnTFM87zCyw2zR4eZ5CwF6JYbXwK/aOwZOrrfh9NEYhqx7oYkGZRlgcGRQ39CUio
	 f4FPebnQF6LoHBfiTSh69wixGm8SQbO5Tcg7+Fs6nyUHa+N9vN9uuvNHDiOkNeQIUXO89
	 3wDC/aXRRaOPhN2naPufyVSe1GiNjN+8xcrY6udEnWWeScxTlFfqa2ZHQL37MlpAY6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2nDrIrWJ83RL+EX3ScUgM3LS8MSys4yOXZSx+QlltB0=;
	b=NTRN8Rg3SBDsA61v8XQdKxRbDa0GDwm3WaplQoNShoJ+Da8DLZVmMKwQsD6hMRiCy4x/
	 NB7Pti46wEqEgM/XFhnPqctmCU6moL8uipuQZPzsu/STP+pZcNnBTm9Fr3oSc/H263qFL
	 A4o0EuFDeRjnzLgwTawocL0BRXqvRlSFFYea0BMrDqUrtF9y8wcVwtsTkK9VVm8dCewa2
	 l7G+3EuShUDNwXVMO6yDY0K6tz53TuqKSsH9LxgQvoeQXhGtL066AcMnCyk3PPwx/Gdob
	 NcwNMdeN1iwL+424P2znyp2UOaxeJZFyhLF2jsmL0Xiq1jBiS0Q6pBbA5o/5XMQTwWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8HWFC6R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1F8606A339
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1F8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8HWFC6R
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so16246012a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:52:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205166; cv=none;
        d=google.com; s=arc-20260327;
        b=Tx/u0Io80unrdcd6rMAT6RWfO2f0rcH6e35j73AEl3qYdeJjoYNH1rSy8UkxjvRUGA
         9EGoEdAACWwcFSydtB9NlcbhTbCpmexkq4Ye31o2eQNpecfEsDv1gM7zgqw+4pV2/WX1
         JAig7FZKUR1GLd2Cyjg0rk0sB+d+sqtVkpxwkH5aaJ3dy6cASgsSkWyzqJtnjeatRy58
         4TQ5zaJC1lOM6Kh7QjwAuSLB5rtZ8Zh+/pPfY7AnuJhWFNTYUgc21UI0a+IXYaQFuC+7
         NDlZOGgIU1wghL8sM9Gx0njIgHptq2rrUvZuxJJjyDOS2OAjV37yLnYQVu/EEQeIH5ll
         FSCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2nDrIrWJ83RL+EX3ScUgM3LS8MSys4yOXZSx+QlltB0=;
        fh=cuhZu8uJdll3qzQN4LVXIpL1A01TQUHnrnPFp+aizNU=;
        b=M2rX7ZoAi4DBNYwt6JjGtZC/eKv+yg+Hgg02KshfMYy3kaJMkLZQdNF4qjL1KfNPsq
         Mqe7nNNV6j6jdJozaRQt7kqaAgkCYpMKpyqQeO/V4chcsonB+knczIV3SKgo45IDwxhO
         y+oHUPljy7YiHaxIYIRDlaVJvnmXaaai7WSxfCBxjtx+WtVefEDFjVHLTbLdmHYjI8cZ
         y6lk5OXQrTaCLZjyViA6JyN9Lindhsw/tgOJ2o/tGaS/setdOhHNgMtLcwL52OFqpyxR
         hqW2mWKw7XDM+GbnHjIpu6yr5ANaYfGeFM/iGucrJJOImlDIzR1R14LLkKfl1VUZp4Qf
         HSkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205166; x=1796809966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2nDrIrWJ83RL+EX3ScUgM3LS8MSys4yOXZSx+QlltB0=;
        b=g8HWFC6Ri3zfTNtPx8n6fKGl2QiiYCcUUtZBFCXeAPnKPX3R1r+WveEdxeVgm5ga9o
         1/fFOF28ojXkaQdPbMViwbxZKz9ENLlFitiKZe9iH3rm7Nz0lHpy/+bkyZ8BpfJdgG7q
         ZagA75pWGggPEMOXA5Fg7RERCnyK/biDMnsx4uvW3E+5kyhfVoX3A7g0VpmF+l8aJZC5
         +WK88XdGroRpGPebp67risZowQ1LvMbv97F7hgJmoWcBvRUp3hmHFIw6FPiY5H75lvfc
         1hpkl5q1GHwc9qBEEV6xNXcHsRWn8itu2o+veyYdocNBYmSBrSZ2BCBS7XMyR5840JyJ
         Te6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205166; x=1796809966;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2nDrIrWJ83RL+EX3ScUgM3LS8MSys4yOXZSx+QlltB0=;
        b=Cu8OzofUx5VWdQ8FmJpTmN99jO0TUvCyQ/HDbHyuztufVR9GKehgpdCQvTGWoiK7Hz
         MfuLphGAwBSyp9rv2SKNkIYxf5y6XUJUBvVUhnUqaB5rS2xAlIHJeWh7HtQ9tSOIjxWi
         v0y7B28TA8MhBHQ0jw1FHmEB9kVhUYLU7FBcUSaxRn4w6ji1Jrlx33A+OeMz9KHTmT48
         zj+qDdVbAUn1ogdGNr1Y0dO6KyRenVgvxFIxt2wY1J1uKkydkfAkrZfV/K8ERUm+cl0w
         p6bB+7SwgY3VXUhCcRdFWFhchga0RoBlaYaW1hrynQY84a1qWHYTgF46cLmWIED+WKTD
         M8zQ==
X-Forwarded-Encrypted: i=1; AL+hErG7z2M9pS/T1KZO3xNfIhLAjeStDJ+zGF2KPpMShtr7upydg6Hg/I0RO+2ahx5zbqyXdf2EhmZAZuMaAhA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8A6vVNKSGmVqxo8hAnsOLVJtBungy4no/BzWYdLBXX7N55qp3O
	uMOA4htDXaM5KxBPpaSGckhG0RY7QiZmcL+8bZ5Bq/go9/VKw6lJQ5wqvauJxIP6BtYsqY9UK1J
	fqBIGHby7zEICHnbg2kf36bJsTV4ncUg=
X-Gm-Gg: AZFdTZeCQpEaDs6NEII7ELLbVmtV9KQz1y1YNkbdgBvJBfYrQUsvNEvT9MxJuO0phrz
	NLO+FT5YCoG7upBrJryBm+GgfxQe46VO5mzZnhB9RicsCVuwOiZa+17kVsx4Sz63Y9K4aAJFKzi
	o8uzUrnnecfu4CAxDWoo4Fyi2LKxBj8ELyidJUs0AUvUAatdS8LX60T6l0fECLUX9ZHKCT0GjdH
	FucZUJc44taklpi/WTl2SwDvfE7NAchCkYYqF4DyggLeQmDMx8uW5lGM1g+rNB6XdFb+LOJgy61
	DHVhqkTt3XFafNjBXkR0oF74L28uRZ09N1to69RJAL53Pi2rS/9ElU1ojePaDRMmjnerTZVotXL
	tPdp4HJcidfo+hc6gq7H8X3nPEPG4xtmNfxJfuZuBqxmUGvQtQOJ/ZPdspirPcpbuFOzgcMn7jH
	FODqLBSEYERN90Dp7zx8pkD/DgoBaB8hj5fZBCobdJOK8aIWyWzbNWwdXy2DqNL+/I1NOaegP7+
	5QzuPjw4krQIe4DFeWbCYQhlAuMwp8XDSKJxU8z4S8kDMujuQ==
X-Received: by 2002:a05:6402:3646:b0:6bc:6c5c:c83e with SMTP id
 4fb4d7f45d1cf-6bc6c5ccbd1mr1094638a12.38.1796205166198; Wed, 02 Dec 2026
 01:52:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129215551.20747-1-rosenp@gmail.com> <b5ecfda4-4cf1-43c0-9e90-81a1fa8c9906@kernel.org>
 <CAKxU2N9N7O782LnKFc7qB1XUc0UK96AiwcFVwGm6WMb1r0XF2w@mail.gmail.com> <2026120217-jumble-deluge-0ea0@gregkh>
In-Reply-To: <2026120217-jumble-deluge-0ea0@gregkh>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 2 Dec 2026 01:52:34 -0800
X-Gm-Features: Aa3M54pkfWS016C61YcKOpGu9KOi6LmRh5S0FvjQ0sB2weFVFLw4m-ZpUSkNZdI
Message-ID: <CAKxU2N8LBAqtROLKSUpBPXiEKyG2NLnZQyNGM1yjiRKZsKWFEw@mail.gmail.com>
Subject: Re: [PATCH v2] nvmem: brcm_nvram: don't cut NVRAM data shorter than
 its header length
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, linux-kernel@vger.kernel.org, egc112@msn.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:37=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Tue, Dec 01, 2026 at 08:09:43PM -0800, Rosen Penev wrote:
> > On Tue, Dec 1, 2026 at 5:55=E2=80=AFAM Srinivas Kandagatla <srini@kerne=
l.org> wrote:
> > >
> > >
> > >
> > > On 11/29/26 9:55 PM, Rosen Penev wrote:
> > > > brcm_nvram_copy_data() sizes the data by stripping trailing bytes t=
hat
> > > > equal the last byte of the region. NVRAM content itself ends with N=
UL
> > > > bytes, so when the region is padded with 0x00 instead of erased 0xf=
f,
> > > > the loop also strips the end of the content. Since
> > > > commit a67e2c323a47 ("nvmem: brcm_nvram: fix out-of-bounds access o=
n malformed flash data")
> > > > the header length is checked against that size, and such NVRAM is n=
ow
> > > > rejected. On an ASUS RT-N16, whose CFE pads NVRAM with zeros:
> > > >
> > > >   brcm_nvram 1dff8000.nvram: NVRAM length (2600) exceeds data size =
(2596)
> > > >
> > > > Extend the data to the length in the header when that fits in the
> > > > mapped region. The buffer still covers every byte the parser reads,
> > > > so the out-of-bounds protection is kept.
> > > >
> > > > Fixes: a67e2c323a47 ("nvmem: brcm_nvram: fix out-of-bounds access o=
n malformed flash data")
> > >
> > > CC Stable missing.
> > Is that seriously it? The bots will backport it anyway.
>
> Maybe, maybe not.  You are taking a chance we will not do it unless cc:
> stable is really there.
I think all my commits with Fixes: tags have been backported. Even
some without. I'll resend just in case.
