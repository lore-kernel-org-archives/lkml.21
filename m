Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758607;
	b=uQSiSlFsjMn7xPeaQixp62uX+EnegqqRfSiIqmKJ8gL9mk2Gf1jbK8TBjgDjqOopMjss
	 uVU8rbJHoF5c8HGeIT/F8C1U/Fp+ZXchN5lj4YRzawiDXIR5/puLKLxqtVzuhRmd/WHLh
	 iSvXeStXdVIxCEBrM+01j12HE3BUSXevYx6RP8QYq+9CKL7FkRJ5VRQROws01ohHKC3DS
	 tlJlzZIY4UUm0H8NOgsCeJyGgQjnPaeYNI0OP9rZlPr21zEbyDg8sRBYmLGk4m/Td5/vq
	 Et0WbZMVHWpvGrOZ4Kkw7wlwv2Pu3jsNKi82Z+yGnKT/bYJLLysy8DS8YFVCCichy+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758607;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5uXeWPuWZfVAaPuaPPktwaJg99y6h4Tzr5NMeAIBwPc=;
	b=0Z8vCm6YFMB7ePdyR+cSN9tszHQjUFg0kjVBasglDrOcSzjFwcoMBTHrvKMozUFBCso0
	 1RrNoLGMP7spZigpwv0WG64/7Alf3x37ydS0GeQF5KJi4wJYXvjRHjq2YKKy0Yx8Ao0HJ
	 ot5SQ+t8tR119kbcfV1CusPbxqZV7PMPIvWFwp8ZrfWtHkz1Sg9zY2xQe9SWf8XTiDjiY
	 bhsQOHSR2CJNKMuhaGfinTaF0Q8oznX4qihhWGcLMH6/pm601LSs6yrotumNL9DXOjJo5
	 h7VL1i8bjPqgIzsrKeVERx/JRY2EOIzd7SRedWcErvpRP2p9NDlUKf7r1R8wXYQVAmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMHtEByt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB245606A32D;
	Tue,  8 Dec 2026 19:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMHtEByt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A9A81F00A04;
	Tue,  8 Dec 2026 19:36:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758606;
	bh=5uXeWPuWZfVAaPuaPPktwaJg99y6h4Tzr5NMeAIBwPc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jMHtEByt4z7Cnj6GGUNVMi7dgAt8eZRvVvMOyzSzzO8W758ztdv+Hp6BtDo0rrgVS
	 8VJrm/CiNIitkuE9voFth+qwixMro/Ws9ian5CGvuClptrqfsg10RndGLJmdRKqYAD
	 AGttvAOVwZDngvy8bNtzKskf2DVsDWgJGzg0BAIHvtfswqRfZ2Y92UvDOGFnD/166Z
	 phn6aiVeGa0ddUZZS73Wvvvu0l28UBeEH4Qv1l5wbVf4MRz7ipqcPR7Z4X2nlSyYy4
	 OPG4ZFnpYO3xwb4FYBg+88aiHB1tcGrmsZ65N+mxhuronG0trMlU6+bRa5uZQ4jpQg
	 8jF13zAbsR1fg==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261208003712.568282-1-ericyunlinchiang@gmail.com>
References: <20261208003712.568282-1-ericyunlinchiang@gmail.com>
Subject: Re: [PATCH] regulator: qcom_spmi: Initialise OCP work before
 requesting its IRQ
Message-Id: <179674781945.6344.3176993474088630854.b4-ty@b4>
Date: Tue, 08 Dec 2026 16:36:59 +0000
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1167; i=broonie@kernel.org;
 h=from:subject:message-id; bh=vUn+ODdm+nIFgPjs6QJs9g2fQ5OGMsJXgLIYRIDqf2c=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlYry1DOYXshSeuqGh8bv35/8rXCrG1QdvdRyO3nhJ/
 m1pz43ajlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzE7RLDPx35TvUlp6RF5lZ3
 WYV+ifJY+fqqwb2gV05TIjo3SgjprWFkuH/+wVTu2Jgsz4WCu2Iv/+VTux74VuxgCoPeTOPdac0
 GbAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 08 Dec 2026 08:37:12 +0800, Eric Yun Lin Chiang wrote:
> regulator: qcom_spmi: Initialise OCP work before requesting its IRQ

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: qcom_spmi: Initialise OCP work before requesting its IRQ
      https://git.kernel.org/broonie/regulator/c/d0e01f8aa6f7

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

