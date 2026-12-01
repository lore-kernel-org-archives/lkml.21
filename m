Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.161.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796164137;
	b=oA2ggjkNmKri3qzfCD3ibHXQe7hKK2jsrlEWpSG5AuPW4GHiavcrq4tnkb2eZdFiM9ab
	 /EmogMTfAou7fOV3EAnglQ8zZcaCectdNaPE5XT0ZqZX85FxELrsMs35odau6sRU1h/G8
	 t2Jn3yj7YkpfYW4oYp8qOKCIMZyV3SXn5DM31ZuVrcoH8sbF52OAW7UkGfm2iYBckfPmq
	 1OlUm/mpGr4L8zWQuFyo5JOJyms1/IdpxlHlSgRPh/UoCsAayFTO8pLc6QoHLlZFt9WBF
	 g71NDDN3zoAklCexT2zpGGXXpaCQmrtcFH9UoU+jkx5YDCO/GvSYcrNotwztYG9+P2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VB+5tDKngpFyM1eHKinP9Pvq6XyjBt9aNb6Y+9zXD14=;
	b=NIKHeVZ+ESLXxWXt9MvE8S2f7XdGoMa+jKLfbHNGXFjJW69/VBrIlFH50ljr2KD4F2GO
	 xXwIf40+n3dPPXK/lZd6XIf7sfqr3l7GDiM83p4ihfVRs/iuHghPPSpNYq1Oirk1tYFSd
	 AETQik4WBGQatjkVJpiR3WRHqVedVcwo/J1py7vT7NySoQL0iQ4c3UJadBpNxz4N8YN0v
	 s01UqjYc/XIS//vnp3mJQBp9RhtJ/og2tKF83DF1y39V3RLduEDPqg9CUHsMVogUGGaJi
	 LYChdiIRWWYrBh8w5l3e7pd1Fu9tg+16OcD7KiVXScRRN76Ppo2wHGHILNnGSmQaZAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVHuiBmd;
	arc=fail smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73A5606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73A5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVHuiBmd
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso7108618eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:28:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796164136; cv=none;
        d=google.com; s=arc-20260327;
        b=ZXNf5EGpvV+E4TYSvVngp0qdwXKSKUcskWVouvjJkBBla22Vrg3oSzWcVoUWRH4oHq
         p+TCwfpfYYNPprHPO0JJVKZ7rMpT9azkkUKO4iQo7vtBnHtnHND1znHZJLslye1dCr+q
         UZhQuUWeXN556lbp8aVgZdr+qF5a3QjSwNLMZISfbU53l0MBCR2R3lmzGz/F700OxJCl
         siGU4BBSsvNMCZxz1GZFYWO6RWuJjy8ioDiC3Sx5h8MLzrm9x71JsApk9/Rd86zVM0Q0
         3cupSz6SB3snYWcl98akL2YdfirBsLfvh0H2cS+JoGOQE/iWmAYX2gXwR8AnWWm3dk9y
         oBew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VB+5tDKngpFyM1eHKinP9Pvq6XyjBt9aNb6Y+9zXD14=;
        fh=4j5okF4EXTx2zV5UoOXKkCWmMlARq9HjMUwC9Su8P8A=;
        b=biTEe8SQnMTHilBSXtEAdLJggXDRajflwf6sNkXizSL9uVXSuRCbXt6TRS2/DRGZmF
         xj2Ipwib/8E8E8TSCuhGZVaqoBxP5NBQG3Umwjp+Drr8deaPUChQU26FlMyOD5vCmYnu
         NkaUCHUmPymgSD0RCa2934c7O4MEx01iuBl+Mlwc4mMVuRL4Ar/2SmKpqEnMqOhhk7eG
         SDJlJql5kgjNF2V+nGkb9/nStjX5gHuXQbslzvsuWotSqriUL/lUXSonMjetM7LZol8+
         Z6C6HvuVy9t6I3CAFr4sWYiScXo7/iWRFAs/oESfnTLm+0Uxr6q+iVFJ3/8cEBncUlzE
         Kmug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164136; x=1796768936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VB+5tDKngpFyM1eHKinP9Pvq6XyjBt9aNb6Y+9zXD14=;
        b=EVHuiBmd4x/Ne6DWE4FfCHuHtaQmak9e64hvDvC/Uz4kaTAfHd8KaVNO8TZBqxf/Us
         TS1Gmv47lzwBjH2u4/SjAeHQk2HR6q1Oo2XDuj7r41g3jpnXVLw4Id4fcdFr3x/S5lgg
         1LwDtaCZ/pyiJPjetrH9dS95CWcH73gSO2LhxzsLPX9sENAlbIvKrU1oG41CqdzHYm1s
         6StoKWOdhbmNdnIooV+heWMYjiwXfQSJNbnuU7a+nphOBSFys/Zy0igaBMqA738J55PA
         0gIDGwBDupRzSTkHdjcBLTuwEmFuuaOTAeJmTdOw8PauwINT7gOxvUpd1B3RzkiHj+np
         IOkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164136; x=1796768936;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VB+5tDKngpFyM1eHKinP9Pvq6XyjBt9aNb6Y+9zXD14=;
        b=Cm5ypGrsJqpDBq4vjbKN7V4jXvjjVFHL1qtizyTlIpVCIlnu+4rITxmPB6k1vfmnnN
         yy2iVUnHFByhg2xHNUcdIqU7P08FCsI5ZPH6tUB13QuQ/IZRAwyenf8pUGDU/oG83AKa
         /C6YMKdJY1AepgSLK0d5/UI6dM3LVGK4sOaQkF4BsRqM28MHtFk7citcooL6jvXXZmg7
         TYgClrdP6CfcwOGI2mccELs4ozKUcnFfERMwIlyb7W7/83TOiVUnL7LLvONLOXQqtLmo
         gAxqXR2W1JVtCDnvLujCqIjnOOF+whPQU4t1FgYTmCeHYfc3+SZToj3EQHb0lbfX1xxy
         jA7A==
X-Forwarded-Encrypted: i=1; AL+hErG7pr5aF26tBuwgo6QGOok6YcnZ+lWOhYbzAUwQLrqR3r+9YiMYdrKAyUrzOMafBEgzcMUidjAxE2DhCHc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FwaU2TjTzSPOiScBPB5d4NJsVII0HRXCUwc/sp4ptnzLLX+jb
	nZUuZfY/EDrULok/g0gVeTO57aTmlROADpFx0cJ5S3pZoTjzJ59vG+rt8kqYt2p+Sgaw5iFtEtD
	Ua98lER8yVgd2F9oUSf2fWzBGpW+K2y8=
X-Gm-Gg: AZFdTZfmr9vfUWsqGJ0T83S7sr1+KC3qLlmf8iosbpzClzxydFDdP6mhQdlSrArVf2T
	Uu+8Qk0Mak0QFzk881dUtLS78EzAv3VwIqfxbA2tFcXhL+tHsfKxTLe2aq/aObVGF1IpT4WmyUt
	HUt/s2M68flc/44OLs52271VlhL4sVpGCqLUo/1M77u7sWUM+ZtxSxFPqm3vJ8cdhEXvHDEabNP
	iOgRmgEAAPmKZyHROtgjNRbZ27akPXU5AY2CWtchpi0CAkYwmlR8tjhF1C4aYFW+KheESZz7uvl
	J0iTnvK0iI9gtGE039H6SgPiXzSNs8TDs2nwY7z+KlLVvzZ60AKnw3mxpbDooh/wUNt5d5o4YU7
	GS/vdTE2NRi4GIlx5ClY1KsMimxiIGNO7XAOAwaNAp0WPW3hBsvXqiMOdROnmEZbn96NzQs6efV
	lLf3b20JPBUQxOYCRWTG++QEM5ulxLhBBfPfkZ3VsM+QTr
X-Received: by 2002:a05:6820:2ad3:b0:71a:eb63:f390 with SMTP id
 006d021491bc7-71b39504caamr26443326eaf.57.1796164135856; Tue, 01 Dec 2026
 14:28:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261018205711.168291-1-mikhail.v.gavrilov@gmail.com> <877bjdai6n.wl-tiwai@suse.de>
In-Reply-To: <877bjdai6n.wl-tiwai@suse.de>
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
Date: Wed, 2 Dec 2026 03:28:44 +0500
X-Gm-Features: Aa3M54ooDWPjn1wMvrnU0SiyeRvOwTo1dWfmQjfL3RPrGIYZzb3Y3_YRWvKFSUE
Message-ID: <CABXGCsPhMF8PsP0T-p09Ao_eBvMAE9DM2-2ug+XTRF1kcrA-qw@mail.gmail.com>
Subject: Re: [PATCH v10 0/8] the Topping M62's and E2x2 OTG's vendor controls,
 on the component framework
To: Takashi Iwai <tiwai@suse.de>
Cc: jikos@kernel.org, bentiss@kernel.org, tiwai@suse.com, perex@perex.cz, 
	linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 19, 2026 at 7:17=E2=80=AFPM Takashi Iwai <tiwai@suse.de> wrote:
>
> Mikhail, this can't work for upstreaming.  You expanded your series in
> the very last day of the 7.3 quite significantly.  That makes all
> patches mandatory to be reviewed again, and it means that it's not for
> 7.4 but for 7.5 in the next year.
>
> And for 7.5 stuff, now is the worst time for review, as the merge
> window for 7.4 was opened today.  So either have patience for the
> future, or try to fit with the kernel development cycle.
>

Hi Takashi,

A gentle ping on this series for 7.5. v10 still applies to your
for-next without changes.

--=20
Thanks,
Mikhail
