Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835211;
	b=x7tskTiiABMoqU85n8ZiQtCD/bRAKtmrGUvdVDDhznu+W9QPVC6I3SX2V4YOKTSVoM9g
	 658GPfL9kfBIeDedwC2HsJzqYBO+G4XnbwO2p0nVslF4rAkwFSaoVKvoQ9x7v+0mH9qHb
	 V5NbPOAHhaoFG2gMcnZYpHIwPPJ6H1yjD5tD9AMFISwZR9jUv8Pnmh1wdREYkb6LglL85
	 Qd+ROl1JuIwHytDUiQWvLmFEZ0nfh1XIfDJJsudnPB+CmZGTFMVCPB0P79OmXdi4L81vl
	 u7ZpDB5f2Du/80QfpmjRO3Zj9hWUtGcY2fkWt2HShJH73uwUbpxVLy/6qQLQiM2g1Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=KvUZLW0CO5fETKsU6vTK+M7XiSkQtNAz3aPc3fThE/V55Xj4ps96BSLGqL1C4cp/ZGGc
	 vuRwVMDUKo6oLj4fRwM/0py9NAYDzTkggj4DC4INB7AYkQG8xolht6rt443fFivMuDIks
	 7oMPSCVKk5gL/fTB2o6JUz5T687RpFI+6tSqlzFvY487CdgTMg9daSFDUSNOQMvNui/bh
	 r5HgCFQvFHdDeEWsLYYWrv9xHDEHYc2V0bh0BgbdijpIZyyyAe+agkJcKZuZPeTsq4q5X
	 3ZenwE3WWPIm2rKQB6KOCn3CRT0n25MaCOoYGRit4kqrgQjoFl7hEdX7xUKlXHX45kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qe1mifLy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C88606A31D;
	Wed,  9 Dec 2026 16:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qe1mifLy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72E911F00936;
	Wed,  9 Dec 2026 16:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835211;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qe1mifLyKcYVQx/17sZMSnwVEU1Qe6jh8m90W7x9DvFlM2wKe1wll8n2U/HgVwYQs
	 k6rFDYf++HgKy8/NPg0m0u6J6XHSokDc4uIYKB6b26SmDougPoE0hAxxfNGixh6x85
	 svFcrMr8oFSoG4PSu+UinYI9Tfaa3Gq6F0MHkhpr4ij2+Nv7oGUE8vPGIN21IIjxLh
	 fmcgyeIVtSuHuLmAeZnW/TRmrjZvXfsO/Qka+kDNq5xMd8av20Vd7ZzSMOiljUj3Yi
	 g4fbl2EiMs5kauUsZ00vyzVRUYrSYeCaO9HReRlmFOMbVG9kZYCJGTx2X72653jeyt
	 bTyfjN+9DafeQ==
From: netdev-bot+sinfo@kernel.org
To: Brian Vazquez <brianvv@google.com>
Cc: Brian Vazquez <brianvv.kernel@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Pavan Kumar Linga <pavan.kumar.linga@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Madhu Chittim <madhu.chittim@intel.com>, Joshua Hay <joshua.a.hay@intel.com>,
 linux-kernel@vger.kernel.org, David Decotigny <decot@google.com>,
 Li Li <boolli@google.com>, Emil Tantilov <emil.s.tantilov@intel.com>
Subject: Re: [PATCH iwl-net] idpf: add read memory barrier when checking Tx
 completion descriptor
Date: Wed, 09 Dec 2026 16:53:29 +0000
Message-ID: <179683520995.3307.16552705368429260373@kernel.org>
In-Reply-To: <20261209164955.540174-1-brianvv@google.com>
References: <20261209164955.540174-1-brianvv@google.com>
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
