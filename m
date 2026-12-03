Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269751;
	b=iPPzUIJOLWPEtrtpGdsS93wBsIlnIeZ5c3sNkiqau8RhnSyzn60pOW0Sj2eS6/niHx/G
	 7RieF607aIrkFXf+3d6ROvZCr4D+NOlsD0964k0vOYcDICD9gEAuFy4Py9ZoKihojqcsK
	 6qpHuA6AZOzoHv9/5fiEF2xRm9yLGNpkI8fGrEz9VxWZXfKxX9Ir/XnLcO0mBXYeeg/Y9
	 zRx37o0Xk+6Wmee7AzlHdjEU5NuQBohKIjAtHu4PQSO+0qLSkGij8ygShnwZadScAyoo+
	 lxzMhNkURMqgFvcHlK4HuwKzgkExJ0COHNPf2Yibg8bnwbxlPlKH/TvRTqcWWzPuQ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269751;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2HLTXawU1l6EICNFiNkejxWTO+UJNkDsh+eC2JZQwVY=;
	b=nOaGJSEa94F7Up0oU8n4UKlsZyM+i24jHFlJRDWdNm4+qynQd6R1YDEEAmQQGCDVrmTQ
	 8ezhy0weJNb4yyc0BoIkrXLV+9W4BbqQaMMrEBvS7y5rPYaBssSSIBS4R6lYjC7iFdj95
	 TplQcKeHDihpvNf06ywHMQXks9d3TZ76lCydOwmCNoC6et0WvpjwGqdS7K4WU3p7fvpdQ
	 bXcKHHW8EYGC612xc1aQcyiatC5EvvdfqokoaJH0Dw3G1mRXY7KyfBbvWZLaIvrw3YErV
	 R1LwN+LAejGoPBvBcnCMJJP/k2NDaKYLgA9axeobfyg1k6SfZy4bmzjVkx4O+RsSrvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFVZvyUX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 895C4606A687;
	Thu,  3 Dec 2026 03:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFVZvyUX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B975F1F00896;
	Thu,  3 Dec 2026 03:49:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269751;
	bh=2HLTXawU1l6EICNFiNkejxWTO+UJNkDsh+eC2JZQwVY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HFVZvyUX2tUuoN/z3SaLlmpEXanlJ6wqfqugWLYE+WtWS/fATuAmiPc43P1I4iB52
	 CKXLiv4bD76BlZGzZoyZYA/2azQWbLsOTx5qjRzZFts0Q802zOqMq1g5okc76ljrXQ
	 0ivWNA7eVkeSkoIv8prsQTyjtpXFoGfpFgdIwglz9SKmyjfJeko+uDo26/bJLoxlFu
	 f4AAjsKqeW7GkKOqmtsVYp9eQlz2ehlvF+H/9RlJSCuZwha/41A1Z4JOByvcWGovE5
	 XLf8g7V1py4haU0NE/x2rtW13UTksShYHrhoL1k07hmLWownWn1hhXt7GacPEnZcyT
	 fOV5T464lVTWA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Andy Gross <agross@codeaurora.org>,
	Sneh Mankad <sneh.mankad@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: smd-rpm: Avoid out-of-bounds write on empty error message
Date: Wed,  2 Dec 2026 21:48:40 -0600
Message-ID: <179626972573.564856.576009375401237422.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118-smd_rpm_oob_fix-v1-1-e233c4262caf@oss.qualcomm.com>
References: <20261118-smd_rpm_oob_fix-v1-1-e233c4262caf@oss.qualcomm.com>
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


On Wed, 18 Nov 2026 18:19:58 +0530, Sneh Mankad wrote:
> For an error response the RPM driver copies the error string from IO
> memory into a fixed size stack buffer and NUL terminates it at
> msgbuf[len - 1].
> 
> The copy length is derived from the message length advertised by the
> RPM firmware, so a message that carries no payload leaves len at zero
> and the NUL termination writes one byte before the buffer.
> 
> [...]

Applied, thanks!

[1/1] soc: qcom: smd-rpm: Avoid out-of-bounds write on empty error message
      commit: 0da87f9221116664d9ce560e02210b862f506144

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
