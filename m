Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796765325;
	b=UIf+rAZwBvNc+1PDHeWK6qjn5A9oOUM3c4S7sWWWux0q3ZDI06n1nC59b+7Jc9xZnFyD
	 As5oLe9Scp56WOC3QyHlUDUNENfdum0VTA+2x/3hVaYwuf0cPvDLIdscekM8670bOSN38
	 vuZLgoAwnDdnhAF4ACqgbKIKwNzZIZtpQ3P+qeIpk1MQ8VElxtt2qZbMrbzgYN8mJcF8U
	 HgbjFTMzIN6w+RaqIJUAbeqvTyN4OQbRHo7bYoRXNsOKaO8WlFtyUVLyXkQDMONsImRaq
	 Mhvo/PFyM7Z/Qu2WfbHtvqslH+shQNpHfZrGtSIpsR12k7P53AfXUeXvRoRMWgw9HXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sngdQphpNJIYyRvuNrRFuc8zklR1/PJzhskjcQ9jDYE=;
	b=1SPh1pkrGvvl3lZ1on6m2U/YnBSm84LUnwl7pFMFWYCuUhbBWnQcgA7sQCbKS+JfmPRM
	 q0xZxk++3CNei49SzTu2bMJdJd8GlRZBn17VycR7J73qTkiCorYAIByzK70dkJUdfUB4f
	 PhtLgjvcX+lXBXmFkI2z1tsxHoTdQJCC7J4c0vfR+FKow8+iF4lmJAN1Kt5dzMCXyTw4h
	 IOPIDuY5laWYNz+ms8XEhoRW6Ewk47PWKHxj27YENbOanFknt6mVeSG1MLVUt+x9QmV1X
	 8kXXFXF4ZbFNQb8WTvbaiJQCcD3zPgk7BcUxGaRzy1V0qICCaX2pXP6skBa/O5Luu4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tg7BjF0M;
	arc=fail smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D59606A688
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1D59606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tg7BjF0M
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5545be0390so12904866b.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:28:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765323; cv=none;
        d=google.com; s=arc-20260327;
        b=lpn9SpYbBxABxBrYVqttOxGV3hKCW+iaJ4/CHZBCese7ChLDi2Io+Wv6xuSPviyx9p
         0P0PSHvZkItUVrUnN0uaPykuvBUXyxFnxKOoqHx69d5autb44+4w/iekAcVVL9JPmMOr
         9Bc7VYNFTbQ83A5E829VHP20U4Ji+yXdiDO8AHHAZ0/Z8Lg7r5WYjwh0/tiBGVBqmwOt
         4yM5ITenQ++pDKlsLDSpu+hCx2VEpqr0jLCLztDpm5De0Efk6I3UZM/kuIOCP9enrVGz
         sXViAfxXoS86mZ03YggajYOJxkkn4dNdIHIgxaO2WE01BUqU40KJ+ZLxF5rrlMN3vWkw
         zwKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=sngdQphpNJIYyRvuNrRFuc8zklR1/PJzhskjcQ9jDYE=;
        fh=7jmWCUdjs5hQJkqOBPFb1BrEWCj9H+dtcmAyaYt25kw=;
        b=hpT23lhcBeNlFcoB3GFcto3PLDEietanyN0QZ6erBWoOyKJ+NYE87wK/ykKfXaxkPM
         Vss/gikgSpVy9fIJGYkC8DuSHTesJfOidALSQVXUFdMLd+DKzwMe3hWn2i6ubL1wMFrA
         C4kEwXl59cDm8//Lwyetw1FaLxQL+HllNvi2ciPM3ilQhyiYlJhDkKDYX8V4pqJz7xxy
         kE8FHzI9C5hYaVz91/Hzz+mDQ09fuCSNIci/UEkbhNRVONHoAYd5pYtYh+hSY+G0LvI1
         yxTLBmprxGwc38EEitdKsZuw4VFIij9W1Lqm/oJsiYGtJDf14fWYixnqfPsxhrG/CJq1
         KNeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796765323; x=1797370123; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sngdQphpNJIYyRvuNrRFuc8zklR1/PJzhskjcQ9jDYE=;
        b=Tg7BjF0MpkiE5gHkYBt9dpBAEhyLJ5KnrYN5ir72chQhjPaftgtVnDquGeiEkJqqCs
         0Gn9BnL5QXRzNedsQjXB00O29Ms6Elu/muMB3cBQmK8bT/9FWStn/AwA2s+mDIEcKrEI
         ANa4zPmnY4dND6Ub5jn+51OXCijT9IYjbrtqW11QahVdUrUU3JRKW5Jr9zvZ0v88kZHM
         2S+tVJU9G7ft1kUeLtg944DoNFS7DsLUyz7KJRPRyjDn9+4u2quh6BdeO7JGKf/N/mwY
         F9gYHXarEINHhbPMSPsMe2gZRter1XfHAkWjxL2MzWEikhUqmJwJ5QsAJvY98U+xV0pM
         tefw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765323; x=1797370123;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sngdQphpNJIYyRvuNrRFuc8zklR1/PJzhskjcQ9jDYE=;
        b=MentNecMehOa1pihpLoxlZ2DL6KQZ0ZQe61ybCgv5j95yDF0ov7hpXzi71gf53DrD2
         i8Uu7YWca9eZ2+lv+vveWamkmSl/CyFcX+R+PYvTV220AKiv6IW3As/K2uu2ui6fV6Rp
         Tskry9oahXocOsxftGgWcY0mHK0ZK8I7vrzM9NSTkXKMQBQTDRN+u9jABJetIdrD775j
         QdoJiFBr7MNvG+CC9R8NGVbsumL/1KVk4+cI7lJ058wBvSZa9sMp8f7mFNOZFN/gA9qH
         uRg/ZCgsTmPbR2j3E2qBoqpywNf0D9C0C1s/xtfAGFjLLhUDiXFtqgNbgL0z89EUE6pi
         W0pQ==
X-Forwarded-Encrypted: i=1; AL+hErFnLvypRvg74VDfYsza7SBIb2TBv07LhS7fzCiy29XfeL25/vJp5k3T6DzJgW+1ZS8gcH6arpxj+j7V0n4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pyloWW8LwC44y30giVbOEGp8h8KDrMZ3nmlpsb/0FfzATVysx
	4gBNPY+qDUxMkn9PXvUoodg4JYZsZ4YqQK/TwbBVu/0fDjm8D0cwiP5UO4Md0hR3QvaoP4Ijh2H
	xNn248FhVWFOsPArVScTuuIj5D5Rafv4=
X-Gm-Gg: AZFdTZdcKOL69b2mzY+UtkFth0B8RayxCnqEbfUixK+B+GQKVM08SuUT73+e8RPAcAp
	CyVjDJ9t1ybC4V0JERbkmslUTL8AhHGjtWb2l/Dee5beXKcRGiNuPEv4Fhq/LuYKJrG5u+CEL1L
	igMM8Hlb5iTIG6omwIxAyB7tEysPowX0zsMNta+5rRD1SohAYjGUTXiCi4X0anqw3P9Ao4cTccE
	supMLikRmdEIaaGR/LGsZ9BqAdgrkbN1mjhUEoSucehjSk7Mc7tTLKxufk8BVaxHCrT4XdnhyVS
	zGikMsYvVN/pQ/3EDwEaEJQL5RsWvjpf63fBSCYsEw6vnJZsG7d8NNCO6a6JLRkI/ncdk7L0k3f
	jNUmCibGlQU6j/y/9OHktxgFCmZ5LZaFGBYPJmayGXHdKPmmvt2YEJo7LiA==
X-Received: by 2002:a17:906:d54f:b0:c53:c75d:762f with SMTP id
 a640c23a62f3a-c55966f0823mr49311966b.43.1796765322958; Tue, 08 Dec 2026
 13:28:42 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 13:28:40 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: geocausa@gmail.com
In-Reply-To: <101a2b35-5bcf-48c3-b862-6cd703c67d76@oss.qualcomm.com>
References: <20261017040529.3832120-1-anusha.nandi@oss.qualcomm.com>
 <20261017104853.148839-1-geocausa@gmail.com> <101a2b35-5bcf-48c3-b862-6cd703c67d76@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:28:40 -0800
X-Gm-Features: Aa3M54oHd67J5rvSW47qCYoS9wZDgceqTi6id0eLmWC4alCjjNQd9mWBK9MghnM
Message-ID: <CA+7HbhLVV6J4nyU=uLAXG3H_OC_3n4Q4sXvZnqmDk=Cd_J7dhw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: configure C-PHY in the new csiphy_stream_on()
To: anusha.nandi@oss.qualcomm.com
Cc: david@ixit.cz, andersson@kernel.org, konradybcio@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, bod@kernel.org, 
	vladimir.zapolskiy@linaro.org, loic.poulain@oss.qualcomm.com, 
	mchehab@kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, gjorgji.rosikopulos@oss.qualcomm.com, 
	jigarkumar.zala@oss.qualcomm.com, hariram.purushothaman@oss.qualcomm.com, 
	akapatra@quicinc.com, bryan.odonoghue@linaro.org, linux-media@vger.kernel.org, 
	krzysztof.kozlowski@oss.qualcomm.com, daniel@quora.org, 
	konrad.dybcio@oss.qualcomm.com, alex.vinarskis@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Anusha,

Thanks for taking a look at the C-PHY fixes in October. Is there a
current revision of the series you'd like me to test on the Snapdragon
Surface Pro 11 (X1E80100)?

In my earlier tests the front IMX681 captured 3844x2640 RAW10 once
CSID-680 selected C-PHY, and the rear OV13858 still captured over
D-PHY. I also verified that the 1.2 GHz V4L2 link frequency corresponds
to 2.4 Gsym/s on this sensor. The Windows sensor configuration and
live register trace agreed on that rate, and capture worked with
those values on Linux.

If you point me at the revision and its base, I can retest the front
camera and check that rear capture still works.

Thanks,
George

On Thu, 22 Oct 2026 17:52:53 -0700, Anusha Arun Nandi
<anusha.nandi@oss.qualcomm.com> wrote:
> Hi George,
>
> Thank you for bringing this up. This will be rectified in the next series.
> Overlooked this.
>
> Regards,
> Anusha
>
> On 10/17/2026 3:48 AM, George Neacsu wrote:
> > Hi Anusha,
> >
> > One units issue showed up while testing this on X1E80100.
> >
> > camss_get_link_freq(..., cphy=true) returns the V4L2 C-PHY link
> > frequency. The media documentation defines link frequency as the bus
> > frequency, explicitly not the symbol rate; its C-PHY pixel-rate formula
> > also has the factor of two that makes the C-PHY symbol rate twice the
> > V4L2 link frequency.
> >
> > For the SP11 IMX681, the exact Windows/QTI sensor mode programs PLL2
> > for a 2.400 Gsym/s C-PHY rate (19.2 MHz * 375 / 3). The same 68-write
> > mode programming was also observed live under KD on this machine.
> > camss_get_link_freq() returns the corresponding 1.200 GHz V4L2 link
> > frequency.
> >
> > phy_mipi_cphy_get_default_config_for_hsclk() takes the high-speed symbol
> > rate, so passing link_freq directly here fills hs_clk_rate with
> > 1.2 Gsym/s rather than 2.4 Gsym/s. I think this wants:
> >
> >     phy_mipi_cphy_get_default_config_for_hsclk((u64)link_freq * 2,
> >                                                 num_lanes, cphy_cfg);
> >
> > I instrumented that path on X1E and get link=1200000000 Hz and
> > symbol=2400000000 sym/s. Capture succeeds with those values.
> >
> > The qcom provider then needs to keep those units distinct too; I have a
> > separate comment on that patch.
> >
> > Thanks,
> > George
