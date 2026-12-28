Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495036;
	b=3bSPrUPLHiXVbHHEhqcoJBB/l7w54cOGPJqDVtjF/yUV2fcvUlcTvzcng9MmjPDDTz+W
	 62b2g6W43x/nEJv9S7XcGPSsnhHXKAegf2coxEVeBrhb4XH1n4+cnuAbrN+qHUEJAbry6
	 rijKSMDEq7Hixhbssizj7fhu4ZMfaGIZEaMFwm48TvYh/FhcfVvaXJ9cO+1s04YnsK/pi
	 NnIbj/Xe1kG7H/4RPBt3sf1ACAVCuqvxGKKuFwe7ECmpw9398LiDoOqOnAVW7uOQ0t/Sk
	 6tzUq7K+H/5CILT5fR/zFG6nN3r8UXu9J9AFEpettbL2lKIcihthC2qVFxUYScEw2Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495036;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Y0SLNdG0WV08CH+YRnhFWPcfW12YDjAE9Z0U/w2tdE0=;
	b=Opa+LWn6mc3s/qazRGoB/LuQX72D+SHFs4NTxAn1G9wpV56uary5KfDy2CbXVqBUtX4y
	 f0YYCjN2Ssvmeydw0gz8uM2hbtCOSGuZQtAe5UaP9JBP1DBnACiXn+KenyFk/R1Rjx+1P
	 SiD6udcca0fk2ClqS6WYr3MXYc7s+dXPDBfuIGn4loZnuU35ORlQm/Wm7zpKwQ5RcTnFG
	 CKghL6Cg/r+ubqZRy4xlrOkhvocKGZaqXE+mxa+8F4xXM5EmLA/BEC/9XnE/O1q20ainx
	 JRqLW2QWK6vnsx2qG6XY9mEyz7IaFVC7RFA9ZYnyJSO5YbBZzKwT81hiNNHxoi0ZYmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.win;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD7B606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD7B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.win
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-734e9f2ab98so3509545eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:57:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495035; x=1799099835;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0SLNdG0WV08CH+YRnhFWPcfW12YDjAE9Z0U/w2tdE0=;
        b=XEbdJjhdrpmhmdP7IWvfgL7ChDfZqxeSWz3ZJfkpNtRrQpRHZv+Th4bRX6LCuyfVaT
         fhdlO30PY2nyNa4j4AxAcNPCvfFGeXdQ5U57dKvBOfmeaQZWmf67iqmsRPWMKsBYBpFt
         OviUzvDgFmQPiSjdeaw442iacVFEooqbmEJqTS6pU90l8r2JGIXcmrTUI/kf0bsVsXih
         j2z7ZRoDAo6o1KfVQMSc2+0DtY09Ri1NVwjrBqS/Twb+/1UOLjir+npaOcCNu7G5tdif
         zUN4i8rjW8cOoGsu/bBw+AIP3kk3VEUFhOQua2INXmKiiYlrDhr1fIvwUsO2d/sZf2qm
         lcDA==
X-Forwarded-Encrypted: i=1; AL+hErEA0NsYE7pfsK8wZUkocThyRm2uIDaF6RpD2aZZcZkULGF5NoYvWr/Yewbxw0V2UU/UszJxutEXkbBtyxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwPGjI/o+uYUCQ4a4Az9u1sVPZpVGy2Pfo9u7PIJ7Pboioiky4
	SyZv3vmx+69nHcY2/DQeTpY+nIy++6fvtgwlb/sg78rrnIIwPjjSXWlf8IsOVa+kq5U=
X-Gm-Gg: AZFdTZcwKgiMT+sIamuNKwXfEOKUEEV7iH64QGDtjjkD476lRJjzKEM46L03um6l24F
	kMJamV1+j4PoUm2DY5j3aTRAC2ERSufGC4ctRemcbNvoERUXV+g27sYeKoewq+aSaz5mtYSjZue
	b7PyIeRJQrN04Vv0D8VPvgxJDOo7kDHcnkkFDPaBltFjrh3871ofxvoyqoKRaI5Qiq5vhqUbWja
	n5YBEmUNS3qM7tCfN6ParSPDpnWKv83KAOCNJiz5HOJX5bUhXbB+1t9HvnYGbDnrcWTUome8HRN
	nZrNtpt+atOB3d0ws4fqY8RTKa4PcSStsx0V6z0duwQMl3c7q4OX/8g6DmvykMNvvtJS5Cbyv/A
	0EKYjPSx++kgFF/cRZy9pjSRFrNRTqyxmImQbzCMQk6rVE8i1zRJixISxEo+t8/YAjZ8Fb9PZl8
	0XOmA7m2BzCV3XJQSXcSQtsSbGMHY4EGW9+r5/qppon8WKsPDGvGhKI2wCKqg7xi1biMqZj+bLr
	ogRtwl998KhWr2Vnu9lYgXfPdUieze0IMx/kCclBklS4KUqfNlMBApUNrZVGFgLZABpNT/nGmud
	9o66VCFUdhFXmBNhfrtKBo6u6LuO38zic+K/7Yn5Azyu/GmfUOaC4m3I4QeJaWb6TKdpKC2rE3h
	WWeIwrIBRCGYOmvPeJ4Bg19kYEy8=
X-Received: by 2002:a05:6820:8105:b0:72e:db00:f844 with SMTP id 006d021491bc7-73ac3e1155amr15165852eaf.21.1798495034470;
        Mon, 28 Dec 2026 13:57:14 -0800 (PST)
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com. [209.85.161.54])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm28492379a34.12.2026.12.28.13.57.14
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 13:57:14 -0800 (PST)
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-7576cea030fso339895eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:57:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHlcsgD41CqXsc/DSi8DJywbNFNMD/r/Osc8vF25tZjAYUJhwHrK139n4Uv7LLPMw5q0c7QvBRUJxAiEgc=@vger.kernel.org
X-Received: by 2002:a05:6820:216:b0:716:c1ed:fbd1 with SMTP id
 006d021491bc7-73ac5af123fmr16464855eaf.47.1798495034103; Mon, 28 Dec 2026
 13:57:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227070123.46943-1-laveeshb@laveeshbansal.com>
 <CAOs+rJWbaco7D_XXr6hGpdHQwVu9D4f=T=S6fGB0d9qJaX7Rmg@mail.gmail.com> <20261228165053.61374-1-laveeshb@laveeshbansal.com>
In-Reply-To: <20261228165053.61374-1-laveeshb@laveeshbansal.com>
From: Ignat Korchagin <ignat@linux.win>
Date: Mon, 28 Dec 2026 21:57:03 +0000
X-Gmail-Original-Message-ID: <CAOs+rJVGg-8xr6igQkYGMdX9vpKJrLh2ss+OoZCh-_h8tYVh8w@mail.gmail.com>
X-Gm-Features: Aa3M54o41cTr-FXCbDoLwo_Nf8J-og_yIyzvfMHdhlkTFD3h06trzUoFMIfiPRM
Message-ID: <CAOs+rJVGg-8xr6igQkYGMdX9vpKJrLh2ss+OoZCh-_h8tYVh8w@mail.gmail.com>
Subject: Re: [PATCH] dm-crypt: fix sleep in atomic context with eboiv and elephant
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>, 
	Milan Broz <gmazyland@gmail.com>, Eric Biggers <ebiggers@kernel.org>, 
	Yu Junzhe <junzheyu1@gmail.com>, dm-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 4:51=E2=80=AFPM Laveesh Bansal
<laveeshb@laveeshbansal.com> wrote:
>
> Hi Ignat
>
> Thanks for the review.
>
> On Mon, 28 Dec 2026 12:42:08 +0000, Ignat Korchagin wrote:
> > So maybe the optimisation for cbc(aes) belongs in the eboiv generator
> > code instead and the patch here just disables it for other ciphers?
>
> Do you mean splitting this into two patches? One would use the AES
> library for cbc(aes) and the next would clear the flag for other
> ciphers.

Yes, but I would agree with Milan that if the only reason for this is
to provide compatibility with old bitlocker we should just simplify
the whole thing.

>
> > > +           clear_bit(DM_CRYPT_NO_READ_WORKQUEUE, &cc->flags);
> >
> > Maybe use pr_xxx() here to notify the system admin that the flag they
> > configured is being disabled, because of incompatible crypto
>
> Ack, will do in v2.
>
> Thanks
> Laveesh
