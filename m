Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124815;
	b=VFkE4Y447rJxMqJeuupuDO4NIVVVPq59GOFzC6TXjZxbGoIoTCsEB9zFOvxdD+BzkCgd
	 L2VUeEmnmZGmN2arrHVvPWtQmEKGbDLoOI/Sqsot1+ayvwB37uDyOK1tbbLfHVjnluRVJ
	 wsFSwfHMnHXsEXhO5X2cFMpnqKhPpG5uG+6tP43z6WRveY5O6i37RFtBd3Yp5KFBnE1no
	 ismsZqOXRDLTD8EOWs2aVQfoge/9o/kBWS11LLKcFikp5rIGk9NgjSO2Mp0VwheTKf/AF
	 zIsbfFUfFNTM2TiD6fZv+fWg1uaveY6fSr/p6b/03ynIwaOrLhzfuQreuLdP55m++Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
	b=3b8bOEusDJZi0oYHufB776MSfzEkVeQRxiYYbx5eIOZJdtNXvcHEgPKCwjgOLBYtRXwK
	 nz9F08QPct6+VcwrPv7fE2R8nVgFJo4JMTyVxYtimb/7mpbGs8ET6MiXneU6trGFajT9v
	 BrS+a18yW95VDkavGgHd1ZsdZFh+rR/mbJS7lIgwIEAEfdIqPZAQoW/NbZiMzS7SQ5goE
	 uZqf7WGDee8BrOPR1KPXr5PKV8eD8/9/4uFLuYCJVPZDnBVsVpbwpBYe3ziDb6I3uMnkb
	 FiDPqAxSi6pAOhJnX0sjVdjAQ2tXuf4GxWIeykJDdTYmwh+QvbEjGvATfXl4VjmxbQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBklurul;
	arc=none smtp.remote-ip=74.125.229.129
Received: from mail-dl2-f1.google.com (mail-dl2-f1.google.com [74.125.229.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932BE606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 932BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBklurul
Received: by mail-dl2-f1.google.com with SMTP id a92af1059eb24-1b56273f6d0so663296c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124815; x=1796729615; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
        b=XBklurul3oJCPjP0n4O9bovzJf7ieWhQh+Tu8awD8vaSRn18LsnQ/xuHVICkUyHO1Q
         OM7P4ofkYoi4shsEVfkkxMwTBUCkfV/w14r91ojf7TuLQ9uBxGPRFWaFgusg2xmM+C5z
         rX0yf5+uXhKFlgoPQ7GaNNP1m0/kDhJ+ibFNYjnF9PeiFqiD1W07xr/lik8tYzf9PyyP
         bG+2zK96j+qOW2r53u4zJ2IEzxDT4JwOC1Bk4oP4OzJ/n9t/7m5HFuUmrb5T9ei/fsIR
         ryrQ3sgLg+J3oDCd+9IQHb57y8kWKhqBDFsyO6DGCtzmI1DmqnjNymMozA1m5A9z4uoc
         8GGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124815; x=1796729615;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
        b=zEcPPq0iuxVMMlDQQPp7dKbUbwi8vbI/S97m4dfxrywRJVstGaF9gxWdJJrrHxaqXy
         MNMBOWerEqsj5ntMbqSiyytzm97ugBaGH5bFLC+S188F0R8mehXp25oAKML4TxdkjN6P
         YKBSPzer1oBSWJHp0wwgH919YHgQicKKNUeM0SIRm1IePJEQ/2fEmD7wVBI3BvaUHSwd
         WqJKK+mcxfh943SsTIW3VTo5MMK7p3IZii3UCB8qtvOG98KlxW6HmMMcPLIIOmDyni+E
         c/thWSxobLddSMobuezgS86xxucjIZqzs38fjoGdHtVd3WoshIXK9Civ7UJPF2ZYgSIY
         SmYw==
X-Forwarded-Encrypted: i=1; AL+hErHggPry4oZRfFS58KwxcK9+cmecIRaLpoEgUIX4gMP6/qYO+iw6X0kJDxlLnjPD6wXX0cFH7O6/MRQ41PU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9car+7tJ5a4ZwFiOkkgNy8FuxQPPnKkA0EgEAITkWerGZz+B4l
	Z/1rW6FlKB2WXfQOQ1PD/dsil+J6ZgAPU6Y/6DP4BCsDS2apWZ/nyvQB
X-Gm-Gg: AZFdTZdeEAF3c/bwn1Am8N11aUYeTIIM4dIB30xGr6C6exnT6zUEhZKFMGnO3bu8T4k
	j2gbBSyDDnTusCXsZAZJZXsbKdtgz546Ef4438huhYsMgdOXP7lDv8s2otiVYRzXth9J1fReFee
	7+HcAyCPSTYLk+x6a7wrMQT1Y3VdEjUpAYynSZNGuX7oxOsnMGGU4OwJntm05CVDqs7RCMmo08a
	K8dQs7jiSPDCQ4adC7OJaw1etk8Gcd91dSHOsyX48pFEX06hUb255MRrt029u/YrdcKVrMN8clA
	8lAAgR689irwjWxKkvTX9xzdKhHTo50BvVXtk3uPMQZQ3iC13Jhw4Gops5nXfrTaoGc/taSIfD5
	8Kn+IVtxj8FQc3NDQcyesN1hRluRJBq3PHkt64XjLl/L0cp/ciocL+hNF1ggn9+ICGPs2mBEQjn
	opcFiA3UcytHytoC7brrPKBTzpHX6Tz4ObcUsD679ila0ih4WKNEu1WtPaFQRZVcbpXg74MZIVD
	axAOytZJjLd/6NtHVtZ4RNuelDW/t11dxxf51/g4A++QKeZwNtWNtJZeRte/sNidX4oJNeTMoqE
	HdivTb76tcNg18meTbvwhPSaZ47C5J4vUVDsMF5J
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr35176350c88.40.1796124814599;
        Tue, 01 Dec 2026 03:33:34 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::206d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm94590564c88.13.2026.12.01.03.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:33:34 -0800 (PST)
Date: Tue, 01 Dec 2026 19:33:30 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: Encrow Thorne <encrow.thorne@linux.spacemit.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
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
 Dmitry Baryshkov <lumag@kernel.org>, James Morris <jmorris@namei.org>,
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 00/16] drm/spacemit: add SpacemiT K3 display support
Message-ID: <9931b8ab-7960-472a-a966-3599e3dce32e@gmail.com>
In-Reply-To: <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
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

Hi Encrow,

On Tue, 01 Dec 2026 09:36:25 +0800, Encrow Thorne wrote:
[...]
> Thanks for v4. I tested the series based on v7.4-rc1 on a K3 CoM260 IFX
> with external DisplayPort monitors.
>
> Normal modesetting and page flipping with modetest work at both
> 1920x1080@60Hz and 3840x2160@60Hz.

Thanks for testing v4. v7.4-rc1 works as a base, although the series
is made on drm-misc-next and applies there directly.

> However, I found a recovery issue with the ViewSonic VX2762-4K-MHDU.
> After disabling the output and allowing the monitor to enter standby,
> the first modetest invocation fails to restore the picture. Terminating
> it and running the same command again succeeds.
[...]
> Could you take a look at handling this transient HPD loss in the
> standby recovery path?

I tried your reproducer on the two monitors I have and cannot
reproduce it. I would be happy to talk with you off the list, to get
your logs and to send you a fix to test.

Cody
