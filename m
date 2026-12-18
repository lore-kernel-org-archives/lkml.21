Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616945;
	b=Qd9+v0GRO6wMZL7Lmp3Mwr/3wmEh/u7AsF0+knHRyg/AnPqek0CB6kML+w8NyNWK+nPi
	 tA8As+1xXpaMhEKu/nqY7b6iBYG+hB+FO+g3OdJq+iFafHwNajWOS3m/7JShvaTgbUOJJ
	 TSNFUlTuyQWtuP9ITOqUn0ki4snnPUIu1PRXcuuukWvTK+79Idj9GXUDEzBmlALeXCCY9
	 rohJ7BWqR5Yb1If1HY8S+uvWUT/39tTTDdkOkRaoz5Wypw+wJggyYrZFUJGt50FMB6Kt3
	 P4gzxDS/9RSU3KiSEfvSnJLup3WET2iAdNsfpfbwq4hNY9aagLROaoXzL1tzjICUv3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616945;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=4rI93aZDu+QiZVh/Ebu+k+VFHdW6hbzBIe7+liNt6vI=;
	b=ldj7QWtii6MvvGLg/roGlNyPK73mKkBaRYZMD7YM5O0bd/ANdCj3S5WUwCzlRwCxbqtc
	 Wfr+P4XvguxHN9a0flUydCbc92Sa3iWRu5NtFNySlQGYXOCv4FsD1a7Ncp90zQ3K3UoLS
	 8cIBrZIU4xoLG8rNK1KC1+zdd5JDJDYsGfZdsXbLNC5FBWSBRDv6PLBPpQb20nD9fU7O6
	 3w5cOQOImUjBUP+2wN8jV9xNW9MdQx1G7A3P5TSxzE3VViCxRyixnC/+TR3SlgvUBgMAE
	 oTDZ5X+4pWOzQ4FrC58rRXbcLkKTbKNx5tpKrI3H4A/88YnwmimiyWJAuYy/3YSeq4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=slHXksga;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F2E606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20F2E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=slHXksga
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 52A0F4E41A24;
	Fri, 18 Dec 2026 18:02:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 22BD36044E;
	Fri, 18 Dec 2026 18:02:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6F7DF103C1B92;
	Fri, 18 Dec 2026 19:02:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797616941; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=4rI93aZDu+QiZVh/Ebu+k+VFHdW6hbzBIe7+liNt6vI=;
	b=slHXksgadO9iYWi7aqfo1khRkkHywwKeQV7aXbx0mgws/5OkjSFfdA00vZ/j+wsxgt9yap
	T1opcuV6tf61WeDzKRVQX7wQnemi6PiUYQgKfcupesM9yrgqscBApZ7a8Q7ESlxAZQnBEc
	FXRDxttA5QEtmlbLTiy+RJPUkvHgofyTRucHZhL4BxyOEBrk9Hubwt8zgNSiCmDjD01zmJ
	j1/8veK+nGhmWTablVwExk8iNqGyb+fZtNuTOEEsqPjJhNTns8cflOJTD4uN5jQ+haz44T
	pOtcvlViUz4AJtzLmqbs+6DjjmUGE6OKcgbmQ4LhPQWlz+NH5OaYmDeNYNKmWA==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 19:02:09 +0100
Message-Id: <DNO20P0VA1LP.14C4PVJCLAZU7@bootlin.com>
Cc: "Andrzej Hajda" <andrzej.hajda@intel.com>, "Neil Armstrong"
 <neil.armstrong@linaro.org>, "Robert Foss" <rfoss@kernel.org>, "Laurent
 Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman"
 <jonas@kwiboo.se>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Vinod Koul" <vkoul@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <venkata.valluru@oss.qualcomm.com>,
 "Jessica Zhang" <jesszhan0024@gmail.com>, "Sunyun Yang"
 <syyang@lontium.com>
To: "Mohit Dsor" <mohit.dsor@oss.qualcomm.com>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v18 2/2] drm/bridge: Add Lontium LT9611C(EX/UXD) MIPI
 DSI to HDMI driver
X-Mailer: aerc 0.22.0
References: <20261021-lt9611c-v7-v18-0-4978b94896f1@oss.qualcomm.com>
 <20261021-lt9611c-v7-v18-2-4978b94896f1@oss.qualcomm.com>
 <179312387051.631593.2688359681409940856.b4-review@b4>
 <awNGzbNgIvPVe99r@hu-mdsor-hyd.qualcomm.com>
 <179727073298.265576.18304638759878635869.b4-reply@b4>
 <ayTa3JGM4YWLQx8t@hu-mdsor-hyd.qualcomm.com>
In-Reply-To: <ayTa3JGM4YWLQx8t@hu-mdsor-hyd.qualcomm.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri Dec 18, 2026 at 8:03 AM CET, Mohit Dsor wrote:
> On Mon, Dec 14, 2026 at 06:52:12PM +0100, Luca Ceresoli wrote:
>> On 2026-11-23 01:17 +0530, Mohit Dsor wrote:
>> > On Tue, Oct 27, 2026 at 06:57:50PM +0100, Luca Ceresoli wrote:
>> > > Hello,
>> > >
>> > > > LT9611C(EX/UXD) is an I2C-controlled chip that receives single or =
dual
>> > > > port MIPI DSI and outputs HDMI. Differences in hardware features:
>> > > > - LT9611C:   supports 1-port MIPI DSI to HDMI 1.4
>> > > > - LT9611EX:  supports 2-port MIPI DSI to HDMI 1.4
>> > > > - LT9611UXD: supports 2-port MIPI DSI to HDMI 1.4/2.0
>> > > >
>> > > > The driver supports:
>> > > > - EDID read and mode filtering via custom MCU command protocol
>> > > > - HPD detection and interrupt handling
>> > > > - HDMI audio output via I2S
>> > > > - Firmware upgrade via sysfs
>> > > > - Dual DSI bonded mode for LT9611EX and LT9611UXD variants
>> > > >
>> > > > Signed-off-by: Sunyun Yang <syyang@lontium.com>
>> > > > Co-developed-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
>> > > > Signed-off-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
>> > > >
>> > > > diff --git a/Documentation/ABI/testing/sysfs-lontium-firmware b/Do=
cumentation/ABI/testing/sysfs-lontium-firmware
>> > > > new file mode 100644
>> > > > index 000000000000..8700933ba0f0
>> > > > --- /dev/null
>> > > > +++ b/Documentation/ABI/testing/sysfs-lontium-firmware
>> > > > @@ -0,0 +1,10 @@
>> > > > +What:		/sys/bus/i2c/drivers/<driver>/.../firmware
>> > > > +Date:		July 2026
>> > > > +KernelVersion:	7.3
>> > >
>> > > This should be 7.5 now.
>> > Will be fixed in v19
>> > >
>> > > > +Contact:	Mohit Dsor <mohit.dsor@oss.qualcomm.com>
>> > > > +Description:
>> > > > +		Read: Returns the current firmware version loaded on the
>> > > > +		Lontium bridge chip in hex format (e.g. "0x0105").
>> > > > +
>> > > > +		Write: Triggers a firmware upgrade of the chip using the
>> > > > +		firmware file loaded via the firmware loader.
>> > >
>> > > Other then debugging, what is the use case for triggering a firmware
>> > > upgrade? It seems to creates lots of complications in the code and e=
xposes
>> > > and race conditions (see sashiko-reported issues). Maybe starting wi=
th a
>> > > simpler driver which loads only at probe time would help reviewing.
>> > >
>> > > In case that was discussed previously: sorry, I didn't find the disc=
ussion
>> > > after a quick look at the (many!) previous iterations, can you point=
 me to
>> > > the exact thread?
>> > The LT9611UXD ships with factory-flashed firmware that may contain bug=
s fixed in later Lontium releases. The sysfs trigger allows platform integr=
ators to upgrade
>> > firmware post-deployment (e.g. via a distro package shipping a new .bi=
n file).
>>
>> Sorry about the delay, but I'm still not sure about the use case.
>>
>> Can't the probe function just get the firmware from /lib/firmware as usu=
al
>> and send it to the device, at probe time, before the device starts being
>> used?
>>
>> The distros do take care of upgrading the linux-firmware packages.
>>
>> What am I missing here?
> The LT9611C MCU has internal flash memory =E2=80=94 the firmware is writt=
en permanently into the chip's onboard flash, not loaded to
> RAM at each boot. So request_firmware() here is not the typical "load fir=
mware before device is used" pattern =E2=80=94 it's a
> flash-write operation.
>
> At probe, the driver checks the version stored in the chip's flash:
> - If version =3D=3D 0 (factory-blank flash), it provisions the chip from =
the file in /lib/firmware.
> - If version !=3D 0, the chip is already running firmware and there's no =
need to reflash =E2=80=94 doing so unconditionally would add
>   significant probe latency and risk disrupting an already-functional chi=
p.
>
> The sysfs firmware attribute exists for the upgrade-after-provision case:=
 when a distro ships a newer linux-firmware package
> with a newer lt9611c_fw.bin, the user/distro script can trigger a reflash=
 via the sysfs attribute. The driver intentionally
> does not auto-upgrade at probe because comparing file version vs chip ver=
sion would add I2C reads and complicate error
> handling, with the upgrade being a disruptive flash-erase/write cycle.

I see, thanks for the clarification. I'm not sure I have read it in the
commit message, ,so maybe it's worth a mention.

I took note of your v20 to review it.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
