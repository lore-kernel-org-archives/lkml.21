Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124389;
	b=w/QhNnKl2sy+lZcj6frGaaZqaeW2jjdYQq52/6iqjiCpINM8O6NOdochmeVzu43Wul10
	 2LXN/sJKrJMD1OT5LNT8AUpFAeFxkMAUYy2u5yqZxxgixH/bqDt499PBwM4F4yBIVrtz7
	 xcSS25+UuGUig8gJ3TWXpSFEGai6IUGrR9qwHUFehY5dLNNNZ7nPy7Wu/eTma2SsAcGc+
	 lZzSAOFSyd9K3Ca6+UB7OlgIbjen9JM0x7ZiufjpO0m1mZyX08b7VySIodUaQ1xIn297A
	 27WGOxXUWUZnGg3Hm2x7nCdfbyRS63ZveFthrnt50yoUnzXTqGRUJ2xNQkSj83c+ROg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
	b=bE+0WodS2FQDwNyHsk548IJP2DWlMoH4vbgKILVvhQllhlgsEFMEYXHLb++mqUnY+GnY
	 1sXzupUkGJmkpETkTdIXnLCe8u+xJ4imrnxjCb1ajSH/Avs91PHP59Kdcsyb89SGRhMRD
	 QTifezJd7Z8IWpMOSYigaeqUw5GHKHLwmEvXcM+DZ8WMU7C4yzTXQ/hMJ/sKQZUdFP/OE
	 FcVRxHT4a7lOk2qiIb0aQ+XPZ8lL+Vd4Hb6QKhDkfaOxEX5B3nMNiuvcHa0XprX6NL6G5
	 5EujnbTWeJA2e70Qc+25h6biKZnn3/I9EqZuXBwoHhCvQj21L8Yg6inP4A0drHaLN6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEWMP7nx;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83018606A685
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83018606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEWMP7nx
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-19305bcb6d5so1668214c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124388; x=1796729188; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
        b=lEWMP7nxfqMqdfRUPTNquDs8qk8Ah8M53p4opL1jqjykQb20zwtKDrnsQcmbcvoiyx
         Ka9w64OKv4uYrEsiZb4RChuIUWXchDHP45uN1xsErvO06SR2iS1zG7AMTKcsxaWUw4ZQ
         VkAcWy0ifH6xnucCj7ibiaBoZpJpkewcFyK7sTw7P6luKuyqDaxE994sI7aFEMQP9Q0x
         6fSzX+v2scxrYdimJrDbetKTFG2ldRvQI9FRFQgscT/3vvx5a8xuwoZ7/PCLCjrnsbG8
         5bQnRQgS/IQv3/EiCauQD6kWAXxNsOawsb4IWqP9BQHeXxXU0l6hLgOryQvcjpRaglH/
         KlVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124388; x=1796729188;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
        b=jobR19lcyjD+suwJMqslxb9an9NOSJy5iJTTL6kRyRaFAfaL8IzB4beKAEh0WLzcOX
         v3YC6OD2/sBv4Sd7yackoI+U7H4o1UvDc/ME1iUr/+B+eDu8Qs6pt7S2rUHHgWXY5fRN
         oe0VU7HyIliCABsuR8yVycjd8whWxISqMptEDTZp7k8IMyBDNuPynLFwb1sHiHYu1gRp
         /+nvtbvh//lwpwqhXaKu3JLDzx7CEO7vee//fNYE3woGzJuzYD1AEBI09hoatjXxX3jX
         w9czvUyMOBNNu9/8rqCr1jiuKG94HSj0cy2T6WvxDE7XnaWpVzXiX+cF3h/v8Vkqk30P
         RR5A==
X-Forwarded-Encrypted: i=1; AL+hErFcj8h9wD7MJMKn3baGd65jMWfaSeeHWLF6+9FGuIQ/I2L1i0HWFamxnbhg8qSm8zoGM9nKNz+1OMiRG0k=@vger.kernel.org
X-Gm-Message-State: APuU4Z80UTeLhlJ/3L+5jsUysyxS7S2zgN6cEd1t4gGiubxR3nq5uwGO
	+rg8a3pBqbjzfeCWf4+Na34HJXCEhIs7uJnobP9NddG3XgMj59QhDyU+hMs5YQ7sbAzxZavs
X-Gm-Gg: AZFdTZfIKFj9QDpKjHkJeiEglQRsNlNnlNtxmDdPvkfiX5kHEhPAgkMfHKwPldKaOXr
	mpfjfUvWXXUcFOA5/qB+2aYLU7zUhPS8BsxTeFTwTNbj6Rc9Upphm46wPSv0esqR/3gnGqM2psG
	H8wT6qbd2z/QVH3T15xCSvOII1ODs1r8Szj2ftj44Vpc43IsH6jljaZK+PMDEqS6pIXNY/SKv5D
	YSN1zJDvCF1OgCDQfrgs71iScS4JE/mlDV/2uA0g/109Nh8FKgBaI5Si76kKyYRq+mp9zR/CrnE
	F/WM0v6LvdpHFvplgp/ogAIMC6T5iBw+q/jpStSDZar0Ifx5olI+oe+khUcmniPjM/BRVj2k8Sl
	BiXJygEnEfWozJB46phXxiqjpm48tWpOKt2yxhH7mbv1QTe/z7OS6nsGhKEPJavaeSDTB08uzWP
	UYtXUiJQUjBm7TzNiu76Te2tjwHGpQRFAXG9fbmyCqmjg2TsaX0r6Fy1tRTV9Qo3sv9v8pdU8nf
	lQyLm3gW+xILPzwbECI8zzLErUOeWJeVTBbB2As4azCfozcwDAGbHy/Z20bj6LaRzrXdmKm80qt
	q6lCJhjAV/+iyo/FjnibxSn28uY02vbQyWud7zvY
X-Received: by 2002:a05:7022:7e8c:b0:14d:c53a:f6a0 with SMTP id a92af1059eb24-1b55689eb35mr37611278c88.13.1796124387462;
        Tue, 01 Dec 2026 03:26:27 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::206d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm131563263c88.14.2026.12.01.03.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:26:27 -0800 (PST)
Date: Tue, 01 Dec 2026 19:26:24 +0800
Message-ID: <34e2e32da21148891df762ab186d1042.codykang.hk@gmail.com>
From: Cody Kang <codykang.hk@gmail.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
 Michael Turquette <mturquette@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Yao Zi <me@ziyao.cc>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Guodong Xu <docular.xu@gmail.com>, Icenowy Zheng <uwu@icenowy.me>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Sarah Emery <sarah.emery@canonical.com>, Ze Huang <ze.huang@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Cody Kang <codykang@vsit.ai>, James Morris <jmorris@namei.org>,
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 00/16] drm/spacemit: add SpacemiT K3 display support
In-Reply-To: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi all,

On Sun, 29 Nov 2026 20:32:12 +0800, Cody Kang via B4 Relay wrote:
[...]
> Their Tested-by tags were given on v3. Because v4 changes this much, I
> have not carried them over: no patch of v4 has a Tested-by. A retest of
> v4 would be very welcome.

For those who want to test, v4 is available as a git branch:

  https://github.com/OpenHOX/linux/tree/k3-display-v4-test

The branch is drm-misc-next (5ce32a0c94a8) plus:

- the 16 patches of this series, as posted
- the clock patch that Jerome Brunet applied to clk-spacemit (patch 6
  of v3), which the display needs at run time
- three commits that enable the eDP panel of the Pico-ITX, which is
  not inclded in this series.

The test cases I run on the Pico-ITX and the CoM260-IFX, with example
commands and what to expect from each, are here:

  https://gist.github.com/codykang-dev/8289822363ed977d18aa4e7cc1e6f5c3

Cody
