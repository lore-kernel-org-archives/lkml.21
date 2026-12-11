Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796956252;
	b=VJ7zciq+9chs6QDdGKKVBDViOmKpCY3hfnd+LK8a8XSd0bF9uedFkxpIl/HjyEVlB/sM
	 lAyfmouBxlZDA6Nmgyp3k75+jN9GemPqtjOo2I/SbMU/DahPUF3FiTtdZAZuaJeT3nGOo
	 9aPEXsIOYDKQLCQtgEgaQx2DA04vylUQNOgdwRDtsDPZ+1F6GlyGj0E/190OxvwUkNqy5
	 yuVLVt4hDftPNdRTrnjQntEEcSk4cYRdnFgT6VvKMo7Rn7x0/QjcaKYr7Kb2GColFSDi8
	 obJi1XYjqo2QVpiXtekeEw//hP3GfzUAbkPSgRlaYevdlQ6MaW6qj+fVBhh9Ii3JEzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1S8nGIaFr164IZyCzMuY2CGq6MFQthAe12naxPRTeDY=;
	b=PloZ/A/WlilrMRkoxCL4iNton3qvA2tMk8emG29Xo9XYa1OqX1/TlHm+erHSFy1RTt9W
	 Nr9L54mF5QOwMFuQzB8WQ/q54x0ZyhvhEGCm+jOi40B8bLOBZfEk5gmIHTH+mwFsJ/xng
	 orXh9KoHzz5H510OkVLEv48NzyqGxImRXDlb9yb+/4LyMdzuLM020bnbk6c9bwH105HKP
	 Ii4yo/Igui0YsXwoROLBtz2f/JRVFtYbDzUeuGVo1y5dnznCC/HR9svv0KzEEXKw1zPQd
	 XndCifECUvzhNDQsth3/YsATc5sYe44oOPEsVYy/hEzlg8Ck1wpv36xPMiipc5IeTBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CjQQQK7t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D4D606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D4D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CjQQQK7t
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso209440f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:30:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796956250; cv=none;
        d=google.com; s=arc-20260327;
        b=iEqTWHUOaGVSiSUaQhh6D945D9/MiD0/av7uapjZGxNEn7boxzy5kMoG21nAuUrKN2
         ZMDy8LIl49zkBh5Eo1lWqmVE3l+QQr3fx5QkyYg6r6we8qfGaitUVbxNABs293Q6jMZN
         Kp1F6jcfQENRxYegl/7D+k+/I3h69EGgr+Asez8EvPLT2F8Aq4b8HY+6RVBO2Of7MobY
         Ywg47K7ncw7N1dVkzKQanrQaATvt18WHyN+Na/LfB5yom4ByZZOXmXiYrXae0ZAgqjQP
         +hBNBFqP60iCo0v0zc8tMVvLenayCpXI2I9JUSyboEu5qqWrkLuP0n9Y1WcFoAH4BDT/
         oxQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1S8nGIaFr164IZyCzMuY2CGq6MFQthAe12naxPRTeDY=;
        fh=zYRRhx2WsqG+F5Yt5rX21fKRu6fZ09LnMIrSfHa5fUQ=;
        b=VubTxyz9CBbHkWGszcnj/i5C/tYELR6s3k6mAfEIfcBIih9j94hiHJIiEFTE7F+9cS
         aOUmzJetBu5HA/VNgcVijbmfxkz0l4qcP4MQqQ0vEODMHWc5Uwf23oifQqbQCWi7+7f7
         luNdxEH+wFMQtgzvLoR4CTPwplvqPe3+FYxp28fPED6smgbBJDDh1KjoPGae6DiOasv6
         zEXM/1A4Vz2aSBnEKp9hORDVsuTpAmbeC1n6vb0qaPxQ2R58GwM4s38MezFJZIls8naf
         K4u8CEX4n554CjRZojeJeOLP4cMNMD1oh1cj5qlAN9Q2VO1eiQ4EpnHVKd4iVAmmZqZX
         28ow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796956250; x=1797561050; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1S8nGIaFr164IZyCzMuY2CGq6MFQthAe12naxPRTeDY=;
        b=CjQQQK7tplBvYxzutZZTUo6X4tJRzX+LyYyg/441jxXUd8gZy+nByQ/Dgk6UAVDZ6R
         y+/cullmcdp31yauUoK4XCyGfhrifTzJsQmHXsAYvL1BMgxEZSPRCrNJ7jCxopmQBW4v
         rmFjrJJo9w05b4rV315e03RP1fvfHFBmhRefd7zNZU3junGQDa2N39Tz5waH6wjAZOFO
         tYB6qXviHkhQmwpNSIkgv1JUfLE6cTvOmn4M8ghK+edc+oE0PNETbgJj91QSyHiO3xjL
         q0hNbQoijVxJP0V065TV3MCYrZzJFUxYQiflUI+cFYFSAcWjNDN41vxRLKSyFyqF78os
         zscw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956250; x=1797561050;
        h=content-transfer-encoding:content-type:cc:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1S8nGIaFr164IZyCzMuY2CGq6MFQthAe12naxPRTeDY=;
        b=J7BH/gYoDGGTdYQ/u/D5rujyhmV3LvLrIZz21EA8ezqycATlDV6OoLjMH5qpyR+5eA
         weBwNpQYNhLl7slwst+ZmcvjGBItzZ2Ee4NiOvMmNrxctAAr8DhA535jni2hsWv7xNZo
         fv3Q5gsj8izZsxblz61ry3gECLy9DgYKujeTkI4PSgQafpYNzEB9bQL0XqvKYvwZNPej
         GRC6K22SRpHYlcAMdX4EhQWymZxLSO5SrB0EJaXYT+9w75iEe0NI9yiVaWBGM6KIV84n
         Xx3MzpYFzhyMj1FYdUhCX1ltedgTbtXZ0hd26mPVT3cssFUxkT+yO955gX+g8n5nYC/S
         Ru5w==
X-Gm-Message-State: AB4q+uG10CSECMcyDcJj0eOVP5qxniTwwdBZVgkQsnU8daqQn/tc+ILw
	SjwVpMAB/Igu0HD7PJkXVh+1lbdygNmJbaPf7SarZncaIjdAYUvywvMF+Y2BN7zynlCLGyq4EyD
	uZkamM4mI1C63AjhwyVc0R+35n+Maz7eMVzXyrsK1TGF2he8=
X-Gm-Gg: AZFdTZevtA9o89NCe71IsLE1lFe3zZjAt8pmdwW15KWOVqknHrjVXxMYacWf8PsyPG0
	D2KAw7HSRkgp3QYxwQYDfDQt5LKpPpv7Ng3Lq0UA0yRl8G50S48j3hW+VIBvmNhxRDrNJsT6Sf4
	suDQ4cD0gByaDhZKQ/tgDwWKwZgvEUFpw+7uJi6tURKpHejBPDOIRjUkTaOyZdTjklX4pC9VGtU
	W3s3q9xj15fi72K6+N3dTTk8RiIhJZb2rJ/5tuuFzHUqLLE794wt30L9xWiZVzqRulaor5q8D3Y
	LHpRNxDusZiU3f/XDc+BZaMJosQdRLvEA/uzE9ovsD4A0D1w1ak/SEPDfiVVRsfa65oZSY4y+rT
	2N4nvtKUXrDPr9aK0PbejvtNUeT0MtOsXEMwIagIWgyWeDKUwWnFAG/eTAW9dRA1kMSceT+hYhw
	hfrzy1tATS/WUZAZmSgQGw
X-Received: by 2002:a05:6000:45cd:b0:4a7:790c:4a34 with SMTP id
 ffacd0b85a97d-4e33e5a004cmt906980f8f.20.1796956249740; Thu, 10 Dec 2026
 18:30:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203134353.528455-1-poilandgginchi@gmail.com> <axsgfn4H0GmPvFC2@google.com>
In-Reply-To: <axsgfn4H0GmPvFC2@google.com>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Fri, 11 Dec 2026 10:30:37 +0800
X-Gm-Features: Aa3M54rTs5rI5vZjiv-4Efz-_NXnlHwvmJbcosWKZi_YLPL_YyOy5xIAAIjrr2I
Message-ID: <CAGdLfDdeh+6Vy-HzB2_ySmQDWERX_pF2u49LxnOdmJ9mxM_Y+g@mail.gmail.com>
Subject: Re: [PATCH v5] rust_binder: unregister shrinker if binderfs
 initialization fails
Cc: linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Carlos,

Thanks for the review. I'll add the stable Cc in the next revision.

Yes, I saw Greg's reply after I sent v5. Shengqiang Zeng is the pinyin
spelling of my Chinese name, and I'll use it in both the From and
Signed-off-by lines.

Thanks,
Shengqiang Zeng


Carlos Llamas <cmllamas@google.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8811=E6=
=97=A5=E5=91=A8=E4=BA=94 05:58=E5=86=99=E9=81=93=EF=BC=9A
>
> On Thu, Dec 03, 2026 at 09:43:53PM +0800, Shengqiang Zeng wrote:
> > BinderModule::init() registers the Binder shrinker before initializing
> > binderfs. If init_rust_binderfs() fails, the driver returns an error
> > but leaves the shrinker registered and its list_lru allocated.
> >
> > Unregister the shrinker on this error path before destroying its
> > list_lru so that active reclaim callbacks finish before teardown.
> > Return the original binderfs error.
> >
> > Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
>
> I'm not sure what the rules these days are but if you have a Fixes: you
> may want to add the Cc: stable@vger.kernel.org too?
>
> > Reviewed-by: Shuai Liu <847807867@qq.com>
> > Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> > ---
> > Changes in v5:
> > - Use Shengqiang Zeng in From and Signed-off-by, as requested by Greg.
>
> Did you see Greg's:
> https://lore.kernel.org/all/2026120427-suing-railroad-b0d7@gregkh/
>
> > - Alice suggested extending the safety contract on Shrinker::new() or
> >   making unregister() unsafe. I chose the latter: only the caller knows
> >   whether a Binder page range can still use the LRU.
> > - Document the preconditions on unregister() and explain why the
> >   binderfs init failure path satisfies them. This follows
> >   ShrinkablePageRange::fill_zero() in drivers/android/binder/page_range=
.rs,
> >   which also leaves a page-lifetime check to the caller.
> >
> > Review: https://lore.kernel.org/r/CAH5fLgjDuAi6-QQ9q9X20oKZdOPr_j71Ncnz=
pyzmk+dY2jhbxQ@mail.gmail.com/
> > Rust safety documentation: https://docs.kernel.org/rust/coding-guidelin=
es.html
> >
> > Changes in v4:
> > - Resend with git send-email to preserve the diff headers.
> >
> > Changes in v3:
> > - Match the From and Signed-off-by names.
> > - Use Error::from_errno() via the prelude (Alice).
> >
> > Previous revision: build-tested the Rust Binder object on x86_64 at
> > 89a312991dc6 with CONFIG_ANDROID_BINDER_IPC_RUST=3Dy and checked the
> > failure path by source inspection on v7.4-rc5 (fe6ff8d5d675).
> >
> >  drivers/android/binder/page_range.rs       |   20 ++++++++++++++++++++
> >  drivers/android/binder/rust_binder_main.rs |    9 ++++++++-
> >  2 files changed, 28 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/android/binder/page_range.rs b/drivers/android/bin=
der/page_range.rs
> > --- a/drivers/android/binder/page_range.rs
> > +++ b/drivers/android/binder/page_range.rs
> > @@ -103,6 +103,26 @@ impl Shrinker {
> >
> >          Ok(())
> >      }
> > +
> > +    /// Unregister this shrinker and destroy its LRU.
> > +    ///
> > +    /// # Safety
> > +    ///
> > +    /// The shrinker must be registered. The caller must ensure it is
> > +    /// unregistered only once and that no `ShrinkablePageRange` can u=
se it
> > +    /// during or after this call.
> > +    pub(crate) unsafe fn unregister(&'static self) {
> > +        // SAFETY: A successful register initialized list_lru and
> > +        // stored the registered shrinker in inner.
> > +        unsafe {
> > +            let shrinker =3D *self.inner.get();
> > +            if !shrinker.is_null() {
> > +                bindings::shrinker_free(shrinker);
> > +                self.inner.get().write(ptr::null_mut());
> > +            }
> > +            bindings::list_lru_destroy(self.list_lru.get());
> > +        }
> > +    }
> >  }
> >
> >  /// A container that manages a page range in a vma.
> > diff --git a/drivers/android/binder/rust_binder_main.rs b/drivers/andro=
id/binder/rust_binder_main.rs
> > --- a/drivers/android/binder/rust_binder_main.rs
> > +++ b/drivers/android/binder/rust_binder_main.rs
> > @@ -309,7 +309,14 @@ impl kernel::Module for BinderModule {
> >          BINDER_SHRINKER.register(c"android-binder")?;
> >
> >          // SAFETY: The module is being loaded, so we can initialize bi=
nderfs.
> > -        unsafe { kernel::error::to_result(binderfs::init_rust_binderfs=
())? };
> > +        let ret =3D unsafe { binderfs::init_rust_binderfs() };
> > +        if ret !=3D 0 {
> > +            // SAFETY: We registered the shrinker above. Binderfs regi=
stration
> > +            // did not succeed, so no Binder device was exposed and no=
 page range
> > +            // can use the shrinker.
> > +            unsafe { BINDER_SHRINKER.unregister() };
> > +            return Err(Error::from_errno(ret));
> > +        }
> >
> >          Ok(Self { _netlink: netlink })
> >      }
> >
> > base-commit: 89a312991dc6e638a36adc43ccb91dbc25504c04
> > --
> > Shengqiang Zeng
>
> The change itself LGTM so:
>
> Reviewed-by: Carlos Llamas <cmllamas@google.com>
