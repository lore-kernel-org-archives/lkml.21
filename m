Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796960844;
	b=hcm9w+93n7jSvoYusSFngGKRy1J5ouYwd8hpWmBLIYZ1L2OdKejAsIPxrYEWrO8sgEG4
	 5lZ5mLqzPlL5PLv6Rpit+Sy9I0HGArewPg1GAO6p9QXf1n8dxG0fT7uGeDyelXIZkiuay
	 nHokP981/7j7lVPEaWeST/S9gqKLzbGyybqfzs/q81dhz3WCfP1r740ZDrxgMNbTG5BHI
	 C7g6/kSgKKce5ySttPJE0LD+eHRwWR0PuUY4+875md3hwAk0R+HdpsS4lgI8RegwfTnyU
	 teE+Npat7YNdqC5TshrVqKuEYB+P6lVETMp9pupRZZ34dMFZyPuNZ7jIf6W8rT3FXxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
	b=atxWQoDAHkXNKd0RRc8+YlNZyNCxJVD3fEDmGB0OX0pQP9yv3romnjbR1Lyn+yTadL0r
	 rAYA5snTejI3mId9Sy8iZKKtIVIpKPAfsybRL0EOwiZ63wRx4rD4TEiVNFYsWJhSh4cfO
	 UgIAizBT+Pf4pzRL4yXGByYXUyEdO8SnaRrdVPBra27ezl9IjryE/z0VzbCATKl1+gd/2
	 yWL2B40lqmnZwVh0mFk6kLMFirRjNXL0iAcN8Yvb/QVIlNQMe8/hYDLNDJ1EvUS+4yxTp
	 Wrpm9YzctNPRDyt+lVvG/Hx3VR/fZZS2k4uq4QGPay9D5ywhBlhbcvQd3ZV2CklAisg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dwyJJUhM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3AE606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A3AE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dwyJJUhM
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8479f46ecd8so293693a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:47:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796960842; cv=none;
        d=google.com; s=arc-20260327;
        b=q+/f5CxtcEPkPR4NL/ivJY5noRVarG2sNRMk9jhgM4CS0PV+o7KpPiWrbQq5/3Gh1r
         2l762vJiTMPQhaEgDOA13gGI6vUiJII83jCn4Uh0WmHpxNGu0Xwmapwzh6n2lJBrSCwg
         vu8hNJFj8FbSRlNH9cSWdWjC3KCjs4PS6pTfDylx2edzZu/D/1gXFcItxISVt/wtPfAX
         d/jqRzV6QJN+c+ckB/f3572K032JG7Tp4G3tW6e75Y5qPQae0r1L5YLVqrgYitwWfOZk
         9Ku0wnCXEAfyqiFu2GlfbkJ/hP6f4Tb2Fwsaog3Rdf0QRWaLi7b5E4/uEjJ7KXMyrpU+
         Inzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
        fh=CE5Q/DlOh+hnWyR7PC+bkGxT9fWIs+OU2R1FDc5lv18=;
        b=jNHr7kWMJBQHw8YRDubi7cvVRQ4d6rLFVuiEjiFGqY8Jzcphp/QNKZeCkHhSvbuMgL
         d0Sr+Cdjtf3qDT4wGx9bhvHIVmxNH+k7UZZKz82mAmwjJwxX0RaIVMr0DxGWD7FDUhCp
         evFfybKaEMFhRy+BX3HzF4Cf2LyW51D3rQGNEwUE1XWs1iaiN2Hi8wfAJ2cnvPjVOsT/
         VxpPgq/UISiRvQLNKIwVdYuxp+Fg5tZ5Vx6p74eo0OrRlxuo+FmgbxZyTRlfwhy0gpKs
         QEYcFloiyb/SiHS5XrVgBFwoSpvs5KF75vAgPiUu2WYrxYqvTzEo4PASU309GGvS/lHF
         22pQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796960842; x=1797565642; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
        b=dwyJJUhM7JDrQ49EJ1z1tYlni+xAQEX9B0Zq0U8SmRqj10ZC+efHoMfVX+LvooT2Jo
         /YQZCXz0U+KvKnf/C3fv5hccXZmdvMoJqTgkEUPTNlkNm9KGKTPGFYxGeLg6+g4GlsFb
         eD2mwCkdFKDgLSaAmKrpgBRvJwSFR35SQXlFp1nm3Tj945APbOYUOYrhWYxavH0Ho1BD
         xFXd5plXac3+fR74GaHIg3MQYhTRM4evnG3cdxbsypcXc/9c+SnIXvWys12gBUHGQtPw
         2BUEv0YWkZLr5iskbnVjjesM8HgkzfhHJMIcX6ZMEKaCqxgcEfva2I1t47dBqdaLHx9X
         XutA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960842; x=1797565642;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
        b=KkeWBDzCDXdRbtUn1uXsSYxQDEHoGKnllUch9gpd8O+Q0agr713pFZNg6VVGD4L1r4
         3GokPJANoBKOIZeL4opWPjPH5GD0NAArjpWX3USL6263zjr/To1O52eM268REuYguitH
         Hvf94mycDTBdONjOYm5c1p7NzAOEBLddfhJiBDQnU7/wrUUbtJB8vF02g45XiktW3XeZ
         4k31wVfDM5CYM7iXNmtMSVWi9Xt1A8QNji5u5ptfBAHcStdCBUk00kXv1Oyz0JJzNUAO
         m9D8fAIS6D0T1geCgOOrwViyuxAjESM2SW1R6XuckCtOlBW7AuirfmjSYfz/y7himeNe
         Nlcw==
X-Forwarded-Encrypted: i=1; AL+hErG3QCY0+U2yYK6iZWV/4FEb1l/82ShiYnfinZwtjko1XpwOdEG0rjYQl69q8Rpl8EDhUnrH2tzkr8KxIdo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UOUiQ4vOPTc068vmtCHC0piYwkP85YpLuM1q5BNLkcX6heeu7
	d45r3AoZCif5ro0s75KGl33RJPDwZ3UvKy1pX7zTpwZdWTtCH/tvMClhoYwY10q8ZqkAyVvuHU8
	u+D5Y1KlJidBDKq1MS52bb/qFAGgF0GjM2gKEBXqmkQ==
X-Gm-Gg: AZFdTZdiy3twUYZDHUwK0Op+C2Vape12pZNN3E2WYV6K4l2XWdgj+RO/7qoFPcnjyIX
	z/zSUWJ2TIkZNw49AdU1YFtcopezT/o6UFSVp+/FUDA8/HgJYU+99/YDbuZSmTg2bG/muytGTxl
	46nWPS+4qIPdVvBFZLmlxfTG+EucR44JSAJlLm+cxF/igZBXf6fOwkukn/oiXYG8G17fOuiUNDp
	hV46qHBFKZDU2CATCJkm5hhNMdSXtfoGt7Woe8QpxBAwZK+YAPArb/koOCksRmT5FZDxiAvkkJI
	wEwtdswlXWZpADTpWpn2uklXXXtzX68QCkUYM6eYdrouVV1KeQEqHCIsxgGXFHI5sxM593P+qAl
	Qiq+dMEOO4zX1xVytwfQ6H5PTmqbIsYm+i1dBREnl
X-Received: by 2002:a05:6830:4494:b0:862:b109:249d with SMTP id
 46e09a7af769-8645bfb6bd7mr1840939a34.31.1796960842500; Thu, 10 Dec 2026
 19:47:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210055041.60488-1-cuiyunhui@bytedance.com> <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com>
In-Reply-To: <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Fri, 11 Dec 2026 11:46:54 +0800
X-Gm-Features: Aa3M54oShJK7GkFt3390MS2Er52VUkgPdCWp7mZ9vUMyTiS-asgC-JEMC959QNg
Message-ID: <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] drivers/perf: riscv: Fix crash after PMU
 driver unbind/rebind
To: Yicong Yang <yang.yicong@picoheart.com>
Cc: atish.patra@linux.dev, anup@brainfault.org, will@kernel.org, 
	mark.rutland@arm.com, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, thecharlesjenkins@gmail.com, 
	linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yicong,

On Thu, Dec 10, 2026 at 4:44=E2=80=AFPM Yicong Yang <yang.yicong@picoheart.=
com> wrote:
>
> On 2026/12/10 13:50, Yunhui Cui wrote:
> > After unbinding the riscv-pmu-sbi driver and attempting to bind it agai=
n
> > through sysfs, a subsequent perf_event_open() dereferences NULL in
> > pmu_sbi_ctr_get_width().
> >
> > The built-in driver initializes a single PMU at boot and has no remove
> > callback. Unbinding therefore leaves the original PMU registered.
> > Rebinding fails with -EEXIST, and the probe failure path frees and clea=
rs
> > the global pmu_ctr_list still used by the original PMU.
> >
> > CPU PMU drivers generally do not need manual binding or unbinding. Set
> > suppress_bind_attrs to disable these sysfs interfaces.
> >
> > Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU=
 extension")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> > ---
> >  drivers/perf/riscv_pmu_sbi.c | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > --- a/drivers/perf/riscv_pmu_sbi.c
> > +++ b/drivers/perf/riscv_pmu_sbi.c
> > @@ -1587,6 +1587,7 @@
> >       .probe          =3D pmu_sbi_device_probe,
> >       .driver         =3D {
> >               .name   =3D RISCV_PMU_SBI_PDEV_NAME,
> > +             .suppress_bind_attrs =3D true,
>
> reason for not fixing the legacy driver as well? the
> issue also exists there.

In my opinion, the legacy driver may be cleaned up separately later.

Thanks,
Yunhui

>
> thanks.
