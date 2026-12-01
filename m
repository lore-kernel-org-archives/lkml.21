Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796121674;
	b=elZASw2Vi5IP7RswBGtjlNbRRZwljJkzsDd3D2W1tpNi6U38MAvxvwSIqmcgxTi1olt8
	 5eFRtz5PZHbggp5eA4IXUJxcFH84/HqtYpmz5X/mrV1C8LlWcg5rl2EJIGxbmfkxcssdW
	 Lqm6KeI97fWJfZ8TqAxMu2y4n89omKQoLlu7dr3ySxUY/74ktJJ8+5MBZujFrL+zYTyxk
	 Sn5RqrwWgoY2i3U7XaY6ZfHlwBiDQPZY6zbk08lW4gg6u69KEqmqH7cJ/5TQqbqirIZ9b
	 r1f3AIT6QrkoNkOaTXPcz2RAu6mTL0xv8lE+TP+MnKWhwbxMMgTsw8V6Yx+UpP9V2Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9hLUBkiM9lq/x6SlVHOHqQrNxDTTvfumlkTjKXe9VV0=;
	b=vHRUADwn7l3CSCqZp+DjZ4LVNTr8qD8Q7XQQLxkXOsrbE7SQoXGDBHuP5YwjSTjX/FH3
	 OpDTkGngO1hpctMPzQaqpaHJbIr7AIZx6u0R05iWJuNaR28TjjWkJ9nGw3zIn3IYtLHnw
	 VaYq4xfJLSm8texH6qf4kNDx/mK/063Lekn5Hp0h2p6GWMB3lj4+N4XXT0v5te9ci6IT5
	 fSiKAeCS6NR4zHylWYRSYrlbOEwekTKyPUwP3w2OvERAG8/St3ufjwCcr1QVUT6rnTIRz
	 ba9y/mzt+W9UpU5wUSQhBlcKA8QzvWQx8hV0Vdpd9cptxuehinoqh2OvlQcWmNL4K5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fkPPYdav;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1673A606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1673A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fkPPYdav
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso3687281fa.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:41:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796121671; cv=none;
        d=google.com; s=arc-20260327;
        b=aJNspUYgXcmRe3IviVlp5UqBJVSxpuLc8aftrOGZa9dNYMxfA7X3uTi/iUPMNiM9au
         EdZMzwKNU0WJPe3JNjFdTnh7yXqJybpPKvhMClh8J+M7wzWW3F2A3nv/Q0Uip+Ma6gXK
         chSWPGAIkzgEXs4ZPWCqV87/ZghmnPCqwZMugIqKaMZLnfq6s0cfLUsK2qRMWFYieYL+
         4viTlixbWCK2g7+/CTnjPnA1vzEFxg3DSy2Ne17eO2KIo95cojrr0YrhXaytObjltuEc
         2+TGIaTeVFNCS5iNCYRas+p8phEFF2HRDKYmXbp2EboMBzj6N33YPY/6GjURvYIXR+aS
         U4Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9hLUBkiM9lq/x6SlVHOHqQrNxDTTvfumlkTjKXe9VV0=;
        fh=upriSMdF5TuYJ80DnX53HmHxJt6hikmD79WG1/jbKcI=;
        b=bYvXR87vB9tYB71cdVNmz5TPoFNl26LGNFLLApDppMyFAdQBSLEVqBo0wLM3z/MCb8
         A5R7Dj3pymqXncORuOIBENhjZWpmKVrNddXNTrgoqVWHrUoQx4gV2Y6syHtlj1Ixmodl
         QUDRq9eKdaHDKCMSzhikgjuFo3aaXtn9yYBtrM6p0sYnN7G+lQDf1hivHmHLd/2ERVV3
         A3uhpXgUyQEBJACivTJ5xWaWyJM+VDNE9CAah0M2RjvsRMy2RtKNOvrEZrXVfxMa4C1G
         En5XWe7W5a4/Y+zwmwHU+U2eTzYOCv/T/fTSsDcXBkeL6uU2CtUZXPuGqay5M6PMqSCT
         V9DA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796121671; x=1796726471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9hLUBkiM9lq/x6SlVHOHqQrNxDTTvfumlkTjKXe9VV0=;
        b=fkPPYdavK9fSphssyoRQg1lgBotp4sJztMB+E1uSC/gUQ8cvsoTiIdYz+Ju1IGfjRS
         QOjmCDnDVezrzQZ53Wciraomvx404SkvaY1PJ872oy65wWy9JHqQevz3Vc+Qzqlsh5P5
         Y7jCYlNYtw3GXPANZaCglanAS++16DB7nUN3L91GHjJqBlGaNbUYRuwViSaoF6iUApqZ
         MOoQDw3sPEExBuiuO9NQF8VL/wNR4FhzALDeFgkX8JKQ4McViLJ1Kcjq7tZp2atCMDl8
         IgC6XXo+Txq467sihjeGHAaEfJB8E23HwQ5VTinoI6glw4R8yhxa3d5qL8E0YgA6Y7/S
         kQpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121671; x=1796726471;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9hLUBkiM9lq/x6SlVHOHqQrNxDTTvfumlkTjKXe9VV0=;
        b=gZRHmQDJA+F+Wz2XgQvE2WEUcUr5hudg7IV4eXcvyHV4vVuIIzS4Y/ZzI+N9WZnXrv
         YwHLdh7qSAJAVYf4T+vjkrMHvx2FXce+5YUMKQvncUis4Eht8G5rSuK0H/4+a6KpW3gh
         Ved9NS3ZsBylRtpf8hhCPf7DTX1sIshIruzGFSwiHgGR/bWTtjQl/RjQg04cPPsp5ERB
         cBSK0HP3xS+Y28hFPEIsThisYk07dTSDWwh9W6KyvQY2WMHLgGh28HlCl1TaZku/+PVJ
         Zmr1j+lE3mblJ+1KgmxbqjC7st+aWpxL5zl/m/C9+ribbNgOAruIuR2W88px/t+mbh7+
         GMyg==
X-Forwarded-Encrypted: i=1; AL+hErGk1AlGJhDVhHhYUrm6M2kLEgPx7S7uJdtkKhWf3ubBttbDQ3cXa/Ee0PJawx36GTdbswEa7rZRxMzx4GM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8k9mqGJHk1ZmG8IyxPJ5CxasyrYDZJiI9Auz1tOSvFBYisx8a4
	s9m2HnrhL8baORnNX8MAvhbWTOjaJqdEDrzeHclNpSpshgSVvnv+mUtHIABnQJpdBGvAa31IoJY
	nSr6Gi4kUBfkn+jiEq1Zrk3VlhbBeVtY=
X-Gm-Gg: AZFdTZdJBJIy7DY4S0s4+MYb/P52By2YvUj//HzcnildhBjyuuUkivEpQOALHQPJ4j3
	ehIL88U7SyXUOVIbBWZeGae8h1HiqfSycblKA4AVV70KGK5ILMdzrQSP9BpWaIY4htQVYTbU+rP
	+xz7EpRcVO16VVrqEBevAxSMYywoZfLBNGzxxq+qu6Tbzjpwi/AUV7GiQUNA26AIk+Oc+ZlcKRe
	TbePt8C6Qm5cglRwTPjxWHJQuT8VRtNP1oMUM6fTcOvvZLfnHBJBBApBV2yLuftm8e49BXI+oXF
	fLn3FO5ltDiTWlrjDRz0VAkFSYttxL7+3biC7dyFnzluImMZCtpajOSgEPd91B3ZtdgUKaIprgM
	LI6fdFtX8Ojmrs2VxWwlpuJ771/ohHGAmifzxJi3SFMZHQ5yPPwG9kai+xb+pQv0MUx7XVPysWE
	/ruHOEgp+nBJSBpckbghjHSmCHlh92MAC83TJx153A1QlLaLQmCPqJv29ZFegRiA==
X-Received: by 2002:a2e:be91:0:b0:3ac:e902:f22d with SMTP id
 38308e7fff4ca-3ae7fa65534mr122202101fa.27.1796121670783; Tue, 01 Dec 2026
 02:41:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201002430.75063-1-vishnuocv@gmail.com> <cfdefe1a-011e-2528-e00e-5aaf89a7d9a9@linux.intel.com>
In-Reply-To: <cfdefe1a-011e-2528-e00e-5aaf89a7d9a9@linux.intel.com>
From: Vishnu Sankar <vishnuocv@gmail.com>
Date: Tue, 1 Dec 2026 19:40:33 +0900
X-Gm-Features: Aa3M54p64L2qPT-9dQT9r7p3PVIc5jbGyawXctE7SijYsdJ7zcJxFfubsaRwHYs
Message-ID: <CABxCQKsEQjWLjt7LefJ-rkrYst3v_BHvNNmZi5B1dRtas+ufWg@mail.gmail.com>
Subject: Re: [PATCH v2] platform/x86: thinkpad_acpi: Fix fan speed reporting
 on X9 Gen 1
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J . Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>, Huang Wei <huangwei@kylinos.cn>, 
	platform-driver-x86@vger.kernel.org, ibm-acpi-devel@lists.sourceforge.net, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ilpo,

On Tue, Dec 1, 2026 at 7:02=E2=80=AFPM Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:
>
> On Tue, 1 Dec 2026, Vishnu Sankar wrote:
>
> > On the ThinkPad X9-14 Gen 1 and X9-15 Gen 1, the EC reports fan1 RPM
> > in registers 0x84/0x85 and fan2 RPM in 0x82/0x83, and does not use
> > bit 0 of 0x31 as a fan select. As a result fan2 reports fan1's speed,
> > and every fan read overwrites an EC-owned bit.
> >
> > The EC also does not latch either register pair, so a read can combine
> > the LSB of a new value with the MSB of an old one.
> >
> > Add two quirks: TPACPI_FAN_2REG reads fan2 from 0x82/0x83 and never
> > touches 0x31, and TPACPI_FAN_UNLATCH re-reads an RPM register pair
> > until the MSB is stable. Enable both for the X9 Gen 1 models. The
> > unlatched read intentionally reads the MSB first; the LSB-first order
> > is only needed on ECs that latch the MSB when the LSB is read.
> >
> > A single fan level write controls both fans on these models, so second
> > fan control is disabled when TPACPI_FAN_2REG is set.
> >
> > Tested on X9-14 Gen 1 (BIOS N4DET42W, EC N4DHT39W).
> >
> > Reviewed-by: Huang Wei <huangwei@kylinos.cn>
> > Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
> > Reviewed-by: Rong Zhang <i@rong.moe>
> > Signed-off-by: Vishnu Sankar <vishnuocv@gmail.com>
> > ---
> >
> > Notes:
> >     v2:
> >     - Add a comment explaining the unlatched read order (Huang Wei)
> >     - Collect Reviewed-by tags
> >
> >  drivers/platform/x86/lenovo/thinkpad_acpi.c | 82 ++++++++++++++++++---
> >  1 file changed, 71 insertions(+), 11 deletions(-)
> >
> > diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/plat=
form/x86/lenovo/thinkpad_acpi.c
> > index 4f81855ad721..e2869f68d81e 100644
> > --- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
> > +++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> > @@ -7964,6 +7964,8 @@ enum {                                  /* Fan co=
ntrol constants */
> >       fan_select_offset =3D 0x31,       /* EC register 0x31 (Firmware 7=
M)
> >                                          bit 0 selects which fan is act=
ive */
> >
> > +     fan2_rpm_offset =3D 0x82,         /* EC register 0x82: LSB, 0x83 =
MSB (fan2 RPM) */
> > +
> >       fan_status_offset_ns =3D 0x93,    /* Special status/control offse=
t for non-standard EC Fan1 */
> >       fan2_status_offset_ns =3D 0x96,   /* Special status/control offse=
t for non-standard EC Fan2 */
> >       fan_rpm_status_ns =3D 0x95,       /* Special offset for Fan1 RPM =
status for non-standard EC */
> > @@ -8012,6 +8014,8 @@ static int fan_watchdog_maxinterval;
> >  static bool fan_with_ns_addr;
> >  static bool ecfw_with_fan_dec_rpm;
> >  static bool fan_speed_in_tpr;
> > +static bool fan2_with_own_rpm_reg;
> > +static bool fan_rpm_unlatched;
> >
> >  static struct mutex fan_mutex;
> >
> > @@ -8073,6 +8077,9 @@ static void fan_quirk1_handle(u8 *fan_status)
> >  /* Select main fan on X60/X61, NOOP on others */
> >  static bool fan_select_fan1(void)
> >  {
> > +     if (fan2_with_own_rpm_reg)
> > +             return true;
> > +
> >       if (tp_features.second_fan) {
> >               u8 val;
> >
> > @@ -8093,6 +8100,9 @@ static bool fan_select_fan2(void)
> >       if (!tp_features.second_fan)
> >               return false;
> >
> > +     if (fan2_with_own_rpm_reg)
> > +             return true;
> > +
> >       if (ec_read(fan_select_offset, &val) < 0)
> >               return false;
> >       val |=3D 0x01U;
> > @@ -8202,21 +8212,51 @@ static int fan_get_status_safe(u8 *status)
> >       return 0;
> >  }
> >
> > +/* Read a 16-bit RPM register pair (LSB at offset, MSB at offset + 1) =
*/
> > +static bool fan_read_rpm(u8 offset, unsigned int *rpm)
> > +{
> > +     u8 hi, lo, hi2;
> > +     int retries =3D 3;
> > +
> > +     if (fan_rpm_unlatched) {
> > +             /*
> > +              * Not latched, so the LSB-first order is not needed:
> > +              * read MSB, LSB, MSB and retry until the MSB is stable
> > +              */
> > +             do {
> > +                     if (!acpi_ec_read(offset + 1, &hi) ||
> > +                         !acpi_ec_read(offset, &lo) ||
> > +                         !acpi_ec_read(offset + 1, &hi2))
> > +                             return false;
> > +             } while (hi !=3D hi2 && --retries);
> > +
> > +             if (hi !=3D hi2)
> > +                     return false;
> > +     } else {
> > +             if (!acpi_ec_read(offset, &lo) || !acpi_ec_read(offset + =
1, &hi))
> > +                     return false;
> > +     }
> > +
> > +     *rpm =3D (hi << 8) | lo;
> > +     return true;
> > +}
> > +
> >  static int fan_get_speed(unsigned int *speed)
> >  {
> > -     u8 hi, lo;
> > +     unsigned int rpm;
> > +     u8 lo;
> >
> >       switch (fan_status_access_mode) {
> >       case TPACPI_FAN_RD_TPEC:
> >               /* all except 570, 600e/x, 770e, 770x */
> >               if (unlikely(!fan_select_fan1()))
> >                       return -EIO;
> > -             if (unlikely(!acpi_ec_read(fan_rpm_offset, &lo) ||
> > -                          !acpi_ec_read(fan_rpm_offset + 1, &hi)))
> > +
> > +             if (unlikely(!fan_read_rpm(fan_rpm_offset, &rpm)))
> >                       return -EIO;
> >
> >               if (likely(speed)) {
> > -                     *speed =3D (hi << 8) | lo;
> > +                     *speed =3D rpm;
>
> Hi,
>
> What I'd like to see is a two patch series. First change refactors the
> existing code and then only in the second one add the new stuff to better
> differentiate these two from each other.
>
> --
>  i.
Sure, I'll split it into a refactor patch and the X9 change and send v3.
>
> >                       if (fan_speed_in_tpr && *speed !=3D 0)
> >                               *speed =3D FAN_CLOCK_TPM / *speed;
> >               }
> > @@ -8238,7 +8278,8 @@ static int fan_get_speed(unsigned int *speed)
> >
> >  static int fan2_get_speed(unsigned int *speed)
> >  {
> > -     u8 hi, lo, status;
> > +     unsigned int rpm;
> > +     u8 lo, status;
> >       bool rc;
> >
> >       switch (fan_status_access_mode) {
> > @@ -8246,14 +8287,16 @@ static int fan2_get_speed(unsigned int *speed)
> >               /* all except 570, 600e/x, 770e, 770x */
> >               if (unlikely(!fan_select_fan2()))
> >                       return -EIO;
> > -             rc =3D !acpi_ec_read(fan_rpm_offset, &lo) ||
> > -                          !acpi_ec_read(fan_rpm_offset + 1, &hi);
> > +
> > +             rc =3D !fan_read_rpm(fan2_with_own_rpm_reg ? fan2_rpm_off=
set : fan_rpm_offset,
> > +                                &rpm);
> > +
> >               fan_select_fan1(); /* play it safe */
> >               if (rc)
> >                       return -EIO;
> >
> >               if (likely(speed)) {
> > -                     *speed =3D (hi << 8) | lo;
> > +                     *speed =3D rpm;
> >                       if (fan_speed_in_tpr && *speed !=3D 0)
> >                               *speed =3D FAN_CLOCK_TPM / *speed;
> >               }
> > @@ -8873,6 +8916,8 @@ static const struct attribute_group fan_driver_at=
tr_group =3D {
> >  #define TPACPI_FAN_DECRPM    0x0020          /* For ECFW's with RPM in=
 register as decimal */
> >  #define TPACPI_FAN_TPR               0x0040          /* Fan speed is i=
n Ticks Per Revolution */
> >  #define TPACPI_FAN_NOACPI    0x0080          /* Don't use ACPI methods=
 even if detected */
> > +#define TPACPI_FAN_2REG              0x0100          /* Fan2 RPM in EC=
 regs 0x82/0x83, no fan select */
> > +#define TPACPI_FAN_UNLATCH   0x0200          /* RPM registers are not =
latched */
> >
> >  static const struct tpacpi_quirk fan_quirk_table[] __initconst =3D {
> >       TPACPI_QEC_IBM('1', 'Y', TPACPI_FAN_Q1),
> > @@ -8908,6 +8953,8 @@ static const struct tpacpi_quirk fan_quirk_table[=
] __initconst =3D {
> >       TPACPI_Q_LNV3('R', '0', '0', TPACPI_FAN_NOACPI),/* E560 */
> >       TPACPI_Q_LNV3('R', '1', '2', TPACPI_FAN_NOACPI),/* T495 */
> >       TPACPI_Q_LNV3('R', '1', '3', TPACPI_FAN_NOACPI),/* T495s */
> > +     TPACPI_Q_LNV3('N', '4', 'D', TPACPI_FAN_2REG | TPACPI_FAN_UNLATCH=
),     /* X9-14 Gen 1 */
> > +     TPACPI_Q_LNV3('N', '4', 'C', TPACPI_FAN_2REG | TPACPI_FAN_UNLATCH=
),     /* X9-15 Gen 1 */
> >  };
> >
> >  static int __init fan_init(struct ibm_init_struct *iibm)
> > @@ -8959,6 +9006,12 @@ static int __init fan_init(struct ibm_init_struc=
t *iibm)
> >               tp_features.fan_ctrl_status_undef =3D 1;
> >       }
> >
> > +     if (quirks & TPACPI_FAN_2REG)
> > +             fan2_with_own_rpm_reg =3D true;
> > +
> > +     if (quirks & TPACPI_FAN_UNLATCH)
> > +             fan_rpm_unlatched =3D true;
> > +
> >       if (quirks & TPACPI_FAN_NOACPI) {
> >               /* E560, T495, T495s */
> >               pr_info("Ignoring buggy ACPI fan access method\n");
> > @@ -8993,9 +9046,16 @@ static int __init fan_init(struct ibm_init_struc=
t *iibm)
> >                       if (res >=3D 0 && speed !=3D FAN_NOT_PRESENT) {
> >                               /* It responded - so let's assume it's th=
ere */
> >                               tp_features.second_fan =3D 1;
> > -                             /* fan control not currently available fo=
r ns ECFW */
> > -                             tp_features.second_fan_ctl =3D !fan_with_=
ns_addr;
> > -                             pr_info("secondary fan control detected &=
 enabled\n");
> > +                             /*
> > +                              * fan control not currently available fo=
r ns ECFW,
> > +                              * and not needed with 2REG: one write dr=
ives both fans
> > +                              */
> > +                             tp_features.second_fan_ctl =3D !fan_with_=
ns_addr &&
> > +                                                          !fan2_with_o=
wn_rpm_reg;
> > +                             if (tp_features.second_fan_ctl)
> > +                                     pr_info("secondary fan control de=
tected & enabled\n");
> > +                             else
> > +                                     pr_info("secondary fan detected\n=
");
> >                       } else {
> >                               /* Fan not auto-detected */
> >                               tp_features.second_fan =3D 0;
> >



--=20

Regards,

      Vishnu Sankar
