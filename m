Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796956449;
	b=396IQzJgF8czHra8CQznsxdFoNZCfaB8KX/JP12YSb506rwlGhKDsrtp45d3uDW9YAeq
	 iniiHPLqkqurGXy7AooOnMphI7MhHqjALuUiF4u83yeTDIF/QqMj1jkwe/N0vd2vV/pKi
	 mOdFnaTTbZAJ8bcXyFL4067bOqLUCkBA4FUveD8IzOK6+Hui7M8kmc0MDx8AkPUXSDFv2
	 oIKzF1D/2B10er+GEFIO7/ngclBs7Tu0nZwtVPCbSgHJEiRTqqfvOQEbXbH8zkOpepqrf
	 OFe4MVfhab2TebFszUDYdZxvGyKGenD8zW3BqAs2exkBcZt0oTtJ47JTPon6yWkTR7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IedtR18zrB5VK4zDkngFCII50BUj5acC7GKKf2VYpNI=;
	b=w31yewa9tkSTcdj3AHkDuZBNQc7PJMTXkoyOqOulZAderhU6SHOBYtA+6f7beXLpvoPc
	 Sd4C5FITKu5laoMpClNbFBQ7a3mqgp5gNxBkYVMdX2ktd8ehwXD+8YHuOn/ieOkSyuoSm
	 FGTqBw4f8wxTkk94TgMCiejy/Q0EfnYXpM7mzY/hNy1zZXxjMB0y7IJKX9vACgpHn8Iqm
	 JPndGNRzOmGLKFIe3PEoKa1F1QPGsIxd7W2q3VmNTYBjptIrawStbHpovsOmxgjpGcYb0
	 oTaP13+IUWB+MFdzdmk6gyAFjzK3Kqtrs/2xKcFjwSJq8LqLZyZyAliKPiAM+Y6kKZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipoWPjhC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D40606A691
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8D40606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipoWPjhC
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db3a48dc6so438333d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:34:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796956447; cv=none;
        d=google.com; s=arc-20260327;
        b=KzkOy4BmYXdzefaWD+dYckpqzJWMk6rzMzrjgbN4oMf0Gj6mgd7po9hjsGMBysFPIN
         8NJfvqSUk/6kPEhY4zEWXdynHLPPognYz2xcXO4VNdtgnzYH5NfW08nmoiS+GDU072ky
         oVR9jr6F2ysUwSKz8VNZOeT7uWFH+ev6sa7dvZQXE/+FnlI4FuLJ5FE4qaF1QCoMvYn6
         SnjG1bhbg5MfG/Vd40g+OPdij00fIrSVlz+nboy+R4et8KuGsokMDr+LyimyFR6sRdL/
         f6n7NNxG6y82uVSYzqyZ+4inn7qmVJ5ffK6A1x1ukpFVJcf1iZImDDtUcmbOsq7y19AE
         0Y2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IedtR18zrB5VK4zDkngFCII50BUj5acC7GKKf2VYpNI=;
        fh=K7MLxYNdUtEap+E8yQY8tOA5PHm/tk9MFoHnI6/IiP8=;
        b=VxAywA1/C8xKcmc8h2SFqqWet6fGfdRDzvZjSUoydxdJpoJPSU4HhtN08tjlNagV/a
         Yhq+j9OczBmngZRqLmHsC4g7WKTc7UbB+2ASGDM3yGWMIFpfMECNY7C0Wej4pw4AH5+0
         1ESnDoXs96rWQkqDUIwxYr//T7hTcqevu8kyPo5mPFtgh4NixQK0SBrwV22QjeZUjo4a
         1xrLkMVr+j3V0kadhP55c7QAFEYgHyRxhbQYv3Npl30DZM15yfYAZ5ZHPfgO10irsz0P
         Wj06ppl0yjlUWzkJdKrFCAyJrcOtKWd/hQ3WRDk0Y3saDv55ylLoG8p/mNyWTzPwnP+c
         jSkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796956447; x=1797561247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IedtR18zrB5VK4zDkngFCII50BUj5acC7GKKf2VYpNI=;
        b=ipoWPjhCczRYcMcGDRLjx49Yh2w3+qM3f0cDfHjAKctdeuf1h8Zi4hqzb+yFGIrn4c
         o79zFZ86hTxnAtVUEjXs0mAe7vLJlAlelMKtQj85oJNLBlDUio1DyxytKnkq+gSP0NEo
         bqqF4+3oM0YgM9+b6Lx4GKDlUyijxeHi7wG3on/trXmi2jC3d7HP2L3nQtrG/dBzcnxG
         iopeGLFhn5l+n8m5wB9boRBjcx9pW0Dld0MpmN7sQ1LH6cFp01Tjm5l06b1cPAW7RMJT
         UushVckYI10Xo05wGbgK8hFkBs/f6vjEPqxyD7Tt67LwMzkFnQZ1qAfOtGMysrBSEPA0
         VRPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956447; x=1797561247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IedtR18zrB5VK4zDkngFCII50BUj5acC7GKKf2VYpNI=;
        b=Ro/ZmGcu71LDHpyCUQfKdSurf9Ixwxb7e1ipHhykToVPkuvP8RWPhEIbfyhE5KOhQ8
         7E3rqg5NCr+ApLlAjAo8lhlUUQW/UZn9sqIFA95+A3XyBKKgzrEV5nxY2+NZwX0bwH5u
         Sxs/QCzrFkLSCqfGsPs4op8iVnAxFvFJj6y0lftpzjcY57nwSyadDSVRjbwTAIx1ItaD
         RQgUo2YUaTURaPAwYYPVUIZAZW4i0+6CaUVLfJDrQwilTO/xjELgt9sfh0PQwOAjuceH
         fBm13ez9XpsqRmaX0wTQkPFQF/Wnv7E/flN33RtGFMNt9NHCeixK6YOzT7l2PYgO58du
         iVhA==
X-Forwarded-Encrypted: i=1; AL+hErFf08m7RGHLdz+0TnooAWH/kuoUFWUqXFxUSdCxSDcvw3xbK31THKOkeX4mJM5JYJG+GDe6nThtkp6ZCI0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dwtrzDdl3HUyNN0VSny9A7GwsIPHsWLHNtpX5mCCeJWnMxESW
	ggTdRqLX0LslR/oqgw0dUnGKEE79A8qPT1jKGimYyL7hhlT2N6vRdB7sZr/5thS3q+l9GQxc3qu
	Zg6U8CEt5gHiRFudKbaZWpYNlPyQhpNpyAyt0
X-Gm-Gg: AZFdTZdSL6fcWWWMESpoo+AD20c/eC6erDAtoByIIxyiuUAaKVB65N/zV1Lg2tQM36O
	wq2cyrfPhMlYyZkcRuYYxlyoaQ2j7XxjGht+nPxuyROuURzVuGwKCO4Z8sxZ5ZFEM+PD8Q2NOrs
	Fm7K+stEEiwEHlVwRGqEMki9hcYDxPbHt7JwbRwCTW5ImFEKhBNEkCsX5Y+p2n+UbyS8EQSJgL8
	MQ1n0KPYPhU07v8myVJxvfmE2aeZJj9IRhM7AVJpJcIoyHDGbSt28VFY6yHuuIZOEI4oSUK3NCR
	bAkCLrsXofheYvSzGKdsc7cSdGLMfXKETThNKniquxnxfvArEC/39zN3zPLFjQDRROfsxxwtBpy
	juAr9k54Xl4YFOM1PK9LKZXqAlLAhVQW09drLHQ==
X-Received: by 2002:a05:690e:1913:b0:67d:99fc:2e27 with SMTP id
 956f58d0204a3-6805009584dmr740767d50.40.1796956447437; Thu, 10 Dec 2026
 18:34:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261015-pvr-unmap-all-loop-v1-1-54c676d41269@gmail.com> <4b40967e490164aae89911c15208a4b90fa77fca.camel@imgtec.com>
In-Reply-To: <4b40967e490164aae89911c15208a4b90fa77fca.camel@imgtec.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Fri, 11 Dec 2026 11:33:56 +0900
X-Gm-Features: Aa3M54ovDUbwwshFpxtIlEjgcCy0USierFr3HBe_hbYCfZ01Hx0WArIy1EQ7FIw
Message-ID: <CAKbEznsyk=i3ge10i9dw-mtyszwqHEFBVCgd1hQPgFtrwTk9BQ@mail.gmail.com>
Subject: Re: [PATCH] drm/imagination: Don't retry a failed unmap in pvr_vm_unmap_all()
To: Alessio Belle <Alessio.Belle@imgtec.com>
Cc: Luigi Santivetti <Luigi.Santivetti@imgtec.com>, 
	"tzimmermann@suse.de" <tzimmermann@suse.de>, 
	"imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>, "simona@ffwll.ch" <simona@ffwll.ch>, 
	"opensource@mtcoster.net" <opensource@mtcoster.net>, 
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "airlied@gmail.com" <airlied@gmail.com>, 
	"maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>, 
	"mripard@kernel.org" <mripard@kernel.org>, Brendan King <Brendan.King@imgtec.com>, 
	Alexandru Dadu <alexandru.dadu@imgtec.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Dec 10, 2026 at 9:27=E2=80=AFPM Alessio Belle <Alessio.Belle@imgtec=
.com> wrote:
>
> Could you manually free the VA as suggested by Sashiko (essentially what =
the
> second half of pvr_vm_gpuva_unmap() does) if this fails? Leaving the WARN=
_ON is
> good.

Sure, I'll do that.

> The missed unmapping still needs fixing (not just here) - that can be don=
e
> separately.

Yes, I had left the missed unmapping as is, since fixing it requires
restructuring the unmap path so that it cannot fail.

As you suggested, freeing only the software resources (the VA and its
GEM reference) on failure looks good for now.
I'll note the PTE cleanup in a TODO comment.

Since this only adds to the error path and doesn't change the
structure, I'll keep Alexandru's R-b.

--=20
Thanks,
Gyeyoung
