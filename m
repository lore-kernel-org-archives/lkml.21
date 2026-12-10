Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796912870;
	b=4TDsqFwGD/AEX2ob/jbVjebIBUpZ/HJrrXli3+54vuwEtOMKKB4OdQqSKQ03zD47TVGP
	 vmXWnt3EvzpmP3KY6f39BgZYuvJILUKDon42bi5FsPka5FLKDdRvsg8GdILP9KZ0V2TyS
	 fybsPHJL7OFw1xjUf89DslDdc4Ltpiai5+pvrtvMxOh2RZ2tN+8uZFM6gqW9qb36BlbKe
	 MXBd4MrSatNrCpeoibS852r9zZOAjX+m+D+0abwm9FRChLgsZ7fuImblRY2vYkervn6YQ
	 s1C47fFtp/Jc1sBV2VlrrFU/hihPQbbCwT/W0R643DuGHGOOCShnnUF/5RwSMrrzvWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912870;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=xo8DOi9mY+KlVStFTfmF1zHppYIRJiKftvgQDbnsAtM=;
	b=iLZhAZZkOiKh53sm7UxkoWEgeRLovSl5/zjpCUM4e3yL1yoRfSAQktdsefBfXdjAdjUN
	 cGq+/4FVUPGIMov4aYEP+OTBkN5UamLAITkX0Rx4A/xBLr218iw7LRZ7kFG1n4nBDaRqc
	 Q1hr2+6PDLtY+2AmXf1MTkRSBKgmZcPq2Kw5jE5JB7Nfddh2eYsxYHDKmwHlE0wWv/Osd
	 9Svto1bnwEVFKYS6uLRod5fUqWR8Op77qPTyV8yF4PKxlPEj6j3Kj3FrI9AXaJND5jeVp
	 wXZ1UVgjGX9098ZlFjMsdYryqqTU052D6N7vZsnti13lIafqDl9gb8hV2OKFln7ynZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBMn2mEp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7C5606A33E;
	Thu, 10 Dec 2026 14:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBMn2mEp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912870;
	b=e/3VHMbIh2X74wKt0KZowm9gcrwoVu3HnS5cB5qrYN+jH0BIMJ3cIqLBC7ZBnTax3TZY
	 rL0JyKGaR9090mRCHWYeTv2wDkKaY7k1Oln7BRPBIvlstCH3pdlW6Uzsdo/0t0BnU4HG+
	 1wepEEizG3gMdr9A+rC4+W3U/6n/vONKRDM/1WzYQfXBg4CmMIy3CVQ0SS3IVFuI3PndB
	 UV2+Y5tGMQrJtGRR0u3u2i3bgoSLzmU9r5NKxTl/XZNBK/VDyCAhg+jSRjj8y8KF/rDzk
	 jiCzREhkTHzEmOOaZ5j3NSyRAqwwBhhOFjAB7W5Iid+CpIPtoaM6DDWBtk4Vrx0gSHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912870;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=xo8DOi9mY+KlVStFTfmF1zHppYIRJiKftvgQDbnsAtM=;
	b=qCLAXja4QsWf+AL4ZSyuy3xXax5gveGjeAy8bTjWLP5EkGfjBAu2wqCywZ+rC4fBksnR
	 yT99KR5O22+eKtw/EHR1ttridSi1I5EIkaJDXCQ7FvP8IFe6l/qxcwt28ZNLHXyjDQ/df
	 HrtKs/Unj1ii8rcIQpW9SvG8WpPqnqoM8P36h36OaCliUzpgb4xy67rOA/WCJfOAj/W89
	 p00mQqF/NPBmXkRXp6akObsJszJH0rwX2JWPyCapdIWiF4lkKQLVTRCagSWyFr8UqtuB4
	 pjntNccIIrVDQlB1IMmwG802quJalUM/jDWT72OeNUSK3fHkHiLqACzj6z55KfNzx3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF6CB1F0092B;
	Thu, 10 Dec 2026 14:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912870;
	bh=xo8DOi9mY+KlVStFTfmF1zHppYIRJiKftvgQDbnsAtM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=PBMn2mEp6IFlv1tZ2oTO4dhYbfERxxcdQZ/VY91Bl5hC9cMKtL3xGWlpdjaXjNLMN
	 x5zIGIpOXVxehUPpcXIr+m4xVwbrf6KLFeE5ooe8vHhaXmHDvBILI7F7N6yomqFgJe
	 sJQQHlvRLf6VAXOmKDiOmZyJYtl0+MVXO2M6uC/ZOlTo9tiMbQ70EKgLhVYwpXDmT2
	 1cPPw/RG+Q8eJ6obFDtdJdhISeVo1FO8mxWFksLSgd6EnQnXBlyqna45FiuefHtZoC
	 ps6xttz/gZPUgWquPX2Qzzg+h4875YegeHcStdkEGo4/pCUvBXlKBQif3vwn2RX0OW
	 8oBSC/WeZ2rCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3ECAF520D7;
	Thu, 10 Dec 2026 14:27:48 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Subject: [PATCH 0/4] clocksource/drivers: sh: Clean up after failed probes
Date: Thu, 10 Dec 2026 14:27:46 +0000
Message-Id: <20261210-sh-timers-v1-0-b3725a0b28cd@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAOK2GmsC/yXMSQqAMAxA0atI1hbaCnW4irhwSG0EBxoVQXp3q
 y4ffP4NjJ6QoUpu8HgS07pEqDSB3rXLiIKGaNBSG6WVFOzETjN6FmU7ZNZKUxiTQ+w3j5au71U
 3v/noJuz3dwAhPESADGBtAAAA
X-Change-ID: 20261210-sh-timers-9ad3ff068667
To: daniel.lezcano@kernel.org, tglx@kernel.org
Cc: niklas.soderlund+renesas@ragnatech.se, linux-kernel@vger.kernel.org, 
 damm@opensource.se, linux-renesas-soc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912867; l=1053;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=mcTnNVu178EO2jN8CYUdu5gZZfSLEGZtSbyUye1LLjo=;
 b=BIGtEBtcVwtBTly2FTg/jYCqicgCX0mSTeM4s3r2IyGtpFAamKxwHu+AvxCHqLzEs26eEuhCV
 6KAaAfTK+T6BMBpmcHDCVbpzcLed6D9ejlDPzoItEUy6eRGX7u+Jg8V
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

sh_cmt_probe(), sh_mtu2_probe() and sh_tmu_probe() enable runtime PM
for non-early devices at the start, but don't disable it again when a
later step fails. The next probe then hits an unbalanced
pm_runtime_enable(). Patches 1-3 fix that, the same way in each driver.

Patch 4 fixes sh_tmu_setup(): since the clock is kept enabled after
probe, its error paths unprepare a clock that is still enabled.

Found with a static analysis tool and checked by hand. Compile tested
on arm (W=1); I don't have the hardware.

---
Suyuan Wang (4):
      clocksource/drivers/sh_cmt: Disable runtime PM on probe failure
      clocksource/drivers/sh_mtu2: Disable runtime PM on probe failure
      clocksource/drivers/sh_tmu: Disable runtime PM on probe failure
      clocksource/drivers/sh_tmu: Disable clock on sh_tmu_setup() error paths

 drivers/clocksource/sh_cmt.c  | 13 ++++++++++---
 drivers/clocksource/sh_mtu2.c | 13 ++++++++++---
 drivers/clocksource/sh_tmu.c  | 17 +++++++++++++----
 3 files changed, 33 insertions(+), 10 deletions(-)


