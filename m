Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720646;
	b=xmngrLjQaTW3axHXY4H9dwwguCCcySy2If0zA96JnKhR3DMpya5dM/rHq8kw190V5g3D
	 sXKmY/d7cfFBkKa4rnDeoEZAmyZdPYl9GFDkWy2HhkWjWH9BhzBGdG8el/qQDUWFaT7o2
	 iAH1KsYiPybNOYySgIwk/T+4pT7dCtnfdh8P6+6DRyCejTVG8ayAYpjmrhCzYXWjSZgeM
	 BGtwRHIPbawUl2QVj7u/mMQmvnrU3WVINFLWrD6wKeoRiJyLo0Q/vwSlhF9E+aIJfDQqb
	 yJoiS6r6IqVfdBvGwVkmcvwGwPrjvXJYkZmGE9IIIoYp1JYBv/hAr6v+MD11HHY99tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=9bEqhEG0ReLkNp4q4JV1/G5tE1wWuHxXz9h2vB+bPzE=;
	b=wR4Rq4JDgVTaWOh4gzzd579Orbk2x+0focLrZf4BG0NYSAHKncNtL6w1jAJexKdjAOcD
	 mogj6wmaZpjPrabSbAeDDLsVzEea3UDKEZk2e9he0DFULLkSg45Qp8gVJ7bbRZGZqgqkB
	 +9q5GxSbvzMKILwseol97O5qLaTobh+X+wFpRMHP3IXerLJoRP+SWtIA3SPr6nQ4z5zVx
	 m5Cn99tNlAf8ujuGSaatumRrPcy5EnTeAp8r6EJ0sIAr/VXCP0VPNYWgrzg3npix7N6Cz
	 qp7XHeaBfQ1kNM6IIWVApPxY5FGF6MiT9kj2k3FmrlE5C8NaiAsLZJpDuVWfRdtRitQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xqh6hx5Y;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A583606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A583606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xqh6hx5Y
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4f1378d7ad7so5046583f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798720643; x=1799325443; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9bEqhEG0ReLkNp4q4JV1/G5tE1wWuHxXz9h2vB+bPzE=;
        b=Xqh6hx5YN3nUJXMk2S16mlzcWFJJ8DSZPA8I3VAKe7pGCgvfWSGXjPvgAQW4ejSdc5
         GuhIb2MSjHO5iyhvftjZaNhgQPcUFo4UlquuhdfyD6/hIS2hP/hOrgb5Dyi/L0xrG4Vd
         koQy9Aeu9dXgSLEbH8vQk2Qx51gEhocAEIITgzs2Q1blpWuLRwCDRszSGsc01X23uCvn
         4cpq8M8z0K+IQ1nQARomACDSXrZau85zYf6gX1Fs7ES5ipv5TkaHwtaUrAn9IPnL55nB
         EwDnisi4e2cRTmsehXmV4yQVJNrphQYfCQHxFaZvbTbxuvvVE6eWltlwYrriPJx5uRX7
         WM6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720643; x=1799325443;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9bEqhEG0ReLkNp4q4JV1/G5tE1wWuHxXz9h2vB+bPzE=;
        b=Sv/5HQee+Fuap0vuVJHUgMz9rmAzICYYpopJr5m4CmbZT9ZsADMA7KDc/66D3GZr4W
         XhBtXfMr0gV+JcTuZt7BpmMsD5wvMFRayhpGNxB614HXpwT2LUKVGS99UqkyoSyIPZ5u
         9GO/Eq4d45kV4jsynu02vSqVNLuC+PEeg+se63j29WPrw8s7qbb36xt4hHCjpwfY/Wky
         rmUQiWfkVKU+fGMJaksq5HHI/L6BxLJTcSaRzwAJSOrDBgLB13/aE47Cjf3KwjLwUuG2
         HOaBpofLI3kpKI8Z5a28b32Sj/8GwJjs2KcLSDDIeSCIJEMkqzukhpR8LTvR8cq9o0HN
         Iglw==
X-Gm-Message-State: AB4q+uGHrS7xa/G1oVRjlGd8QGOuBqGrpuxnr6vj7IIr/XfOEv1/wdul
	v5O9Vg+fKIkFT+fE39WK9tvl9DXPkfo25KjKU9rRkFsQUC1C6DR20LBGegl8cvf7nfoLHzUCzWy
	QOQz0cNScqSuU0Y6WRMALSG0ZYHoYeo4HuwOjL+X9ChrCSdm7cGjLC/JIBFfaY/lbUBCnWQuuXj
	ErRcKaUGjzp7LlJA830IfpKSvwpDUrnWgrJuNs+eFF90pJ8BBlRViaxxI=
X-Received: from wrvi2.prod.google.com ([2002:a5d:5582:0:b0:4ec:ed4c:b619])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a5d:5f48:0:b0:4f1:6f40:9604 with SMTP id ffacd0b85a97d-4f16f4096edmr16722309f8f.8.1798720643244;
 Thu, 31 Dec 2026 04:37:23 -0800 (PST)
Date: Thu, 31 Dec 2026 12:37:11 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231123714.2399307-1-smostafa@google.com>
Subject: [PATCH v4 0/3] dmaengine: qcom: bam_dma: Fixes for unbind
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, tyler.baker@oss.qualcomm.com, 
	Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

On Lenovo Mini-x Gen 10 (X1P42100 based) I am using VFIO-platform [1]
to assign the QCE/BAM to VMs.

During unbind:
echo 1dc4000.dma-controller > /sys/bus/platform/drivers/bam-dma-engine/unbind

I see a system reset quite often (SError), looking more into this,
that seems to be related to runtime PM, with those fixes I don't
see that anymore.

[1] https://lore.kernel.org/all/20261024161902.2093581-1-smostafa@google.com/

Changes in v4:
v3: https://lore.kernel.org/all/20261209125839.203681-1-smostafa@google.com/
- Handle error case of RPM reported by Sashiko on the last version in a
  new patch.
- Update the comment in patch 2 based on local Sashiko run.
- Collect Tyler Tb

Changes in v3:
v2: https://lore.kernel.org/all/20261023101536.3965344-1-smostafa@google.com/
- Rebase on 7.4-rc1
- Collect Bartosz Rb

Changes in v2:
v1: https://lore.kernel.org/all/20261020180804.140766-1-smostafa@google.com/
- Collect Frank Rb
- Drop call to pm_runtime_dont_use_autosuspend()

Mostafa Saleh (3):
  dmaengine: qcom: bam_dma: Take a PM ref at remove()
  dmaengine: qcom: bam_dma: Do not touch remote BAM in remove()
  dmaengine: qcom: bam_dma: Handle a failed resume in remove()

 drivers/dma/qcom/bam_dma.c | 37 +++++++++++++++++++++++++++----------
 1 file changed, 27 insertions(+), 10 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

