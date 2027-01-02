Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798849042;
	b=TptBhkvgeF/1w9E9eRNT7xLrK8E6YhSKnas88jq3zAOkt+E6hseduPufXiud7xAcWJr0
	 tqSvovP1HGoaLlGGqgc0Zj72tYQ+qFNGXiily18zrLs1Mm0cO5RgS1BJAnYYO+hplKuPD
	 rfa0x0lojjOMIPSuDbfJoyNl4GbGRNEoB3biHywNaqUeLqUXVYDEpUuRr82md2255R0ni
	 ldUjxxuKdFeGUnrnqh3bh86Q9W3Le1YbV4RTT/KUaf4fhQHSIzwtVPVwLzkE1NIfVhvQj
	 TUcEn6QEOdtPMJMKkD/+ObMpKm2E9L46HQ48Atsomxmcv380P3URfErlqvXCTirK9eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798849042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=GSLcKFV2YwgckCF0bR0nJthKbD9/WW07DqVqfObmftU=;
	b=OFTNeiNBwdrqH6MUsV1QxEc/I23wFBQraNkv5+bH+lv/2kE45wrHwh41oxJrXFHyms/2
	 qwLThKdwKafM0x7rhxgiSh4ZNezTcZKpDmSba8N3DXY/yDCoSgeEkC+UWFiIQAY7ekKKL
	 7vbhAH12MmcOFfkpE6ChRw0vmWc/qlCHitOPoCfB9uTMojN2emMHjPk0G5oHL0iSTPngO
	 na/HIOJ8GMtTkYF/+/VMuzOKBuZcyhG439sYGFIducFkNA2Gr+kf4Tp8ug6Kjk6Q0VNPw
	 1D2C9nytpqBRiSyiug2E2X1caTNfFT0mHTSMkSH2ZMO2aETbI7dgxPaida/G8XrxhXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Du7PqJ+d;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06200606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 00:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06200606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Du7PqJ+d
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f16f23042fso2590164f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 16:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798849040; x=1799453840; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GSLcKFV2YwgckCF0bR0nJthKbD9/WW07DqVqfObmftU=;
        b=Du7PqJ+d7o+MyrPk42T8EwiIBMe0eYNqGCCh1vMcSKbj6uaWhSaVpUuiFfUp6oBvXY
         r2O3iLZnZ2hO4C+VWtNOeaSczCedOhIOa5BtWoPOUMZp0NCYjVSKsldyfT6N+E3KOMcD
         URevDnwHjWOAZT71jM4VhwV8S2Ftt1tTCSyiMYcLuewIAJUF+jHR24oz5JXlwZjIzNzc
         QBvtnDHorz6vX6nJ2GGPaGkAUNeAin9DbopZBc2Lsk2z10vCKUqiy4xycqsdOZFAVtbf
         p3YXK8cmn9BBjBZu7fRDaCiC29nfuIklX0U7QIPgM2PnYR1sMZOYDLvTN1wwUChg+rWc
         7LgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798849040; x=1799453840;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GSLcKFV2YwgckCF0bR0nJthKbD9/WW07DqVqfObmftU=;
        b=PtvU6fZ134qa2kTd55NB9ot8IW0MSSm3SLEWXm1c1R7Q1PIXPyd+RoqTYjH8okJXgt
         VBkmDUBphPKuEl0M5oEJ61mWvhdXi43ujmP7F6eZvnfx0G9zoomXsAkQgjEi3bJs1/lk
         vAwTUhnwSJ5PBIsAXl0j+SKksVsfBaVUiTAfbmcg7+gT6dojAr418tIUudce1qwtS87a
         oCKl7yyQrNYOD24QdyWiRfLx3arLT9mTrExt3lTsMncHfyl7BW8b8epwQc8SjYuSJPQa
         xYHpBfHXQ8SLWlNrUyBS9f7eVYMKCEIkIxNb5A6KrvxxUeV8aq5hxZkOR5VrwE8ag6ta
         eSvw==
X-Forwarded-Encrypted: i=1; AL+hErGNk1W/YyDW8Z2hgtbpjUbPx+2kpLiPqcsBRE89hTy/wzsar8B6+XVhF8S3kvnrnOtthe++gGEX5uA5skE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdaU/DJlpJQSmdf2ykgvVvDihJnhhtfqn/z+KtYteNoCIBbiDU
	nLiA0aHZFo9YlvRClP0LjfYjzu2hXYJe2MWCsYs0nVOjjaa44Ma/pK32tI8Q94M6
X-Gm-Gg: AZFdTZcpQsjPip18vcMUOFG04tbBxag+6ZHJMaYm4MYBN3lD60uY4wrG9wMtWChFud5
	qDOI/98BDNJ4PcV95JG9PV5yF7/mOvWj09ekD3ZtoMt6tsRLz5Y8nPKgZIL4OurBSdTgosZTrgy
	000T+9vnpkSD6tL1n3U5cjN3EHkrCcwVHHO+nP2FFt/M/NgRXX42oDteAqG/fcU2HYoex87Awxu
	4nOJRLECAH5qa8imnvDinu6LCiW9Hn3H6h0kqNAh/ikBT0DSy3bO1XckqGF7CV9eyJlS3ELfIxM
	vbZ//6Hw7q30L9ul+jJ/iCythMBB2GFyrpIWOut4FtNK7DzSLW2aJFeEMn2PndNyFm58W2uf8Wt
	wjUuECMR6HbjXWZRHpvxpoboL/wVy2oakXUYLWp3DpDteqkIS+n1AdvKcgu84fV2FGuOIix5+Zm
	zSGyMcTAUFuUSgwhxbipXKOZqFNzTJTd7PRpHG+cTVeJjQPluUfB+RIy6Bf2MpHUu7emXxleBaU
	ktVyF2vBkDD0d5nacxtFoSynBEbstTQMR46ZJEuAf7q4TICXplIaelc8Ns3jSWvvLrqPy52r/1s
	eE+Jw3o8p5dkQDVdN5MqJzLYlPNDOgkzKU0ve+yTjxuPZha3U6OYoQLBqXUlkk0z2nqxnT1gi4/
	4jKomL0ltdEWwnuTkByofn9T3Nvkjphs=
X-Received: by 2002:a05:6000:2504:b0:4f1:5356:d8ed with SMTP id ffacd0b85a97d-4f15356d9c3mr39874122f8f.45.1798849040226;
        Fri, 01 Jan 2027 16:17:20 -0800 (PST)
Received: from ?IPv6:2a0c:5a87:340b:a900:5d75:ba7d:6381:f5b5? ([2a0c:5a87:340b:a900:5d75:ba7d:6381:f5b5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm47534868f8f.14.2027.01.01.16.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:17:18 -0800 (PST)
Message-ID: <f7f11ba52225fc0cae822c80510459bd5ece6417.camel@gmail.com>
Subject: Re: [PATCH] drm/amdgpu: subtract the VCE1 firmware signature size
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: l1za0.sec@gmail.com, alexander.deucher@amd.com
Cc: christian.koenig@amd.com, airlied@gmail.com, simona@ffwll.ch, 
	pierre-eric.pelloux-prayer@amd.com, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Yihe Zhang
	 <l1zao@zju.edu.cn>, stable@vger.kernel.org
Date: Sat, 02 Jan 2027 01:17:16 +0100
In-Reply-To: <20261230130508.4137844-1-l1za0.sec@gmail.com>
References: <20261230130508.4137844-1-l1za0.sec@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-30 at 21:05 +0800, l1za0.sec@gmail.com wrote:
> vce_v1_0_load_fw() copies the microcode payload with
>=20
> 	ucode_size =3D hdr->ucode_size_bytes - sizeof(struct
> vce_v1_0_fw_signature *);
>=20
> which subtracts the size of a pointer instead of the size of the
> signature object. On 64-bit that makes the copy 324 bytes longer than
> the microcode payload, so it reads past the end of the firmware
> buffer.
>=20
> Subtract sizeof(*sign), decode the little-endian length, and reject
> lengths shorter than the signature before subtracting.
>=20
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 3e5a1d5bb2ff ("drm/amdgpu/vce1: Fix VCE 1 firmware size and
> offsets")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
> Testing:
> Validated on Linux 7.4.0-rc7 at commit
> 9e74372f2d5d53703018ea93805f0f3315399193 in a QEMU TCG x86_64 guest
> (-machine q35, 512 MiB, one vCPU, no disk or network device) with
> CONFIG_DRM_AMDGPU=3Dy and CONFIG_DRM_AMDGPU_SI=3Dy.
>=20
> The guest has no AMD GPU, and the VCE1 path is normally reached
> during
> amdgpu probe on Southern Islands hardware. A restricted test-only
> harness
> therefore fabricates the minimum amdgpu_device/vce state, resolves
> the
> unmodified static vce_v1_0_load_fw() through a temporary kprobe on
> its
> symbol, and calls it directly. It does not exercise a real PCI probe
> or
> a VCE engine; this is a software-harness test of the firmware-size
> arithmetic in the target function, not a test on AMD hardware.
>=20
> The synthetic firmware is a 12288-byte vmalloc buffer placed so that
> its
> end is at a page boundary. It has a 4096-byte header area, a
> ucode_size_bytes value of 8192, and a 332-byte signature at offset
> 4096.
> CHIP_TAHITI is selected and the signature table contains one matching
> entry.
>=20
> Before the patch, ucode_size is 8192 - 8 =3D 8184, while the source
> &sign[1] starts at offset 4428. The copy therefore reaches the
> unmapped
> guard page at offset 12288 and causes a native page fault Oops in
> memcpy_toio (RIP: memcpy_toio+0x35/0x50) called from
> vce_v1_0_load_fw+0x10f/0x150. The fault address equals the end of the
> vmalloc buffer, the source pointer RSI equals that address, and RDX
> is
> 0x1ff8 (8184). In five fresh boots this happened 5/5 times.
>=20
> With this patch applied, the same frozen initramfs, firmware buffer
> and
> call path return 0 and set keyselect to the signature value in ten
> fresh
> boots, with no page fault, Oops or panic (0/10). Summary: before 5/5
> page faults; after 0/10.
>=20
> On this x86_64 configuration memcpy_toio() uses string instructions,
> so
> KASAN does not instrument this source read. The observed symptom is
> the
> native guard-page page fault, not a KASAN report. The buffer is
> aligned
> at a page boundary to make the overread observable; a firmware buffer
> not placed there can read into adjacent memory without faulting.

I'm not sure why the huge wall of text for fixing such a trivial typo.
But the fix makes sense, thank you!

Reviewed-by: Timur Krist=C3=B3f <timur.kristof@gmail.com>



>=20
> =C2=A0drivers/gpu/drm/amd/amdgpu/vce_v1_0.c | 7 +++++--
> =C2=A01 file changed, 4 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
> b/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
> --- a/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
> @@ -201,7 +201,10 @@
> =C2=A0
> =C2=A0	hdr =3D (const struct common_firmware_header *)adev->vce.fw-
> >data;
> =C2=A0	ucode_offset =3D le32_to_cpu(hdr->ucode_array_offset_bytes);
> -	ucode_size =3D hdr->ucode_size_bytes - sizeof(struct
> vce_v1_0_fw_signature *);
> +	ucode_size =3D le32_to_cpu(hdr->ucode_size_bytes);
> +	if (ucode_size < sizeof(*sign))
> +		return -EINVAL;
> +	ucode_size -=3D sizeof(*sign);
> =C2=A0	cpu_addr =3D adev->vce.cpu_addr;
> =C2=A0
> =C2=A0	sign =3D (void *)adev->vce.fw->data + ucode_offset;
>=20
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
