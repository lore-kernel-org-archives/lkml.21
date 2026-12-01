Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122421;
	b=Aixf7L33O0l2cIc+Ubj0DEEuHKKaDVmqbQ9EQEGmFbuRMFNdtGkRXTSiTzuCA87thav8
	 gwHkWRSGCgjbQxGOA8mFhIlzHElkJqxnaQzPNaRzWgQNQfIhCMwjHaGv9Ki0tOsCuclvn
	 k4wDkGggQ2KsD9OBu23OfCc3wdfX/41wEJDBFrUUUghfrbw9fZ6fBxMyhI/s4ZY040NkX
	 0uZFUOEgGn8NB6NUwmI9oeu04U1RgSyo11E8l5WCdoJNeDLyLAd+JSnAI45J2+SH83tg0
	 I4TW9oneXfGTTdyuVb6W/46YDcp80JivSWVf6tqmocthzZ8Ip3I73K4SSINmjy+rEsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1X/q0uc3uMJsf7Up5Qo8uro7M44Us0N/Lk8MdAiTeug=;
	b=Inr01DrZ94x9mjDtIeLGNk80TM8L0h0/JqGGne/kegnaxZfnVAKXds6Dpi87tloIWF5b
	 Zu0LbNjBFcm9ONP9RtrolHc0cXS5YQPl8lwqf2HZP+UMuZFXduVDUhNWz5claENYOHiaZ
	 khhyT4RSr8B8jHy6Qf9vdnrurVzGIdH7kUh6fTarY21FklIuNLkA8/eEQzRIFuF1BwX0l
	 LRM50gJD46AaF7jHPSwqtw1F+R0WTWrQaWhFsMQEPLM59e/DK+uTLTKuHr8nXKHgB1mqB
	 HtpF5Z2LP27pnTfIdxHpq0kXknOyx33Y8xaKg+QyyT5dQGQtBbbdeyhP9hIWJbRA4/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hs2d/DS3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58639606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58639606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hs2d/DS3
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd6acc50b8dso5848939a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:53:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122420; cv=none;
        d=google.com; s=arc-20260327;
        b=gNkM1+FpASepe68rqC4r+1sNb1fpsaifOGPEGYJDjTp1lFt+/jVbv7VjiAt2hpSi3Q
         4zBvZVbHRaVjtA3qW9+eNmpJAxoL5QwUt0mbKmUVB9GsltBJwZ6AqkXhDzaNxIfzwesX
         9cj2ID1mMoSLWovh0F4EQ6Z0y0XgWgpzytHNeOmSus9WNEVHh1ZYcl1B9D/iXzWMI6SK
         tSR/YHHMAXnu1nzKs/W3E165HxuZrptOYr1ECpNKVOTInS+z5ClOwuHeQPgQ8XgT1IE1
         tJ98nMRGb9U5fs1PqEoiMC/fbB4Os6m6JCXvsmrdxabxBDKcrSTZEMVsZhi4b5s27fR5
         /KbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1X/q0uc3uMJsf7Up5Qo8uro7M44Us0N/Lk8MdAiTeug=;
        fh=fbrq/aKOMrqyeRQGHEMpXbIc42CNb+3Sqz5s7h+7Djc=;
        b=hHOwZ54GMser5YsYw/G3g1+ec956Tck5he8+oyvwc84H8vuZwoEMy7nr8YUong6YcT
         OBDHdbBVEDisofVVoxtzwT5ubEqTHwohIAEVzPegWzSKEDuExNvMsMX5UryQOLBA8/5u
         Y9/MU2cG+TJwlJdUx7CKILVjdXLK/T6gZBZF2uL2JKpvfWv/3szyjh9arXAkkumS2xGR
         dmSSE1xrAYCOVKYjxxX+LuN2dXOmPV5lVdxb1ASDPjmUBEueNXuXmOrf2GJz0fGZGet4
         70U/v3Ae8WzfwY11IgNLgrISUaDRufi83y0U9WN/3SInk8Xgieq1c+O5DCvf4tGNksZR
         t8fA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122420; x=1796727220; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1X/q0uc3uMJsf7Up5Qo8uro7M44Us0N/Lk8MdAiTeug=;
        b=hs2d/DS3PmCrxizfELF8zeeMbeCCqiCHZOfhd2sj3pm/jLImqt9lTw/6FDllFLcinh
         tCr8dsh28skpvmGQVpOhAKGYmCtxEms3b0mmk2C3uo9VmUVEXglttzgw2edPfDp2pB8a
         wVrHPC3sVBwVrO4Q2UbxTUiIK1FBrX/ldwnBRXAaGI9hMKDAel8GGveryfmD5kNEgQUj
         +kiZX2WqYg2U8ByIu+7nZsLElAXfN/oHNuD9JNbjJmr2+Tvt49rpOLxkcrd7usOiZB0e
         MS8Aw7yS+ZCityMPPZShGWXCaQmxE1/0rkVVIiPyNd7VVEHADBSgPXaCC4LlYvjWguun
         c+5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122420; x=1796727220;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1X/q0uc3uMJsf7Up5Qo8uro7M44Us0N/Lk8MdAiTeug=;
        b=Zol8pSxHjAwrpwpY/lFbTLzWXxH+7vEWfF5MvMfRHe9FTY+ISrnIjtiDlGq5rJ8jl6
         LzFfJJboOfiQCGifKbV7dc/2Jm3tE8/QuVqZipnr4sFIV0WTdDv3sLaj/W/DJ/NHlt3g
         uTprBI+/iSUJ5pE5g8v2Zu5zo11NxevhNeRkVivaIU6E/t7vRJfscBIt0ZmDtkzM3Og0
         fkCl0+rITz1zDqOywUCeUgszaUpqqPGwYfy0/+Y5mWCVuJndad2Z0hr25KmGgSuLMKpm
         cayeX4Ay1nEvEuxAbSXEYUyF3hmbvz1QF9VvrBAq9liIxczq8ZgNg1bRGEafGi680Y90
         vN8w==
X-Forwarded-Encrypted: i=1; AL+hErFClc7PvzD8U3ALqQLdd7vPAVaNy/t0qRtkSx7cTUIrN2WvnfqIrKYlGXp2GZHES5LwaT2F1dZ/b2CxwVs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RwqSdH2qtfRbMQtCucYyjIHL4MYLC9CweFzPwcZv4hfsPht+q
	xSt4tVun7nuME6qYAAnTUlJppcZKW6oflQ9kxEeSDCQ0wmiCitFsovGfN6XdD4IwN90SP8sY3z5
	snVP9myvQN2aE8BFebJ8l4ELSGrGfFEM=
X-Gm-Gg: AZFdTZeMIEXzysNgRbadG/C+Pkdj20YoahXHZHScdwJ413L7zOaumG6YHhMjnAXyKnK
	hElOrMUKe7AYoFR7qM3p8jGzl30pKyDW0kPHtG8Msyn0W5YsOdLAkdDoBmrITtTrdzeukF9K9ll
	yiH3Ph43NXUD4pCgXhyWck0h4jJpMdhNWWb8yhQBBdnNbAp8VXqCpQxHkFdMuVndmd0nY9+uCLA
	9VkHGrPgBybbEB6nKovPsbcc9ben8B1nnsLoFD/UE5UevJP3aL7ZOztB9U9m+4o02aIqBC2rESB
	jArnqIs9ow9isnN7tp7SLbigW55BYXllNtZOES+payR2YzmlKCzC6sDZD1yn12PEcjw5qpdoIKF
	ZBL7vM9kSXT0/kZwoVLGtfHGaIx7clfrRhXyEgA==
X-Received: by 2002:a17:90b:3d50:b0:3b4:d312:8fb4 with SMTP id
 98e67ed59e1d1-3b4d31292ebmr26119059a91.43.1796122420493; Tue, 01 Dec 2026
 02:53:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105103125.2727341-1-chunyan.zhang@linux.spacemit.com> <DN70HEN4EFL9.RHMQ0H4T77RG@pigmoral.tech>
In-Reply-To: <DN70HEN4EFL9.RHMQ0H4T77RG@pigmoral.tech>
From: Chunyan Zhang <zhang.lyra@gmail.com>
Date: Tue, 1 Dec 2026 18:53:03 +0800
X-Gm-Features: Aa3M54oKVnFexD_SO-JyNStb9teBHLPXmTkIoUtTyUytHWqkreh3SaqMP6C4ASU
Message-ID: <CAAfSe-uyETDTxp4zyLWbLHAiRhtmz=AR_N3bOPhY_aqA8OYCwQ@mail.gmail.com>
Subject: Re: [PATCH V2] riscv: dts: spacemit: k3: add USB3 port A (DRD) nodes
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: Yixun Lan <dlan@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, spacemit@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Junhui,

On Sun, 29 Nov 2026 at 01:15, Junhui Liu <junhui.liu@pigmoral.tech> wrote:
>
> Hi Chunyan,
>
> Thanks for your work, but I found an issue when testing this patch...
>
> On Thu Nov 5, 2026 at 6:31 PM CST, Chunyan Zhang wrote:
> > Describe the DWC3 controller and its USB 2.0 PHY for USB3 port A
> > of the K3 SoC.
> >
> > Only the U2 lane is described: Port A's SuperSpeed PHY has no driver
> > yet, so the port runs at high-speed (maximum-speed = "high-speed").
> >
> > On the K3 Pico-ITX, Port A is a Type-C connector behind a FUSB301 CC
> > controller, which is not described yet. Nothing configures the
> > FUSB301, so the port relies on its power-on CC mode. Enable Port A
> > with dr_mode = "peripheral"; it is device-only until the CC
> > controller is described.
>
> In my testing, this patch alone does not make the USB gadget work unless
> I manually run the following command after the kernel has booted:
>
>   devmem2 0xcad30040 w 0xA4080401
>
> 0xCAD30040 is a register in Port A's USB3 PHY. It seems that even when
> using only USB2, the USB3 PHY registers still need to be configured,
> so USB3 PHY driver support appears to be needed first for the gadget
> to work properly.

I re-ran it from a clean environment and confirm your finding: with
the DT change alone the
gadget does not enumerate, and writing 0xcad30040 bit[10] by hand makes it work.
So the U2-only description is not self-sufficient, and my earlier test
result was misleading -- I was focused on adb usage. Sorry for the noise.

Please ignore this patch for now.

Thanks,
Chunyan
