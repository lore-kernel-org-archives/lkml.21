Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977756;
	b=t5cLS03LuQHNfRwqgr9MXAaWIwcdBNkFMiTuTmMyX0wgFTOVF2sae/pH54nQBJ3QfllY
	 v24BFmT8dkBwiPs9FW9bkyMKAB902/cVu75pC6PXKSl7GZqILpGpDBIWZsAAB/CxbEy2S
	 M9EaLjxogiWyQmwYfiDT2McjbRxCO/kTsPngBc39ppu9k7bLnFBfN90VlN70KD88kR3hZ
	 1nDCjE2w6gCGokcITtFqTMRnPQ6xNsIPsvrLzmnpEyN6Nf1gDuyu2Am8wlSEROw/B/c+R
	 c8cO02O9QU/r0qsiI95E1FCPsk0W6OluIiJuTtzWlBbKp8wPJUg65pZ1LTUUpNwMtqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=rN6wf9IA5Tg8aRIdECTGiplAj89wEdW/3qPOrb9lz7s=;
	b=E7t0G18HjwmUgAJfuqvDaqed0sQZgSJEuIoWxav2pUARy2S2GUg7Gd23y4SIkN7iER5y
	 o9qWKSP7t6zSHJ2gattmyvIB1AFhs1uqouNrl6wCA3mJ7VrPdqQwbsPv546J+LA9fb6My
	 PVmL9knxqM8kcUw+iyyqaR7/iJ5CGHgMZHaVH4AkpeDvtR03qZrMTV3nv4KCvNjyEKIOv
	 a01rkwuKq/3XIwPMYQxZeVCJas4bxR4XBpDfSGbiApN2WaxXsRnKEaTKrZA7lgPu6FenE
	 H0YbM/fBRAa/4uHiIbrRGdOe2lX0PspHtCiMVAI7RkHuLafs+S9cd1P1E/LS8ui0ybQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rizvi.nu;
	spf=pass smtp.mailfrom=rizvi.nu;
	dkim=pass header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lrYLY7ac;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A16606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3A16606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lrYLY7ac
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-53644ab1f7bso86235541cf.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rizvi-nu.20260707.gappssmtp.com; s=20260707; t=1795977755; x=1796582555; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rN6wf9IA5Tg8aRIdECTGiplAj89wEdW/3qPOrb9lz7s=;
        b=lrYLY7ac4MKJ+fki2+B4s7Pt60y+sThX2mJqVOGWM3lAf1UhWZdlTYh/YUOfZ3MCH0
         E/Yv6zcQ+Rv5k4Hs89seMGrpAK2+q20BhvB3BZzpPMqJQIqqeyxz6anRd5O/JVR0w1BP
         Wzy3+e4+eyxm9erydWmmUnvLJcRjBndLELXBMa2eMd1YArSQPVzn8/gPJu7ogRv3+M7H
         BsiFAmK/mwy+W1BLBG9FtmINYGpALCMhc9mmIn2jju2HjvIF4i+gKzyNlEpfA/u3NmB5
         dKofh0CIs/VctF8cZLbTsVDIcA7fx0n2mnkVGIDMN7h93+BQH+WT/4J7d4nugevtNhtf
         ev4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795977755; x=1796582555;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rN6wf9IA5Tg8aRIdECTGiplAj89wEdW/3qPOrb9lz7s=;
        b=Jk0gce0loWih/wmkTT1MWk8LeAji0IBQh0UG0ryvl8KYXs5C+zasZmPtKBM77YY+nA
         9XmEX8Lc+cQTySaYG+FqjKj5MSQu42k7fuUjaCHIpRhKyyvkNoOsOMOCjcikr4x66n4g
         SpbOW5uL7eTF/CAhayLgVbIm+qvHVBkC8bj2MCe51chMFlmjEfqR62BrIROZpZLmc9Uw
         98tqIIPn/haEK//LWJz75OvA62NjObLnG+H7XTuCHVBwc0htemdFOzlHmxXkX/ub9+Nt
         FAcDpNVXR3QspgBzt3OenM20Hl7mNMcFiyFfKc9bAYR4bhLwk5woKQFQUUK/6Z9GKCum
         Ndaw==
X-Forwarded-Encrypted: i=1; AL+hErEyAWeUBhjIxyHpylZliLsHjnBtZ8f+TlqPe2+SoyIHtyWMx91G9bCWhHYPnN9O9Q0Kin9qKYJLDHgxrJ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rfhQLH9lbNn0xKtYf0wWHXiFglrv1GqpHXCcD2ZWBg98CmIY7
	iyM3Vfftsc9RI8MAH/CAZSz0YE3lwKkpDxNfiXx1UQ8OaNcfFZoRgqtxgznYezwISxY=
X-Gm-Gg: AZFdTZdSIfGc5c1aW81F8yVP6eVbZ6FUAKppyiL4mEukSb5V13q4DaLNnt5S03kiaXH
	HTY3+fkbzDkhRJx0wgQOBB3NlVpo4nI4+9n4Twomd6X7Dm0J9Mg5jd3TiDghb0K7TROyC96QX/a
	GdLPiEH4EzmkPXqjaWZEWvdaAj5/Ic3qeb47tFi/kX+saDM2Dj58QuLMZ5590Sfu/85cj/bS0z2
	mch0TfsdxISQXABDimUhxMC+x54dODrwhme+cVG/giw58hmWsEqXxdyljvDh+cfln7JiykODOx4
	8i1nEhIowfkAG+MyoSXShD0VWHb6onfXXIfSmi1sW5uBTiwnFZY3JIxgTCJYSuyomyrUEKxED0K
	qxJ1emt9zFyX8ceVCaRY8HKyN4AUZbjyXxK1BoeiyYw+KMCJHeGWV3sXpvycurU76Y3tPC404Ti
	VN9ufIsUp651Za3J2SN8nPnvbkN+bDJdRria/siFqYkb24I+gymIgGkNdY91fBH3oQzjqemJt58
	oip0ggZ+GvevfuDccmmYu38OqLfyjz+IXyzHttvpWSfPAxRF+kfYILU+DzrmdnLsjy/zqcKl92K
	L2nDe5wdK1L6YTFDc+J2EuLBAH8o7uQWRQz1VXZ0MynLCxUkQuV3LQ7m6cO20Pc=
X-Received: by 2002:a05:622a:1b10:b0:530:430d:87f7 with SMTP id d75a77b69052e-55d76a713d4mr515682271cf.47.1795977754805;
        Sun, 29 Nov 2026 10:42:34 -0800 (PST)
Received: from localhost (pool-100-38-3-176.nycmny.fios.verizon.net. [100.38.3.176])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7887b610sm257770441cf.23.2026.11.29.10.42.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:42:34 -0800 (PST)
From: Shan Rizvi <shan@rizvi.nu>
To: Samuel Wheeler <swheel33@gmail.com>, Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Akhil Boyapati <boyakhil978@gmail.com>, Shang En Sim <sim@shangen.org>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261111-omnibook-8eb4-v1-1-3127f45cc338@gmail.com>
References: <20261111-omnibook-8eb4-v1-0-3127f45cc338@gmail.com> <20261111-omnibook-8eb4-v1-1-3127f45cc338@gmail.com>
Subject: Re: [PATCH 1/2] platform/x86: hp-wmi: Only use the low byte of the thermal profile
Date: Sun, 29 Nov 2026 13:42:04 -0500
Message-ID: <179597772412.39.14132285344011156605@rizvi.nu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Samuel, Akhil, Hans, and Ilpo,

Corroborating this on an HP OmniBook X Flip Laptop 16-cc0xxx (board HP
8EA2, BIOS Insyde F.07):

- Disassembling SSDT4 shows the same GTPS/STPS layout: GTPS packs the
  active thermal profile in byte 0 ((RDMB(0xC3) & 0x0F) - 1), EC status
  flags in byte 1, and the posture/SAR byte RDMB(0x3D) (clamped to 0x04)
  in byte 2; STPS writes only byte 0 back to EC 0xC3 and calls WPMF().
- On stock 7.2.15, HPWMI_THERMAL_PROFILE_QUERY (0x4c) returns 0x00041101
  in balanced mode, causing /sys/class/platform-profile/platform-profile-1/profile
  to fail with -EINVAL ("platform_profile: Failed to get profile for
  handler hp-wmi").
- Masking to the low byte fixes platform_profile on 8EA2: initial read
  returns "balanced" and round-tripping cool, quiet, performance, and
  balanced all read back cleanly.

Also cross-referencing Akhil Boyapati's earlier patch for board 8C15
(<20261026030658.119596-1-boyakhil978@gmail.com>) and Ilpo's Nov 9
review requesting a named mask with FIELD_GET() and standard if (tp < 0)
error handling (<741290aa-a266-7589-5372-1554d281c632@linux.intel.com>):
I verified the FIELD_GET(HP_THERMAL_PROFILE_MASK, tp) variant on 8EA2 as
well.

Tested-by: Shan Rizvi <shan@rizvi.nu>

Thanks,
Shan Rizvi
