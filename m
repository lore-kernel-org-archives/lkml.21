Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183394;
	b=uSCyNX+WN7hUOSv9C7ChurEC+1hy7A7vNRjSE7Cl3E3VvgKrqaMKiwypIF7eFtPqUKNW
	 aZ1DbmTHgZPNTGKHvu44yYSaN1Xtzd/hR8xMvUJp9QmZrZS9FiGh6DKG1AcxDLixzIbAF
	 Mxahb8zYpbtHfGIJCgH+awzyzpLD9FPmK7DAdGpN7AW9oBIHi4Rieg0gCvbdSBF6C0ODc
	 ZFrm6HatXedJhIh80Jw77Xv+Kj/mxjKFN6fkoMEG9D1qyCVzKRAcY0OgWmEuSz/m5sIkk
	 Bcm29u9K5/FCO5Jx1PN8qmkcjisOlcNmnSoCg8Oe1X/0ktBSkccTUA2s0Y3XiFSozqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183394;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HTAqGPbTqFY1oxx5CFmF2e0lSBg3RbnV4Gq6nL7qwD0=;
	b=WIhg2/2txECi/n0OlRSfGdAlRRJVy5z+HbZEb3w9sEl7jQQLcrilIz75Q5kY9cb/VIhF
	 0e0xj8Da7/MYVgO1ruBS6PfXwDK0nahRa3KoVTAnk8CeP2uo72HGNfsWqs2SxjNtTPrXl
	 hrjZ3DpgZG0E3IKMqBo3++7zT0li94hqsJ5LStLYQiepVF3NMvrVeqsAeJe3sHiovvu7v
	 OkTqySeG342qKngHKFUcrUwADg0Zl9x8f/4vc/hyzs6KfPawYsi9zJ0Ac8OKzZkMaIRfE
	 pg844bgZguQU3DERbIfqmPml+cZhJYKAQSQiquHXMPCVolCzXb3ou9uwpwNTYRG3MmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfxM2oj2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE4B606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfxM2oj2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BADBA1F00936;
	Sun, 13 Dec 2026 17:36:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183394;
	bh=HTAqGPbTqFY1oxx5CFmF2e0lSBg3RbnV4Gq6nL7qwD0=;
	h=From:To:Cc:Subject:Date;
	b=gfxM2oj2BxY7q5aXxJvtXaz5/+rOI0JYMwnROhq3MUqQQQFftRij2vUujT+jisjh4
	 8ohsLNc06Rtznw8iS/R5LlVQN5MEt+1NXkLGa8fZrhPmNaf66NobFsYFzrc7qNCMO0
	 tfqgzlJVjlStq81JcEEaCtmheDWaWHl6wIR+sU4aDI0JAhUxwWdiOoCZ0ZEx4GNzqX
	 NIZ1Jz8JT1AxnVjv/NIsBrQf075QKw34G8hXUm/4Qvn8dMUz5mhMYp0rEPuFpBpTbR
	 8ihIymZVzJRP12QhJD/YImjEEVySiocpdpGFMQCmJjo/CQkcxPwTdPYwqPCZn4WhuD
	 uQvUKAVpIoQ3w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Esteban Blanc <eblanc@baylibre.com>,
	Jerome Neanne <jneanne@baylibre.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mal Nadar <m.nirmaladevi@ltts.com>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH v3 0/2] regulator: tps6594-regulator: Fix external IRQ handler and devres binding
Date: Sun, 13 Dec 2026 17:36:17 +0000
Message-ID: <20261213173630.3569645-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This 2-patch series fixes external regulator IRQ handler type confusion
and child platform device devres lifetime in tps6594-regulator, split
out from the earlier batch 2 series into a per-driver submission as
requested.

v2 => v3:
 - Rebase onto latest linux-next and split out as a standalone 2-patch
   series per Mark Brown
 - Patch 1: drop the dead empty event_name check in
   tps6594_ext_regulator_irq_handler() as pointed out by Mark Brown

Cc: Esteban Blanc <eblanc@baylibre.com>
Cc: Jerome Neanne <jneanne@baylibre.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>
Cc: Mal Nadar <m.nirmaladevi@ltts.com>
Cc: Mark Brown <broonie@kernel.org>

Lee Jones (2):
  regulator: tps6594-regulator: Use dedicated handler for external
    regulator IRQs
  regulator: tps6594-regulator: Bind IRQ resources to child platform
    device

 drivers/regulator/tps6594-regulator.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

