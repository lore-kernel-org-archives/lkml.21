Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796855286;
	b=rK/Qn9xc7dlHNCRJLVbtXiQ6/fEVaiVgDp18fcYdKvr9PyDsP9xnj6VgJFNIxChZh6tP
	 Pjj16xcGpio8ZGOZls/xXWD7vy+HnqpeBIz/dwI8UjRyRYzxLyzo8lw5ukHmmqTtaZLsy
	 b5a68oDrI95/KBKEELi9QGmUH90/xiL5lq7IxTa78zH2JZNxHSSK3FUj7ZZ9lNHrCbMUM
	 lJht2VKIUeklY6dMM4sg7SBzm32sljYzF1llwyWzrM8Sgcz285NGwxXPooCqCwJx0a7Bb
	 r7dlVd22YMmCpBbTp0+m/qQ3og7hSUDl0ZPMK8Sd120EXZwWZxnVC2Q2YKGIB2/LXfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xTURENN6bBo7BqCByyE2lrASvmBmZESZgklQhherTjY=;
	b=vsKCuuta1UxZ1LPL5Kp5SqdzJYhM/yZZu7WZiPLFIm3OSxL3ICinyKGM+Fax5eleLeE3
	 gLy1eGOlo7F9OPm/r+4GVm4JpFJ4CYa1VU7Fz7Zt6j81ufdidStwyizqCgPqW5s9jZo+/
	 TD2Ux2lHW02holBBPEiHgWwJYppmTk/IyY+jDC7AJj/HNk+iFMO3yyxW7E/CfC4BXtFCy
	 oNZMvcZ5Aw14/rsoHoS/7KZ08Iz3k4RL23qho+RX+IVtAz/oBPLQu6HVlg4rjljDXt5wr
	 CbgtWh8YQrSVpzptUOjZ2UQnRiSVgNbYsfXSGI4eVigPyVKgbw6kngDm/WcEwZc2X1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4yGdHT+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAC7606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AAC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4yGdHT+
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-571eb508e5bso148725b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:28:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796855284; cv=none;
        d=google.com; s=arc-20260327;
        b=caRpVJ6sNugiX9E+p72PTOdelAbwPMAd5EV+Pcq0YzBUJag1LI29y2hY8Rk6ijZBII
         tHM8CIryrsqto6Y8OScC/mXmWApXpUMv5lAYPibO9I5i5oPCeaKa5uNCBtlIebH4nj+r
         5umMFtYQRv14uyxGJKyMoPjrOAy68FAVJsED/IP3nRxW65aY+H6nwiixN7aA9bWPI2Zg
         ihdLYGW9yzvlpFIuFpuag4twUWZ7zypWxwaPN44YOkMWf/Dd8jbkDg4vTFomT58RtP4j
         HHmWtdwU1evaEDoLDMumXJdkZS63vCZvFuVuugznHRWmPDVo05tJClPw6HIj+/Zta4hd
         LT6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xTURENN6bBo7BqCByyE2lrASvmBmZESZgklQhherTjY=;
        fh=CfaLb45S0b/RqbCO3qHPJGr4WH1EHNNy/Q++eQpQykk=;
        b=RAXISdbTp0bsm9qMPCmFW0smCV0OY+v3TpvDlsNT5sxPcFdKBVmAPwbNw6dXYD4Rde
         Ysl5B5mUV9D0eh9lxNt3qQ7mMGeP2HugdDbK0I5ohEE6rePufGgPTEklgInbqR1vpzUo
         Y392Q/Ou7dAoeB6OuNkhpVCmb3DjmAdNsAKX65pNQfl+6VF5fY3mQ/zZJdfgNNPY7g0z
         nV6CjPjw/su/0AjBjyeiBNuT9eNb5qW6nIP0W56tKXk29nYZzqDt8Y81TEmjf6wufShc
         OmzoKwSUwunX/NvIOn//MTMvqMSGS7qMlqnuh/ODmsNXD6AEIXUX7Kk36dd4xGtjjr1g
         v3mQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855284; x=1797460084; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xTURENN6bBo7BqCByyE2lrASvmBmZESZgklQhherTjY=;
        b=Z4yGdHT+SgQU0/Npa1ODPkZoc0R07rtsBcyuYDZRC+PAdXAeAjGw0CdfDfFW1t5lkC
         uNiir6qeYKfsmsavDXUjyqJm8Ym0AcZSZNiCpdIlHrM/VOXNBnwshmviWa7eWaoh9e3S
         oydFZw0LrpUP8jw5OEOKcvYDY0ZYZ4/etWmtYSwmGkpE4ejXrWNi88MHYCbwsYsIX77v
         80O7TNY4akxrymY8V22qHGRJcUR7edwzA4D42mzpzwqosjt8LGD/57VWoRFiCPKlVNpB
         Hv2yoOX1OaskRtC3eiYE+Arg/we2XzHPlNoQqProiCg7yGD/CMrj8teKlvFa6o2mZ1OK
         /eDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855284; x=1797460084;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xTURENN6bBo7BqCByyE2lrASvmBmZESZgklQhherTjY=;
        b=VtDIcxx9xLCB40P2uy7uDVdzCTZTLLDA/1YrFqzyE2y2ATEJd2KPgspi7W5SFNA0JX
         GT7IVeI4fwWUp1RVOI/VysTiSe5LSBkNP/pATreib6z7RdwQDn+GItqXl2K2MB6QuVIN
         mL83B4jtNAGTTxpTcAOQxtGNSrjoNjPSPqRXtYdrujSoEX7a+Pp4ps9YVW8qu4XbxxuJ
         r/KfL81Nk9g+We8DG49ExaYjZ2fd3eCCOZAjFXXaeeYS3PHQiCtZAoPotMZjzfS0xXiM
         JIn+5NGQTV2t7b3yaYK8Ve3nru9KacpgPrpjoussF2lH+n+L8j4ue9GK15CcefqQPQTA
         ZCXA==
X-Forwarded-Encrypted: i=1; AL+hErFqx/ZIHKoDQYz+cM5+VOCKRZF4xEIPv7HyevrlkDeqxPxrCifGnroE4YpgeAROXdKmMYA5HYgJsB29aOM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DYY1vpFQlsehO8/BWnW+v57Atzhge/zMrrq+ZoFct1X1Nexeh
	QH5wPyzfhC7m1g7HIjL0vLcyAkrps7UofvBBxVD1TD197/wRDembnmFm8GTq4MUc3KTp+I5SRxH
	TjoBwz8yjJHD5VMqtxO8DeM626IUgL9U=
X-Gm-Gg: AZFdTZfJPLPD5/lCnnWQCLAl9Gs2h0DdnNkzEtC8pvB7f6b408Jkf1Tcv06Ebqeypc6
	eD84iv7dpuHqf8RDX8enBBrXgWog1uVnnrU43I3AdZQdM8mkayZFnmAsEmsV4vw7wPrXTSc2eCu
	oxsIMpIV1GdiZKEhvNpjkj4dSXgRCAOZYbYD/i77BBD8NzQUHDQ+XKFKcPVWdsEbBygCdLUPhd5
	4QXtBq9DsrboR7f50O262boy3UP8u1GlbvaBUcN6xpLr9A4fuQJdXEYChg79eIVibj+mkyj3HR3
	JNZJp+ge/3eTDhgPQlBfs0pQf39p9cbb5Avof7kzFcRTt7Qj7mZxglHfJzu/me2L7ZPewXXNjlX
	A0ehHsk57x9M+y9rI+wZfEeQRSWz4MVsIQdypHy99LxY5QI3eHO6dFl43e/rFoHYstLdS+7gei+
	xiNASSM0U26OprqbOiR2PJyaSSUyFsyR9NUBohhX6QdCx5lbk+0fxbfL/lRnU=
X-Received: by 2002:a05:6820:858a:20b0:71a:ee8a:5d26 with SMTP id
 006d021491bc7-71c2a7cee3fmr3692906eaf.0.1796855284462; Wed, 09 Dec 2026
 14:28:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com> <ea8cdb14-21f7-4379-9ca1-620e4b946b18@damsy.net>
In-Reply-To: <ea8cdb14-21f7-4379-9ca1-620e4b946b18@damsy.net>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Wed, 9 Dec 2026 17:27:52 -0500
X-Gm-Features: Aa3M54qbdW_p3JMc3daJZ4_890W_QtrXtxL6DXgsbL7H-jJtPV6CYpfVA7kReIQ
Message-ID: <CADnq5_NKY7jqVKQCPJgFbko-pguV0yfPqHWH9JJ10Ss9EZHaPA@mail.gmail.com>
Subject: Re: [PATCH 0/3] drm/amdgpu: devcoredump and reset fixes
To: Pierre-Eric Pelloux-Prayer <pierre-eric@damsy.net>
Cc: Matt Turner <mattst88@gmail.com>, Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, Le Ma <le.ma@amd.com>, 
	Lijo Lazar <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	Gregoire Pean <gpean@netflix.com>, Jatin Kataria <jkataria@netflix.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks!  I've applied patch 2, but please double check the sashiko
comments on patches 1 and 3.

Alex

On Wed, Dec 9, 2026 at 6:32=E2=80=AFAM Pierre-Eric Pelloux-Prayer
<pierre-eric@damsy.net> wrote:
>
> Hi,
>
> Le 02/12/2026 =C3=A0 23:34, Matt Turner a =C3=A9crit :
> > Three small fixes found while working on the amdgpu devcoredump.
> >
> > Patch 1 fixes reading the IB contents into the devcoredump: a NULL
> > dereference for PRT mappings and purged BOs, a wrong offset for
> > mappings that don't start at the beginning of their BO, no bounds
> > check of the IB against its mapping, and clobbering abo->kmap.
> >
> > Patch 2 clears the JPEG and VCN1 IP dump pointers after freeing them,
> > as the other VCN versions already do.
> >
> > Patch 3 skips the MES legacy queue unmap during a GPU reset, as the
> > KIQ path already does, so a hung MES doesn't add about 2.1 seconds per
> > queue to recovery.
>
> The series is 'Acked-by: Pierre-Eric Pelloux-Prayer
> <pierre-eric.pelloux-prayer@amd.com'.
>
> Thanks!
>
> Pierre-Eric
>
>
> >
> > Signed-off-by: Matt Turner <mattst88@gmail.com>
> > ---
> > Matt Turner (3):
> >        drm/amdgpu: fix IB content read in the devcoredump
> >        drm/amdgpu: clear stale JPEG and VCN1 IP dump pointers
> >        drm/amdgpu: don't unmap legacy queues through MES during reset
> >
> >   drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 67 +++++++++++++++=
+--------
> >   drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          |  8 +++
> >   drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c         |  1 +
> >   drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c            |  1 +
> >   4 files changed, 56 insertions(+), 21 deletions(-)
> > ---
> > base-commit: a69db917063c539fa09325ea22f3ff7b0626b478
> > change-id: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2
> >
> > Best regards,
> > --
> > Matt Turner <mattst88@gmail.com>
>
