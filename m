Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685547;
	b=LYWE2fBGcV8Y9tk+OvMMkPjJyc8d8KqRJt03xcVOQKDPhNsWlICkB/M+HeAwT7xvfW+8
	 6qXQ8vo5oKsd1X3kRbCRwlXNJ7mGxXZ6SM/8tEjmJrC25oITf/q4yc6ASxZ4xFizenPeQ
	 qZ/0UoZkDPudNS+WwC1P2BVvR0ID/6OjMYo5USpNef5Vnp6nea/RMppjp/Ohvr44xqjen
	 BEyMWXkofDvizguADW87g4kOM2+DhjxgFmrQfh0/pxZs1z8G2vMQzf63HtkvWEZiFpDoX
	 HhhUdpIZKOQ3xv7ExZ0BarLz1BHRIi2+fjq47mtxeLa7gKijNYsZosGoni0APQwymMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685547;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=En0CJNtaEqwqAQDbMKvQnFHk6nIPS8mviHWs/vk8x7I=;
	b=xBm4ueCvnAj1C35vvIMoKQ+K/xSFlKN4FQYpI7K297sQqv79xhEdPuK4GW/TXtmQ72nD
	 /VEzwatgQgfhoUcFv7bQ4rrOQldshjwFEmYUMKXND7mgw8mXhs1n8XF6++wcx7dJvvNq3
	 9fcPLGTFSXOY9woGvUXsJnuTDYhcQTvP55hUS6nnrYL/W7trV/1EWQ2kExaZUY2geDsdu
	 xrqrq/gpu+lqnsVMLMudI9bWGLSb+ryeCB2u4aZSXmXU/i5vKF/0ERJW4V3PttOSIEfMc
	 Dal9XptOF03ref6cP4871rx0qF0N7HyydG/lRPWL47d2lWzUwyxSVMHCaKOs5980FXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzUspfl+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33668606A682;
	Mon,  7 Dec 2026 23:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzUspfl+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ABCF1F00A07;
	Mon,  7 Dec 2026 23:19:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685546;
	bh=En0CJNtaEqwqAQDbMKvQnFHk6nIPS8mviHWs/vk8x7I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NzUspfl+SXPe75eZ8Z1EFvhINEh7F6b5oNwJ7A9VOWdj82NLq6q7XAA9ET7R8ARQA
	 xz4Z93PweJ4HAcINiT1PtBOXJoNTGXnwLDbX1fuzKv3q/XaEVaBeTlmbR4iA4ezA/Y
	 Gkt8SOFtrGDwpZof5c+wpGojm2C01gbAcrIpIhYzZbTVLEkvW8rLCoLoIEpb0SXlB1
	 Bjmu29ZxKyCk0SX5MRQ1l/hjkAmay68giU6UbUP4hqRaSJMt2mQNt0Iq6NY3G0jeib
	 gqoR/LEVgBSGZm1z0Ig8Y0EyIyv/m54UiPgSL3oBTSNNWGeiGg5Bwu++O1K90iLOuv
	 IhPhxh2Pxffdg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Christopher Obbard <chris.obbard@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Drop serial stdout-path
Date: Mon,  7 Dec 2026 17:18:42 -0600
Message-ID: <179668553327.339392.12175182839131131112.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-v1-1-02b7dc78df30@oss.qualcomm.com>
References: <20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-v1-1-02b7dc78df30@oss.qualcomm.com>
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


On Sat, 05 Dec 2026 18:51:41 +0000, Christopher Obbard wrote:
> The ThinkPad T14s Gen 7 sets /chosen/stdout-path to serial0. With no
> console= on the kernel command line the kernel uses the DT stdout-path
> as the preferred console so /dev/console becomes ttyMSM0 rather than the
> framebuffer console.
> 
> Userspace that keys off /dev/console then ends up on a UART the user
> cannot see. The Debian installer, for example, detects a serial console
> and starts the text frontend on ttyMSM0 instead of the graphical
> installer. The panel stays at the fbcon banner and the machine looks
> as if it has hung.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Drop serial stdout-path
      commit: 0453a175b1d60364fde1f9b95b7f0dd020254dc0

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
