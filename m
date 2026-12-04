Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427425;
	b=Gnj2/58Thv5Xyt5W3g0wTCKKHqsqYigBLvarCBY0Ke3OSeECamFN20xnL4YSGbiRI4vS
	 4J9C2q0m0m5y4PZEXFuaRLEHI9Wt6ITBTUtwlE8lJkdbG0VfHVDnbiFjpujID7NRhAkzV
	 bxWzsu31poMjZRHnGWtjWTWqY7GK5pk4qSYu+cqOUqgfbIOSpKRV+8onFv4TPLPXa3Xbr
	 roImlFrROTvI/7mEnVAymM8Zq/ibcO/NvRC70mMNDYIfYU5gkbfpibHqP8zaOwSoJ3nDm
	 Yp5WQRiBa8cBMr2XeJ95mZRxoZfWD0Rkzm6YbrAB5IyoUHcksj3NZ8+5WT4RK1OvZ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427425;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=I9R9ILkWFNZhoZ3Bf83r3gCHm+BqxfXnKLpcJHZLlws=;
	b=PsIMlhtBaG4axjT007/0z8CdiL3ysiR5XvqpJ28mIIsHuJHVRi5K140JszRvelToqknr
	 8bmyy/4/Y3OuQLI/pv9NGKY83+jSQzcjMNEUjc8OyZ3QlYDdR22xkFyNwCDxl5F3aaDcv
	 ybvV2HBwFNdYcapEAfvuPWIrH0Z+6XWxnIYmVhzcq02q2DRwrSwlrVUCMWiA8eJRS1R/G
	 glBOuvr55hyKdRgWq/8ktbBb3BX1OHlqio9LYCpNdSiaJjx7NsA1EnUFEo6cBoHc3KWVB
	 KPwN0XBleIhO1SCjtCqL+xKCwpHF4qVL4old+Sp9JMBxRHFizrVqZ/Jrs/3fKB3+wIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4oAyhaK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B55260A6F70;
	Fri,  4 Dec 2026 23:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4oAyhaK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA2901F0093B;
	Fri,  4 Dec 2026 23:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427425;
	bh=I9R9ILkWFNZhoZ3Bf83r3gCHm+BqxfXnKLpcJHZLlws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i4oAyhaKlrTwyyHCCpzlyE6J6VSuKQ/GX8D5Vz1cXMbL2PovUgQnV4gNQ6VYIooyq
	 yAELSojCIZO+bn8y4Qg2DM8tSzUXkJS4ZxoN7NepI8SsbclaOyK4Pti+SW8pVr3d9b
	 dLCLTVRZsD95TjgWhXJDO6ygxrb3upNf9NJlJOmI9Dsns3UJTkP8bhmBc/lLLU3W5S
	 pNCzUhGbfjec14B4J/0a319FWbuFq0lp9O/n1kRXV8Ur2VDkSjno4LmGPdL/BKEkRl
	 X6g+BJpK+rxau4GIAIBr99kQjbpAmuRETLK7/RX+//9xXOVMUyX4xXcgIJhWAxnykQ
	 ExWv0vX1bNzXw==
From: Bjorn Andersson <andersson@kernel.org>
To: krzk@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	Pushpendra Singh <pushpendra.singh@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] devfreq: qcom: bwmon: Reduce zone1 threshold count to 3
Date: Fri,  4 Dec 2026 17:36:23 -0600
Message-ID: <179642739290.1649732.12631994736110754010.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261119114426.4050161-1-pushpendra.singh@oss.qualcomm.com>
References: <20261119114426.4050161-1-pushpendra.singh@oss.qualcomm.com>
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


On Thu, 19 Nov 2026 17:14:26 +0530, Pushpendra Singh wrote:
> Reduce zone1_thres_count from 16 to 3 so the driver can lower the bus
> vote after 3 sample windows instead of waiting for 16. The previous
> 16‑window delay (~64 ms) is too long at higher FPS workloads,
> causing delayed decision making and measurable power regression.
> 
> Power and performance measurements were collected for
> zone1_thres_count = 3 and 16, with the following results:
> 
> [...]

Applied, thanks!

[1/1] devfreq: qcom: bwmon: Reduce zone1 threshold count to 3
      commit: f72fe18f5ea13f209d91b48a611e20e5b18ecead

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
