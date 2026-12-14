Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797207606;
	b=Jx/CfC/aR9Vts7mNmmaaFK5R2jY44RakzMnsipmN4XYNEMZuMJzywFg+/fNWQsmI+S+x
	 /oWoqW8QIUfFZ7PUP5FhzM5y9FjfALoQ8ACXmMtUm80MKc5CcCU1DYF/BCs0nLcBlV0SN
	 6BxALExrloE2kqScvnOPSaACcIULq0rA3EzIOc9+OwSDV/r9THPuoUcAasPCxGYwklR5a
	 udPpe4b+KxfFnPE9JoNicSF/I0iTKvtgl83Pl2qap8k/WrRZFOVSHn5FRUJjOXomPWe7Z
	 7tfyu05RoFF40bSGAmH1hyCpKtQgui7AC9N0sdL49xadImGHQkznCrmCqOg6MniI7Bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207606;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=SCPfHxISAG1kYZeqr8PCSqrBgHP5DJwqyh4l1xtvsBw=;
	b=cWtMEI9m8S5lKRDWUMYo4ZdnRQ7kRvz5cseL8zCrXM+3qt5iyMBScG+4t0ovxUatYAi6
	 RYqFqtDXl+kavTfZP8WTqYeKtzS/ZmMc/gs+1uA9SIgtCIy4xlfL0P/k0hxDw1mTVShyl
	 Xk+AuYoEAsVHSExD/dFAMdNnp40t1g4CIrETcRhqH/YYwyUrR5OeOSHmP5PhJpf0WByNI
	 a65b3j/vvtjD/QEJHXi7w6Xfqj3rMZPXEjuznc6AutxuUAyzzcteolc3qendOxA+EPYcz
	 4vwOwWL7kj/bFqFn++PqdfTezzbReokd77TlKYRm3TcqJGXqX1pHszSczBr5zm5uG8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yg0TfkCL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FB6606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yg0TfkCL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797207606;
	b=aXOHR6X0IvGq9EQjJsC28B1XDQBq/KN58PlhYcpBnEeiM5vDk6+0v7nGskRXGOyMqkPY
	 nywTHXd/NblMfIeC9R2+lhct9nj581fWj5pDnFrVgF+6Ug/5N2sV+5wzDHvmpjuIdaNfC
	 28Rz8Z4PVkYu7PaW+kXe9sH05W2ZSXSJkCZ/cgNm+5qvCD0amRaX6cOLzmGtIwKs0hXVl
	 JxAtMhIXWlGqyGxnbkstT3Xv6zzacSGg0Nk6dd2B2PrSbd3yuZWyjffgFFKiTfZFK6R36
	 eErkHGPefjIjCkdRlr9v/Xdb5JOlSNOGmXjOkKo8cVdHHkMY3JhfdFxERkO+BJMrdVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797207606;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SCPfHxISAG1kYZeqr8PCSqrBgHP5DJwqyh4l1xtvsBw=;
	b=m4lK++fsABVFvEwH2fiWPSRraCO2GxLbpHo+NwwIuzyknvWfOQip68P6NOO/+HRW95Za
	 Ze5Ztq3zmLNx4dpuk5PAjwB5/FGM/iGATAFY67UYdg+gugSU/k7oCAuoumkt2P67QJTP2
	 NEeLZSWVtzh+k/+jFrmtH/to2NsR7Mpq5h7Tsk7++vP3Rgoii/HvXEhQ/0yZnEhbzfzar
	 5GEcwHGtnrlOpYxT6Boiwwp0W88RAXruEcu9O0LwCUWRn61yg0i3resLGLgqe43CCgEC9
	 Zyn+qc4EbByQLMwoC0JD5HPd4MWogQsNfx0CILhETT7nrheY7IJWGJk6MZjSBUhcMSw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A41111F01566;
	Mon, 14 Dec 2026 00:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797207606;
	bh=SCPfHxISAG1kYZeqr8PCSqrBgHP5DJwqyh4l1xtvsBw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Yg0TfkCL8nbcwxMVMiqL6EJMh2f7a9mQVnv/EZ4QqvbDM3rdWJ/tuk7zOBDIx27qR
	 dgTL5UeZ7EZcPeC0QQTYMvNOfZGPIOfNhLl2GxTSk6GO4ZgobSp6UmUXz1ZVQN5q+F
	 MN7IsgCD/KDS4p2dsRSoHyW7xnbgz7pOfv2sS7uvHZK4IIVY6WIbosPHjaKoB678eV
	 UWXzh4E7+ADrxJq/VI2/iyjr6FGCNOKPuyMWBYLQjPWsPuxZvSIk2gMgBiXJPHVL4Q
	 SawgQguZiQkwRcS0Vaa/EkVECy5lN9TQ1XfcE+Gel0E3h6FmSRhkYZAgn21CHzQoGs
	 P75r0lHykqf/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C308537CA;
	Mon, 14 Dec 2026 00:20:05 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Subject: [PATCH v7 0/2] soc: qcom: apr: let drivers install their callback
 when ready
Date: Mon, 14 Dec 2026 08:20:00 +0800
Message-Id: <20261214-apr-v6-v7-0-c107a68a654d@163.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XMsQ6DIBAA0F+53Mw1gHikTv2PxgERK0PFQEPaG
 P69qWvXN7wDS8gxFBzgwBxqLDFtOIAVgH512yNQnHEA1FKz0sqQ2zNVJs3TdZnsbGRnUQDuOSz
 xfUb3UQCusbxS/pxv5Z/+FZVJEvveuV5JoyXfFHcXn544tta+tJUsKpoAAAA=
X-Change-ID: 20261214-apr-v6-26b9fb7d4037
To: andersson@kernel.org, broonie@kernel.org, srini@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797207603; l=1738;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=DywjqX8dAjmvX3votDmK4/ze/IE3jsNwrto7bNgvPZk=;
 b=hOWVIFPcwwtxMcIppK3EOoYV44cFcfstK7tmJ+HjSWUZw2zv6TvsmHsZD+JChbz4hcCtn70or
 NjeXs9acMJlDbSyOOmfqTftT+TMsEn1tjUArmDivKZx58uFtxf5o6df
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com

The APR bus installs a driver's service callback only after its probe
returns, so a reply to a command sent from probe is dropped.  q6apm sends
APM_CMD_GET_SPF_STATE from apm_probe() and waits five seconds for the
reply on every boot.

Patch 1 adds gpr_set_callback(), which publishes the callback with release
semantics and drains the receive workqueue only when an installed callback
is removed.  The core uses it for the probe failure, remove and fallback
paths.  Patch 2 makes q6apm install its callback once its driver data is in
place, before sending the query, and publish the q6apm pointer to
q6apm_is_adsp_ready() only afterwards.

Tested on the Xiaomi Pad 6S Pro (sm8550): the query is answered while the
driver is probing and the boot no longer waits for the timeout.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
Changes in v7:
- Document that gpr_set_callback() callers must serialize with other
  users of the same device.
- Link to v6: https://lore.kernel.org/r/20261214-apr-v6-v6-0-6c5aa5104206@163.com

Changes in v6:
- Clear the callback with xchg_release() and drain the receive workqueue
  only when an installed callback is removed.

---
Yong Zhang (2):
      soc: qcom: apr: add a helper to publish the service callback
      ASoC: qcom: q6apm: install the callback once the driver data is ready

 drivers/soc/qcom/apr.c       | 50 ++++++++++++++++++++++++++++++++++++++++----
 include/linux/soc/qcom/apr.h |  2 ++
 sound/soc/qcom/qdsp6/q6apm.c | 24 +++++++++++++++++----
 3 files changed, 68 insertions(+), 8 deletions(-)
---
base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
change-id: 20261214-apr-v6-26b9fb7d4037

Best regards,
-- 
Yong Zhang <zy349931@163.com>


