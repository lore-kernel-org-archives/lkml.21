Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413354;
	b=SASluNrcjzRrR0FxtnGIBT2JIILRsCkiAMhIi9PbZ+pIv8dR+gKR8X3CYyo501DO/YfL
	 oWgveif8VEaem8uU5zGgmdbCjq7MUNkuToicK/PIIRlVi0LK12s3iwHAnC7ps6o5v2HmQ
	 l4k72rV8FIOy+9nyKq6zQEnG3+pg40PgZ1Nlp+xzexyKhartlwOuNg0mh1aqT+x2E25Ev
	 dRqvcsIMm1V9b5U2o/LEukaccVCWgXi1kItSlmGTO2PY8XpilEE8Fph6DCh7m96LmlV5x
	 MEgREU3ZBtanmFkPAkRCto6wd1/TX4gXrtAph1rCg/z/0w5sBkYVWJk1ddZHGonF8Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413354;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KFi+bFuMudPE/173iE6fQZWOiG7NrFO0x0IrE7O9cPU=;
	b=nlHwNue6BfgzuS71qEON4CK8loomfFbVIQ2mT03FxPDI9trOIZa7MdZU/2tzD0MH8d9L
	 Q2+SqFZr05P1c/qDa1iiD3hQYhqN4Uz20ePn1TXO2VJ4rhndQdLDLIo+lDIf0Tr2qCF6s
	 aEhKxKBi1u9lgOC9OWbI3hAtCGAywNWQPuZTNgMfix0E0ijYQMW3GjBEh4DIbgpQPW8kD
	 VdM5/n4urBhw5+95ToSYSGroQlNbdcoyIH6or6JmhIH/Z7kpY3q+CgQRJTCv9B8GYW4hl
	 EhM7NDrsS80uv7Yae3wLJIn7OKDeMI/6rYkFQh24NOrFIiFOG97xBAqrsVd8002xd8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQ9hOtYH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE775606A699;
	Fri,  4 Dec 2026 19:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQ9hOtYH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6FFE1F00A06;
	Fri,  4 Dec 2026 19:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413354;
	bh=KFi+bFuMudPE/173iE6fQZWOiG7NrFO0x0IrE7O9cPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MQ9hOtYH33r8IOVTsYDvGItryOiSQG29qGnCViEJICepxWINPjKGPBOrlja3qomiu
	 UxeNnRTacg8f8VYWOuiLlrvx0udknJx1wn7m+D0QBA21ISQdWwS5yvIosT5lm328fG
	 g/QaLEFw8qwL3FDamCALCFuPnZchT5uxmTcjf3+zGoW3UOqglFVwb3gbY/0TgBLEON
	 nIL5RM/JokW2Mf53fW518xCshW3z219QBvSSQK7xH+Vto8CDxElgG4fRdd0R0fNfvP
	 NzHFxuFjqjmxA3CemdVG+tQ5KiX+8+ciN6E794dZ0oYamshZMBNA8UYWiuUl+kDtG+
	 WFhtCOroTKDmA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>,
	Chris Lew <chris.lew@oss.qualcomm.com>,
	Fabricio Akio <fabricioakio@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: smp2p: Reset the last values only when the remote restarted
Date: Fri,  4 Dec 2026 13:42:09 -0600
Message-ID: <179641334354.1124094.1492818239534262733.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125-smp2p-ssr-reset-v1-1-ed442ed77950@gmail.com>
References: <20261125-smp2p-ssr-reset-v1-1-ed442ed77950@gmail.com>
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


On Wed, 25 Nov 2026 23:50:23 -0300, Fabricio Akio wrote:
> Once the SSR ack feature is negotiated, qcom_smp2p_check_ssr() clears
> last_value of every inbound entry on each interrupt. Every bit that is
> set is then reported as a new rising edge whenever the remote signals
> anything: on the SDM630 ADSP, stopping the DSP raises its ready and
> handover interrupts again.
> 
> Clear the values only when a restart of the remote is detected.
> 
> [...]

Applied, thanks!

[1/1] soc: qcom: smp2p: Reset the last values only when the remote restarted
      commit: 954c2b1bbd77ffe4777f664931f65b00a8362b59

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
