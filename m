Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901143;
	b=aSIEUZlPIShRkZsMRV3RfpkAonzHWQaVz4slqG5bYBFvjtO9h8S92p0vf9eiprYBzQP/
	 BiXUBSGd5OfakH5KhE876M924W3zzBHL0W7DJEx9J45ckqovpvahW7ZQ5y4RsKMISD3FG
	 sZVXI+ym4Reb94pJ5D6oZOUBDh6Va61xFtxn6P48FKFcpcHhKPPvVSpqDkKcp41kCnrDt
	 pKYsqNJZd8cCfBIb0YIpmDMXOPzhV/UMuMhBlJXQ+ACdj/rL5mL3YotLbb8i8ttKZwull
	 CofDtn1LUuo/0pPYyF8qUfadqNrSIfyR7WrTiUiqY71DjE0HBPqBEOL4rDETE9Pow8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v6tLX0Zs59pKU5ctAea9K45VA2HHbSslOXySRFgWECg=;
	b=4/LTVc6lG5yD2huDE4yU/jINXjfKOhcWwMuQy9NZxaSo4QEp98IJGgb6jbrGdWciGTjv
	 pgIwOFRztpYknDwqeutoG2i3tzFyqyFkz+z00/xXza8lbzekOo0+O/D2tvxPNgqHHdyPA
	 b5mnLn9+eAu0GX7baLsb38Q4J0HDZU0BSTyL1JnvK2n83HYfCDLRjRALtxxTGS9mlgVD6
	 Km3M4ZntaaqUUR0l0t+A/zKeU8wb+sqBshGgnrRMUic4ga4OELCLtRz/CXRInICjY1EyB
	 mZMll3zg/nFLNv1ufQ8dwRhpIprfHVeKlIWvJDhdVaVlUoyi0/G3o+Laq+epB06p/0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoG+Dpqy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED55606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ED55606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoG+Dpqy
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55cd0253b67so2516151cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:12:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796901142; cv=none;
        d=google.com; s=arc-20260327;
        b=AJ1jpbvI0Imkipiiz+8uaGd1k8Axtgxh42kSI0gv9S8Tt+rqLbADvCRF5b6WZCg6BW
         44FwgLdvJ8nqhQ/416ocs1lOdyTbN1J4B3rQv5uazKvfYnXS1yzh1zsFmmsrCgTjcDaV
         gRYloFwIkO8zgwIbTaqFX5hjjekfcf/r6CIzwAbt/vkbnsu41IGTtUZ3p3qtwBYpmkaY
         EaVNppeKdlWxGR8mB4JbbMEHDspOd5yQXI6nfGW+RfNGhXD5boiiIBJ9bPlOB7lFGT60
         /5oXP7VI8SfzHD36JPPYEe95JP2rsXtHGLeoeiXR8IWf8KP9HlAZV1IaM4kIkanov6br
         5Iew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v6tLX0Zs59pKU5ctAea9K45VA2HHbSslOXySRFgWECg=;
        fh=jJHtDfABU5VSccu+SgoargTrCObJ9MuMyzcv2Wo8bnM=;
        b=pJOC8dkWYt6vSYMzvxmnL/INBw3pcLUHv/rZJB8xLWcThurkFS5Rgch3aq9hCyIV6E
         qVRrb0tLH0aNX2t+E9faWP4ubNpNl0OaIhNS0cCu5oocU6z1BvXrus9v0QRY+F6DLSyY
         2GOe6f4klCwhx1LJ8FuJOwTGRB218yr0ZwsmB2IJOPo6+LLWcKMCEzkoUSFH8g3hmgKE
         YjzOhyfjqtNKN6buihPMr0BokzxQkLYIMZ1biEeuAvCHISnYDaS0oyZPpDOzNmMmGvae
         MwfVk3Frg7APnr+sTuIsGQQrPOzIcxAIe0mywg4fUrD3I3y/2ikk2xI7G0huHuNbo543
         BM0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901142; x=1797505942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v6tLX0Zs59pKU5ctAea9K45VA2HHbSslOXySRFgWECg=;
        b=zoG+DpqyEeH2ELKFMUsxmebdXlZ2VUMH0wJ+1XZmZhJiaqXjKNzjZqKsudVJ/UTInl
         y/w9wQWmONZvveJ6oXp7uVZBXrDX8M/QZSqM0PvFCOFrHqzZ9+UPoXRT2Y0Srns7/+Uj
         n0j15yCU1oHfcbbIo7Cj6kiRsqvEC3u2wRwwkzA7ypO9uZ8FI/LW5VzbX32fHiwIghSv
         he825ceOlQ2aca/scTl3NcQfVte7Do28360II6QmK32LJOZDJdptxr369JxJ8BNwg+Vj
         Fj6X2ZW7y88dhJUNrPzsrYcwZVWh7aexe1THoW/xo95iyQPesLDaZpRPuGxx52pG3Idm
         z1Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901142; x=1797505942;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v6tLX0Zs59pKU5ctAea9K45VA2HHbSslOXySRFgWECg=;
        b=TrGHYQUklmSc7+ZcsVh5rjsUCEqdvlmmjLyBcAJLXZVTQztpq5GmPJLhbRwoPIROU6
         nLaxVZg1jrHJTCLXR87eo0D9nvSe7ahaQ2fiOMZjINLLLKM0KNbQ/zf5Siz57880yqWu
         yw9/ejowdgPh15Y0Pf/iA5v9C05sWQq4w6kPWbmW5aLSD7+vYZHpXYOa0jPQU5lwgyZ5
         EEgmHHTxUzW6wjJ3vpYfU5d3QUSDiOvZkagUY6SkgJ30DgFRhELDTk5h41ceBXlA87oo
         EnnOfyhgqVCvv4ECAPnnkL1XMOhgPsZM5YgVibt3SCZxEXoIk8UFbZYN/p9+drYWWcl3
         hXsg==
X-Forwarded-Encrypted: i=1; AL+hErETFGuVK5hwyIexXkstsNHtn6VqjcYg/pwSVH91XyYxQjeeGjdGxuldfMrpCxmb5xBGkSX3EHqaB1QtKGI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BaLCnammI+YvGterNbOmIA29gz9wr4oFxehlJ2YZY9C8iJuOg
	lbWl3V/DeH+/yFs20oOx8SAptbfd1pqzc/ZK0BzpSIhJSxog7IBjs3kh1dH6X8tmJe8mp6K9QiD
	P2FNir8LAtN+K5WpVEl1YoIC/o2GCSa0=
X-Gm-Gg: AZFdTZfRTg6nrEgJ/gA6/C2UhEYHexN18FX+6bKLr0DrlhCnsowQ3oQfnB/NyRzGclm
	06DZCyuimsPy6XRUcjJKDoFzI+B1BxLiN9CnlsxZpHKjNoStIA467jdxXgs6gn8UjPxMFQNdqUD
	r+RNQsiG3AvDIyEh7HM/bm5h3v27UcochEE/T8O16w0FaryftLObJkTeS/25t/GC2YOFOV2jCzx
	6rAXyN1kzbqgDJzVHA6cufDVvQR9vrpkyCmpYGjvUbW3XSnPqW9RB7cUBwUBwbtUu3wJTSy0dr9
	uzYA7OmMMSMFALRQyGqBT7A9zKKwjsujQPuminDZ+Pxl0gwBPStxDl/jFlKjvwCKX9iTqgV1Xbn
	a+0KDTzPQdmcZ7wr6G0q8jm8kivKEQXAuxzUcShWjO1iFrKx8+Cu5bTyPjXc=
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id
 d75a77b69052e-55e7d98e219mr86469271cf.2.1796901142043; Thu, 10 Dec 2026
 03:12:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
 <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com> <axkeGUesWDN0TMXc@pluto>
In-Reply-To: <axkeGUesWDN0TMXc@pluto>
From: James B <jbuck2005@gmail.com>
Date: Thu, 10 Dec 2026 06:12:10 -0500
X-Gm-Features: Aa3M54q1jpxP2dECbxznkNA3uplTSoGwQOb7ty2NcN6yEZSXqRIhfLmntKHlMwU
Message-ID: <CAP_1ESepMWvu=JzXmC-tG49X7e_nmyrT_wBm8SDv0tYT2ZGB7A@mail.gmail.com>
Subject: Re: [PATCH RESEND 1/2] firmware: arm_scmi: sensors: Report a missing SENSOR_CONFIG_SET
To: Cristian Marussi <cristian.marussi@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
	James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

(resent as plain-test for archive)

Hi Cristian,

On Wed, Dec 09, 2026 at 04:23 AM, Cristian Marussi wrote:
> ...BUT if the protocol version is newer, since ths command is MANDATORY,
> 'leaving out' this command is not an option for the FW, i.e. the FW is
> out of spec if Version > 0x20000 and SENSOR_COFNIG_SET is missing,
> and this should be flagged and not simply workarounded silently, because
> in this way you potentially hide a FW problem.

Agreed, thanks for explaining.

> IOW while this fix certainly works, I think is the wrong one: you should
> return -EOPNOTSUPP based on the detected FW version, NOT by checking
> PROTOCOL_MESSAGE_ATTRIBUTES.
>
> If by any chance then someone reports that their FW is indeed failing
> anyway because is out-of-spec, an ad-hoc quirk could be needed, but this
> is not your case as of now right ?

Right. The firmware on my board (CIX Sky1, Orange Pi 6) reports version
1.0 of the sensor protocol, so a version check covers it. I have no
firmware that claims 2.0 or later without the command.

> ... this is the wrong Fixes tag since it refers to the SCMI HWON driver, =
not to
> the SCMI Sensor protocol that you are patching here.

v2 uses 7b83c5f41088 ("firmware: arm_scmi: Add SCMI v3.0 sensor
configuration support").

> Not sure that this is needed, the error is self-explaining and all of
> these ops usually can fail.

Dropped in v2.

I will send v2 of this patch on its own, since Guenter has already
applied 2/2.

Thanks,
James

On Wed, Dec 9, 2026 at 4:23=E2=80=AFAM Cristian Marussi
<cristian.marussi@arm.com> wrote:
>
> On Tue, Dec 08, 2026 at 03:26:52PM -0500, James Buck via B4 Relay wrote:
> > From: James Buck <jbuck2005+linux@gmail.com>
> >
> > SENSOR_CONFIG_SET was added in version 2.0 of the SCMI sensor
>
> Hi,
>
> > protocol. Platforms that implement an older version of the protocol,
> > or leave the command out, still get the request from
> > scmi_sensor_config_set() and fail it with whatever error their
> > firmware picks. Callers cannot tell that apart from a real failure to
> > configure a sensor.
>
> Indeed nobody checked if the command was supported on all version when
> this behavior was introduced, thanks, good catch...
>
> ...BUT if the protocol version is newer, since ths command is MANDATORY,
> 'leaving out' this command is not an option for the FW, i.e. the FW is
> out of spec if Version > 0x20000 and SENSOR_COFNIG_SET is missing,
> and this should be flagged and not simply workarounded silently, because
> in this way you potentially hide a FW problem.
>
> >
> > That matters since scmi-hwmon started to enable every sensor with
> > SENSOR_CONFIG_SET at probe and to drop the ones where that fails: on
> > such a platform it now drops all of them.
> >
> > Ask the platform once, with PROTOCOL_MESSAGE_ATTRIBUTES, whether it
> > implements SENSOR_CONFIG_SET, and return -EOPNOTSUPP from
> > scmi_sensor_config_set() without sending anything when it does not.
>
> IOW while this fix certainly works, I think is the wrong one: you should
> return -EOPNOTSUPP based on the detected FW version, NOT by checking
> PROTOCOL_MESSAGE_ATTRIBUTES.
>
> If by any chance then someone reports that their FW is indeed failing
> anyway because is out-of-spec, an ad-hoc quirk could be needed, but this
> is not your case as of now right ?
>
> >
> > Fixes: 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they can b=
e read")
>
> ... this is the wrong Fixes tag since it refers to the SCMI HWON driver, =
not to
> the SCMI Sensor protocol that you are patching here.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: James Buck <jbuck2005+linux@gmail.com>
> > ---
> >  drivers/firmware/arm_scmi/sensors.c | 12 ++++++++++++
> >  include/linux/scmi_protocol.h       |  3 ++-
> >  2 files changed, 14 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/firmware/arm_scmi/sensors.c b/drivers/firmware/arm=
_scmi/sensors.c
> > index 8cc78393c..6ff377e35 100644
> > --- a/drivers/firmware/arm_scmi/sensors.c
> > +++ b/drivers/firmware/arm_scmi/sensors.c
> > @@ -216,6 +216,7 @@ struct scmi_sensor_update_notify_payld {
> >  struct sensors_info {
> >       bool notify_trip_point_cmd;
> >       bool notify_continuos_update_cmd;
> > +     bool config_set_cmd;
> >       int num_sensors;
> >       int max_requests;
> >       u64 reg_addr;
> > @@ -809,6 +810,9 @@ static int scmi_sensor_config_set(const struct scmi=
_protocol_handle *ph,
> >       if (sensor_id >=3D si->num_sensors)
> >               return -EINVAL;
> >
> > +     if (!si->config_set_cmd)
> > +             return -EOPNOTSUPP;
> > +
>
> Use ph->version as said above to return
>
> >       ret =3D ph->xops->xfer_get_init(ph, SENSOR_CONFIG_SET,
> >                                     sizeof(*msg), 0, &t);
> >       if (ret)
> > @@ -1164,6 +1168,14 @@ static int scmi_sensors_protocol_init(const stru=
ct scmi_protocol_handle *ph)
> >       ret =3D scmi_sensor_attributes_get(ph, sinfo);
> >       if (ret)
> >               return ret;
> > +
> > +     /*
> > +      * SENSOR_CONFIG_SET only exists from version 2.0 of the protocol=
,
> > +      * so ask the platform whether it implements it.
> > +      */
> > +     sinfo->config_set_cmd =3D
> > +             !ph->hops->protocol_msg_check(ph, SENSOR_CONFIG_SET, NULL=
);
> > +
>
> ...so this is not needed.
>
> >       sinfo->sensors =3D devm_kzalloc_objs(ph->dev, *sinfo->sensors,
> >                                          sinfo->num_sensors);
> >       if (!sinfo->sensors)
> > diff --git a/include/linux/scmi_protocol.h b/include/linux/scmi_protoco=
l.h
> > index 3f7cc35eb..c64803863 100644
> > --- a/include/linux/scmi_protocol.h
> > +++ b/include/linux/scmi_protocol.h
> > @@ -510,7 +510,8 @@ enum scmi_sensor_class {
> >   *                        supports it and if the @reading array size o=
f
> >   *                        @count entry equals the sensor num_axis
> >   * @config_get: Get sensor current configuration
> > - * @config_set: Set sensor current configuration
> > + * @config_set: Set sensor current configuration; returns -EOPNOTSUPP =
if the
> > + *           platform does not implement SENSOR_CONFIG_SET
>
> Not sure that this is needed, the error is self-explaining and all of
> these ops usually can fail.
>
> Thanks,
> Cristian
>
