Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795958064;
	b=cr4Mg7wCxT5nG/Ajsa1Plt/X2BhVRv+itzHlDAvhu+/cDRN4PUffqSElFL/G67M5nsO6
	 Mg0jcoU/Dhn3OZcO0hn6spCY9yFAHPxCznumPsUSsgD9GKPDptiCF0w5XI1amXVgxBLoh
	 FHjmBqTeodFZHYY5Ya7XmlQWX+B/Xi2ZaNck8BB8gOdlsvTIQi944rBS6rSgx9aes69Ef
	 5Z2AlO7FhQSOfUFobgVPetVQHoD0I59tn+y7hgWMnAdsRuoPfKXG7Gaqa4aYuelYnkuvH
	 DdRUkkW5nu0IHH//g/RSBMhypzqub6wbQbRlDZ0mWgsb5MX7roLNhlHb3V3WFGKDVuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CdiQnlyqAma/phJCfJ9em09nT3rBueoV5mCizmYUSnA=;
	b=0dcCX5vWltuK1vvcummz0NcRXXLIO1TYT8zSICJA90MEymRNoOT0TUkSFlDunpsUngPo
	 IB31tqy3bUesnhtainLYJnXDXw1c/iCtcz0UzAwoM34214k1/A6n0CzuPtIccQmbZ9WLZ
	 J4zlvf9nV9bJn3WRBt9MBl4hjLfRe8twsq/XJKm7d64WhXUrCtTJ4tft7605hFk/0Fb7E
	 Ku80PPrKHk/ppG25JtX1zJAAOJGdCmlvVrEdePCK79Svqb4F9zaDgn3nLy3aV2TsQrutz
	 fpgYq0qdWoyT3OYfXyBu/XLN3KQavHQ0KH8Y30d9ZOhg9rhnzJ4YZnfaAcPa+psOAMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0Kl6T3u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACC6606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACC6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0Kl6T3u
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8451a619da7so5832612a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:14:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795958063; cv=none;
        d=google.com; s=arc-20260327;
        b=Wl74zpImyoiwLJxMrNWNMsJ13W56AwJ1uBEUPXAcg7UJSauC2WpEV/YOmZOVG7Y4y7
         dqSHob7L0ofxMUYyL+9qVG+tkdW2LlVJ82JJjVGOJ6Jt9wpcb7dqxwoWQN12thzii/11
         2GStqTKh8VQVijzhm19wlCLVm2Ac364zDMTn801sqVHt8sHzmwLz2Ibdtq6Q3ECAxeVA
         xEPpXA13lrgEN1pcxbUak9FfU1Uq6oXUDPoDeR3mIfC4obnGDAJu/BWQjO2q+wwqOUx+
         aGtKug1QQxzVz17MoyJAEpJ4bZRxvhHRtDt/9V9K4u38I2ajMy5r75lpEfTK7ivqNsed
         dZ8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CdiQnlyqAma/phJCfJ9em09nT3rBueoV5mCizmYUSnA=;
        fh=uYvVLjRgfjdsY8pbfJrOm7OjLKxahAq/BMep2AqAH84=;
        b=OBVHmq19cO4Tu/H3s1+bJCTn82UOgmD1ZvlFI/gLxddsvtIJ1fUC5UvEXcu2DeAJCE
         m9ax5NXy9pF8n5t0wyz3azFDUDe06oRCWNAwk34HZl+sHqqebkEZvD+mi9o3GE8wC6rt
         xfi29nmS2IH7dnJXXjGyb7XvIerw4fKpafVmhBOUSb0pmhFJ38oNDAuxpQLE6bUj0xvZ
         uwtmlR27xKDM4gqfK2XNIXvZHqG1YC6uv4qNBtXprzsGCx+Zyy4ocBkuQnwej3HEN1JJ
         jtnkodxrBgD6MohdHBR7ijUJWDUC+gT7P0kXCzbIuKn/mA5M58kc81J5iqIhFPy4Pmxs
         R4uA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795958063; x=1796562863; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CdiQnlyqAma/phJCfJ9em09nT3rBueoV5mCizmYUSnA=;
        b=X0Kl6T3uoBqdW/fL1ZBWMev4bXKdz2S0iKdevDE8HJ+tkqu3NPZCznzpf7jrIu7J3E
         7nVJhBYUPToxPSBEkywRlzDioPwoG5ASE/mr8WgTs8AsCErt1OE3gWV+Ei8EVjP3xV6N
         il+ahiuQMr68r+P/Gi8Lo2MGFTeINFC1k1UL+as5vD970yi2bt11LCCOf+W6YxiRwKU2
         FTtV8s6kQmZSIq/x1B7+J01DXzJM6qepUiRQHz2QWpWKDM6c8c8QrzOva20U9zKOXgZf
         XZr6E1Dhs9sEZXjU5k9lVSLkKwTMxCwnyZzyeHYfy5yv2rCNsQagc4vhh4VzPfiAYRjD
         bqdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795958063; x=1796562863;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CdiQnlyqAma/phJCfJ9em09nT3rBueoV5mCizmYUSnA=;
        b=tNDvVgtBBMLcLSApj8MeOtSmjvKIe+mkw3TImxHyePaEhDxBfLp7Nt3+1XGi2gRQpJ
         BEzjzqZDIwWuvZ5YMVQXCs6Tt23AKNG+/CVDRdCBn4VOykc1w8qVtvpFdRcVGVe3GR2W
         mzFv8Vjdji4OYi/TC7OjacIG2jCnUljsoHi/lKVZlk8CBoAujReuHy3be1aOQ2gFZRYT
         Alwl5NeaA07TefbZPZi8Y2TjXNwiR2t4maJDLxNy0ZHS0DfnNkQmD8//SBBh/c+RimIg
         UB9f45eGLG2TOnDQXa12WOyF/ZLliS+H4BZX8ffe5RQBLb+lRry4aZwUAWTQ/oh5XQDP
         c5eQ==
X-Forwarded-Encrypted: i=1; AL+hErFBRgHO4WN9+EnLWJzxZe0LANwp+ZHyIB3QDOkOCN58Ayim1t+M8eVIrU7YensTSBo9Ud/z3dSD4m0r2P8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JOt2h05SgXogSS9CsdMVlARLozXNVaX3BRJ2G8MoBzXex3cOl
	mcFAK//1AlQMno/BOIMfhUFGaspHWjExZl4fGgEpo2RAlSE3ac/2Y1bhzp12jSWDiZCMhMm/RTO
	kK0i815dIAZKkrVhk2VstJKAUF7vBsq8=
X-Gm-Gg: AZFdTZe5PmHiQKcBNdNaVT1lvhZkHu3uBeeO6I1OvBdM0h53hvPSUzYJToHHUPxEC/7
	T02UJ+1/bHjAcRdQTxohe7GmXyQ776ztwMVCFAKth1lc25SDF9yiGjC8D1BGvDLHFSLfFMY6VjK
	5q+1O/UXrWAybG8UOugMHVluowoZIK1NyWFaFIoey0hwHxLiWOiIzl+qOSNDm3sq1cji0fy9yil
	vKNSaCXowgPo7Nxk2cR+rm2D/yMoxeujH5mZjxVDd0SN9/Gxh6udGByFn5wV0did3tcBALN3mf5
	wB/ME2RRiz7WnW095ZIyimenGG+9zBhyyphfegWVBkGeCZhVhvkIB3WoOi283Spoba8/fAOu45M
	yyHRB+6i3RQNHJWSjSV3cBPzlEakNZEQPLhK5tXpnvkOTBxHuNzDtUJSz81c=
X-Received: by 2002:a05:6830:25d0:b0:862:c685:84b9 with SMTP id
 46e09a7af769-863157cd1a0mr29652154a34.10.1795958063661; Sun, 29 Nov 2026
 05:14:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111163819.143147-1-himanshu.bakshi478@gmail.com>
 <CAGLmz9+PdyZbZ4u5UJ+n19nwoYKR4gOgVYMoogZ7CdmNG-=M2Q@mail.gmail.com> <2026112955-revivable-unwelcome-6b95@gregkh>
In-Reply-To: <2026112955-revivable-unwelcome-6b95@gregkh>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Sun, 29 Nov 2026 18:44:10 +0530
X-Gm-Features: Aa3M54plQ3jr7uWCsKmgn0xy3gvCX0kTUILeCOMrRdqDd1RUXKMM4fm7rNuPYcg
Message-ID: <CAGLmz9Lq2xY1vgSN4=-pOC98j-1aDCj3PrKB8c27k3ZBrc259A@mail.gmail.com>
Subject: Re: [PATCH v4] staging: fbtft: remove unused fbtft_init_dbg()
To: Greg KH <gregkh@linuxfoundation.org>
Cc: andy@kernel.org, error27@gmail.com, cenzhang@linux.microsoft.com, 
	dennylin0707@gmail.com, dri-devel@lists.freedesktop.org, 
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Andy Shevchenko <andriy.shevchenko@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

I've rebased the patch on staging-next and resent it as v5 in a
separate discussion.

Thanks and Regards,
Himanshu

On Sun, Nov 29, 2026 at 6:00=E2=80=AFPM Greg KH <gregkh@linuxfoundation.org=
> wrote:
>
> On Sun, Nov 29, 2026 at 12:09:38PM +0530, Himanshu Bakshi wrote:
> > On Wed, Nov 11, 2026 at 10:09=E2=80=AFPM himanshu bakshi
> > <himanshu.bakshi478@gmail.com> wrote:
> > > Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> > > Reviewed-by: Dan Carpenter <error27@gmail.com>
> > > Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> >
> > Hi Andy and Greg,
> >
> > Just a gentle ping on this patch, It received Reviewed-by tags from
> > Andy Shevchenko, Dan Carpenter and Hungyu Lin about 18 days ago, and I
> > wanted to check if anything else is needed from my side before it can
> > applied.
>
> Odd, for some reason this isn't in my queue anymore, thanks for
> checking.  Can you rebase it and resend based on the staging-next
> branch?
>
> thanks,
>
> greg k-h
