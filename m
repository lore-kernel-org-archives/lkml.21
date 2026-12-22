Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983251;
	b=EKiLAEC6Q8NtONP6ALXhQxYYhfARgipTX9DdEPDLXGiQvDu0qxwg/uJIRgPz6tO5rReK
	 wmtZTa2YFE7Uc0f2k4OftqWglqOQ16giOD8rbCy6XrKunpawV7U0nT5vr4C+OK8/NgrpQ
	 1/zCv5lDvUQew2iLaCdfXP3uvdqYIGNHWcDjZQ5igoufbMun+Rixy2aprfMgBCi2956hq
	 9PgslGiR5MVxAOb4Unw1q86yUoGHBaOdMq7yPTyNTq1jUzJfbfZ9cwawoFh8Pb62CjHmX
	 bS+QL7ydXTzXZHbl/cViP+r9vV44jYEeqclzycruFXBmuF4Fv1UVgo6bqeRhAXOEFTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
	b=LSNMXAF+VFZX0BoWvOZzRzZfZvjPYZOY0rQ+dVKpVjtecSBCjDR12Fao/8PV7oOWScOQ
	 zWSQ2X1d8i3dnHh25gd3r1zK07kec9MVZldchSJiGc25pDIwXwN5yvX+VucGppUe6VzB0
	 8Ar1kOlBUHFDCcS9ceQwbq/ZQyprqwwdVp0veBdwGliOfYUt2loMuY6UNLn3I6go70y1+
	 XkadZWKfdRNKr+4iubZGg+IZl+ib3BkBfcRY8bcA808hH/5ITkmPmwY5cuVW7GXRYEWRT
	 mIYuvXqyx/aW3n0lhgAAdx2xgIo1IIYO87gXoYGK8se+TUy89yGKF4sGf7aFr5PXoNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKl9Xu9i;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26471606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26471606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKl9Xu9i
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8a4f9e8dso851725e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983249; x=1798588049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=ZKl9Xu9i0/HRCoAf3McJCowek0D7us4BYn0DI0kHUbEtnvur+RfdaClnA3KQX3FvsD
         8aCFUDnWEPntfV5M3le7zVbj/TgZb2QYIgbvBfb7uhbdk1Nvq48wdpuX3IXyJSihKUiS
         V5/SUj2o4SAN7iakH788575c1m1osIVq8wJ0MqHvkH9kVEgxyHurS/25nDJGpi3R/0j2
         r2Fdyke9033NfQeyuHEQTzYq/BloNtsFkQnoyiJSTAn9Wsj5oElpnl+0caWYhh5v2v/I
         bENRrdhzk1qlN6DPdXMWR8tjJOnb51y7W5oBIgb1SJFllgK5jeFoWOqlui4SwTGEuWAB
         jwFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983249; x=1798588049;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=1yMH8OX/Z2g8z7eVqg1IsMIahQaQJJJXTguhT+fwMcwJb/qKriGDBEpnC7eHGnV9Kc
         fpibsQXunYvhGOEX/rkKFwARsLVUEvPJI+wie4yBpPbj3lptr+OwVgrCzOlQNYNzCcpG
         x9NQEIMCdwikW8pFnr/hgTIVTI6nONMUa6Fn2Arge88F7u+rDtMdZYL6gmn1cyJ++ef3
         IcCHfkmMiID766fpA6R+fRrpyxqb7vi+0ZCEkZnFJ4RTFR7g0gxBMxDElKLYXXtJ0fhs
         cf9uFg29bowgOVT5+YTQvQejayj2QAg68H4nMF3vG5SzTxZysr+nktxfEHoJ7Eb/wH6b
         BjoQ==
X-Forwarded-Encrypted: i=1; AL+hErFdbknOXGPEjv+eLXGNTKEx90Lmzw+wmhkd+pbLi9dDKFO4I/4U9I9itL7EKGaDGJaFNCd9IkLo5AGwBlA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2LTX+5Ke2qYt5RIAPsV3ZNqqNFcZ+IKHbiJUpZNwmjwJzLLXY
	hUyx5v0Nrl6rQB+yDiUk3thIgVEvFCIFIFIIeFq8Cn7iAQbjxWfO8y6w
X-Gm-Gg: AZFdTZdLZi9lvmkZCJB8spD3kQkvTqudMa/o4GhYzV4AnUWU84ooWOI6Yhdle1qjUp8
	NbHxf6iL2BNZKAQZB8oVk2d6PT3fyyYAYFhG7xTKkm+tsKZ/ibbL1KPdnaXjNfO+EiW0nEztQqj
	ZUxAM4gzOKIWUnkeYKSvAOp+9uqpTAkC/w8/Wd1qFU4UJLBw5mMnhZHGbKPEQzF0OJNTZMT/UQw
	PcUJ/SVb60QONotHdUGmgKBPMXCYO6Tv02tuwfpBaanOxwGzOE0rB/1lrOctqCKpP3MsswWG2Qx
	hTfcpr4MoFfVygL49f/ofEfrUmPzp0jyLHEw+EwKHFkdbF7LtEmuh9m6ONwwQAjGt3J4ojtoK7b
	aHK3LtEa+/W5Vll1/hbZEXa9TLd1ZxL3hbJG563azm2Q3zQWM4Wcnzy1fBqOIKMH241BBqjGcib
	Ceh32IYoXsgdLNrZFtNxJvMfWs/TgA9yJA8E3gh14AcE0WUwoGlVe7kQNvYZme/xaiAb5smvi4e
	FI98ELA0y0sxqJeZwOVM0AIO01cvaRE3kJAAss+PfEcfYUvq+YYPN1YqrJZPQWVJFWcSJq6d1CB
	EOqXAmNxT9r/O/ILT5NmCs9v00ljCuc/7p3e/mMQgDhieuks6S+GKq+uSCt+sODpV4swr4LWIJy
	VbQ9OwKsgwbG4oz7mDpJktV6+rbDxjy5RD/Q=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr45476535e9.1.1797983249311;
        Tue, 22 Dec 2026 15:47:29 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm327424765e9.6.2026.12.22.15.47.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 15:47:28 -0800 (PST)
Message-ID: <ccbd5541-f262-4da5-8ff5-0907f39978f9@gmail.com>
Date: Wed, 23 Dec 2026 01:47:24 +0200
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
Subject: Re: [PATCH v4 20/21] arm64: dts: qcom: Add initial Camano dtsi
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Jassi Brar <jassisinghbrar@gmail.com>, Srinivas Kandagatla
 <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>,
 Guru Das Srinagesh <linux@gurudas.dev>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Krzysztof Kozlowski
 <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
 linux-mmc@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retested on a Motorola Edge 50 Pro (SM7550) with this series and the
clk v3 series on next-20261221, using a board file for this phone that
is not posted yet.

Boots to the root filesystem on UFS (HS gear 3, 2 lanes), USB2 gadget
at high speed, cpufreq, 28 thermal zones, ADSP and CDSP start at boot,
modem and WPSS start and stop, suspend to RAM with RTC wake. No
deferred probes. Not tested: display, GPU, audio, camera, Wi-Fi, modem
data, UFS inline crypto.

Tested-by: Andrei-Lucian Bogza <«redacted:secret-source»lucianbogza@gmail.com> # Motorola Edge 50 Pro

My earlier tag was meant for the dtsi and the driver patches. I did not
test the OnePlus Nord CE 4 board file (21/21)
