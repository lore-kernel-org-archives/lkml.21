Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178501;
	b=nrwtB0helTDhRQDLegFfK0Ihy4YMFzNuj82+c5TrIc3gmh8CkKEEHJ/i3ensTqFlQZjO
	 iL0sBcGuzI9ghnJKrcZ14fgQtKvyBS7VibEsjZQwAL7QlSaXwlTrAM2rL0UzWx298gQ0p
	 9LkwlWalD5k3f+yMQy3gHyrojDKYODHAWKdx00ENvfx390etDmr/0lPn5GZ3Zt+gLJtrQ
	 KYyINNbF124pi94DR375PRA2CRyq27NGF0GMY+6It/0+IEY6x427JLBcgZoo0j77OEzt/
	 VYV504XiiIgiYqDO3KgYk3q1eZmwBgx3WK/Iu8xxsySQJsjDHNqMe5fprLIRb/YnbDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178501;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ptPleHIWWbW1BNb9RA06v6YILYiQWRxu/warzAdK4f8=;
	b=ekUJtALtfsmNdtDOWBb8IK8azxHedjTA1VW2lKKBDanMNYwY7cQpQuVpaYBXGlkOQcSM
	 QmqdrwuROct2CDLMwuJgTei63tlODFagVLYNse0ufThaqMtA0x4+Q7jMO1b1E8fyEpBJX
	 ElcyTKoa7aF970b38seDL7XRHFH/30attqTmuy/TcWRjt0fwSjMrKq7aMytq/lykJuThT
	 53vhBzxFYWFSPXn/6kpDMNv+STI7zoaw4wGvzedDLBKe9MysG4Qa3qyQ5qq6EWZida9sk
	 +L6foPiKdy5yz+0pYXklNYvxNvnZ3QsXbpU4SPZewIvspiC3NLott28aJKZtUCIy8YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1u+qPdM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8AA606A338;
	Sun, 13 Dec 2026 16:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1u+qPdM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55F921F01574;
	Sun, 13 Dec 2026 16:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178501;
	bh=ptPleHIWWbW1BNb9RA06v6YILYiQWRxu/warzAdK4f8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k1u+qPdMH3W8b9QmWkppN/0PMNx5itdXTzyP1ZhquY2cMtWG/JKVHUbMIc3D1rOoN
	 codW8q3qy+rCUJb+/gWNqwApP7bS56MkoqPVOAqLO+KuAacJ6ziHNIjNQ7U0Y3EKFr
	 fFOmMt7R2Pfg0bXggx1nMAvAY7+1jrbvEr1kh6egJEXypufnmPiGu8LN6Cox4PDq7p
	 OutkUBVCUdSewA0u0xC2qkWWQcbK0hSIh19XS3ldZ7n00TapK6KSCer3wclsvEJryt
	 zPdZD3VHRy13V5tTewPfHI3WBsXu5QlGDUYnA33GRuOekcmNeMMs9tvL2cb7KYaGLU
	 TPMgNntwcDHnQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Add touchscreen support
Date: Sun, 13 Dec 2026 10:14:35 -0600
Message-ID: <179717849300.1234987.11449992227376761063.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210-mahua-t14s-gen7-touchscreen-v2-1-74714a7813af@oss.qualcomm.com>
References: <20261210-mahua-t14s-gen7-touchscreen-v2-1-74714a7813af@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Thu, 10 Dec 2026 16:29:06 +0200, Abel Vesa wrote:
> The touch SKU of the ThinkPad T14s Gen 7 has a Parade TC3408 I2C-HID
> touchscreen at address 0x24 on QUP i2c8. Its interrupt is GPIO 51
> (level, active low) and GPIO 48 is the active-low reset line. It is
> supplied by the misc 3.3V rail and by the 1.8V L15B rail.
> 
> Describe it so the touchscreen works.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Add touchscreen support
      commit: 312933ec4dba49c43a2dc570be61ed9329046091

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
