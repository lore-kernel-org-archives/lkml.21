Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187476;
	b=HwiblWPdRfg7LrmFDKa4+ZAJ5eXQn/ecTllEMACjhwKRRAk5+zSCw6PqSYhaTSkhaelI
	 l1dcpk8PTIhj8533k2Dbadt2k+zmKMB0Nn/PnByFeRIuGZlyntgwOOU8/AKsbOZjrcUJf
	 WSVXa/+C9XbqzhTYzz9RXmmrvkL5CI2SvoB4wAUyqVdcwiubufn8ilZehXDAIlDcwWE3l
	 /93SHmwlb49jlLmVttIOaP5FRyoKMayQAY5IHzPwHC0BfpsMNifF0k5+bkLzGpgUl5PO3
	 UUI0NS4AgVpUYptWZnKILEKRnZrTNqxlMxjrZDi+UAihyfF562IzXB2J0vqSpSNgDKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0fIPM1EuVq+yzvtD7P1DidcWFXDO2norsS2WtcaQJUo=;
	b=zg+v+W+HazaXhDanYwXJKVZPQw4w8CUpcwwT4AqgXs1XGwa6dIlEHJi2sx9EKSK3mQye
	 D8VOGlBguS2X8ljhDwvR5qX5oBsquz7nwkSg619BzpyIQhw4r79/BDtTTQW5uI4BPpZjh
	 DuZbSjmtQnfDphobMvvyHBySeGTt0aYGcf0k5dDFeAHtWSoUmyrEGgSsPTKS/yeXVuujP
	 I5Pb2dRBEiCiduHmvQjG28Y8j3nS2JAyl7VFlKkjjL/MV7DPpAmX1flwXjazE+1orPePI
	 KZvuY+Ti3CxHp5vvMFeGU5yMVWpr0PrCqwZUSutUe2ozhxCfAOMOgunaPSW1izqF23Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+w09Ku7;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ADC9606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ADC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+w09Ku7
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc36c77d2cso7569055e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797187474; x=1797792274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0fIPM1EuVq+yzvtD7P1DidcWFXDO2norsS2WtcaQJUo=;
        b=m+w09Ku7HMySdgvUl8ATfvqIcd5DLLGzEswN11Rwa3H+3fS9lrat660mdXTHlUXo+Y
         CmtBiW3YOZnL3mT4btwT38Bt4Xv57ULfRCkrnT0EzOEpcj0Zau+/vuejatzgF36oDMdr
         jjskmJ7jeahIV3h9oBKUPCRM8741OsgJNj8j6SWLY3O0LkEXw2QSC9AP24RYPwRpngq5
         C7tLOJZuNp2c+O6wO4u3wPIrmBZQ1/B7o3Y4yPI7JXe1sj86DjThPDMtjPdCBpinGPAC
         UP2Uyeu3iH+87wN2v/1zKxnq9fGZUP5HTFXLDV2H3TbYl/zMCreR9bJ46jwj5q61AG+y
         qdVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797187474; x=1797792274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0fIPM1EuVq+yzvtD7P1DidcWFXDO2norsS2WtcaQJUo=;
        b=Ls/bvzyHY2MdDEqkiqOvMT8sUV1D4/iuKPjNTckp0ZqDWWe9cY+uVnXBJPrDSQNTSm
         Wc7aHk+XSZ8rvSlYfkveC/Q1Y7D4AIj/Q61M1lYcHv2cDFfzhVxlqz7kZdTAEO0Ih7HV
         4z2gnIgNxGgwglo8LwMzkg1WHKiSP1cUyOlM8HOZIV29fHpGOKFwQtDe/afwVR7l7QYo
         Oi9Ryqo6c7mqD0+CO1Cz7/o0xcPpZzjKCIlQ0kaS7uSZ4iEl+UyLcIXcGkWKL00cregJ
         +UfLT9fGD2RIFHL/gGSm7jTridxUVBhUaNyysPMu56x5BWCXhWKvKEgPdJNYM0v95Vu7
         szJg==
X-Forwarded-Encrypted: i=1; AL+hErHrfEPYFLSSqmCGcCc1mEG74MwJjSKbhccqZDYH9FIB3ecSen8hfRD6aMyBU3It3OsJrDnKbYF35AVgNt0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9u4pL2evTM7kD9Mu7JKxfLb566wHMYKquloqVmR3krO/8lZoYx
	lHRKV7AuQXDcYPhzkcPwY2/10O5ZDE2vf95ff1u7720rOP2pDWJgJXZn5Eq0HBxAW3A=
X-Gm-Gg: AZFdTZeSE+MVuEaAQqhggKdgPty6Ew7/wJsw9LaucLJ1Z8fyvMW7hyh58rlEwK6Y86n
	uCzAViX2sqspyBFhbCpCW4pBQXJWHT/voLnaAkXbs5WutcKBdzA9xFBIC/SqC6L8TXJVMMcNxJW
	iYtXl18MVgGqzaGLGjZ6n9xCHjowzdXtnZSe3BVwljfid/N0b7KlT5MfQyBG9vtZAD0A2ogU2pb
	ZlqXsbyebXhaGBMX208CfOyOy3WsnpSwpmY7DkKp7DoKzlbUylEgQaBkWBV9RCASRuZ20fTE5Y2
	eoPWxsns0MvoSYi+kgGz8ERhliufa96j+3WPxILePS3bZPNncHNPzxHP9DTaHja+i2bmlb7AsdC
	C69NKVs/XAlYCmPpmOspO0ApTDimLXOhiSOsFE2iVj7ryrfVonG8TVzljgUO5Jm37mR+wlEitqs
	puiX+lbstNt+FFt/aAePsjpP2JTQn2ybNn1gR97RRiZHGuTNCNP8dq/wg7bP+sbXUrpBm/K82AE
	Wj3jLcnWeayRNVum7Q/yr2kCqWzYroxkePAHtfw9hBhTeEfonWHuFRVaH/yimDu0hA0io1FQxX+
	AZlQc+NgT5dPFFCQZCNrBTDUcNUt5e8JCR/W0/l2potBDSPrLZ69YtqqsY5ipL4SpzoL079pj+g
	F+/5ld0lop4+g/kRlLkTRB1p9aJD/b2X9bppTq/BArbUO1FcOTsf7yJp4F3UUiiYShsEoNukqcG
	fthJ92q66uDidt
X-Received: by 2002:a05:600c:8b12:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bc34d2cca6mr87236975e9.12.1797187474352;
        Sun, 13 Dec 2026 10:44:34 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd7ee59b77sm50742905e9.11.2026.12.13.10.44.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:44:33 -0800 (PST)
From: Oguzhan Kaynak <kaynak.oguzhan0@gmail.com>
To: Mikhail Dmitrichenko <mdmitrichenko@astralinux.ru>
Cc: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Koichiro Den <den@valinux.co.jp>,
	Leon Romanovsky <leonro@nvidia.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: Re: [PATCH 5.10/5.15 0/3] Backport NTB DMA release fix
Date: Sun, 13 Dec 2026 21:44:02 +0300
Message-Id: <20261213184402.254384-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261105122035.2021-1-mdmitrichenko@astralinux.ru>
References: <20261105122035.2021-1-mdmitrichenko@astralinux.ru>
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

On Thu, Nov 05, 2026 at 03:20:30PM +0300, Mikhail Dmitrichenko wrote:
> The fix is needed in 5.10.y and 5.15.y. Include two prerequisites so the
> upstream fix applies without changes.
[...]
> All three commits apply cleanly to v5.10.273 and v5.15.224.
> Build-tested only.

I ran the series on v5.10.276 and v5.15.227 (it applies cleanly there
too). The setup is two x86_64 KVM guests joined by an emulated NTB
device (an out-of-tree QEMU model and driver, ntb_hw_qntb), with KASAN,
DEBUG_VM, DMA_API_DEBUG and DMA_CMA enabled.

To reach the doubled-and-aligned allocation path, the kernels use
CONFIG_CMA_ALIGNMENT=4 (lowered from the default 8, so CMA only
guarantees 64 KiB alignment). The device's second window is 1 MiB with
a 1 MiB translation alignment, so when the 1 MiB buffer is not 1 MiB
aligned, ntb_set_mw() frees it, allocates 2 MiB and aligns inside it.
Each round loads ntb_transport + ntb_netdev on both guests, waits for
carrier and a ping, and unloads, which frees the buffers.

Without the series, both kernels fail on the first free (5.15.227
shown):

  DMA-API: ntb_hw_qntb 0000:00:04.0: device driver tries to free DMA memory it has not allocated [device address=0x000000007bd00000] [size=2097152 bytes]
  WARNING: CPU: 2 PID: 197 at kernel/dma/debug.c:976 check_unmap+0xe13/0x2420
  ...
  page dumped because: VM_BUG_ON_PAGE(page_ref_count(page) == 0)
  kernel BUG at include/linux/mm.h:758!

with __free_pages() <- free_contig_range() <- cma_release() <-
dma_free_contiguous() <- ntb_free_mw(). 5.10.276 shows the same DMA-API
report and VM_BUG_ON_PAGE (mm.h:718). Every guest that unloaded hit it
(5 of 5, over 4 boots).

With the series, every round took the 2 MiB path and freed it with no
DMA-API warning and no page state report, and the CMA usage went back
to its starting value after every unload:

  5.15.227: 20 rounds over 5 boots
  5.10.276: 21 rounds over 15 boots

The emulated driver implements .get_dma_dev (returning &pdev->dev), so
I also ran it with that op removed, which is what the in-tree drivers
on these branches do (ntb_get_dma_dev() falls back to ntb->dev.parent):
13 rounds on 5.15.227 and 10 on 5.10.276, with the same result.

The boots end early because these branches still have pre-existing
ntb_transport teardown races that the series does not touch: mostly a
KASAN use-after-free when the link cleanup work runs after the module
removal freed the context (one of them lands in ntb_free_mw(), on the
unchanged mw->virt_addr check), once a TX completion reading the freed
window. The unpatched kernels crash at the first free before reaching
them.

Tested-by: Oguzhan Kaynak <kaynak.oguzhan0@gmail.com>
