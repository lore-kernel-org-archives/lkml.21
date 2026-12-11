Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009917;
	b=BQdc0DFJvpKZn9CR+nZ1bM7FV75la0+vfCGcC2fgWA6Axn4Iu+hp3rc6zPX9EeaHWB/F
	 OjibuardJfx79X32UnF3gB4QpCATcN0jmf/3Nt21zbDvN7/yHNF14rkk2vPE8LUuPaX3I
	 Pdg8LALl1tkaSgHNRtTRp3JsYLWxpuQ4FuJzD0IdPE8V6GoDJHatLBNpFAwk+8Xjsf1ME
	 uCcdrr+Dl3IrETVsgTfipkJBQZcVwIIMroSPrBo/fioK6zzfQsg83RIHeAnrFvNKl1in1
	 Ue60LdiCYnVbSQlqNfTXYLNNKeggHU9ApE3dniu6ZaCpajOgdwqm44VSG81tyYc8i1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009917;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=o3B6Q/ednEcGdr5X+JAybi1S6itsq06murOk1Cw14fY=;
	b=BCZazu/oWSCyLtZHR2j3oqwyfDB53eaR6Q5lo0ldp0u3wj5nQVlUXoZxwA4es+xzsLSz
	 RnUXA/mBZc2MbMFFUYhUzS5Z/9Vu610HgZFwKs8RmOUq/pQ1zMrW3hd2NgPdKq3PcpEdL
	 413whbRzsZcjQNv/QQQBjIRV3pkJnHeODaSaLGPulnS+5Z/medbBoVBMaazwiUnjlNiUz
	 vim9Q955wcXVC4wS71NCRgs7krD4wZlS1BlMfDlYD5HAJbPScDRKG8cmQ5KpcrFbbXyA2
	 pfx/ZZ1khmd5vf+fzX+GFYm0AODzSQseps9J2LDNQDYYvjAqkwk+e7H7dlUPOGfUATA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTE4UcaJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A68606A6BB;
	Fri, 11 Dec 2026 17:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTE4UcaJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B090A1F01803;
	Fri, 11 Dec 2026 17:25:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009917;
	bh=o3B6Q/ednEcGdr5X+JAybi1S6itsq06murOk1Cw14fY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=UTE4UcaJZG2B0ZUwo7KTt/O55xms2tZvOWha7v8UQT8T5arsXSHuDYeI6Cz3KKWV/
	 hNnw9Nv3oxRUM3hJVanXagnWyfXuR9W3QEoi4SWXXRmhWDXMDZgkfwexsu8sXD+3mL
	 Q/pulot2N+QkEH6v/LE/iCDX8UQseTMPSCu96c7FKql+ArlgLCP3Lx7lY4xY2kzliT
	 KJn5E9Przp1ZJZuzFWD87Hh59/qXAWVJij6oTh5pt0w5Hd9ap0dYWp4E6tFjSuo9Jq
	 Ajv4vzVNGoihdyLxo8o1Ej7ZEd4Rz+9iSb+WXyZSJpnuum7C2SNEpubdxulY0/rmo1
	 6GqC2X6RGKZig==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 5/7] drm/prime: drm_gem_prime_mmap() cleanup
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-arm-msm@vger.kernel.org, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210234218.19900-6-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-6-robin.clark@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:24:34 -0300
Message-Id: <179700987447.429129.9942551377307431530.b4-review@b4>
X-Mailer: b4 0.15.2

On Thu, 10 Dec 2026 15:42:12 -0800, Rob Clark <robin.clark@oss.qualcomm.com> wrote:
> Use __free(kfree) to simplify error paths.

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

