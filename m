Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427422;
	b=p4WR/TAgSxtsl9lsFjaB6kH8NQ04XZBUMc3Bjc1b2R5JZab1AtN1O2bY2Tmj1vdNeDqR
	 wPAdfwx6CyUNdHq8t2HwTcATIlIMlJhzB2YCuBnjmLy/hE8g7SpshiAVFrCEfyW35d7BZ
	 m3+0+EhwvjWm+iNRK+dXHJFYMwZc9ev/LrENPQiBnO3lnACkVGLorluPwa+Q1qfBxjcYC
	 NoZ2NbYlBImlL7X7LlUusyUuttNl+VhFdLguHRcbI0EihV1LdvmjIiiE7PuGAPO84EDZZ
	 TZY8wqPNKZLidd+lBKtU3Cm3TcAGqrFs2zPXG/5hq24xojnsyeH9aU0JM7SH2DeHrZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oRhPUUsGWpOonhouKddw9B1F3cTDt0Ukd2SXog0+Yvk=;
	b=5V8Ms9tk+yWKXpqSOEWiGYYnh2q1D4sH2Xun/ljvuC/viu/1Yhwsmi6MegSpaU/e1t4P
	 wjVJsYqpgnV6M7p+Tx3wfdDIlipnOiLqB80uI6QCu0Sw9dRHNtA0EXX3ovdW6loaooSt8
	 ADHh471O4UFx4WcE6th/UBUUwCWX1BZb2EmuYzkktdo+1kERycQU/3fMkf9hhn3Aoaalp
	 uebRzrsAiqEWqNHQoPLxowfijztWO/ksamgR79BAWqORiNj0h8xz2e/QK/XvOJIgJGkcP
	 jmsA9L3l7bT081IHcuCpa6Cee2Rp123mlvVSXHmVTZTxQ7v0wN2ZfdJDJIuzXFNmi6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzUkwmwr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900B0606A69F;
	Fri,  4 Dec 2026 23:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzUkwmwr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACB4E1F00936;
	Fri,  4 Dec 2026 23:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427422;
	bh=oRhPUUsGWpOonhouKddw9B1F3cTDt0Ukd2SXog0+Yvk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fzUkwmwr5h2EAzAN+U+whxgrSedDNAHu5pDan8qvZVz09ZxVZ+c7rIVKTAKp/frqA
	 fVkUEQA+i2R7POYBrR1qCZQp8L3uaJRMpN5w1s7rTBm96cobetHqkTXyKHi7Qu7s/q
	 XLzRuCmBxjxuPxh0sy2fdx6IQy9CzrazEgjXSFpGIEOsay1ogedc4YLpIgh5WbSpq0
	 Vmimh+fuO6/WLXMCGtfX++z7ffrvGzpz45gzFtKXsAQN/Us71ei1gEMMvygZ9oTOQA
	 45QpJsdpZsns7g4Y0TBXb5vLKn0QjhLWteydl9bQOiPqZZcUpq3NNpAAvXtACRICVV
	 aEJhnSuix6P6Q==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Anjelique Melendez <quic_amelende@quicinc.com>,
	Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: pbs: Preserve trigger errors during cleanup
Date: Fri,  4 Dec 2026 17:36:20 -0600
Message-ID: <179642739273.1649732.14397083368050187817.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261117-harish-qcom-learning-v1-1-9bb3fb956a9c@oss.qualcomm.com>
References: <20261117-harish-qcom-learning-v1-1-9bb3fb956a9c@oss.qualcomm.com>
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


On Tue, 17 Nov 2026 09:55:08 +0530, Kusuma Harish Etamsetti wrote:
> When a regmap operation or the acknowledgment wait fails in the
> trigger loop, ret contains the appropriate error. The final SCRATCH1
> cleanup overwrites ret, however, so a successful cleanup makes
> qcom_pbs_trigger_event() incorrectly return success.
> 
> Keep the cleanup result separate and return the original trigger error
> when one occurred. This lets callers such as the LPG driver detect that
> the PBS sequence was not triggered.
> 
> [...]

Applied, thanks!

[1/1] soc: qcom: pbs: Preserve trigger errors during cleanup
      commit: d1a7aef78ce599d9f08f619c9c67ba7500417373

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
