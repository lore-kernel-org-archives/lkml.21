Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796767883;
	b=ZvvhWTWJm7c+/DyeUlbkzF14XtwpNQ5A3rq5GwF3XHnXPMrHXzqaz0ipZiLzpAdqC4u1
	 s4VqPIxlF4vC0C+TYgoGpvZvwjq9NdkqN7hX77MuQJ12XenVmtMm4nKrTDt3yvKp7a3MC
	 MhVvA7SdRWgAwlztExuGAg0yV+3iv7/u3Rx5cVaJHgkBeiy3SVqZmrgPTGDO1Xqx3MYcP
	 W4G2W6wK649brf0bsNvTQPBPPp31+6uC5gBP9r3jTQ62m/xl50i2rfKQ8EebltgFV3DQV
	 +Q7qafhLIW2Pnj385/4Ki4/W/hDBAb2wjbjIWUvLfFHzMELPeM3O8c9217uXlgZzH5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MCJo2sUWENCYiWYDHolKs1gIVBjTpgl+pHhRKdOXVQ8=;
	b=0IDNh0KzVxDHmgp5N3luXBRBVkJbnUJsarFVqr9pB8yD09/fv7Yk8rASqi0sVeGuk2Wf
	 +m2wyiPtZlqqHOJNQgAAD2wS6a/KBKFp4cAC2yh0MLM1gKX6/MLj1Pqkjkzt7aic/eAZT
	 ydvjNRaysAOXqy37ilfnW/0f03z+DbD7fXzdM7F8DfDQjLwCEkaocuBvwKmiSL4H1c4HW
	 b80QZPJae5HdVqzXm+Rtfv/ezDjgeGHixuHcD0e5+5hdIy72ZZR/zWNYcU6T0dBJP79Vq
	 BpRqpjvkoWUft7mJDrDZDU3gLAMxazbewLWKJlaNJX4I6FF6w5CrYPlsaMMoW0XpY5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MiLyrF8p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28F5606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C28F5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MiLyrF8p
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-920fed989b2so3098986d6.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 14:11:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796767882; cv=none;
        d=google.com; s=arc-20260327;
        b=El25iQI+iAMRpTfXK1ec9sKcQ55vISkU3vm1MMVUntJADnb6jVtjvKA90JZAd/yi4L
         70Nh/HX0LkJldZNznKxmVwxlXTn0OlS4O4fW7SZ2IJZxoK/tszIy8QO7a9HdGoIIHDyi
         IvOpYYOLTFl0fFo9FgU7xzKJmPnFXLmJaFm5pHK/yF5CV3Rmu0ahFRN0sI7SB7PEapHw
         Ndqh0vKb3PZx6TI70aF1ZggvubX47zJkBsa/ohC7nSWlxNOE9kR+lUoD0R5RisjCMTce
         3iGVSO6mtzcHK+1ed6hGP+wEJV/4LnIGlrz3lFg+MUsdpFxzmletUbLn0pv6e7vAsJmy
         dq8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MCJo2sUWENCYiWYDHolKs1gIVBjTpgl+pHhRKdOXVQ8=;
        fh=0I4oQ4df2K0qKyB70oC8Vi/H8xU3ZyNhC2DlSdszqB8=;
        b=X8/eUdQXaLwiRaYZ0iT/HIE9rCJ3uwHm6U3lELgzG92tusQm0+mYnhrl7STEctBY8j
         C8uh2plEXHECoYWKl75WjwdiiSO/0JQ3h9dMwWj4hP6Kq4jve2X9yb5VXV55PXI1kNFS
         zmby8IEeMOSqPMI2yLDFWMDYlYtWkeusn6HjO5Q6JmZKcNG7Yu1nwV2WiazTmRP4PRTL
         xHIURCraxufRcYltG8tP6nYY9a/1dp0IHfvjhadg47JpBMF7C29bvl9VlVlB1pDawUDP
         wtN6iTfpp7X7xeHMn9P7EYErQUrcIB3roxD0K+egU1OCrXsiy/q9ftgG4eR+jnS1DM2f
         Oirg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796767882; x=1797372682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MCJo2sUWENCYiWYDHolKs1gIVBjTpgl+pHhRKdOXVQ8=;
        b=MiLyrF8p1wA92I50DV132PbEwL7UbU+yBazZ39YVeb9wID6aQA55GpImcEOitQdEVK
         BzYbco4HLdBkteFAzARWhVPGgBWqOpCmRDqNKd3NZ1HcQWeqyWW9XsxgOLU/LYG+OZiw
         P3NOxe3UZ1a15pHSokOMO//afeDja52XkiVKrM5JFFEByjoR1YUO+ZePhNwMfW1KAabE
         vu5/XFcNdq1rGrLucH5Ixr2eMM8xBa0G81inzx1M/gu9p5tG1aMjHuNL8CSIpP2gy8XZ
         9lc+jLW8+FrrczOLWuTXJl37uF29kM02r4ZX3a/BOemGHUGSmJraZ5N8KeBsTjir3SPd
         BlSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796767882; x=1797372682;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MCJo2sUWENCYiWYDHolKs1gIVBjTpgl+pHhRKdOXVQ8=;
        b=DOIJKB05wOyPdOuGmeLYH/s+qru9CfBjt3Pn6lQlySM3qtGM62lqwCjGZ56ZcIkVnJ
         ouow0OU8dYtLPg+ImmN77Qd6RfiwUm+3hBqAn3y3+QKUEpkkjeGJW07ZkL5U81tw8f6U
         JZ539nkJJrUT+As6neykR/h5+BPf3ZM00E/18mEhv7DK+rMll1afKKqfMeyeRby8xS6A
         VHGE/Vqy3TAJx497HxL/1zcs1Wir2Ky/hyJqg86V+iazLayDYyKzQAfwaJ0jzmYeNRvK
         fJ9/T/QIJU5vc9S1q96+5JwYagwxOQtZlWfrn2+Bs+47hbZOd8AT61L8auzVy648j3J0
         vW3A==
X-Forwarded-Encrypted: i=1; AL+hErF6BKUasxSoU8u4lSH2eKjcf1ovbtEI4ArJeKnuCkT87c3baCcp/BsZS1hAUhAtXPEtkhAIGJKi4w/L8qo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPDi4dbrELDGPM7h45wJC9XooTPKZ7Jh3JGmVsGRzowFCg9sl5
	7p3OBTE3Fxg/E8u8Y9z3CQmT8A4PEJDqBz+556btLM9XptnvU2ZKC3v19J6Z2fs4HeMXHsZM/6Z
	XI3HdYYwbOo7w5LQg7WICnAQIIlrbKtM=
X-Gm-Gg: AZFdTZerbi4NAJFNF6Lpg2AA6RxayPqRiSULdwkBUJw1rY0DMM2eQVBEGjGiMqRXCNp
	FVMlbLYrFkQRMbOpMdMs2bu2rI6ePFvKRNY83cdnuo9FvPE2W+pSV/agWE0eULCM+kbIu8vYKno
	q3erMM5BNe6Tb14QNHPmTtqqzTQgaNmXB1eNInWXIO3bfY8fi6ly0ysYzZIQlvtkvPg++9EtyYH
	IUhzFaLQireRk09EJgwnTi4gTVqOZBzLgj9xxH/qnB+5EMS6d1QpX59gKYSpsWhiFW/bSqbxeBr
	chMpa/Rk1R5r9cCfq6VFqH2M6GUy3L8AilawhBqaf8cntjZ9o5OuLi4qYXWOTdlm1hvvNAevLKA
	JJZbVyQaWYS6P75wW3LMbi6cp3X8q2PkcbPM20Q==
X-Received: by 2002:a05:6214:400c:b0:921:d9d3:8136 with SMTP id
 6a1803df08f44-923c3710612mr8327186d6.44.1796767881459; Tue, 08 Dec 2026
 14:11:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203021005.1106826-1-svv@google.com> <20261203021005.1106826-2-svv@google.com>
In-Reply-To: <20261203021005.1106826-2-svv@google.com>
From: Jason Gerecke <killertofu@gmail.com>
Date: Tue, 8 Dec 2026 14:11:09 -0800
X-Gm-Features: Aa3M54pXHeZf_pNzNN6OgLV5Gx1k_Qh2e4Qjh7a7e-cezrZw8c5OUp1XWe6-4u8
Message-ID: <CANRwn3RsJ8OiRFCUm8ZEOXhiU5WhNfG_b2Cjt8rLG0S500bzuQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] Input: add ABS_TWIST event code
To: Siarhei Vishniakou <svv@google.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, Ping Cheng <ping.cheng@wacom.com>, 
	Jason Gerecke <jason.gerecke@wacom.com>, Peter Hutterer <peter.hutterer@who-t.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Henrik Rydberg <rydberg@bitmath.org>, linux-input@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 6:10=E2=80=AFPM Siarhei Vishniakou <svv@google.com> =
wrote:
>
> Some styli can report the rotation along their long ("barrel") axis.
> This is typically referred to as "twist".
>
> Unlike ABS_MT_ORIENTATION (which describes the 2D alignment of the
> contact ellipse on the surface, analogous to stylus azimuth/tilt
> projected onto the surface), twist captures the roll of a tool around
> its own longitudinal axis independently of tilt or azimuth.
>
> In the HID usage pages, twist is already supported as HID_DG_TWIST
> (0x000d0041). However, this usage is not reported to userspace via the
> evdev interface today, since there is no MSC_SCAN equivalent for axes.
>
> Peripheral OEMs get around this today by mapping this axis to other axes
> like ABS_Z or ABS_RZ. This is not a valid way to report twist.
>
> As a result, userspace programs that would like to support twist must
> account for the various ways specific OEMs map this, since there is no
> generic axis for this.
>
> Unify this behaviour by introducing a new axis, ABS_TWIST (0x1d). This
> axis applies to single-pointer devices (such as styli), as opposed to
> per-slot multi-touch devices (which would use an ABS_MT_* axis).
>
> Document ABS_TWIST in event-codes.rst with its value semantics:
> clockwise-increasing when viewed down the tool's major axis toward the
> surface, 0 aligned toward the top (-Y, north) of the interaction surface
> matching HID_DG_TWIST, non-negative or signed ranges (with optional
> units/radian resolution for full-revolution devices and required
> units/radian resolution for devices with a restricted angular range).
>
> Signed-off-by: Siarhei Vishniakou <svv@google.com>
> Acked-by: Peter Hutterer <peter.hutterer@who-t.net>
> ---
> Changes since v2:
> - Clarified event-codes.rst on how to handle restricted angular ranges
>   (Jason), and noted that asymmetric ranges are acceptable.
> - Updated commit message to match the clarified documentation.
> - Kept Peter Hutterer's Acked-by from v2.
>

This updated definition seems reasonable:

Acked-by: Jason Gerecke <jason.gerecke@wacom.com>

Jason (she/they)
---
Now instead of four in the eights place /
you=E2=80=99ve got three, =E2=80=98Cause you added one  /
(That is to say, eight) to the two,     /
But you can=E2=80=99t take seven from three,    /
So you look at the sixty-fours....

> Changes since v1:
> - Moved ABS_TWIST directly below ABS_SND_PROFILE in event-codes.rst
>   (Dmitry).
> - Expanded event-codes.rst documentation with precise value semantics:
>   clockwise-increasing direction viewed down the barrel toward the
>   surface, 0 aligned toward the top (-Y, north) of the surface,
>   non-negative [0, 360) and signed [-180, 180) ranges, wraparound
>   behavior, and distinction from ABS_MT_ORIENTATION (Dmitry).
>
>  Documentation/input/event-codes.rst    | 26 ++++++++++++++++++++++++++
>  drivers/hid/hid-debug.c                |  1 +
>  include/uapi/linux/input-event-codes.h |  1 +
>  3 files changed, 28 insertions(+)
>
> diff --git a/Documentation/input/event-codes.rst b/Documentation/input/ev=
ent-codes.rst
> index 77a6c9b3956d..478a38ca7c4b 100644
> --- a/Documentation/input/event-codes.rst
> +++ b/Documentation/input/event-codes.rst
> @@ -247,6 +247,32 @@ A few EV_ABS codes have special meanings:
>      An event is emitted only when the selected profile changes,
>      indicating the newly selected profile value.
>
> +* ABS_TWIST:
> +
> +  - Used to describe the rotation of a tool (such as a stylus) around it=
s own
> +    major (barrel) axis. Unlike ABS_MT_ORIENTATION (which describes the =
2D
> +    orientation of a contact ellipse on the surface), ABS_TWIST reports =
the
> +    tool's roll around its longitudinal axis independently of tilt or az=
imuth.
> +  - Values increase for clockwise rotation and decrease for counter-cloc=
kwise
> +    rotation when viewed looking down the tool's major axis toward the
> +    interaction surface (e.g., from the eraser end of a stylus toward th=
e tip).
> +  - A value of 0 corresponds to the tool's neutral reference orientation=
 (e.g.,
> +    its primary barrel button or flat edge) facing toward the top (-Y, n=
orth)
> +    of the interaction surface.
> +  - The [minimum, maximum] range in struct input_absinfo may be non-nega=
tive or
> +    signed (symmetry around the neutral 0 position is not required). If
> +    resolution is non-zero, it is specified in units/radian.
> +  - For devices supporting a full revolution, the [minimum, maximum] ran=
ge
> +    spans one full revolution (typically covering [0, 360) degrees for
> +    non-negative ranges or [-180, 180) degrees for signed ranges). Resol=
ution
> +    is optional: drivers should set it in units/radian when known, or le=
ave it
> +    as 0, in which case userspace may assume the full [minimum, maximum]=
 range
> +    represents one full revolution.
> +  - For devices supporting only a restricted angular range, the
> +    [minimum, maximum] range covers the supported subset of angles. Reso=
lution
> +    is required: drivers must set a non-zero resolution in units/radian =
so
> +    userspace can convert reported values into physical angles.
> +
>  * ABS_MT_<name>:
>
>    - Used to describe multitouch input events. Please see
> diff --git a/drivers/hid/hid-debug.c b/drivers/hid/hid-debug.c
> index f44e6e708404..2e9ff8a3b2cf 100644
> --- a/drivers/hid/hid-debug.c
> +++ b/drivers/hid/hid-debug.c
> @@ -3518,6 +3518,7 @@ static const char *absolutes[ABS_CNT] =3D {
>         [ABS_HAT3Y] =3D "Hat 3Y",         [ABS_PRESSURE] =3D "Pressure",
>         [ABS_DISTANCE] =3D "Distance",    [ABS_TILT_X] =3D "XTilt",
>         [ABS_TILT_Y] =3D "YTilt",         [ABS_TOOL_WIDTH] =3D "ToolWidth=
",
> +       [ABS_TWIST] =3D "Twist",
>         [ABS_VOLUME] =3D "Volume",        [ABS_PROFILE] =3D "Profile",
>         [ABS_SND_PROFILE] =3D "SoundProfile",
>         [ABS_MISC] =3D "Misc",
> diff --git a/include/uapi/linux/input-event-codes.h b/include/uapi/linux/=
input-event-codes.h
> index 4217950e5d16..d4ed115fdeca 100644
> --- a/include/uapi/linux/input-event-codes.h
> +++ b/include/uapi/linux/input-event-codes.h
> @@ -892,6 +892,7 @@
>  #define ABS_TILT_X             0x1a
>  #define ABS_TILT_Y             0x1b
>  #define ABS_TOOL_WIDTH         0x1c
> +#define ABS_TWIST              0x1d
>
>  #define ABS_VOLUME             0x20
>  #define ABS_PROFILE            0x21
> --
> 2.56.1.911.g883d8bcb20-goog
>
