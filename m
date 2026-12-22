Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947077;
	b=qiI0Ev2SQaE3Z6L5VhDPhbRGIkILfceOL4HpjIqHqG6HHRWGlRUFQkkAoBImzD3QM0GF
	 ltGyOFCqOjkrjE5l7ipa2iMNmE7dKOBiC5dAv0aNdzZHOB7YFW55m0y/2dgQsJ0ZC7IGY
	 ckmw63JUEPlNQv3Zu0C/O8T/GX1zFVzKfYIcO/jf8vzUIRxQYXYdnEUatIg+e8Goc6WPW
	 vJJk/+NQdVgwgNnWJtq4hQ4BqpHMHWR3YBa5IePSJCy5OeJSD1MbAAs8bmLHEmvQcd19T
	 hfdHoOSG+F4i48AfTOKxg1bGmsVKyM4TDEbXth8hFIw+eHgzIlGYL+gGzpM1QArLeXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CsfzhAC6yvycTyRtdMiA65fwCR+nHbtKBmj4hmHyixA=;
	b=D0m/7V6WHE82sY0kUDgAvGAtyhTwc/dbhm8vHXPQy4JDpGzrXMv6lOYU8awrkKEAPf1a
	 4m6E6mfmXqih7qQjGn9/TFNWjCDecrpNxXmHaHz8a7182X/yn4Ugw3m8lLTf+gJXPqG5f
	 /6/JZeaDSA42eu3L5mZUlxIypDj2NpNba7UEwoNdvH/zkby4pRzxbjhTZCrKl+/gDKD+n
	 VBIPTYO7t/k2Fm9eZzJOS4I3wxhhjdVE6BttqWLhxWzpnoNN1TzbWkLXrD7aKo621E8a3
	 I/IqOTpEba8Wir2gdt8rPPiHpK0VZAsfMTGhIkyAuZYVhax1HwHxGEeEdjVwbGoeqew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xsgu/CNJ";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4CF6606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4CF6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xsgu/CNJ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so563231f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947075; x=1798551875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CsfzhAC6yvycTyRtdMiA65fwCR+nHbtKBmj4hmHyixA=;
        b=xsgu/CNJXF193sAL2UQsgV8312SgHw9s270J25RD6R8ytLtnqKBbSYQHLzAaMKY7jI
         3ATAA30Oe1bcMNTeCfjEfDBlUoOhLPzASGSgTt6YnvMOoz8tPONOGORIKIhqTafayPoS
         m+196XQ/Sss+r+B2xS8jv3FCF+YEyKslxLoeyI6h96pil3VpQozHxywj7sFGCKX1hlQi
         9Mo+2zAxQ8KqzFnB87i+9BX78a2+NUUdYgbZuVwWnPPtI+8FLe0JtsqRNzxeqQgogmAL
         rKyR/l97qT5JbWNAYI0ZaQahGQAsstm7rXtevD0rXMOWWCSvo/0JpMPahiv7hBPlnnKp
         HcAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947075; x=1798551875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CsfzhAC6yvycTyRtdMiA65fwCR+nHbtKBmj4hmHyixA=;
        b=H++r6NwbMd0nXPkkL4tfqKdTMshs8I4bWmDOua3gydShETiy1xEt1HbIrNkSD7GAam
         aRqfSBvoNNAekzwR2UgnmZIdbUK6K0NVTnqmdX4OSmQxwuuxSED2lVTAyo5KnigKF6ze
         rm1a+Qwy3O634kzWaB/JhsWLgopqrPRDkeR2jyBGoLO8APsxC6HSARIFG7k8TNjvvtzV
         nosSIbJqMVEnSRUWA0rEmGt1vvry0kgfpkHXtrr8xMpRN0Ye8keT3vXT54TksetEehaf
         axgZPnChMflxhthgbjV6OQaCXFCgyjNnnMO5z20av5lqzqWjCmBDRvzJait44XudxHnT
         6leQ==
X-Gm-Message-State: AB4q+uFGwEg5EyuvkKBsWdWggtBHZdFm44b9qXwnLMaAGiTz1QmBRIyh
	g7IiVEmDLr2/6BskWoWr4xBqCQLWWBBbXrDYx/Wwp5/vSjm5Xhadmvw2opOJADUj
X-Gm-Gg: AZFdTZevZk1b0hDaZC6OAR5ghdwzHSOnToYD/JJjTqcp8LdMtH+izJboB93e19s6259
	refoRE9gcpnWZVVZcavDdVWsVBmjctc5niV0cPF49ytumud0OHKf09tKg4urioQefsJGU295tbJ
	QoQlTzrStlxrrweMUSPu5Kp5R3H7V85VVXmpEhfIw2gaUrOca/bDDBmRtlFo7tuizppMhHNtEFc
	WdJIzgUduMS5BoY1Gm7fbjjriiG2+BDrbViGQ8L4JfLWBW7ypyU8Q0A44cPCs1b7ps1EYrqZOVK
	Dd8P4mxBx3OcuB9g3t9WjBY4v84Z3kK8rz2RnXBxtXbYYojXGyM3uy7wTFSAfCky4cUPYgyBLPJ
	AaXEOiUIicKrcDLRN+q499hRNvt3NUC69l8ZZ2uU6PkBYNG+7c5QCMwVayubJyJLWOmavQA7PNe
	x5D5qJcWe/FfX274sBfSAUY2Zhe1Cq+wYaSadn0YZtCGBvO43we2D3dNZTm7IeMmexn7OXDAhvO
	+mFRJyenuj4uVVo32Y53brUg0Ox1Op4ySfRzwaiXYXt1Y7n7ELjyanGctSlhUiS4BC6v5bEOUtc
	FwAmEEYWiy03lUBxL29hLt5lhjz8H7uvGHBhF8eMaClz2b8NGf/MVQEAo/sEArR6B4CCc+golvu
	qMQyB0Fgkb8xqmI0Dalt1
X-Received: by 2002:a05:6000:481c:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4f00deea051mr4207634f8f.38.1797947074740;
        Tue, 22 Dec 2026 05:44:34 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:34 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 00/08] RK3568 NPU support for the rocket accelerator (driver series)
Date: Tue, 22 Dec 2026 14:44:25 +0100
Message-Id: <20261222134433.120031-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

v13 of the RK3568 NPU support for the mainline rocket accelerator.

This series contains ONLY driver code (drivers/accel/rocket +
drivers/iommu); drivers do not depend on DTS. The dt-bindings and DTS
changes are in the separate DT series ("[PATCH v13 00/05] RK3568 NPU
device tree support"), which this series does not depend on.

Changes since v12 (sashiko review of v12, 2026-12-22):

- 03/08: pc_data_amount_scale is now set for BOTH SoC data entries in
  the commit that introduces the field and the ROCKET_MAX_REGCMDS(scale)
  formula (2 on RK3588, 1 on RK3568).  v12 left rk3588_soc_data at 0
  across the intermediate commits, which made rocket_copy_tasks()
  reject every RK3588 task with -EINVAL and broke bisect.  The former
  06/09 ("Count the RK3568 command stream in single entries") only
  carried that one line and is folded into 03/08, so the series is now
  8 patches instead of 9.
- 03/08: the RK3568 PVTPLL compute clock (SCMI/TF-A managed) is now
  programmed by the driver in its runtime resume callback (new
  npu_clk_hz soc_data field) instead of DT assigned-clocks:
  platform_probe() runs of_clk_set_defaults() before the PM domain is
  attached, so an assigned SCMI rate can be lost while PD_NPU is still
  off.  The DT series drops the SCMI entry from assigned-clocks
  accordingly.
- Commit message of 03/08 updated to describe the scale and clock
  changes (sashiko Medium/Low).

checkpatch: the whole series was run through scripts/checkpatch.pl and
scripts/checkpatch.pl --strict with 0 errors / 0 warnings (the
remaining "Unknown commit id" notes on Fixes: tags are ignorable).

Same base as v12 (v7.4-rc4; also applies cleanly on v7.4 final).

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
  accel: rocket: Return the error when a job of a submit fails

Midgy BALON (7):
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count from match data
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching the IOMMU on timeout
  accel: rocket: Keep the IOMMU domain attached across jobs
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB

-- 
2.39.5

