Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187302;
	b=zhTrb35kVy8ibpfyQbRIqBXQZP5lMQTTe1O2fR0EV+B3xBuZ24jOLZ6/GlobKoOlVwGY
	 h46dD/YfqmaaeyEZSH+K4T/5udYVy5iSwURNoGP2+HEu7rSKeMc5RAQrPuo6RwpmZtGSh
	 SFNFpw02mLEKE8DTSJIpK07kK8mRUfqhTlBBB6L8sbGoP+/FUZDFyj/XL24SvZW7mW8CW
	 AKJNpiQKtkvHTpFFP/pYLN9UuwwxeY7Z5w+TcrojbBlaTY8Tbd6ux63Kr154HKTkqb/Ew
	 w1VY33irU1ymz5baZao0K/dwz/6XRzS41yr6Zww6/sXONIVPXiclUsTN5tEIcfH69Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187302;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DNU0nPnZgLrwoSihmMaEm3r+yIHk2+NWyUNODXXIH2M=;
	b=TC/CX76VNzO8H+/iMrvRsqNih0bg1t2wCl2U8pfXshMpNItzvpBsFz29ie+t41md8jKJ
	 +0pZkyGbw9C7DFN7mQz+JG5rDObjP7U0pB53ZULm6qinqSORo+y8SCeuaJyzcy9ss0DwX
	 KZs/U6o+zN87PpvWNYfF5f6FBWABifUCZjT3SoNIyZrFmnH4RWbJs4DBgoSus3iinhlQh
	 phEgJJC1sFh2mQhl3PrQNjKd0W42uJW26EY716ib+CcpOy6uBdoS6gtJrk2q0wtlZyWrx
	 nTJh2Sx4/NjjJDntBCgaU1C/mGy/LqrKdyDR3EwUc7apbLu5sZ4NoQ7l/3ETd4nJbXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fM78wgSr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F41606A31A;
	Fri, 25 Dec 2026 08:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fM78wgSr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C4C11F000DA;
	Fri, 25 Dec 2026 08:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187302;
	bh=DNU0nPnZgLrwoSihmMaEm3r+yIHk2+NWyUNODXXIH2M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fM78wgSrKmdRg7YHucf58tl/YQDxTbZU9cEUfWD/b+1kpZIBpPuIZCQZSri9K+u97
	 X3IkozTiMREietAKtoNEy/lF34ng6C+R2GCR3Qu4VsqWIqNWGtdN5rBj0xFLBUeola
	 rvJZFHfw0K7YotdCF8+XXKdAl6Do8cCFtj75vvcp0G8MLksiJJEP32h4FvIT4PVV+c
	 rGO7xYxDeswibNpGQQSn7A6SjBM5Phs0r1TmWM56zXMqATVLSlApbDAeM9dXnhrJ/w
	 wyEQ5vBFNjBQF6XU8mREwNxn084tiFxvaW2RVQiuklh1CjiCYsy4xOpskGbgCftZoD
	 x2DihBffJIl8Q==
Date: Fri, 25 Dec 2026 09:28:19 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Adam Szyma <adamszyma@wp.pl>
Cc: andersson@kernel.org, konradybcio@kernel.org, 
	konrad.dybcio@oss.qualcomm.com, val@packett.cool, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: Add support for Dell Inspiron
 14 Plus 5441
Message-ID: <20261225-infallible-gerbil-of-pluck-75f8e2@quoll>
References: <20261224134354.37472-1-adamszyma@wp.pl>
 <20261224134354.37472-3-adamszyma@wp.pl>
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
In-Reply-To: <20261224134354.37472-3-adamszyma@wp.pl>

On Thu, Dec 24, 2026 at 02:43:54PM +0100, Adam Szyma wrote:
> The Dell Inspiron 14 Plus 5441 is the X1P64100 variant of the Inspiron
> 14 Plus 7441 and shares the "Thena" platform with it.
> 
> Unlike the 7441 it has only two speakers, both on the first SoundWire
> bus, and no touchscreen. The panel backlight is driven by the PMK8550
> PWM, as on the 7441. Audio over
> DisplayPort is wired up for both USB Type-C ports.
> 
> Assisted-by: Claude:claude-sonnet-5-6

Please run scripts/checkpatch.pl on the patches and fix reported
warnings. After that, run also 'scripts/checkpatch.pl --strict' on the
patches and (probably) fix more warnings. Some warnings can be ignored,
especially from --strict run, but the code here looks like it needs a
fix. Feel free to get in touch if the warning is not clear.

Best regards,
Krzysztof

