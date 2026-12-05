Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796485552;
	b=ZTLhGqbS02QE1cHk2Y1StOkeLIMqninLqZPtbhPdfXZ6tx7mFYcElXOC8RgU/nP9CInb
	 C5ZpEj65nE2JUaSsVY8Otk0BeJXQ8tJqcl+WsdJWlHVsiG1AJfzbXUmFK9giRzOQ4i6ln
	 mSqOGsjzvsGzuVfNC85JUSeIPj0qGhnhfcVOLZzkyEmV7PlngDF3XrF4Ivd1EnDzYBhz4
	 xQGRNPUMmYCG/ELgkZWca4n0wgsBxrxH+6SoDnzZwuwFDphE2WGqoHsGvTHs+1bqfSixi
	 5XCd1uDRZereRCC6w81bzE7r2L+wv+8uA6KmlGjZ3f5/j6kfuPb+gw48vR0n23TyQHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8AdpZBjrTMGFXKffZuXODDxI1NZq6D9jxbHf8I3K8kw=;
	b=Y0mnx4DENDe1dIAe/mNwEuSVO7FDBxgV9KPz+cs7ji0rgS1fwd1I0DL9/wurgRNSL03J
	 zWoPhUwsQdoADKeo+eN2CdYeYD45Tsu4fOiD0TX0jk/lnOk8OY07bVymJIczo2FyYifnm
	 hUM6TAl2JPTTHfmL8Hothzj9HncE18OrsnCKORgbarKmIx5RAL2mFoYpuAHhOjhM+wxw1
	 fRYHbFgM0Eqr2ftI86iv+XPb+/Jaz/3RP5ys56iR7PH8D7aYYUQi0SwSIIUYLHOUYHqOQ
	 KQxFBBv2uJpu95t8N9F0XnFDHdvuqUcVD2YvezqzXUnyRTtVu0XAAGRFqJI8N1Hiakw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFjPCmpN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D0B606A332
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D0B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFjPCmpN
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c09dbe96b1so143374e87.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 07:45:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796485551; cv=none;
        d=google.com; s=arc-20260327;
        b=YLvF6+LFsLBHEJFig673FCr8ymE9ctujWJlfqkCbkb4bgBCkGHaynlp+HVX8zPWqZl
         l+hsr3v2xmAl9Xv2BaV1J76cA6WpOz7kU4QuQi4TS6ZGL1GMd0yZY+fPPo1Ey442ADqz
         w2I+Lic2xakNF3V0AOIqD5p0YgdZqBDaWJDl/EMsTt424J3oEQ9tuFwPGi5NOHdUigQB
         WTeymQbK4jXMaVOhgOFFkq/LjHpBHD/NXE2f6aS3MFbfshf9dBujJAXB4ugoghd12kYe
         nzZ9hvKvaRPn7booRqA/TEIk5aZGSe+YndOtlrac24VBwiq0rr1UgSB2v87OC0vVrM0C
         2eWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8AdpZBjrTMGFXKffZuXODDxI1NZq6D9jxbHf8I3K8kw=;
        fh=vhOf6Fq5vj5bH1WVhrEQ/p8SdXCJWbta2N7VeDYQdrI=;
        b=rYnIdXRpzqak++nwuM8eCLd8xihVp5CFZNyQhbGef19LpUb4aJi2WpFOfKo+KqLzl5
         4gzaLDFPVoj6zPI6AB6Gi5dig67HFQFszI+Ury+reykR6pk2ybo7OCRhO+1Ee5K+Q36Q
         pYlc9pxrvy4TPHYeyUJmqt20NMTtBz7v5hlazNMsjR2DMN9wqBAqHsN16DsnEFJ43C1B
         C5ZF/jfyGpplC443EXOuNjLuG1UiTQ8qLpRCkW4Drk1Ra0uFEKVI7LDNMtklhh3Ko9SX
         ROOQDbBwnGMOF2nRNjUEd/HWBeitZvSEcKXWl1bMYMTRyhpKK3uAnS68jaTRU4vKEhCb
         eqUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796485551; x=1797090351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8AdpZBjrTMGFXKffZuXODDxI1NZq6D9jxbHf8I3K8kw=;
        b=hFjPCmpNn2sqaPfCdrSDOSvCmzXi43sUOCSUNML6MiF2RPS/VYbTz8xzIPJ9vYEYrc
         XTBQyTWGR47K2GF/rqC1gEJ0eQtggMpLD0910G1T6ayN3VrVaw31S4viehRJo2zINfMf
         x/OMljFb1i1Oi3upZB1Sc2D4NAKYfAtMVbhcWsweDxeHHbLyeErr/LuWOYkiVaM7Bavf
         PBM+IXLxckth1d/eMZHPoU7bytv13ehPoKpVIQUQN0dt+DdP6EJrQwBvkHvHbeXEKz/W
         dItVLmzvjwLupWzkDR7Xx1KfoESU/O6EiId3ruhjLvSKZnCGX8OBuzuUCSGyJ2YLnMpy
         5QjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485551; x=1797090351;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8AdpZBjrTMGFXKffZuXODDxI1NZq6D9jxbHf8I3K8kw=;
        b=c9focMUSn1E1ywdNdSHAVRx3Cir/NRIObUm65D4RAttbPuSz9MNfCJn+Bsdr9o937c
         1eRe4qxM7/S0MwftKC+ViKTms/QQkAaFxLUvMfStMIWF1S1SHElhq8XZKzP59TCiwERt
         EKU97ywAJON+CZWpkIox1NLtZur1ils0xvxbiW7QGqGBwAtBUDjKEQnvU0rAJQp2/FZQ
         ExGJOiDwiBbVu+NmrsIjg9aSZRkc+S5ur4Xqb25xognUwYG4LLyMSJx5NBp93ps2IZgk
         Nw95EKwHNX+OtSQIY7MCSv+t0cDa9mK8LsCC3nr/qzeL2vmHZ5zDrbW6+XoT/X9Tw37u
         zUag==
X-Forwarded-Encrypted: i=1; AL+hErHmhCJwnMZe0EYEztF3IhzrOCMFrtWCvUDKcNTBOO71JXr3aKyUaEUdnCSDq3jNiYIN4TuCznbeyfZpeVk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzUULp91rWO/vGWP7vyHtsCDp+Lb3ROEni7L+M4ho2wNzcS7Fg
	tV6APgg2VseqOHbyFdphDWaRbPYJ9HnLROVaBVDDsn9E36SWDK0BJsfYwI1Rvaap/cOLT7tOADw
	8VqQ4ncL6kTeAxIIBSWCTA5HtjiktSBE=
X-Gm-Gg: AZFdTZfZ+UROwVOqPqcb3zUiwhD+SsmfIaKBkyMBD+Jp/DMRs64RURe5imHw5t0jxuJ
	Rhz9RcVZHVVxKzVUz3ZayCQhw5mSsUHULWTLj9HI8Iu2Z35PM8L2jpC4HQBqBQD8e9m19jFKhaV
	4Dpz+GtP8RACVjAxEy0i+CQC56fdGIpSMagFtcw+PBeYi5vbC+w2OzWycHssSjYFYu1YrYeagwl
	bvA2uj/sfHKdvOSkvxVB/EnyYyAtnrZ61Xs4L3lDhoHp4k5XDsWj/AFUbrfhTMyNYbz2SLV/vPP
	scx8gHym1I45B8BMJz1mPX8i/4WV4VW1Gamd2HizA1pRRRq2nMuaACiyd9Ck2fdRRpJBGZn4d1O
	lkBW17T+hexYKiGfm2Trb5XTjjEX8fULDAr6fsyJvaX+rG8e6HEml5DxoDTVQiCWnqpZFtTlhgF
	CxxdH1i4rvuBCs6TAkLGxCAKi5cH/xjWJWIK2YgTCZR2v22bKuT4ECtL+MWXQznhG3vh3DlB71t
	UK+WRuRyBJ9ATIdIomKBuXbBNNzYNmVHUtdFDXerZ8n83W9/Jv7vKoQcKiNhO5wUdRzLA==
X-Received: by 2002:a05:6512:308e:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c38bad17d0mr866828e87.3.1796485550366; Sat, 05 Dec 2026
 07:45:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106164521.116168-1-atomlin@atomlin.com> <4jn4wweentbrpxjcac62gubxhsk6pirtxhf5g47oiqo52osejz@mxaj2w5ib2ga>
 <CANiq72k_fYQXEHT_dtTYz4P6ooA=6DTSbdqqrOeQQBeqA-tZvg@mail.gmail.com>
In-Reply-To: <CANiq72k_fYQXEHT_dtTYz4P6ooA=6DTSbdqqrOeQQBeqA-tZvg@mail.gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 5 Dec 2026 16:45:38 +0100
X-Gm-Features: Aa3M54pEHC2FeBraTh6G7vGppE3Qn2R3e9f7jbY2IlEJr7I9Gzs2FRfSiB2JE5k
Message-ID: <CANiq72mBXcRsO7eS8XugniQxH9cZcMDGD2iMFXgh81t5ErrABg@mail.gmail.com>
Subject: Re: [PATCH v14 0/3] module: Extend module_blacklist parameter to
 built-in modules
To: Aaron Tomlin <atomlin@atomlin.com>
Cc: jpoimboe@kernel.org, arnd@arndb.de, mcgrof@kernel.org, petr.pavlu@suse.com, 
	da.gomez@kernel.org, samitolvanen@google.com, peterz@infradead.org, 
	ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	akpm@linux-foundation.org, gregkh@linuxfoundation.org, mhiramat@kernel.org, 
	neelx@suse.com, da.anzani@gmail.com, sean@ashe.io, chjohnst@mail.com, 
	mproche@mail.com, nick.lane@mail.com, linux-arch@vger.kernel.org, 
	linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:42=E2=80=AFPM Miguel Ojeda
<miguel.ojeda.sandonis@gmail.com> wrote:
>
> Thanks!

I just got a few email bounces -- is the Cc up to date? By the way, if
you send a new version, please also take the chance to send it to all
the people mentioned in the "RUST" list.

Cheers,
Miguel
