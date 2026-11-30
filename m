Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796041954;
	b=5EM4Ed8dN1Iw+849+UxPjFi4umjNIpJ0cJgyybrR4XQdt4G2H3nH03wAJX/tFAKlzeEw
	 IcnZundrv6kyo/tks7wK3Grxcw6mpWUB6pWgk0l3F19BQe2V0SS4M7rrULFj1nO00z09c
	 fF20XS6rCMDE7SK2NWqxrNb0eGFI834wb/z8/1RXTo3Q5OukCIT+SU9hejEnMgEdfEPaD
	 1HGpvbc4LEhchMPsGY/rr/nwHtoon607BpRalTZ3aoq6eBTF+zZ4Odax6B//9k57a80jG
	 oUpV/TeMI31fuKp4O+eQN9UC8o/SYwU0F/ECXjCCJd1FMW6VbJiknLy8oWipXtcNRtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Evp85lcbZK6S9mO1f2V3T517roJU7gLpMJ4tPOcVmJY=;
	b=0eYPl5YaQEFiOMD8uQT2cjptLpvzKQlVVnUBBcyvlS0Und7hnX1F8D3Joc+PpOHRmDmM
	 n1/8ZrQsBvVJRouqQyIDDGyL6Lp1gR6og4tuBG4+1CkQ261ddDLmbKjcWI2cxF3zSXobO
	 Rujhe7JPl2zsgY+GzRZLcASTsWD/kb+P3elOwsUz6HezYTnTptkIiyExZbMR1a8PGQvJy
	 8EKvP/wyBS7Ylu5ojWIQiKiFWAasUibtuzCsIOXSCdZ42Yh6EnyoFxQjuUBKEyvi+W7Rz
	 azqBKvzPyMtWxV0VsSYYbD52ycno15Iy2MBZE1dKoNF6In6SLR+2VbCnWWmfibLxXIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kkkheSUa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C808F606A68B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C808F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kkkheSUa
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso204438f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:32:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796041952; cv=none;
        d=google.com; s=arc-20260327;
        b=H3IClAVx9NpYMktndGR3kB1Gda1HiyX3s2w+ksg/pB5yczTSaO+d61cgAfRGuUT/Hb
         zKCyy5Xf1sczAb8vrkrnug+bxxQAiF78TQDMw2TFb+pqQWSuT6vuyxNRFKsxz0ENjhUe
         j3x4cd7ainRiXbWLNhKEGxNd2kfGEg1W39fv5zilzMf/aCFfiLqDIciSrdappUIbP+Ju
         ckR1P9i77/+jllcnpt6JE7kNSK4EpvjbH66u5g5U+QzTXeN9180kpRpTeqCaHQTO9v+2
         qxFDjSq9nXmyAIzrV48oH8+8dPadyo+kFC4Wh6Wfw+THazFAL20aseHMnzJRcuhs2IPc
         XmnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Evp85lcbZK6S9mO1f2V3T517roJU7gLpMJ4tPOcVmJY=;
        fh=B/r6FwSKMC0MVyERmv9FQt2YHUXhhX9IASD2sxsatoY=;
        b=Bz97B+Z+7L7E7iL1+qeetO/DIN3lYQUTyIP6Z8rG0pqx3lb0pACcD9fzvfm+OmlROW
         JopABMSfY9sEjw0POpmnRURxr4tzOULhskgAUSU+BMBnPJ2rR2WOBH1QAyUB5eB8kXVd
         vPIng6DQSCSb6mJtXSt7EUGnwpEeg3q3M6o2Zp2ujuPFfMMstADCVEJChW10OSwQ04t0
         oNL+cbvGdoyuo+smmbgSEMfDT0jUCkuoTQnecjkP5yQ+tf0edL/40wSBDOy+dwKL/tmM
         +3y1fGc0hacqx3I3d/YzR5jQlraNLef9wkG3MX+Op3U9xbM8KlnckHEN3YMr5BbeIsDZ
         TQKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796041952; x=1796646752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Evp85lcbZK6S9mO1f2V3T517roJU7gLpMJ4tPOcVmJY=;
        b=kkkheSUaRtYmp7AxuyO2dres9j+elZZBQxerZ4RQBkEMr9rhDOMv/BlsquC28BddTK
         dOPzAOD8keOuDektm9OChi7/whRs9ZcYPhJKMK4Pk9/UYfo/gcEzlZnBpbpAPX7JHYnh
         mrQ2wBGDGm1rqyX1Hky7k0/9DMn3FSOcJuPFReu3LfRwl+WBXV3b3tyL3UfYXYMq2rQH
         OGT5iMD/0KEtU+aVtiCizI0hflJi89+RJoN5YCQPHuHpnGUZoLbIsPllW2uublW9417U
         jFGwtXuTwjTHA0BQp2Tj++4l28/S4Yj1DkTn/4v61ormhMSOKm1SemkYzpf0zuzEfnN9
         ETcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041952; x=1796646752;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Evp85lcbZK6S9mO1f2V3T517roJU7gLpMJ4tPOcVmJY=;
        b=KvT/abya6u9mBJSNiF1jqJg3fJo72NwFpzQaJpj32Oh9DEcibvKM31mAwxxGHOgFA0
         23aP3BNwEP5AKODwy5Xst7dR1D+QsyAE6yY4SZu7jUcnmOVe3vXL2hMsV7s6oS6tpdHK
         dbKOVoeHnV0PFK/WYqRUBCSMJkyrkkuU/0Fh2V/JIsDnGExJJqGyntfzMBE2DWY8qBxI
         gZLHofAEBvBNAo2ld96tYC5Yk8vbXNvgSDEClh/xXD3wjSpe7iyCjAVi90csk2jFT6G5
         8HJI5ayUyuatVfWBu4DXUO+65IBGm+9T8VhGDdbtbhbo5yQdDGU7zUNsyzrgL3ER7CQ+
         rWJg==
X-Forwarded-Encrypted: i=1; AL+hErHGRiRWp+lCorKrBPWuDg+RlOSmAqklRbn0AXVGAWI0Ro572tjMaTR3gJAacUs+rQURA4qsBIzRr+lZ+Rg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EEbJrN1Qoile2XFobmQenWTiOwbXTB+aCCcvbJ7y60WJeY0tm
	YtAmz06NB1cATfibuJrwlFxl412JDpy+s38X/yMFIYki99giiYZf+HebpwHu+mNA0h/VPIl0g4Q
	jqzX20If6wUiffPZxjfas0gH3htkiSE0zgexSkuoV
X-Gm-Gg: AZFdTZcfIESqTMS4mIHlPp5g1QXhEVVS+6kyV1GKYr44LB0thVMjJcSprePOPiRXWq/
	au8eZQWJdwTjs4CaV4DHNjxNX+cVo7YkSGl+9NrLznt5rzhuqlex88PNiMfJbjB+XG8Ul4zDCyb
	xb0FWTyNr5GV2BRcie3MTQ3NT8cv4hsN/dP7wrba3w4omPbbvXY8h1S3Ss+FU2jW9XnLS0J8X5A
	aMzIh33AtvNZSVYH+DfqABo+rD34ZHD0okRyUyLO87Jmb7GgByvoA5NWsyZnUycLiJAkn36JzJH
	ZVsTJVa4X3NxVLJLCUn22+pbtNxH6wxcax+XJvulU5vzSLtRB6/3C1TiRTNoTLe4SS2SRJpfJ/h
	24Ldrj0MRaYEtEGhHhwRlLu3/D0i3BW4IGwVsQf2injUBK+WMDy9NzYGepde3n/3LjlxojPgXTL
	iN9kvL5iAEC4bpGPtS/qMRNBU+7+sCkktfVOjwClXHEQkY
X-Received: by 2002:a05:6000:4382:b0:4ac:a772:6485 with SMTP id
 ffacd0b85a97d-4aca77265d4mr65228103f8f.31.1796041951490; Mon, 30 Nov 2026
 04:32:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
 <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com> <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
In-Reply-To: <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 30 Nov 2026 13:32:18 +0100
X-Gm-Features: Aa3M54pQcB538YHINrvrQm-26deiqY09De5XfAGHy-0_8gmWuxcX67qZ-JoosVk
Message-ID: <CAH5fLgjSH9nB7G-90HW97K-J0KuwSa6XpP0tVq67czNbYeCQnQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl handlers
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:48=E2=80=AFPM Miguel Ojeda
<miguel.ojeda.sandonis@gmail.com> wrote:
>
> On Mon, Nov 30, 2026 at 11:18=E2=80=AFAM Alice Ryhl <aliceryhl@google.com=
> wrote:
> >
> > While teaching the Rust for Linux course,
>
> Without context, people will not know what course it means. Maybe add
> the company name?

Yeah I worded this "my" elsewhere but forgot to do so here.

> > integer, so it's not clear what values about i32::MAX would mean.
>
> "above"
>
> > This means that there are two ways of returning a
> > negative value to userspace (either Err(err) or Ok(-x)), and that
> > userspace cannot distinguish whether the driver did one or the other.
>
> Yeah, I am not thrilled about having two ways that look different but
> do the same.

Well, I don't think the current behavior that has errornous behavior
is great either. Perhaps we can just return Result<()>, but I am not
sure if any DRM drivers actually need non-zero return value.

Alice
