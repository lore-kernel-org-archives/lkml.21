Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137309;
	b=3Yr81kcQVVd9vf93B1kRORgTWcYvlneK16KH34Yly6NgZtwRvH6P8T8ss87wYRlY0gc9
	 stlsCINSb76UuFcrKGx5ca1NGanzqM1cdKcfubMUTMpZTB1fswLcUFz07+ERa6iABFnpW
	 +kFRnhtPZLVLCbLK3tnoLRICG3QklMY+PDZKofytdjQsggtT3KNTmf+1gadlwBweBZVGK
	 BqGBe7AHn8LMUWtPK2ieD5ubq6mypdO+fGPsg+U+aBlyk/bOaCfQUDY7STx4J9xUs5Md6
	 a3C00NkmGvqwyad/1VIpM3zJYvqqOMTyRHaeRVoPdQOjNFR0qyZ0OoJxRaduWOcnSTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=OLtgDamrUOkr8cX0SItt5prjLtRrPFhgZsjw5zvkHDY=;
	b=WPVUnrZXICuLuenmfZqZAQbsyPnNHBGbq4Wljgj9wnNnp6svJN7gIzwkUTXdRPRYx8cW
	 ZlkeB8jJ/G6z1fuxdLkxLmVrELJIsY0rdoOfJSElbdYI89CH1swauKkbkUfweYJ2U+0nf
	 PWPsDTaHNUnUGHkNUU8jaO5nx05+aOcuuBD2UWjCBJZJn4ofiNynQxmRzP+XwUGaL56Tx
	 9Rufvoi/KHG47w0E+bsoXQFFgAB/f8RLGiFCz88ZBkQPWJyDoUaU6SN2RXO1yiJLC/mOx
	 TFHLjTClFztzri3Kgn3FYABs/wWAz0a6Kn//w3Nb5fL/ibma9nQPMgjMLGrMrNG1Jww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKy35F8v;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B56606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B56606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKy35F8v
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso109679825e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796137308; x=1796742108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OLtgDamrUOkr8cX0SItt5prjLtRrPFhgZsjw5zvkHDY=;
        b=bKy35F8vVIyKDpvkpsyi8Kc7RQdhTNzQisOKCdV6SgFBffvv7WxNPJp5OiKXNGUZSz
         ohb4W40tlyMzbNdAi++U2L9dlNxr2ArO2LCZ2Uq10lcofv2R6f620+uNZVfrFWg/bgQe
         Q1S0dDs9rPIJkkkrx+Uz9ZMscL75xkVIcTNUZV++P8TJHJVN7p+gjTI2sOCPeCcJgCaS
         bQRDCYGREZwaJCrOdcnDVRU9ucajcrbh2ye77yFtDCEjJgZorHjl6XXo+7idd1llTXC+
         ZOjltlPCD3CiGCnyrbLvgbVE6z0ydJ1LgKzgeULwMZwI8UShJwEc31dvnRKDq/HJuBMP
         d7IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137308; x=1796742108;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OLtgDamrUOkr8cX0SItt5prjLtRrPFhgZsjw5zvkHDY=;
        b=O/BqJZBp77FC9Fz93x7Bflzih06wGxR/trldk2Z3J/cvE7CWHRi1xc7OhUDNKWNISR
         XaxNv2fdcBqw4OBnGzFU0HguvfvtajmZ6zZCsJTDMPE4hCgrZsCYrYU6CztX00wZnq7O
         DUyGRO5CH+KtlSYi1cjBtQc4+GQ1qgIgBWb5XxJsS4tpMsTMVQJAVfmAOiJ3G+3t4vFR
         OTIKYKr6gQy5cN/3LC1FWcXdPSQ1kzuy5PoT57J38g6KVpH0xgtS1Z9lahftw1kxu9iq
         iF+MYRYAif/2S54ghj27NSc9p1T5utT8/U7U2+8EMUnzHU9IgHik/M20QMiz7oxqsAX6
         ySdg==
X-Forwarded-Encrypted: i=1; AL+hErHdl9451AKtEZnvZvL3Hr652zLMOJSdebEtt8G55A5l+MB0Y57n5CsryeR5zII8lF/wFp4Sh1cHZkOvzfg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DOHVadTO5nYqr4mQN60wjgMVUx3tzNyOH8QwmH57+PE9X8Zsb
	U/KIy9gB1gRAjBUJpurWvSoQ/mdmov3DxTwGAA8RY9ti2tvGohZOPZI9
X-Gm-Gg: AZFdTZfxzPStLhnKHNr9/NGJx70YG/R+Q9lx2NtHEykMVeFSuz1eQYEgdeGhnv1dKz0
	n4C9dXIwA5sm3377fRgs12yQLqffdvSnhG4JiwiER2H3GpJeGplTTAieeWKWnYeJ8Y4bg5Ah0K7
	9wa/zy4qM0ZMWqHSKAYEqXFHUYVLy+ti1lextG8liuBjv/B3LB+P9KitYsSEl3gCX+5mvEf+2yY
	uEM4fgnLbBoRY0p3nUoz6kJ4PHnu17v/kYMZe3vbEynjaDKiDBJjDtFxBt7g7UnI3ie+/H/oHaw
	/+Qwb34cSDfvoyiBdT9AlOfBSKWbt20JHLTIGKRrOjygPtFeJS32/5ZwbwmrGp+EHQzb76ulWRo
	D6wFswsq+10e1XlgtgB9u7K/0VJdDagK408lSKVMon4nvwqLiZVb6TlGkIiy8gzNi31nHCPSK4r
	YbltZvO49UoOsXAApcJroV1nF4FtkCkr9dkdgyvXhC+jXD0IwywGUtxvAD39LnZVg1KZlIcACl5
	lMVCyEQDhZqKlvYtAoAfFLi6zBhe//gS3/l5IQaXC9bQGlA+ibQq00BX2LUve5sjKrvzYOsTvIC
	BSIPH1N0mkM3GOf8uppwa4Z4vD2Y8ds=
X-Received: by 2002:a05:600c:8884:b0:4bb:c9f8:adc with SMTP id 5b1f17b1804b1-4bbc9f80be9mr84968175e9.1.1796137306000;
        Tue, 01 Dec 2026 07:01:46 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88f148aasm412670985e9.0.2026.12.01.07.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:01:45 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	jose.exposito89@gmail.com,
	Jonathan Corbet <corbet@lwn.net>,
	Harry Wentland <harry.wentland@amd.com>,
	Lucas De Marchi <demarchi@kernel.org>,
	Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <nick.desaulniers+lkml@gmail.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Kory Maincent <kory.maincent@bootlin.com>,
	sebastian.wick@redhat.com,
	victoria@system76.com,
	thomas.petazzoni@bootlin.com,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	llvm@lists.linux.dev
Subject: Re: [PATCH v7 09/43] Documentation: ABI: vkms: Add current VKMS ABI documentation
Date: Tue,  1 Dec 2026 16:01:32 +0100
Message-ID: <aw7hQYfQpZDqv2RR@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126-vkms-all-config-v7-9-21194cda2468@bootlin.com>
References: <20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com> <20261126-vkms-all-config-v7-9-21194cda2468@bootlin.com>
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

On Thu, Nov 26, 2026 at 12:28:52PM +0100, Louis Chauvet wrote:
> VKMS recently introduced a ConfigFS API to configure new devices.
> Add proper ABI documentation.
> 
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
> ---
>  Documentation/ABI/testing/configfs-vkms | 123 ++++++++++++++++++++++++++++++++
>  1 file changed, 123 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/configfs-vkms b/Documentation/ABI/testing/configfs-vkms
> new file mode 100644
> index 000000000000..26e7f81b5b7d
> --- /dev/null
> +++ b/Documentation/ABI/testing/configfs-vkms
> @@ -0,0 +1,123 @@
> +What:		/sys/kernel/config/vkms/
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +        This group contains sub-groups corresponding to created
> +	VKMS devices. Creating a device named "vkms" fails with
> +	-EINVAL: that name is reserved for the default device
> +	created by the create_default_dev module parameter.
> +
> +What:		/sys/kernel/config/vkms/<device>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the VKMS
> +	device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/connectors
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the
> +	connectors of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/connectors/<connector>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains attributes corresponding to the
> +	connector <connector> of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/status
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Connection status of the connector. Possible values:
> +	1 - connected, 2 - disconnected, 3 - unknown. Changing
> +	the status triggers a connector hotplug if the device is
> +	enabled.
> +
> +What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/possible_encoders
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains symbolic links to possible encoders
> +	for this connector.
> +
> +What:		/sys/kernel/config/vkms/<device>/crtcs
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the
> +	CRTCs of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/crtcs/<crtc>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains attributes corresponding to the
> +	CRTC <crtc> of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/crtcs/<crtc>/writeback
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Enable or disable writeback connector support for this
> +	CRTC. Value: 1 - enabled, 0 - disabled.
> +
> +What:		/sys/kernel/config/vkms/<device>/encoders
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the
> +	encoders of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/encoders/<encoder>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains attributes corresponding to the
> +	encoder <encoder> of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/encoders/<encoder>/possible_crtcs
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains symbolic links to possible CRTCs
> +	for this encoder.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the
> +	planes of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains attributes corresponding to the
> +	plane <plane> of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/type
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Plane type. Possible values: 0 - overlay, 1 - primary,
> +	2 - cursor.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/possible_crtcs
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains symbolic links to possible CRTCs
> +	for this plane.
> +
> +What:		/sys/kernel/config/vkms/<device>/enabled
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Enable or disable the VKMS device. Value: 1 - enabled,
> +	0 - disabled. Enabling validates the device configuration
> +	and fails with -EINVAL if it is invalid.
> 
> -- 
> 2.56.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
