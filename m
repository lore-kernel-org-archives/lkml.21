Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851510;
	b=ru3n1okmpGSSN1wEYHfab0tJgA6QesGavyNDl2lk38jWm0p7B6D3OrX64MEd0xnTAjpv
	 az0hwBSd/Sg+qSZDQg4wnimdr6jbE/d1QADwxyUgt4Ev9YokR3jI8jhxk/QY3KYqXimp9
	 Z8t8Gtyd9TqiR5oIfT099xSzbIt6aC/sPZzuqjY0sJYECo6dFn7IRtAnuAjkHk4WUElHI
	 CWpwcSiOJh+74PGrVmgE5LfOkWfrhB8Qi3og5DiSedlpAgk7sGMOXWcWPFimW5DIkQ/Sb
	 NaCSCrRr+DQpp4tstyJQmiG0CMTNa6ICHsGpj1pG6vcIeTS19pm1ORH/C5pR1GgGFyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851510;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t2voZJYX7ieINUhyqBbQaavTOU/E/rsKlnAttGvpejE=;
	b=huNT8mJKf4Fmk8JUAqTeep9FZLnzjbYDTlABnlZq2qEuQhp44+4nEwRrXt6NyypxEHS3
	 J5ovFxBMc3XdBNxOzj7qIWDSJRzY0khD5GxxNMt5qi1aIUcWOHimcG2GGg2v3uDP50HGh
	 z2kxxBUxugzfUFrioQvIAX11njKsGmr067V0SYq51zzcmF8FdllB/JV8Y4OS8srZwQTuR
	 5cyKaCDP+Z2CM9j35BAssyFW9fxxXld5tRF01zJFgTzX1iy9/GP9IwBuV1m+4cErjllVU
	 6o2DRl8GvXtwCmoq3mhxtl9iFbk4dv9sPn0/NnCvW0CzHl637x10uVTnHGBdcjvd+EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wyz3tPON;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99103606A31A;
	Mon, 21 Dec 2026 11:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wyz3tPON
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA5031F000DA;
	Mon, 21 Dec 2026 11:11:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851510;
	bh=t2voZJYX7ieINUhyqBbQaavTOU/E/rsKlnAttGvpejE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wyz3tPONXYPlg8Xfk6zI7zlMvswQ84mYK2IJXUp8VBx3AMUWOT/uLTIpROm4l3E2i
	 2OwPMJ06GzSG5HENQ9DVSQT7cNru1tbzM8cCwqaMVvnW2GE1ib4yunBmN5rxyQCF8+
	 DkkyxIF0O0R4WeyOdRH9JBdZ1nCwPiTXuxqEwMgbgV3XWChmSPpz/tLr96RIYnLey1
	 RpHRbE9HHMDYqwUVtzV4OPhJpe+/gyujyWxNoXfote7nWRtlEMZEPeyb4EyEAHVsZH
	 ITDTnSJHOT7kIu8pu4xll5Ur/Thl/KiBvM19xbOFJi3Ezr39WZSMz/PHhs4Y6w9Icl
	 jLEj6+2Vz37vg==
Date: Mon, 21 Dec 2026 12:11:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, 
	tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, javierm@redhat.com, devarsht@ti.com, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: display: Add Solomon SSD2677
Message-ID: <20261221-tangible-dachshund-of-reputation-fbe17b@quoll>
References: <20261212224815.548589-1-pmazzini@gmail.com>
 <20261212224815.548589-3-pmazzini@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212224815.548589-3-pmazzini@gmail.com>

On Sat, Dec 12, 2026 at 10:48:14PM +0000, Pablo Mazzini wrote:
> The SSD2677 is an e-paper display controller with an SPI interface. Add
> it with the Good Display GDEH0576T81, a 5.76" 920x680 panel as found on
> the Veidoo E7 e-book reader.

Looks like missing supplies. Google suggests at least two.

Best regards,
Krzysztof

