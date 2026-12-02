Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249164;
	b=vIuwwAjzQ0krzCUH52tb41UdHahOcqCR3CVZ5u8k8fLj4oVCMuALQ//EVKyZfLMkvuZ+
	 JNrjDkEDvbOonABtsMYR2rLV3FDI9vLRXwypI/HhETaXzo4o4O/MN7KNp5Wne3sr+NjLt
	 f6AxcB9SK7zy4XpGyIqxzyho0F3KQ242yOSDuI4fhOuESypRYzVbRWZR6AxvFA1c/4nl0
	 G1TNU5LDXQji7fXQ2NQ+ZTD1SMsThFvIj7w9OocYMJ/AwWemD+a2P3tqsbVJGnNfWxmQz
	 pOmc24+0gwVB/YaFpWgu+XSB7fFZC5j6CXPZxGo7qnFgdisL1228+XJ7wqfzy3Csqog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249164;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=q1FT8xb58k3eaFCiUgZjR8Fmt49lXEuJbz7fnCIKy/Y=;
	b=VGpKSOpnBzJ5obsh83AL2FMRqkcYkq67H3a1fUi3KBC+2b5aDyIazGXe7FbIy+Qo2gS6
	 OnTfp95DcC0vTInZqWFLhmB4IQjlDpCN9ZUPL8Rrp/EKOUxyeRD5PTAb2AguAfLolLUVc
	 hF07RDdYubRbFCI+aTckzooiXziglx+JtUUVAlhEmYA5uDwpT0l8eaQNOq4dCvPkdGoan
	 ZJ2uaSHl82+0pNMPlIXj4hfatpC8o+vJ4861BS2DT3jaE3JKnGhSZzCx3XCvD74d882ad
	 AkPbP7isgJLA6MRLG95XwnDkt6aOzTnkRYMDBOQRM4oxHE6hBrZnZ8GegSM4kqhw+aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmMIqXgH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BDBC606A322;
	Wed,  2 Dec 2026 22:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmMIqXgH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DD001F00893;
	Wed,  2 Dec 2026 22:06:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796249163;
	bh=q1FT8xb58k3eaFCiUgZjR8Fmt49lXEuJbz7fnCIKy/Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kmMIqXgHk6VCvW0jH3QJYNOf/OKQ4U5AWA4GqahgYr0FHRrNrvxJSSDTFpMJTI2cs
	 XKTxvTX3pMzVCfPbnlxaOby36e0ghM2bGl1CSHM8OlLZx98TKAE3PlF7/q46WToUO6
	 SP9gNCRkacByUJzyOM5HiR8WNjb3iYYAty7tRo9eB3b8pSeTvg7adyD0i6Js3zGhtc
	 d9P3UC+0zWQH8ySaqzV4W3YUahRlyk+R68ba3b+I5Vvcj1nCY5RRZh/1LLV8K2W0FX
	 LNGsv1mm8f+Q6I9Q08+Qm/eIWEVZOmClS+TpP1AXHNDf4O2J5TtBeK2v08qfw4Zc2H
	 Xdzyn6Wppi4Dg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Birk Skyum <birk.skyum@pm.me>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: aoss: Fix the prevent_aoss_sleep message
Date: Wed,  2 Dec 2026 16:05:51 -0600
Message-ID: <179624915615.215017.3309948015775582076.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-qcom-aoss-prevent-sleep-v1-1-aaf987147148@pm.me>
References: <20261201-qcom-aoss-prevent-sleep-v1-1-aaf987147148@pm.me>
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
Content-Transfer-Encoding: 8bit


On Tue, 01 Dec 2026 12:36:34 +0100, Birk Skyum wrote:
> The AOP keeps the AOSS out of sleep on {class: aoss_slp, res: sleep,
> val: disable}. The prevent_aoss_sleep debugfs entry sends "res: sleep:
> %s" without the val key, and maps Y, which asks to prevent sleep, to
> "enable".
> 
> On a Samsung Galaxy Book4 Edge 14 (X1E-80-100), writing either Y or N
> to the entry left the AOSD residency at 97 to 98 % of a suspend, while
> the message above kept it at 0. Send that message, with "disable" for
> Y and "enable" for N.
> 
> [...]

Applied, thanks!

[1/1] soc: qcom: aoss: Fix the prevent_aoss_sleep message
      commit: a88cf74149900b120a456bdbfe90a2a5b0018e73

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
