Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933586;
	b=fyIiWrsauYYHp+YKCi6JPHSqPK/sYmVRitk+SZPcOVXzCUEI232pXjVS2aWmCDC4OYJJ
	 l+8cIOEGuF0dfyVHMT/CGbl4Ftcdt960SQd/9t20RPz11shbjHnPR/Cu0coET6N+9Dscw
	 cMoyQuesWCB3+CCdGLqven158EGiAH78Xi89gki+iRIzSBXssBdxMjkb1gcJJfUcBlmev
	 XPGLU/2ktn1iBYjlh4w53GBQhbVkYW5SDmsCkETn5cwolTeyRuxuJs8rPlfMKq+/yib+r
	 aQYMZvAuka91RKoSEAWfr/w1u083hTKzUwzGKLoQEN4RcnhqHidDphD3oRZ0I5eCXwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933586;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:Subject:Cc:To:References:
	 In-Reply-To;
	bh=X4HBGU1z1F4c1gsWh/rDBXGwkn805OBS9XgGTPYH7QY=;
	b=Gf5Ib4poJq4Fe6nrnuVeLXd68BGFDcuqAe/J18hBKHZ7qiEJ/4CzvM2dhmpaa8zjjr8U
	 4evPQJtGOcSNBklK3SbTThc/xWJJKMv/nRqdyTAgk4PMhJkHYVyuyrUWG4m269t24qFkl
	 Vu62MF+dW91MzhC8FTGoe/qUkGIWt4ZIBMEpLiBSA2LfDxsymXt+HvhGU/UxKruqs4sY3
	 lJkOtCggz1S1W3ynESdTRVQPqXbDxXJT3Oh4SBM+myzti7C8+pQgjQhagWHYneKhCMoUB
	 KG5NWkrqV2Yff8u2yUn0xbJ7WMaA3O6LajTRvgUwDqq/7ppKR0qE7xxbaJU9enKpotQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BhRO/Kwx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7434D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhRO/Kwx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 254FE1F0092B;
	Thu, 10 Dec 2026 20:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933586;
	bh=X4HBGU1z1F4c1gsWh/rDBXGwkn805OBS9XgGTPYH7QY=;
	h=Date:From:Subject:Cc:To:References:In-Reply-To;
	b=BhRO/KwxNI/DFLZw8c9no7IhC85HhLiChTV4ExtNGQPDv7Y0abFPAtwXBehtVi91B
	 FpqPDyb4yX7Gk2rP7fte1CGa6hqklhnw4AkM+ZsPE39Tx2R8JarCr+nvLv60Z6A7je
	 u87H4FZkgqNvu9dnDvRKk5EKYptLdNj/Ng3RZjaimiw9ifW/G/VCAZbWAQ2TDyniU8
	 CUfugDOrZOXzO5BJz9ibJetD+RCuccHN8ImOJZdrYFSjuVLuSQZVzyeb6LyPE7Eajj
	 gtaLGNvFe54pBeyrAxU2coC5PyWfTQjjDTI4Gzv73NFD3rQ1OYf/Xy9cozc8fpLEtX
	 6D9HLRWUyEHPg==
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
Date: Thu, 10 Dec 2026 21:13:00 +0100
Message-Id: <DNHBSITVX8NU.1KZXSFNL3X0DL@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v3 0/7] drm: add a generic dev_type sysfs attribute
Cc: "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Alex
 Deucher" <alexander.deucher@amd.com>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, "Jani Nikula" <jani.nikula@linux.intel.com>,
 "Joonas Lahtinen" <joonas.lahtinen@linux.intel.com>, "Rodrigo Vivi"
 <rodrigo.vivi@intel.com>, "Tvrtko Ursulin" <tursulin@ursulin.net>, "Matthew
 Brost" <matthew.brost@intel.com>, =?utf-8?q?Thomas_Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>, "Lyude Paul" <lyude@redhat.com>, "Min
 Ma" <mamin506@gmail.com>, "Lizhi Hou" <lizhi.hou@amd.com>, "Oded Gabbay"
 <ogabbay@kernel.org>, <amd-gfx@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <nouveau@lists.freedesktop.org>
To: "Mario Limonciello" <mario.limonciello@amd.com>
References: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
 <DNHBBXKBY6C3.3OQOKT6ETFN9O@kernel.org>
 <b5bf2eee-c4d4-4694-ae8b-3585e582eb1f@amd.com>
 <DNHBO7NG0AQW.YCMDRWO8BZXZ@kernel.org>
 <b51007a4-2003-4fc3-99b2-f17f4a051433@amd.com>
In-Reply-To: <b51007a4-2003-4fc3-99b2-f17f4a051433@amd.com>

On Thu Dec 10, 2026 at 9:09 PM CET, Mario Limonciello wrote:
>
>
> On 12/10/26 14:07, Danilo Krummrich wrote:
>> On Thu Dec 10, 2026 at 9:00 PM CET, Mario Limonciello wrote:
>>>
>>>
>>> On 12/10/26 13:51, Danilo Krummrich wrote:
>>>> On Thu Dec 10, 2026 at 8:35 PM CET, Mario Limonciello wrote:
>>>>> Userspace has no generic way to tell whether a DRM device is a
>>>>> discrete or an integrated one.  This series adds a dev_type file on
>>>>> the card, render and accel nodes that reads "integrated" or "discrete=
",
>>>>> and has amdgpu, i915, xe, radeon, nouveau and amdxdna report it.
>>>>
>>>> The series leaves the Rust DRM core code and drivers behind, do you mi=
nd adding
>>>> it? It should be an argument of drm::Registration::new().
>>>>
>>>> Thanks,
>>>> Danilo
>>>
>>> I don't mind putting in the DRM core rust changes, but I'm going to nee=
d
>>> some help.
>>=20
>> Of course, thanks!
>>=20
>>> I checked with an LLM and it thinks
>>> * all 'nova' supported GPUs are discrete
>>> * all 'tyr' GPUs integrated
>>>
>>> Is that true?  If so I'll add those in the next spin.  If it's not true=
,
>>> how do you tell?
>>=20
>> Yes, for now this is both correct; we can also just land this series as-=
is and
>> do it subsequently, i.e. no need to defer this series.
>>=20
>> Thanks,
>> Danilo
>
> Well it's no big deal to send out a v4 with 3 more patches.

Sure, up to you. :) But you may not want to keep carrying them in case you =
have
to respin for the Rust changes.

> As long as those are accurate right now, I'll wait a little for more=20
> feedback on other patches and send something out tomorrow or Monday.

Sounds good, thanks!
