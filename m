Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550384;
	b=3PrvXyofrJFtFF1hsD5VgIGlpHaOUwRVROko13Es9G0TA4I6qodIJbKu66fIy61ThTsu
	 CD++lBl82+PceNNZcGe/4GUaPUOVhJrqyWj5hv2R3GZzjrT/v4ZWQF2bKlrxP8BvHTwRp
	 ME3uFpQVnQuV9SBdRFa9nFjbyJcDMa+tolE0PKMGlfuIpFXZPcVYP3IeUtBTzJtyvPRo2
	 iRqUK+mLicR3zPhNgwomeOCyinU8oSqlPqFjqZGcGbbRIqS4skUzqhSrGgfMmmoUd6NI6
	 zii1LiD7hsEnzCxOKWQDFj5rDa/B0QBX3iiaD23TeY1b6DseO4xeoggnshfA7VnUgPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i8odth2M4PViD/DnaJkwj5dGWzwm3kdpVLu3kvntIP0=;
	b=jn0keM2aeiewekKdrvlxZ1KxlYBdPyQBfdx5Odh+8Lh/fdaC7UvBNiozjI5u6ZPqKzd6
	 3MMFpB1FOjAKGYYNDm1bB40nPxIalPRqUHQ/gA8ZkBazK+ysv2Py+rLD3t/n/hazi+ZwB
	 Wmj0lXj8MUtkjvA8L8PS7d37cWzSwgpB5uRQVTyeeHCyjFf1zK/n46dJvUvQnd2/+DTWj
	 /zeYptwJ/oTSDJJjybg+QzQBCv1gdmfMofJiFwIQd8pMrrgpJOqsM6lURlZHyw7cNk4gj
	 gnm4DjdaUd6uUWku/6Nv0D5moTs0RO+jbBN8sQR5sV6iARxc5jgYbdK9pAVq5Mm9y2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZhyUSKbx;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AC1606A68D
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33AC1606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZhyUSKbx
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d353b3a710so6890763a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798550382; x=1799155182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i8odth2M4PViD/DnaJkwj5dGWzwm3kdpVLu3kvntIP0=;
        b=ZhyUSKbxdZOtsf9bXui7m8Smnpapbl/3vuW8dUWdEZMy79HDJmY5Sb4/7xuz3458Yk
         ou2LqdDok03Q+/gFwB6eeYVlOoSZt1uNCWrm87J93p81GearAJo7mcBy+IoXQgRmfytu
         Q7eM/2WVY0jfsiGuGDD1n06u3PmLZC2umwUpagj18aUC2SBpMOP6CoAn1vsndYuvFzjG
         523mXdoUBpbFvhdlV2ZSx1ysCn+ClFJqm9lFnW7C4v7SU6dDUfO8uyImCg/rOPE4N01P
         uE2CERhQQQqMGoR7GFurPvvmW/KMTCwr249H3UVsYIRs63lD4n7oLuNttzfuatDVN4Zd
         hOYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550382; x=1799155182;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i8odth2M4PViD/DnaJkwj5dGWzwm3kdpVLu3kvntIP0=;
        b=g11XXacubyovaI1MZ0vNYtH/t7LREQcwKU9fIjrqCcX/COvRsVormXXue+wi9OE4bx
         XSHWOdS0XsPePlYctU543rdseVmPeicM4neytVqMf5iS+Ylr2iRdjnq0VKMxfwbR7Fd/
         uy3tGsq1EH4fubsMatPxScXdSikhwfMJwT+BHvc4Jg0GhWQ6fsdnxZppc2j7fvIynaB0
         a15l1/n+X5jniK6bGEMn0umx0UsxRHdZs41g8P5NGsYnE65Ld4YBUjXOb7KHSSPZv2+a
         Jo/sO+hjZ/W/LznRD8Ct7hBFas7+Hl+DzAy3c7FFu/8CqpUFcqIoO9Cm/VmfChG16SBR
         Bi+g==
X-Forwarded-Encrypted: i=1; AL+hErFnR55k7ZpUk3n5sms61OMwpB9oz0UwqPLcg4T4Yvqzk7TlQEAGEQ5xnL9UYP6vIvgLqf5rXzeAW2338VM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5EQ+bRhnPR08Z4I0AE/GFz9ScbYmlyHnN6QXCu31ukJA4gn86
	emDvHxwlfU2I0+TPXqpBVTPN55kSMh23eOUR4P6gI8oXL0CqVA8vCybs13xcSzzKdQ==
X-Gm-Gg: AZFdTZehGLSMwhml/DIiK5d9suKdNo2Ywq4ziInfbhX+8J6FK7waDxJHEa1INbWfkWe
	rLnoWaNqRiW7hYrchcTk22nJBO08yuBvzFrioa7vNQbgVpqYfpNkCntPGJg3PlVU/ue4zWjGJ74
	/wntwCk2y8TKz5miQz2G9CsNnr/tjUUIGidsUDnrKm3FLAuH4zQrOJciprNJYO+NdSabVw+jndK
	T07F6T9tRox0HaCMiLEnJS86taNH+jyYJ3eX6i/90KkxAShnjQoo2m/T/pUg8DlHTbSpcRkY0yT
	Tfxym/+bJ7ntuNxKbtsz1mj4o24Kb1boWWZmoYuuGEYK0ov0R+6lzCddXv87pHVRXPlF/HjYdQw
	vuZJqsXJrfpbOQwmuy61r7PIsHI5GW/BMwxvGxLgzqMNLW/Xb8zO6dFPhTv2m3lSLObAzwGrJHo
	dNHqzppnAihEj2jzeRtmwM10N0+lUHWTcVfErxdpMik3yIpGHPHNkCDr1pkiCdxFe38e7hSSTwz
	ezl6qKEDciaS5fnsUS/l5WoDKVF8nfqxGm0hQrAgCDzJqkhjHi7emR9VdWAlGaW4HNxXl/BIpdw
	THCw4h2b8rIaDph+rH2Rt6oSIQQYgzf+9JPHWS9Utr+uvEeN3SeKSRPcidZXogUW8QZXnwtAJYw
	EfZzDFV40zy83qRnhN8lkgdrAP06BnvygSdUGJVfLVxmhQQECdrv9hgPYAgkJVralsPVHh3jzjU
	HmTSGIlZOudf9vK6HrAASqPYvSoL2UpehTSGnHa1lITKmXLR3hRSP3FBpR7I8EfEnJzsqYrS3eH
	UTpgdDgbNsRDP/WX7sSECvOM2a23boZpWyxcmzuMmCqvMtOGfqhi0ykf29DNA8jYhq9MhSHM+bP
	W7OA5UygXuL1VE5pSG/QRV/7WjaQzvfF0G0hLZ63cUnecVXdPJvfPQKB9rFzdBmr7R4GJFYk3x4
	GJGgEOy7n
X-Received: by 2002:a05:6402:c703:b0:6d6:b1e2:4b36 with SMTP id 4fb4d7f45d1cf-6d6b1e25c20mr5056853a12.32.1798550382398;
        Tue, 29 Dec 2026 05:19:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d76.dip0.t-ipconnect.de. [217.81.61.118])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d4981dd0e5sm5607867a12.26.2026.12.29.05.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:19:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: krzk@kernel.org
Cc: andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linusw@kernel.org,
	luizluca@gmail.com,
	alvin.sipraga@analog.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] dt-bindings: net: dsa: realtek: require the mdio node on MDIO switches
Date: Tue, 29 Dec 2026 14:19:39 +0100
Message-ID: <20261229131939.6748-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <72aafd2e-9742-4b07-9d9f-54e748e9a867@kernel.org>
References: <4f7a5e450a6191302547c1118cf10e5a645cb217.1798035621.git.julius@bairaktaris.de> <72aafd2e-9742-4b07-9d9f-54e748e9a867@kernel.org>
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

On Tue, 29 Dec 2026 09:53:33 +0100, Krzysztof Kozlowski wrote:
> > I found this with dtbs_check on OpenWrt's boards with such a switch. With
> > the change dtbs_check of the E54C is clean and dt_binding_check passes.
>
> No, stop using downstream arguments for upstream changes.

I will drop that sentence in v2. The user is in mainline: the dtbs_check
error in the commit message is from
arch/arm64/boot/dts/rockchip/rk3582-radxa-e54c.dts.

Julius
