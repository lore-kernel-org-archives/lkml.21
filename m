Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224156;
	b=Nm4+lwcAiGe9a2Da5YV9yDUBjJi5Yjdh/vyOawwrntMxXsw4ow4jHR2Hvx5uKWt7Y6WM
	 lpNEqF0YGjuG3gATXtnlPEX2dlnImNd7mxjJwapjdxCOOzm/OsgGlh/N3I7BwCErrRSZb
	 ANNu6+L+NZKXy0eWlf1ZczLOPH2+Lt4NAe3amUqO/hGKLkht/MrD2QcWARkcA0yszjTLG
	 OXgK2w55wYSOU3KuYkaN00sLcAKWVT2q32SSxSTIc5JeJeD21mDyAMQMNNuFJGQolDOyW
	 jnT49CgVWVwEZXUdKB2utt/m77vHBQUZ+4T3iD4N8aoK1dvQqY857XucGegyugjUwQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224156;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=6W+VAn3YFo6+vrYi6tX8XRuZVsW0zVJqhMDhZpqxmbU=;
	b=L0WfEBtZpHygwZN4KRGPxXIlti8Jk2cjjJYI99TFvjrzScYJubtFtJkaNsD0nxHENXUe
	 ho+XcxFaFG4se8r4m9vDw36AgNiZ7WMwhx1oCg0HoDhRYKhaM7otKCzAFi9TTyqSRcGLq
	 zh1KoV54C96GS+NypxfjvEmMxdS3iqMCwQtWKXJ/4YN0R8ROyVrEkwf9eFxy+P6o3Ob4E
	 uMTz02zjopPRR9DlD1QgYCmVmf4i4dYl3MZCroGhIzjJec8o9rOZohpidcV/dm8Na+x+s
	 pCxSqWslr6o+N7MVzS61ls6TnXoyuZ12gREHCaR+2a5Nz3998YvhEvVyWi8BbuCIhNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=efXujlZr;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70ED2606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70ED2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=efXujlZr
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C7B11C01336;
	Wed,  2 Dec 2026 15:09:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BF2CD6075F;
	Wed,  2 Dec 2026 15:09:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AA76F11EA1905;
	Wed, 02 Dec 2026 16:09:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796224144; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=6W+VAn3YFo6+vrYi6tX8XRuZVsW0zVJqhMDhZpqxmbU=;
	b=efXujlZrz1N+y9+76G/GBPYw84d09X2jZ8p61DMJxbaxLOkPirLYqZUUiPl6gIFuw+GskP
	T/YCxd/YIBTs8uNoUmbM8LxaG4C15+rY6tlbV738Ur4bwXOScdNllMw/GZVYPkG75xLqnk
	w6sBBS4JLWy8qbdmgO/9hcYJWQcDocfGcuOe/42iw9At/FHlJKpGumiB0KFsaXE4JWGTQY
	K5RiUeCktrO/4DdEwNiqIsXAPZMzi38EKcveWn7wzRtGkUI6DmJ2aXRqqA33dgevKb58/0
	fROJkwgn2qMNV2LheitzQ15mp7Pbsv2Ybbb7weUe+GggOApBwYme6BvPdnZElQ==
Message-ID: <d3483ea4-8046-4ae5-abaa-e30494d823de@bootlin.com>
Date: Wed, 2 Dec 2026 16:09:01 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mfd: cgbc-core: Add support for conga-PA7
To: Lee Jones <lee@kernel.org>, markus.haberlander@rosenberger.com
Cc: mfd@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261124-cgbc-conga-pa7-v2-1-18a114b1801c@rosenberger.com>
 <20261202145846.GD43081@kernel.org>
Content-Language: en-US
From: Thomas Richard <thomas.richard@bootlin.com>
In-Reply-To: <20261202145846.GD43081@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/2/26 3:58 PM, Lee Jones wrote:
> On Tue, 24 Nov 2026, Markus Haberlander via B4 Relay wrote:
> 
>> From: Markus Haberlander <markus.haberlander@rosenberger.com>
>>
>> The conga-PA7 is a Pico-ITX board with an Intel Elkhart Lake SoC, like
>> the conga-SA7 SMARC module. Its board controller is of the same
>> generation and is accessed through the same I/O ports, so the existing
>> driver works with it once the board is matched.
>>
>> Match the board vendor and name.
>>
>> Tested on a conga-PA7 (board revision A.2, BIOS PA70R026): the core
>> driver loads through its DMI alias and adds its GPIO, I2C and hwmon
>> cells.
>>
>> The patch and this changelog were drafted with the help of Claude
>> Opus 5.5 and reviewed and tested by me.
> 
> This does not belong in the commit message.
> 
>> Cc: stable@vger.kernel.org # 6.13.x
> 
> What?  Why are we specifying the version?
> 
> Also, this looks like enablement, rather than a fix?
> 
> /me is confused!
If I'm not mistaken it is allowed to backport patches which enable
hardware support without code modification. It's like adding new USB
device ID in a driver.

Best Regards,
Thomas
