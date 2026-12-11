Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796950709;
	b=qQqPUG+TPKRdQsSYvS8Ks1CIf2QcxKmUdOdbGSu8e67QGP38EGcbg5JoaGqoN9J/x4vD
	 N58cCL2e01ABDLR2OXhPm2X+XecAwbvi+oulQl8DDXTFcvKMw1E8I4QiNsy9ddHVKzKUL
	 PueTcK7hyW2ePd52PBXnQMIGiYuUSR1OeqIU/Il3uCdd69gLU1ssE8PSVsK5r0gU8dlW/
	 OwbkdY5F0dQ4IUTRWAnMatGNn5XlVfULf8N8POKTmHqB9qKh7ul8L6MxIJSTAeq2pl6Nh
	 xtEIZdxRs3V2ZBgqNBNw8SzrCkidNllOXltLbMNgiwFvCWXnR11IwGxb+ES2Mh0kiQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=G1/4m/TsN6mwzWoYWEN1JVSCGS/fAAqAS4c7rcpnBQs=;
	b=BkjpBdWgphl2k4yVYZ82Zq7PXTZlwoAmP399OPbuaOD/9ahhFseUNdeGRAIs/kVDgWKC
	 AfvTqxO6CVUshI8IXY4/Q8KEInodZnfnvwjM2sKQSW9EwY+IaQSaeg524YNn4f71IQkHM
	 fxeYcU5fgkipKshzJr2A8JHKscotq6z478O8GSFH65WimOnkoqnT2zachoi/P4RjwY7gI
	 hHKVJLpTaZheMZeEh3vORfUr7iV89trXmsSjyWPWUUX6JD6+V4nlzaR3Xc/s+UgFwO3LH
	 PlqmdsAVo4TstdkKMMtclCn4yLGKGqfHwQu4PsSyjUIyNAExYVmsJIpmMFXYc4acCOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0U3IO4B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364C5606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 364C5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0U3IO4B
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-6d290b10a35so207027eaf.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:58:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796950708; cv=none;
        d=google.com; s=arc-20260327;
        b=aKBD74GlSXX/51zOKGwv9KuSirfIGWmbb41imLTTCLSD+Mvsuw4UNi6j0+4WJRwCWr
         h0K1c9Oz/MD0spn9eU2cg2OMZNFGioyGpOLBfHV0xQcOsRVrVYIL5jyfHjosu//4dbEy
         fiGecvaR5n/RT6cpRKnmWMwcCVaMpmQzyq1Q0up/p2dalGsGQktj67NxBOOfhcpu9yDr
         7sb26SQWBrYVT/uvrXyVbzWQGKOYa6YEe+v5cM+hHOj5iwDEb+eTVaq5OV6P1wc/RAbX
         NE6W9gcVaOJKJm4b3YqwODGGTNlkzvS0qa20esnE1b3hHMQkcjPwsUg5H2XMZwGTtE6f
         J3zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=G1/4m/TsN6mwzWoYWEN1JVSCGS/fAAqAS4c7rcpnBQs=;
        fh=GwpbN3wKM+enU1PPmR6fX+ZTQWpkW55apc83HZ8oXTg=;
        b=ite3607xTdInd0FM9DrJIpV7irmtVJ1ELYo0L7HTe+1SubiBSlafqjy4U54fp4O4G5
         i+GlgeY7geKQJTcGKk/q5h7llOO+TFp5YwQWSfYPCQciCDvWW+S7h4irgmqg5dx/zlQC
         wRvTcBfwZR11qeTmu/hZYBoSutzejn+GH8kUjvTECbkZSSA0qN7Mb4F9IwCn4QFwOqzt
         WzK6ASBerJpo/svb6ZVTibfKMnI94/o6rPSPytn4B4ndG4q9cpkW9KSJElzhOBernT3X
         CdGNvliIOrsfK44Stl09Wn6u6T5Z0xsogz3uOeoqQN+bXwwbRKyvyGV9qHuItEFK7ark
         AYmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950708; x=1797555508; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1/4m/TsN6mwzWoYWEN1JVSCGS/fAAqAS4c7rcpnBQs=;
        b=E0U3IO4B229r1JDwNwq1SW737v+yrDxWz2D0QwURxUYgsWUlPbuNTr+uutMwF7n3cr
         kBD0bp5ph5FY+Tf5UC9WamhdVO2CG6ROtOjibhhXd42R0gogZH9ajnBOyL4OBrtguwNu
         cfE7ayB9uxIN3SNVM97w2r2mzvyG7wBvT7bwVYNyombDE3uU7d9JBmc25lkOBYB8oFLj
         VaiXjXVHcaqS24u0jPYHL1Prjsk0KxhHHD867C04hJPcYPReEaCJts5g5B/fYOw9VR9h
         URGn4W0BGmOU6dFvgJEV68xZZxzU3JuoYiqHC9hLibF9IQPKpe6888UnjPIv75tVzdf1
         OJsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950708; x=1797555508;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G1/4m/TsN6mwzWoYWEN1JVSCGS/fAAqAS4c7rcpnBQs=;
        b=TiEAQXbnyoJ/QNf/ebaqAOVMj9oS3H0MKJjvH+I9uQNX3yxh1ZcFtnbVbz0LCF5ssJ
         kQnWLI19MKYXMZGU9FKJc9nbqAwTgIamu0um4ZU8Li9loZOxvxjASwJWGVQ+hNDwQujY
         Cr1dID2ypq0qxAbI+wHJWB6+AUYG23/2gNbZjqvco+dbkvQ+9G4EijjnYm1jKLEGGOiM
         jtndGgKIg+LHEzVnQaCnuOFcsb64kuLClTqbnBP9kRC4G750E4/Im0bCeg5djfSTuEqt
         R5u77i9a36+etl79FYfHaeZ2rrJQhhod+MaMNK+ThUbQqKhArskXhsW9hnmXwk0j6WzP
         z64Q==
X-Forwarded-Encrypted: i=1; AL+hErHLSUbe72XiUDY+UrT8gyVPopTnrKGiVul2sZBgiY5L2+nofTPh49A2rNJ3Ou1h1VQiNJOQE5GkzFsPNCc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9brcHEX6dyczXD31XbeePz7VLTItJhAb4siWpwhhPn8XsJei4B
	44AFwM78Xbi2JQzF9ujR31S+Gj6R3cmD/H3cP9uxIqb5KYxML7rSyTB9WCPTGHyyPbNlykwX4+x
	vR7avisQsoDypzQGabyZfNGHXWT/wLF4=
X-Gm-Gg: AZFdTZcnuwZY2akMhy1aAls71Ld+i2SsfnxLizL9ea1Gzrfu0iCLjPvuYlfWff1YAAc
	SkfMM2q4TADdSIUNvDuO4B1/QJKqaYvo1+bpQ/DrIIUDon1TeMrzx5xUdCMLf/p4xzP3VCjDFqm
	ijEzrwmM9T/1xP9G8nZ1AQyEZEdtdsNBLU7/7QmX7UK0k8Fw9RnPpaFVc2FikJE6calRMIOEsUw
	v4P/sHb/zQk01V0Qr5R0fe9XYyyEkYWvdCNHiPWP247wfATCzC5kax3sDnfPpt4+9+wnKyXSsLV
	x10A5notgcgb0sWOx9eQStKno5rIhtmzU5WZ2u7yepXmEE2ltUKOXiBXSy1Iv1Bcon5oA3HTT8H
	pXFQHofpBlIBBEFNzLOJVKP8ShdLC2bgqNyyX0EBXCVz4dPJuI8IxpyL4Rs0oNCwZo3rYV+ES3f
	3DdpBqaB+zu6/ew03poxsAP765fdzbz5zmvT7WOlEw6OOt11JhPG5GPWu0hluwBvZpvGr5qA==
X-Received: by 2002:a05:6820:1c9a:b0:71b:7b70:6716 with SMTP id
 006d021491bc7-71c4cf8779cmr724274eaf.69.1796950708128; Thu, 10 Dec 2026
 16:58:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Santiago <farwayer@gmail.com>
Date: Fri, 11 Dec 2026 01:58:17 +0100
X-Gm-Features: Aa3M54oqJvKslW4wGHjo2x37m3MGRy8kNPfFlGKmdbP0LxmymGFT4YBXVH91LU8
Message-ID: <CAGR05a=P0OAJeM6C=eAmZRKyqE0SaaU2rx0JZF_Sz5RzE_RnEQ@mail.gmail.com>
Subject: thermal: qcom-spmi-temp-alarm: trip->priv overwrite keeps cooling
 maps from binding on GEN2 rev 2 and LITE zones
To: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, linux-pm@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Cooling maps on thermal zones of qcom-spmi-temp-alarm GEN2 rev 2 and
LITE peripherals do not bind to cooling devices that register after
the temp alarm probe.

Disclaimer: I am not a kernel developer and the problem was analyzed by
Claude Code, but it does look like this is exactly what happens.

The sequence is:

1. qpnp_tm_probe() calls devm_thermal_of_zone_register().
   thermal_of_populate_trip() sets trip->priv of each trip to the
   trip's device node.

2. While the zone registers, the thermal core tries to bind every
   cooling device registered so far. thermal_of_cm_lookup() matches
   the "trip" phandle of each cooling map against trip->priv:

        if (tr_np != trip->priv)
                continue;

   Cooling devices that already exist bind as expected.

3. qpnp_tm_probe() then calls qpnp_tm_init(). On GEN2 rev 2 and LITE
   peripherals, qpnp_tm_gen2_rev2_configure_trip_temps_cb() and
   qpnp_tm_lite_configure_trip_temps_cb() overwrite trip->priv with
   the stage index:

        trip->priv = THERMAL_INT_TO_TRIP_PRIV(chip->ntrips);

4. When a cooling device registers later, the thermal core runs the
   same lookup on the zone. trip->priv no longer points to the trip
   node, so no cooling map of the zone matches and the device is not
   bound. Nothing is logged.

Whether a cooling map binds thus depends on probe order.

The underlying problem is that trip->priv serves two different purposes
on these zones: thermal_of keeps the trip's device node in it for the
cooling map lookup, and the driver keeps its stage index in it for the
set_trip_temp callbacks.

I hit this on the ASUS Zenbook A16 (UX3607OA, Glymur) with
next-20261209:

1. PMH0104 I_E0 is one of the PMICs that supply the GPU (GX) rail.
   Under sustained GPU load it reaches its first alarm stage, so I
   bound the passive trip of pmh0104-i0-thermal to the GPU in a local
   DT change:

        &pmh0104_i0_thermal {
                trips {
                        pmh0104_i0_passive: trip0 {
                        };
                };

                cooling-maps {
                        map0 {
                                trip = <&pmh0104_i0_passive>;
                                cooling-device = <&gpu 3 3>;
                        };
                };
        };

2. The GPU cooling device registers after the temp alarm probe, so it
   is not bound to pmh0104-i0-thermal: the zone has no cdev entries.

3. Under load the alarm is raised and the GPU frequency does not drop.

4. Reloading the driver (modprobe -r qcom_spmi_temp_alarm; modprobe
   qcom_spmi_temp_alarm) works around it, since the GPU cooling device
   is already registered by then. The zone registers again, the GPU
   cooling device is bound to it (a cdev entry appears in the zone),
   and the GPU frequency drops whenever the alarm is raised.

Thanks,
farwayer
