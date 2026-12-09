Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796844876;
	b=dMv/7Q8I1JqUsnuwr/SjeHTP/Ie+fi0rps4X2mYh3CErGk6KYQNzRJ298zRAsOy8R8Z+
	 BKE5Q2mRXYz8lx+q9ZZq9kESv7aZXT1hwN6Wc7Q4bxjDxsU4xdJSWQPpntwzkSCgS13j9
	 w+l/BZXnpUUBDDt8PjNknq+5p1XxFBYpSgqgHIS2tttwL6Bb8Fqgog/L+Jqbc4BZr7mYz
	 i2kevDvFTFFjSPOKWU8NEfAmWysjXJfJlnlFCATKKWWhwTmewRKy2lsgBG8N5Ca2W0voI
	 3dVp/ns4de2o0YoEDNd6fN1sJYh9QbqmQacJIrmR1BuWGOeQAbPLqhfXjjUx2f9gtWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844876;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=qiaANJ1S+IXLPu/yo+GvGxWroX4xaNEP9oRESW15Nlw=;
	b=iXmijdUSeL+iokukPeEZAiPSe9pQXM0r5jl1aeFUGpZ3wuilOuD3Pf3SC9HGH39RB9Nn
	 X18yokbRW1YJjSqqTEoai7CYxisryYheFqT2hXBWA0UQeycwVxK8fQKssTKNPLx1oWse8
	 OYa275tahrAxhVEyqXjZAm6a1Lf11s0+DT4RqBjEDEnE6E7lB3Zl5Cr+tDqRkHm9E/0OG
	 M0a/KERZofns4E2BegNYi3MCWPYj1C8Ovs1s82A//bL7lj+rQADDeLd+T2uJV/EtWq+6d
	 dbj4ftbEkQjFNt0uefhB/upm7Y5wUPuQW5KXbEUv4YZVlQo9kNL3+SjoEIzhdAD4qZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7KCRO4m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4128606A31A;
	Wed,  9 Dec 2026 19:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7KCRO4m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796844876;
	b=zQhxxH2XG9s2Q5BDlLPzulnfB4gyOCpj9Q941qJ3j69MtPZCwsM2A9pS//MmRhEi15z/
	 d7xkAedK4STOY23eefaij7pClOCvZMPgFDINyUmlhn0LV8/hUfsjbbouNPo3M9pASbiYl
	 vZROwjnwlUUQ8II9PgyGKxXGzUS6KfPI2wG5FBugdzkpXWgqjcVAY7UN1N8AiSKZci/Tv
	 TUywB7CfgKuysw7SZ1HdO2d6Cbrbjh/YHJJ/P/+v4NTl+8fuAtmJbXftT9mftfsV0dm9o
	 KdoBIa8UStGfjC1PDRNnbvwabwuhNzDQGl37AF7Wkcz2nZjhTP49TB5m2Whl9ufmwHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796844876;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qiaANJ1S+IXLPu/yo+GvGxWroX4xaNEP9oRESW15Nlw=;
	b=KqmPg04jvObaCSjBXwJwTiHXBShOoHdLJ0jcD18xjPTiEV21PQsTJMqkj/TgESmm5nz8
	 +LW4aMIXF+uKF3tQyweIt26JatprzCIwtsjVAKJcsaHI90Sqh4u8xVfu2RlE5LTSScmBn
	 qAAw9+cayXdDn3aGRKsy4Pkv8Y893Q02HuHkTmiyQdk9UGOpyl05Pumb5fFKNM3VYH4lX
	 YN2c0CFPTOOb3xPqw//CbtEDJwHjhmHN4ERRleXNL0g9qdXzg9cKpoZuKXfJOOsGcklve
	 A9bsHrSmByzSKMC4P6SRX7AEbQ7JtNhEl+AN+owGaqmOsQxI2ckeyG1VIwO2d/9dt5A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CAEEE1F0092B;
	Wed,  9 Dec 2026 19:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844876;
	bh=qiaANJ1S+IXLPu/yo+GvGxWroX4xaNEP9oRESW15Nlw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=m7KCRO4m+67mOO4R+zPFowUou3Qc2DSrz1W5K1i1T53E95Ebd1VppiiSYp6sOsGgD
	 f8h3pxHdzhb/SRZtP0wc/9c7UKsHAimzz123iHHThNa493vxgklq6eNwmJfa+mFxKh
	 O1hXlRGo7JapV2H86c5wRTznzyX2bG8fFbWBcA+sALLW6bm9VeZUsfjbMZpiYamWbe
	 PolzDu7kBfMftPxf4JcdRWF+8wxB+PxEV4YAipCjtYenUBLwwUET0H29s1WB2nspOD
	 jbdeSDK74CbvrV+ElS80wk2mcLN4hTdj8HQ/Gtx94XrpkqH1cRF+zp8E4ZzrZ2gV+D
	 9F9gxSZzBBtBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4983A51B3B;
	Wed,  9 Dec 2026 19:34:35 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Subject: [PATCH v2 0/6] arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable
 more peripherals
Date: Wed, 09 Dec 2026 20:34:31 +0100
Message-Id: <20261209-b4-gts9wifi-followups-v2-0-c40f0d970149@dxdmail.cc>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0Jm7RimKhRW3sOwqG2BSZCSFgFDe
 ncrF3D5XvLf3yFYzzZAne3g7cKB3ZhAnDLQvRo7i2wSg8hFQUQVPq/YzaFauWVs3TC49T0FlNr
 oUpMhJUtI28nblrej+2gS9xxm5z/HzUI/+6+4EOYorLhIeZOVKsTdbOaleDhrDU2M8QuQLE4hu
 wAAAA==
X-Change-ID: 20261119-b4-gts9wifi-followups-8cdc7c1d1a87
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Nizat Mikayilli <nacht@dxdmail.cc>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796844874; l=1424;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=9WzPs5Dj9c/6Jx1+bRDm+v9UD9NuO+6NCP7CPHTjNGw=;
 b=Ae+c31pl9opBeH5F/ab2ikElFe5/6KzOzfIBhyePoaVCrgVO2ttMrTEMuaHig2hEvlra+7WKl
 wGKiInGYOovCB3FvIZNGM8UcC3MRkOwTZQuwag81u80JecX/FHRG3rN
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc

Add the CDSP, the vibration motor, the rear flash LED, four board
thermistors, PM8550VS-C and the battery fuel gauge.

Patch 6 needs the fuel gauge binding, which is in power-supply for-next:
https://lore.kernel.org/r/20261108-b4-sm5714-fuel-gauge-v1-0-c659b6c0884a@dxdmail.cc

Tested on the tablet. The LED was only tested as a torch, not as a
flash.

Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
Changes in v2:
- Limit the torch current to the vendor's highest torch level
- Add the battery's full-charge voltage and over-voltage limit
- Pick up Reviewed-by tags
- Link to v1: https://lore.kernel.org/r/20261119-b4-gts9wifi-followups-v1-0-2e2388589a62@dxdmail.cc

---
Nizat Mikayilli (6):
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable CDSP
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Add GPIO vibrator
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Add rear flash LED
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Add board thermistors
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable PM8550VS-C
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Add battery fuel gauge

 .../boot/dts/qcom/sm8550-samsung-gts9wifi.dts      | 147 +++++++++++++++++++++
 1 file changed, 147 insertions(+)
---
base-commit: dde0308a2f8867806a444df1fdd7e685b1c56d5b
change-id: 20261119-b4-gts9wifi-followups-8cdc7c1d1a87

Best regards,
-- 
Nizat Mikayilli <nacht@dxdmail.cc>


