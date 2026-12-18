Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608101;
	b=Z0f+tl3OrrBRMOcPYdY80CTIEsVqQZY0mz8jVgHk5IChsihKqwbXGGqX+0AKa08uzzsp
	 9tk7z2ThOAFXcatB4vbpjAnVYLIzSi4tc6wg2ZwwS9IlXq9GwOz6qRTKNaBFcjIuYYwbB
	 PkbwYM96INMZ9FOtBzy53U+trALVTnazZesFzjA8XSMTb71I5KLzyUbjfvh60JkDWE7kF
	 t+pTy7PYYviIK2bNHcy+e/P2GAlmTnlvc0FlnN7YVE59UDZrNKWwlsG2YyhVWjpiG3nP9
	 mHqnNIeFkzPQWeFMuL1YD0ltSsqkhS7ck/eHJL/3Ai2xSwIEKLQ9wIuVGRxdb4JJsCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608101;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+tDQubddLl+I5iGtYUYoNIg5lMM+z/38LM00vTxcZiQ=;
	b=oQ6wepvS6bN8dikJXhykNfwjqMWdZDy1TeiWFKTXAQGaAq3AQZE5yns5LdvX9T/ZwzyW
	 aoThdS2ULhJclbx+8tdv/RFhVjip2TrYtiBLDvsI2aZpeaCYuO9vFUNFfMiyp5U/fHFVd
	 PCUvNDOhi0bNtsJHc+Oc+nqMWUVcGvXEkrInxKH33/PBW/HIU13eFc24U/EJ+S43e0Kuv
	 FXxJNTqFKwmLpxPQwC7f4uVkBbThuH5xQeTCvl3xoiBOg345CGNsBriht/d0FaPHkcb/5
	 VfliPBYwyJBUkg6WYC7TokTiB9WSsX4zej6TAAgHizOzSBUsnAenkFSLI4K3AN8L5Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8UMRsqn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99F0606A32F;
	Fri, 18 Dec 2026 15:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8UMRsqn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C57701F000DB;
	Fri, 18 Dec 2026 15:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608101;
	bh=+tDQubddLl+I5iGtYUYoNIg5lMM+z/38LM00vTxcZiQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=m8UMRsqnujdP+I5PCxalpyQXrFdQWTDpKcHX5ayLKggKJmh2+EhMmR24qEr9ZJmGN
	 78CUO7x0Szktlz6LjemNLVLdw1sjidLRSjd32xHCli4XsUsvedbA7fafuQ9BCTQgJf
	 k0r2cPmn1VhZ2JABbpnhcWIei1jDcYcTSB3W6Xee5pEIODxk5+cYrOg7VDaMS8bRb6
	 CJglJtVmpMSUq3aQ2JB+X6hezeyJVV9ru5+7+47V3WAx2J3YwfDBA1wXYiK6LIfO/x
	 G+jedkp+bihdDt5Wmx605pgZKA+XF6N5ts7JwMQ3E/MmW0X2Kg1E8jucXPlCpt1FgW
	 poP2YXyFzzDAg==
Date: Fri, 18 Dec 2026 07:35:00 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Petr Oros <poros@redhat.com>
Cc: Paolo Abeni <pabeni@redhat.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Andrew Lunn
 <andrew+netdev@lunn.ch>, netdev@vger.kernel.org, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Aleksandr Loktionov
 <aleksandr.loktionov@intel.com>, Simon Horman <horms@kernel.org>, Michal
 Swiatkowski <michal.swiatkowski@linux.intel.com>, Grzegorz Nitka
 <grzegorz.nitka@intel.com>, Paul Menzel <pmenzel@molgen.mpg.de>, Wojciech
 Drewek <wojciech.drewek@intel.com>, Marcin Szycik
 <marcin.szycik@linux.intel.com>, Martyna Szapar-Mudlaw
 <martyna.szapar-mudlaw@linux.intel.com>, Ivan Vecera <ivecera@redhat.com>,
 Alice Michael <alice.michael@intel.com>, Jacob Keller
 <jacob.e.keller@intel.com>, Jesse Brandeburg <jbrandeb@kernel.org>, Patryk
 Holda <patryk.holda@intel.com>, Rinitha S <sx.rinitha@intel.com>, Aaron Ma
 <aaron.ma@canonical.com>, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v7 0/4] ice: fix DFLT Rx rule handling for promisc
 and switchdev
Message-ID: <20261218073500.53b6d943@kernel.org>
In-Reply-To: <20261218083524.94320-1-poros@redhat.com>
References: <20261202071642.2527605-1-poros@redhat.com>
	<3891eada-4970-4494-a1c5-9097559e6f86@intel.com>
	<4b925f1c-484c-434e-aaeb-dce328f3a21b@intel.com>
	<20261218083524.94320-1-poros@redhat.com>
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

On Fri, 18 Dec 2026 09:35:21 +0100 Petr Oros wrote:
> Jacob and Tony acked this series on Dec 11 and it has been Under Review
> in patchwork since Dec 13. All four patches also have Reviewed-by from
> Ivan and Jacob, and the Sashiko findings are all answered in the thread.
> It still applies to net as of today. Is anything else blocking it?

Please don't ping us if it's in patchwork.
Backlog is 1351 patches right now.
