Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319830;
	b=CeKcdFm0f01zXIErHecW0gYU0R00JXMRIO0lZAvCDNk4uQuC63TXzBONG8WhcgtaNlbd
	 lsg7o+7vGl4/+RXEuwis3lQdcrqnFKGKUpXxTdC2wKNZHnKM4t1eJ6+m2j2A85xw97hpP
	 b1y/0pG4OuOddmUpP9RoX66GzW+ma+BvFkHg2w29Q/UJTPwwpWcXvmlFQ4DWjL9n2FcXW
	 H1b8m21eblOpA4vRxiqCajmErRKvnha0x8IBt6PdZERgoCy9BF2BBOfR+oZDrqEI9En5L
	 D5droMsWKqbfj2EvUDvgxvg+1PnTxZRXRssOz/yv3X0czqVf6kOKnM8VqmW+djwhbCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1cvCuovqJEDs3E7rIOrfMZDT3Vh0xsShF/AQC/W18X4=;
	b=crolAzmGzofc+cvFnQVb6XcD74ldTUn8Yh6byVo2sGYbUp7dBiEsf+vJ23DU3OtH3soF
	 YHemYB6oUTUBGySJho8cXhwC9hkNW4F5Nal8Vxj5wMW3XAOZIiSfn666eW3SuBl7qt4/w
	 ZP4Qpvuk3jurtCEPekdD1FPpsoOhrl5nlSddYW3uQljLd5YuIZZ6X+t2UaWmxdC3FRT5E
	 GrnSjy2D8AbD5QdqkM7PA0YTLa0yRb8WxXcpkFUamY0NTJuD5ZiPDB/5WEDwvCWcMlWe3
	 VaGXDNE30u3Ujcz3jDRmpelnP3MghzqElg3Ge0cokCy95ZUoIzmgK92l7QY+KmdmAKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vxYuJYSF;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BB3606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9BB3606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vxYuJYSF
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso207881a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319829; x=1797924629; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1cvCuovqJEDs3E7rIOrfMZDT3Vh0xsShF/AQC/W18X4=;
        b=vxYuJYSFRxlNWbBvuwrs+cBSRPkDW+Uu12e7k+nJ48V0o9AF+5cBat+CoxVa4Ms8eY
         RPOzHcNBayDTGandlmL76gKYf5abcLICX5AKqKwU+n0+niH9rvNJCpT4NmJw0d+Qnway
         QYcShlTN7P7LBJi57bnYWLEK6dvvdYdfdv3Zd4czAEcIoXc+0mxC1BVsURRSAfRlrGFn
         9HSZDDMOOlNB8aybf2TeuKUqRMv+QcaLRsoJ2t6p3g27OW92U8CPdO0a/Jbyyjc51P3n
         fB8Wmwz44qtpFG/enSYrt98WEdAVrbUXCmvS9AKTC9fAJKhB/awm5wVizL6XPoKt1bXL
         si2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319829; x=1797924629;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cvCuovqJEDs3E7rIOrfMZDT3Vh0xsShF/AQC/W18X4=;
        b=Oi8LbuVXrDrKgTr8742NISgPLGZM4/i53t8Yd7k1ug5QjgS9bY9/r052CVs7eQGBbg
         nLG+sRVE0WQF7SvU+YyBC7vV0N6zYCI93g1/0CsO3GdZLmqQVo+Bfs+Blwe5M8MvDySP
         VsDzeZvpg7Il909CDngHjCOlFbA6MyjSYHqgihAVFCahHg65Xtgos7FpfNgYBISQLMdT
         XuPzRZdDAT8R0nbuy3VwaB37ENQ95LVLVRGZHAerAAb8kUeX3qagIr3NPa8RIO+d9MeL
         UUftn4Of9XZb1vJVtDb6houlayKdPIWT1WNNbdBG9eCUG7INzSAkKBQdh0OGmAqVYZlH
         8Q1A==
X-Forwarded-Encrypted: i=1; AL+hErGAhqRvK1mGFU4fUtAANO1xAq8uqJb0PNynqh6hokHavvL8eKNfFnKawvWIvd06zQlNq1H0lvkLlDqbIuk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qMwCc1fdmsdH8Afxp8qdtJIdVazMdIXLz5Uu74/sRzRL6PBx5
	u1/lNon25UjH9cc6R9ltLPSiaZcojRGeTC5r5hh/UuMFo77UvxnRxpPK
X-Gm-Gg: AZFdTZfA4kvSXJZT3/aPY7SA+jitv95YhSZq/ST0GzWSa6FLvc2w4Aww8LkC1U/VXpv
	npZkN9jTKElV8JF/2f1zo/dXrR58L4YWTgIGuwB/NxsibZBX/jhAojKR08r0JD5DyLsB06dK4U+
	mF6Kwf74f1pA7AXeEK5KlTckl68aXbwF+Cas59KG1dfHDuGMB2P/X8TTeRCNhDmcxfA0VFUrMNG
	xpZniwWb0uIm+lIVkO9HCkR1mthHJ0e1E0z9RoEwzWfQSJhjxubXYn2v9hp1vBOirNI/egdIPA2
	K1Vi1aqQdUbJQmv3fcyoyJJdhdH8lkaU8z0zVKg1U+HyB15w2RWF/b6a2i8JMeEWg9Mqsns684+
	r7ozmIURmanuSwNVUB4biwCQynbnzQ+pbhWThwZtb9xzmew2NUTKkDCekhd5l7x9XpPaAdNK7Xb
	Vpgtg10+c7ClocsgCG2avJX+AQg6Q4u3Rx1am+UBZ2OvMJ+i5N/svP/4UaLSHY8quBhmPrYawyr
	KthpDdY4OT1A/Je23IjZO1e0DqCyDeQMFL0orSX2ScdpGf5eK7uNNoUhtwqBAhTpBcXzYtMZ8sI
	3ZlcfmxxYISmokpkD+P4oA7dmHoI7zYXuFCCNzp7qA6uH08dN1H/R9jJdXDXLjeCOpyZr6QGVAO
	W1XDXfvN9+VOl95wXKDcI9D8tR01rcDHnSipcpxImbvomt3DE5D/uboe3NDNGdY6vbDe9AzEuVz
	0FGZHBlwz+/ZJgMAvbSB/spIddGR+XUck5eQDX8JTP9pmUsUk56dSzyHh59AuZ9nuMKg==
X-Received: by 2002:a05:6372:458d:b0:3eb:b9e1:4341 with SMTP id adf61e73a8af0-42707bff512mr1427093637.67.1797319828965;
        Mon, 14 Dec 2026 23:30:28 -0800 (PST)
Received: from lcwang-Precision-3630-Tower.. (125-227-154-99.hinet-ip.hinet.net. [125.227.154.99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c83c89d2sm840244a12.1.2026.12.14.23.30.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:30:28 -0800 (PST)
From: LiangCheng Wang <zaq14760@gmail.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: "Thakkar, Devarsh" <devarsht@ti.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Menon, Nishanth" <nm@ti.com>,
	"Raghavendra, Vignesh" <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	"SAHU, JEEVAN KUMAR" <j-sahu@ti.com>,
	"Hegde, Yogesh" <y-hegde@ti.com>,
	"Sadik, Shaik Mahammed" <s-sadik@ti.com>,
	"Bajjuri, Praneeth" <praneeth@ti.com>
Subject: Re: [PATCH v3 00/14] Add DRM driver for Solomon SSD16xx e-paper display controllers
Date: Tue, 15 Dec 2026 15:30:03 +0800
Message-Id: <20261215073003.3145228-1-zaq14760@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ax-zZGuTCiZkyrHR@houat>
References: <20261019213726.4145532-1-devarsht@ti.com> <xlv1o6bweu88.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb> <avMWcdpHuf8CX41p@houat> <ff738606-0ca7-44d9-8389-43bafd624b9e@ti.com> <ax-zZGuTCiZkyrHR@houat>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 01:26:39PM +0100, Maxime Ripard wrote:
> I guess part of that issue is that you don't have a compositor that
> always run, and maybe that's your issue right there. Having one always
> running would solve both of these issues.

Hi Maxime, Devarsh,

I'd like to share some experience that supports this.

I previously wrote a standalone DRM driver for the Mayqueen
PIXPAPER-426M (SSD1677) [1]. As discussed in that thread, the plan is
to fold support for this panel into Devarsh's SSD16xx driver.

Using a downstream version of that driver, I brought the panel up as
the primary display of an RK3588 board running Android 14, with
drm_hwcomposer and without any custom KMS properties. Since the driver
uses GEM SHMEM, drm_hwcomposer imports the ClientTarget through its
regular PRIME path. (The slides also mention a CPU-copy workaround in
drm_hwcomposer; it was only needed with GEM DMA and is no longer
used.)

SurfaceFlinger acts as an always-running compositor, so the DRM master
never changes; apps starting and exiting are handled entirely in
SurfaceFlinger. Screen off/on simply disables and re-enables the CRTC.

The main kernel-side gap was not a property but the vblank and commit
completion events. The panel has no scanout or vblank, and a refresh
takes several seconds, so the demo driver fakes a vblank (downstream
only) and sends the commit event only once the refresh has finished.
drm_hwcomposer waits for the previous present fence before the next
commit, so the pipeline throttles itself to the panel's speed.

The driver currently always does a full refresh with 1-bit monochrome
output.

I presented this at OSS Japan 2026; the slides are at [2].

[1] https://lore.kernel.org/all/20260529-bar-v3-0-5c2ac1c751ee@gmail.com/
[2] https://ossjapan2026.sched.com/event/2YNRL/

Best regards,
Liang-Cheng Wang
