Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403204;
	b=uELUlJEQGeOQ86/AnYWGuW6igHjkWHs4yZaxoL7CtUQeocQmCtMb6cQcPHdINBCC8iWm
	 W+nM4Opna+lh+h3T211SdhL/LIt2tAsREWqdv/42013cxGjm2UmcgyabjEfjITv1ZYHhv
	 iddLLNgoNqz7nQGgxXGQZEIJJmB3vJ2qNSam7IrMy/rfnbdTgxKkxy2D6V9A0Jec0e5gQ
	 M4lpHVRSteSsjrlQw+mZZIdYel3BOBMPzfm2npV+F91zVhTvO/mGYtUqwRkmnpZSe/OjA
	 qAkzLHs2njVzkCog5yXMJtGCSuL0kQ2l0PrguTnHwLib69/AIo5YdVkfJLUHa1aaP4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AuRQJbM9uEtCmqqmtlrQi3VlXqtlB6CeADDM05aNV9A=;
	b=JyXYh9mms+YqUKSAtNpVZgRSfxXok+0CLH8NIKJ4sxdAG35VE5Pgi9v0eXyU4iej/hTX
	 xsqWM2cvxvHYmWbwtxTSqS2lc8XRBWEM582rV2c6ulKCC6lmxuM8e0kqMnDwOLDyfXFF9
	 PHUNA3wtfGS5fCxZqRgjCR8UIu4N6Iofib0nO4AO7M4wM4G4jjKgq5Tvdr2wHTkuCDjPV
	 0Gua8s5GJ25Yb8nOFhUpgj1ZQKlLbu08SQwC3ysqKUheBGabcB1AfKiomDnIQJRwRBC8n
	 javrrs4KJV9PGuvhuh9+paIiXTQ/fUFs9X7KXrMvYYGmT/0Va+IMFg4fWlFraPXkinw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=bLJiVHkj;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C68B3606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C68B3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=bLJiVHkj
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385c497bf94so2572787eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796403199; x=1797007999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AuRQJbM9uEtCmqqmtlrQi3VlXqtlB6CeADDM05aNV9A=;
        b=bLJiVHkjDhRuLoHkVZ0Y/KqIUgZBx3dVjTay2GIs4sbl7mCp7xKoPUdfCCYE/Xkk8e
         p7o3qqrxAVWGx5DYj0P/I/CgbvCHjrcVxd0DG7xxUkvEdAoYTz7sCrm4nGZmw0ayEu1g
         IzTxS0f2gXrSIoIQ/lQi96TRzhpjpQWg+agr4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403199; x=1797007999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AuRQJbM9uEtCmqqmtlrQi3VlXqtlB6CeADDM05aNV9A=;
        b=DkUgFO1kLLxulDXmKq3BoOQ5DJ+aFDUPwG87GuTs4gkrjoV7e92vBSp/CvWIfX3WYX
         IC+rZsI9EzLE596Ls0j4utsN4lhd6loU8NOXAfvbTemjPDG/4dRN77SVvC2Sr9cwSYCl
         CePDxYTMIi7HtTqvs5TMVaFEVuLyO94f4rO1lT2i00QySxyxqAiU1+6+SKLQzs7rk2Om
         do2H49DrjC0J02g964yipRtGj+iE1mo0TLxprbIgdB9qB0ozX3DD+spGc78N8sKgNvuT
         qK/6h2TOHa7UqsmayyuVwWcQWoyMBQVr1O/9zBQ3ItMaFeh/RG7jDzJ4zs7G6zhCuSur
         DBdA==
X-Forwarded-Encrypted: i=1; AL+hErFL39qAI1lMztEaApdJ8Bbm1HwN2V/ArJu9+zPiFWjzD4qrpehIL9CbKfgczXX1A2IHVLaYNqbOJjvVG2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTkQ8+s1N/KNMB5u6BQ2dvzwl8Uk7ckEvd6p2HOVV7VHdmppDq
	NkwttFLuU1PVUD8JZ0LFu1TZT7hMH7jRL+eO4VOXexi3gWGjqROXkbIUiPbPe0enQVU=
X-Gm-Gg: AZFdTZc1+0K5fsTnW3Fn5hB6rchwXCr5Ae+k0RoJOzO6HiMK9JwmglQjPmN54VahJLg
	KOln4qKEbmZK8jnGz1c850ev3ttC5PkJ4pFnmlc2I+QdD6/+HLROvcWKn5yUmXCDInuUj8RRgUP
	IdZwD8lhLAeXqpTvBJVgtmMPgCuEjeI8A41Qlj4SzATaUhEpgDiXmFNLjl/VgLZx6VAL1OhdNLf
	Bqw6z1NgNcH4SGza4EHapPWxtK88HgK45GqI1dIZoVi6e9au3orFshx0cq4o9QeoMDb3womkbAQ
	I0ohXaINl9iUXWexnOqpmb8o+84H3nc918ZVgueQzQpcxeXNcGrKTwo49tefUwQahOERm1LxEb2
	uPM1o/fXTUN5gqPJzDIhpVKwuHq3zbEDCqRoZDTCedlG0TdbtN7pcLQuuhaayqz+ZAD9dgc5TCw
	HYEAobvfjxihNmCT/tz4zDRP1saLHHN358ukLhgRt4e4rwq66jD2yU6kdeT8O5VKJzNgR7ytzmt
	wAlNQnrR/XCjghrcLgyhfP7RPzs7ydrZsJLfP5FGURLeR8HrxQGLAwWdXkOkXXygds7iF/ji6YI
	QgYCxzolYliRzsM/cvMR4DjU8mnwEDkbCwYpae1de483esEOysTVB9Sa7mbtydso+ArwRQhfnQA
	w9nWTFpB0wJcd
X-Received: by 2002:a05:7301:2b5:b0:387:46bf:8df4 with SMTP id 5a478bee46e88-387521d41b5mr2153514eec.28.1796403198887;
        Fri, 04 Dec 2026 08:53:18 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm9116848eec.1.2026.12.04.08.53.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:53:18 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Haoming Gao <Naixumogu@whut.edu.cn>,
	Hu Xinyao <huxinyao@kylinsec.com.cn>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/4] accel/rocket: Reject zero-sized BO creation
Date: Sat,  5 Dec 2026 01:53:03 +0900
Message-ID: <20261204165303.262993-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128063844.1537615-2-sidong.yang@furiosa.ai>
References: <20261128063844.1537615-1-sidong.yang@furiosa.ai> <20261128063844.1537615-2-sidong.yang@furiosa.ai>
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

On Sat, Nov 28, 2026 at 03:38:41PM +0900, Sidong Yang wrote:
> When args->size is 0, drm_gem_shmem_create() succeeds with obj->size == 0.
> drm_gem_shmem_get_pages_sgt() then calls drm_gem_get_pages(), which
> returns ZERO_SIZE_PTR from kvmalloc_objs(..., 0), and passes it with
> n_pages = 0 to sg_alloc_append_table_from_pages(). That function
> unconditionally sets chunks = 1 and dereferences pages[0], crashing the
> kernel with a page fault on ZERO_SIZE_PTR.

Sorry, this is wrong. drm_gem_shmem_create() fails with -ENOSPC for a
zero size in drm_gem_create_mmap_offset(), so
drm_gem_shmem_get_pages_sgt() is not reached and nothing crashes. An
unpatched kernel returns ENOSPC here.

Hu Xinyao's patch makes the same change with the right description:

https://lore.kernel.org/r/2287DB0FF71AB8B8+1796018957.205946-1-huxinyao@kylinsec.com.cn

Please drop this one. I'll send v2 of the series without it.

Thanks,
Sidong
