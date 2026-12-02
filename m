Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211707;
	b=QgpBK+d9nTeLyKzbIK7zYU2Iigtt8ShK1KbXkj9rA5d5ln7J/M6JEFWiFwZy85WjoGC9
	 kMZfZUspClsoV7TEtHxTyPu2BAEETB+KPWSzQT35gNM7HHIS6EXIlcVly4IUoYvJm1cgF
	 duotci0lb9p6QPbrA5ka2sknIAwLvfxLw7f22qrkV48knJEFUXPc1W6poSHGcFP4mgwJi
	 GDocnOEc3ll+Z9dra93CA29dfyFbHSmw+kSnQ+iTUd7hIwkaLEgrJFql2Jkwy+6yNmle8
	 j6X7pwx2z8hAercVqY/9n307LACvk7nbtlyUSvNka7uXAvAW9ReEbM35pTy15IxQjGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=X56bzjTqyGmZuluCEVMYXskdJ0C3OmvHEUgFFRTsorQ=;
	b=zQoAE4z+yDq+zPaxlhM8BrxeYUYWu9Xdz5pBqiD6uQGpbM50KVFE0AUQmQ4hagHMkIAK
	 sKzM/z1ZZRrHYGOhqNLWMd3JdDITbwMqIZKQftn4a6lt/tmawf6XvRA+JZPqrkybGsDqc
	 eZjOLMTyojCPht997F/EdQ+wUBfHGYphloZ3DNUJbjCNtoMJVLkuqLta9TtruRrVxmbOk
	 uDMEHhByB0jdO4A7wntEm1ANflpb16VX2JhA26CWUPm7YDt9KiC2WI/xupa3fzAO5v2vY
	 QW2sQTdJxTPHAblvCcT6nwPPppMnV9XPydqHdOw1EFHmNdMuSXnRgHjw2OeQ+Q5a7QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKKpWRet;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F218E606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F218E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKKpWRet
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so2320595a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:41:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211706; x=1796816506; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X56bzjTqyGmZuluCEVMYXskdJ0C3OmvHEUgFFRTsorQ=;
        b=mKKpWRetPb+7Ne/vvUnWc3n/H6QLGv69qvRkkvoFlPP46CBy8MV1qcDHFSXakHCrYP
         cOTx2Wks790HrxfL0gu+0Pm4jnnc89/3VptLK4tqWuP7TItekUKNLpU664edpPFBJn/9
         mmlB+CU7VdvfGs95JNmwVHoAojXCA/A86N11oauTphzqh1HnvLuMEcEum5p6b81GE9hJ
         m00aWrYrgZbLxDkUQBIQSg9CHehpm3qOWq6MMRqCsVIwzvP1Kbe4xxCOSPLQImptydaU
         LwmkQhQXS0jjrSHH4PnkM8ckFrR+JpPnR3lmX7O6O+UevLrIKrgWS3Li22KXuQvJJxuY
         YMWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211706; x=1796816506;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X56bzjTqyGmZuluCEVMYXskdJ0C3OmvHEUgFFRTsorQ=;
        b=dAOtpYBjDkguK1ow5RgKNtP9KbIy7zuPDo69w2cKEuqVoi+QzQzNHayJQi0Ryv87uR
         X3ghl9d//o2SFg5/M52t0V/MzP5boqfo7xgWQ/Nobm28qREKU54GjNUim5J24NCHNECP
         D3JsplEbV8g3jLITjNrFDU7riCnHMCKTQNhg1qq0ZdoG2bbBRnkL9g1Ee+Ae8l+3VEvM
         elYIxxsfi3qFPlxgxc/pbK9JmDmAFrSqvXzswIpJ5BEo9ClYwGpcCZihBthWLmV3h1KV
         QOGvKh6uPxGW/zF4z5HUEKws8tE5AtdPyEIaqUdp88/v1+yR3ltlFNoFcDFd6VeAaAiX
         tIGQ==
X-Forwarded-Encrypted: i=1; AL+hErGRwvY3EwFMQrl4lXHRzlhfvWRSnxkXTvkvZhPSaJYMZohQzyLhWmkM2kRdRCF2i6ZX43vsrfZHZZuiXvc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+S/t1PNA+qWXDS6QD1UAXumk6Nfrj2btCdxtXhidINKWOk6hHu
	srlWSWfaFgLWQ6oL4tJjmZ1iKdzfbtweKMig0C0TtFbHGxOWMamkd53w
X-Gm-Gg: AZFdTZccS2F0rFGIa4EHQk4WXiYy/Q8vle6eUvdp0UDQrumWCwQzpONfVssj+QLDNI0
	q5+gKfpohjJtSM05ksv5eYuxXXV28iIgXuUZTmRKdos97r0gk+NtvfUnjn16nTUzNJhN/9vjyQn
	2YpMoIF0a1HPghzTzlPvo/qlleLtPinUzitskGF6yiZKYezW4iGF8aWZVr6ApJ4siObx4BlYJMj
	AsG1IyQnoTJVM1Tfi+6+rPcOscR2dPFkU4Urjvnm+aXVJOWEX4SR9f01rsTpKtdSvNeSXGcqB1V
	0OnLUd32507n3ZAkQaLjs/1SV+FqlGSTa/GaSPslq1ncWQ+kRQHuMrhCCWxdhY/tvdPFCtp84wc
	uH+P/H30tyjhAz9pD816Xju0NzQLUMMvRbQ+zBOqVVGLDsy0hCLvVs3pfOiQ1QGDACQJL66d85R
	wIDtzYBlifcdLDp3DuFGT02UR/OXxS6Nta+c3+LTxhldMOkGEFRi0+VKg3OkDEJk/R8g5jUnqk1
	FYKgmd1TY6JFkvLdLBH/MuGhAYgEdaiuShmB9y9P9C7WQUmyWaddfFIIgT/FgqzGkpooWFnFJLW
	GJExSelgfqgsq4FQCU97SjHe6l+GNlEl55O8S64T9GgorwkDWSe3KKqoRvOE2A==
X-Received: by 2002:a17:90b:4d11:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3b4d00bd2cemr30988086a91.51.1796211706077;
        Wed, 02 Dec 2026 03:41:46 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::2032])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b8c2fcesm23931138a91.4.2026.12.02.03.41.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:41:45 -0800 (PST)
Date: Wed, 02 Dec 2026 19:41:37 +0800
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
Message-ID: <98410ce2-7a6f-4645-9081-6dbf41da0164@gmail.com>
In-Reply-To: <9931b8ab-7960-472a-a966-3599e3dce32e@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
 <9931b8ab-7960-472a-a966-3599e3dce32e@gmail.com>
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

Hi Encrow and all,

On Tue, 01 Dec 2026 19:33:30 +0800, Cody Kang wrote:
> I tried your reproducer on the two monitors I have and cannot
> reproduce it. I would be happy to talk with you off the list, to get
> your logs and to send you a fix to test.

A follow-up for the list. With logs Encrow sent me today, I think the root
cause is clear: when the ViewSonic VX2762-4K-MHDU wakes from standby it
drops HPD for about 1.4 s right after link training starts. The driver
does not start AUX transfers while HPD is low, so the training fails.

I proposed a solution of waiting for HPD 2 seconds (maximum) and train
again in this case. Encrow tested the change on his four monitors, result
pass, no regression, including that ViewSonic one.

Here is a chart of what is observed on ViewSonic with this proposed fix
(not to scale). The first two rows are a monitor without the issue
(majority), to compare:

ms          0       28  30                       1438       1647  1653
            |       |   |                        |          |     |

HPD         ____________________________________________________________
(majority)                      high all the time

driver      enable  trains  video on (about 50 ms)
(with fix)

HPD         ____________                          ______________________
(ViewSonic)             |________________________|
                              low for 1.4 s

driver      enable  trains, fails  waits for HPD   trains again   video on
(with fix)

For a monitor that keeps HPD high the fix adds no time: the wait returns
at once and the enable takes about 50 ms, as the second row shows.

Thanks Encrow for the report and the testing.

Cody
