Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475670;
	b=ot1OkLb5QQI+Y+D2kIiO4b3R5jqYK8KZJ77ekxoJkfwzBV4Qj4++46USFXG9V9SJyvCg
	 c6/httkYdXExuKlfQtjZiK/GgsHkve6K0YYVEXHzcl2udAPEa8cCN5fZYW80ARaf6BMWH
	 qS5O47Naa5QOL+I5qQLm8uefqdyM8gvb+sUJtWJY8vJM/Zb44LQPJwl5myWxEvl2kQxEl
	 Qzk4RLhRdvcU2hXZZZ/zepT5nZW6EnfU6z1RP7SV/6ot5dnOQSfYw554UGTdmxCe/EfUu
	 +jL/QmQnlRHXIO5RAK5qzDk2mxtcz7Jj7xbittRx18JPfGPpW2+ELDGIBCQTnqsq3bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V1sq+ttonTqxfmgflba49JElYOpu/h32TxeaOLm/Af0=;
	b=0tra0oA4KYlbcDLq2/VoLoDyKIEYsmQRCVtRJAmDRAqWFR3hTRFKZZA9qfGZkj7CtIVr
	 vZZ2DK9qfmLvyeZfNRt/HrG48W9dsq8+Lh5f6Afy45YtMhRc5AEwST3YCM27aSo8HcfNH
	 FHdNsqXxILUExvT6xHtlKmed3Xx+u82yClgVuyTI9XyTihTTwqsLlAoWP2kPM8qdsLWsZ
	 mHTLgyLcXWK5Xus5n7QYHM23Fj/MeZ1i752EYm5C0qjh/n1kRPoBiucf/usjWOP+1ZqS0
	 8zDrhD+mpYzumKX9+5qf4YTWQ2NyoJ7IHJtkG0N34rdTHPhfwgKdeXbyBFGUf2Dnh0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcWsfHUD;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE84606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFE84606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcWsfHUD
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-170135e43c7so221784c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475669; x=1798080469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1sq+ttonTqxfmgflba49JElYOpu/h32TxeaOLm/Af0=;
        b=FcWsfHUDGaO5Smn3IxUjym8SrblfqC3QoLopTOAzcurUDdgU/FWYp+Yn9NoUB/3V+G
         KlmSSfYx9L6NKNKSuiqo4zuXHo2zFOvJtKzlV6cpPIfFVRc4EMITwAzgr/L28ds+DN8v
         YccNBxxQuZFIcp0FVbzz5ISr8OwprrIQIo9nIQW/9WQ7TrLQVU1QyqGC5fSripJzn2XT
         g6AMGkP/ej6t7El2MurWB+gDbyT0WgbQoXHBgwJfKPfe0BlZwfoi7rROjfys6pi7xHSu
         kcsm+flWF4x1azyvAUE+Ls4qOyLh4GBnbmoNKs2BLa11Que/qMa4RoMZqSwkDqa4hWjv
         /D1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475669; x=1798080469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1sq+ttonTqxfmgflba49JElYOpu/h32TxeaOLm/Af0=;
        b=udvUS67fF7RZy8Lg0HaIr90x9MDxNeKZ03UWY+jT5tFjZ6xyEq6MDslLRuGHnwGnHT
         jILBXMUNg5I312OmoHIPqUejav/XGR9rHDsNLzxkv/jKZ4QDvv/jlAluwrJWIVsMBNLB
         ilNnXg0sRY0o+3TduwYwlTDcSS4thOkd+TBH7g5FkAcxTl4tDzq3zdytvU1QzY3WznbD
         DdDOAF7rcap3BpfSzYZ1CDPx/8qyrppxoQtbtby6L9fjjUmB1lH1WgKQh9vk/rQru1fc
         EsW/I35qXu/vJUMMHHc6C/nR3ugL62fRLgeM9l9b87MVwVYmNt4B8tKM+aUh9UJbbCwW
         aPFA==
X-Forwarded-Encrypted: i=1; AL+hErGO2k+xllV1LifDmhaQmh8XeuiCCb0UqEZVGCaOsE9+yYNjcnmLBl5gg18OnK0rCoR6ILwlP1VsDjgtjVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoBXmP0ZUDls/SOz7d9T128aB7kHq+KoxoGbTvzZDFH5lYkYZ+
	Y50PHdUz8bP2jIL0c6HoILAp08eF61hSZS0+JrsEAp7dNIXHI/jh3E4GmO9OQK4m
X-Gm-Gg: AZFdTZeqyySfpY2JeXTX6R5xnWSalPnZ+cWayc6miw5+inmCbJfdaiaWHrpbw8k6a2J
	iyV2bA8J4v4oNzCKvoSt80VoNAiVAnPGUI4JT6/wUHuFOKHk6y7keTjiPaXQju5Hys1iOuZymDk
	4Ia1l87fMEEYQ56eyO2EZyidWdCiKseRSbiuRMYIX+oU/XWqXbOQfp/uWgcogjMEmtUyQVOamyy
	JQuv43hYzVqkSyQhMe7LmsRC+f+/0+/B7weD/vWgaaRxPiLSe8/HOkNxaQZfikKzB3cfSOQ/0vy
	eWzPICt0Xx6Opp6Q9t6NqFmSi2O4JJv6pSLjHRkx5QoXQiD4lz6rz0o2kv0OyJ4D4ajrNzKEl0H
	aIhPSmH1nibFvOYyTTMNYd8qSVAm2TtJnPBiTrqbDmm3xvvk7s++/HaHso3tnMky+EJeTrUcKbH
	btlaVfLi9Wbt4ES3xyLBeRnDDabM14QfoNb4h8K+NY/v71gGdXU6eZJXhVhvzYIlo9gUUcswtxB
	kl0mWyDt+wFskYro7GaK92wfnxFudtlgYahlcp2sZYC358IRNHt8Xid5ekdZaC3pEV00pRa22o8
	yZuPEUFPjV1HaWKSzZT3TwG98Voi8qEogs7vctVMi0C6vPTMBQFFqL8RD4wvdMa+XN4NwGWrmCy
	2kg7IY7rVN/KeP6aJb+m/PC0pAn6z6H6gjsTU6Uo8+g==
X-Received: by 2002:a05:701a:698c:10b0:1b7:7637:2500 with SMTP id a92af1059eb24-1bc0acc38a1mr361487c88.13.1797475668649;
        Wed, 16 Dec 2026 18:47:48 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm14812212c88.2.2026.12.16.18.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:47:48 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>
Subject: Re: [PATCH v8 09/13] accel: rocket: Keep the IOMMU domain attached across jobs
Date: Thu, 17 Dec 2026 02:47:35 +0000
Message-ID: <20261217024736.2227605-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217001735.3242899-10-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com> <20261217001735.3242899-1-midgy971@gmail.com> <20261217001735.3242899-10-midgy971@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 17, 2026 at 01:17:31AM +0100, Midgy BALON wrote:
> Re-attaching the IOMMU domain on every job toggles the rk_iommu
> stall/reset handshake on an idle NPU MMU, which is slow and noisy, so
> attach the job's domain only when it differs from the one already
> attached, and keep it attached across jobs.

I tried the driver part (05-12) on RK3588, a YourLand CodeBook:
rocket.ko built from v7.4-rc6's drivers/accel/rocket, with and without
05-12 (they apply cleanly there), as modules for my CodeBook kernel
(rc6 plus board patches; drivers/iommu as in rc6), swapped between
runs. No DVFS, so the NPU at its default clock. Teflon, per-round
medians of two alternating rounds:

                                    rc6            rc6 + 05-12
  MobileNet v1, Mesa 26.3.2         13.53/13.56    12.79/12.69 ms
    (29 jobs, 200 runs)
  MobileNet v1, Mesa MR !47275       9.79/9.80      9.78/9.76 ms
    (1 job, 200 runs)
  SSDLite MobileDet, Mesa 26.3.2    40.8/40.3      37.1/37.6 ms
    (30 runs)

Same results with both (top-1 and detection count). 20 open/close
cycles clean, no new kernel messages, and my out-of-tree
rknpu2_matmul_open tests pass.

An ftrace of MobileNet with Mesa 26.3.2: the submit-to-done time not
spent on the NPU, IRQ threads or job hand-offs goes from 0.82 ms per
inference to 0.09 ms, about 25 us per job, which fits the attach this
patch skips. With MR !47275 (one job per inference) there's nothing
left to save.

Tag on 09 only, the patch I measured; 05-08 and 12 ran with it as
prerequisites, on their normal paths. Not covered: the timeout/reset
path of 08 (no job timed out), the error return of 12 (no job failed),
and the RK3568 parts. I haven't checked sashiko's points on this patch,
including the Critical one about the continue in scoped_guard; nothing
in these runs showed a fault, but I can't say whether they reached that
path.

This mail was drafted with Claude Code from my logs and checked by me;
the numbers are from my board.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588

Thanks,
Weihong
