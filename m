Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911656;
	b=i2vGu/V6AQZxR7Of4CFiLcSmWhSJlRFVN+lPW7N+JZdDBCYPeNoZ3zhrr3iZaqjbzuZ6
	 mAXTbmqthIySP3dmLKSBHTlHGOPSYkUJ+RkbfhaQuckx8YCQBWOx/ptvxx9VV9CiWmpVD
	 Tu+r03wloap7LCKBRVivEpjr/br+7PhUF7T+ZSm/0CL9ZlTGRpZFsHOENcGoQpVaAasBw
	 J3+gVAkE694beF9Ysv9DKhMtUPVTD8jdRFyVZua2UAA02VwX7WRWSiy6Xgr1Cop5GrHzz
	 tmVfW16IJMaDtdoO4vHKxIT/G2LroVWHF5Jq4fqTPUZaOrc1300t7GHQtjL2tDEWNcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911656;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:In-Reply-To:References:Subject:
	 From:Cc:To:Date:Message-ID:User-Agent;
	bh=iII1mhV8Z+eXO2DL1IBsnZ7HVytI+t1u3EwSadbyK6o=;
	b=U5B4ehjVilDWEb0V8wcsSMraGlyEEdhcW4MuuMsHcLDXbEQmoS7ghCIHXOd4M1EY8DyR
	 1ZwcvDE8xQ0GJfCSvbcbwkE5P8dUe7FuOAVoHvcpzVjF3CyAiBC8YNdo68llrkcXLrE5s
	 us1zj5AFHgJVb0WqRExNDNeGyUCNJGQGrQ4TwBpR60nNlFu11SKIeS++Fo3/mUypBoekA
	 75mgm8mW9ymHhk20BHycmxnjrqYx3mTMaVupmj92JD0VOtpXqr6G8XtvOk6MJGYhiYwvt
	 dB2A9DDbSwoAFh7cyVYCuqLARggPTJ1EjC9uzbmo2g18dTcmzFwcxEKuGMunl1haefA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Nw/GwA6Z";
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD2C606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD2C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nw/GwA6Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911656; x=1828447656;
  h=mime-version:content-transfer-encoding:in-reply-to:
   references:subject:from:cc:to:date:message-id;
  bh=iII1mhV8Z+eXO2DL1IBsnZ7HVytI+t1u3EwSadbyK6o=;
  b=Nw/GwA6ZzWECToFzJGIJc2JCbSg02RjmK9Dlsq+uZxM6p5JsyQklqUzG
   wiYSSUGDo+9lShF63RacZn7vcRgjov1DwwQO3pxuWHLerq0lK1BHl0g1S
   9dTQezpwaFKalr9q8gQ5rv5uitjhgSe1uMkbIcFaWz4zOgmvcojLIFoyu
   jMONL/BCQ78EOwfs3LJRjBudWCr3dNSc6ZpBy03QTIcIp37KoNVeC/uFo
   LGyrXOZGzmcVQbtY4KzHIGHD0nT6Pv802rAX9rCBdd7epA7IdxD134jR0
   qhDsWJiSsNVfgspsiNhuzHK5bXgQJtT1OQ07/i/VFFfmeEEsjPUbxZWO2
   g==;
X-CSE-ConnectionGUID: dGQjDYW1Qpi+Nzlbcu0eaQ==
X-CSE-MsgGUID: vhHgemWcSVeOka2x1+6lmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5779490"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5779490"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:07:34 -0800
X-CSE-ConnectionGUID: XcCUeMaORD+F9Zek03eoOA==
X-CSE-MsgGUID: rtlnFw1wQsWzJW+xp8LWjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15704205"
Received: from hrotuna-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:07:28 -0800
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <06304278-540e-4326-8475-0fa0ecb51ef2@amd.com>
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com> <20261209-amd-staging-drm-next-v2-1-8d301401c16b@amd.com> <6e446e3e-1cde-4121-a6f2-2582b00b94ec@amd.com> <27e4d10c-992d-4c61-b690-b46d9d44269a@kernel.org> <06304278-540e-4326-8475-0fa0ecb51ef2@amd.com>
Subject: Re: [PATCH v2 1/6] drm/sysfs: add a gpu_type attribute
From: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Cc: amd-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org
To: "Lazar, Lijo" <lijo.lazar@amd.com>, Alex Deucher <alexander.deucher@amd.com>, Christian =?utf-8?q?K=C3=B6nig?= <christian.koenig@amd.com>, Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>, Jani Nikula <jani.nikula@linux.intel.com>, Lyude Paul <lyude@redhat.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Mario Limonciello <mario.limonciello@amd.com>, Mario Limonciello <superm1@kernel.org>, Matthew Brost <matthew.brost@intel.com>, Maxime Ripard <mripard@kernel.org>, Rodrigo Vivi <rodrigo.vivi@intel.com>, Simona Vetter <simona@ffwll.ch>, Thomas =?utf-8?q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, Thomas Zimmermann <tzimmermann@suse.de>, Tvrtko Ursulin <tursulin@ursulin.net>
Date: Thu, 10 Dec 2026 16:07:26 +0200
Message-ID: <179691164619.136079.9426672205250245524@jlahtine-mobl>
User-Agent: alot/0.13.dev2+g40c57d620

Quoting Lazar, Lijo (2026-12-10 08:06:45)
>=20
>=20
> On 10-Dec-26 11:07 AM, Mario Limonciello wrote:
> >=20
> >=20
> > On 12/9/26 11:28 PM, Lazar, Lijo wrote:
> >>
> >>
> >> On 10-Dec-26 2:15 AM, Mario Limonciello wrote:
> >>> Userspace has no generic way to tell whether a DRM device is a
> >>> discrete or an integrated GPU.=C2=A0 A sysfs file can be read directl=
y by
> >>> scripts and udev rules, while an IOCTL needs a program to open the
> >>> device and issue it.
> >>>
> >>> Add a gpu_type enum to struct drm_device that drivers can set before
> >>> registering the device, and expose it as a read-only gpu_type file on
> >>> the card and render nodes.=C2=A0 It reads "integrated" or "discrete".
> >>>
> >>> The file is only present when a driver sets the type, so a driver that
> >>> has not been converted does not report a wrong answer.
> >>>
> >>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> >>> ---
> >>> =C2=A0 Documentation/ABI/testing/sysfs-class-drm |=C2=A0 9 ++++++++
> >>> =C2=A0 drivers/gpu/drm/drm_sysfs.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 38 ++++++++++++++++++=
++=20
> >>> + ++++++++++
> >>> =C2=A0 include/drm/drm_device.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 25 +++=
+++++++++++++++++
> >>> =C2=A0 3 files changed, 72 insertions(+)
> >>>
> >>> diff --git a/Documentation/ABI/testing/sysfs-class-drm b/=20
> >>> Documentation/ABI/testing/sysfs-class-drm
> >>> index d23fed5e29a74..fc28b32357293 100644
> >>> --- a/Documentation/ABI/testing/sysfs-class-drm
> >>> +++ b/Documentation/ABI/testing/sysfs-class-drm
> >>> @@ -6,3 +6,12 @@ Description:
> >>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 used to displa=
y the boot sequence.=C2=A0 If a display connected to
> >>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 the device was=
 used to display the boot sequence the file will
> >>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 be present and=
 contain "1".
> >>> +
> >>> +What:=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /sys/class/drm/.../g=
pu_type
> >>
> >> Can this be made as a generic dev_type?
> >>
> >> Thanks,
> >> Lijo
> >>
> >=20
> > Yeah of course.=C2=A0 Where are you going with this?=C2=A0 I wonder is =
the enum=20
> > sufficient enough when making this generic?
>=20
> I thought accel type (+ any variants) could use the same.

dev_type with "iGPU" or "dGPU" returns for integrated and discrete
GPUs respectively might make this easier to consume, indeed.

Regards, Joonas

> Thanks,
> Lijo
