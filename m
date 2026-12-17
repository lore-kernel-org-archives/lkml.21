Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519647;
	b=ky74Muig/GAOZ3jxrKfYC3Imqc3ytkrc38UFFdSJFf//sFZqOjtTEEt5GtizxnmWwTSS
	 95JjHGc9ZATk/kZp39ZnLtKlXMIgrwfMaNuUDxrUUaTmBRm42QPN/qlN9PI5o6qg65t7F
	 G3jH+SDNO15/dA4sBmh5NUzKIpq7chbVdkNtfuYSxnszGAQCANMuuFSWWc6e7/EK3Cchj
	 ovfi6jvgQcAGnDLzv9u06uovAXYuGGsYgsW8qglXMQSkunX3u2BERuqEt4AOvjgLDPnBC
	 /C4a9l3lrzjx5O1GAz8CbOaTwOAw4AaZNPaT1r+g2f9oPq5kGuRDGaofrYkIAqTlaDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519647;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:Message-ID:
	 References:X-Pmail-ID:From:To:Cc:Subject:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=eoK4duXVacP23HPyLKsPi70WInQYpj4OykGhfVv6Tt4=;
	b=QfwpQ+FS5ZXjV7GjrrHQ9uBPClIJGoZaTAYghBhHeBiQjvs6ig3mMJSyXuzEi4kiY2KW
	 0RDaUPJHyippuBkuXYo+EEc7N1nkChfakgrHl0IAGE30+cUiunK55IFUUE2Nscos2s7Ck
	 f/edgrUQpHtmvEHTPSVWSKOafSqLDr4VyI6j2Qg0cWKkLZxw+EfLg46xwbXoBTQkLC7mv
	 uh36x0xc8vQnSW53GcnH5VTM1JF36s3QHP1dqUPymdy4NFCc2ug8raDm/BeTAZT492Hk7
	 cyjgLEGnbdbH3FWMfA6dnXZEIClniqtz9g4TL8yP0h9kFdJmwWefEI/SAdoxLEzO4Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=brar.si;
	spf=pass smtp.mailfrom=rsend.brar.si;
	dkim=pass header.d=brar.si header.i=@brar.si header.a=rsa-sha256 header.s=resend header.b=lWLN2S5l;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=tNslpO8u;
	arc=none smtp.remote-ip=23.251.234.50
Received: from e234-50.smtp-out.ap-northeast-1.amazonses.com (e234-50.smtp-out.ap-northeast-1.amazonses.com [23.251.234.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640AD606A31D;
	Thu, 17 Dec 2026 15:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 640AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=brar.si
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.brar.si
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=brar.si header.i=@brar.si header.a=rsa-sha256 header.s=resend header.b=lWLN2S5l;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=tNslpO8u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=brar.si; t=1797519646;
	h=In-Reply-To:Message-ID:References:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=Kf1XZFwiPABB7bnO+6bq2m3eeU2ibMJk3raaMMylnv4=;
	b=lWLN2S5l9kcomBY7kV72K/7CIMdPFJg+u5EPDx8bY7u9Pdu/dMNdwW+0z4PXaBki
	LRMS4mk0CsSpVchmQ90uBPofKVgI14aabP9nHH8NFyqAUKp8xT2EZMwq46LYlZL99CB
	hUdvwbEexz+TuQAmyg4EmuFI758VsKvPaLqjz6Io=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1797519646;
	h=In-Reply-To:Message-ID:References:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=Kf1XZFwiPABB7bnO+6bq2m3eeU2ibMJk3raaMMylnv4=;
	b=tNslpO8uYa+byhecsr4Vuhc0iVHYCLAPicVWCFZvI6KDQppGLtW56A6J2+BgFdHx
	XKl3doMj7TNlkYnvc5dESUAhRleVTlzDS5pBDefi3IUS9ZTltSplxlKYljdH4jD6sb0
	OsZUN1BbPbg2C44vY8ACN9G/ytAf5X2OVlDqV39w=
In-Reply-To: <c082bd36-0892-4644-8e88-29be67034bc7@oss.qualcomm.com>
Message-ID: <010601a284851ca0-db3cfd26-a476-4d3a-a8df-717ff9a36d19-000000@ap-northeast-1.amazonses.com>
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
 <c082bd36-0892-4644-8e88-29be67034bc7@oss.qualcomm.com>
X-Pmail-ID: <1797519645337.62eae5177b6b@brar.si>
From: Ishu Brar <patches@brar.si>
To: konrad.dybcio@oss.qualcomm.com
Cc: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev, 
	jesszhan0024@gmail.com, sean@poorly.run, 
	marijn.suijten@somainline.org, maarten.lankhorst@linux.intel.com, 
	mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, 
	simona@ffwll.ch, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, konradybcio@kernel.org, 
	akhilpo@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 3/5] drm/msm/a6xx: Program the PDC sequencer on
 Adreno 620
Content-Transfer-Encoding: quoted-printable
Date: Thu, 17 Dec 2026 15:00:45 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.5YL5VvZ+qZ0e19wo5UdMspzrKjMAjMWs/SlfuwHJq77JVCQWpVGwyETo7FaXf+sztO4bYMxF6WHssrYHSY+K7X2T1EZhOskwm44pQQStdKG0Jdj3d5ybzIXFkMTcPBXllY63oWIrFhJN26LFqLzTuHiXuqj9UCHxIuFhxi7IM0GCfceBHtKocmWdFsR9dK9X:1.ap-northeast-1.TOS0vxEE3Ar6ai29fkp2i/jb+l2iigajCGeLfF7S3sk=:AmazonSES
X-SES-Outgoing: 2026.12.17-23.251.234.50

On Thu, 17 Dec 2026 10:28:22 +0100, Konrad Dybcio wrote:
> On 12/16/26 4:48 PM, Ishu Brar via B4 Relay wrote:
>> From: Ishu Brar <patches@brar.si>
>>=20
>> Unlike the rest of the A650 =
family, the A620 does not get its PDC set up
>> by AOP (the downstream =
devicetree has no pdc_in_aop for it). Without the
>> sequence, the RSC =
never acks the second power-up ("Unable to power on
>> the GPU RSC") and the device hangs.
>>=20
>> Program the sequence from =
the driver on A620. Like the downstream kgsl
>> driver, also program the =
VRM command when cmd-db has a vrm.soc
>> resource. Add adreno_is_a620() for=
 the selection.
>>=20
>> Signed-off-by: Ishu Brar <patches@brar.si>
>> ---
>
> The Sashiko comment claiming this write end up being inert on the
> RPMH side is intriguing..
>
> For a quick test, if you drop this commit, =
do you observe any
> change in behavior?
>
> Konrad


Tested both on next-20261215.

With this commit dropped, first GPU power-up=
 works, second one fails:

  adreno_gmu 3d6a000.gmu: [drm:a6xx_gmu_resume] =
*ERROR* Unable to power on the GPU RSC

and phone hangs after it, so =
sequence itself is needed.

Sashiko comment is only about VRM command, and =
I think it's right.
Enable mask stays 7, so 4th command is never sent. kgsl=
 does same, it
writes cmd3 for vrm.soc but leaves PDC_GPU_TCS1/3_CMD_ENABLE=
_BANK at 7,
I copied it as is. v1 of this patch had no VRM command at all =
and GPU
worked same.

I also tried mask 0xf when vrm.soc is there (0x43400 =
on this phone),=20
I can see any difference, GPU power cycles and system =
suspend/resume work
same as with 7.

Should i drop VRM command, or keep it =
with mask fixed?

Thanks,
Ishu Brar
