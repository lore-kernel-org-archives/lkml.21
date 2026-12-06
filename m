Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796552533;
	b=ID29sbEwxQKoO01S2LArGVH+3M2b6twdQeIF9aD+EzH1EEdvrXuCmvut8YF4Nncj1SO7
	 mNiNPeVE5ym/H//nGJQixhudIx5/F5gFmS8df0Qg5nxuXNlmLkhveurunV1rjbKIRXSds
	 ibrwf8N0W/LbQie1RvdZxAjK+JAPCDyLNgJZPFxVhCJ8aeYql3XOfSpq9eWYr/d0tnqBZ
	 ObvTK69+B5RacK8RqAUoJu3hrBZU2mJWRO1ePpliRF2kZYMInGNrXM2LAzHEqTMbzaKD7
	 YMpiAYTV96aDhgA+Vyz/f0IrwMk1P/5O2rnPF6w7enfqgAfSyit/1T4+2xdlzEJgEiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VJJbGccmGxceaAmeeNTsU4Z3jtEnzlJMajFlaoHNKCI=;
	b=Xay11VCon0KPRbjK5WO/JacMx6VBp+5uN5lm1E1Xs0KZCEQi11yhQexPqIWatHusQ9ge
	 WwT7mIJGkncvVuK1i++rfgpo05AAL7i2gKrcE0NbCVdnXiQ1WEhy39BGyPaGRpnZLhez1
	 Is7diw3MIVZ/2VqgBN28CnLc9ZnGnFkopVSF8WOw59pjvlbCphPbf+bX/1GjrtJbxANCh
	 aRnl8fUskEVYFi+3/PE9HnZqFsDVnOBzPGVyuZ2im89SXOin1hQAPPritqmKrkYM9jjTv
	 UQMCBMVZbygrJE/oZXjWzcHNxeN6xPNnqVrxcSEgxxLQWF+8rWxYKn8n2UhQZ8Bcczg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=fatecpompeia.edu.br;
	spf=none smtp.mailfrom=fatecpompeia.edu.br;
	dkim=pass header.d=fatecpompeia-edu-br.20260707.gappssmtp.com header.i=@fatecpompeia-edu-br.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JsQWDHJo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613F3606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 613F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=fatecpompeia.edu.br
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=fatecpompeia.edu.br
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fatecpompeia-edu-br.20260707.gappssmtp.com header.i=@fatecpompeia-edu-br.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JsQWDHJo
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db8985419so2419724d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:22:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796552531; cv=none;
        d=google.com; s=arc-20260327;
        b=nw0ePwYhuGuC6rQisCWr5DhuiwG7CgBo7IoLJoPFREeY4Dj+yPmV/AspJCdPe9aOSW
         MME5+ekLCtTbfQ+8S/pbDYYdD5l5EXCezWwafz9feNL5APnIwv4jvQuAeyYhMFsv9Trg
         rH8wtAxTG4FcK75qOVa3bypJFNQWrRZle9CsOz9KhADwRnRYZIzbxmJw0zKlxQ+YynkQ
         eRL0v7GdtOfFWSBmBV16mtvJDB5TIv6ZtV0Jte1F4r9+3qrjn0zdgcUOqQ2L6TufxeHH
         CEm3WEu8GpiXiXUBuyT3Irr7g9jwJeIwEAirtrS55kTWGoFXfkrIg/HTyPnrMmy86WVZ
         B/tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VJJbGccmGxceaAmeeNTsU4Z3jtEnzlJMajFlaoHNKCI=;
        fh=lY0llI5nzT2fyz1/GoVChmgnMkqAtB4lR5fH58gTTlw=;
        b=GYZPS6z5/DT0AU7JqBAbLcgDDyuNytMzpsYdaoiQI9P/Wuab+zkWG8AEs9OtekVmxL
         zL79PBW2lvfbhdu4pxOE3YbO8rEF8ygWccgBqR8JPYbOV1XirlGTWQPfHAKQjT7SwyJW
         NU4pQ2my/dHWZbo0BEXpYWe6bU46TkCF+k+4janckuot5v/QrVBtXN1ikiVoM59LueYi
         msgqP7xdnR1F4tmwD28okgq0fFEfq4kelrmAoRDNkmo7SUOGsZXtzEDe4M7B+65P2j8R
         WVZj0c2oe4AR9Uj270yDHTKs1Q/GBql7wLC60nE3S5lVzAj6iAJhFFNsqxKgGXRF8xI2
         sERw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fatecpompeia-edu-br.20260707.gappssmtp.com; s=20260707; t=1796552531; x=1797157331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VJJbGccmGxceaAmeeNTsU4Z3jtEnzlJMajFlaoHNKCI=;
        b=JsQWDHJohnS7ucCk7GVyrEKoxO5uHM0srebUxS4k2cySpvOWWs6aMfAxbsrJz9WAaC
         Vxt+xzBZKkh1E9xoZruGpn0C5Xzo+W52Vki2SVmQmSVSavPsmLUpCOe82OxZgSZBSOzj
         vF3yLa/tZ/ygROc7m5kNXTS7Q+ZJX4n0eqEDJDV80BRW4xbpTGZkUaP7lHSFskGhKMtX
         GO0Dt0CeBEYQaCJ8WBxjhcpx4mnNFBQfuaMyX7adLhhLNVfV82MsxolBPe8gXFmsIIKO
         hx9FJLu4x+Zs2cpQ0ZReX33L+TIA4nCsj2s4N5CWQF+n9fEw97VHxfmOTvuKLzxGeI8E
         pNzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552531; x=1797157331;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VJJbGccmGxceaAmeeNTsU4Z3jtEnzlJMajFlaoHNKCI=;
        b=WGyLU0g7iCu6Zmynb2CNXT4O6RA/ZfBBuV+/ty7mpWwJi1+BKtebGxlYkEVewiXXk5
         2MN1RDUlDrMTpb0YUz5/1eCmRVpy7AAE22lJnf34sYsbzuSGoylbdZlBD/2H20orAqaU
         dAKKj8Yash7hHJq/AhhrOv4dasLTK46BVXLWDlYs+u7VLJwKXQvrxyMbpnhK0FsUy3DQ
         IJnc/Ev3fLE8D85A4JwZot50pDpSlO61bG/UASOaJMWBefY6vP1AqsEMaMSCnu6tpnP3
         hu/6Yg3Q+Nq2HBwOkYIVwyAYpcUTs/pwaCKS9r1b79JDQPKlQhHm6omkVEtSny1IXtX/
         HoVw==
X-Forwarded-Encrypted: i=1; AL+hErHxLMqoKZ8/Q15RSm+PX248rx0NziF3F4976QxpCpswesOgTG9PZ4y2C0ssJH+606Wxe57g5QA0snzKCZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuBj0ZcPUGfTRzoFHW1mc/0S0AZa/aCoP5/0UfXOc680enhLzL
	L2+rYZ6ayhG63P6/JfskqOUKYCsJX7GlFKyTv8zNx1o233KbdshjcY9Fz4Oh8wsRgWsIwV1waxB
	c+9Tdqg+kSICQuKGWqYD4lcKI+/7iUlORHkJmy0vd6w==
X-Gm-Gg: AZFdTZcsJnqwTFGjSdy0AKMNrFbGX7QE7zfutIt40Fb/KCBl/Bzhw/WHpCtmbZXqKQi
	RUmEIBybShFaWSSKHUfMF/f6Axbnv58rE5nZABI6nbcvQMe3T0nC42lbvikNTHbSbEHE9tSP7VW
	zCRnMJKYTIk+0MsJ3fSVdEBwJVDHv1IkOAOJKD5jJkb+Zt/MuyrHeDyqNCMgn637GaSnm9hkt1W
	09EIaM8FaIjfdS4JSzdXcQkdBxC2iSVkLi4xE2654q2NERYtw8m40N257X93dwQvEoxqIHFKxtp
	dKpT0KWbshfzxUXpwP7n8sBI4Q+vRV/rpKnz4osctknTzHK3vu3HcAoB4aWzgf6vaosXoGOQ3mX
	4abhgWwMkWPaXooqKiSBhJUUhw78tpIN0w7mcZrxqof9cbR8LQkIEhZaUO/mhdec+hCmoE65PmJ
	0t8h+qY+YQmWZvDAlOeDBSif2dQyPBSTq2uPC7Ybrre2LvTIO2ZmGQoYjKoSnW6dlCtSXL
X-Received: by 2002:a05:690e:450c:20b0:67d:99fc:2e40 with SMTP id
 956f58d0204a3-67f724ca633mr2256105d50.88.1796552531411; Sun, 06 Dec 2026
 02:22:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111135338.27008-1-allan@fatecpompeia.edu.br>
In-Reply-To: <20261111135338.27008-1-allan@fatecpompeia.edu.br>
From: Allan Siriani <allan@fatecpompeia.edu.br>
Date: Sun, 6 Dec 2026 07:21:59 -0300
X-Gm-Features: Aa3M54qvxtTF7_nevR_-FMsGxNkQnLKyRO2eCs4HVbF5sCCADB59XAR_pCsRiOY
Message-ID: <CANOaQO_Z6FKWa6kw_G4ELQZM134CD8nYz5UP45znZHajScLFDQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/4] media: qcom: camss: contiguous buffers, RDI and
 CSID1 streaming fixes
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Todor Tomov <todor.too@gmail.com>, 
	Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Bryan,

Thanks for taking 1/4 and 2/4. Any plans for 3/4 and 4/4?

Allan


Em qua., 11 de nov. de 2026 =C3=A0s 10:53, Allan Siriani
<allan@fatecpompeia.edu.br> escreveu:
>
> Fixes found while bringing up the CAMSS on MSM8226 (Moto G 2013). The
> SoC has an IOMMU in front of the CAMSS, but it is not described in the
> upstream DT, so the CAMSS runs without one there today.
>
> 1. Loic's patch: use vb2_dma_contig, the write masters take a single
>    address per plane.
> 2. Program the VFE 4.1 write master buffer size in frame based (RDI)
>    mode.
> 3. Do not abort stop_streaming on -ENOIOCTLCMD from a subdev without
>    .s_stream().
> 4. Do not fail CSID power up when there is no VFE with the same index
>    (CSID1 on MSM8916/MSM8226).
>
> Build tested (W=3D1, LLVM, ARM) on next-20261105, each patch on its own.
> Runtime tested on MSM8226 with the same patches on a 6.16 based kernel.
> Known issue: on the MT9M114 the first frame after STREAMON can still run
> 128 bytes past sizeimage; later frames are exact.
>
> Changes in v3:
> - Patch 2: added Fixes: tag, removed the comments, no clamp on the
>   height (Bryan).
> - Patch 3: removed the comment (Bryan), added Loic's Reviewed-by.
>
> Changes in v2:
> - Patch 1 replaced by Loic's "media: qcom: camss: Use contiguous DMA
>   buffers", with his Signed-off-by fixed and Bryan's Reviewed-by.
> - Reworded the IOMMU statements (Konrad).
> - Patch 3: added Fixes: tag and Bryan's Reviewed-by.
>
> v2: https://lore.kernel.org/all/20261109112611.94010-1-allan@fatecpompeia=
.edu.br/
> v1: https://lore.kernel.org/all/20261104202313.72494-1-allan@fatecpompeia=
.edu.br/
>
> Allan Siriani (3):
>   media: qcom: camss: vfe-4-1: program the RDI write master buffer size
>   media: qcom: camss: always stop the pipeline in stop_streaming
>   media: qcom: camss: do not fail CSID power up without a matching VFE
>
> Loic Poulain (1):
>   media: qcom: camss: Use contiguous DMA buffers
>
>  drivers/media/platform/qcom/camss/Kconfig     |  2 +-
>  .../media/platform/qcom/camss/camss-vfe-4-1.c | 23 +++++++++++++++----
>  .../media/platform/qcom/camss/camss-vfe-4-7.c |  3 ++-
>  .../media/platform/qcom/camss/camss-vfe-4-8.c |  3 ++-
>  .../platform/qcom/camss/camss-vfe-gen1.c      |  5 ++--
>  .../platform/qcom/camss/camss-vfe-gen1.h      |  3 ++-
>  .../media/platform/qcom/camss/camss-video.c   | 22 ++++++------------
>  drivers/media/platform/qcom/camss/camss.c     | 17 +++++++-------
>  8 files changed, 45 insertions(+), 33 deletions(-)
>
>
> base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
> --
> 2.43.0
>
