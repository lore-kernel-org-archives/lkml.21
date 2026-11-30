Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796080699;
	b=YFbwfQ78TZ8h5gyiw8ioFZ2f6xP5ITcIWgx/2cbO5ePW7QUmXBp91dfzV8vz+6LZL8Jq
	 AdAkR9GqDVFa8IsPDQT2Jpzg1iPxpiNwhiiEXvfGPkM214K33mpWzHfBw0VsFUuvwBIzH
	 nJ8a2a21WuH5T1/O9VnJFASPuS91Km8W+EkUAT73aoYn/+UTIsx3AoB4cR4Q2GeHDlyA8
	 sOh70CwElPA2Bp6r6kCuMO16DGrsPWolrm5KwKozz2pXLPXCPdPgzHHxxlm+fDwZw6cdN
	 MTx3xyaVj4gRxm56ENQHT3K4uCji15H9z94+LrE4eehEm4Hd3g513L2wQGJ2NgcYFvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OC0XOfm695l3JVwSjpkrwMc2XnDugH5HchVsBkHbWJs=;
	b=HakPwe0zFlt9TxT7LWkaVQky37u3PLj71dsyPR985+jN7eZs4YByZWezAhvIRYDBcygu
	 jW99buTTgpDCu/BuayXizYi8n5b1vOOBLSEvaMwnHTRxBh/WWWZjq7+svmQgXiXUU03l0
	 FFbQbQakdXDH5CVlxaPo0cHv2OMknoYmQ1fCSWeb8Zje+oy56TJSH/CHF0BeV4app8bIu
	 MQfquxjJg67TH8GrGeH2qdB/agfVWhlHJuxqpJtCjMFl2Pamtx4qTUomple6hgleuhi9T
	 KQsgjYJ1lKBtoI4U1QYhVooRVbgSb2vwpIAW5RtzIB9ExbsLJ3Ryj5cnbL320Dqkl1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="At2Y/t98";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 515E7606A336
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 515E7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=At2Y/t98
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9210f2622ccso119659236d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:18:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796080697; cv=none;
        d=google.com; s=arc-20260327;
        b=lvvattu67cqRqb84jGWkhTH3Rm7KCxLoIufSacyo/yEnDqUY8ikwRSBnqtTfkUSKuV
         NoEJwSYMf1f/fRSDXUZFvvDm/q+yOlPO2Fbqhc5B1yhNEwaef5qX4mPQ/U8hgz0PHYJt
         zno+5TL3zi+j4DUTYXroPbroie1tda7b/owZkS9X1hUaHAnoJFRLIusnBzKYFSYhDlx0
         05EmTSt9kCYUEGt+o7pt6bfdwteVkKCUBPnkHLhLolMfbiDgFyNZWyihYIoDGYqBm1r0
         9RAMfRzq1CRDexubnZGQ4+dWrNV05yIH8lar4Beidx1kEbJCimyjULPH0uIK24iGaX0+
         FUpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OC0XOfm695l3JVwSjpkrwMc2XnDugH5HchVsBkHbWJs=;
        fh=bQt+/5M2/C732zddsT5MxabWnSsaBKUgWMFaY0st+hA=;
        b=XRoCcGccdG+255CjpOp76eRS96onpqDc/0jZvxfR5CWdL31l2f29EiV/QXoBGaWumx
         Ksl5jLc2KK21MREJbEzwDJz1yU9MdjXAVBEPUoOfLSCRZtx/8f4g3d3j2+wm3ClfnObp
         znHBPBzN/FoVT2KuPEK2Miktm1g+MBctJ//FNNWV4u1i2qFgkDk+Cl0OUknPlLX/JFuB
         gIr6k3D9bN1OYlOnho5Wm1DyneUjI41GiENMzHLiEkra8PstKq0zhzsG64TCv94pQvHQ
         6anhE9hmNw5/bk2RbetJdfFsoIyxaKgiGtWwoEpF8teA+Giu8hbEiiTTovuFPa439C6R
         Y1RA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796080697; x=1796685497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OC0XOfm695l3JVwSjpkrwMc2XnDugH5HchVsBkHbWJs=;
        b=At2Y/t98YEiZpgIBiFk3q3RH29a+B6d3xrBfIQaVFb54qNPTXA24RPmx5cU6wWQdni
         h02NL/Jw1DQ16RZAYsMKQHi3ESM/t0OkknerpXJi3uo1pf8Auz/4V/+vSuOQ9uInBMu3
         ZZXqwjkymeE2pseukOIA+3IOjO2C/Np2Pp/0M/rIEtATFSvU+EYaD3wFwSuVmS4gUvN9
         qhhLz2guoSkiarh+ze3vwO9IHTeGAPQLWxVeq4dBysYDfw2c3KpKsBYGenFZ2EjVxRep
         /Y2JkD7QM6OwCRo/SHU9W6cD/D7TwKjICQWOYADZNdtpr67ZXtcxaiBSh3j8BU2N0u11
         eiew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796080697; x=1796685497;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OC0XOfm695l3JVwSjpkrwMc2XnDugH5HchVsBkHbWJs=;
        b=J7kWcWHhM7IDCamf6zDmvnF0qcw+pvvSBjRZt73uJZbhImorLMNJxh89SmVt9sk9BM
         Q4klomvzu57+im0gdvuP5t/XMuyTVhxll/WQfxGrlBCtI+Qipqtuja+HHJcSkUZQW1Zh
         uijfkglVIJmLcAwMaXgGSk8R1K7lumZvlix17b38DxwYzy+ufTwysHrnsYR0yj5Sc0do
         jIXYIsaBU9xWuwd4ZtRFnOfUUIzZXMXMPz/8Z0PaFbJVMtnGd5zlGLxSbt4icrYWJaj7
         rXvFT/7G6UOBxMtXP6ASDtqH5BisrV858dKnBOGCH/8uvg2WRL/S8i1SV8bnRVZeojK6
         o6lw==
X-Forwarded-Encrypted: i=1; AL+hErELxang9M7fZHmiDywZLmDrMLSwHYsSIbQv2ov6NWdTUere+Ynl50hjwKGLSeZ0X9o5F33my3OIaMhFN1U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ds6hEpypWJv1lWXX0cImTq3gJJ6iqC7xcUY8xxhpNNQspgCfB
	QeYeR6idUEhsiavRmRAH4eqhWeqdqvm2uzDghLIFryHqf1rmgCYmc1UQwUAVeRwFT+wx7R23Baj
	JfPgxZODZM3W0rkg7kGLLm6y6/ITitOc=
X-Gm-Gg: AZFdTZdZulXfhR5y0cHZcTf2Ztg258HLDdE1/VE94fgYk0g7ejxNpHYZbZLrDN6TM6m
	ajL41JdtfCuie0nY0iyl1H8WcyPFg8gVsxmVrag0SBttFV+KP/svm9ofA6w7AQsJK6TwhbnqU6X
	V6QNrW7PaZFBWFr+ETl2ReguNPrnaq0YnVFvv+OWq39hWRhDIJuVWajTlI+Oae7FT5sclhlTfa1
	T59XL1Su6Fx+bqc6tm86po9EzPd50cwBR4D1YfxAWHn3tYsyP4wOmlr0bJ6veLZoZEzS+BmcgW2
	8alJ/D2O4dPnvku4vEzSpxnSTnZdM67VLaj9RKPjSUR2TUWA/K/M79fZRHIZeKbnGrszg64JYby
	VOYHdLBlZ1we7wkZtM7I7E75STDpjdtzeoh/P
X-Received: by 2002:a05:6214:21cd:b0:91f:289:5ea7 with SMTP id
 6a1803df08f44-921349daf4bmr681345136d6.5.1796080697094; Mon, 30 Nov 2026
 15:18:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126024337.4168845-1-svv@google.com> <20261126024337.4168845-2-svv@google.com>
In-Reply-To: <20261126024337.4168845-2-svv@google.com>
From: Jason Gerecke <killertofu@gmail.com>
Date: Mon, 30 Nov 2026 15:18:05 -0800
X-Gm-Features: Aa3M54pPJu481EhMotLOQxh4wBrjvQFhydC4xQ4N3L_fXBmLR2QMVAxHG5IIBrs
Message-ID: <CANRwn3S9GxR_qqtjsPHkTkypqwuw5NtD3M80aBN8g1ku0ex=0w@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] Input: add ABS_TWIST event code
To: Siarhei Vishniakou <svv@google.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, Ping Cheng <ping.cheng@wacom.com>, 
	Jason Gerecke <jason.gerecke@wacom.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Henrik Rydberg <rydberg@bitmath.org>, linux-input@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 6:43=E2=80=AFPM Siarhei Vishniakou <svv@google.com>=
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
> matching HID_DG_TWIST, supporting either non-negative [0, maximum] or
> signed [minimum, maximum] full-revolution ranges, and resolution in
> units/radian.
>
> Signed-off-by: Siarhei Vishniakou <svv@google.com>
> ---
> Changes since v1:
> - Moved ABS_TWIST directly below ABS_SND_PROFILE in event-codes.rst
>   (Dmitry).
> - Expanded event-codes.rst documentation with precise value semantics:
>   clockwise-increasing direction viewed down the barrel toward the
>   surface, 0 aligned toward the top (-Y, north) of the surface,
>   non-negative [0, 360) and signed [-180, 180) ranges, wraparound
>   behavior, and distinction from ABS_MT_ORIENTATION (Dmitry).
>
>  Documentation/input/event-codes.rst    | 23 +++++++++++++++++++++++
>  drivers/hid/hid-debug.c                |  1 +
>  include/uapi/linux/input-event-codes.h |  1 +
>  3 files changed, 25 insertions(+)
>
> diff --git a/Documentation/input/event-codes.rst b/Documentation/input/ev=
ent-codes.rst
> index 77a6c9b3956d..4f03dcacbd55 100644
> --- a/Documentation/input/event-codes.rst
> +++ b/Documentation/input/event-codes.rst
> @@ -247,6 +247,29 @@ A few EV_ABS codes have special meanings:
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
> +  - The range reported in struct input_absinfo may be either non-negativ=
e or
> +    signed. A non-negative range ([0, maximum]) covers [0, 360) degrees.
> +    A signed range ([minimum, maximum]) is centered at 0 and covers
> +    [-180, 180) degrees.

Probably nit-picking but It might make sense to explicitly state that
the physical ranges [0, 360) and [-180, 180) only apply for hardware
without a restricted angular range to better dovetail with the next
statement.

Jason (she/they)
---
Now instead of four in the eights place /
you=E2=80=99ve got three, =E2=80=98Cause you added one  /
(That is to say, eight) to the two,     /
But you can=E2=80=99t take seven from three,    /
So you look at the sixty-fours....

> +  - Unless the hardware only supports a restricted angular range, the
> +    [minimum, maximum] range spans one full revolution and wraps between
> +    maximum and minimum.
> +  - If the resolution is non-zero, the twist data is in units/radian. If=
 the
> +    resolution is zero, userspace may assume the full [minimum, maximum]=
 range
> +    represents one full revolution.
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
