Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796326627;
	b=jEr36nWgWupLNnI/hdniDqiN8w1ZQNOoBwvS8SHUIgXi3O4/S1pOD5faX/YSS/9WqKv1
	 0DijgROZqHx1bhqmoq+SszyDFFOExfdlK0pe1MJ5fke5ATSUQl4UE0bsJPINr2x6ih4sy
	 nmnXmA6V62m7ojYzRRaPwqeGb+MF0iHlFbfFSrB7vYF/1MAL7b5zdzWrAItG+SDN90yMx
	 mmFM8Ve3tV+4erFU5Mp9IcJ4689Is2JlYql1OgnTZC0jNnNQGknlwVM5Z5hbWTJJbQmsr
	 /q/b43+NyxktSte9XnUBguSRgFquRc8OEgUKm0sLT41FO/HUllTCxig5BA3/C7A7gYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TQRXLUQQ7EDo1aaQxHOsWlUZXfqQ3okUceMpccUTbiQ=;
	b=h+R92RGlzEBakSx/rV3Zkv8s8Jk5TZnI10Ix5+wBRPVjavh9yvjBS+8Um8GX2Ieqgk3D
	 5ClP5AHbeLVJnQUPWYegCb4B5kPn9FBLOTKYCQB/yz43zhftq3HQ7koSHuknZ5iIFOqUq
	 WMuaUzTZGuJWxSMe+yXy3z/+YfPLsXo2J5fVuuQCaJlofxWFdemhnT/JxECiFsbR+1WRl
	 fgpd7hTMEOtvURtx7fM5M5952uvLpsd0WIsM+KzqPle8UxJH3f/FoDhckrsmMdkXr0yOP
	 ejJW3rdbEdnBEoEcrEu9Vid/b7col3W+ZYbLuQpdBkCsCKmTaUY7mQzBB09+NKaTyvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQ1Gclym;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B34660A3808
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B34660A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQ1Gclym
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db5e13b0cso176919d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:37:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796326626; cv=none;
        d=google.com; s=arc-20260327;
        b=BvQCh1mrp3tUy6yZumkgH3RIlX/aplwXdMZbQ1gySvnAfIHcAhaUelqCNfO5f9OLat
         qK7rkOi54xr/dXZjgqOd907Ln2WCBjRVlme3uQRG0B7sN+ynrUe/dwJv17d5IbddtMjG
         Gb7UUPBj/7Jp1iMeEORavARYcvKD9qyMkifCoW4s/rawYE6JjHOkS7hVTvIajbiGDQTn
         WHOO0zsvpCughqkJGAOUNA0QDKNl2r8/MvuEqUGEGzUIQD4KfaFxlgpHdEBwsVhS9W2P
         QPhKBlg1kSMM16DVvw6vFSAWVQ+NLVS6LYXJ5iUkqTk0ru8YBAvr2nH9EQG7ClABAI6p
         8gGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TQRXLUQQ7EDo1aaQxHOsWlUZXfqQ3okUceMpccUTbiQ=;
        fh=wZze+hsOo0qJeNJV4Z75dFMRIa5dqmKx1JSW7P8bgDA=;
        b=iUWs97tMhEBAT8VE/hLWNAwIaefuPSxM09QNshM9Iipd8PAFzWuXk3g1FGC76ayfMZ
         H6f4f4HrrGl0Dz2PGKw3U9mVcYhWOulkP/9LpPa080rS2Cya48BYSyKdcr/ZODb+sjVH
         6B4H+e7mGM1QEg+uxCycs1Vtd2DZeenkTOpzyth8L29jOSDNDlxvQcvijE0bp98VBfYe
         iay9UU3fsa5s2jH/mvVDK9JLnaTawBLEbcYBTf42PC+h0fjMmGgHbu4h9FRyWKdiOmgC
         ZZIuA2FY1JjyptgqkGPEtWAZppIjGfnt2cgdNUYobKGCedu60AAN4VPYUq8reZPAwmZj
         +YVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326626; x=1796931426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TQRXLUQQ7EDo1aaQxHOsWlUZXfqQ3okUceMpccUTbiQ=;
        b=dQ1Gclymu8CdC0i7evRvvave99Z5HWOl7UDW2in7PzbhhimoOg3rC7vO3RP93ySeb4
         xktBwMKEJbCqtrNxpXVUkv01K6N/Y4q4RQ7dEbhBKmtVq8MGx0AFGo1NTUWw+FnTVIZE
         CbXXeaqtpQ8wN+EfNqm5dPci2njVHQjVcSiE5bck+hl41a+342tnw0juIOE2KsiTLikz
         1vrO9w3Lr18C2SwHZc9ocwDLY9MhMC82Pa5egfH/J9JWI7VpCKCSDF4ZN80pShSfe4R6
         6sEzhrz3XwtC0h2qv5gN2L3J3LeXWaW/8XnFFACtk3v1au1newARU+aHQQF4YHTg+HBV
         3NSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326626; x=1796931426;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TQRXLUQQ7EDo1aaQxHOsWlUZXfqQ3okUceMpccUTbiQ=;
        b=KbmMHpd6YZlVyVnTUpYLrH5tnQT3UKG4fw4PxTbSFuBg7G+dbtB60AJ4sm6WSRYHl+
         PKfbjMszgmWK24FVAiT388fHOz8LcPI72RCkjhxwjjj5nGdx9e5T3AR7LCpT5OvVPU7v
         fzSSBxA3iJpXF4WiGP675li+E+Bu4sZWFKRmPbQk0e0BOPcscdfNc/Skp2/eZfZoaVCl
         nZ3W4Il2O1fIS6lTV1pRAOrDF9EfaqHESIzxQTihGfsg/HnEvgEuliYLbFbA2AzoRoEo
         JToHEEonHNjoDO/F1iuBzm6ZS0DC+Xd7wBdzATmv2S7uDX380pg6KOJgkYk5ylM+wJDh
         6cxw==
X-Forwarded-Encrypted: i=1; AL+hErHxXg/SLawoG9cNOXbxlU/b+JbMirGa0n2qRsxArdYYRv4hNjHwyCeQiRL0CEcdP06M5diR0vtBRi983Z4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5pXGbZHbR6Qvjq3dC8I9Id4g3hkZKySLOo2ZeEK6B+ViWSSxp
	YTripMQ3uFDRrqKP3wSer+rk76vOc/kEpKfFQQfZLi+Gf+4X1igJZgBQ55LnAY9jYEYCa55Y60V
	buICbIlM+D15H9hrnoaCtudPUW9zyeAA=
X-Gm-Gg: AZFdTZdylRtMvc/+waXpgmImMKr6bhiUd/zvXnpXdYsZ6PnYcrYJz5vD4+RxElA3Mvy
	ClkvaBrEm21F+mf5hbO1nEwcalSt9lLz4DzIEhMttGQhtWlQumD9+AfJXtwFE3+FEt7uVvrlphb
	td8MoBo9DbiQOeTpjnibQ6b203OjFn1GLtwF8ti89phaTM+F//iHhG0vOYp02vTFzVukui36Pnp
	pjXydIMvb4aYBlHSTFdxp4z1jNZnAkwiLVRdh8IDO1HpE5vphIkfqEBp/hnFYZ0MoTDy9PrzNiH
	wjE6e88lpmN4jHP+3DHuc4m/oncghXXuY3AjZLZCJ7kXuRN+/gIA8GGYSH6+NdxNQpV/Ii7USpf
	VdrYI8nr+bFutfiF3fXFn0BKJ5npHrbghq6jvu/YTg07ejgMVJ6usxssTCrq0zhiH2s/i
X-Received: by 2002:a05:690e:1905:b0:67b:e67a:da38 with SMTP id
 956f58d0204a3-67df4423620mr19431198d50.21.1796326626475; Thu, 03 Dec 2026
 11:37:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-max17135-v1-0-beae6b70d575@gmail.com>
 <20261202-max17135-v1-2-beae6b70d575@gmail.com> <sashiko-outbox-246267@kernel.org>
In-Reply-To: <sashiko-outbox-246267@kernel.org>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Thu, 3 Dec 2026 20:36:55 +0100
X-Gm-Features: Aa3M54r-Y7QzU7faXA2Vt6gLfdoKfBNtyLjIQd_bJS5YKnTjHEd6dm5TkrnVfaw
Message-ID: <CALcvxfELVjWeUDeCL0mWQCAwb652nYf5GAwSQtsGZCXnubC_=Q@mail.gmail.com>
Subject: Re: [PATCH 2/3] regulator: Add Maxim MAX17135 driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, Mark Brown <broonie@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:54=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> Can constraint clamping during devm_regulator_register() prematurely mark
> ddata->vcom_programmed true when the device tree defines a voltage range
> (min < max)?

I have a fix ready for this and will include it in v2, together with any
other feedback. The driver then reads DVR once in probe, before the VCOM
regulator is registered, and remembers whether the chip is calibrated. A
voltage that the core applies during registration no longer sets
vcom_programmed, so an uncalibrated chip keeps VCOM off until a consumer
sets a voltage.

Warm regards,

Michiel
