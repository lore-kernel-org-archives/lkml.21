Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055657;
	b=l86F99ZOMlMs5KRoXCv6KyqgeXCkEv5YOfpPwC3PVq8xH6BPiZZfF5HeX5rstoAvnaZH
	 PZuOfQ06LDA7YlYRU5HVQnIU/zWqRWo/gPOLpacRDCCx8ops0jbzOjaDIQFHyMXmc2NXH
	 CsZgXTQ9xPz5moyfWOr+Fmz8PsmeNhX7BpOfdwWXJYl/LI7XQ4R+tEBGX3g1e35BigIfr
	 dELdWUgA5yQvQItTMpaoZXovDu+kfUP/A4D/t2A3jrvdcrEA0PYbGJS24WgqZ6BsXDt9u
	 jMg7Z4oY/rSJ8UTaUnTHVaoCy2N607eNkZDkig6j66AD5lI3oPl+fD0mVBJZkgRfbvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=MOfxGf6VI0XFgORwKZ4VAu9VRsFuW+8VNl/VAJYJPIE=;
	b=3/xkajaq+f8XkuaoCAj60a165FMd/OvkEkviNvjjwfZdPL9BDlbzrvIfiqeC59LpWy1e
	 16Sn803zuhUR9hE3C0myz3zXxOkrIEAZW+4ZiIX2Wum379HLrPm4uXFF3pI1u2LbnWaAI
	 ZeNG/LNSEr7wjQtDeqfpc7gk6YMKI5jb2ItK/O78DUI8WU0WW6EqqKtsrDzRXMk+NbO+C
	 0VKEOr4bnVm+Io0CR18cSK/iRvGzkuX2f8K8UXUtxlV42mU5nQKnAV/oItyunn/457zPS
	 FQZWwjo5ZUwLnN0obxqGjjgyFsqqS9BvX17PWFZcAN7Ey6nnyndVFDs6wnIQJ45eLCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sE9C2bVD;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6E7606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F6E7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sE9C2bVD
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so83663485e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796055655; x=1796660455; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MOfxGf6VI0XFgORwKZ4VAu9VRsFuW+8VNl/VAJYJPIE=;
        b=sE9C2bVDXkww4mXS491Ild3GNrKlTU6bKD6OOJCgifXuLQ3z2kQqypHvWuYhQwqiRw
         rUEf2tFhFY9DWMHh5tOm4juLJJ4H0ekjSC6Nz/BdQqKs26hcIBVSnTbX42kgQs339W+K
         YQgmrfEdsK1kC57RTkTONZfnd+hCKDZmzQTBARJXcjKXSGHs6OSD5vwFda825JNC20f3
         htPoy6gHOTbq7cAinuijngWRyRDPU1SMaqGIbjyzMtfs5VQK91NyX65c4r3mczaRFsO7
         We7RccsbBILPoauQxF4hZUwa3mM8u+71VUj5V4Pl9W3UxI4AKxB+CKJnMG9deLGn2fKB
         0Tcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055655; x=1796660455;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MOfxGf6VI0XFgORwKZ4VAu9VRsFuW+8VNl/VAJYJPIE=;
        b=kWubzJTXa7Zz8W7aztx+ibxNKrRhtsMyOh41bMAO5W6T51zizsAjB0aTzP8M9nOM+n
         p67RRVn4ZUhyYbVlHCOUWGXXRlKmxwm/c1BEus/62RJZJlcg7t/xdhNmyl7PLuGo3XnH
         bJ83kNPxsdhK9WbpAI9iuXpOWpvtO4tCWvpw8eCFozg2JwXk4UELTlRbLg3JV6K0URQ7
         nd0tp1EtGxV9IJyvdPiRz8WXK6rfd/OsqV5a0sW2vWhr+oEdwDs9HPVoKfDMIQO/XLhs
         +7qwFD3gTqO5TLxopzcuOKmS8AewFJTvVS3IT+SpzY2i/fFticZXM69CVaGnV/qq38TF
         v4fQ==
X-Forwarded-Encrypted: i=1; AL+hErFcq7zp0fQHj1+bS5TpdZ12X04pxpQQtCgso3XYi15y9RV7ZR2CK0n6o5auQ6Q5rSqwTdiDvDNqHIRCrSs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Q/rmg0q5D08Msua+fmVXLgG5yjXjEeaypv16WpEjB5VgmCcPw
	w5RfMfZdgLLB8Th4yfi7Wy468YKfIhsrB0/mg+qgZgU2mwSfcg3IZqwhGoBiehHqPWU=
X-Gm-Gg: AZFdTZdkRhwfGXfTjt1kxe4TU94/Hz1+X3YRQXCyRV0jsqX9/LudU76N+kQozfoDcDi
	NP2YksNc9JLJjGrP7TBuidIR+ychw3JJdQtn7QuBQZr5Ix1dbxu23PCwyKdcFaHLtB4iVG5WJJg
	zn/L3gsfUiGT3od7/52oETpKShkfg5OtckFMb71qJNA6q6yKehdGTOqO381ydrvAfvV8X2LzImU
	SkRFuSr2+aPBUtkcUWb8v7CLsUJdUyAsQ0YcV6vluj+tpb3gBRy999RouulX3QTNSWnHnrth7Mu
	7vTr9r5EUsZPONP6qlNIQ2QgZbZgsuGujeY7Jh5a8ndL4apyuXeDhEd5UPMNjx92CabYcvAtdxJ
	txaadIZ9JmZXQlYxSAyNu2adC+5sNbLzFHyrtghlU8fuZJ4LTSkHXRXM0C1WMz48TBXRGO489Pv
	7GnV/+MNKEsEaLfhEOPFAX/D3voQtpuwe2k1bfxefacMdeHfsjgMZv3WfO3hU7GnRRh3/ridx5U
	CDR8Jo9Jz2bJGtClL9d4zNsEdV9Zz+jmXQhQ+s6RPMZCIRH3/9v3W6xNGfMl10Wpk5dvTevt4c7
	OR/FkFghx9PpisEy1wZzrkUzrOWoxh+JCA==
X-Received: by 2002:a05:600c:638e:b0:4bb:6c5e:b006 with SMTP id 5b1f17b1804b1-4bb887e265fmr647588895e9.3.1796055654983;
        Mon, 30 Nov 2026 08:20:54 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm66295253f8f.48.2026.11.30.08.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:20:54 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Subject: [PATCH v2 0/3] perf: arm_spe: Add support for a 'software' discard
 mode
Date: Mon, 30 Nov 2026 16:18:23 +0000
Message-Id: <20261130-james-spe-software-discard-v2-0-0d30ead79c6d@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAM+hDWsC/33NQQ6CMBCF4auQrh3TNhWpK+9hWDRlCmOUkhmCG
 sLdrSZuXf5v8b1VCTKhqFO1KsaFhPJYwu4qFYcw9gjUlVZW21o32sE13FFAJgTJaX4ERuhIYuA
 OmmPtTUQTvPOqABNjoucXv7SlB5I58+v7tZjP+mMP/9jFgAadkkbnoovenm80Bs77zL1qt217A
 zXxfSTFAAAA
X-Change-ID: 20260804-james-spe-software-discard-87691ce1a949
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Suzuki Poulose <Suzuki.Poulose@arm.com>, 
 Al Grant <Al.Grant@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Add a mode similar to discard mode that we get in SPE V1P2, but without
requiring hardware support. It works by allocating a single page in the
driver when opening the event so the buffer can still be programmed and
SPE enabled. The same page is mapped multiple times to make up a 4MB
buffer so the full interrupt is serviced less frequently.

Unfortunately we can't rely on userspace to do the allocation because
the existing HW discard mode came with the relaxation that an event can
be opened without mapping a buffer. Therefore adding SW discard mode
without doing the allocation in the driver would break old tools. It
will also be useful for very simple tools that only do raw
perf_event_open() calls and don't want to mess around with mmaps. Tools
also can't do the hack to present a 4MB buffer to hardware while only
being backed by a single page.

Discard mode is used to activate SPE related PMU events so that they can
be counted by the PMU, without the overhead of collecting any SPE data.
So it's likely that simple tools are using discard mode with only raw
perf_event_open() calls.

Signed-off-by: James Clark <james.clark@linaro.org>
---
Changes in v2:
- Add warnings that discard mode is in the expected state in
  arm_spe_pmu_begin_discard() and arm_spe_perf_aux_output_begin() (Will)
- Call arm_spe_pmu_begin_discard() in existing condition (Will)
- Link to v1: https://patch.msgid.link/20260805-james-spe-software-discard-v1-0-0ff0e44c4c92@linaro.org

---
James Clark (3):
      perf: arm_spe: Factor aux output and flags out of buffer fault handler
      perf: arm_spe: Factor HW discard mode out of arm_spe_perf_aux_output_begin()
      perf: arm_spe: Add support for a 'software' discard mode

 drivers/perf/arm_spe_pmu.c | 211 ++++++++++++++++++++++++++++++++++++---------
 1 file changed, 170 insertions(+), 41 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20260804-james-spe-software-discard-87691ce1a949

Best regards,
--  
James Clark <james.clark@linaro.org>

