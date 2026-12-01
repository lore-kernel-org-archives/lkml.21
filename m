Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796117182;
	b=Qy9bDTQR+cBIci2QTNy/3LvaeSiJL5FH3hbBcE1z8PeOdyhXieW2twCPcCvYAHp4RxAa
	 9YetnYPZXcf3EyYflZZl8ShdCekIw8QweHBBoMovVjbp3KowkpuNnx3YAMmwQEzkr5O9Y
	 Mm9eQOfkAJWKOLqNkMRd5odjosEL4b9f5gm0F9Wu0cMR8XPx0tcZVyZxuJLYbNg43EKmU
	 4wdLCCYrXes8xZnWDBG6zrr5PEhnBrHG5+UXGVkL8QLySv2Ei+Qct+E3FslojtdtH+3S0
	 jAZ9BcXvnG6+go0yN3GWRYWyjQhYzYh8PgairbaiLkmXdstEzpF9WE75wx+qVdKlBQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9BHYLSOPMz3LMcmBsNo5j8N2zrhS8Ra9ReUD/bxRZCo=;
	b=NWx+r75bWaGcGb6PJr1m0jaNsDW4Xon433ugxtcB6AyHk6NKnd683xwM6AHZuFoPPl83
	 TgwVKLnlPgJIc81mx08daysORwK4ZrgQ84PCOGNXE+PeQSxufmsuUqmajtQlR8eFKanRd
	 BWyaDe0YdKEAvFORnI9I5OGcpn0165F2ORbsjlNLAUG5ctUAyEUSr3cKbQYDBxdZnMJZ8
	 V279SWklm/HXgeNNt+49Xv9PQn8EsDsROAAFCVsTgIPnNSwVeTW7jf81YX63X8TsNNuYP
	 OoDxeBSb3O5578CSxIH2VIQYfKQlhgjWBzL14MIxRTq1eCU3mFgU/8ZOquLLCzrb2Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvmTnEMZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F3FF606A689
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F3FF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvmTnEMZ
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so232247a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:26:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796117177; cv=none;
        d=google.com; s=arc-20260327;
        b=ZKpmjPOKRDIboJJHP7wnYwnN5WktdVHQ7bv+AwL+N1IKSlyGmyw2Ia6B42qos9EZik
         M0ckigpu5MW8BdasYMCvJOLqM49QHx7aXqkmOejUpkLBi4nuHmATFCMSSKdyohyxPNe0
         ItvYvGPUcyDxRBnQsTTFuhsWSOXdxCDZODxjEHMZyumjUbAUH2gO2K8eGDT6yqvvN6o0
         sxiHSaOTh5O1YWQ10nxbA3N35bLgQp6uYiZSrxqxs30nBoCaPBwkQF7kdF8Hj8Wi0r9N
         4LMSex74TBP0kQjCvIPW9HVg6f19RgMq548Qdc6IZi4B2v7YhIZQqdeWcTEN+kyzu3m/
         SNoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9BHYLSOPMz3LMcmBsNo5j8N2zrhS8Ra9ReUD/bxRZCo=;
        fh=vekxblBH2whis8WNkHayB5A7orJoVkmbcBYBnArlJzM=;
        b=UHr1IfbgLjrkpSpR+ip/tOJLb6wGrHNx7toCu3lnwj3qJmOn6GnNMgokjMnsq6fN32
         8DW9d7irx/myCLylBVeC3Y2WNhUR8h/HZ2qbLsSWjeGd9QZqDFAPYQwm4cjduQDuH7LM
         CitzdNX5ogasqvOyrATUjO4pjAoCiGAUvPWQ9ZbNugFbodPAorPeicLhH9cIA5jb6zpT
         vH1Fs/I84ijZRpUduX6Rc+RjWqplYv2/LpzGM3PU2qLMpfE1ZZwb6exlauGuDq+xxLke
         EZhcwoRgic271f3GNsRfAQgJFwuosvFXyn4sdXrmgM1bRFcUzF30U3fK+0r5I02sniiT
         xeRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117177; x=1796721977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9BHYLSOPMz3LMcmBsNo5j8N2zrhS8Ra9ReUD/bxRZCo=;
        b=ZvmTnEMZ/mvTbj1G9z8B1VQOOrUJvdYXm9fuGLlvcEkURgVdNjb3K0elKlus8bNJRM
         aL6ZNuL2+Rrl53r291lu+n9FE12ml+WD6xjqBjLcoQ124ev/mSuujxYV9Jpon1El289p
         9nry7/B9je3PCCab+DLmqmx97Y4FrJyXrdXHqCB1hZOJuIdLDTVlMi/EnSQJ4o6JtUSW
         VedrlSblXfVcdn/4Lmo0pdzSxfO/B2In2lMGbrKblxrqN0J++sxUeRZ15nRUdtBcNVog
         61ofKiBcQMsznosQaAUswzxJ0AAGT2fhOM1YtTKfhBphYC7Nn3HOdk5IEuMT6IgBRope
         pd2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117177; x=1796721977;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9BHYLSOPMz3LMcmBsNo5j8N2zrhS8Ra9ReUD/bxRZCo=;
        b=Fl8ZgTPLmEjtwuV5t80FTn02U7dDM2ezprYL3XJSjNimL8JA64xAp39SNKVVT7UEOj
         Ugnh0mmr4ZTBt83Uxfsczo9dWvQREa/MKF6vqed8IHSebnG6ObuP47gf2Rsu0RFyF8+M
         hi4jJnUiSuOYit1kN1IhaeCI+4jQ7ncjoyFsLGvhG4lWXqvTO5UXesMSd6d4HdaQBJ/I
         7V8g8wMHMgvBWAstCVSpDP7pNYXkJ+Zs87TaSgx8lGppWycEkR/6+RgAnkDWn8vzPULh
         SAyUSwGXMaRm/q49+7U+zucA+lwJwEYuuTIMU1YcmwqimClDigoyZ8h+DPt8cMsXVZZc
         vv/A==
X-Forwarded-Encrypted: i=1; AL+hErFCAAIcKU3VaxFDDsIq+t7BaqiXW8pOWVgGeEdZdCTx7EgO7z13Tb/epJV6oahO9Vi7nXC2rMP+4+8s7/w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KQGG9eLv12pEcOy18MeKbrlnYLS+U4aGafEJXJTOe/HAYQELY
	dIHPLNbP3A0qkNb03evEK7wYkYYbiZwJ/TD66j2oLi+OQRbH3UqtHwAe/EgR+QuwGQigEYdOM8D
	MwG9sRsJZzEzH/36AMIRDwHhCl1O7kFvSINlE/t8=
X-Gm-Gg: AZFdTZeyv/M32sZb5swn/W+7qg3WLSQ9pzZ/nwaF/NTw7UN8rGGgpOGrtwQJSaKq3lD
	YIfRNw6F0Nur81GHaIvaOKIAyJcgsIl+UdxQ3rpNNZZWQmp7lvZDTrB0yuwNQPbh8uPbO1yqUwQ
	DiG9C1mNjMrF5VUk4l2RRE4Rw7oXfOJZvNgOz7b1b9r0okrETI+kYaTdl+GOH1InAVuEaoUG+mi
	rFPQVH50A2nBBH8EvlN8q5RrQZTco6LXTqUSKt5xrAg/F2ZBjCQA6a0+jGdQpAICOMl7Ka2S3+K
	EbJ+jqxrjtqhjv1XNKDYv3hb9Gh+eiHzMO+pjhJ26I65xeXwbO2OtnDCRtE59o0hYmDcTfvNF2h
	pCbe9o1MeYhYCUD2NKMh+2jFqeYLF1Mf1AcMo/Enw3aWNjP01LvjcXA7pC2iMyJEZXQ==
X-Received: by 2002:a05:6402:51d0:b0:6bb:2576:13a3 with SMTP id
 4fb4d7f45d1cf-6bb257619a8mr14312184a12.6.1796117177231; Tue, 01 Dec 2026
 01:26:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+m4KrDEqZ9zRUsTTEfPNbLu2jF5XUF=u30tKE4_Z98C594nPw@mail.gmail.com>
 <CA+m4KrC3o4oaxYxm_BAhBoRmb8n6bfaub7+W5stkYBX1-3N70g@mail.gmail.com>
In-Reply-To: <CA+m4KrC3o4oaxYxm_BAhBoRmb8n6bfaub7+W5stkYBX1-3N70g@mail.gmail.com>
From: Pengyu Luo <mitltlatltl@gmail.com>
Date: Tue, 1 Dec 2026 17:25:26 +0800
X-Gm-Features: Aa3M54rLU2VSqJLFx3fOwS-AwJ_btwzxvRzd0U_SoQ4NLzw2IEUoD4RPkFGGshs
Message-ID: <CAH2e8h6A+APZ8ohUjN5YqRum11NgPdon3WBexkGhi+D1AirfvQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] usb: typec: ucsi: gaokun: Distinguish empty
 updates from EC errors
To: getfeus@gmail.com
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:42=E2=80=AFPM <getfeus@gmail.com> wrote:
>
> A failed port-register read returns the same sentinel as an empty update
> mask. The USB notification handler then acknowledges an update even
> though it has no valid register contents. Refresh also overwrites the
> port count that bounds the array allocated at probe.
>
> Check the initial port count against the register layout and retain that
> count for the lifetime of the device. Reject inconsistent counts and
> out-of-range mask bits before updating a port. Return a connector number
> for a valid update, zero for an empty mask, or a negative error.
>

This is a quick review, I will conduct a full review later when I am free.

You hardcoded the number of ports as 2 in the main EC module

https://lore.kernel.org/platform-driver-x86/CA+m4KrC4-oEkg2_+_B=3Dkn5ObqAd1=
ZB+f+hpe53Cmqx47LHnGDQ@mail.gmail.com/

Inconsistent with here. Should we change the logic in the ucsi module?
Either hardcode or reading from registers.

> Keep the empty acknowledgment for a genuine USB event. When handling a
> connector timeout, consume an update only if it belongs to that connector=
.
>
> Fixes: 00327d7f2c8c ("usb: typec: ucsi: add Huawei Matebook E Go ucsi dri=
ver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
> ---
> Changes in v2:
> - Add Cc: stable@vger.kernel.org, as requested by Heikki Krogerus.
>
>  drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 55 +++++++++++++--------
>  1 file changed, 35 insertions(+), 20 deletions(-)
>
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 56f8bbab9..d4c66de48 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -273,23 +273,29 @@ static void gaokun_ucsi_port_update(struct
> gaokun_ucsi_port *port,
>         spin_unlock_irqrestore(&port->lock, flags);
>  }
>
> -static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec)
> +/* Return a one-based connector number, zero for an empty mask, or an er=
rno. */
> +static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec, int expected)
>  {
> -       struct gaokun_ucsi_reg ureg;
> +       struct gaokun_ucsi_reg reg;
>         int ret, idx;
>
> -       ret =3D gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
> +       ret =3D gaokun_ec_ucsi_get_reg(uec->ec, &reg);
>         if (ret)
> -               return GAOKUN_UCSI_NO_PORT_UPDATE;
> +               return ret < 0 ? ret : -EIO;
> +       if (reg.num_ports !=3D uec->num_ports)
> +               return -EIO;
>
> -       uec->num_ports =3D ureg.num_ports;
> -       idx =3D GET_IDX(ureg.port_updt);
> +       if (!reg.port_updt)
> +               return 0;
> +       if (reg.port_updt & ~(BIT(reg.num_ports) - 1))
> +               return -EPROTO;
>
> -       if (idx < 0 || idx >=3D ureg.num_ports)
> -               return GAOKUN_UCSI_NO_PORT_UPDATE;
> +       idx =3D expected >=3D 0 ? expected : GET_IDX(reg.port_updt);
> +       if (idx < 0 || idx >=3D uec->num_ports || !(reg.port_updt & BIT(i=
dx)))
> +               return -ENODATA;
>
> -       gaokun_ucsi_port_update(&uec->ports[idx], ureg.port_data);
> -       return idx;
> +       gaokun_ucsi_port_update(&uec->ports[idx], reg.port_data);
> +       return idx + 1;
>  }
>
>  static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
> @@ -324,20 +330,20 @@ static void gaokun_ucsi_handle_usb_mode(struct
> gaokun_ucsi_port *port)
>         gaokun_ec_ucsi_pan_ack(uec->ec, port->idx);
>  }
>
> -static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec)
> +static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec, int expe=
cted)
>  {
> -       int idx;
> +       int num;
>
>         if (!uec->ucsi->connector) { /* slow to register */
>                 dev_err_ratelimited(uec->dev, "ucsi connector is not init=
ialized yet\n");
>                 return;
>         }
>
> -       idx =3D gaokun_ucsi_refresh(uec);
> -       if (idx =3D=3D GAOKUN_UCSI_NO_PORT_UPDATE)
> -               gaokun_ec_ucsi_pan_ack(uec->ec, idx); /* ack directly if =
no update */
> -       else
> -               gaokun_ucsi_handle_usb_mode(&uec->ports[idx]);
> +       num =3D gaokun_ucsi_refresh(uec, expected);
> +       if (!num && expected =3D=3D GAOKUN_UCSI_NO_PORT_UPDATE)
> +               gaokun_ec_ucsi_pan_ack(uec->ec, GAOKUN_UCSI_NO_PORT_UPDAT=
E);
> +       else if (num > 0)
> +               gaokun_ucsi_handle_usb_mode(&uec->ports[num - 1]);
>  }
>
>  /*
> @@ -366,10 +372,13 @@ static void
> gaokun_ucsi_handle_no_usb_event(struct gaokun_ucsi *uec, int idx)
>  {
>         struct gaokun_ucsi_port *port;
>
> +       if (idx < 0 || idx >=3D uec->num_ports)
> +               return;
> +
>         port =3D &uec->ports[idx];
>         if (!wait_for_completion_timeout(&port->usb_ack, 2 * HZ)) {
>                 dev_warn(uec->dev, "No USB EVENT, triggered by UCSI EVENT=
");
> -               gaokun_ucsi_usb_notify_ind(uec);
> +               gaokun_ucsi_usb_notify_ind(uec, idx);
>         }
>  }
>
> @@ -383,7 +392,7 @@ static int gaokun_ucsi_notify(struct notifier_block *=
nb,
>         switch (action) {
>         case EC_EVENT_USB:
>                 gaokun_ucsi_complete_usb_ack(uec);
> -               gaokun_ucsi_usb_notify_ind(uec);
> +               gaokun_ucsi_usb_notify_ind(uec, GAOKUN_UCSI_NO_PORT_UPDAT=
E);
>                 return NOTIFY_OK;
>
>         case EC_EVENT_UCSI:
> @@ -411,8 +420,14 @@ static int gaokun_ucsi_ports_init(struct gaokun_ucsi=
 *uec)
>         int i, ret, num_ports;
>         u32 port;
>
> -       gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
> +       ret =3D gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
> +       if (ret)
> +               return ret < 0 ? ret : -EIO;
>         num_ports =3D ureg.num_ports;
> +       if (!num_ports || num_ports > ARRAY_SIZE(ureg.port_data) / 2)
> +               return -EINVAL;
> +       uec->num_ports =3D num_ports;
> +
>         uec->ports =3D devm_kzalloc_objs(dev, *uec->ports, num_ports);
>         if (!uec->ports)
>                 return -ENOMEM;
>

You don't need to quote and reply to the last message.

Best wishes,
Pengyu

>
> On Mon, 30 Nov 2026 07:41:58 -0600, getfeus@gmail.com wrote:
> > Hi,
> >
> > Changes in v2:
> > - Add Cc: stable@vger.kernel.org to both patches, as requested by
> >   Heikki Krogerus. No code changes.
> >
> >
> > On the Huawei MateBook E Go the EC reports UCSI connector changes (0x21=
)
> > and USB port updates (0x22) on the same threaded IRQ. The connector
> > callback currently waits up to two seconds for an event that this IRQ
> > thread would dispatch. Also, a failed port-register read is handled lik=
e
> > a valid empty mask and can generate a PAN acknowledgment.
> >
> > Patch 1 validates the EC reply before selecting a port or sending an
> > acknowledgment. Patch 2 moves the missing-event recheck to per-connecto=
r
> > delayed work. A real USB update retires only the matching recheck. The
> > existing two-second interval and the first-set-bit policy for a real US=
B
> > event are preserved.
> >
> > The IRQ wait and the mutable port-count bound were also raised in this
> > earlier review:
> > https://lore.kernel.org/r/20260607214621.9586A1F00893@smtp.kernel.org
> >
> > Testing was done against usb-next, building an arm64 Image and modules
> > at each commit. To exercise the firmware-facing behavior without moving
> > cables, substitute the D3 register reply at gaokun_ec_ucsi_get_reg()
> > and capture the connector argument to gaokun_ec_ucsi_pan_ack(). For a
> > two-port reply, use update mask 01 and port data 04 00 02 00. Queue a
> > right-port connector change and let the timeout expire: there should be
> > one D3 read and no D2 write. Next deliver a real 0x22 with update mask
> > 02 and port data 04 00 09 19: the driver should process the right port
> > and request an ACK for port index 1. A valid zero mask on a real 0x22
> > retains the no-port ACK. These cases replay EC outputs on the host and
> > observe the resulting firmware inputs. They do not emulate the EC's
> > decision to generate a new interrupt.
> >
> > The two patches use the existing EC API. The separate EC transport fix
> > is needed for the parent to report all short I2C transfers reliably.
> > This series does not add speculative firmware ACKs or change DP trainin=
g.
> > The isolated series has been tested in host-side replay. System suspend
> > and resume on hardware remain unverified.
> >
> > OpenAI Codex assisted with source inspection, the fixes, regression tes=
ts
> > and drafting this series.
> >
> > Thanks,
> > Lee Youngjoon
> >
> > Lee Youngjoon (2):
> >   usb: typec: ucsi: gaokun: Distinguish empty updates from EC errors
> >   usb: typec: ucsi: gaokun: Defer missing USB events per connector
> >
> >  drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 138 ++++++++++++--------
> >  1 file changed, 85 insertions(+), 53 deletions(-)
> >
> >
> > base-commit: 90d6263e867be7089b3d3323bef8d2accd327c77
