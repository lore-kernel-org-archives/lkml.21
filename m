Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796334477;
	b=E9fQCo/hMmzTZNUtOr/ZL3bbsWe4qYyQM/2MgJyuD35GSTXhkYCqYSD1wAxGavPgwZOC
	 +wA8gOP0C4nj3NBpYxrl0PcVJ8NqZcPji8hCofqziGzQcpyF0QIGa+WfWOtuSeMxsRekJ
	 nL7NCgC+VJsm2r53c+xZ0XomU7Ea9iUHNeYP1KM0K4eB1IClySLJ7/wSOdfAa09MacNkM
	 CgbB2Ce9sYe88ulmeS9BTqnMmHSqdcS1Fr3t5oHGAbMI5HD+vjzz2MacY+6cUZjKhYX8H
	 JN/psFAMKIteC/ElO0GeI3lmbFjfPN0wcWNzkmggwECbktoMwx6zACXk9TSG2Yn2v2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AoenQjYZP9Ot+g2DvGhyiVHkAAoh96+wePVq75BxoEk=;
	b=NvM2NYbtD3t9V5+OfVjIVPrcg5Ayx/Qbvl2GkNMle152Q80G64LY/k9kbIfPCz0OJwa/
	 FFWA2a7QqYR071F1sqzjPNeA3ZdtkXktM1R2M4htARfXZx8OYmksxzGeZchoDFBc6jo0S
	 wbtSS3cTtUnKDQ7HSUm48YzF8dYdY49kY+gYqxQIeBk21Ss88enUwMNNn5FAhjlspuS4t
	 oc2IVCwfFdYvtFCiTyLRwbfCaKc0V/oaOiuPr4dkkiZx0KNkySGbZaynceP/WKHLlhYt4
	 mVohi2YNI90T3tFDfCCHNhGz4sCH693bne/3xvh+8cJ6tOKlfsDeID/FQqbf5vH3XUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MDIT8W12;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A6C606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29A6C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MDIT8W12
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so262849866b.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:47:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796334475; cv=none;
        d=google.com; s=arc-20260327;
        b=syuKEmjIsMwwzkmwiqpxUwHDjioP5woxV/rAWsALYLMki883EM5KyGxPmeezqxUJ39
         UzK+CX50djC8cJshrjeiHMemYftmXud4OXhcx26NW4WFoIDaAGmkPLrvkKj19INtJueq
         xIhJSN8jnxBSdG3LDa9WKfSNCS7T9JsEAY8F7QjHAXTNOu97ZnKeah2tH+AtB6NVl6Pa
         ZIjz8LCg5zfke0b7bQPREIP+GEpgqUV2R3JqU3IV1XWg/OH5TC/pwNeeRdiQaaWlXZw7
         ugm1sDbMRVz1C6Ij0R9TQA9GYyZCq9Gy+yDSKAIWix6/Tn6sa1RNJwv1/w1xTCoBU5uK
         gYpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AoenQjYZP9Ot+g2DvGhyiVHkAAoh96+wePVq75BxoEk=;
        fh=4a0zqevgqj+FObrclfek6oQ4O+bR6R55/QRkB45LScw=;
        b=NZ/lL46sIzzT06VIaS0fDAJiTzO8HDKSDIs7ihZSwSgenRA1YlXWY2qt1LrP0HrnGF
         M4rtEEe4kltLxEfLVhhhI61hD2gV2qwqw+NjBhmopupvWN7bhAHvDfeWgUh4+fe3CpYV
         Yl62HE4swSaKutHsrx0EDv8/YFb/33eGm6+gqicaes9QDvoA+wGxL9SIaC9Qn8klsdPZ
         MeRDUbG1RK7FiBLowqcLIowAVDKgugaOWkwqqH8fefapeRjeIs9DWakA76xTN6CIgoeS
         2wdgSjHBbj53Y1oSL8TINilE28dFwVKXPAfpeTYwY/ipZ5CvhmA2SVQS3T5oJbXPkt37
         Vuwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796334475; x=1796939275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AoenQjYZP9Ot+g2DvGhyiVHkAAoh96+wePVq75BxoEk=;
        b=MDIT8W12mA0TGFPCck7QC4eeeEHNl9/yxH+r1jNTzJs+fDsTTkhKH273Ij9atV2Lqq
         SVYa4c0TcYCOt59NYBEpjy+EpYtzhzMFjeoqA4RXB23WIZlMVcMFdOfsAJbWj7dhncd4
         WTtYMQaFAc0mJ1MZwOrJipOHgn293MrI2/5i+52UoZ/AcLEsPa2uJS6kmuwEmAZwWJgt
         A+qI65Jj2dpMM8KN9Qwl+LgkOqSKycrBjCS/H6pvRPiXuGNJwPtet16k6dD18QpFsg9j
         Qf85AywOlkmG/gS6I2pUkj4P439ZrcAGCzIAP5UpA79n/tJ3Oy5UR4WpwOie8/bs8aqS
         375g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334475; x=1796939275;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AoenQjYZP9Ot+g2DvGhyiVHkAAoh96+wePVq75BxoEk=;
        b=OmyrMSpKpQXeyl1sckS+aiYKdXeZaKKo3C9OnwrqXGNVsLL5IzNdLDF/b5AHI0Rplq
         Ad14n1oOrJ3SLYChdrZ2oLOnoXEbqIKX2USg09V/iF3QCccZ0TJBaHl7lmbOroRCAsfz
         bGVMjTB1RlE6AHd3yt7p1tgJUbJfKoQgBcA7mTPYuDczdAs9/cIyL0crMuBeKGj4bqZ9
         xgs17XUCEck6Vxe9Nqh2Yj3CNhsjBA1fs1gPHefH4zfClRuIE0PVNA5/B87h7hgAn8im
         nUEgDMNjHiaCl4o+9BpTSgN/kDskWfVWpw7bUeQPKq6mGnoFq+O27qDZS1h+FCVzSt5j
         MbnQ==
X-Forwarded-Encrypted: i=1; AL+hErGrU19USQHGGR3cKCdV7d9fPUAQmCDCcJSAT4s1ELXHoHCnIrHLQbaTvqvLCpHR979UQRCuNT8wVWtvHvA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OUkSlEuBwFaHwgwP4C5GtREHiH0A89y6Uo3JiHFU10ubiIB3k
	QUU9IQIjqm+GQb9hHJ3qXHuPTR0r2XrYN76rg6W2XqjQHVBDjNHrZgB6hs0XLHuvHMkOl4tnlIH
	iW41aTqW9Tz7H+7kPCk9HAh+FEgF0Imt1PXKLWhsh
X-Gm-Gg: AZFdTZcdkpzSwWoIPTdxHQhKUGDvG4/XafcDsqdNOly2IjNkwLmXyYizJ2ohDx5K9Tk
	3mgUP/UyX1dVGSeUH6ay63Iu3dxv3lcVvLbj/lj45vowCkGmNFubo1UO2FgDS9d83GMxlLhE5DA
	WesExQ4kgQ7bK81g0anCNetni58583P3EHMIgwi1MHHlhNEA1P1ceKohhTS7NEqee/+VY2DxPhY
	p8Vm/2S10LzdISaUtJLA+51LFFeGAOYFf53PPdsfDh1V37Kt2BqucDepu+hpwTEU1bAgwQnysc+
	f4mxpRWFOL3EN4PXkmlAIol7ZIcyu8HhlYNvJt+F4Y0eXdr4Rqj/VtcIcGzWPOoYKEFGj5dPA3L
	jqjMQ1jISllvLb2GpmAHnPBeMnOeSygqlxb6vBBtnZs2clchk1qYb9D1Ji+ltGZbr3UOuWjcBaO
	7m8MG46nv9LFLQoq0BoqcmTSSFclm2Db00aRvVjoGdC9H7TYwctCtTFDhUMrSSA6fxMlGqLSZgY
	lejrXs5Pn+0/+Ov/YdhoDvZL1W/kheKTg==
X-Received: by 2002:a17:907:3e9a:b0:c48:a838:c17e with SMTP id
 a640c23a62f3a-c52490832f1mr282691566b.14.1796334475309; Thu, 03 Dec 2026
 13:47:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203212054.2957430-1-jthoughton@google.com> <axHgyvVdj1H76ShL@seanjc-mac.roam.internal>
In-Reply-To: <axHgyvVdj1H76ShL@seanjc-mac.roam.internal>
From: James Houghton <jthoughton@google.com>
Date: Thu, 3 Dec 2026 16:47:17 -0500
X-Gm-Features: Aa3M54rIxSWJUXk87tlkVc5hTCFT96rx3BVsZjLER7TYt7V-wNN8a4iB8PJAKeA
Message-ID: <CADrL8HUN9tO_3wOnU0hRWEK6nRJq5bCGWOq2digU9zNy8GTm8A@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] KVM: Don't let dirty ring resets pass dirty_index
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Peter Xu <peterx@redhat.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+55eaa971f4924b62c9a5@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:36=E2=80=AFPM Sean Christopherson <seanjc@google.c=
om> wrote:
>
> On Thu, Dec 03, 2026, James Houghton wrote:
> > Fix a userspace-triggerable WARN in kvm_dirty_ring_push() reported by
> > syzbot[1], and tidy up the memory ordering and annotations around the
> > dirty ring indices while in the area.
>
> ...
>
> > v2:
> >  - Rebase onto v7.4-rc5.
> >  - Selftest: clear the bogus RESET flags after verifying that KVM doesn=
't
> >    reset them, so that they can't race with KVM pushing to the entries
> >    while the ring is being reaped[2].
>
> Doh, I was just a hair late in giving an update.  I pushed v1 to kvm-x86/=
generic
> this morning, with a few comment tweaks to try to clarify some of the sub=
tle
> behavior around updating the index.  Can you take a look and make it sure=
 I got
> the fixups right (and didn't break anything else in the process)?
>
>   4be77a92049629483a5ef993d7b76f6a7e914573 KVM: selftests: Verify KVM doe=
sn't reset unused dirty ring entries
>   5510a1d5371805ee0d77876f7f8ae904b792ea33 KVM: Annotate concurrent acces=
ses to dirty ring indices
>   32299d83582a9f7df297dbc1e3dfed30e009f3cd KVM: Use smp_store_release() t=
o mark dirty ring entries as dirtied
>   1a56dadc3c69b8ba654f9b12f3397dc7d451a6f8 KVM: Don't reset dirty ring en=
tries that KVM hasn't pushe

The fix is in there correctly, thanks Sean! Your other changes look
good to me. :) Sorry for the unlucky timing.

> > v1: https://lore.kernel.org/kvm/20261117212913.3634487-1-jthoughton@goo=
gle.com
