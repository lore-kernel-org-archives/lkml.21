Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932286;
	b=rVaCU2UtYbvB8m6vnT0+EonGnk8Pr9dfUMaulImXnlZiKudXJWMfQ1tJrLNc3+YYqq39
	 1fXe/53CK1syY3uzKqKMBwXe+OEJcZl9w9IKtg8B9ssJodwCDxu3B1rEBvNrCfxRoDYlK
	 TbQ2Ap8EkYBaA3HQR6cXin/0EZYVNtjWqfM3A2GFbMrPmvLp2lTzV389WQTrZ1Htkhfz7
	 AOSysEnlZpnYCUxrh+jn3/qi2VJDTClA7RGclRjGr2aX4A2OfGDlfIxc5Fs6YxU33kobz
	 69pHWP0urPNsCeiWBomNe127OEWVKHH8cS/HV5Nez8cCxg/pnWHvz3mZk0X27vm7tRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932286;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=LLUs5U6cNA0yp1iWOQC6sg+yKNSNXimBenN+L7hbs7o=;
	b=ShKped8Ae1vmZgxAqV0hvogpUgqTRnnPBIRzMzkUWWmLFf74vhgjO6a1d5V+H+653IeM
	 I/x3Gt60F55gOHLXyIfCqbw384J6X8+TqTdQslA6Qqbs7sqVQWpB7auouKescplkWFkUW
	 2hxZKUiV3ZwX4jdJpTcjXhmNHQ1A0nhpOmsoGUOAo12A20X9tMT5/EoXi+o4hYBEun5Hj
	 g09Um8UENmQ6y4Zl9L303PpIu2SwEGVoTzWgxlKT5LeR0/xu5BDb/QlMM5G3CCCZKxTkb
	 NZLQQxnClbnOAa3nHKSGNtlehKt2JzYjpDp0qyciuSjj5mot7jK9Z3jBJFBS7PavksQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef0xhUvK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B907606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef0xhUvK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA80C1F0092B;
	Thu, 10 Dec 2026 19:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932286;
	bh=LLUs5U6cNA0yp1iWOQC6sg+yKNSNXimBenN+L7hbs7o=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=ef0xhUvKpHk6jaqs4XP0CxpxZoSjTgHCrVjPRs2JGcZ02/OH0NO4l7gc+ZqeLPlpb
	 uCUivX/vLaLpv4RT5ihAiuDfYMkjy35KsqWjM3BlOpy5drqy7ZLRp7ID78dVoUm4Ft
	 vLhQF46UgPoGbBLGA3mvjaJkNhMLTAkRBS3n9GXd0tnVKn+E5R3H0sp2VsRgFEhpWW
	 LjfraLJ7p+wLtphGeodp69sm80toQLXdV7aa3uX+/VJ4Qe5YtT3vZa2k+HI8sDOvKI
	 2U5ZF3JqaL4GjRWy0f0z6K/ISitoEI7RDXBplVcbRLrfFOP0HtMNQ4ZAfkg0aH4Cni
	 S5imCll/f1TMg==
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
Date: Thu, 10 Dec 2026 20:51:20 +0100
Message-Id: <DNHBBXKBY6C3.3OQOKT6ETFN9O@kernel.org>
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
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
In-Reply-To: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>

On Thu Dec 10, 2026 at 8:35 PM CET, Mario Limonciello wrote:
> Userspace has no generic way to tell whether a DRM device is a
> discrete or an integrated one.  This series adds a dev_type file on
> the card, render and accel nodes that reads "integrated" or "discrete",
> and has amdgpu, i915, xe, radeon, nouveau and amdxdna report it.

The series leaves the Rust DRM core code and drivers behind, do you mind ad=
ding
it? It should be an argument of drm::Registration::new().

Thanks,
Danilo
