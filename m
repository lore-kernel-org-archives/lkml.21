Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577044;
	b=ddMgCsyjUjTpGgjWYF7mjyqQ+WTlxGIlfYNvUbxxIuvlgusl8w/JtyN3+68+RyGq8MUW
	 e1ClHn6HOTeGYNLHo+F423cxwX0b5iGRG6rKL1I0MBFKNhA8OV+5WUxQtXV+5AQbjy7e3
	 BBqBPux5s63NP08pDmcXRRP4/QTIUfV/X6PP3rM+cxJpMl1zuQr55+CfLwbBOFrPjdAs3
	 0RewCbaWzOmlxRPzM1dQyLDz4LvQ1jf6ZfQGUM4nga7i/CO6P94CkYJxlmu3YAlb74pAi
	 SuFyOVrtxcLIusWyrl5MC1zwcTY5sNQcZ3viiiC7bLqGm+7r0s+xnTLw5sX+mZ5f4NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577044;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=E9aMibFwjCa9dR5f48pjb6BIfIFrW/sLIFyu3ahk1EI=;
	b=ftd9vuRVc7N0apuuSv0caXHY7gdHYZeQWSDIW4567zY8tXy3aa78iIHtufLV0DhrjK0e
	 css3iR6UlwrxPxq4uXqgz8wzEKKxYD4UBL5oMTG8tB/0ZMIseksqNospSBThzJOjOw0j2
	 ZK/2/63a7r1UErEFuLvxLKKyJ8WXa5k+cWwkx7GwKl+sq1MK7wkRkZdxiPF3iwu8zU2eY
	 biA0G7caN3u1oEcZqZJn+v36XMhLU7O7zQVB/EWqkuW3MB2fBhnhaTfSMi0+qipbxRjFZ
	 ImSW8WhKcDjVOGNX7xgNHZDIm3FfuCCdes79qo63seFXXiaPRGuI/ek0SnKkImKpskg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2B2606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E2B2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5ee36376a0dso1493054e0c.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:10:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577043; x=1797181843;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E9aMibFwjCa9dR5f48pjb6BIfIFrW/sLIFyu3ahk1EI=;
        b=I0yW0WWsX8pzhhsBXGOC9NXI+BAJ4dxJdmtGMbXE2B8tfgjvP6OVJQlJiccEq0WrC7
         ftsIPQ6ZSF0+mPvOtVEDcT4Ug+irrVY9/LG230H+wEkGraHi0XJlaPMaYaD4iX7HH6L7
         dg3+7Bdxfu/aPX8OJksIzbSxRsNkxoN3dWXgbF8VYpexV1PdqeeGlK3oidckFkf8Ponn
         pi4fDJJMWSmCtsxIljbp7FKmZibh67QoVd/BmXkzqTvNT/q64U4c8xWBa26VO9T/3aa8
         cIBSNDwnc2bQd8T0GgW7xJH/dGwRUPoYq0VpA1Y4EJ5zjZG4MGhwDUk/KfceVGBNZz9f
         Ot/A==
X-Forwarded-Encrypted: i=1; AL+hErG+PdaU/hHH7QJ4cV76+J+rgFM1bVCeXzAXCdJbQKUeX4I2PFGrNry01ortLhtY+WRdis/dz8N58Pv/NEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6y4MXmJmxlq1Or7djDz8EUvgmDkzGNXR+ztXJgzCCoS89+viw
	mWBOtDwbNp3vTycPdBFNPid9IXwmL94MQcbhIQ9D1bpgVT4xJnWK9uC6JvFr41oH
X-Gm-Gg: AZFdTZdqyF2TU27GVPnDoQWccOtvOQOMIT5ZrU8ltWfHFhf5rcqPJqAmdfPPbpwheyC
	bcz5A32+SuaLMviZSDqJmlq9YvgP8yhzMwx8ISB3BrZnTDawWEJiABWPhwrpiOoXZEhon8H9XJT
	RF2O0RzCCRd5yRt4hoHlA0qdfs0jUlc7rT62U0dVctAPqteDuVEUdUh8nuWyXa2x1Mhj6c/rvMf
	j0AWkiSSURbRbKn4u4nj3yYmdHWfNMBrhjs+lBdHCM+IZUGXlrAMRsI0KvyOtdG73rznNYanLcd
	xMvCYm8XZ3VIH/+L/H/J6cUY8SAdOXAPAfdeltV8YWtUYHka2efxJQ0XFTbk7yECVcfG33EgFnq
	QPP9begevKHKBNp4IunX4pR50HIL1Waog9lTHI/qzCZqpwiW1TNFTaSyWRphCBAvmZy7Lw7Bsz0
	KaKymEjS/0ioEIuvAp4YD5ArjTKv6q6OOokrnoE7rGnzfwH+KxXerBaYtz1hDkLC2u4R1cTrX0J
	2dXojYC2p7Vu/egDNNryFDQsPGyipdbLWt4Kr14kFf8834bG+9uq1IAQib22ofQbIxoVyAs7Gd+
	Kya0KlvL/ARbHD+FWHpUoWFyHVudnfcyEjsWTEXCrjvsQ2qkHgmyrXKKEW2YHRQzD4/DrtPnlp+
	uxhdsvTWtzNR5tzQ=
X-Received: by 2002:a05:6122:390f:b0:5e6:82ca:c551 with SMTP id 71dfb90a1353d-5f01d110f31mr7370553e0c.22.1796577043412;
        Sun, 06 Dec 2026 09:10:43 -0800 (PST)
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com. [209.85.221.182])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f03b0c3794sm280295e0c.5.2026.12.06.09.10.43
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 09:10:43 -0800 (PST)
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f022572c85so1200408e0c.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:10:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGb75Sl/RF1OUMJsFUy81eW1XcPkdpTiy4RgZpyGhgWqyOuxYcy0fGIIVp4DQ79klOCjH39ahrbmq+Ui2U=@vger.kernel.org
X-Received: by 2002:a05:6122:179c:b0:5ea:c722:b3a with SMTP id
 71dfb90a1353d-5f01cfa71e6mr7880764e0c.7.1796576596615; Sun, 06 Dec 2026
 09:03:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
 <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-2-b672717c7fc9@nvidia.com>
In-Reply-To: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-2-b672717c7fc9@nvidia.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 18:03:04 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXfNx2XwL6MMH_dgE4Eq_8kWMDr305Jyy7SKa=hBiCgSg@mail.gmail.com>
X-Gm-Features: Aa3M54okaRYTOYzVCrKLcRHtLjgZ1WFjwdlwXxYT1fu5-sIdY3J6jFlBUyf-FSA
Message-ID: <CAMuHMdXfNx2XwL6MMH_dgE4Eq_8kWMDr305Jyy7SKa=hBiCgSg@mail.gmail.com>
Subject: Re: [PATCH RFC 02/16] dma-shared-buf: Add struct dma_shared_buf
To: Alistair Popple <apopple@nvidia.com>
Cc: Karol Wachowski <karol.wachowski@linux.intel.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rodrigo Vivi <rodrigo.vivi@intel.com>, Matthew Brost <matthew.brost@intel.com>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Alex Williamson <alex@shazbot.org>, 
	Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, dri-devel@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	intel-xe@lists.freedesktop.org, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
	kvm@vger.kernel.org, iommu@lists.linux.dev, 
	Alexey Kardashevskiy <aik@amd.com>, Mina Almasry <almasrymina@google.com>, 
	Baolu Lu <baolu.lu@linux.intel.com>, chaitanyak@nvidia.com, 
	Dongwon Kim <dongwon.kim@intel.com>, Felix Kuehling <felix.kuehling@amd.com>, jhubbard@nvidia.com, 
	Karl Mehltretter <kmehltretter@gmail.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Xu Yilun <yilun.xu@linux.intel.com>, zhipingz@meta.com
Content-Type: text/plain; charset="UTF-8"

Hi Alistair,

On Tue, 1 Dec 2026 at 08:08, Alistair Popple <apopple@nvidia.com> wrote:
> Currently the sg_table is used by dma-buf exporters to describe the
> range of physical addresses to map to the DMA API. This is then passed
> directly back to importers.
>
> This is problematic for a number of reasons. It exposes exporter side
> information to importers and doesn't have the capability to describe
> memory that isn't backed by struct page which is what MMIO such as PCI
> BAR needs.
>
> Add the dma-shared-buf as a library to handle this. A new type to
> replace the exporter's sg_table, struct dma_shared_buf, is added
> to describe a range of physical regions for mapping by the library.
> dma_shared_buf_map() can then be used to map this for a particular
> device.
>
> The mapping function handles either direct P2P mappings using the PCI
> peer-to-peer core if a p2pdma provider is listed, or system memory
> otherwise. This allows dma-buf exporters to use common logic to
> create mappings instead of open-coding it which is hard to get right,
> especially for P2P cases with complex routing and IOMMU requirements.
>
> This is kept in a file of its own as none of it depends on a DMA-buf and
> it could be a library elsewhere.
>
> Signed-off-by: Alistair Popple <apopple@nvidia.com>

Thanks for your patch!

> +/**
> + * struct dma_addr_list - Memory as a list of ranges of a device's DMA address
> + *                        space
> + * @size: Sum of the range lengths
> + * @nr_ranges: Number of entries in @ranges
> + * @priv: For the owner of the list, which is whoever called
> + *        dma_shared_buf_map() or built the list itself
> + * @state: IOVA state when the list was linked into a single IOVA
> + * @attrs: The DMA attributes the list was mapped with
> + * @bus_addr: True when @ranges are PCI bus addresses, which needed no mapping
> + * @ranges: The DMA addresses covering the memory in order. For a mapped
> + *          dma_shared_buf that is one entry per range of it, or a single
> + *          entry when it was linked into one IOVA.
> + *
> + * Returned by dma_shared_buf_map() and released by dma_shared_buf_unmap(),
> + * which is all @state, @attrs and @bus_addr are for. Anyone the owner hands
> + * the list to reads @size, @nr_ranges and @ranges and nothing else.
> + */
> +struct dma_addr_list {
> +       size_t size;
> +       unsigned int nr_ranges;
> +       void *priv;
> +       struct dma_iova_state state;
> +       unsigned long attrs;
> +       bool bus_addr;
> +       struct dma_addr_range ranges[] __counted_by(nr_ranges);
> +};

Please keep nr_ranges and bus_addr together, to reduce holes.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
