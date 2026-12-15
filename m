Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797368952;
	b=f+gbScjF4AJrKPXuUIe0Q/xVKW6Bb78uZpbUf2INW0Ow0dR9iD44Upea1QmmTrmuI7aE
	 UM8zWP1JRgbiSLhTMhM7UWPdG4HrAYqjNPaHxDVYux6rfxZXAzwf+CDVYleJDloDsYzmu
	 28EDIER9P80wWXgB+9dD9irRLSzO4Mb4ieUnz3zQOdk1fLu+Doj6OHJ8EwxQlk1nxt0K9
	 6onV8mcTSF46+C3muhqDBVk/EJd9qCGFdpARuzGHOO7A/ZyO1oMP2+eGb2lEEdOWs4t37
	 P5mp8OgdqqGrdbIdWdpfAngLY6yCo9qMouQmqcEIZ943BIALNhP8pF34NTKnaLx3Xxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4qfEsvmUYCgimFWuPGfx5kC4EV4JmepOl9oCynlWE68=;
	b=Jan1kwlURgFX/dN4EEgFGUV8H37dzJoxfjiAt2WFeSSX2bkJpLpLVHKqM6fMytr1ZS3Y
	 Zh8ooy6G0poTLc1S+gLsV8n8cNjWrgEvcEBpMk1UMH/tcRKeVj62BVl0fsi3vVtIZ5Lct
	 mLrkJxoZz3zByVKGseVjz2kUvVIDC3tg5gwjQphseFUT0UwByR4HjA4Dyhm+H8tyADBlg
	 ZzwpGza5LHGNKYsnb6O+kGwx6d7d7ry9P5n6LIGhsgwAK8S91VbfHbUfJpQTK2vTLuc+r
	 dxWtQWa42RAiBFhSp3xtEJFgnugWr+lM/3kEEph/LWx2drAX0HpGQca0Ec9EMRtfm+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhMbUfHx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F11606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhMbUfHx
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4e5c8b3facaso263360b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:09:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797368951; cv=none;
        d=google.com; s=arc-20260327;
        b=DAswFo32CJrwESX4VePMMRhPT1VEoHXUiMmLmd/ay3uPPesUd+TcjqlkAcY7YSCS9F
         DyokOYsz2YYXHUyf8xYQxFyipehqy/ctLvkAcH1SHEa2sxSsMIg2iCQrBF+eTisc2ywz
         Am4GplzW0OGnT3mYVSjGCKi9htWvA7vevs17BfGKsIzPm4lpEQ0CPaWbO33eyjybnnKV
         C6xNAlqvW5z9BMM5JevDH1xqH7lFnz4OTgsgDVMxIE2y4YyI6Was0/D8WowLCDW6cdA4
         vIq1Ra7Nlbqvmdd6cA0wrcAIsYTthAoKn1twq9GDrRewOkGB2DaNfHb3zQqcv4NPR4wc
         5s3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4qfEsvmUYCgimFWuPGfx5kC4EV4JmepOl9oCynlWE68=;
        fh=VrQaQRZHFTlxpAxP8LaXRrstnO40NoYLHe6WLNYYk4w=;
        b=Hl1JpgLJmG+u+hDos0zL73p/43/TR1P8PhX/2srDVMFX9xXFw+g1PSfIfLGt/G1uqW
         LXARdk79Z9sYM0oXX5p1DCA9efZ1Q7lMlL2yQ4PPOD2pgnQKXI4F40xe0jI8XP6gVP6R
         Y3c2sTSbbWWRhMNlhgErVxHqly4ZueS2rXGXEQgvKEKQB1YuUBy3Jw+ceeZanI5nwrzG
         cnufL5lz3NDWlln+aWjSHD2noeMPx4vZOPea7MeNTy5+RL/ehobC+S7JQwn6I4mYG4Ma
         NRNwz3C77Wx+Tgi3Xfg5AzKmpJf6Kjn/46j57SL6dMJFQsI4FbKTm37umpw6Z30uKwEH
         zOcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797368951; x=1797973751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4qfEsvmUYCgimFWuPGfx5kC4EV4JmepOl9oCynlWE68=;
        b=hhMbUfHxs2+/vEyqWaIZ9EXYMwvxnhF6tSCLKhFBaHiWEfcxLFOimZAx3kSdx1XhWV
         mSYdKxpJdnGZI3rvm1cZpo5ArZITaU73t2+wirOQzbQwiV54NELSOJrOxFsQJsLOdMYG
         EhBLd781QNh5sOjKcjEWifiYMWAAxcu8yrA37z+5IkqYvxiZWWsZevBmrS3gS0q02n2b
         9ru7yMerTHVk7vUkww+B+UMnW4J3+fpADOMrCsppZHqdzCG+3wtPHHRDGiP9J9cYQi3N
         COZxYhSSHPMt0zjRZ3pEccnhurHgY4eoExJfJxCQmZc0jzy8rqlpzHWhdO8CGq5I6Vq0
         Dkgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368951; x=1797973751;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4qfEsvmUYCgimFWuPGfx5kC4EV4JmepOl9oCynlWE68=;
        b=Tbbpe8e8fJIAl3wZ8kfAmXC6FfTw6Iqn5t8npoj6wDYpk+5TLrNxhab8DfATxiJITn
         gHdOWYW9mu7dXcwqgKSPcrKeR85Sh7851RHeRBHTZTOqu5PXgkg0MzDAmZ5VCKC9VqaY
         Q3rFkzgVtMUKjbRx0C+sTv4A7a+zf4TVPsMH65ablTkdlphgZti8kQ+7acRsYGvbt3e5
         1zKPDpe2qRbQUmzSGaRR5nfXiz+fIyubi3y3ctJ9bQ/c3F4hKEFGEf8XJX+FE0zKJpmt
         GWJc3onOgQaYsbuQ+kSknCJkO/dTvw11GeGS4nO2Qrmnu06YmR2hoRqNmRnlUQDbCR12
         NYvg==
X-Forwarded-Encrypted: i=1; AL+hErG4gBxoZx6ZzSOxvzZ4XR5acMW3YSmT3wvG5mNwhRgyrY8TE6TVafrAjoTNoYElAukozvQqH9VDSt9OmWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFw8xWWook5McxjBrobUtd5gFrCSl2Ru+9U7A5YduO34n0QSSK
	OJiNw6idYETNIuKzgFGm6jYaoM6Br6dSHhujnjcTL42s1Cc/9UE+Mo1/tAO1ixpQ0TXfam12wHG
	iduuaka7REfVPxV2HPcw4y52E2ofEHus=
X-Gm-Gg: AZFdTZfeUdh09JnL1ERoi2NtEnJZtRfuQee360G80ZA4DohxnyXMzTZ852/KHvfMTej
	muqHy45jlDjoz4RUhZo8nWOPoOiu10WZSyFsg49wXsjIX6vPfOM8woC1rx1AJY55MxRGk/+6/NJ
	WhFbQeHzICJNdgSyEhNfp/ILKQyQJ5U8xDRxAJqhqSg+MftXnuNzNmZrOqGuN/+IA0H4U2OpSfH
	SWysalq+cq8hKejG5fwQvdhlXkLpq6luVI1vSWFp0+764ZIHUzCy8kZJDKXGtGY9lhVrCWBW/ie
	2kp9Ji1hHmwTvR6dK74Ra5xbsfqciR7hqJ/OGzN5WjcKXQhQTZkYNUQ5dV9KSKEsMUmS/IZM1om
	pt8BGwff2JJWA2uqtr35BpnSmXzqUV73Gs302tNwZpA5u+Q/nkXmyiNHwV5YKD5jzLn02FnVn2i
	MdBxk3rR35cjgJYZINYDGd6+9rvt/Orqjh8NCOVT2R9PDzmTQUw0t9dzJ7q4g=
X-Received: by 2002:a05:6808:871c:b0:57e:b862:3856 with SMTP id
 5614622812f47-581e56aa82emr1141543b6e.3.1797368951139; Tue, 15 Dec 2026
 13:09:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-amdgpu-gart-unmap-v3-1-91da7fd2c7a0@gmail.com>
In-Reply-To: <20261215-amdgpu-gart-unmap-v3-1-91da7fd2c7a0@gmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 15 Dec 2026 16:08:59 -0500
X-Gm-Features: Aa3M54qbVGvNcI47whDoliesXThpLYEHw88Sd-MaGbPq6xbrwj2m80D2utJMCgw
Message-ID: <CADnq5_OezoxugkhANnxtr+Hnx0ytcvZOhA9qyLwp4CmUNgB0Vg@mail.gmail.com>
Subject: Re: [PATCH v3] drm/amdgpu: unmap GART dma pages before free
To: shyckless@gmail.com
Cc: alexander.deucher@amd.com, christian.koenig@amd.com, airlied@gmail.com, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	michail.tatas@gmail.com, simona@ffwll.ch, amd-gfx@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed and applied.  Thanks!

On Tue, Dec 15, 2026 at 10:23=E2=80=AFAM Suyuan Wang via B4 Relay
<devnull+shyckless.gmail.com@kernel.org> wrote:
>
> From: Michail Tatas <michail.tatas@gmail.com>
>
> amdgpu_gart_table_ram_alloc() maps the GART dma pages
> and neither the error path nor amdgpu_gart_table_ram_free()
> unmaps those pages before freeing them, which could leave
> the device writing to freed memory.
>
> Fix by unmapping the GART dma pages before freeing them.
>
> Fixes: c9a502e981a9 ("drm/amdgpu: Allocate GART table in RAM for AMD APU"=
)
> Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
> [Suyuan Wang: rebased, added the Fixes tag]
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> v2 was sent on 24 September and has had no reply. I am resending it
> rebased on the GART fix below, with a Fixes tag. Michail is still the
> author.
>
> This applies on top of "drm/amdgpu: Unreserve the GART BO before
> freeing it on bind failure", which Alex has applied. That patch changes
> the code just before the error labels here.
>
> Changes in v3:
> - Rebase on next-20261211 plus the patch above.
> - Add a Fixes tag.
>
> Changes in v2:
> - Fixed a null dereference possibility based on review
>   from sashiko
>
> v2: https://lore.kernel.org/all/arVDZbkfZbzfvKO4@michalis-linux/
> v1: https://lore.kernel.org/all/arKhDFCSoPDNYaxX@michalis-linux/
>
> Compile tested on x86_64 (W=3D1). This code is only used when the GART
> table is in system memory (gmc_v9_0 with real_vram_size =3D=3D 0), and I
> don't have such a system.
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_gart.c
> index c4c21dbbbdbf..116c646b86a8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
> @@ -209,6 +209,8 @@ int amdgpu_gart_table_ram_alloc(struct amdgpu_device =
*adev)
>  error_resv:
>         amdgpu_bo_unreserve(bo);
>  error:
> +       dma_unmap_page(&adev->pdev->dev, dma_addr, adev->gart.table_size,
> +                      DMA_BIDIRECTIONAL);
>         amdgpu_bo_unref(&bo);
>         if (sg) {
>                 sg_free_table(sg);
> @@ -240,6 +242,8 @@ void amdgpu_gart_table_ram_free(struct amdgpu_device =
*adev)
>                 amdgpu_bo_unreserve(adev->gart.bo);
>         }
>         amdgpu_bo_unref(&adev->gart.bo);
> +       dma_unmap_page(&adev->pdev->dev, sg_dma_address(sg->sgl), adev->g=
art.table_size,
> +                      DMA_BIDIRECTIONAL);
>         sg_free_table(sg);
>         kfree(sg);
>         p =3D virt_to_page(adev->gart.ptr);
>
>
>
>
