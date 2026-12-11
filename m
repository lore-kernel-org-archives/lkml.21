Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999085;
	b=eaYrE/9h7/khEQUDx+86fe5clg6ao0llpX2QY84cilbL3JVtvA8vVt+YAkBqBbimy0vS
	 G/KolINq35bT5/g4dVOCfrrXWDAB4CG2vsq2ZmNgSMhjMX/75N+36rkJzJdO7OOm+1u1g
	 llql0Hkzi/QthiORB8TZlDUTyNDYzSdmXU3x8R7Ze6XCP+gjyIuO394PBPIY1G6p0YanL
	 j1tQt2dp8K5ogKYT0/fEoX1h7EMzfmkeV0F7coy0UGBkVIjTdwoaaGnieM+5KPe+1sZrB
	 0OZKcLSz5BFDCgG5sJ+B1ttQMd0BjeB4x7YPlHf9ySHwmYBTF+j4aiv4PDbibB0VnmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZLfBgWJUVYzuc5h4HxwhXssOa+4T/y0AAoBeFjOsYT8=;
	b=m/DMke+BGKGLS1TfNuROlVxtQxahLS2eaQ/jMLi+v5kzVgNiMMsRRauHZk7JMEujoGSQ
	 OkgzBcYnVCWBfs37KjN78wYp6v7a8mrC3h2qtO0hhGT+DqD8IS/rBlLx/HDbK8pZ8I6zr
	 UYqTyDWvVAo5YUVHW4GvZJLN3LackQ3hFgMmJW1xYEh//usuApT33MsuatT3JSL5a3weI
	 DZ7ymmGY99h++cUeIJAotik0YKjAxgIGBiVhsHpDmN1wWcbAi/qhsvZLoJ1SX6im0x4yQ
	 5rISikMXkJX/FThe3Qiysyd9vYUHLAIzjD1briSfSCMHUqgJh8k8Ph8W5s5CLn3vs0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=037Z98Ei;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFB6606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFB6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=037Z98Ei
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-7f421638271so115767a34.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:24:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999084; cv=none;
        d=google.com; s=arc-20260327;
        b=cMJZGSf+bxSwEWm9+MXycyvLXcfJk11CnykQGUf+vUhjrlwSQPutJvrjlkIet5YnIS
         gMMSeiJ1+0rweQ4hTJbxk9zMtRANs5UU/eCzgugo826/Im4Q6EVykuxJuaEaQwKBb3xt
         SJoWQPPvHpJrJGSwbf3IuG3O7FI8rX7VqtdUWEeRmlYjhbAAV5QU6nd2kommGq2Cqgtk
         LDfZ/YflQhhM/AoidT+sNzI8LawS93CSeFb0iTHm8FZE8zRXpMF7bkA84vNLYG6sZ2gj
         eTAP3pUCnGRoJP0LOdoiZ+Q7I0Nz/OOzhVGTreINPGzlzpLZtsBHPs+H4EWgbTBb/jdi
         eIlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZLfBgWJUVYzuc5h4HxwhXssOa+4T/y0AAoBeFjOsYT8=;
        fh=73liKK2myZDxrLWgLcjGn/uxeB2RMeGNKyqI1gnzOhI=;
        b=WetxaaFDBHhZaqAcRHnCwpj03VzB5AqXvED3Clye6n+qhCd4FIGQvwDZvpjxHXCYj5
         CkL85sjL9nAGiw8M0OCQA7Sb+NydUZlLlzwigOb1Irkji/ItRJPSCxz3N5jxe0kzhI/k
         0aRIg4dy0NS+7emnpzrXGNJVySLPf6lmKpiTz3E9Y5nSA9mVpTFoYzIapsDNF+L1viQw
         5EPrVmMt/zwzhkXMYQyWBZf6Zl4JMJM7pDGW6vYNGKdciJI7Psd/eh1e2tYLW6LgBL9z
         OvNlozXjtwDI3zWasojinmTZSNdUZbNa/DcqZOJAJRIw1RpTr2qE0c5bZ/nVkDOb3usR
         kA9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999084; x=1797603884; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZLfBgWJUVYzuc5h4HxwhXssOa+4T/y0AAoBeFjOsYT8=;
        b=037Z98EicFJoxVh6gBh9QcBp09FejgzX8uVwB0Mt+IkGRj1ItMu6e/I4K9eHBiF4f4
         EpJ6TNxDcEVOHgBgHbiVigMvohp7tD9sfQ6khJyrZBG6MMKtFvB5bl94WMMLIpQwcPeM
         kSxHdT9KfaEJ92AhNszvyCnAllYGEtqaMWVmcUBrNkwd2wn827ps6HoIaQEHDgER86DX
         X+atttzLeWq54GoVnCYKjh26jpEhX3FobO0b7932cUWMEgZWNzfq82ZRJs5K6I48eVj8
         L+SgEfSKD42j1D81bqOJQgeG0gaBK8ywQvazsa740V9HnE94dMeZeJctxej6twAVjc8Z
         VpTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999084; x=1797603884;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZLfBgWJUVYzuc5h4HxwhXssOa+4T/y0AAoBeFjOsYT8=;
        b=uUelqXrNneZ/wBROjuyrpC7KpS+nHma65hafYeAEcnwtkDjjDTWDlFd/otYZNauGX0
         eNZBlWIh77isSjBoW3+V2v6urYOtm08SeKW9ChsLFZlUgBd1kfZU25YEBv1KTrRIXjb/
         uJkMn3VMdbOAEgSrG5m6JULESPjjnGekFVNbbcjLe2fX9NypjxT3jacHzHxWqnjGZhPK
         V7SWoBtuKA1P6eKCRiMB4OwfMv7d1IQc0rXb3avKMKZ3SxZTQv1BZ4wsQCGJfHf9/jVY
         ItGM2kL/iM9EsimsbOlIthZ3AGSWJGzd9ejBV/URHuIilWQ09fMuKAi/vBllAzB9DEjH
         BT9Q==
X-Forwarded-Encrypted: i=1; AL+hErGny5SakqihbCd9ZJ6Yu+m60pl/Iio+1VACLnh9crpLOgtGV1hBZINg2t+3zvLkjyi5G+naFOWpI61o4Dw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DpoIVUpgdA1hUvtV8PVwSoJRBgB04CUJ6z+kXjAQ4y3IQs8ym
	xO1TJ1iefuOHrWumLnfi1T8QVhM8JQhbiFjB7QiKJmMjC4JwyO+osE9pxJ45JxmSy+EURuDsTia
	pEoIjwe+ZC4/Td8b1X1xwgo2jVgzHBJ8=
X-Gm-Gg: AZFdTZcQ/Arzl9rY2ZlCAgLH6lJzTWqbaLO+3QklOLWoQ9eJIJgkf4dqYWKQER7rFFH
	gxBBmZDzDz/QsfVLwnYCNqBCwgzUS/OKLk9zlW5KqlkQ+fGqsAFzdGe4WVHR0jzfYpgYOL75iis
	QVRRVQUEelskwOggnlwREw+7xF2Y2gGO6xy7U0RDuJCUe+gfjMOJuxvLQxFO7F5EjNzk0QTfnUp
	qULjfBT8h6K9M3C/VMWc3UcINpkCisGLkhtMp8qLEYwelPGrff6pcZZF4BIQ102t3UUxieKwHk8
	FBfrqBhFAm2uYYclzbdeXD/XNAc4RyMgDtthhlwj1f2WHr6WyLfIvn+JE46DvJHHE6OKcDNaSOw
	N6LsMHmZFScifAXfk5KO5fTwTxGuxE/XCG49XihiQ9ofR3MJtjmq9gL/0jSaaE5Sg44JVmyCQ+q
	0QbSJ9EpYy0UxZ2+TZvUjCKJ8iFsnE+4/wfxSj9+I5iLIihO7tKKMuiebD5nw=
X-Received: by 2002:a05:6820:c0c9:10b0:6d4:d6ba:c744 with SMTP id
 006d021491bc7-71c4cc272d1mr2359167eaf.0.1796999084124; Fri, 11 Dec 2026
 06:24:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
 <20261209-amd-staging-drm-next-v2-1-8d301401c16b@amd.com> <6e446e3e-1cde-4121-a6f2-2582b00b94ec@amd.com>
 <27e4d10c-992d-4c61-b690-b46d9d44269a@kernel.org> <06304278-540e-4326-8475-0fa0ecb51ef2@amd.com>
 <179691164619.136079.9426672205250245524@jlahtine-mobl> <1edd47f1-2d0c-4905-afd3-04c518d64d67@amd.com>
 <179697451416.14906.4974993424935964073@jlahtine-mobl>
In-Reply-To: <179697451416.14906.4974993424935964073@jlahtine-mobl>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Fri, 11 Dec 2026 09:24:32 -0500
X-Gm-Features: Aa3M54pG0UsfqISctzZ27a9yDSWYnof6YC4v0IQ54FF8dQVETl0vXnHH0hYeRkE
Message-ID: <CADnq5_Pdj1Drw_r3==SRQmdig4BsZfS+Ax+rW+RTQgvmwE9hng@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] drm/sysfs: add a gpu_type attribute
To: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Cc: "Lazar, Lijo" <lijo.lazar@amd.com>, Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>, 
	Jani Nikula <jani.nikula@linux.intel.com>, Lyude Paul <lyude@redhat.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Mario Limonciello <mario.limonciello@amd.com>, Mario Limonciello <superm1@kernel.org>, 
	Matthew Brost <matthew.brost@intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Rodrigo Vivi <rodrigo.vivi@intel.com>, Simona Vetter <simona@ffwll.ch>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	amd-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
	intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:51=E2=80=AFAM Joonas Lahtinen
<joonas.lahtinen@linux.intel.com> wrote:
>
> Quoting Mario Limonciello (2026-12-10 16:25:43)
> >
> >
> > On 12/10/26 08:07, Joonas Lahtinen wrote:
> > > Quoting Lazar, Lijo (2026-12-10 08:06:45)
> > >>
> > >>
> > >> On 10-Dec-26 11:07 AM, Mario Limonciello wrote:
> > >>>
> > >>>
> > >>> On 12/9/26 11:28 PM, Lazar, Lijo wrote:
> > >>>>
> > >>>>
> > >>>> On 10-Dec-26 2:15 AM, Mario Limonciello wrote:
> > >>>>> Userspace has no generic way to tell whether a DRM device is a
> > >>>>> discrete or an integrated GPU.  A sysfs file can be read directly=
 by
> > >>>>> scripts and udev rules, while an IOCTL needs a program to open th=
e
> > >>>>> device and issue it.
> > >>>>>
> > >>>>> Add a gpu_type enum to struct drm_device that drivers can set bef=
ore
> > >>>>> registering the device, and expose it as a read-only gpu_type fil=
e on
> > >>>>> the card and render nodes.  It reads "integrated" or "discrete".
> > >>>>>
> > >>>>> The file is only present when a driver sets the type, so a driver=
 that
> > >>>>> has not been converted does not report a wrong answer.
> > >>>>>
> > >>>>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> > >>>>> ---
> > >>>>>    Documentation/ABI/testing/sysfs-class-drm |  9 ++++++++
> > >>>>>    drivers/gpu/drm/drm_sysfs.c               | 38 +++++++++++++++=
+++++
> > >>>>> + ++++++++++
> > >>>>>    include/drm/drm_device.h                  | 25 +++++++++++++++=
+++++
> > >>>>>    3 files changed, 72 insertions(+)
> > >>>>>
> > >>>>> diff --git a/Documentation/ABI/testing/sysfs-class-drm b/
> > >>>>> Documentation/ABI/testing/sysfs-class-drm
> > >>>>> index d23fed5e29a74..fc28b32357293 100644
> > >>>>> --- a/Documentation/ABI/testing/sysfs-class-drm
> > >>>>> +++ b/Documentation/ABI/testing/sysfs-class-drm
> > >>>>> @@ -6,3 +6,12 @@ Description:
> > >>>>>            used to display the boot sequence.  If a display conne=
cted to
> > >>>>>            the device was used to display the boot sequence the f=
ile will
> > >>>>>            be present and contain "1".
> > >>>>> +
> > >>>>> +What:        /sys/class/drm/.../gpu_type
> > >>>>
> > >>>> Can this be made as a generic dev_type?
> > >>>>
> > >>>> Thanks,
> > >>>> Lijo
> > >>>>
> > >>>
> > >>> Yeah of course.  Where are you going with this?  I wonder is the en=
um
> > >>> sufficient enough when making this generic?
> > >>
> > >> I thought accel type (+ any variants) could use the same.
> > >
> > > dev_type with "iGPU" or "dGPU" returns for integrated and discrete
> > > GPUs respectively might make this easier to consume, indeed.
> > >
> >
> > As we have other types of accelerators besides GPUs, I'm cautious to us=
e
> > GPU in the name.
>
> But that'd be only returned for the GPU devices? I'd assume you would
> then return "iNPU", "dTPU" or whatever for other class of devices.
>
> > That's why I intentionally picked 'integrated' and 'discrete'.
>
> I'm not sure the classification of integrated vs. discrete is that
> clear cut outside of GPUs, or even within GPUs.
>
> Is it memory access over PCIe vs UMA? Is it presence of VRAM? What
> about accelerator without UMA but no VRAM? Being on same SoC as CPU?
>
> If it's about UMA or not, then wouldn't it make more sense to call
> it "is_uma" or something along those lines.
>

Maybe instead of type, the attribute should be local_memory or
dev_memory or something like that?  I think the presence of local
memory is what we are trying to convey here?

Alex
