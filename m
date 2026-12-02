Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250728;
	b=DCAqIEgZos8onCWsHLotYgbY8NU8iN/hEe+lKYcMj6hkxv+CNI+gJvjSMGu8atbZTc9N
	 sLwENkq2Z0ANW+Gz4Pd0yd33ggDhebAseRMbPWujXGzNzklCJoEXkp+8BimtECVsu36u8
	 Uc6AQj33337Qkv6Z1s3CGy7Rnl1dAt1iZYWKPTqol1qpgC05g74sOqf7pz9+S15COJj6j
	 VtO08Hq42+Lh/l+HMnK6U77SDvEm8PPHD4VAjPlzquKXfkueP8Hm8TDV1IRQ85cmfEb+b
	 KpF6R1PGgKN9NdFw2KY62tKWynqgmGI7dFolhQ1jLU+610jnrg6AGO5xP99yvxId1vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=s+sGtVcMvL+92cd9+7+dJOovWkFR6gFOLqWfXR/vXZI=;
	b=FSPDW0kiEmsCjdzN1DIn/nymZcnbrPBYoy6tBECqdAa2Rt5PZAGA/Qva2vuSsxiNyeEu
	 u+SSlGlHO99nCdXTSzscLLRSuwFTK4S2XyScLvwO1TayFoW7HgzZFH4tORQ6+MidwAWbU
	 qVm8lySXjuhvt2IuozqwUYS+mkmHzeC8VE3bV1XMZhIHap+MWTce1MgSgpU74dCL2w6vE
	 5x+djMlv9/VQxfgLt3t+Hx35AxdI44t//f21gTCePQ6/E8jDI3nh/VOGWy4SX16EBryko
	 KM3efFTAUiaPPiz4RX6d6PHJbNCmmpRQNJFfiUbnlMUzoYjkfhczVxD8y8zz7f7xH7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=koN+eKWK;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE814606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE814606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=koN+eKWK
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so4854754b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796250727; x=1796855527; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s+sGtVcMvL+92cd9+7+dJOovWkFR6gFOLqWfXR/vXZI=;
        b=koN+eKWK5NWxE9XO0H+Ktak2ocgCW9n1jtL0aXTFbpilhnWsU57RmmnsLg2HA2n7Iq
         rJqvDHZPjOj5vDCBG2j/5c0vFd5OtIuRfC/kzomguKmJbY684JQx48qO/hNLCWCM43pR
         R+QjsboJlH6DvS8N7MO++EneTcG7OcH2fYbgLCDuBLiWo8w57b7E4Anw2k8n6RAlI1S9
         woFvPwdAUJ251NHczHmMgw95wK/+6p0Ckinnze0rEQoXz7S+BwSutPlGEjeOht36GaaZ
         nj7eWUvQnsKKyVvdI8XVR6hnhJPu7u8N3T+RwgK8YZ7NwQlrjFwhsEOxtmxYkGEyzRF3
         AtYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250727; x=1796855527;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s+sGtVcMvL+92cd9+7+dJOovWkFR6gFOLqWfXR/vXZI=;
        b=CtrETaOnU5B+mBqBkCOcnwSXDDR0XbwHJjP9UOj6tEj+qPMfNOSZgtWQLDJg8jfljR
         pbX4n52fm3AEQmPN0BAz6KSApMJbv1NPWZ6itD6XXYxRwgbzKimRtO79RgeMCCSRWDpy
         0hqNUc8X7yjLQxISIbMlrfIcpngDln2AZWL52eJY66Jhbq5kAAJnYmnm3UvYBlQ3v433
         sVKnemX8xV6noXVm7/os3x7U0qAgMvQSP+QZTgO1KZkofvdFJwhC45oN8ooILX9Lz/vF
         PQl7ZfUU6gaXIZdAJHSKSQadR6MAII7ZL3u3B0CyiJxtpgzFbCe2BqQgAOobiPYAY7au
         Jmdg==
X-Forwarded-Encrypted: i=1; AL+hErF3QIgVCryId00BgG/jAi03Ivjqi32iPSecz5vEp0wA3ddBQKEHGDSIjZTsmYSTpFH6d0BPivY+H9u4Rk4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KGKPxmPYjQqlH002B+gz6LvLOM+70gCPurHcu5v6Kn1z0xzv7
	JIwK18gFeMYfjHmPwmqlc3789Fb81D8iQ8Gb6C1/0BUOQDaU6ufkB9M6a788SXiFFw==
X-Gm-Gg: AZFdTZcL42G26MSoIdYNFZRCBuAjSkMqwwFbh2Ni+c/Qp6SQLoksyFipqXoK0s96eRd
	snqjXInozxamrZQx39t87UiJptgL1YgPATBnVwNTElYJY6upsU/3H0n9J3DlY016uaNXjfoC6Hk
	XoWv2fcNNEjjN1WsuSoCe7hpnjiHcEmDxcuVamrg/RZJ3glyZJW0vo+jcoed6DvbL42gJoStrTe
	r/QnLQFATtQ4jmFM9C9A4dGKBpiN1Uu506wqzFn+wIdZTo01xoxllEyirXmJve2tv9H1o5Uf6le
	54E69JcOuuc7nNipDiwvoavRGoNR1i9IJfGKRRZIuchgcJznhOCirXVGUNOjKG6xVzO/dMDZoVb
	0xiRORCGoshAln46a8saJIuTD48t5Qosg4lBh8CORSYn43t4M8tYIrfISxYyZEr1J0DM6Jmy9hu
	vIIGHNhb1WktALPjNe9KeAaCdBfluRckpi1NmJ+Xkcw2txCo8rf/W7H9NRRLL66MyU/9a2G4UYW
	sk5T5l/MhIKddNt3/VQHbzxLbehKCA7IBThR8Gr56FrPhGGJt99vMTCgiyCO06Ee+A6L42T3Ggc
	DUrQd5LjWU6R5OlJPpBFg7xphbbcbE5PgCuRzPM0YbtG6onsWZ7mMl1vpVrX2lcJsjgGDnLYt1B
	nDcsad4u9Mg==
X-Received: by 2002:a05:6a00:4c19:b0:8b5:c1f1:e94a with SMTP id d2e1a72fcca58-8c87d22823dmr34468812b3a.48.1796250726510;
        Wed, 02 Dec 2026 14:32:06 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87344184fsm23013807b3a.35.2026.12.02.14.32.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 14:32:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 14:32:04 -0800
Message-Id: <DNALQN7E674P.27T3GS8DA0F3P@google.com>
Cc: "David Matlack" <dmatlack@google.com>, <kvm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Sean Christopherson" <seanjc@google.com>,
 "Vipin Sharma" <vipinsh@google.com>
Subject: Re: [PATCH v10 1/2] vfio: selftests: Require -f in setup.sh to
 unbind a bound device
From: "David Matlack" <dmatlack@google.com>
To: "Josh Hilke" <jrhilke@google.com>, "Alex Williamson" <alex@shazbot.org>
X-Mailer: aerc 0.21.0
References: <20261201170849.296378-1-jrhilke@google.com>
 <20261201170849.296378-2-jrhilke@google.com>
In-Reply-To: <20261201170849.296378-2-jrhilke@google.com>

On Tue Dec 1, 2026 at 9:08 AM PST, Josh Hilke wrote:
> Make setup.sh refuse to set up a device that is currently bound to a
> driver other than vfio-pci unless -f is passed. Devices that are unbound
> or already bound to vfio-pci do not require -f.
>
> Validate all device arguments before modifying any device so a refused
> device does not leave partial state behind.
>
> Also add -h to print usage and exit 0, and document -f in
> Documentation/driver-api/vfio-selftests.rst.
>
> Suggested-by: David Matlack <dmatlack@google.com>
> Signed-off-by: Josh Hilke <jrhilke@google.com>

Reviewed-by: David Matlack <dmatlack@google.com>
