Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099223;
	b=qJxkQ5g0MLrHPXhQFVuVavmlpY3SjMNHMg8eDjPPluu8mlCm9Jxd7jacGTqf2pQ/YIcV
	 /tUAesV8iCzKf9YJNH3rf6+oByP/VNgdN6DAPlmhwuKtWFeRWG+fBlnpuX/RNmLM6Ery/
	 z+10KkoCpKUn4fY3hIJBoF+G464nlG6WeJ+uYa+nx9jER1c6Nq+FeUCPkchb1TYGBOmc2
	 aKJLhuPGYhw3/X/5wADEHVTc4d9gQjitUYahM7AY9gtHLVC4ePYZtmvnXJ4LrNis7zwGK
	 YhMNDnUnedC3QptJ9Lys+9civc3OlQNwMA3Y9RExVjILTOATRe+Ii544qtWsrZbk8aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=7NhMp2XoSkWX9hkLqt2XNe0cbc78i+7xuXPuYqAkrDc=;
	b=mXuKyUBo3Z/7JX7+7jp73Uzr1mbphJgqWec099VuWe4+cEmFIU/0eFr/r76nIvREaXJd
	 UPBLcomV8Sn86Rp1rzb0MFpnlbe1oDEtrj+Ors/QqXv/kvUxAcVkY/xwZYt/pfpgmgCS+
	 F7dppc7e/ynedkBdijLBT2UYGwXr1deYjHmBgpwXYHga+ICuNSzNbm0jVmQB1TvvsXwdH
	 ESJUu28wcP8R9eUp6EA8zzz/7P8+/vju2vk297b7KxEqPw9z4s/tmlP18OsRUCWHxmzxB
	 Yy46tkRTSOU3cGt45XvUatel9Oe1NzWJy5QOLnBVeD7FPM4UBPiyub9JUu7y3AaAkEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=null-ptr.net;
	spf=pass smtp.mailfrom=null-ptr.net;
	dkim=pass header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=F5UN3Yjt;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87C2606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D87C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=null-ptr.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=null-ptr.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=F5UN3Yjt
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a06cc097c7so6673022b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=null-ptr.net; s=google; t=1796099221; x=1796704021; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7NhMp2XoSkWX9hkLqt2XNe0cbc78i+7xuXPuYqAkrDc=;
        b=F5UN3YjtKbLrqzC6VdnEAyUA+h/Etjr2IWh+s8pHlIZSrlp3V/lsX1jR9fhyZjM9T2
         s0T63bINujwISzoFU5rUgT0NJEDNYfA703WSr5+cYEG2Ew4qekd3ijKaumKEtzoMnTK8
         mDBkYMXm4E3roHv2oNa5fOvqsUOwtKpfMjM9aA2H29ib/iTzgFqmSS2D7ouE0jbnAR0P
         o5qZf3tYOrHgxZnApL2axuYBwK6+A6CVkzt/hHs4nlWwvKXnxfwL4CDeLIoweyswf/7T
         nswSMUW4OnldMGCwl6jECiRy9s2iOt3sBwhum39eZ95qHev+anc519ImPiTGvIa2OGE4
         BEZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099221; x=1796704021;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7NhMp2XoSkWX9hkLqt2XNe0cbc78i+7xuXPuYqAkrDc=;
        b=0gPG4tAk5WE/7So8Uaqrvh7uB3YNGW3IXy4X55RqeIhrGfHqqL3+CAYu6K+5RcMfdY
         7rvqiGpvM6r/s7BgurqvHQ5r+rSEviQox4QDQ4i1+E+HlwgWO6a2nAPW34NOHNnzcoeQ
         rXp044gB9ugRY1uvsZ1TLSLK3M3C3jP0zxHTu5DHJ2o9QrYhK/75uZvvhLcD4uErlP9K
         FO81ee+vWU6zM91/Jf1SNZGcGo2KzIFepDNp9DHcGqDkAqAnVmEuGZoVz349lgrT6roC
         l+p65FuDL2ZBwb/NWNDMR1B7Za/bwgm9fTt4VSwaXvoXGVxiUy2mkm+XFjgTCjl4CCbN
         3ylg==
X-Forwarded-Encrypted: i=1; AL+hErEtgUPmqSSXOzhtJFiWC6TyD4CLZuoYOXVSrcoeC3E5uR/IuJNwb75pLzWfHlNdxYaXgi/nCdlqUiz30so=@vger.kernel.org
X-Gm-Message-State: APuU4Z80HJVr7rP60wMQZWELCS6RsG3SZloFVBpLhI1vAprB4/45D7rn
	9TjDpILW+t5l4+7BGvNnw7hC0krzDgcwQMzp5aEKi7XXzQTXI8BCETnZ43/2hLyjm0U=
X-Gm-Gg: AZFdTZcohm+RtRFJc7KtDIwesPQV1jeMzt+XPbzgfBEIDDMI4mofCvjvH+lwxqF8MFF
	wpkSSYuL/uvB6J4WF76Rm/2jlKtWS0XncQueWdcXEsWbT47ctAudbzEhOLLbG7CLF/xjT0mcVR5
	NHtx30d7gjBUEBL+KeGukbqQzrNWuujFuldaY9D7iQ+8m7PUvKJ/nINdIYaVDPLP6GtpYAk3tid
	8DO5OIipzvgBTwakseEORn2zUmn8oz8zj8n77bABzEIf0dbn6Nhv5P3jsLEC9oC26Oyv12PPX/m
	KcyTozCr9Bo4irOnYJneX9UpVb85sMbF/S7fmdZ+ErJSkh2y0Wfrf40r4iTRvVaV8kRK/jyvvMJ
	vghsFPM07rcQrdW/HpMWMP/dgP0u0ox14nui8gffqJbKoxxpNIrw2ri6qrthO9xwOHb9yjcTQVG
	8KN1MLR+dFcWBwljgVMyne0Ddi3B2UG9z78qhK+LEvRlOreOcSHSTXW6Ujph61FOl9nC7yizxIz
	v6i1Sd8yPP71Xtng3ZxYAQOYo2HbHpEyvYH1jmFZF4WiKH+nk+MGbD/V3ndX3duR27AsVxYBQf2
	2W23Dqr5xZUYe3hNlVPY17cgnfFb0lWfkrwmqj5ckiVCD3co8onMQarzqh4uj4gsGldm4QQ=
X-Received: by 2002:a05:6a20:430a:b0:3f9:bcb9:30f1 with SMTP id adf61e73a8af0-4014c3508ccmr41699107637.44.1796099221307;
        Mon, 30 Nov 2026 20:27:01 -0800 (PST)
Received: from ?IPv6:2601:601:600:2b0:23b9:73f7:5a72:1c44? ([2601:601:600:2b0:23b9:73f7:5a72:1c44])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm19222523a12.8.2026.11.30.20.27.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:27:01 -0800 (PST)
Message-ID: <bad938cae603f60b550f7efc1c5f37082cb5bab0.camel@null-ptr.net>
Subject: Re: [RFC PATCH 0/6] media: rockchip: RKVENC v1 H.264/HEVC encoder
 for the RV1126
From: Dustin Lundquist <dustin@null-ptr.net>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring
 <robh@kernel.org>,  Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner	 <heiko@sntech.de>, Stephen Boyd
 <sboyd@kernel.org>, Brian Masney	 <bmasney+clk@redhat.com>, Jerome Brunet
 <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, Sakari
 Ailus <sakari.ailus@linux.intel.com>, Michael Riesch	
 <michael.riesch@collabora.com>, Mehdi Djait <mehdi.djait@linux.intel.com>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>, Gerald Loacker
 <gerald.loacker@wolfvision.net>, Nicolas Dufresne	
 <nicolas.dufresne@collabora.com>, detlev.casanova@collabora.com, 
	paulk@sys-base.io, ezequiel@vanguardiasur.com.ar,
 linux-media@vger.kernel.org, 	linux-rockchip@lists.infradead.org,
 devicetree@vger.kernel.org, 	linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, 	linux-clk@vger.kernel.org
Date: Mon, 30 Nov 2026 20:27:00 -0800
In-Reply-To: <cover.1794666330.git.daniel@makrotopia.org>
References: <cover.1794666330.git.daniel@makrotopia.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Daniel,

I tested this series on an RV1126 (GL.iNet Comet "RM1", RTL8211F) on top
of mainline master (v7.4-rc5), with a small out-of-tree carry to bring the
board up.

The H.264 encode path works. Via V4L2 M2M I encoded both v4l2-ctl's
internal pattern and real content (an MP4 decoded to NV12 1280x720,
120 frames), and the resulting bitstreams decode cleanly elsewhere:
H.264 High@4.0, correct GOP (IDR + P-frames), every frame valid. The
PD_VEPU clock tree (2/6), the encoder driver (3/6) and the RV1126 DT
nodes (5/6, 6/6) all behaved; no oopses or warnings during encode.

I did not exercise HEVC.

Tested-by: Dustin Lundquist <dustin@null-ptr.net>

Thanks for doing this work.

Dustin
