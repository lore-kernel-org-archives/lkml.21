Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608322;
	b=uxJ3TzydN6yb2ZCbYGgNAetGlfuy8COL04NKyvlbBd00n9bBGoIqeU6CR+Y4gFeHFzsz
	 KG4uPi9W4jXNqmyTHy9M1VXxWaJyurZLWCOlHebpyLEPuPQSFQ2n55UskfA5frspgPXyT
	 D2Uw9LVnohaa5hMhCrmgwaZ+KLcKX/Q7ALoLc7er70vqSTDB0PUIiib/ktCSEYMxAH6OY
	 49vU4eKGiKHpga+jBVZSlXTAH2mpY4CuPSfY6upRn9hLX63Mx1WoAGHUuoaxZs0zT7WGg
	 /ZbEzLCZAT2oE6IE4UMKysJS0wTi7KvLd7QELy4LWeyr44OBr/GdmHLcCr4XqcyYcKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608322;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dlTwF51x/LhN8z/T/dK84bm5jseipUI5oD2ZsGiewNY=;
	b=YuCzadNwqbctiIN+RiaAyTQUQHfpBm36XDOVHwlxveCB5VNpoXU8dZnDmcZY5BJ4wQdi
	 +kC5YbyvkjETU7DVMNGhIwWcfTqVLTgY7hOKhWS8rV4uz5YIS12B3pY0VFcxnAw8ToqAh
	 2UhPkDSlcmBj80rRYYsAApBl9ylt23fBobd6f9dB5zRmeRGyiPpnEt9D8ukvQ4pCiq/W5
	 YRbi9cz6VwZ5wpWQEJMBivHAH4sTlEE6hWJiOnA53u9xZ8TkP/Iek3q0X5iVgGSo5hIwk
	 7TWuJ3+SNlkXJMPxOAf0p4KunzRpHyBVdMtF4/c4beCDND4ZAXkdyCVyFP1I6PF7GyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUOHZgn5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA6C606A32D;
	Fri, 18 Dec 2026 15:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUOHZgn5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38AA91F00AEA;
	Fri, 18 Dec 2026 15:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608321;
	bh=dlTwF51x/LhN8z/T/dK84bm5jseipUI5oD2ZsGiewNY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NUOHZgn5krhDGgbaLGrwYHaDjTfzcf0FQ++NcSbXUQz24vJQWc0fieL9dwl3SYrA/
	 N9F5zjxkCzLW4Ly5Srz3VGN/pQOKc3CZgigtAA7ymj85l0OgstHqgPMaNn74DlhL6a
	 +JU8Y149XhQXa5kbdwmzio+QWti9SrPQOJ/jYtC4ZDqI5XWN2h14huveGoMQNmReQ2
	 hNxHQJwCYJl/UwFv3H02UQ9YxSPDf1arVeGIKZ38TWTengrr902w8UEdi3IUbOatQA
	 ABsqRpHxWrKBd60qi2ET0ybK4BrznBnzb/oihlYsxCMcX8ohnTBCifdr+ehSDi3m+T
	 O3hRZfSO4TsJg==
Date: Fri, 18 Dec 2026 07:38:40 -0800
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
Message-ID: <20261218073840.67374a32@kernel.org>
In-Reply-To: <20261218073500.53b6d943@kernel.org>
References: <20261202071642.2527605-1-poros@redhat.com>
	<3891eada-4970-4494-a1c5-9097559e6f86@intel.com>
	<4b925f1c-484c-434e-aaeb-dce328f3a21b@intel.com>
	<20261218083524.94320-1-poros@redhat.com>
	<20261218073500.53b6d943@kernel.org>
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

On Fri, 18 Dec 2026 07:35:00 -0800 Jakub Kicinski wrote:
> On Fri, 18 Dec 2026 09:35:21 +0100 Petr Oros wrote:
> > Jacob and Tony acked this series on Dec 11 and it has been Under Review
> > in patchwork since Dec 13. All four patches also have Reviewed-by from
> > Ivan and Jacob, and the Sashiko findings are all answered in the thread.
> > It still applies to net as of today. Is anything else blocking it?  
> 
> Please don't ping us if it's in patchwork.
> Backlog is 1351 patches right now.

That said this is so old IDK if the bot will reply.
So in any case - applied, thanks!
