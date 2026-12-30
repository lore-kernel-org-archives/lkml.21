Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649295;
	b=WyMrPTWW32IhqW0VuGA53pd8rnqnaJbG2hnR44te5qXZpV/f9xuvp9Oa0sw6g1/zlToi
	 WWOKdtRrAnYlG41tK0+nvGpb5rEyHk31Rqn2XfBkRidwTmkQBMFi4BJ66cQsT/zzZ1nHi
	 eXYyCWjKAdLCqAAuuKC402Hs33v0zC/7SbnPVGE7+k8x7K4xLfGuiyYiXaHAq7XziEPQO
	 Vc4ImNBN3wsAa+lJhg+XxzkNDEJNUFeuYJVE2T0WcFF42d1fPxYSx5xvxNN6/dJOUY31d
	 M3D7eKXOyxhljX0KbzJKnEdObBdVCcei7Kg1jkG9DaqPUiOCEheauimlgsSizyWRNhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649295;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hml7TEAUG0pDKhb5D4PCuXz1BzGiMHn3fWtFF8R8m94=;
	b=LVG/VWzN8NA9obUxxszGT2Ut6/YqMqyRNFtG/sAtuGdUvwHj00yD4iOIW4EvOEnMQD+i
	 ZcQuJA7LCfujZm155EQNuSMb6Rbt2UufLP2x2bckeJWIiIV6nBI7R17qaacwTOp6QD4If
	 xpP9vrHx1q8edfzdL1Z3O4QjgkOm8bHr6CTLvpeqb2n75Y6smNjgBsSNxBQcgyzR99I1h
	 1FdzueCz6wseAC3Od+PDfzs9rw4zXExKfb8lHEccD1AqJOCv58fi+kWTJAmbw6DGIYlxG
	 ruu/sGKOdeeOrsrAW1HftsrHEKJbXWyOvKWRkEKATXHivYdcryVRZdem0gQjYGXIcTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e0Ow/Bqz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE159606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0Ow/Bqz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA5111F000C2;
	Wed, 30 Dec 2026 16:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798649295;
	bh=Hml7TEAUG0pDKhb5D4PCuXz1BzGiMHn3fWtFF8R8m94=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=e0Ow/BqzgLUuIuyZY09ktgpTCPx+4aOjJzhTOeDiRsApCTaoragcR/UR4gfCKcGyr
	 5BIFg+uZTbsBSFGmE5KoIb9aD4Y/h7kaT+npQD2s0HjSbchzz7kb3OAa7w1u4/G1OX
	 q2JcjduapdYYYWlWtuk7Cx0PJOV3NM/sL1iEkWzUf/r6+A9XoW6mdpWgGaNPmIZJIh
	 U2YuDtgZAPKDnQdsTtL+1j04J4jdh6j2JCEncKz0g66lx/Jwsfoar5FaKvdSbA210z
	 0GRAeL93g3ATVhs2Z2fRrgvbnujmx3pDP/O2wcUcMSX37esHhVl40ArPQIhkrz567R
	 HM0p12mue/u5Q==
Date: Wed, 30 Dec 2026 18:48:11 +0200
Message-ID: <179864929150.1755187.9929743616416054399@kernel.org>
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Li Sheng <wirsbf@gmail.com>
Cc: Koby Elbaz <elbaz.koby@gmail.com>,
    Oded Gabbay <ogabbay@kernel.org>,
    dri-devel@lists.freedesktop.org,
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] accel/habanalabs: Fix pointer wraparound in CQ and TS offset validation
In-Reply-To: <20261230155530.2082714-1-wirsbf@gmail.com>
References: <20261230155530.2082714-1-wirsbf@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hi Li,

On Wed, Dec 30, 2026 at 11:55:30PM +0800, Li Sheng wrote:
> Changes in v2:
> - Rename max_ts_offset to num_ts_records (Konstantin Sinyuk).
> - Reword the dev_err() message to report the out-of-range TS index and
>   record count, and drop the redundant comment above the check
>   (Konstantin Sinyuk).

Thanks for the quick update. Looks good to me.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin
