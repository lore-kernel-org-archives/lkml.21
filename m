Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798201606;
	b=RtW8fh2+VnDkRG6YaZB2x/BwghCiKWq5EfcAUvqC5RaZFZUfXiOuLVkipKf73451jwMC
	 T94gwsqLKAW2qMiick1Vq9tPwzFAgBGQdT9ORRB4A6Eteuvclyj6yv5xyTP4onr4ICvF7
	 NUGI2id5CB8DFthckNsrUOEpoHTRz6jcXj2RobHv0AeExYfO1CrAtCT64CqxGHgWA8+Qg
	 +O2wU58pMuQmV1A/O+DT0hhIWmvlwE74DI7+EaJnlQO0HzOzRg6fkQmUsf/LY0f5OSy2h
	 2n1fYXFit7GCzIY6MVUV4l+aY1lf6/HixnCf7QSkqC0BV5h1HfL6lvUpPcp0j3ZAlBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201606;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RmCuWv6iLOge6tgzYsBBAMaJ9jbUnr7yTLiJtppb8go=;
	b=SHoTY74E3rnY9suMXclARTnEMkZjFTHFZFTXUoFyQTE9mU4CUuqGykALqkg8/dD6vIpA
	 Nm6nbdIuJqNMaVEkfUvCssRBzg+DhL+QXeMw/bJEf1mkQGBe/ZQcPfBZuavJteItW3O7N
	 AxE29cNmQmUcp8X9HtNPVhMoeeagvdgEcXO9+Q3Tkd/f7wIk6dzEpDVHUd2wj1mVnSMZT
	 K+x9daZjA6zOdOQfq0E6bt3myBxyrLR7ZQiFO2lRbcdUslNWfv6uWA3CF9h6m0nCGJT+T
	 oqLIGIjuBIzxvgAKDgNLXlRQdN0Rh7WkZ3NIZAiyP/3OWYUfrmVHsCz8IECdwZtkFqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+bf3q6x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14885606A339;
	Fri, 25 Dec 2026 12:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+bf3q6x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798201606;
	b=ObAJ6N58MIBL+N9U0MWHSPlmXcls16+q7Z3AaNblJkH4z4zUK9+LRHj56LUmgATla6TH
	 3NDaxUgdDvKe7oP6hGrSqkeZ2gTDH57miJtiLh83fgT57JPzGUk5+b7utwHwzJH4ShUl4
	 LV9jIv+zVDnq3+w6gEOeJkV+lpyVlrjSpfCokin2pOjtm7piPlvnjJbtemNT8UNWATe9O
	 hBwGjueuLed/rkyYZ0tGBCZQhVjNlUfE+sRAfzxDSa7xcTv+LCutLyU7riFaTz4hxDXDx
	 SIfDo4WALEoOSeEqnx1hLkFR6GjOTuLUKAHRIjlIbQdDPHoe0H6NqlC8Yxu2zmXdaoQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798201606;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RmCuWv6iLOge6tgzYsBBAMaJ9jbUnr7yTLiJtppb8go=;
	b=DJGe6gL/Ahc655CA6PCASIRA+BbJZ3AXhbx8LmORMJqfbogzf5zXPPBJYXwzzCXjpDU5
	 nYGBLmwxJJ6QkwA2qvd/ox900qh3J1KeU7Sbpu0iXb2LK+la3JPPa/Fo98J26wxotKR+s
	 OMfnbyeRM5ztobQ6IVX//fy//rPlprml8V7CnAdlLUdodvJFO0L3xmvnS87muo71w1LER
	 /jY+5g+Niu6teyrV7bjkNy8L31DXDh2gLdPQv/C9ihPB2a7XZEn0mndwlILUxExApBEhm
	 j8cKeWA4H0dT2mC6ekElOY8TfmLwrFjpYdMmTJ9iOn2GP3uReT782/HtEYlWwmi0Ynw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 69F821F000DD;
	Fri, 25 Dec 2026 12:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201605;
	bh=RmCuWv6iLOge6tgzYsBBAMaJ9jbUnr7yTLiJtppb8go=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H+bf3q6xH67zPsTIRNXmImLFrxIdzLJ1fdobE2HByj+omxMVZcqhFMy69ZxjeNf5J
	 zxxbgQ1bcDSCcLkAQY/os9k/HftGBSAG7KGldcNjcQ7/n6WcE245G1vhOPidGNBMHX
	 /NftII+z2a5kpoxd6VQA8AD9fXyspTuU7eKcD11NQEjU6UBnhRPxmJHc5s7qbWpvw+
	 avez5CUWaoVrlCh+xBjBbEA4lbmfW3hI4WrsR8/G4ItffxSIJW1/6X0WKGIlLcxc67
	 VfUHu2PDJuE7P7OtfFkU3zux36hivyEy22jLcb9jE7bvlqxkHtwqvs/EA+sxr/jfOU
	 Hf2txiqNOH+vg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EDAE25797A;
	Fri, 25 Dec 2026 12:26:44 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Fri, 25 Dec 2026 13:26:45 +0100
Subject: [PATCH v2 4/4] arm64: defconfig: Enable Anapass ANA38407 panel
 driver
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
Message-Id: <20261225-gts9wifi-enable-display-v2-4-9753842637b4@dxdmail.cc>
References: <20261225-gts9wifi-enable-display-v2-0-9753842637b4@dxdmail.cc>
In-Reply-To: <20261225-gts9wifi-enable-display-v2-0-9753842637b4@dxdmail.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798201602; l=694;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=aFmNLbjZgo4xaCX56hryUxMaYNSDZhuESoOY4lmjf2k=;
 b=zTB3+q5wkrXnckwYHftHOFVMmPwn5Zm1i3N3zBzrRq7vBVf5bdwd8KZDkza248DAXiomA19zv
 MxLal0MLHLtDqL4Es/0BQivJ1tN1R5xiH3C7/A9xm3Wwpfz5G0GneMD
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc
Content-Transfer-Encoding: 7bit

From: Nizat Mikayilli <nacht@dxdmail.cc>

The SM8550-based Samsung Galaxy Tab S9 Wi-Fi uses a panel with the
Anapass ANA38407. Build its driver as a module.

Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 40202afc5e83..0aa9432d58ed 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1034,6 +1034,7 @@ CONFIG_DRM_MSM=m
 CONFIG_DRM_MXSFB=m
 CONFIG_DRM_IMX_LCDIF=m
 CONFIG_DRM_NOUVEAU=m
+CONFIG_DRM_PANEL_ANAPASS_ANA38407=m
 CONFIG_DRM_PANEL_BOE_TV101WUM_NL6=m
 CONFIG_DRM_PANEL_LVDS=m
 CONFIG_DRM_PANEL_HIMAX_HX8279=m

-- 
2.56.1


