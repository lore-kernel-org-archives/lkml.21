Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013375;
	b=jMd3TMCe4hZKmWi49gzOY19MTg6hdKk65lRj6pm56HefQ/Dd4gGffW4dEMkwALDAEXy5
	 SqdmvRtLwQiTpkcdgKGNQX6VhtUiOaiUHgisQiRf995eja67cxIjIY9W6iJZ4AVtrsYqW
	 r5M1zO0lDJCi1e8vC4MpnxaCdNiL5Qbnzu97NuchQ/i2VsOaxnGLCD55QDm2RHe4ls6CI
	 wQ4yPPccthwiGb+oNAM8xs6Odbq+8Pltn0prIK+qZC7D9HrXg/39gFgx3D8f9+c4/+56H
	 yd6le2X3hVez8GLNCQR4OtaOhI6D/Gx4O9d7PvFP9rrmjzkFsi/X/6go4f9337uYtew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C0YiNRRyYEVMGtNvNNCMo9jiQj9xRNFMtj39RcnIUhY=;
	b=YwbkEV1twGoE/Ex5rc6fDo0oFLxbX06XnY3OidNKJTBriTTAeSr2mJPk5seV5lspH8Q+
	 gaeE6Y/UfZr7zI+kv4LoVZx53egKkIclqSglEnlxyFHd+pniLXktj3aEKr5//0JyNavu8
	 V1y3ye+1kpkg5mnFoMG/IQEGsFUdl4IV0JIKyNMM4X6nlvB5SdTT89ALhUjaPXT5WgSd5
	 8G+kyb8EWZS6pKySUjkOo/4+3S1N1dAW9IKTVd2p7yeqM7a6G5bq8JD11ITmjcw5cE6La
	 ZBuHe6y8O+HPQazAcMFvPmuuVok+7CHA2eKfS8xSbZyhPYc4OProaapKgy3UMNCfWmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ajHGMamg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D6C606B504
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D6C606B504
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ajHGMamg
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7db7f87b82aso132834137.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:22:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013374; cv=none;
        d=google.com; s=arc-20260327;
        b=Sj/sqAVbbnvvVugsfcrf0+914GjJSwqMQheZYSfx//lUCoH6SE8yaE9ugbJ2y31Ny0
         Z/hnSe9JZGWIXZEZ0EiOBfhUnZGUshrGFjrCWpFZnRCBiVM2zoacjMAMogbDWci1NMO0
         2PAFPT/b79idxWPSOchiEUPDBi83mi48OaB0/zGovOH0nvS4OPiUHkMavrIxfiEhbLlR
         nSgKL3aXYUvOZV9mFPoon6lhuT7Mry5nQ+vdimJy9YCmHOmbV9dfMFXsAN9Gx0/SFrl/
         2V4FGSu9NrISCOJ2JUGPqavJ8QHyGPU5bhxVFIo3ceRA7/WRwPGHdQCTiSIqGzif8h5j
         S2mA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C0YiNRRyYEVMGtNvNNCMo9jiQj9xRNFMtj39RcnIUhY=;
        fh=Fl+fHqzEpWNAieFHAa0SPDc9uph7i7JiJt533v2cagw=;
        b=DEaANdgJXir4Fon8wcJjSvyfwUuT0ihXbIACXpBy606JR3LF4WNM/VqhQ6aNjCeNna
         Tvcq5sy31W8wcSCa6GNuPMPltAuJ3JtL3bB2YuYIN3sD0HMqkBPu6CNPW6xSHoNkA9xk
         mCxmR/pQLJ9fruwSf1HiiwHSkOSO4HSPQ1JCCkTZqiKGL7z/egq8tF9odfrUT+47o8v/
         mUhos06eB1peL7uyeE/UsrtZ3t/T7+8ED2RzR34O+z0ncRmc2URrfgbIpO6/DmT43RBa
         PKqe0gw/Bg7FSmmD8KmnMhHwFTdxBmvsJbPVUuFfrm4/EkXPfxEOK1nj7RDRBEUGwfxC
         haqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013374; x=1797618174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C0YiNRRyYEVMGtNvNNCMo9jiQj9xRNFMtj39RcnIUhY=;
        b=ajHGMamgNeS9gtl1J33fHOquJiJRcjXx8+Xjqg3buRjv/XDjs8L+Asv2XWw9NiZLUd
         WSpM0ufYBJGTkFJbKlzVfsttBsf+Z2rnIyp5J3gwkIEmW0ne/Qjs8s913Gx41qUweehX
         GaDHYXfJ5aRfpBLU8GbYs1sox9qqzPrwlDTo6eK2o3Ro5VW0vLB73u0U3xlDwmI1kVrn
         +ouLKoFi5z5PtWTC0llZOECXx/rXNZbIw9pepmQJLSg+dDzcCqAewJU1U2vQvpfQ9saS
         UEZYF/jqfdDkrGZqU06MNPxknnXJOxtHLzXuhIrQTqHRDuAQgxbVbJE/+u76Sc+DcfIa
         Ne2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013374; x=1797618174;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C0YiNRRyYEVMGtNvNNCMo9jiQj9xRNFMtj39RcnIUhY=;
        b=QNJOOWfwMNF2xT1c5r9rLZgN+IbyQXgGD4KzSEe1DzZh8zpxX3IX48s5CMp5I/raic
         7JAEzH0mShMV9SU5/EMWPoqz4qCOI7CRuv6G8mB3/gd8z+uwxMOAMbdimVJdiDGQrGBL
         koANH7MSmRVzeduq7gSQlP4HHEjoPxjOzhAlqaFYzaLv6xkQMshI1O5N+MTbV/Qz656Y
         I3TNIYpArAfcR4Mv5d9BwhOnAyexd76sch5wwPF0n8hPBUHoyi2SUVNfv8dWdyP1h0BA
         ebk+tPhA+pxl+sE5GF354vUyY4MTCC0wDHfFUA1FX26ij2w18rBFf3JTwYh1plxfGhXG
         WBHA==
X-Forwarded-Encrypted: i=1; AL+hErFf8fT14CFBFXpK5hJdpydnViO11QuOYS3QSI9OPk+AtKmL1eQXgfmZcmSFrUIDoEfASSBaNz1vUfpHAYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFONIK+36YKWpQRNnUtovtAzYqzL9pMYODtAsROxY/k48ORdBTC
	ZDwuiu+9GkgeFyJXzzq3CF0Lodv47OFEBQ6NuwDD7n+BVudTcVcdocFZAj4FDVgxKUZveFwlhvb
	U6pXlu4XemoWZ5wvRtB5Llfz13SDA90P5ujR0JkiC
X-Gm-Gg: AZFdTZcE99/9lgsRVSF+60qC/ukeHKGY9uPslD9EWMWPofEAy5NvfLKO4DqaPTbOnOU
	JpyldUTinLfAVeKO6jwUkQcjrzbOTAlE594RZOepl6xSW5eweqbn03s35hNEiUYoXl4xf8MGklT
	3eyu9lJx3TZCipil35a7RUs723YE1uG1WjNvcwTMph5noYgsuiRu5yTGBv+zmaoh8eAqNiJ+Ucn
	S/CoVnCGKKS7LJxjWdMZoxZYhZc30tpCc+wHSdC6Zzs9q7uECMdMKwR4+Q1OAX/Ey6eGsnjyDlw
	WHq5QMsTqsnsErQtfyijK0DFIfYdlxUt9twMJxmXyi0fzm5feBsrGHHmkt6ub5RJtboPKurINor
	Y+cQvCwJzd8pYRD5SWgaAqAmzDk1AN3SLDKj5MFUjGJ57FWErqYzqINZEohddTYmqoKo0UVmi5G
	YVd/0=
X-Received: by 2002:a05:6102:951:b0:7d2:7dcd:7c99 with SMTP id
 ada2fe7eead31-7db73067cd9mr3222212137.7.1797013373724; Fri, 11 Dec 2026
 10:22:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209164955.540174-1-brianvv@google.com> <179683520995.3307.16552705368429260373@kernel.org>
In-Reply-To: <179683520995.3307.16552705368429260373@kernel.org>
From: Brian Vazquez <brianvv@google.com>
Date: Fri, 11 Dec 2026 13:22:42 -0500
X-Gm-Features: Aa3M54qcwMDzULBf-U-3BpxS7NXtRswT9SBsb8U6erK2oszXrSUNeVJF8b6j0m0
Message-ID: <CAMzD94SLkPw=f4MiK-bL1B_36Vu7UxSmDm7kBhju4FJD+JOL4A@mail.gmail.com>
Subject: Re: [PATCH iwl-net] idpf: add read memory barrier when checking Tx
 completion descriptor
To: netdev-bot+sinfo@kernel.org
Cc: Brian Vazquez <brianvv.kernel@gmail.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Pavan Kumar Linga <pavan.kumar.linga@intel.com>, 
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
	Madhu Chittim <madhu.chittim@intel.com>, Joshua Hay <joshua.a.hay@intel.com>, 
	linux-kernel@vger.kernel.org, David Decotigny <decot@google.com>, Li Li <boolli@google.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:53=E2=80=AFAM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
Manual inspection while debugging an orthogonal issue.

>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>

Hard to reproduce, but definitely possible on weakly-ordered platforms.

>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>

Built and booted on IPU E2100 (8086:1452)

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
