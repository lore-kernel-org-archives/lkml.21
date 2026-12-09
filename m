Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818604;
	b=2uZtxEkUknclhMnHmSykLJISJ8envOBIDxBR41lQQ3gK3K985sKWP3dR52kh+CP9YFv+
	 3sKyHXCokJo389W0+70V2Xuy13KjTJBP5YwnchewtiGarGT/0wY5xO2DgEWYYSaG3Z6hv
	 LLZdqwl7N2tDBtJUGTC1qmZUFNMB9ai79UJWlbvD8QLEjTNUWeqpS3BGwwiJsHYeHTHdC
	 Ohqgp74n04885UTfWK2qreLtLAuaWlr+cV8JbxbHsz0a2LzAUPG+9s2M+tJbdfG6/kltj
	 I/NH8U0y5Ec8tQBu6Xn3+hMHsqV6DDiNvuWkTkrOYYZnD2a0VutkiQA+Gz0ROjT652g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6rtIfCXYi6Ygm2xt4qXAQGBj02CntSFRH9p7TFaq/nQ=;
	b=Msx95hao0jMpZUflrInxxGBlmut4YhG8uvwWjgDiuk6u0xhCcxmotpJawtYzAgEQA838
	 G0LjTfq70xyHO7J10/KZjy/TJnAu8oWnOrgWfSEHVHi0wX2VH9aysKzUK3rFH4rdfXwsJ
	 VVG+6C4ZhEWJrHI8h1zkL5djeI6qqa294ZImpOLnyvJjgOvY0S1a0SzCrjRycH6hDKmq7
	 yLYLdVf2aDRuRisF1TvGr+yEqycGhf9wBcKfk2VO5uBfTfIlg0p4vm0iZ2jyyzFSCeVJn
	 xn1FZ/MeR+rXPaXx/FvhlDW5fO+Eh9XdHM/UVyaZ78/S0lQbs+UwBS6TDkeguPofKFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=BTlsyo5m;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F351606A33C
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F351606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=BTlsyo5m
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso1610523eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796818603; x=1797423403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6rtIfCXYi6Ygm2xt4qXAQGBj02CntSFRH9p7TFaq/nQ=;
        b=BTlsyo5mH2JBfR5SwQXCdZV+ZUe6ByPsrPI4uOaolfLJdnHyVveDSdlzqtXR8lwVDJ
         govNVp2QTr5Hd8/XqEZc+JevQHlBXt1w55/aEbZYucoAc97yF6Tv2qlrNySHD8V3S0oH
         dhcTLmF+eEPM8jyesq73n73UzLzvBibAw60Ss=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818603; x=1797423403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6rtIfCXYi6Ygm2xt4qXAQGBj02CntSFRH9p7TFaq/nQ=;
        b=p3Tt93Nuf4H2JlF9DUcFOuXP7JymWy6tT3Dgq6dPvpBiZZ+FcYqz+GDac2/Oa3Ybz7
         SfQ3UyLlAMMzmsjQnk1B8JXYAUvq+88yQI0G2eoz966JaFME5XpuVvrtox8FUHojghT2
         FxoDjFr89DMIwSpUcceh8FZq7mXEF28prRJRg4kXcuq/Q1sdC/LyXODXR0c8VCdWaCvx
         IXZa7nZE8k+lE171GOKBW9ewznjn0nWpq7YprMN8Gybvi6yQgayCQ7E29oDiJwXJSXY6
         /Xrx8eH67oDlHObcMPBH0qBspvQcUAdtQuw0NRDHiX0mu/A8ZzNytMp4i7GTiyvxD/cj
         78Ew==
X-Forwarded-Encrypted: i=1; AL+hErFene4uZ9sx6hawc65yztIzvqi7vi5hBeJslnsmq/rnqSBuRsbdej7LekUdqcLWwMP58Wc8km0323tFqpk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwsiUC9TicziHj3+PaZsAvew+LY1RTpxjhbgjI/DLaHXtaNhI9
	ie9S7DVwaMW3pTfrTUdbdakrtuRMPoDBRDW2sW4ST67zYA6eGpAPiQfrRG9FnfQ1lL0=
X-Gm-Gg: AZFdTZcln4EKLDpkIKGGlF6TTVbNgJR6Jdd3UiWSFOkdE96e65pYUUDzMSaHwUmtxFK
	6fHQuA1nIvB50X9FwwUwFMcKXOheiktyNoMEv5mY/wM3zlIFufg87JgXMBLLB5GdYRQ49ntbeYT
	ZZxr1aA0S0Rt7FKkEcTpR5kYKmMBTS0LiALnvAi72uCD4FD+WGb3b4MnD3DpByOE1G51gH23UVD
	jBlQTztsfLinUh3esWpwPsx1Q1qQFic8Ywl5HoMVXIGAL6VNHINw3S6o5efbdqnJJKL+KndvhFi
	KdfOfcFlTN/eQXhojqNV2eIgl7MCJB1Tdgb/v1CBbNKOtGjvUB+GOu/XnhtvuiMAeNZOSLXBM7c
	tziLja207ubyhu8UG/NjKS73S4F3ummLozEww2sxxV3AcRKP/E2DuixRbYL6Ab8cXjINLC3rgEj
	zsA2b6X3lHEVRHcjcpQ6si0MsQUenEBflCA8Rj0fzhQxAqNORb8Jyc3+SgnS9c/H7rXuXUJ3hR5
	AjV6MzAsTO/LAZjK3EZJi3/0EKGr/cpwfKiqsvQ11BJeh0SqpziOSJktD4JgNjvmE36AQBrjt6l
	GTqqcJVL92MIRxbKZulnLS6gJV1E1HHlegXDnP7VQmPBh1eQUfCWuWJ4X2DJAhARTamc+4Swgft
	AZID+ll0vW49w
X-Received: by 2002:a05:7300:c7cb:b0:387:4c27:ccf4 with SMTP id 5a478bee46e88-389bc42bb82mr2297823eec.4.1796818603276;
        Wed, 09 Dec 2026 04:16:43 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm7527897eec.4.2026.12.09.04.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:16:42 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 1/7] accel/rocket: Wait for in-flight jobs before releasing the file's BOs
Date: Wed,  9 Dec 2026 21:16:16 +0900
Message-ID: <20261209121618.432800-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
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

On Sun, Dec 06, 2026 at 07:17:12AM +0000, Arun Iyengar wrote:
> +static const struct file_operations rocket_accel_driver_fops = {
> +	.owner		= THIS_MODULE,
> +	.open		= accel_open,
> +	.release	= rocket_release,

This conflicts with the fdinfo patch [1], which adds .show_fdinfo to the
same fops. The resolution is trivial, whichever lands second can rebase.

> +	if (rocket_priv->last_job_fence) {
> +		dma_fence_wait(rocket_priv->last_job_fence, false);

run_job() cannot run for this entity once drm_sched_entity_destroy() has
returned, so reading last_job_fence without a lock is fine.

I also ran it on a ROCK 5B+ (RK3588), backported to 7.2: SIGKILL during
MobileNet inference gave 12 job timeouts in 10 kills before, and none in
30 kills with this patch.

Reviewed-by: Sidong Yang <sidong.yang@furiosa.ai>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

[1] https://lore.kernel.org/r/20261120141225.789350-3-sidong.yang@furiosa.ai

Thanks,
Sidong
