Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850869;
	b=nnbrInhGaHr90ZndO1/14DEdgxXJtD/uSZ6Oucjvtydxc0THpf6xSS1K8yxJomXgpIh4
	 HeJ02EtK5pK4Ezt73uyIy5B7oPioR74rerbzGSJ2+kLnt736HnwLp8UCgCh15EdrJXpx5
	 DKRwtK76yLSDZrB2alT0e3bjSunxHJWpTRuIV5OL+LeSgATVwAO6x3LdC876XB22CC7fK
	 4rBbJ4JvLM0+0xTNhgTBz3MxN8NTSqjOX0kWHoJbnBpalOXAwf1L3otThv7JXWuQtapoK
	 TwS4Ez9PsNr2lHbTDyKerjtdLbekx7VIS0SvXQMbPGCZllXYwhKuL9hIK0Bf0yGugjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/m3QB1l/FsFoMg/d8rfJ0MxOVP6meXYuIF7JgjMP8fE=;
	b=36O9ZBf0SjN18EGlB9G0x4qUmD3vdj83PR+zxl2QhLzVauRxgEgsat8V6AmX+F12Wey0
	 q/7NsZHdHptahMdTszmFFPJPmR3JE9kiwFp10qTErS2THZNjoxpgodoJWEjDcct8x+284
	 ZJjrHX2AFNq2HSqT+TUD3SArsDMeMxWWlbPRS+nVh/TXa4eYNNFxGWkBQu0zv2bpfyGIK
	 fppSMQultyScWtzQ7wc3PYIbyq4Rel0TRZiNbl4I6IwGHif6cxqQqqhd/p1JbLSQapyTg
	 c7M3qqHkJq9VWNsC/5z79YTc492wUllRH9vRTkshsK1qbhiVJ8vHDUA2QtRHWkyqBSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b="mlqx/M4h";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB81606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=mlqx/M4h
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15ea896ddc8so5141936c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1797850868; x=1798455668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/m3QB1l/FsFoMg/d8rfJ0MxOVP6meXYuIF7JgjMP8fE=;
        b=mlqx/M4hfT3Aos4FaIt//hFiusov2TsryIvKAWQ6+EzPG3Lq9kLayqpwukk7BIUTF0
         HqGMc5U2eSARxA9++wrLcixMYCWHd0LTn3NNObka774y/zG6At6ulcqVaEj6KABjVEat
         7/ecPwwNkFlzWkNXjKkHxP0s2aSrocKLTLc+E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850868; x=1798455668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/m3QB1l/FsFoMg/d8rfJ0MxOVP6meXYuIF7JgjMP8fE=;
        b=BcAk0kJqNRWQB7W6lUtF19qwOCGz3LoTAwvkgkW/FyZVwM0bS35IZYZOYopmQ/A/dQ
         WN6+ads4omLu87icTug5LLX+jZ1t/mCaK0+sYNKDReM/jMvTksa2DGosNRkril6atW4o
         xJOFWw9WxFbCFjbyC4JsyaHg74iasf8qxKCdUfaeJT14GeKnqQ96p8j162BoiK3cTqHL
         kNGvN7dVwTx+MCzJJeCaqymrp4z+Nm+3UEvEukFeIEJt9krnCdJ8ZBp7zUTXH4cPz8PI
         yBAcppZpKJBSJmi4Qg59F0VVgCGa+8+Qq6C2r04CA6WNrdChqRkhajT9qWt5F9x1EBdQ
         ce2Q==
X-Forwarded-Encrypted: i=1; AL+hErEDfBLX5Tu5UH0o6TIm0F9rvffIcJNM3CxJZfWtlWq7OvGzdypbJ3eke1puxFaB7/+1WqRv85CpqXEElxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmtPNHD5BUuPjXT8Mk68X9A1i50MCBuBEgH6QzYN9Y7Pv1LkBC
	xqQ+ms+1cmN0uJcmM5LXkhe/pPE/3MCjnUHw+28pa7p6rGcR8OiNG2+9FqaW2hGaDng=
X-Gm-Gg: AZFdTZdsIM5A1i1T0co7W8ey+f/5gG7prAZsV4Rw3moUx334wkiMqYPMDE8GWB0uGeT
	MPOQRVrG1sQ5yVoTtKdZAybV0GzEDn86jy25JHjtSJNce9XwCcXjaTVMMVLEVg2T4cYZ+VCrAVt
	tuFdnUq7dhOZdCeu1IE9RSNmTRLwZ8EOBoIa22wzgPY8iP+/5NrBlwSyI2fMiH+e+p9TYA7ktQn
	DS8d/gWTn4eEXdpplACFzItDSZ2Crg7dKJK+yUgtq81bMIIbmR4A9ruiTpMK4/FHFyuLUbocbH3
	ZGSYj6StJIsCcos1q9G1JdeL2TgWbNfSapt/QSPQg4M4qxMvZT4nDFE6idzsRjC86OdIB5CHARV
	6yFRzG4XKIaIZGuSc35XA+4ZjjcQGNDsxU/YG01FstNRaXsznNqwouESiePSASpbgWmevU6qaOT
	oZhDe+TQ0e/HIslKCXSWvj7HxN36QJZ3dlZcuApyGIxMEzjtIEgUolcYUVF3CPwo+J/9Z6dL6U8
	g3/Vrnuq0IFJA14Op5hJJw5aXFMnC/8wp6e8y2nyxxjLBnDQTvXsnI3m+9IsdnoJx4KCbE0F3TI
	PZw77LjfKcV21HIpR4/89aWq3huATbz//cDjaReAYgGHGTbm9NHJV4haOO+Otq3LpST1zUZqAH5
	niqsZlfKGXpAG0zQJVwx+KNLUgSkeRhS3oA==
X-Received: by 2002:a05:701a:8155:20b0:1bf:6d99:e6f7 with SMTP id a92af1059eb24-1c14ecb6114mr6581355c88.9.1797850867842;
        Mon, 21 Dec 2026 03:01:07 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm12909219c88.4.2026.12.21.03.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:01:07 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Midgy BALON <midgy971@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Weihong Guan <weihong.guan@gmail.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v9 00/13] RK3568 NPU support for the rocket accelerator
Date: Mon, 21 Dec 2026 20:00:33 +0900
Message-ID: <20261221110033.22844-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com> <20261220231308.40951-1-midgy971@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Midgy,

I tested the accel/rocket patches (05-12) on a ROCK 5B+ (RK3588), built
as a module for a 7.2 kernel and compared with the v7.4-rc4 driver built
the same way. Two problems showed up.

09/13: rocket_core_detach_vm() leaks a runtime PM reference.

	pm_held = pm_runtime_get_sync(core->dev) == 0;

pm_runtime_get_sync() returns 1 when the device is already active, and
it has taken a reference then too, so the put is skipped. After one
inference and close() the usage count stays at 1 on each core that had
the VM attached and those cores never suspend again; every further run
adds one. With pm_runtime_resume_and_get() in that line the count goes
back to 0 and the cores suspend.

11/13: the error path of rocket_ioctl_create_bo() oopses.

	err:
		rocket_vm_put(rkt_obj->vm);
		rkt_obj->vm = NULL;
		drm_gem_object_put(gem_obj);

drm_gem_object_put() now ends in rocket_gem_bo_free(), which
dereferences bo->vm and undoes a mapping that was never made. I hit it
through the -EAGAIN of 08/13, with a reset pending:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  pc : rocket_gem_bo_free+0x3c/0x140 [rocket]
  Call trace:
   rocket_gem_bo_free+0x3c/0x140 [rocket] (P)
   drm_gem_object_free+0x24/0x40
   rocket_ioctl_create_bo+0x2ec/0x398 [rocket]
   drm_ioctl_kernel+0xc8/0x138

The task dies with reset_lock held, so every later create_bo, BO free
and reset blocks until a reboot.

11/13 also does not apply as posted: the rocket_device.c hunk header
says "@@ -28,7 +29,7 @@" but the hunk adds two lines ("corrupt patch at
line 29").

The rest worked here. Recovery from 93 forced job timeouts is clean, the
iommu.c:157 WARNING that the v7.4-rc4 driver gives from rocket_reset()
when clients are killed in the middle of a job is gone, and 12/13
returns -EINVAL/-EFAULT for invalid jobs where v7.4-rc4 returns 0.

Thanks,
Sidong
