Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797119188;
	b=4LAhyeysHwUeoPnj629mJcooMYvUSEWzSazN4xWEV0kyA/8i8Tc73n7aYf58lCLTfih2
	 Nmlx7GWxGQPuTOOqxmQAfOCeQcpOoWP70rnp8NDMfQfNx5HZSflkFKWvNVwIWbbYR89YT
	 Tfwsd+hLVWYBqQbjrFv4c1WOolpZqnV1w65nfbpr9VRNzdQqw8I+Xldo+zi/Xk6orWRTA
	 cTwyjkTTjkIUyrEUx2UslT2FCXfb4Fkrt6oqVvUyWyvFvtOaUbC2R8QieUG1BFiFnHn7G
	 5YXPAtQ9m5G9cSm5ugLwtQGEtoZXoSzckYqY6LDBMM+GfDlAhgjVY0iOkcHbsfWsH1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797119188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HwEnt7JRWrYb7ippZ17yp5AHrmNtPOiI1jjraowDBRo=;
	b=MSjye85e2pqPy9nDuKKmvX+1Jc6iPWsjWA7R5KbT6CAjAXULZADleSh5O0/fZjoo0FoJ
	 Mpt2I90AIXjZvMHj/R5WCSQ7GZfmoSdRZDZ+RctkuC4y5g+NVumF+b2Jbh4uNfLg469LY
	 sjBUaThtISh3xEhf3HxeRKaV7bCMjiazI1mnyCiSwXcp6gZM6ZDn0OsRjoMo8gqpZOSnu
	 64CZpu33JiVGiBfGnAfSEp6NWvtXE2WznCzchEpMveiIGU+3Nuf5rWgLfEEdUfU8QMZF9
	 4yN8aIvkMQWDXMmABmuTLYHJtGXoO4ESdVA+h9WtReIkcvwW42DOnOVrbAcDUSY+Bgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kD9RAVAN;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1C4606A329
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE1C4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kD9RAVAN
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f27b91so2323820c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797119187; x=1797723987; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HwEnt7JRWrYb7ippZ17yp5AHrmNtPOiI1jjraowDBRo=;
        b=kD9RAVANL4xlnvN5r1umFif8v63Zpt+2PKDGwu+0BE7TlOI+TRCNgdd1x/0Ht9HNf2
         xbexVtwP3kdJKmSnv8b3zcAV2ndI+s7B1TzCsSIuEMjoGcUqUQOZXPJeHV35Oa5Fwuzw
         Pzt4Rg9Z1d6SdLu5iT9HheL2yKdOijUw/S161cunpEC52+fuBjiq1vfkJKs2tmAdOOJo
         3EePV/fLCopyTQ3n6C3mtisGDWIr5hz7R4lEhZrfayH3tLw35AMcBO9cDhO0/Nxhizq8
         8GGFNdQt1Nbt4Phn0OH5Azh0/1Z8MUba0dhTEXkdEqS1act7C/xRbdXjpxdwLT7EG/mf
         vDCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797119187; x=1797723987;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HwEnt7JRWrYb7ippZ17yp5AHrmNtPOiI1jjraowDBRo=;
        b=L5n6lxNzQwSuaZVoX2LThdcxsWv9yYxJb5ns00pZRan9wALj7noEQGeTrqmcqJpTKV
         OvUEETW7tmMuuPX+T0Ay/G4DoHbuEsahot9BSeDbJrqPtCfBY9WTkq5qu7JttyisEThJ
         m0qOs2aAj4PXVPoRtiGUZW/VsrrxifFDIUxIBBwG+9hGQ5po3i2oQi7q/krlcHYLLsG8
         SYGHpWtEP3F6hwFMDxX+wnsRqGgK1CtfZDL/C4Y188gu0jOE/UHKlPs+9mfGY8STugMQ
         c+Q1hFYAV+f4Tk78MmgufXUAI/la0BN2arPlJVejBUIDKq19nN861jxQjojHJ+fK85s5
         Tceg==
X-Forwarded-Encrypted: i=1; AL+hErHONp1ia/nbfTIl+6uUa1PUwYjwkNrwMY3mZS9SAOj0lGZX94mPOhcHNiWZQkAaAql6lsJQs3q2+8ed5zY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HfqsgW1vSkTmYJlryjfdD84LaljTJV6v4r5EMIzXUETnUtMZm
	ysnRoc9aISC06prBXno7YqVIZcqLq64/iGd2WwMkJGImLUk+V61PpT+s2jtdvQf9vvIRlC8dAXf
	ARqMEgKeM5e5ZcN5P4fjQPgaviQa2Fw==
X-Received: from dlgt33-n1.prod.google.com ([2002:a05:701a:cbe1:10b0:1b5:df10:111c])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cc19:10b0:192:74cf:1db2 with SMTP id a92af1059eb24-1b62519072amr1321697c88.11.1797119186306;
 Sat, 12 Dec 2026 15:46:26 -0800 (PST)
Date: Sat, 12 Dec 2026 23:45:16 +0000
In-Reply-To: <axmLc_vtDOeFzthQ@lizhi-Precision-Tower-5810>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208002704.2542659-1-samagazaryan@google.com>
 <20261208002704.2542659-3-samagazaryan@google.com> <axmLc_vtDOeFzthQ@lizhi-Precision-Tower-5810>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261212234516.3099924-1-samagazaryan@google.com>
Subject: Re: [PATCH v6 2/4] i3c: add i3cdev module to expose i3c dev in /dev
From: Sam Agazaryan <samagazaryan@google.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Sam Agazaryan <samagazaryan@google.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org, 
	Vitor Soares <vitor.soares@toradex.com>, Frank Li <Frank.Li@nxp.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>, Jonathan Cameron <jic23@kernel.org>, 
	Asutosh Pathak <asutosh.pathak@linux.intel.com>, 
	Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>, 
	Bart Van Assche <bvanassche@acm.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Jorge Marques <jorge.marques@analog.com>, 
	"=?UTF-8?q?Przemys=C5=82aw=20Gaj?=" <pgaj@cadence.com>, Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston <matt@codeconstruct.com.au>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, netdev@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 05:10:11PM +0000, Frank Li wrote:
> On Tue, Dec 08, 2026 at 12:27:02AM +0000, Sam Agazaryan wrote:
> > +	/* Allocate the kernel transfers and their buffer pointers together */
> > +	struct i3c_xfer *k_xfers __free(kfree) =
> > +		kcalloc(nxfers, sizeof(*k_xfers) + sizeof(*bufs), GFP_KERNEL);
>
> Can use new struct, which embeded i3c_xfer, if need a addition pointer.
> And why need additional pointer, can you direct use k_xfers.data?

You're right, it isn't needed. v7 keeps each buffer only in
k_xfers[i].data and frees it from there, so the extra array and the
combined allocation go away.

> > -enum i3c_xfer_mode {

[...]

> Use prepare patch to do such movement

Will do. In v7, a separate patch before this one moves enum
i3c_xfer_mode to the UAPI header.

Thanks,
Sam
