Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936759;
	b=X+dAOscUItI1zedlMCgLmHLvdOZo3H8rX90u6DYpONy78xlCy7Tm41Jzhi6YsqkR3Cpv
	 v9qPx+mHpwWvSBNmTW2LBcPghHEqVUhQbHkfhi4ISs+06bVjVbCzijQzM9nT09hS0yMYc
	 DRiIfUhu7ADhiWNFJj7TtxrI2PUYXwMV6lrvwotyMYlsdcXOTFLfWjbTVPz0Vb5bgzaMh
	 wgIqz2FOpY3LAz+ms6ITMmrsZ3rCDtdBw1oXWlYhEbRzr5h29Z0W5tWI9TwRePsx2B7wj
	 rsRBRBSti0uw/xvYoR1qZ9FjB6hyIEHxE1bHraB1xWMY36PdWqtH4Js9QmiK94uwirA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936759;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0qmJa48tONg7spHYds2szp5SPmOVlrQPYx2i/o+QcEk=;
	b=svW9+A9QunwufQ35gUQIGM4dG6SePOzLsfMD5ExaMo2dGpLIYDZj4HnAGoSfcNUSx1+S
	 gFZr58oc+D703+ZJM2gfTDUL1u8cVcedEleUsjPXrNPCwGhMN9J+ts3LXcXOgixSSIEXI
	 4KLVTw3afWg7cPvIag9x8lg4oS/YWN+6u2b0ZeTH8KhRDPlBi/jE5RvQEMR8B+qjmpodu
	 8JwIU8KDteIMwEej4lJpfTJstv1nlhHAqpCxxS8EX0ZBMs1juUPv3srJmoiAs4/FJRB3z
	 +jnEWDhI+qY6d66JGMAa/obGwm4ZljSt6BnSgzVWRl0R1VF215RqIoC2fW6mJSTmtUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgQXKYXy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAC5606A696
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgQXKYXy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54CAF1F00A12
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936759;
	bh=0qmJa48tONg7spHYds2szp5SPmOVlrQPYx2i/o+QcEk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SgQXKYXy3Clge+D/0eHZ6kI6SF+ZW4PYxWMtnZBZzyqhx+1vf3enY8iC4stXd35ZZ
	 zaMgUj8phaanS/dl9+7LyrsFz9Y2UnjgPM2LGdq50c2Vr0nEeYwrAOHaEiotH9niMz
	 0TeVpmHKXvQWm7+ypjxhK/hj22aTnwf7EsUp8KxUQA46qva57bfAjuRiCeEbA03zSl
	 oEwZlf5TJIh/1n70FKyvkedR70ZxToaYhj0XrD8fzoANn3ETa+Y2YbP5jNVLDjv3K+
	 3q+Ey1Hj70+gRQtyhNe1qTjxSSIgmT5fGmKI+EsJZ0q3/tG95ieT0I/JO1JrSrmgJZ
	 AO7kiFOp9comQ==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso138607e87.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:05:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHGIpmucTy1eJCQKsK5vuSNiXkVRYcITQQFKvsBjUd/q0oAitkQGvuE+t7SMzu4P6uaZQpqp+pZ77FxXkE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl/tKufIPxuy8dX4G0zB8Oo8Eo4+kX1bNq+c2HKOvKLs2tqzZM
	2Wyn5fvV5vpcAUYIYcz5j1T9Dn5BMjngVoLIAtv/A4CAjUiJNAWAl7F3Bt05Z6WKAOb9gePbt17
	ejzIKwZ68e7oh9KKIyPWPVHJMkOjIsAg=
X-Received: by 2002:a05:6512:3a87:b0:5bf:b7d8:dc0c with SMTP id
 2adb3069b0e04-5c50556a003mr96581e87.56.1796936757712; Thu, 10 Dec 2026
 13:05:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <9b41acfd-7e41-4327-b7b3-62c9db484feb@gmail.com>
In-Reply-To: <9b41acfd-7e41-4327-b7b3-62c9db484feb@gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 10 Dec 2026 22:05:45 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jhBH2cS67BKZOAxwREFpsEud1GZwYwXM-81GgHcSjYpQ@mail.gmail.com>
X-Gm-Features: Aa3M54q5eE_GgEl4g_fNcX4tGOgma2tSiijM85hgx4yQUdhiDZMj4D16eCr-kCc
Message-ID: <CAJZ5v0jhBH2cS67BKZOAxwREFpsEud1GZwYwXM-81GgHcSjYpQ@mail.gmail.com>
Subject: Re: [GIT PULL] devfreq next for 7.5
To: chanwoo@kernel.org
Cc: rafael@kernel.org, 
	"open list:MEMORY FREQUENCY SCALING DRIVERS FOR NVIDIA TEGRA" <linux-pm@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>, 
	Chanwoo Choi <cw00.choi@samsung.com>, Kyungmin Park <kyungmin.park@samsung.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chanwoo,

On Thu, Dec 10, 2026 at 1:43=E2=80=AFPM Chanwoo Choi <cwchoi00@gmail.com> w=
rote:
>
> Dear Rafael,
>
> This is devfreq-next pull request. I add detailed description of
> this pull request on the following tag. Please pull devfreq with
> following updates.

Pulled and added to linux-pm.git/linux-next.

Thanks!


> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63=
fb:
>
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
>
> are available in the Git repository at:
>
>   git://git.kernel.org/pub/scm/linux/kernel/git/chanwoo/linux.git tags/de=
vfreq-next-for-7.5
>
> for you to fetch changes up to e7c25197980f6edcf38a8167996eb4626a0a5c0d:
>
>   PM / devfreq: Add more details to the get_cur_freq() comment (2026-11-2=
7 16:57:22 +0900)
>
>
> ----------------------------------------------------------------
> Update devfreq next for v7.5
>
> Detailed description for this pull request:
> - Fix governor handling when the device has no current governor on devfre=
q.c
>  : Fix NULL pointer dereference in devfreq_add_governor() when a governor
>    is registered again after the governor used by a device was removed
>  : Fix available_governors_show() and governor_store() which returned
>    -EINVAL when the device has no current governor
>  : Return -ENOENT instead of -EINVAL on governor_show() when no governor
>    is set
>
> - Fix frequency handling on devfreq.c
>  : Keep the frequency from before the suspend transition as resume_freq
>    so that the device resumes at the frequency from before suspend
>  : Fall back to previous_freq when ->get_cur_freq() fails on
>    devfreq_set_target() so that an uninitialized value isn't passed
>    to the transition notifiers
>  : Add more details (unit, return value and @freq_table) to the comment
>    of ->get_cur_freq() on devfreq.h
>
> - Fix memory leak in userspace_init() when sysfs_create_group() fails
>   on governor_userspace.c
>
> - Use trace_call__##name() at guarded tracepoint call site on devfreq.c
>
> - Add RK3576 support and fix issues on rockchip-dfi devfreq-event driver
>  : Add RK3576 support which uses the newer DDRMON controller (v0x40)
>  : Move the variant constants and register offsets to per-variant
>    const structs and prepare support for v4 DDRMON
>  : Use bulk clock APIs and make RK3588 use its per-channel pclks
>    with keeping the old device trees working
>  : Fix missing clk_disable_unprepare() on error path, drop the incorrect
>    double shift of LP5 bank mode and initialize dmc_count structs
>  : Add PERF_PMU_CAP_NO_INTERRUPT capability to the perf pmu
>
> - Update rockchip,dfi dt-binding document
>  : Add rk3576 compatible and add the per-channel clocks to rk3588
>
> - Clean up devfreq drivers
>  : Convert rk3399_dmc.c and sun8i-a33-mbus.c to DEFINE_SIMPLE_DEV_PM_OPS(=
)
>  : Use %pe to print error pointers on imx-bus.c and imx8m-ddrc.c
>  : Remove redundant dev_err() after devm_request_threaded_irq()
>    on tegra30-devfreq.c
>
> ----------------------------------------------------------------
> Anas Iqbal (1):
>       PM / devfreq: event: rockchip-dfi: Fix missing clk_disable_unprepar=
e() on error
>
> Arun Iyengar (1):
>       PM / devfreq: Resume at the frequency from before suspend
>
> Bean Huo (2):
>       PM / devfreq: Fall back to previous_freq when get_cur_freq() fails
>       PM / devfreq: Add more details to the get_cur_freq() comment
>
> Malaya Kumar Rout (1):
>       PM / devfreq: userspace: Fix memory leak in userspace_init()
>
> Nicolas Frattaroli (6):
>       dt-bindings: devfreq: event: rockchip,dfi: add clocks to rk3588
>       dt-bindings: devfreq: event: rockchip,dfi: add rk3576
>       PM / devfreq: rockchip-dfi: move to per-variant const structs
>       PM / devfreq: rockchip-dfi: add NO_INTERRUPT perf capability
>       PM / devfreq: rockchip-dfi: use bulk clock APIs
>       PM / devfreq: rockchip-dfi: make RK3588 use its clocks
>
> Pan Chuang (1):
>       PM / devfreq: tegra30: Remove redundant dev_err()
>
> Sebastian Reichel (5):
>       PM / devfreq: rockchip-dfi: drop incorrect shift of LP5 bank mode
>       PM / devfreq: rockchip-dfi: initialize dmc_count structs
>       PM / devfreq: rockchip-dfi: move register offsets to variant struct
>       PM / devfreq: rockchip-dfi: prepare support for v4 DDRMON
>       PM / devfreq: rockchip-dfi: add RK3576 support
>
> Sumeet Pawnikar (1):
>       PM / devfreq: Use %pe to print error pointers symbolically
>
> Triet Hoang (1):
>       PM / devfreq: Convert to DEFINE_SIMPLE_DEV_PM_OPS()
>
> Vineeth Pillai (1):
>       PM / devfreq: Use trace_call__##name() at guarded tracepoint call s=
ites
>
> Yaxiong Tian (4):
>       PM / devfreq: Fix possible null pointer issue in devfreq_add_govern=
or()
>       PM / devfreq: Fix available_governors_show() when no governor is se=
t
>       PM / devfreq: Optimize error return value of governor_show()
>       PM / devfreq: Fix governor_store() failing when device has no curre=
nt governor
>
>  .../bindings/devfreq/event/rockchip,dfi.yaml       |  89 +++++-
>  drivers/devfreq/devfreq.c                          |  68 ++---
>  drivers/devfreq/event/rockchip-dfi.c               | 299 +++++++++++++++=
------
>  drivers/devfreq/governor_userspace.c               |  13 +-
>  drivers/devfreq/imx-bus.c                          |   4 +-
>  drivers/devfreq/imx8m-ddrc.c                       |   3 +-
>  drivers/devfreq/rk3399_dmc.c                       |   8 +-
>  drivers/devfreq/sun8i-a33-mbus.c                   |   8 +-
>  drivers/devfreq/tegra30-devfreq.c                  |   4 +-
>  include/linux/devfreq.h                            |   7 +-
>  10 files changed, 338 insertions(+), 165 deletions(-)
