Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610581;
	b=q4BCbVm1/XUtNQKeF3iKUxsGUPfgGSz9D+khlpRh2DNMVIeFgwPFjaCBruSi7BXr9G6W
	 qV9/nIs6W3LGESfpoNZ1Wi5dqeEBROT5e+AlkxWYgQfLMsRhRtlBjS4ZtmFaxIghLUnz+
	 rv3ZeDQs0VxjYj5eWbvQwD6i6Xx8qHQmIPTH1WNkQMXbW30CyXtPi3UIiRFByynmz2y1i
	 u5CCyD5Qv16VINSSSsRAsgmQbhX78SigY0oO1Q6xUX9EnSmmM/dE/t5fFCHeQAivOgEKK
	 /hKJYQb4Lan3cpnmua6nEVquf14ILvc1tmBu6Lq/c4GodEfnUnDVBcnzrqE5mBhhB4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610581;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=5oh4juus39ECTHHSdzpcWs7LADl+Ywa+voRptEg50MYKFhct1dK6E1jNrO/AbyvUTg6r
	 1KM0pS7bUvvudAek0p0wvgr6JjHa1ko9iN402D0J12kBLpVVlSxCZ7LZuSj0ca5sBu5jS
	 7+jwt/MJk2c02SL2V0Dt22rDHnG8IFxHwrPzm+K/S06OWDPyVrqiX36WtKGn1NNr9F2vs
	 /w/8g48GWT1O+FPEO4WoT7XXIodXvaEQ2uOXZb+gGn722bSlXasL1WPWTOuRtVAGEPjnR
	 8btOmcM6HcDvQRrPjU7a9rTk4kQohs6f3xgc8D0XhOlsF2RweK+SCQLI//wNHrc9itw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nn8Nh5KM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C02606A32D;
	Fri, 18 Dec 2026 16:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nn8Nh5KM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 684B41F000DB;
	Fri, 18 Dec 2026 16:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610581;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nn8Nh5KMJeoVsE2RJICBrzwixGX6Xe+avptkOEndDZn9fIGWrymWdn/eWiMRQYjl3
	 YEk3Kpt5HWhP3v1/yI/7+DRA1A/u5XJsF4mIUEMBDStpV5iBv7BO5MAm79aVj0YFhd
	 nuJyKSgQdX9KNNqygU1smgk2Ril8Tt0nN3E2/BR7jV+78vMEExyC+7irvQpMvRkVtR
	 K4PRo+XyTfuC3xXy2gyQ/059T+mRv16ku1/yhu/21nqry7hAozYr/H3D3gA0pu2wsN
	 Uno89irX3fCegPH+c3GaqVbkbOi0lyB+bDI3kprs6cuARKTf6gsynIDAEue8l1tyd0
	 FvASERfgozTXg==
From: netdev-bot+sinfo@kernel.org
To: javen <javen_xu@realsil.com.cn>
Cc: hkallweit1@gmail.com, nic_swsd@realtek.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] r8169: fix LTR latency values for RTL8127a
Date: Fri, 18 Dec 2026 16:16:19 +0000
Message-ID: <179761057996.382569.1170755351594772425@kernel.org>
In-Reply-To: <20261218033908.574-1-javen_xu@realsil.com.cn>
References: <20261218033908.574-1-javen_xu@realsil.com.cn>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
