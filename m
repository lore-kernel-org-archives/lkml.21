Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854238;
	b=A+axT8Na+k41lzrVR3Dw/2x5OwGKzmxh1i5yU0IZVp0KC0dXyeoGHvI14/LcizAkd10l
	 xRaVY4FoIBtoP83nVgk3Uyek4Z7cHS0XoXTs7uddneLR173zoWd8Fa1GoTWfU4JV40HLh
	 o7i02rcE4hzJl7dHT4g8VKnJE0qCkcLFuG+fMp8wxbmYVIr/bGcREHg4luVJdVvWbqCtW
	 F+acTNYapCAg6FbzVYfQpW3yjdV2IlYNoBKH5Sc1ZlCUo8lGCG5ziqjr7WyDlbElQb3nX
	 JG39IpComqJEaokU14R1y75gKcMRXQnBcddYfWVY3yOzh2lfL3/6wSb7J94Sl6Zmd6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wK5Mwbl6O0Ly3CaPUEpySH1WffkriEO1ry/PVNpjdQg=;
	b=e7n+8op9O/eeJOnaoZZJcRQtOQ+C2W+GpndNTygAQZ0rgLHWBRoxwKZM80iG6CbyOq6o
	 ze1zeOOe8QKxtAuS9x0NLb6Kfbo8m+Z1r4Tx6L6dXhfPMRmoBzHm4zZBOI0GKu2QvBy50
	 bSqDFJLzjUd5pn7R8WhsL0/yEqcC4po+jobAvq45nKZ5K56DosIIsZDFTLuekezlA1Q75
	 PY/9HTGZxepiBbo35KLk0az73GuwlHxXub7mkQf0vYRVCakN55LZeSyCZ+aNVDi8O/0GL
	 HZ6WAGvp1mxtkM+YWLL7EKLVLmXcMlGAllr4+8TZj0gf+txxwwtIYeeBeNCJBU4N9Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qR7jnhYL;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2EE606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F2EE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qR7jnhYL
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so532855e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854236; x=1798459036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wK5Mwbl6O0Ly3CaPUEpySH1WffkriEO1ry/PVNpjdQg=;
        b=qR7jnhYL7Zjgr/N6YHduXfTi/rh4gm5hywjghe6AbnWOWd1ccR37O+rzECfsIqA4Ff
         192NpSvvsF+uZpqegqh2JgpFfUCOtJASGbUjk2X406OS27tpY1/0p85Os9tC4gazFa7N
         RclN4s1vGFYtT3VivoZNIzeFFi7B4TDG41CT/ax8d02IZthjZVA02dNbhFMIKbiMi5zK
         HaFGPNJf/UDuBPxfgf6CNOGMxNdTXtLpwoBs9vevhu0GYlcJ8CYvpiCprvOcl+eAk8qI
         T21Xge145XbfadFn401J09LoCcHb8zrCHYapelK3MEcxxObXmkVj/xlDa+RqeznaZ5GK
         QpwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854236; x=1798459036;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wK5Mwbl6O0Ly3CaPUEpySH1WffkriEO1ry/PVNpjdQg=;
        b=xE8ecaSKpk3nMC7Vvg0DAmQMyt3L3PJPSSA92jiOZWq+Ul9O7AmX7qQHyqD+VwJsrp
         RrhtWR704FpQ/FwaZhXEIqjiq9d/wS6KrW9PU7XQhRPcknLj8czb4Cd3L5rz+nXbPRN4
         t1zRn3fktb6xzmGM2NCJMt961fkHmh2bBlj+9a3/C+OSa4FEpMUKI8ass2FKCMeZtQAZ
         49vC+5hUJS3w+xHstrbh22sXzAfvXwBbaEoImNL+MFfa8HpWEYbZBXxkYkao+RK4CrJ4
         xT7szh5N88w+3UX83x12jEWnnPR2BW/Rrw/5ZJslz7+Lv8lprjg+IyvgmYOM5EhDOZjw
         b22g==
X-Gm-Message-State: AB4q+uHDi2t87CTd+CLbN2EW+bcr1OxhYWvp7AHsuh68pCCrSiit7BoY
	v5R0peJZr3yJD5k/r0QFZosfwIo+xQp8XTBS6VK6eJKBA2upn5sg3lkeYq4gBZhZ
X-Gm-Gg: AZFdTZeD0fDdScDdbA18rNfmNoO5Ad2l3q7b7NCkZhyTYtJo6NdcLcjpY6O+5PhctMp
	87Rs6R9O04xhXBM+invWJWqxbzZYTGGcM1VgGxHU5Jihuyo31UvQiYsuJmx9o7IGsLnurZDTsho
	/jdBB6tqLSBepD2qOYJexayDW6lbXK5J9tSPikeYTzLwNUGQYLor2zk6MxbTjeCRWzqRH9gwDPt
	H8eO/xFNmEYv3GdO+AR7thqKt+4Lupo4VP0cftgsTyR//LPUY84qUFlxGLWh532WNCzNZBALAiQ
	IYJfh0Phz6Sfcqx1A6qNOUcLhD77ywnuKVLa2DmXa6LSQXrZ62r1srJk8VM5gLhfQtFlTtP8NP4
	lOelITnRX8B8ynDZihP7TU3gUQ3n9OQ9BFq7UcaeBnoEagwxln3IEwinBJnqxJ6mJG08xpDV+tw
	c+4Qf2D0AkVTQ1KwqXEnZu64yWyOAhT9wx9p03C05exJts7en2MZHVWzA9dBwbLp3JbI7Bj9xnU
	SM2gDPPbRrTKA3lbT3zKKRxFNCTib/gPBkJ/fuXklM210zEDILjWJHX+FTJpr/UkTgw+TU4klp6
	TEn3HPVqHDuAc7FlpiMpsFg4MnYsAvIu3i4//5rdZOiYa6PAf5IvA4nlL+Uh9Zf+SaSTjD6aaiZ
	6oqqBZAM6gVYbyK9i6OTmWg==
X-Received: by 2002:a05:600c:468b:b0:4bd:8348:62c1 with SMTP id 5b1f17b1804b1-4bdb258b829mr117197845e9.15.1797854236317;
        Mon, 21 Dec 2026 03:57:16 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:16 -0800 (PST)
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
Subject: [PATCH v11 00/05] RK3568 NPU device tree support (DT series)
Date: Mon, 21 Dec 2026 12:57:09 +0100
Message-Id: <20261221115714.99826-1-midgy971@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Device-tree side of the RK3568 NPU support for the mainline rocket
accelerator, split out of the combined v9 series per Krzysztof
Kozlowski's review ("DTS CANNOT go via accel subsystem"): the driver
series ("[PATCH v11 00/09] RK3568 NPU support for the rocket
accelerator (driver series)", sent separately to dri-devel) does not
depend on these patches.

This is a NEW thread on purpose: v9 was (incorrectly) threaded under
v8.

Changes since v10: NONE — the DT series is byte-identical to the v10
DT series (00/05); v11 only changes driver patches 05/09 and 07/09 of the
driver series (Sidong Yang's review), which this series does not depend on.

Changes vs the DT part of v9:

- v9 04/13 touched both the rockchip,iommu binding and rk3568.dtsi in
  one patch (checkpatch: "DT binding docs and includes should be a
  separate patch").  It is split here into 04/05 (binding only) and
  05/05 (dts only).
- The whole series was run through scripts/checkpatch.pl and
  scripts/checkpatch.pl --strict; no warnings remain.

Same base as v9 (v7.4; also applies cleanly on v7.4 final).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this exact DT content
(deployed as extlinux l25/l26 on the v10 and v11 builds): the NPU probes,
powers and submits cleanly on stock mainline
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

