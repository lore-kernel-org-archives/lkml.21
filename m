Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796674287;
	b=ZqTvn4kCy3NDzuPMBCD+pLGrPTHMKIITgHjGgu02rgB+WjWCA+yElgsB/hnJQ8x+PPU6
	 DDp/wHd9IkKy9Jdz0eBxw9I1zvzudrIlx8v8PKPJmUercj5vrL/0+7NVCmZuTa/vaqbZf
	 iK13TFLLkWGdQaOVIenqfbzZ+BbO3LoxVs94jdjYGfo21siVRJbyhabJgzFR0gcsgMLFa
	 uEZ8G8359aOmgyPUeJ+XGZQpedK/PBDvKnRmOc7Px9/xqnoLiQYNMieft9yAmek4oEfeW
	 dAE0boJhw+cpDRquyLqmJvjDLaaZ1Ev1EMSB8yV2Hca239VkcbcFBfdAEa52OZ7uKIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
	b=aUg1IhJyx2y1WHE6Zzwjw2z17NJKGbF/T4YJ98A3ftz4tTTgIvTYVvfMPSWfGXnTUMgU
	 d9diS41ASo5K3IX9uvJafOUGlVkzGApAoOGeRaSDVFt/WuyzscSfmVvk5d34xqdW6W7tu
	 6I53xIWeUkOdPCFNa8KAoVETm6yqYDF6vmkDCJvUdWYDwLuW+8BXBeWbhp4NOs3zSrMOu
	 IGRkZFmb8NWP7m9vgBMo9GE2rE4f7lp2nejnl8oNgo8VzPiKsFm6movE1yMR4LinAS0JO
	 CT7E1ItnEzjnzW49P+eE8KmlLDp48fOp0l9Ugty365ZNY90kiImWB6Wv8WWv+ulwY/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM5yibAV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C587606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C587606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM5yibAV
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f1a4443407so20812525ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:11:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796674287; cv=none;
        d=google.com; s=arc-20260327;
        b=GFhTO6ErfxGwwD0kuJqTRfGDmq4Oy9r8FcYA/mKTlR4yHMCVuBXk4dodCcvEzYQCfS
         SS0CPfk4RZ8sbkInlqufWjCU9wvdVc79cdYrEKIHZRZ5nljGp2ABTVqVZ1BlX58WPyMm
         RU/PUKksCLl6ZBeJTnPjL3+xBdDZlTAnsO/yVLRPuZue8ifLZ5fs+O3ETIUzhVkK/NO9
         TG/CwLRaArVvsMHkPJOkQ27bb0dwKWtSXT9207p8jYevykXAuQ5wHuKLRsgf6Zeq/cKQ
         mH2cx7963lJY+X4+eFAa7AkvM+gtOSSLclZbXMVinYVoqktLz8w2D5d2OSE9gKWLFozH
         5KKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
        fh=zxXb8QWBymWFwHHsrGkmWeaCJt+i3/qggcWGd3kU4Ic=;
        b=QA/kUItgYvhxa0r3lAo6R4sQtP2yC+IJH+CD6Hks0y2uajdW7yIlGfAUVM/8+ZGajg
         jqLQUuvIjN2uh7N/kdGUznn8OCe6bFMQdUZVZh9GGaL/LgFcR2hXO2Tv0f9IF03okBoW
         Nb7p/HdOWG6K8YCEDtcm8ig2vws9vKpLSH0fTDPqfDRAhS8Nf/QFB2tw1MHHzSV6oJbo
         6TspHAt/6G1Rkt4NQKymPc6bLjJOVQNaWZOb09aRxO6VeWKPnpuGE4+XszMZ2v0MsWPy
         fEefxsbdJ08J9lujoPZAMnsg1TpGGS5OGn1ZH8FwUvjUMeR1bN8N29Oj/tgVvB/fr3M0
         eGZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796674287; x=1797279087; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
        b=aM5yibAV7BXKELmyzUhJ2EYHyVsr6peTUd7enuZyIrEKKaZ6WQx/I/Zn1LYK05SbZR
         Rv8O7Yr6JVanFL5XF9+LDLo4Qst+DCAGUfhuThLK08j/xgL966KKRX+PrfYho1TUvSJ5
         PbRolozKIJWhYXejGogMKAMyakWabuIRB9t/jQZSYHAn/mbMbhBt+bBJMDe0VkS/M4n5
         eucH5n1bXFOYZDHH6f2FVr2J1M+1jmiFxQQSxCPFiNrPBXftDHfyoX8arF9CyiDSc/s1
         JQSL2McPtKlD5jXYyusH2ebJIr0PjcmZy2ucnEpw2qkyVMi0KJ6MdniaKa/bZ0EosmmL
         O0yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674287; x=1797279087;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
        b=N4LhFr0lgEHQ+MMkeURae3HyTKnrBoZVBOwyqAMxoK3yPmui+h2Ae6jlj4XXswubDh
         tzpNDBXm303mcYS3hSNthvob7EJVKFhyvh64mDPJfT6TRzCPogDm3lpPBPy9bb+yMwDS
         9VhbcrYSUPLUmdMjrNsFS4rnhy5HNb1sMmYdNE/IMlBNbh/2AEE4Klmg7RhOQBQQFBJN
         EB7LWGoy96irtv8gB/f7wx65g3MCRnuTbHsj87IEKUArKQTi/Q2rNavs3IqSJeNEF4MI
         Jc2LGowyV1nm0Yj96k4yvcpN6AcJP2ZVH4TWytiOQXK8wfhrwmddyZSKCXV+EsfxRbtW
         ZHiQ==
X-Forwarded-Encrypted: i=1; AL+hErH8bbnAbXYUTpgX+9Wkb44c22A5ApHhAQWblVs6VAFRqQgPmE+RNywdLfaK7DneKpW8dxE2m85nC4skPe0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwoXwfiyPHvbZ8GENOdK9jqHOXItaP7kZ8mpdKfocSjbilgFtN
	nH92oLQvWXF663P9ry9HrfH3agBzxfY7w1kFM3IcABieDylIECvaCOi4/B2Saqm4L9HoV2/CI1X
	xagDYKf2u16fKpi9EgAzOYjGWN/z/y+4=
X-Gm-Gg: AZFdTZdu4rU9k10224P9W7t7VathtBvYXqiTft/xBpKcCXsfEEokXKJ9WkpCGVKdmz0
	wAEciYtktpb4kNFyaiKFU69QP+W17eTQ21dDzLmkqO7WlzyRl7ZHv9jrxabBCxQMBw1gQ0Rvk+q
	SZJWzII5cC15SARX5rdNh39W4LuDT9DmhFLOhq7Sbdl1auTw3MTv72WV0D2j2MuZCn4+53oCE3U
	1r0TYWuO3j1TR6iandxnozUuAcYV/2QRMws3S/p6CbW2sGifKtp06ND0SoYDjkVStZxbBceGXsw
	VXM92l79HIo5gDYlY9NMsgrZGxFkPW7eX7MhrjojT/5aOWqeMKTfdikTaDhpXyUVlJvVHx0ignw
	/l9CkwMiwkpTTLWzw8MK6Oauw2dzmKihKuVWnYw==
X-Received: by 2002:a17:903:2391:b0:2e6:1828:59fa with SMTP id
 d9443c01a7336-2f1ba13d27emr119371315ad.18.1796674286806; Mon, 07 Dec 2026
 12:11:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118-orangepi-gpu-v2-1-f68676f844eb@gmail.com> <d148927af0eecb9cbe564f53fbccfd9b0980daea.camel@imgtec.com>
In-Reply-To: <d148927af0eecb9cbe564f53fbccfd9b0980daea.camel@imgtec.com>
From: Iker Pedrosa <ikerpedrosam@gmail.com>
Date: Mon, 7 Dec 2026 21:10:00 +0100
X-Gm-Features: Aa3M54pHgiTKtxZ0j9TSYYUetKOSFmSCrDK3KWZGz_lnsHiaUR_Y9RvVBnQNllA
Message-ID: <CABdCQ=Mr+omm9wbGOAibk-U3Ceo=cjzn=dm-H09bMjCo0Rot2Q@mail.gmail.com>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k1: add PowerVR GPU device node
To: Alessio Belle <Alessio.Belle@imgtec.com>
Cc: "alex@ghiti.fr" <alex@ghiti.fr>, Luigi Santivetti <Luigi.Santivetti@imgtec.com>, 
	"robh@kernel.org" <robh@kernel.org>, "tzimmermann@suse.de" <tzimmermann@suse.de>, 
	"simona@ffwll.ch" <simona@ffwll.ch>, 
	"imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>, 
	"mripard@kernel.org" <mripard@kernel.org>, "pjw@kernel.org" <pjw@kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
	"maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>, 
	"troy.mitchell@linux.spacemit.com" <troy.mitchell@linux.spacemit.com>, 
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, "palmer@dabbelt.com" <palmer@dabbelt.com>, 
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "spacemit@lists.linux.dev" <spacemit@lists.linux.dev>, 
	"dlan@kernel.org" <dlan@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>, 
	"airlied@gmail.com" <airlied@gmail.com>, 
	"linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>, 
	"aou@eecs.berkeley.edu" <aou@eecs.berkeley.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

El jue, 3 dic 2026 a las 18:15, Alessio Belle
(<Alessio.Belle@imgtec.com>) escribi=C3=B3:
> Is this Mesa version < 25.3.0 and if so, any particular reason for using =
that
> version (one that still has the -experimental tag)?

Honestly, I don't recall the exact Mesa version I had on my initial test
setup and I have since reinstalled the system, so I can't check it anymore.
I likely just wrote `imagination-experimental` out of habit. However, your
email got me looking into this and I ended up enabling the `imagination`
driver on Mesa 26.2.8 (most likely it wasn't enabled in my previous setup
either).

> Did you only do lower level testing like above, or also tried running com=
plex
> applications and possibly Vulkan CTS?
> Do you have a vulkaninfo --summary to share?

Initially I had only tested the low-level kernel bring-up path. After
enabling `-Dvulkan-drivers=3Dimagination` on Mesa 26.2.8 for riscv64, I ran
userspace tests on the board (with `powervr.exp_hw_support=3D1` on the kern=
el
side and `PVR_I_WANT_A_BROKEN_VULKAN_DRIVER=3D1` in userspace).

I haven't run Vulkan CTS and Wayland WSI swapchain creation currently hits
a null-pointer dereference in Mesa, so I tested rendering using the
headless surface
extension. All benchmark scenes (vertex, texture, shading, effect2d,
desktop, cube,
clear) completed cleanly without GPU hangs:

`vulkaninfo --summary` device output:

  Devices:
  =3D=3D=3D=3D=3D=3D=3D=3D
  GPU0:
  apiVersion         =3D 1.2.354
  driverVersion      =3D 26.2.8
  vendorID           =3D 0x1010
  deviceID           =3D 0x36052182
  deviceType         =3D PHYSICAL_DEVICE_TYPE_INTEGRATED_GPU
  deviceName         =3D PowerVR B-Series BXE-2-32 MC1
  driverID           =3D DRIVER_ID_IMAGINATION_OPEN_SOURCE_MESA
  driverName         =3D Imagination open-source Mesa driver
  driverInfo         =3D Mesa 26.2.8
  conformanceVersion =3D 1.4.3.3

`vkmark --winsys headless --present-mode fifo` results:

  [vertex] device-local=3Dtrue: FPS: 162 FrameTime: 6.173 ms
  [vertex] device-local=3Dfalse: FPS: 163 FrameTime: 6.135 ms
  [texture] anisotropy=3D0: FPS: 164 FrameTime: 6.098 ms
  [texture] anisotropy=3D16: FPS: 163 FrameTime: 6.135 ms
  [shading] shading=3Dgouraud: FPS: 103 FrameTime: 9.709 ms
  [shading] shading=3Dblinn-phong-inf: FPS: 77 FrameTime: 12.987 ms
  [shading] shading=3Dphong: FPS: 55 FrameTime: 18.182 ms
  [shading] shading=3Dcel: FPS: 55 FrameTime: 18.182 ms
  [effect2d] kernel=3Dedge: FPS: 55 FrameTime: 18.182 ms
  [effect2d] kernel=3Dblur: FPS: 29 FrameTime: 34.483 ms
  [desktop] <default>: FPS: 56 FrameTime: 17.857 ms
  [cube] <default>: FPS: 344 FrameTime: 2.907 ms
  [clear] <default>: FPS: 848 FrameTime: 1.179 ms
  vkmark Score: 174

On a related note: would you be open to a kernel patch adding the
SpacemiT K1 GPU (BVNC 36.29.52.182) to `PVR_GPU_EXPERIMENTAL` in the
PowerVR DRM driver?
