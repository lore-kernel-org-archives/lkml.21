Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702673;
	b=PPvj//T/axPX+O8cRxTFBrdc9AHcxxV8inlqBA5hyvEsRI1o9bfut/I5uuw2iTK8W3lt
	 vvb19Ap07ScN3CeMRKRHG1GmQ9+ZxpNWjomCdhJGnL+0cKatORrc23sQ8rjKpTXb3ddd6
	 m2BSS9gxVhEfzrM4xGzlnQuaCtwSvwYumdpATonva7YRCLIvJZyjUyKXPl2jIUEJQhEfc
	 Vamc0QRBGLUKUCSbfO/sg5lFCp47wEJZChL2C4zbuRJnUK8yg7kNbRdBijOadI6rwUQ/H
	 nJgBN8V8/GTSMu27PkmlRU5YMwY+RIF1u+/kCtmk3Ft4MMfAItNg3M0UbD1+8WwyeeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dTl4BhmcuoGrZ3IkwwyDk67hpRi3iCoxGcKBoTFMb6Y=;
	b=KFs9w00D8fxe759+b+FrSIx1srWaQAELJJ6vanGxxnWrJROyAqcEhWAI6Q0DsVKjuOjc
	 tT12PNNi84/kPwI8/lp06RcsqE8hiKUp38iX6wPy7BBDR/ge+FXmHKVDiDC+9bHQZN+tx
	 ZwS/R9qOD+5FARz1BnSDfyHRyHpIYu10Zf2vxE7F6eHlrd1EuQELdOKMUMQlCHEFL23Vz
	 r3epA4H/67/pO7CXUJXLXaK1ZoiZviFxifFepSPMRUqoSScl6/uAfJt0RzgC3sgEPnFfg
	 y+blzdkwg8nJzaraKRMv1EFe77wOlLUWIgdYche2aEMlsmsaWBiDI/9qrAuQ7GOe6CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3YITavP;
	arc=none smtp.remote-ip=74.125.225.75
Received: from mail-wr2-f11.google.com (mail-wr2-f11.google.com [74.125.225.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8888E606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8888E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3YITavP
Received: by mail-wr2-f11.google.com with SMTP id ffacd0b85a97d-4ef58c0a9c0so92114f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702672; x=1798307472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dTl4BhmcuoGrZ3IkwwyDk67hpRi3iCoxGcKBoTFMb6Y=;
        b=P3YITavPBonrMAeL99etNb5yXsVveyES8kq+bJH9QkZM1BvK0XoTdWpfMxxHREE8tV
         yH+t5U0Ps0y4w67JV/2R/LP3dEbGP394AH3xzXcCHwh3pCvmF6o+Ak35uOwQ8nh9ccqi
         nu7mSFiOonf/sV3HGTR9XTjvJ20E7ird18G14HlVkYS8wjCzcEGWa1cbycx7kJFXc5Ck
         b6cyUx1r3W7GJTWODHB1DUJbzCK30EexrYFw3sZ3Lh6fAycXLzthsWWoyUrXKi6aWJ22
         /kXsNqTSjSGsqqNEoPY7JWWyZaIQgixlJjrjXvBWnH3kxh2cfI/OI2janh6Tsxo9oO2u
         is3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702672; x=1798307472;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTl4BhmcuoGrZ3IkwwyDk67hpRi3iCoxGcKBoTFMb6Y=;
        b=Q7HLnMZNG4yjqjSQ14wZJUzisiYFYaBRBn61wHKwCh80O7i+F1xnUIBnnd3TITWrhX
         qiLfKZqu6fAWHkurs8G497hHcVba4N3/knd1DLjPYZkzedW5LAeB54rQCu1GqZ91IHEM
         OVmOTvkb65xvaM3LhWcGvWrNcLPkVUOsM31SLgecu/0b6m3sF+7rRQ5ztfkFbqgSVbnC
         QPhVZjqab2yQoywOAOK8dyABwNLRvBLxEwWcRUrLGyle8bmVUkPHKaCUUJvRh20an8e0
         chZD7jFvAnYqZbLSr3VyXlSaMQZSHJk0ctY/lSVRaXGaoHLHrvEUtdQ4Nzdoc6aP70uT
         YQlw==
X-Forwarded-Encrypted: i=1; AL+hErHgzJOitjMsPZfqAeJBd8GSppFkxUplU+GZKHs7If7lzT20llc26K7LpuRRqrZomj4zhAwnMOY1//urKgo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3ti3IyKbouD1HZebcPJWnTi///oV1GYl6phYcA92/w5uPA3gR
	mv9ZVrS4WvSPlCxj85lk+NfBMg6TERLhqPY+Uec2PpgITJQCcrgd5z7/
X-Gm-Gg: AZFdTZfKtUmuoST32IDp1ZAGRmpv0zNXpzpzjZ4qo6sRtgNmj5642uEH7vakpm3Tuf6
	G/BSHIGh+zhNmodUwNzryoGwFmJITCvsB1KNrkHF9e1QJmdzw+iVqIOxugO0/WZ/YuJL+cfwJYC
	96S/S/xIL7ET5KERLyx6i6tB9KoYoiqGOhrOJIzfPUNy/fNYAUC35bSO/LPMzNFxgC5OFLm0okL
	5+Bj4MLI2dgbGPYjCDKQPSbe9RLImVaLp2zHgG5hRrYRmzGivdR6Yv6DBW+yoGlX56cA8PsQJNN
	7FTnXwudFS6kEV6ht3/ugyPKWCXCsGaXP1Es/g9+IKCRDnWAQUKjVi+4DUBxPk/1PMFAkSvzaV9
	flEeQYWU1jQ2uJhw02iw+AMxCf4c8UeN01V6kRrg5fl8YLKfQGp51bBmh4UMgmMuOrz+INhkzXs
	CgtgRJXII6aFUw3EsGeon4wBxWwq6BPjVLgTm2I34h2D07c0jobgGSMkzVpw0fk7WIyf9a8kr4G
	6cvPQzAl/gBPISI8xrtUkfjxS8yaYkEiaDpVCTt6Aa4NDM6m6FISWk/kgqow0pk3SEvpIT35RXA
	iDwPj+AgZ47eMNvMLTTva0HBn7upf0fUW6PwcB7OtM81U1vlXVbsLv61BQ==
X-Received: by 2002:a05:600c:470a:b0:4bc:3081:996 with SMTP id 5b1f17b1804b1-4bdb28b5c14mr39403105e9.25.1797702671736;
        Sat, 19 Dec 2026 09:51:11 -0800 (PST)
Received: from [192.168.1.11] ([31.94.22.200])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm84637525e9.7.2026.12.19.09.51.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 09:51:11 -0800 (PST)
Message-ID: <b8af5c86-09e4-4d00-a48d-2955922d13a8@gmail.com>
Date: Sat, 19 Dec 2026 17:51:09 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/3] drm/amd: Enable 2x1 tiled display support on Apple
 Intel Retina iMacs (S3 resume leaves the secondary tile unlatched)
To: Garrett Mesmer <dev@garrettmesmer.com>, alexander.deucher@amd.com
Cc: airlied@gmail.com, amd-gfx@lists.freedesktop.org,
 christian.koenig@amd.com, dri-devel@lists.freedesktop.org,
 harry.wentland@amd.com, linux-kernel@vger.kernel.org,
 mario.limonciello@amd.com, simona@ffwll.ch, siqueira@igalia.com,
 sunpeng.li@amd.com
References: <20261214001317.461407-1-dev@garrettmesmer.com>
 <20261216031021.444381-1-dev@garrettmesmer.com>
Content-Language: en-US
From: Richard Lane <richardlanedev@gmail.com>
In-Reply-To: <20261216031021.444381-1-dev@garrettmesmer.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Garrett,

I couldn't reproduce your S3 resume problem in Ubuntu (auto-suspend, confirmed
[deep] sleep) on an Apple iMac 17,1 (same as yours except with a M395x GPU).
I don't think this is due to the DCE 6/DCE 10 difference. I think you are
triggering suspend from the terminal as when I use
echo mem | sudo tee /sys/power/state to suspend I can reproduce your problem.
However the normal user behaviour of allowing Ubuntu to automatically suspend,
or selecting suspend from Quick Settings brings up both tiles correctly on wake.

I think your patch should be considered as a follow up to support desktops
/compositors that don't DPMS-off monitors before suspend. Also as you note,
currently there aren't any desktops other than Gnome that support tiled
displays. 

Richard

On 16/12/2026 03:10, Garrett Mesmer wrote:
> Hi Richard and Alex,
> 
> Following up on my report, I have now tested on mainline. The S3 resume
> problem reproduces on mainline without my change, and goes away with it.
> 
> I built on the latest mainline commit at the time of writing (0c96cc29d540
> (7.4.0-rc7)) plus v5 1/3-3/3, which applied without conflicts. Kernel
> config taken from Ubuntu 26.04's.
> 
> Without my change, the first S3 resume left the panel stretched. 0x4F1
> reads 0 on the root link and the secondary's AUX does not answer. 12x
> "dpcd_set_link_settings ... failed" plus "enabling link 1 failed: 15". This
> matches what I saw on 7.0.0-48.
> 
> With the change from my previous mail, the issue is resolved.
> 
> Thanks,
> Garrett

