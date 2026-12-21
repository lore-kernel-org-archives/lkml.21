Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829786;
	b=QFO+nCCgO1bkIU38W2yAKZfMxVQozhwTbdxEE+4lN3k01y20uTB8TfxfI8U9Bgue69X8
	 t+CHa890E3X09qTgO75+UpdUZ+/1WWxfCLVBpijfdQ8eEQxqwyyIU3wmv4Ob3ooUomUy/
	 5DtTqb2RiKFkGxV2hzgdLiYChxDeFVBWnAhaQKmcAk3GwtAn6+ppDZ8ZBuX83O82n0J4D
	 tPmxvxtDOTHh7qJ9z9XA3+N+7LwDgsPP6/WlnExrPZ8x+M7l3EXhN/Z85G8KZ6Rl2Iv/M
	 qNwxrnST1uJCTxciEkJxPesAjcNMBMeG4W6eGmpJPnW8T1ec8vf1s1+q+G00rZRN1XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829786;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=2F21+jiYpq1CnyHfDmmSstoXMWQSrfsvjiOAOb+9ljLkV6gHwSYANgy5pFiDzYpKjgVx
	 ybhNDs1Lh8CPQ3GVCmbTp+0FqW0pYoqsfmzdojZrG+I5/1TojF+vU50Ue1MXC2pZOMdb/
	 vSgOw8PJPYB9DdMg7iD8tSg6auvKlHeJl6kIOFvecc1/OQZYHXuTz2gcrxCMi9eaI+Xqe
	 ya/iwCngqNcYB63edsV5s4kKqpt2B9g5PRJRYeOt+4nYPkov84BTig5Pa2oi4Q89xxUoh
	 pQ7py8F4OCgG352lbi3c1NW0wc6frR6H0niA8PToP7jkkj5e32Cl30WxI0U1d6D8qDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aYaBNi/8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968C3606A332;
	Mon, 21 Dec 2026 05:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYaBNi/8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED1091F000D9;
	Mon, 21 Dec 2026 05:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797829786;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aYaBNi/8gbKNDd172B+J7HsQB1XPV0z/8sLVjNNyNCUQSBWpSB68u1W+ilNqbRIK4
	 s1089rGVu48TDVMNGhm/Z4cDkA3n0aVNRuwEdShNCdn6jwBP8Yc5XnmwVrGiKQiCeP
	 IE1lVtLjw2auObTFEC+gdCtegdR5L+ZSwUqGD/Scsy5ur/FyngBiA3NH4BT3qR5Fb+
	 KPXxlyhVjQjZBjsOOmwXZsYk/OgAKA3yy5RI2IQO+la00MXAaT/bH7ID+2196v8aWN
	 sh8v33iOIRR2lMcGeArZYM9QqNMbZ3o5WJPPF9tDccqN9vYS2RV8QLn6q/ypmO9g9g
	 WKHHcViTYxeRQ==
From: netdev-bot+sinfo@kernel.org
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: Kevin Brace <kevinbrace@bracecomputerlab.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: via-rhine: replace smp_rmb() with
 smp_mb__after_atomic() in rhine_start_tx()
Date: Mon, 21 Dec 2026 05:09:45 +0000
Message-ID: <179782978547.382735.1464892001350493218@kernel.org>
In-Reply-To: <179782946958.3834726.11712716810685720988@otcaix.iscas.ac.cn>
References: <179782946958.3834726.11712716810685720988@otcaix.iscas.ac.cn>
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
