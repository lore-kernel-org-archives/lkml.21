Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764741;
	b=WfoEc3Aaa9rGe/YPVWieeV5LaFK8qxeSfyZFjDxQbeZALlOm6GqLrl3gCViJyAoVzxAM
	 3d2l+rMYVnnKFfRvsH43Zg0hQGVF3+wvNTywsXldK9q3Vn6VRHWgcb5SlXgPpTd0Erqt7
	 odDNddnX1bSn67GgLnJEMQrkbUFDpSMXPAcShZGXVddMJ+H+p80uYIQmVW8Ufn2i4EoPp
	 Jo8lNg0CGPxNgpI8ba4tJm/Snvfh/N72L38p6CqKAjBm2WZn/wbPVRoOh7G9HqJ/eUhf9
	 bD408GctUSPf/0SAGJM+bopmdOY3W8iDLZHhOsN1RUbf4pbI4JvxlUUF6tvbJ8yW8oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764741;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t/wOGjMbtMPJKBfeUL/gVQaNL1U00TQsasfIR+3sDEA=;
	b=vMACY3CMhdELWxCL3yyYwvny/XvLn3h/zOVBj02biYn7LKyb5iPNF+eX5DckqMzr+fsX
	 8l55SIVW3uT2/GqJkHADuIM+K0hFFndHT0xKLO7LY+RfqHgduVDnARfx4rQ3eYrwRursg
	 TOcxk/KpaAtc+T4VgrC4yXpmvNFAMN1kFX+8YLFEAcsbXFgAiiqA/6qTco+k0fmagiVrE
	 hsolFNPEG9EEKk0UQpQPvleCWFaMjmtRsb8Wghn0BZZjc3zvcXaa1V9IEmaxZw4vS3+r8
	 ggSEzyRhSAEupEyBL6f7DIbWcUHKA4iFCCtuCHgSEfx0Hz5kTnI5nO2+TH7G8CeiOAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ocmIKpWM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFACF606A31D;
	Tue,  8 Dec 2026 21:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ocmIKpWM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7AC1F00936;
	Tue,  8 Dec 2026 21:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764741;
	bh=t/wOGjMbtMPJKBfeUL/gVQaNL1U00TQsasfIR+3sDEA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ocmIKpWM50XgdiVEVtJ06/XQ1wNopJVEvMJHUvy+3T1tKjguGA7uVNLwpKUD8nEy3
	 H4IjsPbw5C0q+BtS4zNHy0US3/ZKt7yI0/nG5zl6bpLHn8sEUkVz30Ovp8d2w8zTAt
	 A7UWm/TUvKVMGRqEpeBMLEoYZpvbGaRTZxwSrJZE9IKbUFh6+P49aoVYtOXvWXJ7IO
	 GQZMjIw8mktcaHc7qT1P7pyelBmv/GDlURJjE6LvIKkQdrFxPlddHUsfBHYPbKPgk9
	 gNwazNlY3Dt3g+1jEp+SK3AfBt/XWFw/D4EsZCLLlLxrLBIf+y+hCLiqOXIilttgPw
	 dznXNGuIDzFfg==
Date: Tue, 8 Dec 2026 15:18:59 -0600
From: Rob Herring <robh@kernel.org>
To: Michal Simek <michal.simek@amd.com>
Cc: linux-kernel@vger.kernel.org, monstr@monstr.eu, git@amd.com,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>,
	"moderated list:ARM/ZYNQ ARCHITECTURE" <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] arm64: zynqmp: Disable DP for Kria SOM
Message-ID: <20261208211859.GA2561624-robh@kernel.org>
References: <ef31d389e963485d19ea5837d442ab0b1ac39b6a.1794574131.git.michal.simek@amd.com>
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
In-Reply-To: <ef31d389e963485d19ea5837d442ab0b1ac39b6a.1794574131.git.michal.simek@amd.com>

On Fri, Nov 13, 2026 at 01:48:53PM +0100, Michal Simek wrote:
> DP is enabled via DT overlays and there is no need to have it enabled for
> SOM only. Schema validation also reports that phys/phy-names are required
> property which is not valid for SOM only DTs.

What about the ZC1751 DC4 which has the same warning?

Rob
