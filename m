Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594902;
	b=dR9P1MHyy9Hiisj4JSEYXWlaBg1XKRQtOlF6E5QmQaKsj7jrbfG7fNOOtHtMIjkRcEzN
	 k2U9Yo4mGH9E3gaxHxrZbNK+qDoozsvFNM5CQjiLx5piyU7QINo5Zd7zeEsdSInFlGqkF
	 C1gbvmy1S3diPOawm6RqguoANN0iP5q/W9coC8K7W119sog0Ti1v+vcAVIrqN37rQtq1Z
	 Tj6mKdA07o7gASA4BX1st+lDEhbSM6qvUXFBZsAzMrLQQ0EcZowVotT+IVs2XcPOg6eGq
	 i26myntoPFpTt7kDAeZ3u1CXTHECEWIJpcBQZfB/MvDIJDwKbxdstjAioAhLseXWKyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594902;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CywDNXaFnZFEsqnazjhvzMXh6JZd1zMNH4PZeQIEe6c=;
	b=ZouztLT9pAg4IG8NEN8I7zB5Pp33syugr34Rd+s1I5X2AWMZlZQno7gMXtx/h0yl0DWZ
	 vT9uckiCqd8xQmqm+E6AbNzWlkfCbuiqW06VZoM67WDWBt3aK1spd0+Gc+KISvZfxcxeF
	 UeJvko67dZSMaQMyQNTpDExPjqVU4VDLkDJ/nTH+Jp8iOyoyLgl0ohy+YW767A+sDeYUD
	 6i8Fy4/KL4tabPP2Q28FDZXhvF688YFG8ew1t+oAahtkPazcgFH6oA5+bthma8sM8TElK
	 rNAcjRBSIkKZlHeLEnztc2FyOADKd1DmjpwPxhos9PG8TxmLCaK7JDzKFrKKGgqP0iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jhwl27NP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F63606A68A;
	Wed, 30 Dec 2026 01:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jhwl27NP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18E811F000DB;
	Wed, 30 Dec 2026 01:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798594902;
	bh=CywDNXaFnZFEsqnazjhvzMXh6JZd1zMNH4PZeQIEe6c=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Jhwl27NPFufUKvcTKyjrIn9BGG/coIDxHtc2QVi3qsDwYtGfGp3fJ1EZeS0+bIYQh
	 BiVtMZrRT7KGOKwaSjSW0jS4vRrddS7Hibl9T7+qL6K+/rTn86S5/UPtDjTLWKIa+o
	 vJkstuxS2zxOW76jdLkuXWO9EwVEjzqCTnAc92coboTTKVA1gv4X11YTQkKo8NfZpO
	 L4X+H/UPItfhsxvnxGhLtyggrcZqn/Pigy3txIihoWuSlj/nVCNSd1J7AY0RsqgiTA
	 2b0AkeUrzlZR0rQjNpW3KpCbAJ5pgOmzqavFfAm0IxFiBVxcgDbvg7MD+GrB68jAJO
	 spCjc8Fu/wWmA==
Date: Tue, 29 Dec 2026 17:41:41 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Brian Vazquez <brianvv@google.com>
Cc: Brian Vazquez <brianvv.kernel@gmail.com>, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, Madhu Chittim
 <madhu.chittim@intel.com>, Joshua Hay <joshua.a.hay@intel.com>,
 linux-kernel@vger.kernel.org, David Decotigny <decot@google.com>, Li Li
 <boolli@google.com>, Emil Tantilov <emil.s.tantilov@intel.com>, Paul Menzel
 <pmenzel@molgen.mpg.de>, Aleksandr Loktionov
 <aleksandr.loktionov@intel.com>, Samuel Salin <Samuel.salin@intel.com>
Subject: Re: [PATCH net v3] idpf: wait for the reset completed state in
 idpf_check_reset_complete()
Message-ID: <20261229174141.537b2cc6@kernel.org>
In-Reply-To: <20261221194622.948378-1-brianvv@google.com>
References: <20261221194622.948378-1-brianvv@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 19:46:22 +0000 Brian Vazquez wrote:
> PFGEN_RSTAT[1:0] / VFGEN_RSTAT[1:0] (PFR_STATE / VFR_STATE) encode the
> function reset progress as a 2-bit state, not a flag. From the IDPF
> specification [1], "PF Reset Status - PFGEN_RSTAT":

Please address sashiko's complaint
-- 
pw-bot: cr
