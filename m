Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796728769;
	b=lEwkD7/1JHpK5mDOPRb3CLO2Rg3mViC33eYFultqaWI/E7IoYQ4oJ05qF12uCTUayovf
	 A4hQMR/FKX+vHHlNzv4q1kL141e5R1H77Xhwo7SeYYldw7JOEr6qqVAVMS6a4wlYHYsJw
	 dzqNc41lNnLt69fT7kxP90h6t5xJNyegLzAXc2KN7ju8tuXGK8T0D5X+z+a53sGr7lcZk
	 FyL6XFPxBabMd7NHiQTOHqjf88uqzvkaX/iif4ULrFb1kzhoWYt7zNeULGruMN3KJ1DPf
	 hCVyzKjoOdp7oKb0T/95L49BKQW3xpQ4dDJbLo4rzDB7h6zw67BvPnTkNVcEgFRI8HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=16S62dxiPOWLl0k6zjxLVMu3E8SZlHm7kowD/Grjiyg=;
	b=vTj6mT6GodsQjKjJBmeM8xPmghG/JhuBOiE1/ZykQ+sP4R4ABDV9fs3VFHf+Bzkr5yMV
	 TQF3NAVAxjFP7HCLcLitGy3Sckp2SZ0SDuIlofNZUGKuMB7X+FD457FH6+Vl/IWGUqWYd
	 iRydZP3qdMZ0Q2xBu8S/twktXvBLfduCQbO5ZNN9LlvkCxuD12Ny7I+A24a47IEmeRt7B
	 A1nhVIWylZH8eBHtyhc3pnrEFMBoOqDM2Y0JF3lFW6mIR6qL8YDgdHAhPhkCfgo51F9ke
	 lXIXA45Ps/r3ukhlk1pm4qyph+NhRVm1JwkEd1cQMQkSWkPSorYEwqd0CTEvWpe0RvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=btOPE5q1;
	arc=fail smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD37606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=btOPE5q1
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso335407f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:19:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728767; cv=none;
        d=google.com; s=arc-20260327;
        b=kmAmwyM/+hzUgok1zD9+8+kTw3dF76AQNT50ZXSZhfBJGJdvz7jG8Cq3RghpQKN7mD
         pVndok1KY1PY30uMa2wNzPJycIM4jLHyJQeH6tN/mLEUwBfKuNDcYKqtAj4+p3v4V0VC
         JhhG5ZjpjXgk/M1bMKjwj/sXsput/hiRYS5mXuIbp2G7VNQCUsLbZwDly/u3zlMheMp9
         HR0rkNVmleAWdsEJiXWtm8vbkSNcNesC0UNQnvKm9mNjcc99zVQiTJJOKg0UTY9lU0pt
         UAnTxx3mevYxdZDqiBOYrN9QmFcTpmSTuiXLiOYIM0G+lcBeGN0CVEsLyIYgc7mXc+rl
         9oQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=16S62dxiPOWLl0k6zjxLVMu3E8SZlHm7kowD/Grjiyg=;
        fh=mJmHuld0fad29k7+F1mDj4OYPiSVQj1s28FmBcejuXE=;
        b=H+VC4ByIBk5/CKaaVr7o5KnO5RAwwRrfzgBlP10vq4a1V+hYxUTvWsXVaw1V7vBn8H
         Io1Q0rUgcJPFjNXcDO7/sM+ooHYgGxP9bTVyB9uitc/Fvh9Q8qIWEoOw2R+w+hWFXw/I
         IPvcgyFhVl9lzJ5Y+6tpkzBUzhQaqX4/kMxHpS2Aa6HZSuM62CrvZBt5xmN1x1n8yX/A
         GSwrowEPJYvNiY4hhRndhOWuQgsT/pFFlHI8iDT4BUfxM1vkOZvEZcwE2GcgmzQrXE8c
         q4AtE7a3E1WlQjGK/9yza45Qhd0oI/52Deu3tD1yI4qHOiqA2aSEKI5ZL5QJdrroe3CX
         4w2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796728767; x=1797333567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=16S62dxiPOWLl0k6zjxLVMu3E8SZlHm7kowD/Grjiyg=;
        b=btOPE5q1/7XbpjfE9cxWW4B1RZ1wYlr5beKt6kXT/+jayMuhFNS70cwyf8YQPPwfHu
         M8v9pb4yg2zm2P6V86y0roxiD8Aj/0zTYzUd+I+D8bh/1CRxYa+fkt2xXSNllQjq1Y7F
         KpJQX9EjX4nBoDrDypEGXRtg+Bi2eY3a3Hbmtwpb1v+faBQbKKVEskQzMORHRC/eNWCC
         QBbl5ZnGGMIM8vJ38DjqrBuEifqfKVkSBdZLwgl+ut/dU5qe2cQp6Ub+pvm95Pes8h0/
         Km9HUCw1yWHb80EmUhCzGhlYpGucTkWO6DDHWdS5wcLrCu3ZeZ7rPUexMhXUI4JcWEaq
         +qBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728767; x=1797333567;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=16S62dxiPOWLl0k6zjxLVMu3E8SZlHm7kowD/Grjiyg=;
        b=VAFUX1ZL23irsSfT4goKmWfNdLO40yd5N63CW6bZ2koYIwDGFqGUcFDFYfR6j2E/ZS
         PVlhdHHlcOmHqb2ZK06EDmdbkmK/lPBrHi/9DDBoIC3eggcK/KS1s7NUmyqnEkG6IJjT
         0EoSaPDE3mCbUM7JO0rd+cpwZGXKr2TF5kulumi5otwXVszWCNhIhYACodH32cdjOJc2
         eoe3aVhB+EPRi/+UOblHmvc6j2+tE/0/jPyYIaJYwD3VnclCGQgTL+X+ZdeIhWttg11a
         AcTFxmJLwWRcp2fplTsLNkFHE3beI2kmHq193+sQkUUzPP4CuViycCDRN5KBulfK1Frs
         1LbQ==
X-Forwarded-Encrypted: i=1; AL+hErFebmAOujJqUBbOkndkYbqDQk4TwsiRELDtqsvS3MpYxorMyhc3aGKzvkP2pAN7GsyZG5xY4ILKtpzNLd0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuBycplRN7syTyWjZtZ1kkVDbDWJ62lwk+s3NKm9vPxpOrJSTY
	QwY8HbScu5WPQcICWa5f+LbV86kH14EU2bBIPDn70LhZXTm8XUthljl9etAYwDYcv0u/Wo+M1+i
	uvqR9UflleQhEBI3qXWTIUoMRgKPSdFFo85Vc/HXH
X-Gm-Gg: AZFdTZfomMVNDIJkX9IHhcrEtCvuwqOrTkEl7gAPG59ORhZ/IoLZ7SUnDE0HPkq5YVP
	NsziA5v7SJnxUk43o3risk/WGrCl07is9GjVGntg/fTBtl98d0QzGQyexTbjfE7QDTuqiToc3V8
	8tPRQPEZRz1Gt+1Wj2v0jhEL9jaE5vKMlku67bUX15/VMVlQY+XVYL1dtzar668lvKbcZA47CpU
	t3Q1qNPfi5Dq+g4PyAtTfl30YUiI0d970WWL+JsMhSWQJMQJjKxjVkjRqeiyBZpCOl7oeoWls47
	0CUH0SvL7LvDhXQk/xmsA0uvwaVd3havEbR5frzF2kEd2DMiT7Kx0qBwj4VcSwHh+IzU6It9iv0
	EJOT/1WXXrxiNlMoSawVj9foB1h3efqB2fSCQdo+BrkPsGF9CIFYEZqaUx1YfPSapw62JWhVxlU
	1BA0qfJu+TcaYhYUQp2Axh8i+BdBmedMQnOzatgA5vJ9kiMXmIaQlY2Rw=
X-Received: by 2002:a05:6000:178a:b0:4a9:dcdb:2e11 with SMTP id
 ffacd0b85a97d-4d1eae458c8mr28731388f8f.41.1796728766596; Tue, 08 Dec 2026
 03:19:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com> <20261207-b4-mark_failed-v2-1-ff64d4da1553@collabora.com>
In-Reply-To: <20261207-b4-mark_failed-v2-1-ff64d4da1553@collabora.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Tue, 8 Dec 2026 12:19:14 +0100
X-Gm-Features: Aa3M54oRiibi9xxBv_1bqHCHMVkYf3zBRYTfV5y3unwFDQN-JA2GquNKnu0xphA
Message-ID: <CAH5fLgiG4XVhxJ=rma-dyb3+3T8ggaguZEmhOFNNR8a0eP0E4w@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] drm/tyr: get preallocated gpuva before mapping starts
To: Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	sunke@kylinos.cn, alvin.sun@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 6:16=E2=80=AFPM Deborah Brouwer
<deborah.brouwer@collabora.com> wrote:
>
> Currently, it is possible for a page table mapping to succeed, while the
> call to obtain a preallocated gpuva could fail, so that an error is
> returned before gpuvm is updated with the new mapping.
>
> Avoid this scenario by obtaining the preallocated gpuva before the page
> table is modified.
>
> Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
