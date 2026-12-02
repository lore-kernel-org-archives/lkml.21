Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245274;
	b=n+ikPO7BeNk7nRdYZLwbhs2x2V8EFtb+CtYDxWR3GEouChNljux8mBWI0bDJHkznNvfI
	 RnQKRbgLo0TeMMf+aZoloM4/lHCb90mTASfvG1K1w13FoktVqeXO7jhujiAHHt61PfYKo
	 Iwua7ID5gZQWIQRg70yqiQDalW012+aCvavFt61eiGXskuzrVtCZX9RmzU+Y51Onyadkv
	 c8MIHMSXkqrjS8vZkIPWiGabRek79u27jEQDv5PZxXQ4Gtrkc/yFt4/h3gosSGc89eV1F
	 zCjztguwveRh7G/zEK99yMBUD7L/kBXrbjOtrl4Q2G3mM6Fm97y6oYqO5vjQjri8UmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245274;
	h=DMARC-Filter:DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=5jPvRSmnwSRtpPi2qGfqKiYo40ae/JGJoIxSzpEC6a4=;
	b=239OD9Ly/22sB1s0PYwueUeZ6V96fYUzup8//dmphwo3kO/veBjkVnc092XUc4L+vTMp
	 FxA4FMpq1U7VVMySfQTsMq56kTf4ASqhfgYkR9TywonZYa+IdXB40XZjsVusSfwgvwmAp
	 3PHfEuW6pMWEolY1NI2BZbcYpg3usx5Fgroma0a9Lt8t734I/bEC2yJN6tFFD+kDBgnp1
	 Salp+Ut/QG/4y4qDnAg5b4N57BiPSIYYBU2opDfl5qOfsTl6eOKZWUhUlPBDpHDm494pq
	 z4jvn6UHRz850vWM1H+zVFYcmASsep2MLVRMbwd/hcZVW/tAhnGagbQh3YESJBlhuqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=korsgaard.com;
	spf=pass smtp.mailfrom=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=GJfbWbBU;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CABB606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CABB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=GJfbWbBU
DKIM-Signature: a=rsa-sha256; b=GJfbWbBUxSm7jfwYJHuZHkR4bOct0G2WD9sXLTzV/2YhXfFRmLVPdokHSmOGCR2ral7GwG00RZ7JhCIEr0f8HLF5gkfxc744m/1+8TUalcnA3Cddf7ldRK0/kjbKMt6inUXzCgK9r6JIiQ1SDSntFXJYpu/DsDPrTHPUVKTi/xKa4p6ZTA+oEUY38hdqW5/tVk7gEC7Cy9p/ekjuA1GAymC3pkKyhQ8shp65EDsa14+bUcowswwEQV6sEsN7NDyFnmhm6vPV44Cyh+ghZjwUKNDgj3wEzkZD4JvucOM954afpr40wRD7RyfYNBpLJ2xS9l0XeBUunwpK+t+DYKIS9w==; s=purelymail3; d=purelymail.com; v=1; bh=k7Z9+HbdA6rft2Nn7WwNxW6Y0VFlJhymDrGCCGj32WY=; h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: linux-kernel@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -678305924;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Wed, 02 Dec 2026 21:00:41 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
	(envelope-from <peter@korsgaard.com>)
	id 1xYrRQ-00000005WJU-0Xs8;
	Wed, 02 Dec 2026 22:00:40 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>,  Lee
 Jones <lee@kernel.org>,  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
  Werner Gartner <Werner.Gartner@congatec.com>,  mfd@lists.linux.dev,
  linux-kernel@vger.kernel.org,  linux-i2c@vger.kernel.org
Subject: Re: [PATCH v8 05/11] i2c: cgbc: Use plateform data to get bus ID
 and adapter name
In-Reply-To: <axAkO0pVqJYOlm5x@zenone.zhora.eu> (Andi Shyti's message of "Wed,
	2 Dec 2026 14:59:40 +0100")
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
	<20261130-cgbc-i2c-storage-devices-support-v8-5-83734a668a98@bootlin.com>
	<axAkO0pVqJYOlm5x@zenone.zhora.eu>
Date: Wed, 02 Dec 2026 22:00:40 +0100
Message-ID: <87ld67v1mv.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

>>>>> "Andi" == Andi Shyti <andi.shyti@kernel.org> writes:

 > Hi Thomas,
 > On Mon, Nov 30, 2026 at 03:28:13PM +0100, Thomas Richard (congatec GmbH) wrote:
 >> Obtain the bus ID (from the BC point of view) and adapter name from
 >> platform data. This allows the specific definitions to be removed, leaving
 >> only a generic adapter definition.
 >> 
 >> Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>

NIT: s/plateform/platform/ in the title.

-- 
Bye, Peter Korsgaard
