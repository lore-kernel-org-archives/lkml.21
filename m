Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796080821;
	b=zL8febn9ASClKilYcWMn/1WqBB3udXy8TB0BEH38Bf36jr6QSw6NRoMTvn9eP6dS7f70
	 /GSUnGcsb5gRKwVTz7dB/y/2bTbUwUvkjnita7qZ0D+0wS87428k4LvnHMcM38wkV3mYJ
	 W8JOXXmBqpZr8B0+x0odDGoOlYRExTkFhyVeGVE8iRRSf5QMRUJtI04mMUbJ9aNPU1s/s
	 OB4UOOeiwS50eQZ9EECuwTLmkTe8ssYy2uaIjwVW3GUVZY0PfCx4LK7GO8727HtaO5ABL
	 ZI+BnLGGn93bpNLWlvcQ3mNtVf3UFaxw3wHuYIf3SiKuQyNZ32Vl0D4SRpzvngqCtLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8aXdrwCg81ot+hmsUMJ1mVJGAs6ErEV7E5Oegk18Wpo=;
	b=A10m3/qxh3BjquC5qWkHw2p05fg7dn75HvDxyZ5q/EkF5N9e0K41aekFKzGEnehsjG4S
	 oo5zR4aHemZ1t+SyPFqA1s60VcGgIYN+puFldimDJJKzjshh0DLLB6Lv4ivnxdHh++tCV
	 hqjpNyJrNvSkkSOBEAS0OmFyp3DG9fej0zzvp09IE+V9R9zJpvZV3Rok3XgS2mylK49mO
	 lStlyYrfKMtzUmLjlGgLOBKsQbfPuSA1Ya99bco2gezhaq0XGqK82C3m8qvgV8m24CxHI
	 IzkZYWN/pCqanOCpMmRk0fhC5KvofrGCceHCJHzuTBzXofQxATVJMdbNSNQdTvGV7Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfH1j6Us;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 427A0606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:20:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 427A0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfH1j6Us
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92123971d1bso82624166d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:20:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796080819; cv=none;
        d=google.com; s=arc-20260327;
        b=WWI91c6Sw5UuoQ+8/J/D4uidxkyll5ZoaRK5hYjvDqc2+ylOMkD4zhS3OxmFkQ7O5U
         SEHala5yqXTc8LZK3lVTD1tSjA8gZyg4lz+XNB770wjF1yYcbsxI1sLNmMad+Ug3iX6l
         GvWnlBy+ovnYlFqCa4QD3U2co/FpYbrMPN4M+6AKomOsC1RK9WqcuAlwoqPht9/0Huv7
         utmMT30u8ZDI+nUJvP0FcqTBlD8BCyohQXwmD0lgL93xqvReBn8e0HGlhmzte5QHKCXZ
         fay8f8OIpcLaRo+Md0BFXBGZB2157vDBH7WDmMsblC3HjiwBx+A0VGrRG83Z6lJoeHVW
         DwmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8aXdrwCg81ot+hmsUMJ1mVJGAs6ErEV7E5Oegk18Wpo=;
        fh=pesh0Ya09SS2rfKIdRrK9OmXdhqz4QOuX7DOZ30lm28=;
        b=by2jHmL0SlButYdxNfWo4c2tnCAA+GPfrTCY6pEtBPh9XSjJgXqigEERwu+9vQ/edj
         phJqPjFfX3mKoogm0LlbA8GY2GkPk+WH4sGDwLkiSEns70P/KMDKNo1ehlPTN/xJP5JZ
         2Y2aMVCM0rHmEFiB3oqsh25cE2kKLOoVFYne1eQeYrz8V7u0KHK3sO124HXcZnIozsmR
         Rl46QD2i13b+1F6hWuayQx93MSrHpuPrJWCHuncAHr1CuQDyRypaH5SNqVoEAt3qQtxZ
         ou+ipYiPlzepG6DT5q7s0Imi/fuWtgjb75ZoIoB/oWrSyCh3x0wUPynDiGOus/S5iiMj
         M1PQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796080819; x=1796685619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8aXdrwCg81ot+hmsUMJ1mVJGAs6ErEV7E5Oegk18Wpo=;
        b=bfH1j6UsmS77plU9enQGa3/G3p7AgyoG1+DJx/6eFZ17c2qh75vjpgg2QJno89+5ZN
         4kU3ij8z1KsRiBHbzqZWLKq9pR8I/rVtkl+O3TQaHYUoa2amSLwz2akS7N0YpYwm4TeR
         G0esCOFM5llBI7X/g+N2Exeq8WTMCkNRFl4hDS4Gp+bzQFII1JfGOx5+9wgGSjHzhnTb
         R/nrNdb+64lceOz28If5T+n1+PLYARloqNZIiAW6yG9vI5PcgB0mk9Cm9mSbrebF0qRF
         CgahGlfJu7gEsINbqDjhWn9TydSFL9bKODiuwvge1ko1cIjISrza1Jpjl8gwUrC9CC5U
         gKlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796080819; x=1796685619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8aXdrwCg81ot+hmsUMJ1mVJGAs6ErEV7E5Oegk18Wpo=;
        b=IEe6sE4parKB7efUy3+w4kMn7G/CoWa6WdSnoHOKV2CJV4vUkbes4FdwhLcYUE7d5N
         wiOeIPE8vzkknDv1O1ojC8js/LPm6pMFCeiOmoALrzxEI5GjPN/0Lrjy2fIlOMyUBqfX
         jz9rXmc/dqshBSguLZ5gmz9ctNg0r8ZhcEpAwHxTeKAPsRKkBEVHzBLOT/3b+IjCuDl+
         Rksox1X+9hypAqwQQARop71aK5chybalYiwWpnjS6LqS768oMmBwkDEFf/q0ZqqaUOfR
         cn7DgeuupDJuwAH8OiCQsiSPVR8oT5T3paHKBXAnI7/nYI8/GwLg+tVATiXZqeOnqk8j
         oqWw==
X-Forwarded-Encrypted: i=1; AL+hErE/o0BzxMTsK3N0qB0N+0gWIimi7u1zE01OSymHxo0kLa5ZFNhK22Zkli1pweKLA1qV5iBke270HLN+X3o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Zw6eg8h9CcijNhcHUIHGjEtfC/Si6OFpa0s4fj75xcLekD83X
	6BNXEuFVOCAyXTPK4o1gAKfaFxs68VvoRgZqm+2mvCVoRUwSSFtXOaaBz9aNr+AZoMALHXlhT10
	gGmEacs4YGx2Q1snqxfTlS3kHTTDQYm8=
X-Gm-Gg: AZFdTZe0MR/WWfbAEQmJK5YlAdLbAzB3toBBCV3ths6TokOXbGKFmoSlVD6tj1v6r9Q
	YO5mThv+G30fONxpmLsejtgBjV/sxY2A+hmECTSKg0D6IKHUhyO7qzgURQ/v+d7CjDwIDuCCAEt
	mHslmacms95PKUdxViH+0LWi0N+Nnf0xDZCp3BtDPpZa6/jfRIPhxiT/3FvOrtj22m/Ff4h4RTx
	o3mWXoSFqgJXSWMqCMoWJWGXxd9YxJi7oEIldcQy0bS/X+QBu46tfmaA0w/ojfKddOvVr9Sdbcz
	OPzfKNhpPsP0aL/Kv8KozMDQegZ/rL97PZNJ4cZG54xgBuc5loFU9QWfnsgZFBTYUGKDZgEiNGe
	IRLF7SYchF9ipnz88z7GQ/avcwTYpEzTfiSsM
X-Received: by 2002:a05:6214:ca6:b0:921:a569:5349 with SMTP id
 6a1803df08f44-921a56953camr138057146d6.20.1796080819032; Mon, 30 Nov 2026
 15:20:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126024337.4168845-1-svv@google.com> <20261126024337.4168845-4-svv@google.com>
In-Reply-To: <20261126024337.4168845-4-svv@google.com>
From: Jason Gerecke <killertofu@gmail.com>
Date: Mon, 30 Nov 2026 15:20:07 -0800
X-Gm-Features: Aa3M54rfXQANU2KjyWQH5fPp5VHxg3saJMBM3BHYVtoW-KIBbEeMez27CrXOVh8
Message-ID: <CANRwn3Q3D3h2KaNWE7AVnhA-jw=iLwqaVQCp-awVgQFXOgNJ8w@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] HID: wacom: report ABS_TWIST alongside ABS_Z for
 pen twist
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
> Historically, Wacom tablets reported stylus barrel rotation (twist) via
> ABS_Z because a dedicated evdev axis did not exist, with the zero point
> offset by +1/4 revolution so that 0 aligns with the tablet's left (-X)
> edge for compatibility with legacy userspace.
>
> Now that ABS_TWIST is defined, report pen twist on ABS_TWIST using the
> standard HID coordinate system (zero at the top/-Y edge, increasing
> clockwise), while keeping the shifted ABS_Z axis for backwards
> compatibility with existing applications.
>
> Signed-off-by: Siarhei Vishniakou <svv@google.com>
> ---
> Changes since v1:
> - Added comments explaining the forced angular resolution_code in
>   wacom_map_usage(), the order-dependent double-mapping in
>   wacom_wac_pen_usage_mapping(), and explicit ABS_Z emission in
>   wacom_wac_pen_event() (Jason).
> - Emit un-offset twist (zero at top/-Y, matching ABS_TWIST
>   documentation and HID_DG_TWIST) on ABS_TWIST across all three pen
>   rotation paths (wacom_intuos_general, wacom_intuos_pro2_bt_pen,
>   wacom_wac_pen_event), while preserving the +1/4 revolution offset
>   (zero at left/-X) on ABS_Z for backwards compatibility.
>

Thanks for the revision, and glad you caught that ABS_Z is offset from
ABS_TWIST. It all looks good to me!

Reviewed-by: Jason Gerecke <jason.gerecke@wacom.com>

Jason (she/they)
---
Now instead of four in the eights place /
you=E2=80=99ve got three, =E2=80=98Cause you added one  /
(That is to say, eight) to the two,     /
But you can=E2=80=99t take seven from three,    /
So you look at the sixty-fours....

>  drivers/hid/wacom_wac.c | 94 +++++++++++++++++++++++++++++++----------
>  1 file changed, 72 insertions(+), 22 deletions(-)
>
> diff --git a/drivers/hid/wacom_wac.c b/drivers/hid/wacom_wac.c
> index ab89a11d6740..a57aa95b2d80 100644
> --- a/drivers/hid/wacom_wac.c
> +++ b/drivers/hid/wacom_wac.c
> @@ -769,8 +769,10 @@ static void wacom_exit_report(struct wacom_wac *waco=
m)
>                 input_report_key(input, BTN_STYLUS2, 0);
>                 input_report_key(input, BTN_TOUCH, 0);
>                 input_report_abs(input, ABS_WHEEL, 0);
> -               if (features->type >=3D INTUOS3S)
> +               if (features->type >=3D INTUOS3S) {
>                         input_report_abs(input, ABS_Z, 0);
> +                       input_report_abs(input, ABS_TWIST, 0);
> +               }
>         }
>         input_report_key(input, wacom->tool[idx], 0);
>         input_report_abs(input, ABS_MISC, 0); /* reset tool id */
> @@ -943,11 +945,22 @@ static int wacom_intuos_general(struct wacom_wac *w=
acom)
>         case 0x05:
>                 /* Rotation packet */
>                 if (features->type >=3D INTUOS3S) {
> +                       int twist, rot;
> +
>                         /* I3 marker pen rotation */
>                         t =3D (data[6] << 3) | ((data[7] >> 5) & 7);
> -                       t =3D (data[7] & 0x20) ? ((t > 900) ? ((t-1) / 2 =
- 1350) :
> -                               ((t-1) / 2 + 450)) : (450 - t / 2) ;
> -                       input_report_abs(input, ABS_Z, t);
> +                       twist =3D (data[7] & 0x20) ? (int)((t - 1) / 2) :
> +                               -(int)(t / 2);
> +                       input_report_abs(input, ABS_TWIST, twist);
> +
> +                       /*
> +                        * Shift zero point from top (-Y) to left (-X) fo=
r
> +                        * legacy ABS_Z compatibility.
> +                        */
> +                       rot =3D twist + 450;
> +                       if (rot > 899)
> +                               rot -=3D 1800;
> +                       input_report_abs(input, ABS_Z, rot);
>                 } else {
>                         /* 4D mouse 2nd packet */
>                         t =3D (data[6] << 3) | ((data[7] >> 5) & 7);
> @@ -1365,10 +1378,12 @@ static void wacom_intuos_pro2_bt_pen(struct wacom=
_wac *wacom)
>
>                         if (wacom->features.type =3D=3D INTUOSP2_BT ||
>                             wacom->features.type =3D=3D INTUOSP2S_BT) {
> -                               /* Fix rotation alignment: userspace expe=
cts zero at left */
> -                               int16_t rotation =3D
> -                                       (int16_t)get_unaligned_le16(&fram=
e[9]);
> -                               rotation +=3D 1800/4;
> +                               s16 twist =3D (s16)get_unaligned_le16(&fr=
ame[9]);
> +                               /*
> +                                * Legacy ABS_Z expects zero at left (-X)=
, while
> +                                * hardware and ABS_TWIST use zero at top=
 (-Y).
> +                                */
> +                               int rotation =3D twist + 1800 / 4;
>
>                                 if (rotation > 899)
>                                         rotation -=3D 1800;
> @@ -1377,6 +1392,7 @@ static void wacom_intuos_pro2_bt_pen(struct wacom_w=
ac *wacom)
>                                                  (signed char)frame[7]);
>                                 input_report_abs(pen_input, ABS_TILT_Y,
>                                                  (signed char)frame[8]);
> +                               input_report_abs(pen_input, ABS_TWIST, tw=
ist);
>                                 input_report_abs(pen_input, ABS_Z, rotati=
on);
>                                 input_report_abs(pen_input, ABS_WHEEL,
>                                                  get_unaligned_le16(&fram=
e[11]));
> @@ -1914,9 +1930,14 @@ static void wacom_map_usage(struct input_dev *inpu=
t, struct hid_usage *usage,
>         int resolution_code =3D code;
>         int resolution;
>
> -       if (equivalent_usage =3D=3D HID_DG_TWIST) {
> -               resolution_code =3D ABS_RZ;
> -       }
> +       /*
> +        * HID_DG_TWIST is double-mapped to both ABS_Z (for backwards
> +        * compatibility) and ABS_TWIST. Force a radial axis code here so
> +        * hidinput_calc_abs_res() computes angular resolution (units/rad=
ian)
> +        * even when configuring ABS_Z, which it otherwise treats as line=
ar.
> +        */
> +       if (equivalent_usage =3D=3D HID_DG_TWIST)
> +               resolution_code =3D ABS_TWIST;
>
>         resolution =3D hidinput_calc_abs_res(field, resolution_code);
>
> @@ -2385,7 +2406,16 @@ static void wacom_wac_pen_usage_mapping(struct hid=
_device *hdev,
>                 wacom_map_usage(input, usage, field, EV_ABS, ABS_TILT_Y, =
0);
>                 break;
>         case HID_DG_TWIST:
> +               /*
> +                * Map HID_DG_TWIST twice for backwards compatibility wit=
h
> +                * legacy userspace that expects pen twist on ABS_Z. The =
order
> +                * matters: the latter call overwrites usage->type and
> +                * usage->code to point to ABS_TWIST, which prevents
> +                * wacom_wac_pen_event() from automatically emitting ABS_=
Z;
> +                * ABS_Z is emitted explicitly there instead.
> +                */
>                 wacom_map_usage(input, usage, field, EV_ABS, ABS_Z, 0);
> +               wacom_map_usage(input, usage, field, EV_ABS, ABS_TWIST, 0=
);
>                 break;
>         case HID_DG_ERASER:
>                 input_set_capability(input, EV_KEY, BTN_TOOL_RUBBER);
> @@ -2492,15 +2522,9 @@ static void wacom_wac_pen_event(struct hid_device =
*hdev, struct hid_field *field
>                 }
>                 return;
>         case HID_DG_TWIST:
> -               /* don't modify the value if the pen doesn't support the =
feature */
> -               if (!wacom_is_art_pen(wacom_wac->id[0])) return;
> -
> -               /*
> -                * Userspace expects pen twist to have its zero point whe=
n
> -                * the buttons/finger is on the tablet's left. HID values
> -                * are zero when buttons are toward the top.
> -                */
> -               value =3D wacom_offset_rotation(input, usage, value, 1, 4=
);
> +               /* don't report twist if the pen doesn't support the feat=
ure */
> +               if (!wacom_is_art_pen(wacom_wac->id[0]))
> +                       return;
>                 break;
>         case WACOM_HID_WD_SENSE:
>                 wacom_wac->hid_data.sense_state =3D value;
> @@ -2588,10 +2612,29 @@ static void wacom_wac_pen_event(struct hid_device=
 *hdev, struct hid_field *field
>                 return;
>
>         /* send pen events only when the pen is in range */
> -       if (wacom_wac->hid_data.inrange_state)
> +       if (wacom_wac->hid_data.inrange_state) {
>                 input_event(input, usage->type, usage->code, value);
> -       else if (wacom_wac->shared->stylus_in_proximity && !wacom_wac->hi=
d_data.sense_state)
> +               if (equivalent_usage =3D=3D HID_DG_TWIST) {
> +                       /*
> +                        * wacom_wac_pen_usage_mapping() double-maps
> +                        * HID_DG_TWIST to both ABS_Z and ABS_TWIST, but
> +                        * usage->type and usage->code can only hold one
> +                        * mapping (ABS_TWIST). The input_event() above e=
mits
> +                        * ABS_TWIST using the un-offset HID value (zero =
when
> +                        * buttons are toward the top, -Y). Also report o=
n
> +                        * ABS_Z for backwards compatibility, shifted so =
its
> +                        * zero point is on the tablet's left (-X) as leg=
acy
> +                        * userspace expects.
> +                        */
> +                       value =3D wacom_offset_rotation(input, usage, val=
ue, 1, 4);
> +                       input_report_abs(input, ABS_Z, value);
> +               }
> +       } else if (wacom_wac->shared->stylus_in_proximity &&
> +                  !wacom_wac->hid_data.sense_state) {
>                 input_event(input, usage->type, usage->code, 0);
> +               if (equivalent_usage =3D=3D HID_DG_TWIST)
> +                       input_report_abs(input, ABS_Z, 0);
> +       }
>  }
>
>  static void wacom_wac_pen_pre_report(struct hid_device *hdev,
> @@ -3807,6 +3850,7 @@ void wacom_setup_device_quirks(struct wacom *wacom)
>                 __clear_bit(BTN_TOOL_PENCIL, wacom_wac->pen_input->keybit=
);
>                 __clear_bit(BTN_TOOL_AIRBRUSH, wacom_wac->pen_input->keyb=
it);
>                 __clear_bit(ABS_Z, wacom_wac->pen_input->absbit);
> +               __clear_bit(ABS_TWIST, wacom_wac->pen_input->absbit);
>                 __clear_bit(ABS_DISTANCE, wacom_wac->pen_input->absbit);
>                 __clear_bit(ABS_TILT_X, wacom_wac->pen_input->absbit);
>                 __clear_bit(ABS_TILT_Y, wacom_wac->pen_input->absbit);
> @@ -3889,6 +3933,8 @@ int wacom_setup_pen_input_capabilities(struct input=
_dev *input_dev,
>         case CINTIQ_COMPANION_2:
>                 input_set_abs_params(input_dev, ABS_Z, -900, 899, 0, 0);
>                 input_abs_set_res(input_dev, ABS_Z, 287);
> +               input_set_abs_params(input_dev, ABS_TWIST, -900, 899, 0, =
0);
> +               input_abs_set_res(input_dev, ABS_TWIST, 287);
>                 wacom_setup_cintiq(wacom_wac);
>                 break;
>
> @@ -3901,6 +3947,8 @@ int wacom_setup_pen_input_capabilities(struct input=
_dev *input_dev,
>         case INTUOS4S:
>                 input_set_abs_params(input_dev, ABS_Z, -900, 899, 0, 0);
>                 input_abs_set_res(input_dev, ABS_Z, 287);
> +               input_set_abs_params(input_dev, ABS_TWIST, -900, 899, 0, =
0);
> +               input_abs_set_res(input_dev, ABS_TWIST, 287);
>                 fallthrough;
>
>         case INTUOS:
> @@ -3921,6 +3969,8 @@ int wacom_setup_pen_input_capabilities(struct input=
_dev *input_dev,
>
>                 input_set_abs_params(input_dev, ABS_Z, -900, 899, 0, 0);
>                 input_abs_set_res(input_dev, ABS_Z, 287);
> +               input_set_abs_params(input_dev, ABS_TWIST, -900, 899, 0, =
0);
> +               input_abs_set_res(input_dev, ABS_TWIST, 287);
>
>                 wacom_setup_intuos(wacom_wac);
>                 break;
> --
> 2.56.1.911.g883d8bcb20-goog
>
