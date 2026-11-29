Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960105;
	b=n7htqvOaT9LZkJIlvIir0GyYnPur9hYts80T231NX6QvGcWMgihZll1bZCGEoHdA+r+W
	 DK5NONXWNJ6gSCBJyP/JsQ3L3NnVUE4lHDBGNTNFnxf1UYb6jnmRFZgW5Ib5nF08mvSv4
	 ProNeA7t2jYTc5lw7WrmefCeIDX/BVCoxFl3Z5G6ZOl2jBFbTufa/MocYbJn3VnVVTTM8
	 mGZSZjYloF6o0perO68/5oh/Rut1Mhihh1OQmp4nlWvyrswZoLOK8ymtrelBXQJJ/ATAF
	 Tf3vFmnT6iUa32hKV0jNrVfiUJBU3ANk/Z3Bjsn8m8oB9eBZNjhzJKbH92Fp3nxae/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=UbT9wIQOY8V7Ke+169jjEHiOzrGNOGEALOjE2sodAn4gC0+AJogZ6KIMKzD7fl0lQFvk
	 FWJlwyhe6xVdGIlFJXdJGuvQVMixvHNLTW7UME3X3hXlw2mCPTUlZNX0k4c0Q/vZCrsJo
	 oJ9Z3GvgQ5HzHohbfwdOR9FSpKK6tLXd2ZmCxSuR6eVfBKFtSnWfIBBCY4ewiAsKxhH9F
	 5ln8FNU8iVI6XS/GbQ75OIGDb1b3S/b8LyEBG8YVax77VBR4eIE/3PTCyVLMqRTwClVSX
	 HJvGNusDQcLNRHBQEPbBp63mfTKNjekuOAYQqw8HN0LAWcq/YmCiEHzSu39txrXH5eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IecLpNye;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33ECC606A323;
	Sun, 29 Nov 2026 13:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IecLpNye
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 346571F000C1;
	Sun, 29 Nov 2026 13:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795960104;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IecLpNye3pw2VPc44UHxAeCADPAgurjtV10nWfxTC99q2i5lYmWfLKgQXDmqFoRjP
	 8W/W8xBNStmkaWnwOL2LoEtCshVoLLo8mCR1cfJl+LHMXMyADMpSHMRHohXxRDi5vk
	 enWrLssdezwUoRAByyVz+1LI92ZfbdtXBqtKj2eDJL93O7Wj2z93+f8lrPdeM9kfwa
	 o7vs9wXpqCJDBWjw32TrEMUMwdZXeW4MotPHJ3m7aAf5wdbU2BzjivON0uCQOwbK2+
	 RZYzbYZZEcGl+KtTGfo53jdMdEUUfREwKyNUoU33HCDQiwW9KPs+AuUiMSggSidIxP
	 74zUBFLd6rutA==
From: netdev-bot+sinfo@kernel.org
To: Vlad Banea <montrealtango@gmail.com>
Cc: netdev@vger.kernel.org, hkallweit1@gmail.com, javen_xu@realsil.com.cn,
 nic_swsd@realtek.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] r8169: recheck the TX descriptor after a
 vector-map interrupt
Date: Sun, 29 Nov 2026 13:48:23 +0000
Message-ID: <179596010374.3305.6692821856668760770@kernel.org>
In-Reply-To: <20261129134257.2722047-1-montrealtango@gmail.com>
References: <20261129134257.2722047-1-montrealtango@gmail.com>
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

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
