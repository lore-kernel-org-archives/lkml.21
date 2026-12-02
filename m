Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796184922;
	b=R9G2domu1eZkAE5xXUK/r0rFSIfNcXGwtd/dKhQsXMbS4IyJuKto4rIXcKewRGdP2ebU
	 PjuxrTDthFoyGizRjDD9CyOb2/9Mzu62EJdgQ5l0yuWdjnrN4EnQNarb9eMj97Fq1jaY6
	 oYZxi/8cNPsV3xoFV5PNhppGZ4SFYZUXj9RxB7rd1km0mDy/k2PTwyMNYj3HufgJml15V
	 RxQ9lz2J+VDzjHbSfHiC+1pVp46Q42t6bi/Dj3JF4aKKup0e8lYHxXcm7XBWzD6SrmyME
	 FCDp0Xbe9s3msI2ebrlX8Z3sWiqOdYUfDvSyxUwLxBEbp2Qsh2nADY4ndmMuvw4Bcpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tzzfPXfiVQyFuoCbi1vFpqb/eCTdnvxtalUMcvcSrCU=;
	b=DvRKBqw30wjQ76gzfBs8ksWt6aq4J3EqHD79CWY2KzRZVlLeaZwqWoZ1aUmW+IiHeEyQ
	 si9CBabrDO3n0uWhmFujgE1OuhEh8nSShtn54JEYr91ZChuyXaSfAsRP9xxTHrHnDzjg2
	 loFgxs6ozPc0KZOE2J3Ca1G2uEASmhiioD4F0dnBez0mrnGNhM90zgYaMyIP7tQcktr4Y
	 q27IQCz+KtPbuGlqsdZpB2tZZ3xhjMPUlyzCcuKGoZglS32BSxv5kQMIj9cGMXKgJSxJ9
	 5osaqCtFV7nZ5AeSpuNfBjCJp9eR847rmshNbFtos7/IBfq47EZgXVel3MvFgD6azjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPt3MyX+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A733F606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A733F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPt3MyX+
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so121444901fa.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:15:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796184920; cv=none;
        d=google.com; s=arc-20260327;
        b=JwC/PPTxsmTCvl5nAP20e6r5KczAPXklxZYBy7AKt1lplgiFNe8xqLtipgyDPrZcnB
         EUZsEMwK/hh3tf8gXEWXGP0gBXS7R+jg64P4LnMicz790Wp6NKh/tc7P6PGWcjvCusRi
         BA5COirKADpOXg7VLwzk9p+JBLZSjFQh9wqxpYFhqSU9fQVvVadx4jYFZE13SxMqK/ey
         shGac56PW4/UC6clxRtn8c0IvOLx+ZswT2YZ7KcUK+bSpNM9RwXRiJt9TO6zVWP+N4z7
         5iO9H+VZzO6ww5tHx8f5nTqodHYerPhmQifzfn55D0gUlpCZAjK+sHbzX+EvtNSP3TyT
         //gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tzzfPXfiVQyFuoCbi1vFpqb/eCTdnvxtalUMcvcSrCU=;
        fh=BVPzXDOn3CFg2V8hWiRt528mPzGQV2bkVMvdPqIutzs=;
        b=H31qLhOUDiTn9Z4uGah866uP1kG5OdsqbSNf5V4PRTDE5NNljy7t0oXD02yx2p6eB7
         IYuFXyp6QMmDFJge/vN5+flkc9X6JS2vfQsYkm35fT1m3Ntnk43txyV0wGNScKMBVRg+
         d1RffR73Jwh/9Ml7RC0pepsrRWWQq29BcvRlHG12ijTgKn2alIikk8bDygHvA6udo08L
         EfioZnDVn0ROYUcAWI+kDgU6Q5CQWUJeeVEgRaMCWF3/saTq5cZncleBpc+uI3mAFdsS
         +ve5ymEczAZ6R15szqjDHgJuf6RFOTnER6nF+uuSHiqGdP81eJr9LQgqwCk0IoQcNT/J
         cRBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184920; x=1796789720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tzzfPXfiVQyFuoCbi1vFpqb/eCTdnvxtalUMcvcSrCU=;
        b=wPt3MyX+4dze8mLJE1KIgzh27u/uefC1ymYK5aDNjNluIMgHD6JsDGq6BpxDzTfToQ
         MTDr03opqxqXeqvovtTO/RW7wKRiRalrlM8yw91rgv6vTp3TovdnVYRhdm80OB0WCUX0
         jeWLijxZ/xcNHuLgWDvE4hrRQK8X9/t4w27FlSLmydx8ZAge6faYc6EKcSdqgc8ougeS
         dlv+yrPPoAbFfEkFtXLD0ogCnnwew7pDGIc8QQXxWA4hryIAGiyPA13SxXg0x/qC79oa
         SaT6f5THG/3Y9CGRL6KT332qSUOzbgbm9Yfs0pnCSrXSOJTdAUy1ltz8nEna3NyM5JHB
         AHhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184920; x=1796789720;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tzzfPXfiVQyFuoCbi1vFpqb/eCTdnvxtalUMcvcSrCU=;
        b=fy+zqua9H0c0+URSB6CKP6xOIViC/s7L+TGe0HNK4ARkNgaJZWRbD0w+vwBdTdHahl
         rBk+hKYvSTly9DyNoMQNalbluE9jKHWtQ9kGfITRe6CTS0qFN2cz/5cQ8rQxdpZKUnEv
         TkyZ+TQNbIyu3B0+IU0pZIdKOiMbcUtxZl2HsMxvbvihuYF4Poim40eSd7CCbLRaEFOr
         GnlOJsR/CatLPeNO9woXH9k6JJoPQyEabHidQx9/BF9QLPB9y+YjYR0rpyphH2b4VkqT
         xgMyrfk3tjhLJjq+MoMCnyuJBV9rlV36ASYJs5k83irh/GLn/ucxi1ZBPywe0CNdNgga
         Uw2Q==
X-Forwarded-Encrypted: i=1; AL+hErGTHC7FrSwqdFt6QT+LIDVwlX3DJRYWAUgmTye7x2s5Ee3E/fmFFRbHG7GRtCyTJX/tEBcXDReq3bGLaT0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wRRBo/W3eGDmMEvT4qNKnASDctlSg4wX86G+ubcu9pl33CEdf
	FMvw0t8Ob6ZtLs3oKVtdYNJtnMUMTrfx4gbUkNTwwC9bfYjGr3mIuv2LlHUYbCxwMCzl/EeFWXE
	txg5T+QV526t3NjtkymMCywAlnUzi26Y=
X-Gm-Gg: AZFdTZelSgStSknFOjin4myW1q4IS417gUcbKShx9lhfr+wj6FTMw2xjJTPGnr9kFUC
	tu5g8ORbOCbTzeoKiunE+MY4Hv+8LXwmz9TA/KeevV8yZ4gzlgJ1P9bkQTOT80vMyyfqqFb/GaS
	fZesd6fcMzH6a2pr4aut5DKJYQ1xgLA1o9ODUiTRABsTrBMABnd1kvb64xVaG0ftWVm+FQgha2y
	mHves+ZTrwlB7SCVjLDuq8VmhofK6rt+9W7PxjkPC/OLTFsAnKjMRVgdvv7X306KxcoOrnce6VF
	a8b5nOqTZwrsxddGP8J5N39wp0O0hN3C/RfhhKumQ8Z27vhJgdaCx0KrLaJKwby8wmSphTjOVUd
	3tXY91BO6TmsIzf4OlgN4dtlpkiARzmrNcslJIE4cTFYS5ShTwx5xdnI9OGJUJthSDKlEDBYqvr
	ix9p2rxaeb+xDXzr2vekWvm7708w==
X-Received: by 2002:a05:651c:a141:b0:3ae:bb4:ce29 with SMTP id
 38308e7fff4ca-3ae7f9efd03mr114152431fa.6.1796184919601; Tue, 01 Dec 2026
 20:15:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261021200841.75370-1-vishnuocv@gmail.com> <p550o127-q5os-8rqs-490q-593prs90570q@xreary.bet>
In-Reply-To: <p550o127-q5os-8rqs-490q-593prs90570q@xreary.bet>
From: Vishnu Sankar <vishnuocv@gmail.com>
Date: Wed, 2 Dec 2026 13:14:40 +0900
X-Gm-Features: Aa3M54oiKUkJ3MKXvMPR29HIXgkr5km3tFc0V6zy6ZsrCuSGYTmtVTopTx5HznY
Message-ID: <CABxCQKscL7mb4DUzoVysfkxzYGkFJCmiD=aNf+bsGata6xe86g@mail.gmail.com>
Subject: Re: [PATCH] HID: lenovo: Add keyboard backlight support for the X13
 detachable folio
To: Jiri Kosina <jikos@kernel.org>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, bentiss@kernel.org, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, vsankar@lenovo.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jiri,

Thank you!

On Tue, Dec 1, 2026 at 8:55=E2=80=AFPM Jiri Kosina <jikos@kernel.org> wrote=
:
>
> On Thu, 22 Oct 2026, Vishnu Sankar wrote:
>
> > The keyboard backlight of the ThinkPad X13 detachable folio is reached
> > over HID rather than through the EC, so thinkpad_acpi exposes nothing
> > for it and userspace can neither read the level nor set it.
> >
> > The folio takes and reports the level over the same vendor reports this
> > driver already uses for the Fn-lock, mute and mic-mute indicators, so
> > register a kbd_backlight LED class device on top of them.
> >
> > The firmware cycles the level on Fn+Space by itself.  Report the
> > resulting state to the LED class device instead of the keypress, which
> > userspace would otherwise act on a second time.
> >
> > Tested on a ThinkPad X13 Detachable (17ef:62af), BIOS R3IET32WM.
> >
> > Suggested-by: Mark Pearson <mpearson-lenovo@squebb.ca>
> > Signed-off-by: Vishnu Sankar <vishnuocv@gmail.com>
>
> Applied to hid.git#for-7.5/lenovo, thanks.
>
> --
> Jiri Kosina
> SUSE Labs
>


--=20

Regards,

      Vishnu Sankar
