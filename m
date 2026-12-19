Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797663469;
	b=kev+dmbdm3OlmWEI4QKriAagCczf4rzwuW7Vkcdjne20MvV2znswO9L/YA5HPEt8+3Mb
	 E/bRCLeWF3z7BG+ga3e3+lmLUW49jsQo5QpfoMlx2ypUtKkFgLRTWKqQLvVojz2Jgy7EB
	 fJ88iJv1J1urPm+JCmR6kICLrtvGbPoHQgEIvROXcQ4U+8JDeiuRiARJFTmYS0g/QeYdS
	 i6GODVHGhPX4y0FRW7thVEZrGQWLcQUCdljnsP2EsswCJ7dXJYyDA1hDNb9hpLysv+TpL
	 sxDcyUkoIwXl/WSife4lUovvVrCMQ+468LoGndQ8cRM6ptVYjgSijjzofeDW7olO1rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C593eB/7i8VbmmLZNfZ70u+ePMUrzDGlcgl3p3eSg2Q=;
	b=EjydVsine1cmZ71nARpF/fFkaOacxZcPAF5J4t3LzIeKKiGTFh5NA37VvCuTlSGdwEd4
	 C4JIzazTaXsJDTpuoanZSJZ4W5cVc0rNDvjK4k/5T6sb9lcXKhQ6v3m6BvwpTwGtmLLEr
	 k+9kjiwJdh2bh9XV8rRWRZMtqwa7Fq5d4GF6QlQZNxdj1S4wyhytA5ee2LBpytDbCFhxK
	 yXGT8cOhX2Pl8JvfkC/B2MRbJPpNb8TvKWhXlx0uv0fSRKSk5OGGo3TdrtKFCgn755gGm
	 l/6a2CTGHdChQDGAE8RHn3rb2ZPRddSxnEmT6K/5XiqhIW1KB+0PkRJMktvDsYtf7Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yh1lczvR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDAC606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DDAC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yh1lczvR
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b72a042330so7761407b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:57:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797663467; cv=none;
        d=google.com; s=arc-20260327;
        b=BHFssP/YN1JPXxcMzYVOZ8VNAl3dWv22KmS7PMYLOf0WW0s9Ejxt/ccTooFCWnlOZ6
         +9QvyPTwimGyvADWWUP58vA89upMgwNG8VycOYFcwsb8LDJMIEI8rJKYBSzR3gXO7cQ6
         Q6aEwzSJJjEfeG2LDaweLa37HEkyK4PoloXQcVe6Ve3SkhOYH4Ar20cmGuW4Z7ZgXNoB
         VUTTxsJG2Ekey2mH7rpOPCKXl7d/wUytn/GKvmq87VyXrE/tKv4ynYCaqWDPaukmyNGp
         X3H8Cd1BQcsU5GD6ts3oTCsSNvs8ngh07fLaQcv8CVzYVySBCckZvIJsiXpjlG1zw0Ln
         t75A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C593eB/7i8VbmmLZNfZ70u+ePMUrzDGlcgl3p3eSg2Q=;
        fh=DSvEYONsM3HZHB3+9gP5OteGwEGGA7kBNdXaWZbnwpg=;
        b=hW/Dtoccq4N3prP7rh5aSkLVghTriwambgon7L4kvJFCtSea8HHDpXKCkPiGgikQNC
         cugdOKkInS1dXBvlyZgmoI0lRkZWxEWCGsN+DGirSjPHR+i7KV9DXShhF7vrbRgx9uEw
         Z0UfLPKeEuwvWC1jSJ+JkUmFWpQ2K41Qc/dhatCkJs6nitLxCoWblZyTYHXjxnL7K1w+
         DEsoEYpk2LbDBZBWOP2U0Bt/ayEWB8IRERdPKn/pNiFKQAuXxnCJFA6zzA+WkVjYEunj
         rS6M8EDVKkpfToBhv/QRpGfaFDieLmQp/j7yZYXQY3f3Mga9JCDUZMe/TuIi0zKOEkaf
         6vrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797663467; x=1798268267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C593eB/7i8VbmmLZNfZ70u+ePMUrzDGlcgl3p3eSg2Q=;
        b=yh1lczvRDQ/5TQkEWDITwsyEPAgfZL0PxnEOMX2GKHny2xEu8j/Hjwy4tIj38teuxX
         FBktCUgIUyeJJ26Chk6kcGYlv6ZfSk1KkkWRXpHmOyGgSUsvpaAmtmvPw3oufCFV9YXN
         /XIm7wEeVW7CndsJeE79Q5scqmVzX5SKReHJ3yjaLlTXgzZ9mG0NAE1bckfySpTxyEoF
         t/BQGxoTf9Pp5Ck0RJ0a+Wj7oBIbRQ78gFfWBTZytZ1X1sK/SiHJeEEeLuTV3+vJ/70B
         Pm5AFMjmEotN1Wd/S+mBWoNpo+AIAz+oWcwAdUdTvMejrY4pU4dbWWD4iYK0UG5dcxRB
         fiEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663467; x=1798268267;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C593eB/7i8VbmmLZNfZ70u+ePMUrzDGlcgl3p3eSg2Q=;
        b=IjlH3g7njTrzY+LyVsQ4UZzWr6S7bASxn+QMENKe2WanFmJAaZk5SWDMEP0zsCa2MH
         kNgZbV2+lVh1gwmvrZ4U8dEOhisI9a9+4rp9QZ06Es11jiaU7topbHdvZdrHB5SKBSCK
         JKIWJNOZBGIkkmFN3MOpeXjypPRTCFPsJEhInVBazUb+NKIvZ8jnwJOvTzD9aH0LSEEZ
         Cn/i3YEtEsgruzDhbUGjUAPymxj5T2lLL1oCRop6ToHyMWX/+c3mYa5MI7OZ/5CrOJd9
         sTWzaXUTtc/OCv0mLfzob9hOsejv3mqRzaM2bfr+uciF5w53fmbWwqfegqgDR2FQCory
         Wg7w==
X-Forwarded-Encrypted: i=1; AL+hErFnUmNFnQV+/tyO55lp1NTeeu2rEqTs/3yZwwnYp33Lwnb05DonfMEcXoyYISaDfDBVCadW7y46DKZ2Kd0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC1JEWu+M2DdLESAP8w85DkvrgIzHT80zBp7eu0p2J9d6GeDXN
	e0UzAG4ZgjfVxm5CvXlhNTGv8/0vAWhi1BkOOPRje91HvEkCL3v4g9ols7wBo6lKaHijPtc950k
	3So8EygAfJBDQfBKY0bKeoNwvsR8oFGg=
X-Gm-Gg: AZFdTZeXyuPWw0zHsT8UK5YfD9pC9JrXOILx4u0aWkfawlJG00CPe4EdjHd9R7ZnQEu
	s21kOB/TiYm5ex/29GFcFJylf+vX6FGyMVXUiVewBVLcUEbe5Dsn3P9b6t6p3KdHjvFnbBfN+K7
	ytm+oPvZn9cXDe40ZI98Is+T9BhIdbWE7Ll0kRDHju/kvQBWQdItE2fjbjJRdBjq2wOM4hPUH/F
	EAZ5HMrgSadPSIgpY6bZXFeBvzt5UNyKJIjLY85WeZ1sBpeyFbESbKSf1y/d6+LxdANBJJ2RRC6
	J9KsRLfUi3tAHucdeS4LbBm3MOm590QGgh2va1jMbjlrLcfjI9KM4PwGiY8M208As297E08hgdg
	mxkUM/Iv3PVBntLoBViwLKTrrqFQRoI9irq/VbyUFykKMIk+E9BN5Dnr3CcZkZGX3jPkylNJLwE
	f9cGQ5ag==
X-Received: by 2002:a05:690c:348a:b0:8b7:1e3d:ae63 with SMTP id
 00721157ae682-8b8e4d9d64cmr3013527b3.15.1797663467600; Fri, 18 Dec 2026
 22:57:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218144754.3482528-1-l1za0.sec@gmail.com> <SJ2PR11MB8369A9A98FF6C9748EDDFA94E15C2@SJ2PR11MB8369.namprd11.prod.outlook.com>
In-Reply-To: <SJ2PR11MB8369A9A98FF6C9748EDDFA94E15C2@SJ2PR11MB8369.namprd11.prod.outlook.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 14:57:33 +0800
X-Gm-Features: Aa3M54oiM-JEjrDVUTqAjK7TcZ51bUld-EZ1D6I45ZhEMrQO_HbmJiZl8C8L_B8
Message-ID: <CAAwbnpdMEBt5PwWSqnTB3VY2Q1-Av-9FLsUXFh64LVXOOhMCCQ@mail.gmail.com>
Subject: Re: [PATCH] scsi: smartpqi: preserve LUN count across rescans
To: Don.Brace@microchip.com
Cc: James.Bottomley@hansenpartnership.com, mkp@kernel.org, 
	Scott.Benesh@microchip.com, Kumar.Meiyappan@microchip.com, 
	storagedev@microchip.com, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, l1zao@zju.edu.cn, stable@vger.kernel.org, 
	Mike.McGowen@microchip.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 3:59=E2=80=AFAM <Don.Brace@microchip.com> wrote:
>
> On Fri, Dec 18, 2026 at 08:47 AM, Haocheng Yu wrote:
> > Keep the existing countdown when updating an already known device. The
> > count is initialized from the controller when a new device is discovere=
d.
> >
> [ ... ]
> > @@ -2128,7 +2128,6 @@ static void pqi_scsi_update_device(struct pqi_ctr=
l_info *ctrl_info,
> >         existing_device->sas_address =3D new_device->sas_address;
> >         existing_device->queue_depth =3D new_device->queue_depth;
> >         existing_device->device_offline =3D false;
> > -       existing_device->lun_count =3D new_device->lun_count;
>
> NAK.
>
> Thanks for the report, the leak is real. But lun_count is the firmware's
> LUN count, not a count of bound sdevs: pqi_sdev_init() never increments
> it. With the refresh removed, deleting LUN 1 of a dual-actuator disk,
> scanning it back in with "echo '0 <target> 1' > .../scan" and then
> deleting LUN 0 takes the count to 0 and frees the device while LUN 1's
> sdev->hostdata still points at it. Before this patch a controller rescan
> would at least reset the count; after it, the count can never recover.
>
> We already have fixes for this in our out-of-box (OOB) driver. They
> count the sdevs actually bound, separately from lun_count, and replace
> the single device->sdev pointer with one per LUN. They will go through
> our internal testing first, and I'll then post them as a two-patch
> series with a later driver update next year, with Reported-by for you
> and Yihe, so there's no need for a v2.
>
> How was this found? Was it Yihe, or a tool your group runs (fuzzer,
> static analysis)? Did you hit it on hardware with a multi-actuator
> disk, or by reading the code?
>
> BTW: four smartpqi commits from 2022 misspell Mike McGowen's address
> in their Reviewed-by tags, which is how this went to mike.mcgowan@.
> I've fixed the Cc here and will send a .mailmap patch to correct it.
>
> Thanks,
> Don

Hi Don,

Thanks for the clarification and for working on the fixes.

The issue was found by a tool developed by our research group. It combines
static analysis with LLM-based analysis to identify potential bugs in Linux
kernel drivers.

Best regards,
Haocheng, Yihe
