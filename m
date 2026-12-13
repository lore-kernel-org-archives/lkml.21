Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797149614;
	b=dNJLT1JaMCAmaAC0rT74dxedmufiQiQvUZZw/g5IJB8xtvElwKKFMvfw58UZ0Edl0WOI
	 BqWf+W7Xj4bAaZvmdwR4kCnkGpir5sAh1r0GYTTDPtXQnyOYLY+aMUSzeSLhXFj50a9fT
	 zqFOGxnX/qqBWAH/scLb+9RN38HQw//qJijvdacyXvHGHVy6stmeXnSt9k536ul7QEkMi
	 RpgpygPq3stFoapYdwY/IP+FjJe6Dy38N8n9Lwomy6AtJrWqhM+B8vO9E6f867zT+GSQk
	 T6LX/LeErDzJnSIU6kAI7saEXNc7VyoWRtPTnGaofDilKAqvFAuiQ9mQLAv4lUl4iLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797149614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
	b=GAtsXoQYHtxmMx977SliQg2iTPuK01ui1DD3StFtkTOskErdS4bjUc9pKK63C7wRcpR9
	 +XlK09nrQnr/MK89p2/0xU0gx9SV2vdPiT5lWaMAlga92DK+fzvAGR1sZWBGUVgIKPqBn
	 T5eWktaSzSc/q8hyKCsax+eCAPaiDzn+21q3YnyFbLnr80h7CyDyRhakypJNoEt2uq56l
	 QVakXIB5wW1tOQwCZyooY5EFhK0oFd9wLifzbwM8uFo+31VGf38gOT20cTqO6AZJkgZ8n
	 YXaIuO9Xw7Ymb+CV1xqVCtW4GimE7yowdpolERYUEu4PYVgDfLtp/lhxHxYPVCUvw/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=PDbBnRLf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DFCE606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DFCE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=PDbBnRLf
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-923f3cc84f5so8941166d6.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:13:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797149612; cv=none;
        d=google.com; s=arc-20260327;
        b=C87a7CUhNDWA8WwUCXSXJLoHo5Texv/4lefzcy7GjiCR8Wub0W6UPbGShloHZ1zzWb
         8HSWEsJ/iuOiftBMxfpObrjSBgWZwNEURqvWAxsefTBJvAjvClHiowvfcx/c98X0gs05
         SPEsq5VPbbvFmRZoDVJbPM4hIVYnHl+r7QR3cmw10E1zrDZaK6NjHXfa+odFU1sLBoBb
         uDLVrj5lfla9DaFVvdGC0oIMaeygAyh9VpnbhUq+vJefe+v5CPj8VQEbIUfV+8KXIW0J
         TSlwG/RjbHXF8YpMo36BkE1mYQLAlGczMcE4922VM30b69B+JFvHwiHcMGqxvVDqdrEx
         V/JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
        fh=rjRTeJCcmKixq4rErhTWwQUAPZ6cK8DyRCq+F9JOVIY=;
        b=Q91miM3FL4UN6D7DW9y+6meqksfH59plHDd6M9GGeV4bbhGLtJYs9YCafopj9qlO8W
         +LA8ap7Ml8zEmpCmBKGW/DPJrPh5ePQsY7X1zVHooTWANSJr4FtOn7Ou5dbtaEGzoqPO
         RMTyw796jdFsOHiU1fNa3qGv+WD+CAOfCg689GnO1chE+QlNH7nCCGCSz8LlpYfHBrM/
         HmizPrmgnz5O4yGP5D23Nslrw22R9jNfvvYmhLRKJf1zuauALoGDKCkTl3mctQaPvfoz
         CZWTOPwErsBChlcsPJ9/Bifpt6t1Q2JAM2HjZ1S5dvvqj1wI+zKVREM5hvDhesHsYbyX
         G/6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso.net; s=google; t=1797149612; x=1797754412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
        b=PDbBnRLf2+KGhPgQk/a3NoM8wI8NC72jr8pZb5o7OTgC0KUfKhYnDNmik2XnPO+sN5
         hubEOch0wG+rHlZnVG1ts9+Zu/4wwpxh97Ppkpn95vgxfcFGSiDWnPbEbzOBNQ9YYUtz
         PRZxOjopb8KOwOz0SKE9wdtnCjD0Hf/6c82Q0veBhswupzaznxCXzhMcIy+79tc0HbCI
         2eE14zzI6VzLGQTpiFA1jAdPUWnVS9nnrwdBTUvNtRvAbxGV2W1GklEwRfoRJ3h//CSa
         7l1t/G22BxHhdmkBn36A7bv63tmPs8rBXkiiOX0kpgV1O4Hl4pd4DZONAHtR3DJEOSNc
         jrvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797149612; x=1797754412;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
        b=RaMiY7KazBuqlQL99reniLMZzVvd3ORdNHsIPtFs5WG0efy7ayxp5E74kR2sVLp4hs
         /dtffz3K7jbmk4QLyqrMS/gmxP5QRQmyHv92g20JrPBdq1cJ8jyGJDqqEJyvAqrHN/sM
         g2zobZG4YxdMFTLSamDLavuhHc4W8Lym5BFjOMXwFY96xwju5MbeUHVGvw5G9FHe52i3
         Il1yGU18VSl9mBogENNoQNkSB8SxpgFv1FjYvFio1nxgm7aKOnb49Uw75MYNC/oR4Hbu
         vxLQPPZt5gEdViTG5JuG9orbjQd6+avJkX51ROSAG9iG949zDv6MQSVJz/WNbqy8Ifdd
         cm5A==
X-Forwarded-Encrypted: i=1; AL+hErH5+SUeYCfF1F3hwPQcG7xLGKRDnXvYpmfaoudZxqkvARya0j+l1slqLkzScco4l7vkxSw0M4ATdnYdCOg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+N0SW5bZd9UWlrI8/5GBKk80SRvZTUNgNSsqRJ5ncUHeMOT7G
	9Sx+wqDgMfwUSLFZX3zx90dDl4POifw9XYkHrIPbujP6Pf09ZEpBYJf4tvMk0pZ+KTip7NJFqs2
	8qeNVvOHT5CiZxsySSB/rwhGOZEJMMX4WKBgxy3LztA==
X-Gm-Gg: AZFdTZdvbznh9iafiYZwFCOETBcyTvImnfRcTyyBCjpRNb30lO9O//nJre6kr2JnvPG
	nt7q/Hw6FIq76faBQMO0yitCGJP60+UQzfUbs1GUtRG4lR+BFgQD1BG0d8Ea1RHeECeBiAL8sfB
	4pPKi2mjJvlfczNQnM5/WJXafR4wEowEjQ1xNvcFuy6zSQdDZBZeC61GmfAylpgC6C5SNOoCBiz
	AnXeBE+xrgKUbnDfBm0gf9LIJFeyot0pOd71A87HW8wKHRlTN384fUEDvIR8yfJppfaeFaN39U9
	DebQosQy9emOosD1jphxnIOB8GFtGduUD7EbX9Gjb8q3ZlxN9bYuh2joGN0oTEKis24uAc0hX4h
	tDDTWtoVgAtk0+Vb/Dw0C/WORRzPom2jvitS1T6SvzYRqZADrBmWjf6b8K55t9i8kFqSBa6/r1d
	krHaip+zhhJojXgMOR+yM=
X-Received: by 2002:ad4:5d63:0:b0:923:c228:f9b5 with SMTP id
 6a1803df08f44-923fc000da0mr56041106d6.10.1797149612158; Sun, 13 Dec 2026
 00:13:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795478392.git.gahing@gahingwoo.com> <c57db6883bb9c977f65d34569f1ed9cb5405bdda.1795478392.git.gahing@gahingwoo.com>
 <13dfc467-1f95-4f86-9d01-8a5830007d51@baylibre.com>
In-Reply-To: <13dfc467-1f95-4f86-9d01-8a5830007d51@baylibre.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 13 Dec 2026 09:13:21 +0100
X-Gm-Features: Aa3M54pjCKILWuW5uYOlampb9iamH3UwZmnBMevQ4pmPm4oj3f5ukwgkPzMwuZI
Message-ID: <CAPsqS2T7WE-DJqot-FoL6z4CfP_w-3jj8kFG=FJh+BJWmuoCxQ@mail.gmail.com>
Subject: Re: [PATCH v18 6/8] accel/rocket: add RK3576 NPU (RKNN) support
To: Daniel Drake <ddrake@baylibre.com>
Cc: Jiaxing Hu <gahing@gahingwoo.com>, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 11:26=E2=80=AFAM Daniel Drake <ddrake@baylibre.com>=
 wrote:
>
> On 24/11/2026 00:01, Jiaxing Hu wrote:
> > Add the RK3576 NPU. Its PC_TASK_CON has a 16-bit task number, with
> > pp_en, count_clear and last_layer_clear at BIT16, BIT17 and BIT18, as
> > Chaoyi Chen confirmed:
> >
> >   https://lore.kernel.org/all/4f300b78-d96d-4d98-8819-dc292b0c9b97@rock=
-chips.com/
> >
> > Add it to rocket_registers.h as TASK_CON_RK3576, generated from Mesa's
> > registers.xml, and use it on the RK3576. Count the cores in rocket_drv.=
c
> > against the match table, not only the RK3588 compatible.
>
> In the corresponding mesa change:
> https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/43804/diffs
>
> You had to tweak the header generator to allow two register definitions
> to exist at the same offset.
>
> From what I can see, Mesa has another way of allowing hw-specific
> variants of a given register: variants/varset used in freedreno register
> definitions. Have you explored using that?

I have given a look to using variants as you suggested, and it ended
up a bigger change than I was expecting.

I propose to merge this series with this single register addition to
the header, and once Mesa has a more evolved way of dealing with
variants, sync the kernel with the generated header on the next
opportunity.

Regards,

Tomeu
