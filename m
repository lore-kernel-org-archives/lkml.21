Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491290;
	b=f+osbjmrnKHK9yRBICT8ZpsUiT3MksvOn0Tp3lea9VICRiJCEbO8jOoDSqdt4izZ6vDC
	 aQvUhQSdZT2cYkBFFz0JEtRX7ofHOj7WAL56PkirloEduB3y0cZPNWp3t5cD3xKfohp+Z
	 4YcWq4x4XC8vlsnyXe5OsJiJx2rYmor6CnHoUCSY2zev7gPdFrq5Ccbecx1lY8QouYGoW
	 E81qBmP+W7MR501U9v2yaOC3fAPWB17yGgUYBDFg21LsgOVuEW9JLAiiJq7TFW5/wivDi
	 nsM/7dsEqMj+0PySzzJhYMNG7dDbhxdChUB8sMbPwYZytipjRimWu3uYfYCsGCbBimQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=U5/WBPaiYNcVLuf4RUss9DGqef7slNZZnNN4GQ+xF2uWY8Mw81953I2QprjUyx38ysyy
	 xtfRa4B1kzlhLUwuz+WvOyt71U5rke3SRfsnbH4NUQEo1kA+BbZVByCVo4vtSTgPNmzQL
	 8/38r/FSg08AybPGB/DzUqhZup41Mv5BIB6z1JuE/xvNlCjx6v6n8ZowqszuT1nSXdgb9
	 EScHo7cmpWzyu7kAx0e8PHWKmLz2UxWjn30VX/R0WtKApqD4mRV7t5dxYqYHaz+q0mfaL
	 aufE4E5I7r/JK6TP2o6Z5wPLNAi/y5k/Kj6maX6rmuXLaHpif7jNDIhb/QKN4RMgj9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBsEhwDg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F389B606A31F;
	Mon, 28 Dec 2026 20:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBsEhwDg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EECFD1F000D9;
	Mon, 28 Dec 2026 20:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491289;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RBsEhwDgoexCuyi4seb/QMCdFLBqd6v88hs+0mlnKMP+hyV6bRv67vjs5QoqPE6s2
	 8W66wlOmJh2XNPFnRMZ5G8rMlNh0Km8S0CZVKz1tOKQUtku3aY1y40amloFA6PSAGV
	 nVPmbP4p8TRutWN58wCwqMUW38jfcrmEjDdnRzMmoVoXL7zjgl0hh8lauC5sJF9Qe2
	 zVDc1i6lsb6Zsof49G1YOvshY0pbODdrTae6oeflpY0KRQyOt1I4N16YN++Y42Uz8B
	 J6BkGmTVsIwE7QIL3CGzvromtq4Hyi8hK0h1I0JOUJM3xiX5VTiwQs/hpNFWUubwv2
	 EddP+lL86CGFA==
From: netdev-bot+sinfo@kernel.org
To: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
Cc: Chris Snook <chris.snook@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Zekun Shen <bruceshenzk@gmail.com>, Johannes Berg <johannes@sipsolutions.net>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: 
 Re: [PATCH net] net: alx: Cancel link and reset work after dropping the mutex
Date: Mon, 28 Dec 2026 20:54:48 +0000
Message-ID: <179849128850.3287.14240660377418107112@kernel.org>
In-Reply-To: <20261228205033.69420-1-wang-p23@mails.tsinghua.edu.cn>
References: <20261228205033.69420-1-wang-p23@mails.tsinghua.edu.cn>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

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
