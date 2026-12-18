Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553297;
	b=jXepDfzT+u8AN95rqmvfsbuhYBP6SRLzP3hRhZ7k6LJepCf1UI53wkcks2tK8phUhd3h
	 C3BYUZDsVdS5NYyxufmJcCCuPrMx7K6SL5pjFWdsQ8S4+K5wrJazUze+JRRULpoPPkInj
	 Gfod8b7wP/8qGZMB3Bmd8ipWlu/Ue9Lgh3jHbdvmGtDTjpLF1kapfnkwB7r4pYR5F9JrN
	 cfX+ke+9o99ODX3QYL/csnONG59SqjfdRwXzjB5qK7+xXTeY2Hxx32/T03ufcuYppwrbJ
	 5/5XEtbfZBUn7XdDdyO+QifxGpLCgdz6+LW2hXL6RrHU5GwoA4twmyQP/QqRyeIE4gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
	b=zZRKuajXzMgNI16N31Gm3G+qr91fksedestzzRQBzAtWOIE7eOKdbuGAFNfiS8BhKgr7
	 2p7j17iNbClj9cGD4ki0V4n5yIJMTLmugBoKY7uYzFIKcumXBbBvI3Q18EipSoBsxOWQZ
	 ro/TQBTD/uXhb/vtVVkWIuycxG8fcJPFROkHD9F1YVIb4/ZIYrl3SSLy96L6CvEzz60Am
	 C3zPMA0I3Agb+JaEWj1elueiS9z1XNDc9GzjSZOpm0DMYFM3X1oYHkI2clI/SqE7nHZEf
	 AP2P9LaKuAwGC1QuC7dpRT2NvZilSa6ND6Mkcn4EBKBwV3MSr7FE+U9o1nxn0gWfsgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="LmnHv8/v";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741F5606A329
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 741F5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LmnHv8/v
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so24495ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797553297; x=1798158097; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
        b=LmnHv8/vYJ74K86EGdNVJwJTf0jS07yFGnF5Q9NhbpeiEdbvoUoHz7gg5Hwd8FUOli
         z41UfxbYL3FxgLg+N/mJpXdfBaab0VSPgboV5vFCS9f76MtyNTZOwNB3ZTiV/ek/fKNH
         DZ+p2/MT6B+VTJTEWnUele1JiKjw1XhRN8uDv5fppyKxhKc/4DEou4sg4JtGWeMV8Jf9
         Kv8DLKSKunn7jISLTuI7Bfn0ms++WEngoyzcgI2lVoIr/gYSInlqmnab1NchOkYW6KHT
         wOq/JdtD2627nbcyVZCQiX8tWqGbZHw6rHyUzKjJODBVRDuAsG8jgHsnr7f11yAqNNbR
         hk5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553297; x=1798158097;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
        b=HPXIYEdD4vqkLcmSEAH+ODebx2OngbC5k52QNkNPzp+y81WQcf8Fwg2/xo8RKhrWVH
         34U/5C2haaM96efa3W3ueU2qQw/koxg1oOe3pnfcsDI/D1VuT7q28HEMZKaVpCYwqKsy
         p44GKEYEhAhXQNKUZBwnBn2LBhn4XW3an4adR3k3Tll5v1pWMEw8n/yWfJ6ZETvIBCho
         2uHbwDs2tDS5VlfVDilOihG6pfT5UhWEQfFDXQe6QU4X434/H7xHsBKEL3bDfb+mwX1C
         LshcTtnFnCufwcMe+R687EB7OQ42JUaSLXCNEtmIzsjH6iyEaHfgWpqay7X9GdQg9NKA
         Esig==
X-Forwarded-Encrypted: i=1; AL+hErESTgM99bNKyDoMRFcAwQwVhT9XKVO9fN0xViLzEPnT0/WDbB9EFh7jL/sMQAnIo/3rfVctDgrFhkunizM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBhLHWCG2wAHhdK4SXA+fwbne+T5v7s1Q1ENRgURsEXEIf/G+5
	v4a/XA49mZj6s0vBwhZ16bbxr/dIGopd6CgtBomIz3JYNF8mw2LlArLLdyE+gT/zPg==
X-Gm-Gg: AZFdTZdYGsk7MqUeZpWFHWVJ2HFWDTU3fdu4QyTvN2+kgUFzdirIze4UiiHHMJzUyGk
	DCA9FHYk0VztV4ylgbvhylId1Rx0ClCn5o2JIozFWUESCl5hvk2DWNXu4wA0QriWlwsQBpsoeP2
	zzzqLIZGsyiUxOc8LkgIpu0C8UZUWXhSPWwcbMHwLWBjZoJEiERe3KDkHkpBYE0SjO/U+OLEIAg
	PMdqLEPmaQ7paeFeT6BqGkBf1zFSWH55KQu8N2OcKl/Bb0Z+KH65k87KWG7ha0zjliMoGHcm+4h
	oDeJplrpgpLIvNUDeR9j7QuRwPspyK2Dp/cAq/+VlGhpLrvP3vOAt27HE5IFnMj0mZ6+nORuatM
	qABgBuNwUX2cRZbldut1XPXo7Sz+e/B4s7XkiTYpmCKh3znJtZlpVbjD8SZex7bgArQADlw0ENl
	uquWjX7SYXF/cQ9lIJyNbGc16Fyo3qjZ6KoKzK4dGhrYUfXrjHpdoR2dqUyQl7moZ/GGIkXQ88j
	PWgh9RBHEqKFPHzLt+KAo0alM+R0OrSx5+85IznYkTpXNJlaK7bwS+l1XVkjuhJTpYAxiCuw/Az
	zdi9YFDbsIPMBqjtB7vJi0hKpCEzynz8UjRW4Wdw+EkWDGwYmcXMd4i+8W6iqTnblOAPrG9oz8e
	+Npi6pbxfTlYK
X-Received: by 2002:a17:903:38c5:b0:2f1:b890:506e with SMTP id d9443c01a7336-2f56cffab20mr249065ad.21.1797553296242;
        Thu, 17 Dec 2026 16:21:36 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm853756a91.1.2026.12.17.16.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:21:35 -0800 (PST)
Date: Thu, 17 Dec 2026 16:21:30 -0800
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
Subject: Re: [PATCH v3 01/20] scsi: stex: Don't use
 pci_dev.saved_config_space as a scratch buffer
Message-ID: <20261218001952.GA3725165.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-2-dmatlack@google.com>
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
In-Reply-To: <20261215215406.985352-2-dmatlack@google.com>

On Tue, Dec 15, 2026 at 09:53:47PM +0000, David Matlack wrote:
> Save the configuration space header in a local buffer around the
> secondary bus reset in stex_hard_reset(), instead of in
> pci_dev.saved_config_space.
> 
> saved_config_space holds the header that the PCI core saved with
> pci_save_state() and restores with pci_restore_state().
> stex_hard_reset() only needs somewhere to keep the header while the bus
> is reset, but borrowing saved_config_space overwrites the PCI core's
> saved copy and ties the driver to a field that the PCI core is about to
> replace.
> 
> The device sees the same configuration accesses as before.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  drivers/scsi/stex.c | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/scsi/stex.c b/drivers/scsi/stex.c
> index d4899816f7dc..7f14eeab6d18 100644
> --- a/drivers/scsi/stex.c
> +++ b/drivers/scsi/stex.c
> @@ -1306,14 +1306,14 @@ static int stex_abort(struct scsi_cmnd *cmd)
>  
>  static void stex_hard_reset(struct st_hba *hba)
>  {
> +	u32 config[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
>  	struct pci_bus *bus;
>  	int i;
>  	u16 pci_cmd;
>  	u8 pci_bctl;
>  
> -	for (i = 0; i < 16; i++)
> -		pci_read_config_dword(hba->pdev, i * 4,
> -			&hba->pdev->saved_config_space[i]);
> +	for (i = 0; i < ARRAY_SIZE(config); i++)
> +		pci_read_config_dword(hba->pdev, i * 4, &config[i]);
>  
>  	/* Reset secondary bus. Our controller(MU/ATU) is the only device on
>  	   secondary bus. Consult Intel 80331/3 developer's manual for detail */
> @@ -1338,9 +1338,8 @@ static void stex_hard_reset(struct st_hba *hba)
>  	}
>  
>  	ssleep(5);
> -	for (i = 0; i < 16; i++)
> -		pci_write_config_dword(hba->pdev, i * 4,
> -			hba->pdev->saved_config_space[i]);
> +	for (i = 0; i < ARRAY_SIZE(config); i++)
> +		pci_write_config_dword(hba->pdev, i * 4, config[i]);
>  }
>  
>  static int stex_yos_reset(struct st_hba *hba)

Reviewed-by: Vipin Sharma <vipinsh@google.com>

