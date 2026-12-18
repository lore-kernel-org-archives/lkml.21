Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638224;
	b=IEcMd3dyx7u38O1EnsffPGosoR99KtNjF2jNTcWQvKteXXZbRniy0Ba0YSdKepHUN2Wg
	 yeuXPgNce341Z4xJe+1HoVngOIOqlZE2sBhGkrnAgteKUGwEe2o7TI49AwK6LbaweA3gi
	 4w9B2TJ9Lv01YFdgStnMl/XvDLaPX+294NPNXkKMOmbp1kMgwKj5Ql5XTgrBvwjZ31EM2
	 +rxiuMoGzJ9TVW0VfbZkIQ6mpyYIioyMoD5GHGAVSjTkiHPC5P7Ito55vetXn7W+2I2ai
	 b9CHvR2nvTHS28rVRSuoag3Kau+fX04e0b+ZUDsO0kJ2j8OG8AhTyUwhLV4aRqh5E3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
	b=5A0pLQy1peSW/e06vxBrMeilRRkBmptHKZNPMnICNc4C7yL/EgKjPZq1+6JRKn7+6l9I
	 aT7NSIxoA0CyfzBndE5JAgRK4VIomVflinZTR9AyKQ3I6Xg28mzlhntjvrePBsQB3V/4J
	 yNU/fbBB4ifwuQ/zv6gjL+331mPL+lKRKAtEczTQqryjZZObJRKJRZ1f4NyvApavW0+7P
	 6gPGl8qTogYyjaoACYOogJtKF9gDXMP+lG4N/ShNKi38/QnBSHWNV1t/WG+5TGfC7oCDh
	 P34OtF/FGyx/zQFkbaGTpT0FSMyK6GL1NacgSK4QibEkZKBY4HnVBHQ1/eS+kvJL05A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ILsqaTzB;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830EE606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 830EE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ILsqaTzB
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so18985ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797638224; x=1798243024; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
        b=ILsqaTzBgTVZxHXXI0eg5EBQH+gX22vXXyK9mYDQm8KmqSAQt//CeExGrOhuHflGdq
         Z+DkvXZzUQgoIjUgCPUihdSDZB0e2yidfEsPQwqA3dYUfOiCboNxu7zlFiBN6wZTPr7o
         nixNkr2t9jL+qtrVd2XUPMQxrvNwj7dTe2YH2a3H9KVfKZ+LFWzmSc7b02rhcCQTa7pE
         9g2HRHhmPXsjB/1fy0Hqnwtrz75y94r+VKqNvOoumRegkqNGwfg3GuQQljLbFEZLghE2
         9thjEPe6YGwIJuAM+aNC9fhIgMbwOyoNEu9M1Hb2PJhPSv/VypUdtoVU7BhuxL/163rd
         jmow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638224; x=1798243024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
        b=P1Faw4QzeJMQfWS25rfIJDsr9sYut/3zf75pjMwGIuRgl/dTwyKUxasKeT3IxmCvCP
         EVLUmYpTJsCqnLOaIuYg0HxfTccBj5C9keHrZvPSHBVzWlJ4nYkS8YR+rOpRVD153TWx
         OwU5Q87ttjuZPh9oMCrLaGXWrcQHPGjP2C5Z1uMb+smCwLVlquytCdJEsae9bkATdgS/
         jJ2bHqBhb71/yiKDXuzVMzHpjGjk8bWdfO3V2+EkpC1DNCLQtFPjoBErRW88SCULUZ6A
         rUox8o0PxHZWDGGSrxP1fVCU7Z+58q5oSUo7JCBdiKG+lFS4LMV3qryXaPp+sjZFgF6h
         pebA==
X-Forwarded-Encrypted: i=1; AL+hErF/kD3PfsLRoUvyuJHpG5vBP2WoPIUUxWBdhQpIZXytjEqFJrYro6VwKRtYgF6sFnlX1bFX37tVAQSKnoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGC3I9yAhn3PlzZlLmgGYJnow/WrDq5r1cY8C9imZiFyBhQfqNj
	8VCvluKgNcYOFx53FeXZMjzwCDHxZWu12BTQvr3aIdLmNO/omQyOp3aF8vpwTtZeaQ==
X-Gm-Gg: AZFdTZc3d9+RHwvMfm9aVGVHgqtfE94YPdi/D6QRoxp0nnwdVHrwAcs6iqvJIQcIZHX
	GKOu3Z/n98ScUrdyOLH6oUOCe3iYslT5vriqUijN0siAyhCNxTWWE3EcOZpXPQaC8QElg3cWd9E
	FE1sRTWVqvFtCjiRjxW2Xpp0ZTSn/x5PFbcI0VOcmyEgJtKve8n7lrKdyioICBDvdHxe3cpKRGf
	LGmL8QEl6Rv9lWIWM3++TNNmszasgQErg2uTqQOCi53D38iNcTXxBNEhHR/GW7aY3dh1e7ErX8s
	5WDo1ObElTcIFYg+CLDq0huY4o0NLLJlu+DNd5mSMAbvKsQIyfZtO53RDsnOnuTYAzPQxAuqi3z
	xIXviFohD23kQUKuQBRuC6eU2W0lIh42I5LTOfIM3rNgNYUCGDbuM6q65dc74OS3l0iMelMhwfE
	2G1AvLxw5/kgx7u6/3PLt1no8+v9GzfVmnHKmtJrH0lUks9aBlBLNRK5nWKfqrlwDRvg2/2N+Wz
	a7HX6vOW7KdHA0cA3avuZ0E+ssFL8wkBA8F5tOLTsS9PZFBCpN5Yu+mBQWzZ46HfSKZ3mw3Hb37
	keT+ND69lYzUjw5rGXNTpBauBT1o6yk/AvqWp97upVZNknv/Si1vvwMvrPgOvqWN7NQNLdkglhb
	MCwazysPJ1eY6WM+NjqQWWuDdOwEtqK9P
X-Received: by 2002:a17:903:1a2c:b0:2dd:8958:f8d5 with SMTP id d9443c01a7336-2f581c84eadmr1105065ad.6.1797638223152;
        Fri, 18 Dec 2026 15:57:03 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm321506a91.6.2026.12.18.15.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:57:02 -0800 (PST)
Date: Fri, 18 Dec 2026 15:56:57 -0800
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
Subject: Re: [PATCH v3 02/20] PCI: Add accessors for the saved configuration
 space header
Message-ID: <20261218235326.GA2113214.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-3-dmatlack@google.com>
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
In-Reply-To: <20261215215406.985352-3-dmatlack@google.com>

On Tue, Dec 15, 2026 at 09:53:48PM +0000, David Matlack wrote:
> Add pci_saved_config_get_dword() and pci_saved_config_set_dword() to read
> and change the configuration space header that pci_save_state() saved,
> and use pci_saved_config_set_dword() in pci_std_update_resource() instead
> of writing pci_dev.saved_config_space[] directly.
> 
> The PCI core is about to change how it stores a device's saved
> configuration space, so code outside the PCI core must stop accessing
> saved_config_space[] directly. Export pci_saved_config_get_dword() for
> amdgpu, which writes the saved header back by hand after a reset.
> pci_saved_config_set_dword() is only needed inside the PCI core.
> 
> For now, both accept only DWORD-aligned offsets within the header and
> are backed by saved_config_space[].
> 
> No functional change intended.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  drivers/pci/Makefile       |  3 +-
>  drivers/pci/pci.h          |  2 ++
>  drivers/pci/saved-config.c | 56 ++++++++++++++++++++++++++++++++++++++
>  drivers/pci/setup-res.c    |  4 +--
>  include/linux/pci.h        |  1 +
>  5 files changed, 63 insertions(+), 3 deletions(-)
>  create mode 100644 drivers/pci/saved-config.c
> 
> diff --git a/drivers/pci/Makefile b/drivers/pci/Makefile
> index e8d003cb6757..55a32db2566f 100644
> --- a/drivers/pci/Makefile
> +++ b/drivers/pci/Makefile
> @@ -5,7 +5,8 @@
>  obj-$(CONFIG_PCI)		+= access.o bus.o probe.o host-bridge.o \
>  				   remove.o pci.o pci-driver.o search.o \
>  				   rebar.o rom.o setup-res.o irq.o vpd.o \
> -				   setup-bus.o vc.o mmap.o devres.o
> +				   setup-bus.o vc.o mmap.o devres.o \
> +				   saved-config.o
>  
>  obj-$(CONFIG_PCI)		+= msi/
>  obj-$(CONFIG_PCI)		+= pcie/
> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index 8fc4b18738bf..f703a00a3e41 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -267,6 +267,8 @@ struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
>  struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
>  						   u16 cap);
>  
> +void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val);
> +
>  #define PCI_PM_D2_DELAY         200	/* usec; see PCIe r4.0, sec 5.9.1 */
>  #define PCI_PM_D3HOT_WAIT       10	/* msec */
>  #define PCI_PM_D3COLD_WAIT      100	/* msec */
> diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
> new file mode 100644
> index 000000000000..8c0addc496c4
> --- /dev/null
> +++ b/drivers/pci/saved-config.c
> @@ -0,0 +1,56 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Saved configuration space.
> + *
> + * pci_save_state() saves a device's configuration space header, and
> + * pci_restore_state() writes it back. Code that needs to read or change the
> + * saved values in between uses the accessors below, so that it does not
> + * depend on how the PCI core stores them.
> + */
> +
> +#include <linux/pci.h>
> +
> +#include "pci.h"
> +
> +static bool pci_saved_config_valid_off(unsigned int off)
> +{
> +	return !WARN_ON_ONCE(off >= PCI_STD_HEADER_SIZEOF ||
> +			     !IS_ALIGNED(off, sizeof(u32)));
> +}
> +

Nit: the triple negation 

 if (!pci_saved_config_valid_off()) -> !WARN_ON_ONCE(...|| !IS_ALIGNED(...)))

is a bit hard to read. Also, hiding WARN_ON_ONCE() inside the helper
shares a single once-latch between get and set.

Making pci_saved_config_valid_off() a positive check 

  (off < PCI_STD_HEADER_SIZEOF && IS_ALIGNED(off, sizeof(u32)))

and calling WARN_ON_ONCE(!pci_saved_config_valid_off(off)) at the two
call sites would be easier to follow.

Also +1 on Sashiko's note to include <linux/export.h> for
EXPORT_SYMBOL_GPL().

Reviewed-by: Vipin Sharma <vipinsh@google.com>
