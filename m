Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408732;
	b=hycNOrA5PjcxG/yj0eXmP1OorH+0mHLsUHJW5qf+Tn6ng+Ps4izd/zPSobfT8AYFbAY8
	 F2D7Zz+nU1OX61OuamDNQrpiLtKqRD5kUxwfhqkcxARoT2zpAXbRQdU6CqDMvLL2DJHRc
	 DXy4B5VpMpA/G7y+rbSmt2qc/A+v6GDZU2Qn532X0cYVbV+M7n2YpmZvnSivNVvnA1N13
	 x5oXlqCEPp62DVemU5ekreqfL1u6jQX6hxMCf78knijdOmedqIpgPM+VbG1GppeVrr0cy
	 4zYBOYBoYR/OD4kz+IlR+6AaaJaXx/wi7Mww1LhsoyUuNBe0K2YPFQSY/LnAerBvTZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nVVLRREHrtbwsUjzbxmcE8oQA/JuY3lqXwZKWSWz1qw=;
	b=j9noYjy84sCt94tFtWGKqHmGDLcwIkxh6zi38zzCIjS7rN1hER1LO92YhJNkBTnR1i3A
	 AiARNj4u+kKNQ5hYBsV+Fzhs2qDbwSepjIsPoTDrp+TSQMvnHdMEyNO6vKjlUxdNRA6Nt
	 VaitHXNQaGK8qCY4O7BL+AQ4s3gMoxZFTuD5d8Uq9bX91xeCi74kygNj1I8+8NrYrbXS8
	 8kwb/OTVZTDyA4xzQ0oavXpAtbXqD5udUkm2IxMX/bjtL0rx1YR6O8jqzWVkNXIFgEeoc
	 m/NtcWs3DzKJkLOuYUAJRwOycZycY9/pI0lKr5l/X2NxtfAbccbUXcKyvHXQCES36wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MeLgGrV4;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9202360A2608
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9202360A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MeLgGrV4
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eb245bde3dso26506f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408731; x=1798013531; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nVVLRREHrtbwsUjzbxmcE8oQA/JuY3lqXwZKWSWz1qw=;
        b=MeLgGrV44Ww2RhikvxxRUxBmOb9qlK16aCYBX2/nOjUkOCkev1qoLQDCmlb8duWbI/
         xffsfumgLv94INROFLM5S9ASIw31jMNfEs48l+WAmZG6mRIEBh7MLbo5bs4vmVSfzolD
         BqQciUsrRJ2zGsHJUVg84+6cjvKmlMJpC5QoA5WSafC6fa8uQzGnJjVjqvWyWAQ3q52l
         FPl0yflQRxQ7CwC2galF6HLeuq8OcR/zei7je38QLTnf52brjXs2b8RX2AobZ8Hzeh4S
         EU0EwkFIttKQrmzrDvKnemNOTLAtY+HEJpKDLxhiPOiRiymaygaWA1hemkpoI3Zf6sl2
         KqPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408731; x=1798013531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nVVLRREHrtbwsUjzbxmcE8oQA/JuY3lqXwZKWSWz1qw=;
        b=ErQzNRoA+ZebFDT13El6vp7irUimk/nALpHG5QXxOVtAImXJoXIT3ap3GcDxrU+PPB
         W8eLg8HJtNBbjKaU/s9pvgBdyCnJLIPLXPx1QVlgduJFM5h/hT4q/KyY306QM893TZDb
         4JSMYWDwuPtU8Lcynou/AqPcIwsAMeBHZLfbuPhzvz+5FfKM74KsOl3y8SaB/zXtxvsZ
         uW5Tn/MCS8CihePs+Zxqox4vGv5qD8XXAcJtLf6j36jRpOjoX2CDoB6QyUHBpIz+99Vt
         VEvTt17yOURjLt8o5WPzAw5Rb6ui6TrI4RgtG8F4OfyCa6f8Od/loo4ByYjYZn4w3NLF
         8kaQ==
X-Forwarded-Encrypted: i=1; AL+hErHaloVxBjN4p370N3iLpBcU0rlDxZLe3nqYoxUPGxDfF2JsGb52EP4wqHpJFu0jXg/Gy7rU9GLk+G4MvjQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoK79JNuuqY3+8fL/tNr1drSh13ngPIBNCAb4YPLOxWFXI8sjD
	o+0DaavjY5Xj+BuUrbNmAE/ndehTJmlKXRTZva6bHcsK44kvdVyH406E
X-Gm-Gg: AZFdTZfSIOZZNpvLK/NydxqObG9L/AcqUBvrKdsvoU4ReRLcCOsmwLEMre/5L9i5qEO
	gqeA4B4p7aE8ooTzR4v0wCrtBes39LyD65qZVs5VO7bOPll945R/oOvDvjXV3G6O8cWqxW1Q1KI
	hMgVODY/21DptdXhVcQ9W1b0JDiHAg8h0BK/oMkQADDJBM0Fdn91ZHbYeybhQ4vWeBi4ar7Hhkt
	GnMrWTCe7HYINs59TXevSjZAXbUOjr6LHbd7WHagqD9Mgp0vngHd1wdfoHblX7a+CKHIUfF++9G
	zdLO0VSfXW1C2AF7zSptgGgu6MLkh8ZK5/yiGa5KnwveaYPUjRUsHOmLy0rIGejO6RkwWNG8y3q
	797jCvfD8O4VkVBaZdSqE2lcfqM+WB3gs6msC90ClZ0QKVDwtkuIV6/iiN7EoJCAJXqYnYH5ZO2
	kOwkCfLcU/eLFBKqvh46QqTyscGeBIyvvWFTyvgbat83DGZHa2h0oKP+2HfHw8sDDDFs4iuA8x4
	k8zyx9xqbzUG0htXFaoo7cRaVoNa3EEy2O06HZoq8dM57vnRHXSfXjnxEA1MyhdZZLa6nw7OrRi
	3BgY3Y318k9EMZnpiJqap/gHcVOKsrymVP/EvoG6fUCTDzxZd4Vg7U/NjLew0rb/Ap0hD9A8kPP
	gqKCQL9NBQZ2ZH9FjGSuY
X-Received: by 2002:a05:6000:2310:b0:4e4:b28e:f16e with SMTP id ffacd0b85a97d-4ea5cad0f2cmr3711210f8f.43.1797408730963;
        Wed, 16 Dec 2026 00:12:10 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6f9bsm3783207f8f.54.2026.12.16.00.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:12:10 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: chaoyi.chen@rock-chips.com
Cc: Midgy BALON <midgy971@gmail.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	xxm@rock-chips.com,
	gahing@gahingwoo.com
Subject: Re: [PATCH 00/15] RK3568 NPU support for the rocket accelerator (RFC v5)
Date: Wed, 16 Dec 2026 09:12:10 +0100
Message-Id: <20261216081210.2333416-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

Hi Chaoyi,

Thanks for the review -- v6 (sent separately, [PATCH 00/13] ... (RFC v6))
addresses all of it:

- Cover: subject lines are rejoined (they were split by format-patch line
  wrapping), and the series is now ordered by subsystem (dt-bindings, dts,
  accel driver, iommu) so each maintainer can pick theirs; happy to split
  into separate series if you prefer.

- 03/15 (RK3568 SoC support): you're right that the noc_init callback was
  only adjusting the frequency.  v6 drops the probe-time rate change
  entirely -- the compute clock is left to the DT assigned-clocks
  (200 MHz) and later devfreq; the NPU runs jobs correctly at that rate
  with the power domain doing power-up and NoC de-idle.

- 04/15 (reset before detach): comment shortened, and your Reviewed-by is
  added as offered.

- 05/15 (keep domain attached across jobs): attached_domain is now
  cleared to NULL in the error path (right after iommu_detach_group), and
  the long comments are trimmed.  v6 also caches a refcounted
  struct rocket_vm * instead of the raw iommu_domain *, so closing the
  DRM fd can no longer free the domain while it is attached (that was the
  postclose WARN_ON in rk_iommu_domain_free).

- 14/15 (iommu): per Simon's hint, the DTE being 32-bit only constrains the
  page-table location, not the PA in the PTEs.  v6 therefore keeps the
  40-bit DMA mask and only adds GFP_DMA32 to the table allocations for
  "rockchip,rk3568-iommu" nodes.  (The NPU's AXI master is separately
  32-bit, so GEM buffers are still kept below 4 GiB by the rocket driver
  patch.)

Tested on ROCK 3B (RK3568, 8 GiB) with v6: conv2d-cal int8 maxdiff=1,
MobileNetV1 int8 top1 match, 99.2% exact, ~129 ms NPU vs ~156 ms CPU,
no faults, no WARN on fd close.

Best,
Midgy
