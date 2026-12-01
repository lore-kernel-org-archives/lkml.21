Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132924;
	b=Syjbxykru00XBqqVtk9uIuY7xxJIctAdoY/OAmimTBdBb8VYrqLhYTaIJzbtitCSQbkC
	 /tBKHOXE2YmHqKlQ9T36d9LILnizq8tdH/O7uHUOEPD4vH2AxfpGEiF+u5NRBe1O7GgyW
	 TCTLvhtKU4wdRiPbaBM8F/5YsA6rgbfFm+tLaopIouhX/WBbWKF6gq/GRVPQ4mAPtV6Rb
	 B2UvldbL8WgAEkII/RnMVYhD2/OkfGhnJUKWhUp+MtO/5jvtSNIwVGF//jrmCyoGI1QL6
	 v+dt5MQe4LUW7b3HKRy5NrdGS5u5HdFf83IZLkRLJ2BlCI4YqLoGUTutp5OHNXqcF3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132924;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=/gCmqtyfKZLiEVm9261WL1rH50rHtx1t9a2SUlnKVB4=;
	b=MP3eIwMHDnyFGlzchn2h6rU91S/HBsqz1fw++thpOmvEPB+2cTI06WKWrq+bGsUPPD1S
	 sYZs0aDVG5NAae8Lc8eu1hcMBxaWhQ9bbIohpGodHtX0qHu723wCkA5AvI5/FipdZ+wdd
	 gUDK7r02KLTUwANArgqoK/ESzhatR4oJ4qQIaVzkGWEnTMtKSzgrLP+rDPUvIu8PXnHN8
	 MDqHzqManxEmT+8DTYfALWkrRbJUcATxZzA/cCxChOcGm1n6emTHzIJAnjlesE/XtcWi5
	 08hV4A2wtKX3Ym5W8fwhklhJ3D235urknvRXz8FdksnkKSHuQi8P01u5tU1RAuSsaTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JV4TyS7t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822C7606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JV4TyS7t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC82A1F0089B;
	Tue,  1 Dec 2026 13:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796132923;
	bh=/gCmqtyfKZLiEVm9261WL1rH50rHtx1t9a2SUlnKVB4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JV4TyS7tr5u/AaSj8g5I5JhSAsFxDncC9WLTeo4r29ELiwvib0fknNyivqitBQDyZ
	 8PdmyYFjKxqCPVVBuQMhRw2oi81YmkG3uVFOsnzre7Ak6XJYZuB3hxokQ+g7umMI0W
	 pnQP2VU4BtS39CkTvFtbsw81tql7clUd+io0c2101nzJzk59R+sV32PyM7mTeSbFNC
	 LvnBnx0bXaTOM/tq2wshRvn/rgs0o4KsXocoTXgDd0lGJvfi/WfwsonoZ4NPsEEveZ
	 B8UhPnpaFfLjJnzo5P/L24s3M8sWSY4VLbNzJRoRXXPN6YdPebbpJeu/UN4nqYi8u7
	 jHsAjA2aCQrFw==
From: Srinivas Kandagatla <srini@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, brgl@kernel.org
In-Reply-To: <20261028-nvmem-no-devm-in-core-v2-1-8ad001474cc4@oss.qualcomm.com>
References: <20261028-nvmem-no-devm-in-core-v2-1-8ad001474cc4@oss.qualcomm.com>
Subject: Re: [PATCH v2] nvmem: don't use devres in subsystem code
Message-Id: <179613292258.204569.7322505793890456807.b4-ty@kernel.org>
Date: Tue, 01 Dec 2026 13:48:42 +0000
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
X-Mailer: b4 0.14.3


On Wed, 28 Oct 2026 12:33:08 +0100, Bartosz Golaszewski wrote:
> Using device-managed APIs at sub-system level can cause issues due to
> lack of a strict API contract, especially when relying on managed
> resources being freed on device release. Devres should only be used in
> drivers, ideally only when it's bound to a driver.
> 
> In nvmem, the release of the memory allocated for sysfs attributes,
> happens when the last reference to nvmem->dev is dropped, not in
> nvmem_unregister(). This means that consumer holding references to nvmem
> devices keep the memory around after sysfs files are gone which happens
> in device_del().
> 
> [...]

Applied, thanks!

[1/1] nvmem: don't use devres in subsystem code
      commit: 96139b973a2a51bdbf230fc95c015afe41830072

Best regards,
-- 
Srinivas Kandagatla <srini@kernel.org>

