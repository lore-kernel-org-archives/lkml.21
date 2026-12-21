Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844552;
	b=r1yYqQIcsz2JbjW+cpw60n6NEmQ37JkVPQHXVp5VT98XwBU2QQxVrGNbQCy8EVcrAZb2
	 npVI+aCtYnQdf0NnwTufKf0z2Oty000fq6zMN4iEn4DQHiN44Myd9bZsh2fnGJ71IcO2T
	 CiigpjUecbXFuPT24ETk4q/11yhvk+tsZo6nJPgegJ0pWPpKob/uSPlkpJxIo0jNaFu37
	 i1CCzPbO5vBB+pRRgh+CNNqikfIpknja9+j3kl8J81uzCtwORJtVVCGVy3zBbN/rVbF6m
	 92O+sH2c5ccZi1HruSHsqhD2aXbWfet9GT8DgIuH8BGlrARONQ60e11din0ZOgNNEkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rwszHForAK+swyQWqPLacvZU9hPMtrZNAWB3rMWUMfg=;
	b=LilMYh/E6vjC+7xUwcDspuRnMlvgzl7mbYXHKf771xhz0Un75pwNNzi745s0+MhDJ/6g
	 wgdfzYlko578GfFCoM7Fuy4X2WeD1wPRU44ydwOAXr3g46G5wbOfPsRMomJexSdLmW8cv
	 lpAp/0/KhJQlHn8I4ARdJReicOetJlT0vRRovYFWsu2YTES9NQUORno0p1Xcr3CrQrREA
	 AJnfteCJXSCopPc5RtMynt+c0nTrMRJV6cr9lCZgDqkzm8asrQYieKdr8K5K2AFWh79M9
	 YPt4/ZO6PRD+9ZRImnPgwFJBpvb1eeXx9Tyd4+p/Fh7F6e/zFq6s55f98Mc47RxbECw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nW7frGUD;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0C9606A69B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B0C9606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nW7frGUD
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so34643795e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844551; x=1798449351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwszHForAK+swyQWqPLacvZU9hPMtrZNAWB3rMWUMfg=;
        b=nW7frGUDuDxWtobSF3kKd1cMqs46wkBYxB2/zjIWS40Tp9Avng6J5MK5RTqXD7TkiR
         Qw9JL6L7qSPx0YbDrzyfrj/gmEnLBpG0qKDlsZgU1hXGGZ59hSVynt8trk+0v6F7e3IG
         C/Fkpf47CjYwS9n6BU2t/CPD9wc4xPoU2GApu/S8P4UrvzD9d96d+7oS9yBOCGYQSmsj
         +XQ+LRW1bGCXJP8f2Z10Ud+M1aOds2OCpK25f4zy12RyIfqv+Q1pjINv7YMVHeG5QkDH
         tp/mupj/+Y3FV9NT7Sn6TthYPa2k5pYcR08ekh8bUQx/8XOwPt6wPHZMBTRHVy+yeL35
         AYwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844551; x=1798449351;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rwszHForAK+swyQWqPLacvZU9hPMtrZNAWB3rMWUMfg=;
        b=UPMwgsDja/vF7GJUpGqWZeQGo5dmhQZvdFqWOa+C5GkSfkILtFcV9hLSWHszhG9SY5
         Xv9baNuprYhV2Wr1vE5irybRafR4s5ddUGT6kxp+iZce7w3SK9bOAYDcOpak7HKYIbcj
         nMuutKLN8r2XgW6BQ8hE0CSx2QBkFQcIFTT7mY87WkhOvT/wVMO1jQjNeTc0hzLXaaWX
         vm5Q20s6A2oF15vKVJSBL3w6ZQJyVDwi8gVvdTf9BbT0FcACJSEuFdGKxxNyiKEsNbnq
         II87BNBHeaGfOaULHZXR+XfsJnqG0J38Mrc6gElkYAE/dmv3nC0ckuZ3WRwO2lNX2Y+P
         +xYg==
X-Gm-Message-State: AB4q+uHd1ZqInrlM1SfkwxnwY+THLDK8CIDyR9rSRGqb9tt3/IoNbOOf
	7U17gqQfXBprf4MG/Plc90ubPhThvsfV5OTRlH8iBK5vi+KC0yLbhTMtHkukYnj7
X-Gm-Gg: AZFdTZdfEIoH0AtHnNQ+Rkxe5uB4V7t6tjcAH7O9ZSkrHx7Ce0sclqL1y8X6Rq1HJi7
	Xyo5ChWPrv2qjK9lLR4sPCvcyOONRAlOiRSvzQaE0u3WlflDAp7qoyiLzKn3e7cLgKImrMd8YWd
	iYTohBn+UIPv3aZGiS2csPbfL/LRZ+o/4UKF0u+YH+yZAoOnk10rl36hyRjQY5zs5M45YbqyDkg
	H9QEE8sYVfBl/395xTREN4eH5fG6zWxlamG8CY+2/7FK/6Zr5IlUgxHqzppBV+9aG/CQFHjgew7
	GPWqMLr5KeTgm+F3qZcNkJryFDA+OQ5yGyaJ80zSvhKEVUoUll4XCT0AAog7MJom4JN0Bjx5cRR
	rHn6KZ7fJFOQmgm+nTeai7ojtNA49zrRProjJtZW4sy/+PKo22Q8cTyyraapPRCT+HeFTD4N5Gf
	Dt7RMNYuymxD/psg0AIg+3zIHekWZAQMcc4eJ1UORcyNgjtdDNlgInFVi1U/lMfaVCvTF06gbBV
	UTzDQPcXf4tPHJakOYactknVZofVQPyn+dpO6qLN1Ws4Sd2Uk7NfZn4hNhnq/uJfVmhLFVU0zQ/
	mvWmLFkaUHjWoPsblpOzr9qLsWtoKJj9SojpIYYdG1xzHcMMPCG5rkHzBM5zXCS+fKKfUQEmeL3
	Yz43yMXUJYqrcChy45FVXjWtgmx4rEhrz3P0OHHXJwQ==
X-Received: by 2002:a05:600c:6748:b0:4bd:94ef:40a8 with SMTP id 5b1f17b1804b1-4bdb259ec78mr101595225e9.31.1797844550627;
        Mon, 21 Dec 2026 01:15:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:50 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 00/05] RK3568 NPU device tree support (DT series)
Date: Mon, 21 Dec 2026 10:15:44 +0100
Message-Id: <20261221091549.17221-1-midgy971@gmail.com>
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

Device-tree side of the RK3568 NPU support for the mainline rocket
accelerator, split out of the combined v9 series per Krzysztof
Kozlowski's review ("DTS CANNOT go via accel subsystem"): the driver
series ("[PATCH v10 00/09] RK3568 NPU support for the rocket
accelerator (driver series)", sent separately to dri-devel) does not
depend on these patches.

This is a NEW thread on purpose: v9 was (incorrectly) threaded under
v8.  Please use b4 or a fresh thread when replying.

Changes vs the DT part of v9:

- v9 04/13 touched both the rockchip,iommu binding and rk3568.dtsi in
  one patch (checkpatch: "DT binding docs and includes should be a
  separate patch").  It is split here into 04/05 (binding only) and
  05/05 (dts only).
- The whole series was run through scripts/checkpatch.pl and
  scripts/checkpatch.pl --strict; no warnings remain.

Same base as v9 (v7.4; also applies cleanly on v7.4 final).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with v9 (identical DT
content): the NPU probes, powers and submits cleanly on stock mainline
(v7.4), conv2d-cal int8 maxdiff=1, MobileNetV1 int8 top1 match
(class 550), 0 WARN; Fluster-verified above-4-GiB behavior of the v2
MMUs on the 8 GiB board.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board.

Midgy BALON (5):
  dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
  arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
  arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
  dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu
    compatible
  arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible
    for the NPU MMU

 .../bindings/iommu/rockchip,iommu.yaml        |  3 ++
 .../npu/rockchip,rk3588-rknn-core.yaml        | 15 +++++++++++++-
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 16 +++++++++++++-
 arch/arm64/boot/dts/rockchip/rk3568.dtsi      | 33 +++++++++++++++++---
 4 files changed, 67 insertions(+), 4 deletions(-)

-- 
2.39.5

