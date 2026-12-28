Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467201;
	b=4TxY40aRofbCvJneAqRQnnnmZyMenXNKiov7BYiHkrQUMV3SI1Q/wQd26LRbSbAtvV3l
	 s9mQzwEEEJ0PfhqaDkh0JNrYsUd/0o2Q7VJv9ZH7THUyOav6XPHO0ySS0LWDXwO2RWX4F
	 WfehMoVLbbQbCbIrOFdCjIYW6yldIL9T7HsjLVdf9oYxU5//tgsSiq0Rl05apNzpez7Cv
	 D5IwdlpNIb2NWr+Hg8sO+fX3LNqVmPo0GCqUnoJoLtEa2n3mpnjpa3xCCW0abnxXUovdj
	 kRqRL+/WaDNrewVHvnYRuDg0zmyidSKEnCKPiKNEWLUSPhoiBd6xkQHorvgpQyZZldA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467201;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C3WiCyjKhwJ74rb+vP3X3YhUoZnRkG75/s3q/8AygUk=;
	b=jArW+eG5AhraUhNrB7ztPR4i4B9YCXJtokxact+PaLhCii5ZBTsxQIKKQwjPT5wGZ3P8
	 K9hl9Jof73wqxUSDqsPBlss/yqD0lgztKRtfswfyRq2latX6H0mpV2sEt+EC4eh+K1cQC
	 JFCJFEOaNHIVx9MIHQMtnwtQ1XiYKoeUpxHz/9f7GGXCsiDBWKlyhFA2tHK2/NbcBjm0/
	 Xd3k/t5FIebpR0VjPky2Pj2OeDgal/VQ/7P4LQbHoxUMlanhQOkw6eI2j33crm/sg24/4
	 BoLBxm4kGO/w0mQkg17yJOk+SOca9v/zVaALFXLsH9dDl1Epl7tA3XbnNtNicmTVFWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAIMSGLE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124E9606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAIMSGLE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95631F000DA;
	Mon, 28 Dec 2026 14:13:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467200;
	bh=C3WiCyjKhwJ74rb+vP3X3YhUoZnRkG75/s3q/8AygUk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cAIMSGLEH4MjQdW7QCm/zsWFDa5g0P0eG7ZP52JQLyTtoa0ssPvngo7k56fUXZ0Cb
	 qO9bsxOpE6gRjpYlyqNMaUtBFtG3O/Uscx7gqAA2NOEeEHYbSjjqRIG/FqCwO+HsSj
	 hbr9OoV4cKdw+JppuTYHdxGrLS5c8G4b+5F+6cYFsDDQrTtaTsX+OG5kHXUKE7/P9y
	 MgC5N0VQeIC+fAUgZzYtsgEEc6aa6zHr/lsyXF1L0uvZMhC+s5cixTevpd2q+l+gPP
	 5DHc4lc7gSDCDwSCLl3uTdvKswrTsvpmCq6bOKjvJ5hSPsRPxX/rAnGvnbMhEO3UUi
	 sp1fPrW7YRiig==
From: Sasha Levin <sashal@kernel.org>
To: Felix Kuehling <Felix.Kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Christian =?utf-8?q?K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Philip Yang <Philip.Yang@amd.com>,
	Alex Sierra <alex.sierra@amd.com>
Subject: Re: [PATCH] drm/amdkfd: keep an SVM range whole if splitting it fails on unmap
Date: Mon, 28 Dec 2026 09:13:18 -0500
Message-ID: <20261228141318.337413-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140052.3384797-1-sashal@kernel.org>
References: <20261227140052.3384797-1-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Sun, Dec 27, 2026 at 09:00:52AM -0500, Sasha Levin wrote:
> The notifier cannot report the failure, and a failed split leaves the
> old range unchanged. Keep that range, with the unmapped pages in it.

The bot has some good points, so lets drop this patch for now...

-- 
Thanks,
Sasha
