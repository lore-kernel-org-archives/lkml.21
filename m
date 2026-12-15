Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797373666;
	b=HxRUtrGR/Sc0kBknTBs+oXrZ7pprCjWLON+hs00uBOcjx62FsnRU6bDt5v0vUT33IvwV
	 0OAZDrN87+eKvaO9PyLzp67rzrYfl0fylfJ9VAAJ0xOUl/mRBP1fOKRoRMtUrgvSdI10p
	 IXMD+ULUztp6WHSxtkZjxj7Zk42l1dZRwbmAxfV902jQljYWw+UxXBuTdYpik9pu1ODHs
	 DyUj2Ls/dEpkx0Web8fjCZGi40eflK2qzxgp6qPHjtd4Ob+OJF1UsjF66svMJSLo10L8X
	 qNLRyqL8/wvZGAeDYBa36htZ1A6KhDNq/YYWzIrS+EjrWAVYjJFH5cYCJ3NaTjIXXHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jVd1m+hFoZv4cqOa+Jgw9NtoNFrJ9srEiPn8JJd+XAE=;
	b=u1EITzZBpbGqtLS/5mSEWLqDEFyc1F+QINoa6LHdRhRa+yEiC9zTdDrLotEEI2xrkBer
	 i2JY0LD6/qtLYLeF9xP7bficI7srGeMhCoyq5O16GMDziB8cNaQcsYTelbhnmKHW8LM18
	 uwxw4YyfMLg8/ToZDYHNlYkR9QW/5Kx5xoJ1FcTduuA3J7K+dC1U2XVnAupZ3d8Dy8WTk
	 Em9LoGBuNtf/qdXmC98pIovsCIotChpbPAFn7oB3x6J04MDFzguNSUul6zZWvH1lSbS7Z
	 7D5wnoloWSXeYRHYoagJvZ8/3E4MGlSQIgCRld4Psyvpd4XussbK95C+wt9SeLXZoEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nadox.se;
	spf=pass smtp.mailfrom=nadox.se;
	dkim=pass header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=NxnlgjF4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9667D606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9667D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nadox.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nadox.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=NxnlgjF4
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so1486932a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:27:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797373664; cv=none;
        d=google.com; s=arc-20260327;
        b=AkwcEvpcbeivexUxUFGzy9CWwXJNVZew+nzMxaJqElOKcnzaSrrbG60XVarfB07ICN
         XZ0Vp9YFeXAy4r0ToFbyA+AbgW0LnnLNZwIXyEQy2lV/gEY2DXYFztJDq3NUnqhLAf6s
         frWhb4GCXIyHAN28pgtPqKZZ7MKGmd9dNYbmp6q+Wozt/+/1f1xyOCDVdWawP7iARQWn
         2IpGTvHcUSndeignq3PyUoL/sUAmlqmAxkJaAMNaR6KhW1Wz/2y5TpqIWbO8BO6Dyegg
         7noDxcrDcX0u0gD8xRD+7EvWiITzCvVRKj8DEpKiFd5COv1oB8uB5DrAEJpxfFoyiz+4
         nwGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jVd1m+hFoZv4cqOa+Jgw9NtoNFrJ9srEiPn8JJd+XAE=;
        fh=HIzmcTNRAyAQukhqfRGLEFg+ZFtYGUtT1dunFzqQTY4=;
        b=YctX8X7IdKQcHKq7N6mQCEGuuF2NbYBjkHJ9IIYo+ce6Ioo0E0kutyoLTZAfR4wEGN
         o911iXzxv9xoxMY++4zxg4du3cEfvPQ5g6hFHel0EjwMC1vgkfQ/uVUbbyys+6dlJDP+
         gM76JOl2VKlld7/yBLWL3Gbk7dn6M6ubLcZG68osBxPwbQXhtTMIRn8p8bd0yQX8IOGu
         FBhBr/SjLKktlndFKoDqkj58w5B/oN5CQghwNqdvQ4DSfwMrRrtR+jF+7Dr7gvhAAJPm
         M1T2fIHG+Dqa4PTFGZGZrdojHTAoNZt3bHpIuZIRZnW1ArwKkcNWcVBLloNtEhPKsXhO
         badg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nadox.se; s=google; t=1797373664; x=1797978464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jVd1m+hFoZv4cqOa+Jgw9NtoNFrJ9srEiPn8JJd+XAE=;
        b=NxnlgjF4jd98mI8i3nHDUbBqke/7hDqLPGpX+TAg7syMXmd0uqkoK9sj/m0Y1kEMqD
         gT138qW5b8V8ibmG2Dp8TrAloMbiRYWFde8iteGOgjtdS35HkPHIpWlmoCmPXYvb6fwz
         6b4g4aUocuEbQgqW3vKnSOKYdgvgHMtZdwbSDVItnijfUzJwB7fjA4KEkyg6mtgALJ+n
         oUpMBvWfnscRRCIWITpfQyl/A0VJaaKbE3O/OWAVCnSwM/TnRNKMa5v6dfqi76tjPUsV
         FF+qys4okUebA+X4+9i4h735Thc4WZjzhiSRgVhXT+mOh9RFWfgFXTMIe0E/JQJYt+eN
         J1Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373664; x=1797978464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jVd1m+hFoZv4cqOa+Jgw9NtoNFrJ9srEiPn8JJd+XAE=;
        b=opr4zfDv0PiFLp8kZ4ANbcABXzLFzYLQEn7dMLbkK8BZHlgtpzWdYbpkvEFg07SMBZ
         2DpRGKEkB2UTb1Go9WZxZBdLMs629wuNyhnDBn0U3RucuW7MI2OxvhgiKgZn8Swk1gvF
         kP9LraffKAwLmlLAM5QhUbJsY67YoCZ8DNrYlQNJx6WMZkqxJhnZxySsfm4suG5z+vl0
         s/DxHcHVD5FWbhSOIwPBnvN8hsfu14hMy6mZ6nN2ZcNaEDj8nX7r6lwBv92yNInJNkJU
         4X0jOxxgBIei/FNEKkIqlzuz+7vvp+elEINj/5Mon8qjUH52Mffz1G5cyruOqczib2hS
         cK1Q==
X-Forwarded-Encrypted: i=1; AL+hErFZD7Y8HTe8ySc4odBRxcDRjVMiu5RNGtVg3aO0AMsmKFObzW37CICHLnhn3wpWfqWNupiA4RiuJ6NS1uM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbTeGu8GVtMF9UvzTBNo0CcX3fG92jJpvnxU/Dwyk7KcriSILK
	eMCSIdUIsw60GUIvIeH1JSy6SsCk+RhtPqT6xrO1nC5icyBBqlIHe1TnlIrfJGRUA/fOxRE5wtR
	Qs0/Fof0Er2tO4Tto9L0Yykx46eBXEZm1x0hixaeQ
X-Gm-Gg: AZFdTZdoFR/089rSToe+vhI5LJjsXVqi4EfXFKDDsTl6lm2uVDHiolXmUQNtiNg2p2C
	FQUra72EC9f7jASAnsCAT8jhhNQGlHRqiwyvxXs+yo31Jk0+LQAvVpBiEWJ+K5RfaHJDPWCWy5c
	tQqHCbb6bcMe3gVGgTBy9JYcF8jysD3ndYWWu7qanLfRMag1Hdee4Yj2XhBn0UOvKUXtATbcdwk
	5MMEm3ALA+5QoA8Oa1FYJTwe2QOz8GTdia6Dn0Zbs5fXNtU2rRfHYXX3j8Ziok9hdSmC/OUV2tw
	WKFWYsYm8QugNmmT2k2KMQDbvBOPLVnK4bI8YlFtQcXLlr6LTXMXzivTDus68d9358tLoCxQ5FJ
	wLw5ey3O7XJbKsH+g5biKgAFCPzXqQlBiDRHB86tvUR0lBbnSzjsFEm8TZkS8HOaTc+jYesmbWf
	y9Y/W18Uaagez89rZQ3ham9mCmoKc6MsiJwxHcNT6eY5Mujfk+vJyjAwg=
X-Received: by 2002:a05:6402:2102:b0:6b9:c43e:19e9 with SMTP id
 4fb4d7f45d1cf-6c960b58a07mr229530a12.16.1797373663747; Tue, 15 Dec 2026
 14:27:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se> <ayFwANyYfKsZjL6X@houat>
In-Reply-To: <ayFwANyYfKsZjL6X@houat>
From: =?UTF-8?Q?Andr=C3=A9_Jerleke_=2D_NaDox?= <andre@nadox.se>
Date: Tue, 15 Dec 2026 23:27:30 +0100
X-Gm-Features: Aa3M54rLNTWaAn8gUONthotUx2pWUXzeadZWK1rTTebx4436EwwpWLzlYBaw9jw
Message-ID: <CAMN5SjaCtwsiqs3B0xjxEmvuVsHbhnUDPdKOnrvEbAMZXW3x_w@mail.gmail.com>
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc" changes
To: mripard@kernel.org
Cc: maarten.lankhorst@linux.intel.com, tzimmermann@suse.de, airlied@gmail.com, 
	simona@ffwll.ch, dri-devel@lists.freedesktop.org, 
	intel-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026, Maxime Ripard wrote:
> > If "max bpc" changes, connectors_changed gets set, and that always
> > causes a full modeset. i915 and amdgpu compare the old and the new stat=
e
> > and skip modesets that aren't needed, but they only clear mode_changed,
> > so it doesn't help in this case.
>
> Then it might be what we need to fix.

Hi Maxime,

Thanks for looking at it. I checked that, and I don't think i915 can
clear connectors_changed. It sets it on purpose when it wants a full
modeset that the fastset check must not skip, for example in
intel_modeset_commit_pipes_for_atomic_state() (used for link
retraining), in reset_link_commit() in intel_tc.c, and in
intel_dp_initial_fastset_check() for an unsupported link rate. If
the fastset check cleared connectors_changed, those would turn into
fastsets.

> That's not the same thing though. max_bpc is the upper limit userspace
> sets. output_bpc is the actual value used.

You're right, my comparison was wrong there.

> As far as I'm concerned, the connector did change but the mode didn't
> necessarily. So it's not really where it should be fixed imo, if it even
> needs to be fixed.

The kerneldoc of struct drm_crtc_state says that mode_changed,
connectors_changed and active_changed "are intended to indicate whether
a full modeset is needed, rather than strictly describing what has
changed in a commit". That's why I picked mode_changed: a driver that
doesn't compare the states still does the full modeset, and a driver
that does can skip it when the result is the same.

On this laptop the panel goes black for about a second at every login,
because KWin sets "max bpc" when it starts. I first sent a workaround
to KWin, and Xaver Hugl closed it with "The unnecessary modeset should
be fixed in the driver rather than worked around in compositors."

If the helper isn't the right place, would you rather have the helper
leave max_bpc to the drivers, like i915 already does for "Broadcast RGB"
and the other properties in intel_digital_connector_atomic_check()?
Then each driver that reads max_bpc would need to add it to its own
check.

Thanks,
Andr=C3=A9
