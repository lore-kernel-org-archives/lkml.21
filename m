Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009914;
	b=KaXnC6YUZsNLoin5kd8FYkYiTXloU8a9D2OsMLZe/zOgYqbAaAHjyNb00rQyCuT4z4yV
	 3JaGoaVUPJduve+1j4s001wPSV0mdf2So+gDp6UjnTS3VB3kCeAy7c/853dewDiKQPUtM
	 dT4u5iv/AleD8+fm4KFArDrAXzDpLiL1VmynBPZ0B9Uyyg9AQloMwdCzjRCgx9pmbuvTt
	 k0BI96s7fwDJUTFIqEcqYN6lUJznJ1rHnDGDi+2gEIJaPjMURiEi9j+wd4/ivvOcx8LH0
	 qQWJqic5EReAxqPYgWDd/reOQctujlfW+6jzWYKIYuAbCatNcT7qvSOCirPbxhJqDmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009914;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=2yrqWGEROXrn6RrGmCydhsZMhijSswtVmiXIuViuIpI=;
	b=WLeERR47Uo1kCqmtguFdNI9CuPH+FzMRNa1Cy+G8Lto2iHDm2CLcsJ8dRcADOy+AgD4i
	 PMWdpLx3r6xzBWnPDyqtFHFyAZbmRICUI5DDQaPnF1PWDPUYBqaMWEZFsVb2SFh4CS9t2
	 l1z73CykdEiX+yBLC3sj6dHpBKxMWpMff/UHYxlk/fPl6BRPsjqYgvyeRdsLP9XlBWshf
	 jwoMsDJVlW5pbtT9DqeVdpoSgHIaDtEZ4B2ao6qUYyd1DlDgakst8+cb6frjal7NlY38p
	 rw9QGWemzlmqUHM/fOUA/i2S9jWY/X4fNMlcGozvF99iou4lRvqquMdLQvtVYW903/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHvLVb9r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50576606A6BB;
	Fri, 11 Dec 2026 17:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHvLVb9r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F34C1F01563;
	Fri, 11 Dec 2026 17:25:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009914;
	bh=2yrqWGEROXrn6RrGmCydhsZMhijSswtVmiXIuViuIpI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=DHvLVb9rQbBMWs5KYea8GCmpCOfkbWPypcTzqPYvGogyf2INbI/yHlpxRiELQ9TGg
	 HrnYAAJlq78rSKTxSYTX6GAP7apxaGWB/wTrmF/SfnXy1kWD5oLaDs1GiPlIlmpFNM
	 CO6t4E2TyJtgE+eBo6r3RtUpud+v/YeumCLMTfurAzNSComrjFa0oAfs+cZ8QqaXy1
	 V/eCZCeN5FytGzNpIwiZhr0rNShsldnCaQVfba8MeIZpH1MA0i9ZraEVFpZy2n7jkK
	 uDOb4LnHFoArBKYd4R2brsvtwdrk2Q8Q2h6Sf1XLEIzL+XwW3hjl5oIJCUUS6yzU7r
	 bl21Y2xMshZpw==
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
Subject: Re: [PATCH v3 4/7] drm/client: Use cleanup helpers
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-arm-msm@vger.kernel.org, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210234218.19900-5-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-5-robin.clark@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:24:34 -0300
Message-Id: <179700987446.429129.3892930634456387060.b4-review@b4>
X-Mailer: b4 0.15.2

On Thu, 10 Dec 2026 15:42:11 -0800, Rob Clark <robin.clark@oss.qualcomm.com> wrote:
> Use cleanup helpers to simplify the error paths in
> drm_client_buffer_create()

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

