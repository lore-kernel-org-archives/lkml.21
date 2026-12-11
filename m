Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796959491;
	b=LGBZfiQoBYXzNpRqq3Kd0R0YCgA0RLanWwlo/YAgctE0VMRTILKKpFcwmrGZA8bjJ1Kx
	 WbeSZGu02GKw5uIjfTa/bw/ei6KuTUm9Ubd6VTTs6OiY7UKEZEhNlyyUfXx91XMMD5vS9
	 ig8oB7VUiMqT63/b/hMXhOQDF/dg2h41bWvoMaEw31eMVQZ2+L/2IArclDoiaXcZmfayz
	 sXTLXC9Br3O7G0a8t7ThDFT+G0q7SHtA3naZncbojbWJrxL+13ebzWZExvFCLhq4a4fxk
	 z5riKnqmgvIS/DovW5ocmpkObGxALqdfwd3c/EG6GclrxjJYOVapxuGRZtUoO8/rmHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RDGM7GFJVGl5cUMVfRL2evgwx1hR7HEl+rFd9/IMJ/U=;
	b=sE0BWTeY5V11UAkQ1DegHpOro5JPdWVMTRAt5JEde/pZC3f8MmjFD/fDdH6G3ClyDPaM
	 eMpSXHO1xvUlw0yRM6NBBPneKFNJaGXA6057f/MtUJb3ZDTEVAlYM3M+tGaCWk8tNqVmy
	 HWMD1HdjAjaCdZMX03MstEa6C25zMNEyls9dFWZJ7hjJYiJWma+lS+EFZZKTN7vG1C2i9
	 /dmwnkvhvD67RNetD6HLjUputZXlHB2Sy4u1FRzjxltOTFae9aCp1M9u/a1XGcLkanvlV
	 6dwoKw/AE71lu3dg6PCbUU6ycnQ7PpRdsErPc88BH1UIdhf2WhwJdqax/ZEPEzvZxdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKCfFOkq;
	arc=fail smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685BF606A691
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 685BF606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKCfFOkq
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-949664ee41cso49354585a.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:24:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796959490; cv=none;
        d=google.com; s=arc-20260327;
        b=V4FuYqBOU/CJc3OHgVhuombo5/OiFUNIkot+hTBIsmWD6vJ8mZJ+1lglqXWIihmYnR
         LtS+Jb87gkPDRYIse+fFJE8GOg/fyxjkVBKU8jJlltdOhbbNtFxfD4OOO21RPpdPmYD0
         Va+8+WW4YkScNRx0cjoGp89hoD6HNIQZR4KMImfqL68RTap3SitXtPj7Tm+PyfJ/PofR
         xfrc9sGD4zI16mF4zTZvuymk9bE9BY9T54RrAUrCVFRe5PpZjCMlsQc5k/maBpw5f/J+
         /BgkvkcZaqz24t9n4+jmrOoFUVrxB5JIEqqnzN0z53ta39q1iuUxVdrVlc5FSTP7+Avo
         9AiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RDGM7GFJVGl5cUMVfRL2evgwx1hR7HEl+rFd9/IMJ/U=;
        fh=63bJWo+fkt4POV1xgAJZXCa8VgQeo7KUC+d0pu/Mapo=;
        b=Vg16twY7qkNq7h1ik0Zmtqqg3yG5vhfCDzgEekQE9jxyluMzPAaiKw+CmR8RWZfmSb
         9T04LRtAB58wQXWI8ZEl9TkIWX4C65tukM/+Vkij02dgecF6obXB9pDBUtmCslHiTGU/
         odldCK4KyLcYmkqZlW2ihh80niWSKlVz7M413wdeOLnGcPyYZKou+tlrutf0hwCVQ7/l
         TgrLMywKQOt8HoHGESsElMhK/53fAPIExNL9VaN3Be0lSJZGe931LGXx+iWPLAQtyFsU
         0urzOBP1zIqJdzIVO53QgWe6ra3ASER6AcGNAiptcH5wpcN/632Ht7DXFyXLG+0rIa8M
         gC6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796959490; x=1797564290; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RDGM7GFJVGl5cUMVfRL2evgwx1hR7HEl+rFd9/IMJ/U=;
        b=DKCfFOkqAx+YgnGeVg0CE558TJOykNSYiK350rsohvMwqxFM1PaLdgf61t25/fxdfp
         EEZGJnrrzs0Vii7tbqLdPK2TYwSsR9pJ1F/LlYj38ToP8GbedKcGUG3BrBdows0tPeGG
         pZQUPX9zH+4WCbuXSrbF8nD/lG+8xeQOSogpqEP49tQhc+sbfmZLb0vbEg2o5v3ujcxS
         lUv+QMaGw34sVoFmYTCYtil1qxbegep8wOdjG7vy9XrAzGsoPNkEBfbEEhPywET1DLhP
         9sDj7VVvgdDe6FBAEd4GvScCxvmf8/GvURI8Pw87xTSfMrnhjL9ciFUfMqgpVJlrL+FI
         62Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796959490; x=1797564290;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RDGM7GFJVGl5cUMVfRL2evgwx1hR7HEl+rFd9/IMJ/U=;
        b=vb5poGNYHYsB7QsEYV5pZZ3GCViwtI/N3jrBzDqXyaVUc5BwKY/gv2HPkGow90joFO
         Jw1Ks+uuNQioJzeqMlfkl0kpukrxQD0oki54iykSpyTYp0cCpk/EPOOczXDhh0rjIBLz
         flUHPyMz91uHLWA5Vn69mE4IPAtXkxdyqK+E5OcKTxn6UGM3ArqEPd0bnObUmGc6RiN1
         2ImyMTHbo+zcmt6ECjY24FjzQWWO4phxGKzNHOeL5EtromPwwWkBkyzn4SGttD6qD0Bs
         Xh1kEXg1Khzf19gqkX7nCikLjeCdEn1VJVSL/Ws3rRKNk+bGdFHYnPgJDHfmfJI+pQCA
         qYHQ==
X-Forwarded-Encrypted: i=1; AL+hErF82vbfUziq5f0CxFHl94AYS+0zATTz/7+ztU3XO+UGRjZ6Ux3agN5Ntf1um+sujMxq/UHirUWQ8bzbHQI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rujQ5vF1vAsbQZ/hEl1/mN7uLVnitfnoy7d+SvqSPdQCiLfkA
	XgRkOk0kzzf9U33/eITl4vUeynfnSvPRSDqJ59JfUqEAN0oKCTeh1o9dyPOUwLLkP6+7Ztk/eHc
	PK+Lnv21WIfhPM3KM3w6KUvNG6uHw7zc=
X-Gm-Gg: AZFdTZebAY6R/AlpwUvr983i6KVYxJT2Djsuy73USx3Gw9NTiOgewwB+xY1nfs3CME4
	vQkXaL2JD0O4Crmq06vqksE4OuzL4qQYM1t/vAsGBgwPvoNrWNmHs896A/5M4Y8PiPSn0bttXx4
	LCHH0dKYis+ZNPgAFLmTwRKr2/poiXZuOXG5vcQKjwJZ0ZCF76NjmrwhyY0DloaH0o3qkGsDIu7
	h62zjB21/4/t4XTGmP4+jJOwf+9s5NTMy5X+zTo9bBxRx6cyy17leoaBGhXI1EgN+jeEar86gLh
	uo9ykA5hsgaKagDFcf0JhACupZYBQUi/U36CzXcJzVTOAphhLbA5rLUEwyNxLrnk/RMVZgJokgP
	tp8ZLdMTjsKMkf+vngINt+8JxoPaA6KuJNKxBK1smvRsOS0WLOa/C07Evng0LyfhEg45iKe6WPD
	Z4nqpYCLvoRMcRa6EOpDOugA==
X-Received: by 2002:a05:620a:4094:b0:949:57b4:387a with SMTP id
 af79cd13be357-94ae6d150d5mr186212085a.36.1796959490257; Thu, 10 Dec 2026
 19:24:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axq3MliwtNjjHPNt@sirena.org.uk> <781e98e3-6e0f-4d2d-b454-cc8f30eb4095@foss.st.com>
 <b160bcb0-0e96-4143-aeb6-3819f9862558@sirena.org.uk> <DNH60F4TZ6TI.3OX2QI54XIKY1@kernel.org>
In-Reply-To: <DNH60F4TZ6TI.3OX2QI54XIKY1@kernel.org>
From: Dave Airlie <airlied@gmail.com>
Date: Fri, 11 Dec 2026 13:24:37 +1000
X-Gm-Features: Aa3M54r7kpPj4OQSJNIUhv6l9LWcB0KjmXACbp7sYDk9CsAEn-qTQe5vGeZrhec
Message-ID: <CAPM=9tykPADTCJCrEDgiSM7xU=4-yyk0TRhCuh6GMtvcyssM8Q@mail.gmail.com>
Subject: Re: linux-next: manual merge of the drm-tip tree with the drm tree
To: Danilo Krummrich <dakr@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, 
	Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, Dave Airlie <airlied@redhat.com>, 
	DRI <dri-devel@lists.freedesktop.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, Pengpeng Hou <hppiscas@163.com>, 
	Alex Deucher <alexander.deucher@amd.com>
Content-Type: text/plain; charset="UTF-8"

Ack for dropping the drm tree in favour of the drm-tip one.

Dave.

On Fri, 11 Dec 2026 at 01:51, Danilo Krummrich <dakr@kernel.org> wrote:
>
> (Cc: Alex)
>
> On Thu Dec 10, 2026 at 3:56 PM CET, Mark Brown wrote:
> > On Thu, Dec 10, 2026 at 03:51:17PM +0100, Raphael Gallais-Pou wrote:
> >> On 12/10/26 15:29, Mark Brown wrote:
> >
> >> > from the drm-tip tree.  This went wose than I'd hoped, I think I might
> >> > merge drm-tip before drm tomorrow, that seems more likely to DTRT.
> >
> >> I'm truly sorry for this trouble.
> >> I don't recall having merge conflict when I push onto drm-misc-fixes earlier
> >> this week, which is odd considering your conflict.
> >
> >> If there anything that I can do to help ?
> >
> > This should all be sorted out by the transition to the drm-tip tree once
> > that's completed I think, it just looks like a typical noisy DRM conflict.
>
> Ok, so this is an interesting one. In your previous reply [1] in the other
> thread you mentioned:
>
>         drm-tip is actually just after drm currently but I expect it'll work out
>         until drm gets dropped.
>
> Considering this, I can reconstruct this conflict.  The actual conflict is
> between drm-fixes and drm.  drm-tip already has a resolution for this.
>
> Now, since you merge drm-tip *after* drm, you already have your own resolution
> of the conflict, and since your resolution and the resolution in drm-tip differ,
> you get this conflict.
>
> If you move drm-tip before drm (or just remove drm; Dave please ACK) you
> shouldn't see any conflict for this at all.
>
> That said, I'm not entirely sure the resolution in drm-tip is correct.
>
> @Alex: To me it looks like Mark's resolution is correct, can you please double
> check the resolution in drm-tip? If I got this right, it should be commit
> dab95b94f727 ("2026y-11m-25d-14h-36m-36s UTC: drm-tip rerere cache update") that
> carries your resolution.
>
> Thanks,
> Danilo
>
> [1] https://lore.kernel.org/dri-devel/2f2a886e-4d28-40ee-aa21-163425a73bb9@sirena.org.uk/
