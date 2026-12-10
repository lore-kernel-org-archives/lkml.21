Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796890803;
	b=PW2KzOxDgA+c1dALt0O+sfD8PwW2GvUTJ0+8TQMwDsyNJL+iNXW+1g/clkYnQmOkIv/8
	 0GrUN7cUH7p0hZiJrTsc2lTf7aDySUhfDLPLcke/6qbnSWHSUplow9g2vzlx8N8lGVuBy
	 xSyPAYkvhZ16wa98iklxfkSRjgKboKY6XveRu2sO7oxu46sCNAk1BaIhr6FXCmfP2rBNE
	 GONSl/SoKNWVXb86o6/WJKQCXHknR3NtgrEScaBkYmgdEHqAmAg3WUcmrMgAp6yXBXIek
	 tuqgcZPnY4tVj+sZmO6mYHjhSiCC3O/jKgqyf6nJYSjH6nKMapfA3DG31K7jWd3gPpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zq+wGUoOOnqfVkpq/ezE/D4g6SpRnloR5EU6F40lq80=;
	b=jlJPMmDsjoiACHkIQ/S6fCiEWMwRKGLmcMTgdW4I03lyz20lkYctatvVMEwRLPyedS+A
	 XwG/qaCaG5W6Lul8LLLyzt/kLCO2+JiqGkoA8cDM/2e8cWwArRcbii47o8yXrvKYXM8Pv
	 Tiyc99gEI9X5MF2i/vF4vnQpexv0pKCSsg0qHhUYMgadE/uolnxx/YU1XgWbowuiVb5eG
	 OkeUm9NIrEj7OFaYC3+a9I6LanUUX7UFWsOOLLH95l8ckXHv8Wc+ckZVchFZNfCPEhELN
	 M/jQeb1Ftnr5QXDOfDg7Om2dB88aIVnVEqsl0p2bgHDek+O/z42i1TktkOqudR/1/tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TxOF1aOf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B3AF606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B3AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TxOF1aOf
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67be9601f31so329102d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:20:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796890802; cv=none;
        d=google.com; s=arc-20260327;
        b=Q+M+Hdrz8JDb7s189Wd6lC6XBEQoo7jkpPT+vW+JDDskJM+LJxCRHTCr1YFqnw6OZH
         3xi9hAhJqo3LULmD2CFtea6jGQYGsoqhU5ImpvX6RGf9d+Cp8zLC8YULOSJKCWuz/Yzx
         aK+XEltvkGwUlTeuymd7XSOvgLggKRyJhStplAy5tfpfZBla2OqUHPSJ3mq4J39rdlw1
         mLju+DdqG4B51udlhLZ+V8ZCk/ToTdmJLA6Iqc5nVFct1uVyhp7kUV1kEwjHZROwPrxv
         Qa8bAitnzhWpQFPEsJTiMWuCI3bttqXWgxFzvRq0vAl7liPnWYLirj75XDHJO08rYPfP
         L3Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zq+wGUoOOnqfVkpq/ezE/D4g6SpRnloR5EU6F40lq80=;
        fh=KXdZJUqMdrxfwYNKfDEyMG97T+l+9tegjiOHLR7Xnlk=;
        b=i2FhlZvIqgvnYyk9Hw8JgDn+T79TciR+XnTf8O3nmlPvQ/H1VuYRxXSO07pO21y3KS
         oXNdElEIxKTDTLQ8K4qxSStL8MKbPFpOyvaFdC7U5N2Zxyv2HIEKFFgxquCEVt6rFw/E
         zujXr6GBG89nw5CPX1fSVzSpzkx+GZVSk4AA1b1xOAcntjG7v2juil486siBoFJOJams
         NthzOY5bBWpTJGB5niAsonJsOqYXd/eWGeoE17TORmzaFBiB9hUt4OTkRCsVbLNzbC8n
         q5SH/EG7EnoJ3cBNvGZebcwopMReeIPTGqkT39jNl/0IpeS4FtkmKcakkRG2oOEOMgxN
         d1SQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796890802; x=1797495602; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zq+wGUoOOnqfVkpq/ezE/D4g6SpRnloR5EU6F40lq80=;
        b=TxOF1aOfRdUTH0npWEUou5srJWRSmDQp9geCBZJrTyN+/zhWGlNZvtqKF2+L8lmCAf
         tiuZJlDe+1YHmKZeI/cePnrkonkGLr1bJw+PTRPjPVWELYrFq8ekaIbtpWjecYmISz5A
         r22DMbuwPKjtxd2UQVRiJayBuOF/6ufqu9q7VUdKGfPXKWBjTl+FkmDidyYovLSBdJxa
         DehwfsmbH2V5FB5Ik6/VP8LcjNh4nzb9X12wv6dC+iievlNfo/UWumgaOXYnMBXTOrFu
         kclmvsQleGONrM0tC5Cqqk/gCEMbSv447/ZRSqCmv+LwI1mO7jEjyoIs76/yRFgRtcut
         YKTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890802; x=1797495602;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zq+wGUoOOnqfVkpq/ezE/D4g6SpRnloR5EU6F40lq80=;
        b=vY7wKCG+NPAT06+I7NuxMlxt8b36QhFgWnqOvXfju0OvtrXV9sZP9uJjuiwUFYE3PI
         Qky9CxeGLth9waX/ZOygagoQ8QtQmXdaAF8xZpucDGm6tJYwRraYQupl5FviFGJX15r4
         IdbrIOm7sKs4WAWjxyux4K3b4BmDDoRFAOF2vhuGMUlORazOtMqbW/jNPeZ9i0MOXZB/
         Dl97OANyvYzQailWIAXt9AJcJChkFkUgBdf6IVzhcL71Chzj2Pbul9UrJYI92tqeUGht
         pz9QDOK0Ea9Vp0zKFJK/lG0vT+g9iFe4xI+wY5TGAjImXVM8Nynry0m50FcoNAmyBXV1
         Iyjg==
X-Forwarded-Encrypted: i=1; AL+hErFKMqtQ3TpgAFVTWRfyo1E1aKkCgNZnlA58lUTLEQkUwfzvjJCPmtAIdxIWKqn6Du/u1PVblEpOaf7TXRs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WjnjVL1pCCQ2IW1a/KxyebZyUUCfTVWmCJcjRW3gDiE+wsw4C
	lKljsh2doKTF1lxXierXaJz4BEWl9lnhIOFSDR8rD1fNgoKcdmJ4aDWJF7JEUSeFLmwRClP6inx
	964b13LaCrY7lFxm1JXLcYedrTzrgxzzyb2FvqS13
X-Gm-Gg: AZFdTZfxHxhvJZzXjUVlKkSpUcQKg79odWPkndEuI26/Y3P5jbeAfe2qVMvOHM0jazN
	Ut46taXAL6RSbl+ohol0htGuCLdCdToWLvrI1LuGx6N+PXuj90Fu9kX2+TcAMPqLeBHqN3CO3gp
	0Haw5Xxoute/6uM7qShhwkg7WnMDMQYtm7Wan/Q+weemwUnZmREsR0dofRZ5qTh3faksEXadcGs
	f/hxkVziOZOqit42M2lEeYPCUY7dFwZa6HkmQYXR7AMCnYwvC97s0P26pn+4tRFKMeKKc2l3fj+
	OpBJaC7doBMsnEDcp9daP7r2RxEK/vQ9ZCtVzDARM///B4Iam+DRYmdH8im/MleN1+UWqOskM3d
	KvKvSkxI/QpPGc/Olto0opkghvIOJ6SCSQk/T8gsuwzScQSpx3inf6jz0xzC2IxAaAwe5WY+Fea
	MXjOZLj22VQZGW7+0=
X-Received: by 2002:a05:690e:169d:b0:67d:ba83:cd29 with SMTP id
 956f58d0204a3-6802da58581mr2072522d50.23.1796890801414; Thu, 10 Dec 2026
 00:20:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205065552.2594113-1-samagazaryan@google.com>
 <20261205065552.2594113-2-samagazaryan@google.com> <axmQX-x57jlcRsc4@lizhi-Precision-Tower-5810>
In-Reply-To: <axmQX-x57jlcRsc4@lizhi-Precision-Tower-5810>
From: Sam Agazaryan <samagazaryan@google.com>
Date: Thu, 10 Dec 2026 00:19:49 -0800
X-Gm-Features: Aa3M54pgw65SCI0wf0-7DSNJIGLNpUhHpQQhjKjKm5qcNgveR5o_573iZF04OHM
Message-ID: <CAHreonGeqhh_C1406j-+tB5Z-mc09UCaa6eY9n-SqFVKOxaiTQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] i3c: dw: Fix IBI slot leak on oversized payload
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org, 
	Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Bart Van Assche <bvanassche@acm.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Sashiko suggested checking the payload length before taking the slot.
Then this path has nothing to clean up and needs no new label, and an
oversized IBI is reported as such even when the pool is empty. I'll do
that in v3, unless you'd rather keep the order and add the label.

Thanks,
Sam
