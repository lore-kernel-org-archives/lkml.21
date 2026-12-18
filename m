Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617906;
	b=2NFwGzkPXK8lVcrJK+++VfInSy5Qm6Yb84QObaWfwirwRu/GlkppECWbros+ypm1+E+M
	 BEDhv2SMICywUrlu1vgYwaNf8FE0vbANXgRqZbZv+3gf4G2H+t84J26O40oV27CTfA7V0
	 KcyFsPS9vh3CB6XiIzKKhaVnzpNZaj62t8tWKHoZSQs8lk+UUDogR4YulirOLQd/22Gv7
	 pQ+bq8gqjFPu8eY/s/10sMRut2NF773sNbdbBJc8HN2fIgcUncP0bUnYnAIll6fqZeFGY
	 SK/bJ+MjJXQGwScfIWAwfia4qX/nJJ0TmugGfZC3VAi9LDvrqAXLxJnhYoRtwW3OarQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617906;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=uDpn68WklZUWUM6D77XIKt8Qvt7bXz53B8a1FDOCTuw=;
	b=rQOODKtRUFVb8bhmSEGKtldvhCvLZC7oSV0CTsyQV9GVuBUf9NWRofSsDGxD7eASXaGY
	 a826fSYXjZOVOM0OihQ91joTYo0fLKH0nXaJIRm/SaCdgcU6/cwPZYdomIVN08g4XQrPH
	 wQmlJqYjFN2dNuYZ0CwfxCKn0/IhWMpogK7K4CEmHwxyRIXNLMLU45AFts1/mg1iBZ8dp
	 w7eefhR219tKxv5wdjkwhClIV6zqnBd96RoIRZ84SriZkLbFamCHlig55W4ibmMn2ZUJ5
	 PKmKS+K3zIEjyMIEHGncHqr78Ay5orfaYWA6fX5HH3mmJi028bl+Yaec1nDEWR2jh8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=MQltPqjf;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CEF606A32D;
	Fri, 18 Dec 2026 18:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01CEF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=MQltPqjf
Received: from killaraus.ideasonboard.com (2001-14ba-7086-3000--a06.rev.dnainternet.fi [IPv6:2001:14ba:7086:3000::a06])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 0B96873E;
	Fri, 18 Dec 2026 19:15:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797617731;
	bh=EMR67Twg+4sNBB9F1r8LvrLekIpD+LGjJXXyy4GEDC8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=MQltPqjfynnK5FnEaYpUCtkQRBX3ip0FxT/aViDIYAn7S+JiLCNfWvR0eiJ6Y4JLZ
	 N73tVbxqN2uCSBVrOscoqMjBKdA+lcCOiHNsB1R5vm9nlgUQlq6bJ22XnF2RdgXhPn
	 UFdISw7MnOFJzeUs7kwYpbD+UyS/XRDiPZSd6120=
Date: Fri, 18 Dec 2026 20:18:20 +0200
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Mohit Dsor <mohit.dsor@oss.qualcomm.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>, Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, venkata.valluru@oss.qualcomm.com,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sunyun Yang <syyang@lontium.com>
Subject: Re: [PATCH v18 2/2] drm/bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI
 to HDMI driver
Message-ID: <20261218181820.GB1102805@killaraus.ideasonboard.com>
References: <20261021-lt9611c-v7-v18-0-4978b94896f1@oss.qualcomm.com>
 <20261021-lt9611c-v7-v18-2-4978b94896f1@oss.qualcomm.com>
 <179312387051.631593.2688359681409940856.b4-review@b4>
 <awNGzbNgIvPVe99r@hu-mdsor-hyd.qualcomm.com>
 <179727073298.265576.18304638759878635869.b4-reply@b4>
 <ayTa3JGM4YWLQx8t@hu-mdsor-hyd.qualcomm.com>
 <DNO20P0VA1LP.14C4PVJCLAZU7@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <DNO20P0VA1LP.14C4PVJCLAZU7@bootlin.com>

On Fri, Dec 18, 2026 at 07:02:09PM +0100, Luca Ceresoli wrote:
> On Fri Dec 18, 2026 at 8:03 AM CET, Mohit Dsor wrote:
> > On Mon, Dec 14, 2026 at 06:52:12PM +0100, Luca Ceresoli wrote:
> >> On 2026-11-23 01:17 +0530, Mohit Dsor wrote:
> >> > On Tue, Oct 27, 2026 at 06:57:50PM +0100, Luca Ceresoli wrote:
> >> > > Hello,
> >> > >
> >> > > > LT9611C(EX/UXD) is an I2C-controlled chip that receives single or dual
> >> > > > port MIPI DSI and outputs HDMI. Differences in hardware features:
> >> > > > - LT9611C:   supports 1-port MIPI DSI to HDMI 1.4
> >> > > > - LT9611EX:  supports 2-port MIPI DSI to HDMI 1.4
> >> > > > - LT9611UXD: supports 2-port MIPI DSI to HDMI 1.4/2.0
> >> > > >
> >> > > > The driver supports:
> >> > > > - EDID read and mode filtering via custom MCU command protocol
> >> > > > - HPD detection and interrupt handling
> >> > > > - HDMI audio output via I2S
> >> > > > - Firmware upgrade via sysfs
> >> > > > - Dual DSI bonded mode for LT9611EX and LT9611UXD variants
> >> > > >
> >> > > > Signed-off-by: Sunyun Yang <syyang@lontium.com>
> >> > > > Co-developed-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> >> > > > Signed-off-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> >> > > >
> >> > > > diff --git a/Documentation/ABI/testing/sysfs-lontium-firmware b/Documentation/ABI/testing/sysfs-lontium-firmware
> >> > > > new file mode 100644
> >> > > > index 000000000000..8700933ba0f0
> >> > > > --- /dev/null
> >> > > > +++ b/Documentation/ABI/testing/sysfs-lontium-firmware
> >> > > > @@ -0,0 +1,10 @@
> >> > > > +What:		/sys/bus/i2c/drivers/<driver>/.../firmware
> >> > > > +Date:		July 2026
> >> > > > +KernelVersion:	7.3
> >> > >
> >> > > This should be 7.5 now.
> >> > Will be fixed in v19
> >> > >
> >> > > > +Contact:	Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> >> > > > +Description:
> >> > > > +		Read: Returns the current firmware version loaded on the
> >> > > > +		Lontium bridge chip in hex format (e.g. "0x0105").
> >> > > > +
> >> > > > +		Write: Triggers a firmware upgrade of the chip using the
> >> > > > +		firmware file loaded via the firmware loader.
> >> > >
> >> > > Other then debugging, what is the use case for triggering a firmware
> >> > > upgrade? It seems to creates lots of complications in the code and exposes
> >> > > and race conditions (see sashiko-reported issues). Maybe starting with a
> >> > > simpler driver which loads only at probe time would help reviewing.
> >> > >
> >> > > In case that was discussed previously: sorry, I didn't find the discussion
> >> > > after a quick look at the (many!) previous iterations, can you point me to
> >> > > the exact thread?
> >> > The LT9611UXD ships with factory-flashed firmware that may contain bugs fixed in later Lontium releases. The sysfs trigger allows platform integrators to upgrade
> >> > firmware post-deployment (e.g. via a distro package shipping a new .bin file).
> >>
> >> Sorry about the delay, but I'm still not sure about the use case.
> >>
> >> Can't the probe function just get the firmware from /lib/firmware as usual
> >> and send it to the device, at probe time, before the device starts being
> >> used?
> >>
> >> The distros do take care of upgrading the linux-firmware packages.
> >>
> >> What am I missing here?
> > The LT9611C MCU has internal flash memory — the firmware is written permanently into the chip's onboard flash, not loaded to
> > RAM at each boot. So request_firmware() here is not the typical "load firmware before device is used" pattern — it's a
> > flash-write operation.
> >
> > At probe, the driver checks the version stored in the chip's flash:
> > - If version == 0 (factory-blank flash), it provisions the chip from the file in /lib/firmware.
> > - If version != 0, the chip is already running firmware and there's no need to reflash — doing so unconditionally would add
> >   significant probe latency and risk disrupting an already-functional chip.
> >
> > The sysfs firmware attribute exists for the upgrade-after-provision case: when a distro ships a newer linux-firmware package
> > with a newer lt9611c_fw.bin, the user/distro script can trigger a reflash via the sysfs attribute. The driver intentionally
> > does not auto-upgrade at probe because comparing file version vs chip version would add I2C reads and complicate error
> > handling, with the upgrade being a disruptive flash-erase/write cycle.

Isn't this reinventing the wheel ? There's a firmware upload API,
firmware_upload_register(), that creates sysfs attributes and exposes a
standardized API to upload firmware in permanent storage. Is there a
reason you can't use it ?

> I see, thanks for the clarification. I'm not sure I have read it in the
> commit message, ,so maybe it's worth a mention.
> 
> I took note of your v20 to review it.

-- 
Regards,

Laurent Pinchart
