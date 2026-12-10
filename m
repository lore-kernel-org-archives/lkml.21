Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931834;
	b=Kx+5z6jWl8p6LiLY3ZKPZ56aYaHHTAe9U8Ifk7Ilnuy/lxMwvTFAjbHv4Lo4igCXcAUC
	 W+1iFq0QF+gdz/PecElRIjDMeuKev9WnKe9Ab7aXRX/0Li1k8JZJFFuaBkGo4PylY97K2
	 y92wjn9rKRSVM+S+ASIyervcP4dSCPG2jrMw35IO+q9uzrNxQ6aWQX6tzv3G7ig1c2wyX
	 oScq8VD9U1cxkpT1XD5U1QshDUIUtstarjwMpIGQs0F10VZm+yKb/8p4HAtDnVatVCZOz
	 e2mIpO3qnXH+Pwl9vy18Qavbdq/umbyVAzrb01UX0yhEZ/aY3QxgjMm/L8kEkyMN2tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931834;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:From:Subject:Cc:References:
	 In-Reply-To;
	bh=vr60j/ypfIugk8AlhS4LP6ahqj33KKrMa2TUK8MB07k=;
	b=VxFvPD3y5GIMRbi5bFV021CEHbbH9sMqxOhguvQWgCr5qiYE9le+i/tPtMAYNFJYVrv7
	 dO8w3nZwgewECKU7H/yqe4GvcxrYyqxQy0f8LtImGCvl2PhWXxb85LsHUafLSI/fFOkEl
	 xs246b7gE/f7G/XhMimrzJDfPh8vPZwMuDGOSL9qlwxRw6Ykja7+/oBWLUDP3qgBE/BlC
	 VCvr+EM5lXljcf+K7bDzcQAJhofV71pZkg7mq9LaO1tcdcm9LBCpcQ7RunoEGD18UI/rv
	 xQ/gUWZVtgv4v3hYcRoCH4qmDNajIvjAT2STivt6tDp4R0INuoPHqe9TggdjDUsWsHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsHAdx8y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C0C606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsHAdx8y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA5B21F0092B;
	Thu, 10 Dec 2026 19:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931834;
	bh=vr60j/ypfIugk8AlhS4LP6ahqj33KKrMa2TUK8MB07k=;
	h=Date:To:From:Subject:Cc:References:In-Reply-To;
	b=LsHAdx8y2Y9scKz5kaoHQkId5qhpuscMLMFmjM6wzYVZdi2X/CmBpoaUi4vtJrb/B
	 qBxoDY1/4bHmdfKIGbZ+UXjvgPhH1YtbWnT0Y1HdY+MDIiZGt633Ym8ZssZIv0+xNz
	 dt1c794ftGZTQYALF0pzb2DPCvgx/Q28JTeW+gUIE3ShH7lcW7vxzYgNy99ig3RmKW
	 twX1Iw7wGvJw8N0d0UPFfW/29eaAbnuC5t1xTsSHZiC2iFZFuYzeEOu/nsZw6b2cXx
	 O4aWwM0DfK3X3XZlK1Pfakl+fvgStBXyb3enk5xQT29GqbjAPeUdHB4DJF7hb/qXyr
	 ibbqVbnjfLtXQ==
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
Date: Thu, 10 Dec 2026 20:43:48 +0100
Message-Id: <DNHB65UW38P4.R36LQBGNZ2VB@kernel.org>
To: "Mario Limonciello" <mario.limonciello@amd.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v3 6/7] drm/nouveau: report the device type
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
References: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
 <20261210-amd-staging-drm-next-v3-6-455f9141ea0b@amd.com>
In-Reply-To: <20261210-amd-staging-drm-next-v3-6-455f9141ea0b@amd.com>

On Thu Dec 10, 2026 at 8:35 PM CET, Mario Limonciello wrote:
> Report whether the device is discrete through the generic dev_type sysfs
> attribute, using drm_dev_set_dev_type().  Chipset-integrated (IGP) and
> Tegra (SOC) devices, as reported in the NVIF platform, are integrated.
>
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> Acked-by: Christian K=C3=B6nig <christian.koenig@amd.com>

Acked-by: Danilo Krummrich <dakr@kernel.org>
