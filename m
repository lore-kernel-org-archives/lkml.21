Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798315595;
	b=x/RhnCOXeCYSh9EhS6gAMtYVGZKgLtNDe3qCbthSOE+0n4XT6IXf4Ye8vCBEJ9TBM+G8
	 2SBaBn6nF5/YhLVWmkqmquQd25FzhGuvpKUcAJ2om4BhXUUJDNjFCJs55cSV25JtNRIax
	 5nZu6s6biy4wsCCFwh1Efju7lbPloEuLQmhI87vpWbBsXwmGe4amX1ektlsP+f63hnaI4
	 +1BtsSSUr/AY88VPf3tFBw44JepV2NoKHfKplooy05yI+M4w5Y/IkhbTeosBCz+f1mOdS
	 UuQOwV4b4VGFWqfW7DeNCSBWrBYyDJO7m+rCdJXY6inkRSeNY1RMy8HLSzIUoWES4Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798315595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=pDBc0GVQ1mLS/Hb4JlCX6A0/qpT5R/TO6hgo3SS1+IY=;
	b=0mFhsRoDYr5f9L/W+q3qETwetfs1GKjTNV/yPQlJrFUEa42PWr/dDetgqm+jiyXNw/3q
	 FROz0wQJQ1WO71Irq97eVPMLnskMDclOdD/u3K/6iD+aheZNLwt9VGVjcU+r6Io+oXniL
	 VtNEYzjPczvSByFOD7t3sQ3Q1Q/IDiDqWBYw7cpgJKZTaXlCn8dUROWdrYYW2RKJvyIvM
	 JMmJrDrCa5Mwl34wXFd65vv5e5MVun/Z/WTMcbRC5xi2u4cUgorg/G2FnVn0ANxXCPyxp
	 nN4fs71NsS07S7kYNc5IiefvzWHeqPsNvmcc7YEIAFs40QiD4uz3qkE8RbIclQ4CELA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OZOgfL6u;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79799606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79799606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OZOgfL6u
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso1118401a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798315593; x=1798920393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pDBc0GVQ1mLS/Hb4JlCX6A0/qpT5R/TO6hgo3SS1+IY=;
        b=OZOgfL6u3ctvtr30X5huggW8ZpWWtV/rNKxDy2RhOCfAZ3Yuk+jdgngd59GXJagMnT
         4683x+pu4qP7XTQNJJh2W6VzvYGfHavJ28L4fv8jAz3BvMSLXdr5lFaJBYC89dAUQABF
         NDvEAT0y9pFnfCrZu9R32pXKFElbnr4VsozAD0yxwRDNRcrsMKuDjkzxvPc5kbye0Kjg
         jALiDggBSL1ebk2PIJbc+WZWs+DQCCnPnDIZsB2QdIYOYUOSI9K23V40BeM16B+zwRZF
         d8/fvYeUfHH92ehPgQjjZMgUS9kNfVRCTc3ojqHKcs9YQwKeDdD3/mquf99YlCZyH127
         Gu1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798315593; x=1798920393;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pDBc0GVQ1mLS/Hb4JlCX6A0/qpT5R/TO6hgo3SS1+IY=;
        b=rjTqwOUrOlVvn7n4XVjLLgWObUdCv+zkXTspA3F7T3Lbn6p/CjlGbL9rsOk6Gqisyw
         NDePMPVr0rxopwvGuPxjZB1KM9nbAnHBw/UNSzP4djeXBFFSeLbeSd3XTzJWwg3/6sPN
         zm7mae+LFYcm1mM0104RVNRTA0f5G0TtTw2mqHJP03Vja7ASKPVf9/zTgp6kcTcm2z46
         ah59DY/yFPDc37OjCTKlfxbIGruOEdnk8CPLPVnEaZQ3AbIGBEyu26TUmPPKl7Wqxsq0
         Ssse19xR2F5GWXRSET2CS9PZ/HCM7TDflyYU51zJhESi7YU/4NfgmXVuaO7dDZ4NEHcE
         DBEw==
X-Forwarded-Encrypted: i=1; AL+hErFa4xkRyHMK0usdfgucggbuTLRwmAtNfmGrCsRZmmxZKsguoSomabIvahklSSo/fmw7a0tJygwvrzsIuEk=@vger.kernel.org
X-Gm-Message-State: AB4q+uENtX3sZYr38aSEREhxCVpOVfhRrfacvH2Q49Xv4g6F6l4S+7RD
	AUmDyxd3vtF49lWup1quD3u0TKvOo5n+tmUg/s1xH4DLJw9fPUg74bJFmqwvEjI0Rw==
X-Gm-Gg: AZFdTZf7M+IlHILSs9RqfMkFm9p16A+8I0wG42qbQ8vjHCx8JAbspuydwEtB+SOL4Gz
	zeanEaEXWIfNmwqgeZBFGUV7KBIjaqubKsEN6f0gwCVaxOjJFtdGLpOhmpgbszMYjzSGiAHFMqq
	Lg8pbRs1KdFOly61jfXTd/vTywpdsS7JAbnzkLYCl+xktjptYSfXJPq6kxhOzgLRecfj37RSp9f
	EnlLmZdhLRYevAPaty6TwPTD9hUvo12Y3GHaVMW0VyqLI7CLnWhyh9um/FlKeKSsKZOa4KI2CXa
	0MDPa1gXbRwwlpKuA9A7CCfpag2wEwrnmwOIml8rE6tyg5XTTBXb8k1VhzWXK9pXbfnRxKetxU/
	eFedoNMtYZgf5uVxPULPpKOEHVdWe6f/3bk8I/vtzOF5+KRpNB3h5fXPkb5Y0Y5+OP6w2GFEAuV
	GAQIr71LlVJdGb7Tk2vs2Tyy9wYahIJh1XZ7RUpEFTduVRM+A6oO8hFgnTXsqbBAkJOew1k2oE2
	6JcK2GDMuMPX+vVL/4GPRXYjl1WcwKhEZqcAL+eUWd7u+9mougLSa+bA7vzIAJiw/oNXJaTE8+J
	sarpSHBkgyb8Vz+4u6g1DpB/7lEB4UOjqkQ/UdVMIuyEUfI1TwqQNBjsxUs/r0zIHK3yVU5lpk2
	zmG193IqyQVCy0iNQsINhSMf29bPV2/Y2o16+f5fEOsnqaalmb1BZel9b20EI53rwD1VYE2lqCY
	pLOhedOBLyh9cxdGCcg/S30TbAQZoB2pmbhjYPWd7cNcGlCvTgWF8xlFfMh8vGVm1dHFvAnfy62
	tW5aqTDPOUouJ4NmSGvsZorrfXEyJhuC5/MVDLBrHssdB7amfbBaWMj36pxRoJO+sSSLHsSJ7EJ
	cYJBo2vrrJ1paz+YlMEZl5b6LCeNlq0Ll3b0jFlZ/VcjMmfahQVIDNXsu4eEBsrDnsR2tqkxy06
	M
X-Received: by 2002:a05:6402:1ece:b0:6d0:b84e:2dd2 with SMTP id 4fb4d7f45d1cf-6d2fff908a4mr8571381a12.33.1798315592732;
        Sat, 26 Dec 2026 12:06:32 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2f20eaff2sm4584347a12.31.2026.12.26.12.06.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:06:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Lachlan Hodges <lachlan.hodges@morsemicro.com>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org, quic_msinada@quicinc.com, sven@narfation.org, quic_murugana@quicinc.com, slakkavalli@datto.com, karthikeyan.periyasamy@oss.qualcomm.com, quic_rgnanase@quicinc.com, kvalo@kernel.org, quic_mpubbise@quicinc.com, quic_pradeepc@quicinc.com, quic_jouni@quicinc.com, quic_vnaralas@quicinc.com, quic_rdevanat@quicinc.com, quic_sidhanta@quicinc.com, vasanthakumar.thiagarajan@oss.qualcomm.com, sriram.ramachandran@oss.qualcomm.com, baochen.qiang@oss.qualcomm.com, gsustek@gmail.com, john@phrozen.org
Subject: Re: [PATCH ath-next RESEND 00/12] wifi: ath11k, ath12k: HTT statistics fixes
In-Reply-To: <p3szpysmmd2cwvlwzbb5s7tocpfvhsbotofcwddweou36qvq2e@rgymlhjewe5t>
References: <cover.1798028779.git.julius@bairaktaris.de> <p3szpysmmd2cwvlwzbb5s7tocpfvhsbotofcwddweou36qvq2e@rgymlhjewe5t>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:06:23 +0100
Message-ID: <20261224-00-lachlan-julius@bairaktaris.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hi Lachlan,

> You currently have 264 pending patches on patchwork, and 150 have been
> sent in the last ~2 days. [...] I would suggest slowing down, nobody can
> review at the rate you are posting and you are spamming the list
> daily at this point.

Some background on where they come from: I maintain an OpenWrt fork,
ppe-nss [1], for Qualcomm IPQ807x routers. The fixes and improvements
that come out of that work I send upstream instead of keeping them in
the fork.

The new series of the last two days came out of adding AP_VLAN support
to ath11k:

- the feature itself: "wifi: ath11k: support AP_VLAN, and encapsulation
offload beyond it" and "wifi: mac80211: hardware group keys for AP_VLAN
interfaces"
- bugs I found while working on it: "RX fixes, part 2", "HTT statistics
fixes", "monitor mode fixes and filter flags", "capability fixes",
"channel switch, radar and cooling device fixes", "keep settings over a
firmware restart" and "wifi: cfg80211: fix the per-TID rate and a
background CAC race"

Most of the others are new versions of series that were already on the
list. Answering Sashiko accounts for a lot of that traffic.

To shorten the queue I am withdrawing about 80 of the pending patches
today.

I know that this is a lot to review, and nobody needs to look at it over
the holidays.

[1] https://github.com/JuliusBairaktaris/openwrt-ppe-nss

Julius
