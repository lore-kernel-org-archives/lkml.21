Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.186.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703250;
	b=vwKohOlIHHWYasrBH6d5KOVA0U3wKrJ6yq9n+WPzHCvO//JvUxvW4QKlffmpSoa/pmqm
	 lgeAoHFED7nCFGA8HtHsE/gXiGvQ3PlFin1GIDXjdVQX2IUI6TKP2tLLIE5vAPVYVi/hF
	 gQ3gmlENAAmZczHnXVXZBJmGPJ6bX3F41dHEAv020Ssb9AN2h8DHA8axNtuuv1igyfVVP
	 Jcr4P7WSOlUoDZEiZ2VhASSIZnI71nN6YmL4ixwNDDFR9b5GoNV4vnduW7yGgi4cmx+sz
	 5oRZY0d13LiRRgtrmCcVfSYCmleauhhhROBKGywO1/PWgNqkLljCZSGEn6OK4tPAUlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703250;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:Date:
	 From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SnlikPc1q9Sm+GUsJTzVtkDCwiwCMbsNtK89AsBkZIs=;
	b=D54z7fU5BS9lTYgGq1/+wQ3RghHn/TPPby/BQT6TqyaQ2LkANm7eS5CHZbzHRzp9wTLX
	 NfqpVvDDz5YZrFg95vHA9rfYd9XdnMwqojDGvOYz98GAbtuDdVI3oL5YHI5kenLcYop1k
	 xW2jRd0U/bSjKQSZq92flfrLu//oyu89e7omPf73oPKzEttbcNPtiq8yy4xdC+33k4SyI
	 oHNtqkjWZogT6UezS7GaIDTaysIrQST+ijZXNMVm6C2J5Z8+k9+1FTD3SS4/agv/PbyFL
	 i046u0pQ1EIqFVYf4vPpZDSgA7MIrlRqKPfmtDZp+2MiktYqIw67o096irrW4Zttjwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hardeman.nu;
	spf=pass smtp.mailfrom=hardeman.nu;
	arc=none smtp.remote-ip=94.130.186.121
Received: from thor.hardeman.nu (thor.hardeman.nu [94.130.186.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65987606A32F;
	Sat, 19 Dec 2026 18:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65987606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hardeman.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hardeman.nu
Received: from thor.hardeman.nu (thor.hardeman.nu [IPv6:fd27:2a41:8fcb:2::f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "thor.hardeman.nu", Issuer "Hardeman Internal Mail Relay CA" (verified OK))
	(Authenticated sender: david@HARDEMAN.NU)
	by thor.hardeman.nu (Postfix) with ESMTPSA id 4jsC4F0zGjzFpcj;
	Sat, 19 Dec 2026 19:00:44 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=hardeman.nu;
	s=202611-ed25519; t=1797703245;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=SnlikPc1q9Sm+GUsJTzVtkDCwiwCMbsNtK89AsBkZIs=;
	b=unYcUTKSg1+eYPL8egX9/YZT0jL0F8lWoCvH6WiKp3q9VWzzdFUbEDwja0Qmq4YrDTOxpb
	c7/5+cHrccBwglCg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hardeman.nu; s=202611-rsa;
	t=1797703245;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=SnlikPc1q9Sm+GUsJTzVtkDCwiwCMbsNtK89AsBkZIs=;
	b=XoB8ev4P7bg6sIFV0etpLLqABHYNkZCrrMfONfDF69my/05Palw6E1vNm44aps/9o/6/l3
	C1IzXL+busSnPNIXmtBSva9YDa/VH+gM2q3RQg/UlFMMu/D9VGmtxKb1iCD+kVizS1r8od
	dYO8Qgps9sqQzF9RJ0M6gp42PiV+6rGYhfPTsl/n8kj2DRdbhSqU1VXOetLA3EAx1f5nrO
	wttssNDPa/AkecLKWDD4WruP+QohFxjcs7R95FZpU0Mcd3vgXCgpFAO/6kV5810d5agH73
	DsmmRrzNDE8hVxea6xCQzkArl1V5yKHJ89zfeIlC4qfnUy5/95QauP5TVRQR0Q==
Received: from hardeman.nu ([fd27:2a41:8fcb:2::f])
	by thor.hardeman.nu with ESMTPSA
	id ASd4L0zGJmv/ZjYAWTs42w
	(envelope-from <david@hardeman.nu>); Sat, 19 Dec 2026 19:00:44 +0100
Date: Sat, 19 Dec 2026 19:00:43 +0100
From: David =?iso-8859-1?Q?H=E4rdeman?= <david@hardeman.nu>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] wifi: iwlwifi: release frames before one beyond the
 reorder window
Message-ID: <aybGSyIAAVGKvymN@hardeman.nu>
Mail-Followup-To: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261116155609.535595-1-david@hardeman.nu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116155609.535595-1-david@hardeman.nu>

Hi Miri,

gentle ping on this series. It still applies cleanly to the current
iwlwifi-next. Is there anything you'd like me to change?

Thanks,
David
