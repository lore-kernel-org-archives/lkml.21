Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797762458;
	b=NEPLRizkEoRTFFc2gScUEzffAJ32o5lIcS5d193hzWkjzbnI+srAuuECrcXqRbkJ6UdM
	 3KLdfceZSVRYPn+8g2JSndoXIbTYxBoJQUka4joEkd2nOBsky90R9YNA8pYi1B1/kwXDX
	 /pyltRzcHW0nZf8MbqKF19hzEqgjsVuoELDXdIAwfWez74JfIzmBl5zpeMIpFiqZCk2yX
	 eHLLFzerKXO7B0NpmsioBzmYruf1lUbbBpXvh+T66nzZXZyB49CHaU/EPY5qIP/8DuGA1
	 cDWaFD38avhtWqJiDPZ2pbV81GdrAAr21nqT3xBos8PH3lVL6qqTzP8+kOxbtwLsKcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=n5lilmWChD1aPYTFuA7dlSDPN44tsnx/RevAry1hU+w=;
	b=OmAj73TgwnW1Ev2iy4QfLuhguz2gqqt+tK7FAGMQbhE4vRLgYHa9AE4f7+8bHTHU86DU
	 mkQc+lT0LAX5BIGuRbw3XYS+jox+JsveoFrgoKdEIRZOna5SZl/nFNv3oe7uEgSR1LaFW
	 Qn63zjOiHS8msbjU3tYSd8KzW6YOOAj745R+1lc/53uBb5emcWh9deZtuefuuB88Bhpfc
	 xFhwIFx8kj1UGpPswhuKpYf6C/SOxie0hir0vrvssohTAuucTjF1LBpF3Ux1VaoJgit1A
	 q2uOfr7AwNpnKWk1EuiHrrGWTYqDTEeW82Jk9FsSV1aFq/wJxLgmZAUt2Upw3hinJcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=056BWftT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BAF3606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BAF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=056BWftT
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b7c5cd6c67so31915767b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:27:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797762457; cv=none;
        d=google.com; s=arc-20260327;
        b=oCxzZ8wqgFzt5FCIOj6O/wct9tKD0Khh8Hscw6hJdvBU7RJxxbj2C5fEthEMVBPEku
         TbksaJZ89XBLwnwcWMDPcIOfp5uMGKsp1hjFmOf7LupEUTGEYsQ9choqWm9SPfAU4IKL
         OdDfRIG23o6u9z3JIZHjX0iDtFTq7NwgpRm1lnmXCt7iVCFWsRmYRhHwh+/Ys6QSN5eh
         YVdsOFWt7qlh17BphKfow6SGpsITvXSjNiSnKzkMozSJQM32yRxrGsXhqNtVNeuuZSvX
         XOWGiAcwGcU6XMvIPBRP1ViuApEpdl19CXBgUCUC25kQCPpZga00AF2hA7qwIBS+VuJD
         YHhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=n5lilmWChD1aPYTFuA7dlSDPN44tsnx/RevAry1hU+w=;
        fh=VDFo2NxRZFD5G/UhzjWOZxPvJlOX8Y9tRpMkdEnJiec=;
        b=dFzWMWECYbKm1gn2xYvtT2X96O5HTOv9AVa+Q358QgnFFbD1lbz1UQEYZ748Rn2PMi
         QHK8p0LSuTp1Tql6nKQf+55lK5lGN4rcYhnr5wRjf/lthFT5ZsNaVry/WsK1XCVt4t7j
         dACe0fv8WRU1Z66cg3fE24lguDaOlRx+86B37oNYf4eWp+sngAmkCLHtMZDE16GIYzcW
         vWWy9nsKM3wJfBAoRFJpgwQTiP3Idpv8zkdEUDXLvERF7rUVi95Csy9VUvQPzvTq848Y
         T7n24xh7ZD/ikfKqvhSy/c3/FXBPjJBItlb/SSTjQ3JutTv9xe3uoGZDfE0xUaJCfqqE
         wj+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797762457; x=1798367257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n5lilmWChD1aPYTFuA7dlSDPN44tsnx/RevAry1hU+w=;
        b=056BWftTWeL016MTbaiYN36Bu9JtTj4be+qXpoNQipoa9z+dKx+/4eJ7MMbrTPXQ7E
         ADiIACD9mnzILaj/e0XEhCto+GzqbfA1/BX0xnwonOFV1o3CM4FtBSUZEV38YTPCsp2R
         ZbJFA9ZKqPa93bs7W/eWoiRgTwimX3j+PQE5Sh8wfju2ZE75h1vympHxRupbhWiYrj2B
         DaI0c4zaqDB7RlHh14GeHMweA3zhwHFy7Sn2063iZp1JETvRBb9tqZqjQO72BskToIsx
         28NXl5qLC4e2NzzjKgNf+KHV6fGbYTRxOkhZYa1rFGk01GEIaszTIB0cnBW7+EixKUuq
         Dpdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797762457; x=1798367257;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n5lilmWChD1aPYTFuA7dlSDPN44tsnx/RevAry1hU+w=;
        b=WePpepNduFr73HWzqem8eOMynFN2k0NicCWSw1nWnqbf0l3ABvvT5QE0q3YllvFO3k
         QG9lXXrRSasRf60927gP6Kp1N2CEoR4U+saC84YUGsstSYOVRedULi1kgoJb75cZU0xa
         tx+B7NjbhIGKWrg1cvOpVE5ECZFWTxN6e+ARKc34uCasny+fx6tdZnXp2ccCjZwJJ9rP
         8v31FqC3AQK/GK+0SV7V3XcED9qrEgjeAqaFxeCZAWsrKtWTX1wRJRhwRvjLmPayTop+
         L0JwYqeY5vNnkTu0OTpZ+hzJ7/YAucNYCX14YXJN6Q/yxlRTYTrxPxOHsj+bGfbb8YCX
         fD8g==
X-Forwarded-Encrypted: i=1; AL+hErEk4WpzHtJKh+dGkprlCTo6tewyV3f9QW22PiRI0M9ySOmTCJ74xnaTF/Q1fYadtsJlVExksfF48wf8OVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQFNxxYFoI0ZvKFrVByPJekBX/zlbsHTIES0JPzTk2swgiVxn4
	U6NHDgWVB07a7Rc/fL/DkAoNrDH8346JhvLUxNKqp4iweqjWJYwLGMN1NHuCucSOXNv/74BNfuR
	9ChaDFtiyjjl4n5IlQsnc+t7QSYldkPU=
X-Gm-Gg: AZFdTZcIIO4Z52jXAaA9VElvx0xREjUPdBGOC7iaDX2l0Fj4ZGrr3u9hJgNO6Iik66B
	lf3aInyLttBy3iNJPdRT1lHepKzIrixuod+mjLuPjqN/QVWtSAxtDJcxvE7K/uW0UhfSKWG8VRk
	CJCC/T1Y9KHS8BItE81NaunEkgrJATDKZm7xovl8a2D4WwjGIRE4roBKjkbP/V9FgTfcRNPB60i
	Vnuv/x6gYnZ2Kuvr1RrB/uhS8MLiC7uFBdHAMv8JtV4og4CI8OTNwVcH2ZRVUpFu2ZKW8QHTwoD
	ozoRJTRhuQTt73dj7pYHtsOc8w5vqkonbIHd/sD0PaMxWAXDpzJXR1EvJtGPhSluWrtQITgg/8Z
	nQgQD8HkLLKLVZQ+RaljWGEBWweSOwX4mdVtzX2p2ShjNNWdwLjmVyu/Ocyo+3yXlUeQH0XoSAz
	4aFZhCXvv5BDETuT0=
X-Received: by 2002:a05:690e:11c1:b0:681:e458:c10c with SMTP id
 956f58d0204a3-681e458c4b5mr621963d50.114.1797762457203; Sun, 20 Dec 2026
 02:27:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124213205.807361-1-martin.blumenstingl@googlemail.com>
In-Reply-To: <20261124213205.807361-1-martin.blumenstingl@googlemail.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 20 Dec 2026 11:27:26 +0100
X-Gm-Features: Aa3M54oDLRIpElXSw73-pECcX-EG-muw3i1eviYMmTC6iQcmm9NIxhGVF8g-_rQ
Message-ID: <CAFBinCDfVYBycs+L5=kHqGe34Q09SpBHr=FV437dFoSbcOt2Pg@mail.gmail.com>
Subject: Re: [PATCH v2] media: i2c: saa7115: only select SECAM for SECAM-only
 standard sets
To: mchehab@kernel.org, linux-media@vger.kernel.org
Cc: sakari.ailus@linux.intel.com, hverkuil+cisco@kernel.org, 
	birenpandya@gmail.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 10:32=E2=80=AFPM Martin Blumenstingl
<martin.blumenstingl@googlemail.com> wrote:
>
> For the SAA7111(A), SAA7113 and GM7113C the chroma standard (CSTD bits
> of register 0x0e) is selected in saa711x_set_v4lstd(). Since commit
> a9aaec4e83e6 ("V4L/DVB (5408): Fix SECAM handling on saa7115") SECAM
> is chosen as soon as the requested set contains any SECAM standard,
> even if the set also contains PAL or NTSC standards.
>
> Such mixed sets are passed to the driver in normal use: for these chips
> saa711x_querystd() can only determine the number of lines, so on a
> 625-line signal VIDIOC_QUERYSTD returns all of V4L2_STD_625_50 (PAL,
> PAL-N, PAL-Nc and SECAM). An application which sets the detected
> standard (v4l2-ctl does this before streaming) then gets SECAM decoding
> of a PAL signal. On an SAA7113 this results in a picture without
> colour (U and V are a constant 128) and RDCAP in status byte 2 is
> cleared, so saa711x_g_input_status() reports V4L2_IN_ST_NO_SIGNAL even
> though the decoder is locked to the signal.
>
> The intention of the original change was most likely that a single
> SECAM variant (for example V4L2_STD_SECAM_L) selects SECAM as well, not
> only the whole V4L2_STD_SECAM group. Keep that, but only select SECAM
> when the set consists of SECAM standards only. For 625-line sets this
> is the same condition the saa7127 driver uses for its SECAM
> configuration, and for the sets applications pass in practice
> (VIDIOC_QUERYSTD results, V4L2_STD_ALL or single standards) it gives
> the same result as other decoder drivers such as tvp5150 and adv7180,
> which test for SECAM only after PAL and NTSC.
>
> Mixed sets now keep CSTD =3D 000 (PAL BGDHI for 50 Hz, NTSC M for 60 Hz),
> which matches the behaviour before that commit. This also stops the
> driver from programming CSTD =3D 101 for 60 Hz when a set such as
> V4L2_STD_ALL is requested, which is reserved on the SAA7113 and selects
> PAL 4.43 on the SAA7111A.
>
> While here, document CSTD =3D 101 in the table above the code and add a
> comment that CSTD =3D 000 is used when none of the cases match. CSTD =3D =
101
> is listed in table 42 ("Chrominance control subaddress 0Eh") of the
> SAA7113H data sheet (Rev. 02, 9 May 2005) and in table 26 ("Chrominance
> control SA0E") of the SAA7111A data sheet (1998 May 15).
>
> Link: https://www.mouser.lt/datasheet/2/302/SAA7113H_2-87651.pdf
> Link: https://www.eecg.toronto.edu/~tm4/SAA7111A_4.pdf
> Fixes: a9aaec4e83e6 ("V4L/DVB (5408): Fix SECAM handling on saa7115")
> Signed-off-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
gentle ping.
Personally, I don't need this to go through -fixes, -next is just fine

I should also have noted that I have tested this with SAA7113H hardware.
