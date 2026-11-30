Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057482;
	b=lZGYb4YY4zsLvOHNMJE5QJNy5OVs8EB+HHJfsxRqk7qZPd/AsgRpubaO4YKn0QIJCTJB
	 8JWIuoZOqtgNxVwUcVR3Pz0Nlo2K/zRNYEyOt+htufkETqkjtaG78NatMBovRH61S2Jv8
	 0v/T2a5nWuG1biW+OXNR9q5KEnHtHP64PeSUGCVwW52Fcao2asZygpVrTdm/aMq3znSsQ
	 cTjAimEDj6XbhCDEN1mco7HD/JYkTVE48QD89PYhcmE+Bf21kSrnEwHgn+GqhFGRWvqie
	 Kp5vIkSG5yvd6G5+mTawU17Bl/elk6+KvT2BRFsbTTtcN4GhYTdrQDVsrU7sjZyXeXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TiXSl/P4RyUKEGDllmLTTRH00i1DHsSbmfJ1se3M5Qo=;
	b=q6kcu5719NFCXG8fnj+jZ0+1+EjR+YfeE6d4OHLBfxAFthgF0x/ZxurZKS/SKvDfRhCs
	 Hr+nJN0zTUs1V1/4Hw6Gf6qYPmCY+jCq8JGo8Jmtg79+ftC4H0X8XZ1L+kXqc8c+icCms
	 SZd4+lY7x8fBleXMq3zXa2MswrLS/Hu+fkTQQtQsLewDi6OOzna6Ny7oH81gamHgUUXeF
	 wDDwqhcENdfpfq7D8T/xeQtaPg5eEjFS1gwCh4eA1T0eglLdaC+/hLGdV7AR9nzUZU+l2
	 SybcnEazVxcAxM0Ni5WeU57vmVn+PyRTR7vYlehYPjT399pnjv3x7/DQKX3I/E+RlOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lbxAgWfi;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B0E7606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B0E7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lbxAgWfi
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04b676219so57667865ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:51:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796057481; x=1796662281; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TiXSl/P4RyUKEGDllmLTTRH00i1DHsSbmfJ1se3M5Qo=;
        b=lbxAgWfiQrW4NqyvO2oR/pmtW0esEMp2tu4TcDKvYCI++fqx4+KK2YataeUhBDzdOu
         txwPDyi3vJgqVlL9uB1JKwHPrmx3LrB8cU3EIMvQE+dcDA/jJmFjVky4uSGDSTY9+wKU
         dIUn3PZPLtRVyeDqFc2v6RHYXFeuwCe6AZWQRv7aZdcS39za2X8d1Kn+LnbwyAbh66PJ
         +Pz7W/19n51z6Nbb+78ZrOLiEuKMG8HGHNDyw0tJHoySNkjKXOnUpdDN4X78w+ayCHmr
         WLnpjBpd1dYYb9PfqSzxh8oN0M1Nw+i9HQIltbKkW1WIzPqSbXbuSDk9dyydxh48Hdor
         vy/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057481; x=1796662281;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TiXSl/P4RyUKEGDllmLTTRH00i1DHsSbmfJ1se3M5Qo=;
        b=dy33dpEaBJeT3fJroMBMTaCzjvpFwRCeUKgi4i4EE8sl+rY707rYti9qitqExYRkTf
         sWbARRR6rthV3wZftg86cyKyQGM4kcxhy6evRZjLgcPJ2m90h+atxRMOlvmbFe5uAnM3
         AfCUGCNrRdxT38QPl4eIMQ/czLV8Zfl3QjXdIKoSk/2AF+HHA7U+A4O4BvrfL5FSSYCB
         vVs01aiK5JWKc7ztKJ2oEqXZoBUUo/c2BdQWhIqcaJwSbXCT4xeHe71xYfB1V17ZSPNq
         6VwIC6BkL1KkgnWN+jtIerrjIrI95gYH6FKGOekbw4ur/zMn+5Wr8ZRKK3KL0LbZF8tx
         NFEQ==
X-Forwarded-Encrypted: i=1; AL+hErFq9skeR0Up/jZR+RXUcwbXSFWswG6OcAjISwOsBehSBeSconsvt63daCPrYJ1fKg4UKuY56udNpZhVmEE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ryYvRz/CEjgdT0+I+zJxSDFmIMecRAX8/NeVA1W1vxFWdQ1gR
	Sd8Z5E/oU4GOjTYKL/7SifY110OooSwZ24I0QO+id44x9nPLbe8PDlvVHIgDj//GrQE=
X-Gm-Gg: AZFdTZfqy1qJAPEDFP+LSKU6/L/TSyn6poRwyhuUmIAHufE5P1KEdw8d4bfryZv5vx2
	DFzUbYpcRTKap6PSdvc/qdFf7NS30o+zegxXd39wXy9cPUFgMrsYuiebLDfVSYDnVBOR4F9hORj
	8fR0kuZhQLYTOK2C2sKCWfGSfsqT99a4fDyTGF1V8broyp6nhHbbWnbnwEdmpe0+cEq9hs6EHLw
	P2VE3p0U2zVS5WIs98Vt1zxUVo1oH1tHGNsRgntLrRelySiyD5pL0MlgQDrPgtwmltPqAXiknkH
	vaMmeLeW6j+qk9weResy4F3d7Dw60l/CV9MhztZB10WgQg++iq8pJ1G5+lt7nRTbHlpMYiV6U5C
	KTFIEBMuG3Hqql8FVWo4ToBGG+bh92UM20G9L1bRUoyljB1MG3n1lxwh84FkxzR6fONHNg/dbfr
	x7fNCWbnJRG0YT6T65VQkiGdZGWHPDhg7TAQi187SG3VcGSP1QHVm/iAUBhYALoXaMVgBGa5fes
	w3Sgeg6eTAg9T+aZ1aD+QG/ifc4VB0pGQDZF5oNQhsZYTYdwPwqIyq3WiNsq52JcQPyb6ByUDcE
	iuM+UNO/CiKfw/lprBnMxYuetaC7Z7bM
X-Received: by 2002:a17:903:1c9:b0:2e9:6352:6c61 with SMTP id d9443c01a7336-2f03f15511fmr363269075ad.19.1796057481321;
        Mon, 30 Nov 2026 08:51:21 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:c67b:8f68:1819:dc4b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee844acsm173391795ad.2.2026.11.30.08.51.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:51:20 -0800 (PST)
Date: Mon, 30 Nov 2026 10:51:18 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Francesco Valla <francesco@valla.it>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Joakim Zhang <joakim.zhang@cixtech.com>,
	linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/4] remoteproc: virtio: Fixes and cleanups in the
 vdev<->pdev relationship
Message-ID: <aw2phs78Tbrq_m5L@p14s>
References: <20261127-remoteproc_pdev_decouple-v3-0-28f245622129@valla.it>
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
Content-Disposition: inline
In-Reply-To: <20261127-remoteproc_pdev_decouple-v3-0-28f245622129@valla.it>

On Fri, Nov 27, 2026 at 10:48:49PM +0100, Francesco Valla wrote:
> Hello,
> 
> third revision of the series that introduces fixes and cleanups in the
> relationship between a remoteproc-provided virtio device and its backing
> platform device.
> 
> Thank you!
> 
> Regards,
> Francesco
> 
> Signed-off-by: Francesco Valla <francesco@valla.it>
> ---
> Changes in v3:
> - Added comments and expanded commit message on pdev de-registration.
> - Rebased on rproc-next.
> - Link to v2: https://patch.msgid.link/20261114-remoteproc_pdev_decouple-v2-0-95235dd056aa@valla.it
>

Applied.

Thanks,
Mathieu
 
> Changes in v2:
> - Rebased on rproc-next, solving conflicts.
> - Link to v1: https://patch.msgid.link/20261108-remoteproc_pdev_decouple-v1-0-3dc2fad4951d@valla.it
> 
> ---
> Francesco Valla (4):
>       remoteproc: virtio: Decouple vdev from the parent pdev
>       remoteproc: virtio: Rework memory release
>       remoteproc: virtio: Drop rvdevs list and associated functions
>       remoteproc: virtio: Stop de-referencing pdev from its children
> 
>  drivers/remoteproc/remoteproc_core.c     | 48 ++++++++++++++++++++-----------
>  drivers/remoteproc/remoteproc_internal.h |  4 +--
>  drivers/remoteproc/remoteproc_virtio.c   | 49 ++++++++++++++------------------
>  include/linux/remoteproc.h               | 10 ++-----
>  4 files changed, 57 insertions(+), 54 deletions(-)
> ---
> base-commit: baa1eef26d2378e403e113f3217114704e5d621e
> change-id: 20261107-remoteproc_pdev_decouple-9933eb3a5998
> 
> Best regards,
> --  
> Francesco Valla <francesco@valla.it>
> 
