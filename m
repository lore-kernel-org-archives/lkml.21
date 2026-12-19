Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638807;
	b=ZOc/8W4phmxcmLLvxxGvJ/LPjEao7OUAd1vVjRT64R7uDGP6fdRFESLhNamZ6tvYGAAb
	 F859CIQoUhPrS8ZeFk4qWPKG1lhdOhrtILLPSAbdQ77W+iWLydMteydoM17r90lB2sDLF
	 nIG5Vu15Y17QO7ff0cSADuGUlo45NxcvwD3IImMR9xVXY2naWaKM4RA5nx2dA4kJGOaWn
	 2DcSYEOkRkc/UNY8rM/R4q/s7z7C0EY5kQS94yrhpa8woOZgbqSEbn7RN74SJiLM4L7BJ
	 BkU8G2+3RINS5akcqq+2d0ZKAT6mgkDgd5iTx+nMWMkcHuvmrj+D+mz0wxofa5AvQoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
	b=vIHRZT1x+CPQIiNEcE5H+addlGeZ6k0vQ8/vz9F/XsYWNKCfx8hPIgBJRMQZqApRsSth
	 eSxCWy7yMwm4eOcVVkgJHNnxa+YWFr7/nEr49O4DuoiBojk1W2z/4nBUFrLGGTHUEhI7E
	 z1ovp1KpY+CCoS26yYJ6QFtM4FXY36hjDpr3YZscXX1wNkclGsUIODuLNDjBmKKJ/Wg6S
	 E/VmgaSlsyrHDaK3E5O4nQgREwd3OYEMxYIekSl1mLJLnMHaCuGflsyi1H0HJsQ+2NZUO
	 nHVKjQyC3HaaRouMuZW99fnXKg0WJnaKTrinxvNUPrwvz+9M3m5nO+17qEi441s+sIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fb3RREUL;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D100606A337
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D100606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fb3RREUL
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f048bc09d7so30195ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797638807; x=1798243607; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
        b=fb3RREULf8LziXUsMRJzazGKPTy6QrtZDcwH3NVsd+6+gEsG1t5nYt0ML4CU4LkJ03
         o2FIRI9QEClvtsnTulGYxe4kg3qvlVMQZqN4AH5Sb4TdQl27NEcWVOyIOESivZUgzW7+
         o56VMQ4g8P4szPIY3GT47q4KTG6veT917AM2lNo8XlGRZXeFeYPbYtgZrOTNyHX/Q4Q1
         Eu4akoxJoqBUXb7sNRk/C01YqQgFRwhzQObLY+RK+XJw9uUnGYQk+bLr5e54ErIyegkA
         39CUsfUSEAuJlAljNN7IX4tiw/4IE2ZXqaJlxGhkRv84OkVPEcVR8tu/w7ficlB+O/Z1
         upzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638807; x=1798243607;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
        b=U7GbF8XhFkpyHO+Z9H2nCKLdsFJx4gR4NtuVkS33ShT7wH7sWXsTkeQ/ovVKpJ7zop
         V58OQLVB+SXDFHFJdIO6ILEgWDlo2iS7q+T72MGIphXD2Cfml5NaMV9OKzL7EsXhcNM9
         lfhGv5ENrfBmvZDp6aJVEJHZSu4cVUvOGsxEKlxEQgw5hUYtLvBDbE7aYI7P+Qre658Y
         0T71HqeZPttTBVQned2f7VfJQv/SnpZmSaKhSNd2REKmkg91uj99Ekv+J7ZYYQ/y8Dmw
         7O/KsWa/ejwvUxa9q2aSY3aCxlZ4F28nINF4fQIefGsoDiOHAM5x2ucPJ+Iwvo5/oNNW
         0o8Q==
X-Forwarded-Encrypted: i=1; AL+hErFzeL8HbnpbxbycDoR3NpQLFSA6G9MQhurKlU4P0rtaC+A4FO7fPQz6kg2EaTeJpVRgwP4PhbiNfvA3SUk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9RVJyWiQUFZ/Ig69HkSukZ1g9Y0tY+CvoqAkUkCyPfA6lLp1w
	vV2bCuWigXBFU+o2cAQNgW3deCChJuBl5aSGt2irWxNdqusMuUhC9mg0N8GPLkXwIw==
X-Gm-Gg: AZFdTZezsJ44XjNa3yzjagjpJ6KlUjZAu5uUgldF3TrMmih2N/N6h5PYAp3zixiCsTz
	xHaaIymNruh3PIKwfCZycgpXxVsAn6o6Ygdp9i9HrV8CbJZATKRPNeOnGTcZSvl69GRIRDlxa4I
	yoKt5IcbAruUdPRNr92+mIq9iBKcb7NJPVTaoXN3st8Nrnud/F30jqUIiwsyU/VlyfZjiUF1l0H
	vkIluwRs2spuJSeFh0C1+0NCvZ+cBopSUv9S0a9m5tLmohZnwd2ChZTxodVOyCd3U1YHBAMiukN
	mhzCKtGLkM/SsSM4WJLsySL80qaAOf81WxrxYiISPs2qdzGyBJIF27mpNuMtCbjX39QD16aHlrx
	FxDVhdSrdugmgWPcvARIzRYDwFmdYvo5+aL+isJUBfHbmkQR7qZ9GH0M0G6+bPzNSd2eVm1h/GS
	ToxhSn26G5w2w/GqJ5gQEgq9hl5OXzlen2Y+0YSAc53ByGNNq1ylgWpib/4YouNLTrqpd0VVbSc
	DLe3hkHzvwV8Ui3EoVKBQMb4jPESd/C3ITjDeFPWFd6pIgUO4MDbWNwymo0rBsyvuPHNrA8GNVi
	B+pUgrKeX4ASqyLmACEzREt3JuuS7xBhfmRZK6zAMizi/VVtzmEzxL138yauE1z1HZgL9ZDthY2
	cSj6udvlLPjbM
X-Received: by 2002:a17:902:ef09:b0:2f1:b88d:c4a7 with SMTP id d9443c01a7336-2f5858606a3mr943815ad.33.1797638805966;
        Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm337062a91.7.2026.12.18.16.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Date: Fri, 18 Dec 2026 16:06:42 -0800
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, linux-scsi@vger.kernel.org, 
	liveupdate@lists.linux.dev, Alexander Graf <graf@amazon.com>, 
	Alex Deucher <alexander.deucher@amd.com>, Alex Williamson <alex@shazbot.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Oliver O'Halloran <oohall@gmail.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pasha Tatashin <tatashin@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Simona Vetter <simona@ffwll.ch>, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH v3 03/20] drm/amd/pm: Use pci_saved_config_get_dword() to
 restore config space
Message-ID: <20261219000622.GA2160699.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-4-dmatlack@google.com>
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
In-Reply-To: <20261215215406.985352-4-dmatlack@google.com>

On Tue, 15 Dec 2026 21:53:49 +0000, David Matlack wrote:
> Read the configuration space header saved by the PCI core with
> pci_saved_config_get_dword() in smu_v13_0_6_restore_pci_config(),
> instead of reading pci_dev.saved_config_space[] directly.
>
> The PCI core is changing how it stores a device's saved configuration
> space, and saved_config_space[] is going away.
>
> No functional change intended.
>
> Signed-off-by: David Matlack <dmatlack@google.com>

Reviewed-by: Vipin Sharma <vipinsh@google.com>
