Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725810;
	b=CMCDeb+Iqy0X3rqPuwxp2whgZvQGBG5HVIH+TMDhshmi6IwxfgwBnxTiOibaCvlPdzz+
	 3KQzRPerlhonZXi7rZ92LFz4VudwyigbxO02DRlBhBks5K+rwU3m/lfZlOxCDLCO1Cev2
	 Mewvmo3SRgD72GVnRAi0FqeaWCYUVaEtsjjdxd34rPWxaVBgx1Zm9UVW7wTGdrqn/eqCW
	 ZmAMi/EKrrcEX1PP++v8GGSW5WBfmDueA6miu+/E8jhpRAvS7V2JZetwvariukuyCctJ0
	 vee9Nil2Spofr8E9BrryAduylqeHrCGSY3tIdm3SsYOLaX4/ktDUuGumeoAtLDtMP7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IFY87zM/WIRZ7LSzE1VU07tyTfJrhrjaBkhgNjzPFPk=;
	b=bFVIbZwPMWWeMbCqh/PAFUnZXDJIHoloauFu4+HnzMNJNoK82AhWefidJdVMpiYokm3e
	 vQXwc3b1WD0tQ2SD5yZnO3MFHiOrCHbH5p4V3JYK+v6PT0dDAi04KQzGpsDzwTllRYSqM
	 /yn0KpzAMne0DiN9ip4xIlTQCiTn3F6ANpOayBjDCSaE0VkTlDMP1YfodL6qDapR4eWJ6
	 1mBAlycUHk5EZQuqEBppXwKlfUfc2yHj5a6BFiUXW5jY4A9j9qsXJpU8xdm3EtL+kO8h+
	 1h2sDsjK9M5y685SX/DGZBe4F8ZuxU+BPMiSUS/R6DJ6jZ+m7pz66gotqpB1CorMsJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=pass smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=cSKNQ+sQ;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C2A606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C2A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=cSKNQ+sQ
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a2a394335so10782316eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:03:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1798725809; x=1799330609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IFY87zM/WIRZ7LSzE1VU07tyTfJrhrjaBkhgNjzPFPk=;
        b=cSKNQ+sQwUSzjkCZFeZD5FMI83KkIklHSWZsyxBFTT4rKd99Cgk5PEe92L70VhsPd6
         n7XEMbPZH8MLkapJ3txYItkY47LQ3z6G9w2VZ2Dm8a2e5LZuxfXfcKMZhF/cPTh+GhmF
         ZK+kBS2I4QWBwhc3V+Sfa3aFcY2VKhbw+b/2I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798725809; x=1799330609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IFY87zM/WIRZ7LSzE1VU07tyTfJrhrjaBkhgNjzPFPk=;
        b=iSdFNzz4jyiPBmZmaZoYq8b49OMMIFmNYm01U6LFzuHJJHQl/tee0zs3bYGKalgmcf
         3MzXJbTjAt2dCbImO48pSKg6psYWv2Fm91rVnb99WXHg1bomJoSZrUDBR4azFRTRqb19
         /L1dAy8amB2rxB+sj/Hw75Y1V9VR4jrq5WqmkuCsmZPiAn5vOFVF9/jqFJUThByKlaRq
         PKbOLmv37UU/GjTBqtJ2DCSMaSxyWXvKMKeYjeynjJ+N7qzU4qoFPub1bJhznPxa6jly
         bfzEMYYPpW6ozJfWkhyTUeFrvJC+V/nLheOjkuYnMkTkqxslSNCAqFsRxUYFOonfVC8a
         beWQ==
X-Forwarded-Encrypted: i=1; AL+hErHpSkYph8yXC+6P96f5d6gdotcX5cBelLVNv83U+fKHw/xlsBcngPdU61PCbplZi4HLjazIhjR0CgR1tS4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKSWEBnDgqEQzHpbFevJLEA9ZpiUPaWkQmRlZe8YxQn9Msjidd
	UpqxOmxII8xmn4DkB+z2CkiCcZrhuNF4pxokKnTfGlrAP3aVWkx/1aICGSSeI8vqiRAWr1CZsdv
	dgD+VyMo=
X-Gm-Gg: AZFdTZcV3RZhKdq2ds++zQkNtX1PPCqmLfZXVHjA1jmm3ovyGIEIv85W2QHhUV+/X2p
	O21mMzNdywvSBjNITKhjIlE2Rh6/ZTzHB4mrB1veJC2oOnh/mCKguJIjV0oILdHWtUwuAnFFa0p
	5J/6LIqmBgvKCvNb0P8QMWuLrfhvCimiWw/kKWpOhnlaRqtGJrcU4BG8IsveCjs4UsZuqAhUfZT
	ns4lTyzKCuW5EhmeO/REgYLer7yBasfTkirdGUTx8qAEagJgwrztTvgcJd3GctaVIz47wD80S2k
	P/Y8OobmhRjkgo0mvQEevxVOpvoJ97a5hc1IStMFNphj1g/FOA8i9StNuCZMibLBFxFR4wA94/Y
	F4+Mq5f5plmXUoMjgB5OgamyjHfGsnr9EAaZYVxypJuP7v5QLHJfcH2Yap3HwTypOxdFgLox2p7
	Qvf8mwQt8hX7HTh2ZE284CD8XP3GPqCeE9nCCz2QmiZf1NRPwopJVmMfxBJRvH9RoVzJrUkbI46
	pOZxJ8WFaKJ9DZiv+NwoyzSMaM3af1jaWN2VJyVrjHUIX/qM9r8LZ+Nf2G5s64wSAzqn7rwfkuy
	a3mCPQQf7e/SF0jcspka8LuCNcjrUbrqpXBybk/5wMqvFJy2i1TZ20Z9B8ocrn3a0D/73T+XiCr
	ZlXZLdgSOBFapk+bPl6NU0fwWG34EJN0Sqw==
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr40544971eec.22.1798725809257;
        Thu, 31 Dec 2026 06:03:29 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm71835047eec.22.2026.12.31.06.03.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:03:28 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Utsav Balar <utsavbalar1231@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Igor Paunovic <royalnet026@gmail.com>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/rocket: Tear the device down after the devres of the last core
Date: Thu, 31 Dec 2026 23:03:09 +0900
Message-ID: <20261231140309.521956-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230104711.12a127184be9-utsavbalar1231@gmail.com>
References: <20261230104711.12a127184be9-utsavbalar1231@gmail.com>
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

On Wed, Dec 30, 2026 at 04:17:17PM +0530, Utsav Balar wrote:
> +static void rocket_release_device(void *data)
> +{
> +	if (rdev->num_cores > 0)
> +		return;

The ordering looks right to me. This overlaps with two pending patches:

Arun's "Serialise core probe and removal" [1] changes the same code but
does not fix this bug. On top of it, this function has to take
rocket_cores_lock as well. rocket_probe() already holds that lock, so
devm_add_action_or_reset() would then deadlock if it fails and calls the
action directly.

>  	ret = rocket_core_init(&rdev->cores[core]);
> -	if (ret) {
> +	if (ret)
>  		rdev->num_cores--;

My "Count a core only after it is initialized" [2] conflicts here too. It
increments num_cores only after rocket_core_init() succeeds, so with your
patch the error path can simply return ret.

[1] https://lore.kernel.org/all/20261206-rocket-fixes-v4-4-75a6279bce98@gmail.com/
[2] https://lore.kernel.org/all/20261206025407.560876-1-sidong.yang@furiosa.ai/

Thanks,
Sidong
