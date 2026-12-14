Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239278;
	b=d3xbbxTYmzA5SwXHgNYg/w63wYZ6y0N0tuz17SbHQUOGiF0K2KgpmNQ2xKZO9pzfij9g
	 j3PoBTytC0ZhEK4fYaZBsSITfxInfychKUEvhHRl6TWTGqk3LbmF46UJWYAEZPUD7MXxZ
	 uX+kdrGy8d6PL6WcU5iPn57WrFZYMEABStOGOBaaLyUjAUb2TNYAPNyuXBc6cE22d/WRo
	 zmh+xty3rl7FxByx93j2aJCtdBsmQzpHbL8lvh1G1tcKHHhuV5+txMr40nTEazAT9+EUi
	 mPVyaXhra0lg4iCpRlw15IT3YNrr0TDUdd0GICsO+yq1pxHjR/hQtXWm68nsFs+Dm/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239278;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5gZMoq5BZHNpdMFiqBtgONzpdT9omBJ3ucXrV45XMg8=;
	b=Cq9eq2u1jOV2a8V6JXn6z+nUoMvYJ9rPoO5knm5sxjbXZJRAmnTRWZPeYt4HsO3Ppu20
	 uUMOiJrYnGMGVXELQVsw0CzsgOzrcw7s3/Skbo439ZwYFII2aZuqIlZT6ii8TkivNOm3O
	 64M/+lFX+fFa4WyeWo/erABNegQi2nLNQgoX7DidVukEHH28Kh0EaKqqYo0y3eLf4A46v
	 dnKkOb1dWhixJpCtvOWJkMNwAJP/XxvvxGssuX+xf4pxGHUURZwCn4lxg6iFsTtKCKieV
	 qA2w3cuvOHfLRTOQMLnmZ3I9hZ3PM8zX4TzP+GQiKVltFzrfSq454YUr4x5gZps52CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVYXwrN7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AE0606D21A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVYXwrN7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 326C21F01823;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239277;
	bh=5gZMoq5BZHNpdMFiqBtgONzpdT9omBJ3ucXrV45XMg8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SVYXwrN7Aj+ymkylpYz/TZMhtW00glgQH6Ix/VmUf+a0Gl4mESaYoQ1xhkIAzpbNs
	 GIQb+nWBdE7Y56T+ZKnbm+8KPsxRIxodabiQ++Fp/BOgcb3Hhy0irpHAnZatpRtbjL
	 S9SU6JJiBBfIVy8cQaiaVjbsC4bd+w843lxWgvSE250V7XXK7js13ThHLeC7x9oIdo
	 XXdPKGbVSLgtQyPaIMCJ6OzA2BhE4oHKDxZ1ucslO27JWM+6du2Lc+hkUFllCFU+6Y
	 1y8ysmO1QV5S3Q9Rd05eTM2g/0YlufHLxcdqXPr3o6f6oVmPPEmVWgQaO6uzs4KUMs
	 Aw05btaFXZa9A==
Date: Mon, 14 Dec 2026 10:07:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Maxime Ripard <mripard@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Kevin Hilman <khilman@baylibre.com>, dri-devel@lists.freedesktop.org, 
	Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Subject: Re: [PATCH] drm/meson: encoder_cvbs: assign priv before
 drm_bridge_add()
Message-ID: <20261214-powerful-axolotl-of-energy-2bab08@quoll>
References: <20261212150541.3853719-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212150541.3853719-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 23:05:41 +0800, Yuanfu Xie wrote:
> meson_encoder_cvbs_probe() publishes the CVBS bridge before storing the
> driver private data: drm_bridge_add() runs at
> drivers/gpu/drm/meson/meson_encoder_cvbs.c:255 and the assignment
> "meson_encoder_cvbs->priv = priv" follows at :257 on v7.3 (both are at
> :259 and :261 on master b3b75d4f18c4).  The bridge comes from
> devm_drm_bridge_alloc(), which zero-initializes the whole container, so
> ->priv is NULL until the assignment.
> 
> drm_bridge_add() links the bridge into the global bridge_list and
> releases bridge_lock before it returns, so from that point a concurrent
> of_drm_find_and_get_bridge() can obtain the bridge and call its ops.
> meson_encoder_cvbs_get_modes() loads ->priv and then dereferences
> priv->drm with no check in between; an atomic_disable() would likewise
> read priv->compat.  A callback that runs while ->priv is still NULL
> reads NULL + 56 (offsetof(struct meson_drm, drm)) and the calling task
> dies in the oops.
> 
> A v7.3 KASAN kernel with the unmodified driver, with a test module
> looking the bridge up from another CPU and calling get_modes() inside
> the window held open by a kretprobe for 1000 ms:
> 
>  BUG: KASAN: null-ptr-deref in meson_encoder_cvbs_get_modes+0x32/0xb0 [meson_drm]
>  Read of size 8 at addr 0000000000000038 by task repro/81
>  CPU: 1 UID: 0 PID: 81 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   meson_encoder_cvbs_get_modes+0x32/0xb0 [meson_drm]
>   b84_kicker_thread+0x13d/0x1c0 [b84_kick]
>   kthread+0x1dc/0x220
>   ret_from_fork+0x3ca/0x530
>   ret_from_fork_asm+0x1a/0x30
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000038
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> No in-tree caller reaches this bridge inside the window: the CVBS
> bridge's consumers are created later in the same probe
> (drm_bridge_attach() and drm_bridge_connector_init()), and the bridge
> becomes reachable through atomic commit paths only after
> drm_dev_register().  The window itself is two statements of probe
> time; the report above was produced by an out-of-tree, root-loadable
> test module that looks the bridge up and calls get_modes(), with a
> kretprobe widening the window for testing.
> 
> Assign ->priv before drm_bridge_add() so that the bridge is only
> published once its private pointer is set.
> 
> Fixes: 318ba02cd8a8 ("drm/meson: encoder_cvbs: switch to bridge with ATTACH_NO_CONNECTOR")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
> the meson modules built from the unmodified v7.3 sources and bound to
> stub platform devices (no Meson hardware in the guest): a test module
> looked the bridge up with of_drm_find_and_get_bridge() from another CPU
> and called .get_modes inside the window held open by a kretprobe for
> 1000 ms after drm_bridge_add(), producing the report above in 3/3
> runs.  With this patch applied, the same flow gave no report in 1/1
> run and the callback returned normally.  The probe order is the same
> on master b3b75d4f18c4, where this patch applies; checkpatch --strict
> is clean once the submitter's Signed-off-by line is added.
> 
> A reproducer is available privately on request.
> 
>  drivers/gpu/drm/meson/meson_encoder_cvbs.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




