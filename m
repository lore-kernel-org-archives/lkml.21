Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076254;
	b=CISZKMHomI7OroNEOT0Ss7VP7utrr2dj1M8NuSaMXYKPN1roJ1I6CL4cLwIGgyOCqZY5
	 sFf76J7gyjmC0YjS7gBuYdfqsBsDsoBbSbPQkH5WX3G1c4oeVy5ZEqX2GjBcMSTrvWgsX
	 +nWXykXgj59nD3Wx3qBLC3/tvKbio6MGfhSOc/lJ/yIPfPC1Yh8CWw3HY5sVdaUHsBus2
	 fi+gXoV4+F4lX7CGzgQTZJSdxk8PWuA4L1u9aK4Ju/mC4E5ZJ5ucM4BamGNqtilPpPPia
	 pJdIHxDW308+4PtMVGdwcyUbRaNOFt1+S/8JsYCeqhiKga36+7T9TvtkMKOQEJ6afIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LXud998Jn1V1d7I7cGW9Jv9k7OHeW9YnhgdgKMCKK1I=;
	b=H97dXl2OmmtgNgbQBJGE7tJEw8D8kFyeoLwZtrFB++jZ1FCQBTMuMpN2pYbVTRNatXpv
	 zkFiKOY0RmNq1Uj5UlWM8VrX3PV3OMEtN2VfIdezZjO9e6H6+x4OuJnekmRbCDvzvyF+G
	 xifkJowPns2BC6S4yZDl9lX1plipCODBOVQo+HZaSxq3M+bmB89Vxp4n+QpDQXOnsJJf2
	 GkTF6Oy1weRn9qEBI3GmD8yCYDJ+OF6y+36Nxr2wKP3zqLfwl+Ltp4rIeDCluUVyT/sOV
	 JoXXt0lQWRYT555PFbzIjOjpqkVXZEh6OXt3cw6ootwrHJizxVWj6Nx717YUoTZwJGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=J4j4vlAZ;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E537C606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E537C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=J4j4vlAZ
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c513a854320so829251566b.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796076252; x=1796681052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LXud998Jn1V1d7I7cGW9Jv9k7OHeW9YnhgdgKMCKK1I=;
        b=J4j4vlAZF0R8yBIby0r5Nentv10xgWEaNWnv3lsgh2x57/ozyBZptSXQPnRSsX0qjV
         0mn1dV/srPRX7XEjY4jCecwJKIPP2o64vQXkh0UGX34PdHKNTLwHEbOAq7YO4fKjp/jN
         TMRe9Rk6ug04LmrEKGxipDz/zzsmi4ykNnkE4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076252; x=1796681052;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LXud998Jn1V1d7I7cGW9Jv9k7OHeW9YnhgdgKMCKK1I=;
        b=ahzYxhRnXX5mf1AVZ7KQZehYe9dFBhrpNIQRkkIOMmTHa8sg3VAf8zxeY6TPSFhx0H
         MrstinhOmiYrWsFyVnKW0/MGDNONoauczNwgiu6RnrKxlvP85B+qaKqb5aOV3boc5c69
         4cqs81nkjTLuojbBMIlKUWPkUizKTK4yJbcRP3WHic0qBgoKVGAE9e6IG7EQncGn2RB7
         gRlU/Sk3JXyx9TVXcURqKlSKg/gtnODxx5koTSGpJLDWUFvF8WCshXqF2431+ckQitrV
         AC8aDAS1zeqOUKY7saZzBw4hX253eFkcOgJweKQcM8zBL6lwMTHXX6EkhqWE7vJsr1X5
         01ZA==
X-Forwarded-Encrypted: i=1; AL+hErEd5JaH0Z0g4fjkXQAXAOliFFEy9ZxzQLEdE6MhYfgggs5xdkG6rIYVkbiuPKrXyHKFSJsceyAzqjxOU5E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/r3uC+ACMlyRph80ICqcvwr0Qq5+NiEJv+emP4OqxQ8yVzJEXg
	Z1SOgNu0FcdXwchngsJVOTsfz2cHENr582Y6s6ez0CjiHCRYGP1pU2rweYhsXg0IPZAMUB/LzYu
	w3ieewg==
X-Gm-Gg: AZFdTZfsn8hXfMXkytalbUuM8VrsTPWo65q2oNsKEkTevucm3oORZpNA54GyQmHBfqv
	KUqrbKKb+wAYkDvBtrUCf4mhMXquyFymwvgTIRKPfuQQUP5SDYaatTbW+jbd+yW/Ec8trJfuq9M
	jkoazcUIUZIxTMbr2MaRSw3c9iLyFwMoRKnzozal2RWiiZmfkMgqHuL33cDNZuIpuh6NGuH2htp
	U6KcmFzHTPuF2E/+LEn23Wxxq7VTPdo59SsAhGvD/8MgiwsTzFbWPgNx6ARZkxPyFx23jSUAfYd
	7THWj9a5gxbVNqyluISSPpumKlWJ8UpS8R/HeY/Eglo302yXL/gg8c4qNLSaV167u+ZXx+bktjE
	WS37Xk1oqcRjJIk43fJi20gqd8B+78l3pNO/HRw3EvW2c3fia/d0V5M2AMjMF8rv2FmtpCjGYEU
	DwYqUF8NWOJIK6BIZkuUk1ro1pFN2rhcIefADC2Dm8E95uEw5g/EhflbNnwnXOuQsOVe/iOb3Yg
	RDrad8/Erst3Vc5ZrgKYmBOvYNNjBauoGFquwPpq42okxwyI7heQD2LI+TkVqPIyfTB7/074/5U
	gOglLaQMQt4xtM3f64lz0T41ePLe+P7F+4BETKMiZs46WaKATyOVI6B31K9KxP36f9cm
X-Received: by 2002:a17:907:a90c:b0:c49:9231:5518 with SMTP id a640c23a62f3a-c513a884ddamr2705761466b.21.1796076252163;
        Mon, 30 Nov 2026 14:04:12 -0800 (PST)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com. [209.85.221.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aec3c60sm1161384266b.50.2026.11.30.14.04.10
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:04:11 -0800 (PST)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a358881793so5870349f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:04:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEPlAa+Lso147rlh7TgKX7rRZsxg71cIKnq56pPmsToNReiGPZJ8BvBP8rYi+r14yTah08mF+f095xc4GM=@vger.kernel.org
X-Received: by 2002:adf:e009:0:10b0:4a9:2728:fdfc with SMTP id
 ffacd0b85a97d-4abb4c7af34mr47686794f8f.28.1796076249495; Mon, 30 Nov 2026
 14:04:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130083913.3428723-1-zhouhaikun5@huaqin.corp-partner.google.com>
In-Reply-To: <20261130083913.3428723-1-zhouhaikun5@huaqin.corp-partner.google.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 30 Nov 2026 14:03:57 -0800
X-Gmail-Original-Message-ID: <CAD=FV=W0Ho5W=S60JMApwatsGAtYNjdJekHNMD9+BLn-tNEW9Q@mail.gmail.com>
X-Gm-Features: Aa3M54owuVF3qQ4wMP6pabcw4MfolukovIq1frWFHigskQMiwFjU18zPjaZvOhE
Message-ID: <CAD=FV=W0Ho5W=S60JMApwatsGAtYNjdJekHNMD9+BLn-tNEW9Q@mail.gmail.com>
Subject: Re: [PATCH] drm/panel-edp: Add edp panels used by mt8189 Chromebooks
To: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
Cc: neil.armstrong@linaro.org, sam@ravnborg.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	daniel@ffwll.ch, airlied@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Mon, Nov 30, 2026 at 12:40=E2=80=AFAM Haikun Zhou
<zhouhaikun5@huaqin.corp-partner.google.com> wrote:
>
> Add a few generic edp panels used by mt8189 chromebooks, For
> BOE-NV122WU0-M40 the enable timing required 50ms and disable timing
> required 100ms. For CMN-N122JCA-ENLC1 the enable timing required 80ms
> and pre_unprepare timing 100ms. For CSW-MNC207QS3-2 the enable timing
> required 50ms. For HKC-MB122DS01-1 the enable timing required 80ms.
> For TMA-TM122VDXP01 the enable timing required 80ms and pre_unprepare
> timing 100ms.
>
> BOE NV122WU0-M40:
> edid-decode (hex):
> 00 ff ff ff ff ff ff 00 09 e5 02 39 00 00 00 00
> 29 24 01 04 a5 1a 10 78 03 04 83 9b 5e 57 94 25
> 1e 4f 54 00 00 00 01 01 01 01 01 01 01 01 01 01
> 01 01 01 01 01 01 9c 3e 80 c8 70 b0 3c 40 30 20
> 36 00 07 a4 10 00 00 1a 00 00 00 fd 00 28 3c 4c
> 4c 10 01 0a 20 20 20 20 20 20 00 00 00 fe 00 42
> 4f 45 20 43 51 0a 20 20 20 20 20 20 00 00 00 fc
> 00 4e 56 31 32 32 57 55 30 2d 4d 34 30 0a 01 a7
>
> 70 20 79 02 00 20 00 0c 9a 0e 00 02 39 00 00 00
> 00 29 1a 00 21 01 1d 44 0a 6a 06 80 07 b0 04 80
> ae 79 5d 85 e5 91 5a e2 1b 02 35 54 00 80 00 80
> 00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
> 22 00 14 0f 72 02 85 7f 07 c7 00 2f 00 1f 00 af
> 04 3b 00 02 00 05 00 81 00 15 74 1a 00 00 03 01
> 28 3c 00 00 00 00 00 00 3c 00 00 00 00 ad 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 7c 90
>
> CMN N122JCA-ENLC1:
> edid-decode (hex):
> 00 ff ff ff ff ff ff 00 0d ae 4d 12 00 00 00 00
> 1a 24 01 04 a5 1a 10 78 03 0a f5 9e 5c 52 8b 24
> 1e 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
> 01 01 01 01 01 01 42 3c 80 a0 70 b0 24 40 30 20
> a6 00 06 a4 10 00 00 18 00 00 00 fd 00 28 3c 4b
> 4b 10 01 0a 20 20 20 20 20 20 00 00 00 00 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 fc
> 00 4e 31 32 32 4a 43 41 2d 45 4e 4c 43 31 01 a9
>
> 70 20 79 02 00 20 00 0c 44 93 8d 4d 12 00 00 00
> 00 1a 1a 00 21 00 1d 44 0a 6a 06 80 07 b0 04 80
> df e9 5b 26 85 8b 4d b2 1e 02 35 54 00 80 00 80
> 00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
> 22 00 14 94 5a 02 05 7f 07 9f 00 2f 00 1f 00 af
> 04 23 00 09 00 05 00 81 00 15 74 1a 00 00 03 01
> 28 3c 00 00 00 00 00 00 3c 00 00 00 00 8d 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 78 90
>
> CSW MNC207QS3-2:
> edid-decode (hex):
> 00 ff ff ff ff ff ff 00 0e 77 06 12 00 00 00 00
> 10 24 01 04 a5 1a 10 78 03 8a d5 9c 5e 59 90 25
> 1b 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
> 01 01 01 01 01 01 ae 3f 80 18 71 b0 23 40 30 20
> 36 00 07 a4 10 00 00 1a 00 00 00 fd 00 28 3c 4b
> 4b 11 01 0a 20 20 20 20 20 20 00 00 00 fe 00 43
> 53 4f 54 20 54 39 0a 20 20 20 20 20 00 00 00 fc
> 00 4d 4e 43 32 30 37 51 53 33 2d 32 0a 20 01 17
>
> 70 20 79 02 00 20 00 0c 40 8b f6 06 12 00 00 00
> 00 10 1a 00 21 00 1d 44 0a 6a 06 80 07 b0 04 80
> c7 f9 5d 9a 65 90 5a 22 1b 02 45 54 00 80 00 80
> 00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
> 22 00 14 cc 7c 02 05 7f 07 17 01 2f 80 1f 00 af
> 04 22 00 02 00 05 00 81 00 15 74 1a 00 00 03 01
> 28 3c 00 00 00 00 00 00 3c 00 00 00 00 80 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 51 90
>
> HKC MB122DS01-1:
> edid-decode (hex):
> 00 ff ff ff ff ff ff 00 21 63 01 36 00 00 00 00
> 00 24 01 04 a5 1b 11 78 03 20 85 9f 5c 59 93 26
> 22 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
> 01 01 01 01 01 01 42 3c 80 a0 70 b0 24 40 30 20
> 46 00 0d ae 10 00 00 18 00 00 00 fd 00 28 3c 4a
> 4a 0f 01 0a 20 20 20 20 20 20 00 00 00 fe 00 48
> 4b 43 20 4d 59 0a 20 20 20 20 20 20 00 00 00 fc
> 00 4d 42 31 32 32 44 53 30 31 2d 31 0a 20 01 df
>
> 70 20 79 02 00 20 00 0c a1 37 f0 01 36 00 00 00
> 00 00 1a 00 21 00 1d 82 0a cc 06 80 07 b0 04 00
> f0 79 5c 91 f5 92 66 12 22 02 45 54 00 80 00 80
> 00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
> 22 00 14 8b 5a 02 e5 7f 07 9f 00 2f 00 1f 00 af
> 04 23 00 03 00 05 00 81 00 15 74 1a 00 00 03 01
> 28 3c 00 00 00 00 00 00 3c 00 00 00 00 ad 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 34 90
>
> TMA TM122VDXP01:
> edid-decode (hex):
> 00 ff ff ff ff ff ff 00 51 a1 61 21 00 00 00 00
> 1b 24 01 04 a5 1a 10 78 03 cd 4a 99 5b 55 94 27
> 1f 50 55 00 00 00 01 01 01 01 01 01 01 01 01 01
> 01 01 01 01 01 01 6d 3d 80 a0 70 b0 3c 40 30 20
> 36 00 07 a4 10 00 00 1a 00 00 00 fd 00 28 3c 4c
> 4c 10 01 0a 20 20 20 20 20 20 00 00 00 10 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 fc
> 00 54 4d 31 32 32 56 44 58 50 30 31 0a 20 01 70
>
> 70 20 79 02 00 20 00 0c dc 36 43 61 21 00 00 00
> 00 00 1a 00 21 00 1d 44 0a 6a 06 80 07 b0 04 00
> 9e e9 5a 5c 45 94 73 02 1f 06 85 55 00 80 00 80
> 00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
> 22 00 14 41 66 02 85 7f 07 9f 00 2f 00 1f 00 af
> 04 3b 00 02 00 05 00 2b 00 06 27 00 28 3b 00 00
> 81 00 15 74 1a 00 00 03 01 28 3c 00 00 00 00 00
> 00 3c 00 00 00 00 8d 00 00 00 00 00 00 00 70 90
>
> Signed-off-by: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
> ---
>  drivers/gpu/drm/panel/panel-edp.c | 5 +++++
>  1 file changed, 5 insertions(+)

Patch doesn't apply cleanly against drm-misc-next. I could probably
resolve this myself, but it's better if you send a v2 where it's
resolved.

Also: please make the subject line a little less generic. The easiest
way to do that might be to break up into separate patches.

-Doug
